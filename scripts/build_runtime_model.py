"""Pack the skill's Luau modules into one Roblox model file.

    python build_runtime_model.py [--out DIR] [--format rbxm|rbxmx|both] [--demos DIR ...]

Layout of the model (a Folder named VFXSkillRuntime):
    scripts/*.luau          -> ModuleScripts directly in the folder (VFXKit, VFXAssets, VFXAnim, VFXPreview, VFXCapture, ...)
    examples/*.luau         -> ModuleScripts in a child Folder "Demos"
    testing/*.luau          -> ModuleScripts in a child Folder "Testing"
    templates/runtime/*.luau -> ModuleScripts in a child Folder "Templates" (starter effect modules to clone and edit)
    examples/client/*.luau  -> LocalScripts in a child Folder "Client" (the installer moves them to StarterPlayerScripts)

Why a model file: it can be dragged into Studio, or uploaded as a Model asset and installed in any place with
InsertService:LoadAsset(id), with no HttpService access.  .rbxmx is plain XML; .rbxm is the binary form of the same
tree (written here without compression), which the Open Cloud Assets API accepts for Model uploads.
"""
import argparse
import os
import struct
from xml.sax.saxutils import escape

HERE = os.path.dirname(os.path.abspath(__file__))
SKILL = os.path.dirname(HERE)


def read_modules(directory):
    out = []
    if not os.path.isdir(directory):
        return out
    for f in sorted(os.listdir(directory)):
        if f.endswith(".luau") or f.endswith(".lua"):
            src = open(os.path.join(directory, f), encoding="utf-8").read().lstrip("﻿")
            if len(src) > 199000:
                raise SystemExit(f"{f} is {len(src)} characters; a script's Source is limited to 200000")
            out.append((os.path.splitext(f)[0], src))
    return out


def build_tree(extra_demos=None):
    """-> list of nodes {cls, name, source, parent(index or -1)}; node 0 is the root folder"""
    nodes = [dict(cls="Folder", name="VFXSkillRuntime", source=None, parent=-1)]
    for name, src in read_modules(os.path.join(SKILL, "scripts")):
        nodes.append(dict(cls="ModuleScript", name=name, source=src, parent=0))
    demos = len(nodes)
    nodes.append(dict(cls="Folder", name="Demos", source=None, parent=0))
    seen = set()
    for directory in [os.path.join(SKILL, "examples")] + list(extra_demos or []):
        for name, src in read_modules(directory):
            if name in seen:
                raise SystemExit(f"two demo modules are named {name}")
            seen.add(name)
            nodes.append(dict(cls="ModuleScript", name=name, source=src, parent=demos))
    tests = read_modules(os.path.join(SKILL, "testing"))
    if tests:
        tf = len(nodes)
        nodes.append(dict(cls="Folder", name="Testing", source=None, parent=0))
        for name, src in tests:
            nodes.append(dict(cls="ModuleScript", name=name, source=src, parent=tf))
    templates = read_modules(os.path.join(SKILL, "templates", "runtime"))
    if templates:
        pf = len(nodes)
        nodes.append(dict(cls="Folder", name="Templates", source=None, parent=0))
        for name, src in templates:
            nodes.append(dict(cls="ModuleScript", name=name, source=src, parent=pf))
    client = read_modules(os.path.join(SKILL, "examples", "client"))
    if client:
        cf = len(nodes)
        nodes.append(dict(cls="Folder", name="Client", source=None, parent=0))
        for name, src in client:
            nodes.append(dict(cls="LocalScript", name=name, source=src, parent=cf))
    return nodes


# ---------------------------------------------------------------------------------------------- XML
def to_rbxmx(nodes):
    def item(i):
        n = nodes[i]
        props = '<string name="Name">%s</string>' % escape(n["name"])
        if n["source"] is not None:
            props += '<ProtectedString name="Source"><![CDATA[%s]]></ProtectedString>' % n["source"].replace("]]>", "]]]]><![CDATA[>")
        kids = "".join(item(j) for j in range(len(nodes)) if nodes[j]["parent"] == i)
        return '<Item class="%s" referent="RBX%d"><Properties>%s</Properties>%s</Item>' % (n["cls"], i, props, kids)
    return ('<roblox version="4">' + item(0) + "</roblox>\n").encode("utf-8")


# ---------------------------------------------------------------------------------------------- binary
def rstr(s):
    b = s.encode("utf-8") if isinstance(s, str) else s
    return struct.pack("<I", len(b)) + b


def interleave_i32(values):
    """zigzag-transform each int32, big-endian, bytes interleaved (all byte 0s, then all byte 1s, ...)"""
    enc = [struct.pack(">I", ((v << 1) ^ (v >> 31)) & 0xFFFFFFFF) for v in values]
    return b"".join(bytes(e[k] for e in enc) for k in range(4))


def referents(ids):
    deltas, prev = [], 0
    for v in ids:
        deltas.append(v - prev)
        prev = v
    return interleave_i32(deltas)


def chunk(name, data):
    return name.encode("ascii").ljust(4, b"\0") + struct.pack("<III", 0, len(data), 0) + data  # compressed length 0 = raw


def to_rbxm(nodes):
    classes = sorted({n["cls"] for n in nodes})
    by_class = {c: [i for i, n in enumerate(nodes) if n["cls"] == c] for c in classes}
    out = b"<roblox!\x89\xff\x0d\x0a\x1a\x0a" + struct.pack("<H", 0) + struct.pack("<ii", len(classes), len(nodes)) + b"\0" * 8
    for cid, c in enumerate(classes):
        ids = by_class[c]
        out += chunk("INST", struct.pack("<I", cid) + rstr(c) + b"\0" + struct.pack("<I", len(ids)) + referents(ids))
    for cid, c in enumerate(classes):
        ids = by_class[c]
        out += chunk("PROP", struct.pack("<I", cid) + rstr("Name") + b"\x01" + b"".join(rstr(nodes[i]["name"]) for i in ids))
        if nodes[ids[0]]["source"] is not None:
            out += chunk("PROP", struct.pack("<I", cid) + rstr("Source") + b"\x01" + b"".join(rstr(nodes[i]["source"]) for i in ids))
    order = list(range(len(nodes)))
    out += chunk("PRNT", b"\0" + struct.pack("<I", len(order)) + referents(order) + referents([nodes[i]["parent"] for i in order]))
    out += chunk("END", b"</roblox>")
    return out


ap = argparse.ArgumentParser()
ap.add_argument("--out", default=os.path.join(SKILL, "assets"))
ap.add_argument("--format", default="both", choices=["rbxm", "rbxmx", "both"])
ap.add_argument("--demos", action="append", default=[], metavar="DIR",
                help="another folder of *.luau effect modules to pack into Demos (your own effects kept outside the package)")
a = ap.parse_args()
nodes = build_tree(a.demos)
os.makedirs(a.out, exist_ok=True)
if a.format in ("rbxmx", "both"):
    p = os.path.join(a.out, "VFXSkillRuntime.rbxmx")
    open(p, "wb").write(to_rbxmx(nodes))
    print(p, os.path.getsize(p), "bytes")
if a.format in ("rbxm", "both"):
    p = os.path.join(a.out, "VFXSkillRuntime.rbxm")
    open(p, "wb").write(to_rbxm(nodes))
    print(p, os.path.getsize(p), "bytes")
print("nodes:", ", ".join("%s%s" % ("" if n["parent"] <= 0 else nodes[n["parent"]]["name"] + "/", n["name"]) for n in nodes[1:]))
