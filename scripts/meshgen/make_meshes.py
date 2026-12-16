"""VFX mesh kit generator (Blender headless).

Builds every VFX mesh (and the katana prop) from code, validates it, exports one FBX
per mesh and writes assets/meshes/manifest.json. Optionally renders preview tiles that
sheets.py (system Python) turns into contact sheets.

Run:
  blender -b --factory-startup --python make_meshes.py -- [--only a,b] [--out DIR] [--render TILES_DIR] [--no-export]

Deterministic: no unseeded randomness; same code -> same geometry.
"""
import bpy
import bmesh
import math
import os
import sys
import json
import random
import argparse
import numpy as np
from mathutils import Vector, Matrix
from mathutils.kdtree import KDTree

HERE = os.path.dirname(os.path.abspath(__file__))
SKILL = os.path.normpath(os.path.join(HERE, "..", ".."))
DEFAULT_OUT = os.path.join(SKILL, "assets", "meshes")
TAU = 2.0 * math.pi

# Export axis settings. Blender (Z up, Y forward) -> FBX (Y up, -Z forward):
#   Blender +Z -> file/Roblox +Y (up), Blender +Y -> Roblox -Z (a Part's LookVector), Blender +X -> Roblox +X.
AXIS_FORWARD = "-Z"
AXIS_UP = "Y"
ROBLOX_AXES = "Blender +Z -> Roblox +Y (up); Blender +Y -> Roblox -Z (LookVector/front); Blender +X -> Roblox +X"


# --------------------------------------------------------------------------------------
# Builder: collects welded vertices + faces with per-corner UVs, colours and smoothing
# --------------------------------------------------------------------------------------
class Builder:
    def __init__(self):
        self.co = []
        self.key = {}
        self.faces = []  # (vids, uvs, smooth, col)
        self.sharp = set()
        self.smart_uv = False
        self.recalc = False

    def vert(self, p):
        k = (round(p[0], 6) + 0.0, round(p[1], 6) + 0.0, round(p[2], 6) + 0.0)
        i = self.key.get(k)
        if i is None:
            i = len(self.co)
            self.co.append((float(p[0]), float(p[1]), float(p[2])))
            self.key[k] = i
        return i

    def face(self, vids, uvs=None, smooth=True, col=None):
        n = len(vids)
        uvs = list(uvs) if uvs is not None else [(0.0, 0.0)] * n
        # merge consecutive duplicate vertices (collapsed tips / poles), averaging their UVs
        out = []
        for v, uv in zip(vids, uvs):
            if out and out[-1][0] == v:
                out[-1][1].append(uv)
            else:
                out.append([v, [uv]])
        if len(out) > 1 and out[0][0] == out[-1][0]:
            out[0][1] = out[-1][1] + out[0][1]
            out.pop()
        if len(out) < 3 or len({o[0] for o in out}) != len(out):
            return False
        fv = [o[0] for o in out]
        fuv = [(sum(a for a, _ in o[1]) / len(o[1]), sum(b for _, b in o[1]) / len(o[1])) for o in out]
        self.faces.append((fv, fuv, smooth, col))
        return True

    def mark_sharp(self, a, b):
        if a != b:
            self.sharp.add((min(a, b), max(a, b)))


def lin(n):
    return [i / n for i in range(n + 1)]


def grid(b, P, us, vs, UV, smooth=True, col=None):
    """Quad grid over parameters us x vs. Faces wind (u, v) -> normal = dP/du x dP/dv."""
    idx = [[b.vert(P(u, v)) for v in vs] for u in us]
    for i in range(len(us) - 1):
        for j in range(len(vs) - 1):
            u0, u1, v0, v1 = us[i], us[i + 1], vs[j], vs[j + 1]
            b.face([idx[i][j], idx[i + 1][j], idx[i + 1][j + 1], idx[i][j + 1]],
                   [UV(u0, v0), UV(u1, v0), UV(u1, v1), UV(u0, v1)], smooth, col)
    return idx


def taper(u, p=1.0):
    return max(0.0, math.sin(math.pi * u)) ** p


# --------------------------------------------------------------------------------------
# VFX meshes
# --------------------------------------------------------------------------------------
def crescent(span_deg, width, nu, nv=2, power=1.0):
    # Arc centred on +Y (Roblox front, -Z). U runs clockwise seen from +Z (left tip -> right tip),
    # so U x V(outward) gives the +Z normal with un-mirrored UVs.
    b = Builder()
    a0, a1 = math.radians(90 + span_deg / 2), math.radians(90 - span_deg / 2)

    def P(u, v):
        th = a0 + (a1 - a0) * u
        r = 1.0 - width * taper(u, power) * (1.0 - v)
        return (r * math.cos(th), r * math.sin(th), 0.0)

    grid(b, P, lin(nu), lin(nv), lambda u, v: (u, v))
    return b


def build_crescent_flat():
    return crescent(150, 0.34, 64, 2, 1.2)


def build_crescent_wide():
    return crescent(220, 0.20, 80, 2, 1.2)


def build_crescent_wedge():
    span, width, thick = 150, 0.34, 0.12
    b = Builder()
    a0, a1 = math.radians(90 + span / 2), math.radians(90 - span / 2)
    tA, tB = 0.42, 0.58  # V layout: top 0..tA, outer wall tA..tB, bottom tB..1

    def P(u, t):
        th = a0 + (a1 - a0) * u
        w = width * taper(u, 1.2)
        h = thick * taper(u, 1.2)
        if t <= tA:
            f = t / tA
            r, z = 1 - w * (1 - f), 0.5 * h * f
        elif t <= tB:
            f = (t - tA) / (tB - tA)
            r, z = 1.0, 0.5 * h * (1 - 2 * f)
        else:
            f = (1 - t) / (1 - tB)
            r, z = 1 - w * (1 - f), -0.5 * h * f
        return (r * math.cos(th), r * math.sin(th), z)

    ts = [0.0, tA, tB, 1.0]
    idx = grid(b, P, lin(64), ts, lambda u, v: (u, v))
    for i in range(64):
        for j in (0, 1, 2):  # inner edge, top rim, bottom rim
            b.mark_sharp(idx[i][j], idx[i + 1][j])
    return b


def build_ring_flat():
    b = Builder()
    P = lambda u, v: ((0.78 + 0.22 * v) * math.cos(-TAU * u), (0.78 + 0.22 * v) * math.sin(-TAU * u), 0.0)
    grid(b, P, lin(64), lin(1), lambda u, v: (u, v))
    return b


def build_ring_band():
    b = Builder()

    def P(u, v):
        r = 1.0 + 0.08 * v * v
        return (r * math.cos(TAU * u), r * math.sin(TAU * u), -0.25 + 0.5 * v)

    grid(b, P, lin(48), lin(3), lambda u, v: (u, v))
    return b


def _disc_P(u, v):
    return (v * math.cos(-TAU * u), v * math.sin(-TAU * u), 0.0)


def build_disc():
    b = Builder()
    grid(b, _disc_P, lin(48), lin(4), lambda u, v: (u, v))
    return b


def build_disc_planar():
    b = Builder()

    def UV(u, v):
        x, y, _ = _disc_P(u, v)
        return ((x + 1) / 2, (y + 1) / 2)

    grid(b, _disc_P, lin(48), lin(4), UV)
    return b


def build_dome():
    b = Builder()

    def P(u, v):
        ph = v * math.pi / 2
        return (math.cos(ph) * math.cos(TAU * u), math.cos(ph) * math.sin(TAU * u), math.sin(ph))

    grid(b, P, lin(32), lin(8), lambda u, v: (u, v))
    return b


def build_sphere():
    b = Builder()

    def P(u, v):
        ph = -math.pi / 2 + v * math.pi
        return (math.cos(ph) * math.cos(TAU * u), math.cos(ph) * math.sin(TAU * u), math.sin(ph))

    grid(b, P, lin(32), lin(16), lambda u, v: (u, v))
    return b


def build_cone_swirl():
    b = Builder()

    def P(u, v):
        r = 0.35 + 0.65 * v ** 1.35
        return (r * math.cos(TAU * u), r * math.sin(TAU * u), -1.0 + 2.0 * v)

    # U sheared by +1 over the height: a horizontally tiling texture makes one full turn (U spans 0..2).
    grid(b, P, lin(32), lin(8), lambda u, v: (u + v, v))
    return b


def build_spiral_ribbon():
    b = Builder()
    turns, half_w, tip = 2.0, 0.15, 0.30

    def width(s):
        e = min(s, 1 - s) / tip
        return half_w * (math.sin(math.pi / 2 * min(1.0, e)) if e < 1 else 1.0)

    def P(s, v):
        th = TAU * turns * s
        a = (2 * v - 1) * width(s)  # across: mostly up, leaning inward so it also reads from above
        r = 1.0 - 0.35 * a
        z = -1.0 + 2.0 * s + 0.94 * a
        return (r * math.cos(th), r * math.sin(th), z)

    grid(b, P, lin(112), lin(1), lambda u, v: (u, v))
    return b


def build_tube():
    b = Builder()

    def P(u, v):
        z = -1.0 + 2.0 * u
        r = 1.0 + 0.08 * math.cos(math.pi * z / 2)
        return (r * math.cos(-TAU * v), r * math.sin(-TAU * v), z)

    grid(b, P, lin(8), lin(16), lambda u, v: (u, v))
    return b


def build_spike():
    b = Builder()
    n = 6
    rings = [(0.0, 0.12), (0.6, 0.22)]
    vz = lambda z: 0.12 + 0.88 * z / 2.0
    ring_ids = []
    for z, r in rings:
        ring_ids.append([b.vert((r * math.cos(TAU * k / n), r * math.sin(TAU * k / n), z)) for k in range(n + 1)])
    tip = b.vert((0.0, 0.0, 2.0))
    for k in range(n):
        u0, u1 = k / n, (k + 1) / n
        a, c = ring_ids[0], ring_ids[1]
        b.face([a[k], a[k + 1], c[k + 1], c[k]], [(u0, vz(0)), (u1, vz(0)), (u1, vz(0.6)), (u0, vz(0.6))], False)
        b.face([c[k], c[k + 1], tip], [(u0, vz(0.6)), (u1, vz(0.6)), ((u0 + u1) / 2, 1.0)], False)
    # base cap (normal -Z): reversed order, UV mirrored in X so it is not flipped
    cap = list(reversed(range(n)))
    cx, cy, s = 0.06, 0.055, 0.045 / 0.12
    b.face([ring_ids[0][k] for k in cap],
           [(cx - s * 0.12 * math.cos(TAU * k / n), cy + s * 0.12 * math.sin(TAU * k / n)) for k in cap], False)
    return b


def hull_builder(points, max_dim=1.0):
    bm = bmesh.new()
    for p in points:
        bm.verts.new(p)
    res = bmesh.ops.convex_hull(bm, input=list(bm.verts), use_existing_faces=False)
    junk = [g for g in res["geom_interior"] + res["geom_unused"] if isinstance(g, bmesh.types.BMVert)]
    if junk:
        bmesh.ops.delete(bm, geom=junk, context="VERTS")
    bmesh.ops.recalc_face_normals(bm, faces=list(bm.faces))
    co = np.array([v.co[:] for v in bm.verts])
    lo, hi = co.min(0), co.max(0)
    c, s = (lo + hi) / 2, max_dim / (hi - lo).max()
    b = Builder()
    vid = {v: b.vert(tuple((np.array(v.co[:]) - c) * s)) for v in bm.verts}
    for f in bm.faces:
        b.face([vid[v] for v in f.verts], None, False)
    bm.free()
    b.smart_uv = True
    return b


def build_shard_a():
    return hull_builder([(0.05, 0.02, 0.62), (-0.04, 0.01, -0.42), (0.12, 0.00, 0.06), (-0.02, 0.10, -0.02),
                         (-0.11, -0.01, 0.10), (0.02, -0.08, -0.06)])


def build_shard_b():
    return hull_builder([(0.03, 0.03, 0.50), (0.17, 0.02, 0.02), (-0.09, 0.14, -0.04), (-0.07, -0.12, 0.05),
                         (0.13, 0.06, -0.42), (-0.07, 0.09, -0.40), (0.01, -0.09, -0.36)])


def build_shard_c():
    return hull_builder([(0.00, 0.00, 0.58), (0.06, 0.01, -0.40), (0.24, 0.03, 0.12), (-0.21, -0.02, -0.04),
                         (0.10, 0.06, 0.32), (-0.12, -0.05, 0.30), (0.17, -0.05, -0.18), (-0.08, 0.06, -0.24)])


def rock_points(n, seed, scale):
    rnd = random.Random(seed)
    pts = []
    ga = math.pi * (3 - math.sqrt(5))
    for i in range(n):
        z = 1 - 2 * (i + 0.5) / n
        r = math.sqrt(1 - z * z)
        th = ga * i + rnd.uniform(-0.35, 0.35)
        z += rnd.uniform(-0.08, 0.08)
        rad = rnd.uniform(0.80, 1.0)
        pts.append((r * math.cos(th) * rad * scale[0], r * math.sin(th) * rad * scale[1], z * rad * scale[2]))
    return pts


def build_rock_a():
    return hull_builder(rock_points(14, 11, (1.0, 0.85, 0.68)))


def build_rock_b():
    return hull_builder(rock_points(18, 23, (0.9, 1.0, 0.74)))


# ---- patch 6 (2026-12-05): quad, wave_blade, arch_ribbon, crescent_shell ----
def build_quad():
    # unit square, planar UVs: the plain carrier for Kit.decal drawings
    b = Builder()
    grid(b, lambda u, v: (2 * u - 1, 2 * v - 1, 0.0), lin(4), lin(4), lambda u, v: (u, v))
    return b


def wave_blade_section(s):
    """Lower edge z, height and half-thickness of the wave blade at s (0 = tail at the origin, 1 = tip)."""
    sc, sw = 0.68, 0.64  # crest and widest point along the length
    if s <= sc:
        h = math.sin(math.pi / 2 * s / sc) ** 1.9  # long thin tail swelling into the crest
    else:
        h = max(0.0, math.cos(math.pi / 2 * (s - sc) / (1 - sc))) ** 1.25  # steep raked leading edge, sharp at the tip
    if s <= sw:
        t = math.sin(math.pi / 2 * s / sw) ** 1.35
    else:
        t = max(0.0, math.cos(math.pi / 2 * (s - sw) / (1 - sw))) ** 1.25
    f = max(0.0, (s - 0.5) / 0.5)
    z0 = 0.04 * f * f * (3 - 2 * f)  # the prow lifts a little off the ground line
    return z0, 0.36 * h, 0.105 * t


def build_wave_blade():
    # Travelling wave / flying blade body: tail at the origin on the ground line, tip at +Y 1.
    # Section: a lens standing on its lower edge (sharp lower and upper edges, fullest a little below the middle).
    # V runs around it: lower edge 0 -> +X flank -> upper edge 0.5 -> -X flank -> lower edge 1 (seam on the ground).
    b = Builder()
    nu, nside = 18, 4

    def P(u, v):
        z0, h, t = wave_blade_section(u)
        side = 1.0 if v <= 0.5 else -1.0
        f = 2 * v if v <= 0.5 else 2 * (1 - v)  # 0 at the lower edge, 1 at the upper edge
        bulge = math.sin(math.pi * f ** 0.8)
        lean = 0.30 * h * f  # the crest leans forward, like a wave about to break
        return (side * t * bulge, u + lean, z0 + h * f)

    # more sections near the tip and the crest than along the tail
    us = [0.0, 0.08, 0.17, 0.27, 0.37, 0.46, 0.54, 0.61, 0.68, 0.74, 0.79, 0.84, 0.88, 0.92, 0.95, 0.975, 0.99, 1.0]
    assert len(us) == nu
    vs = lin(2 * nside)
    idx = grid(b, P, us, vs, lambda u, v: (u, v))
    for i in range(len(us) - 1):
        for j in (0, nside):  # lower and upper edge stay sharp
            b.mark_sharp(idx[i][j], idx[i + 1][j])
    return b


def build_arch_ribbon():
    # A rib of energy standing over a lane: half ring of radius 1 in the XZ plane (feet at x = -1 and +1 on the
    # ground, crown at z = 1).  The ribbon is pointed at the feet and widest at the crown; its width direction turns
    # from mostly radial at the feet to mostly along the lane (+Y) at the crown, and the section is cupped, so some
    # of it faces every camera.  U foot (-X) -> foot (+X), V inner edge -> outer edge.
    b = Builder()
    half_w, cup = 0.30, 0.30
    t_foot, t_crown = math.radians(24), math.radians(50)

    def P(u, v):
        th = math.pi * (1 - u)
        rx, rz = math.cos(th), math.sin(th)
        e = max(0.0, math.sin(math.pi * u))
        w = half_w * e ** 0.9
        tau = t_foot + (t_crown - t_foot) * e ** 1.4
        a = 2 * v - 1
        rad = w * (a * math.cos(tau) + cup * (1 - a * a) * math.sin(tau))  # along the radius
        ax = w * (a * math.sin(tau) - cup * (1 - a * a) * math.cos(tau))   # along the lane (+Y)
        ax += w * math.sin(tau)  # the inner edge stays in the arch plane, the outer edge sweeps forward
        return ((1 + rad) * rx, ax, (1 + rad) * rz)

    grid(b, P, lin(32), lin(4), lambda u, v: (u, v))
    return b


def build_crescent_shell():
    # The outline of crescent_wide (220 degrees, width 0.20) laid on a sphere of radius SHELL_R whose centre lies
    # below the crescent's plane: the outer edge stays on the unit circle at z = 0, the inner edge rises.
    b = Builder()
    span, width, power, R = 220, 0.20, 1.2, 1.10
    a0, a1 = math.radians(90 + span / 2), math.radians(90 - span / 2)
    zc = math.sqrt(R * R - 1.0)

    def P(u, v):
        th = a0 + (a1 - a0) * u
        r = 1.0 - width * taper(u, power) * (1.0 - v)
        return (r * math.cos(th), r * math.sin(th), math.sqrt(R * R - r * r) - zc)

    grid(b, P, lin(56), lin(3), lambda u, v: (u, v))
    return b


# ---- crystals (2026-12-05): crystal_spike, crystal_cluster, crystal_shard, crystal_lance ----
# Faceted crystal bodies whose UVs are laid out for ONE strip texture:
#   U runs base -> tip (CRYSTAL_U0 at the lowest point of the base ring, 1 at the tip; the base cap is a fan whose
#     centre sits at U = 0, so it uses the strip left of CRYSTAL_U0 and overlaps nothing).
#   V runs around the body: side facet k of CRYSTAL_N owns the band [k/N, (k+1)/N], inset by CRYSTAL_INSET on both
#     sides, bands counted clockwise seen from the tip.  The facet's two long edges lie on the band's two borders.
#   Tip facets stay in their band up to U = 1.  With CRYSTAL_TIP_PINCH > 0 each tip facet is split into three
#     coplanar triangles, so both band borders follow the tip edges all the way to the tip (a line painted on a
#     band border stays on the crystal's edge and the lines meet at the tip).  With 0 the tip facet is one triangle
#     whose apex sits on the band's centre line, and a border line leaves the edge a short way above the shoulder.
CRYSTAL_N = 6
CRYSTAL_U0 = 0.02
CRYSTAL_INSET = 0.004
CRYSTAL_TIP_PINCH = 0.15  # where the split point sits: this fraction of the way from the facet's lower edge to the tip


def crystal_ring(angles, radii, sx=1.0, sy=1.0, z=0.0, tilt=(0.0, 0.0), rot=0.0):
    """Irregular ring of CRYSTAL_N points. Angles in degrees and falling (clockwise seen from +Z).
    tilt = (dz/dx, dz/dy) lays the ring on a slanted plane (a fracture face)."""
    pts = []
    for a, r in zip(angles, radii):
        a = math.radians(a + rot)
        x, y = sx * r * math.cos(a), sy * r * math.sin(a)
        pts.append((x, y, z + tilt[0] * x + tilt[1] * y))
    return pts


def crystal_band(k, t, slot=(0, 1)):
    """V of facet k at t (0 = its first border, 1 = its second); slot (j, m) stacks sub-crystal j of m along V."""
    lo, hi = k / CRYSTAL_N + CRYSTAL_INSET, (k + 1) / CRYSTAL_N - CRYSTAL_INSET
    return (slot[0] + lo + (hi - lo) * t) / slot[1]


def crystal_body(b, ring, tiers, tip, slot=(0, 1), xf=None, cap_push=(0.0, 0.0, 0.0)):
    """Add one closed crystal to Builder b, modelled along +Z.

    ring:  CRYSTAL_N base points, clockwise seen from the tip.
    tiers: dicts(apex=point, h={corner: z}, over={column: point or degrees}).  In a tier every side plane holds its
           edge of the current ring and the tier's apex (below the ring = the faces flare, above = they converge);
           `over` replaces that for single columns (a number is an inward tilt from the vertical: a ledge).  Corner k
           then moves up the line where its two planes meet until z = h[k]; corners missing from h stay.  A plane
           that keeps its apex stays the same plane from tier to tier, so the side facets are exactly planar and a
           zigzag of corner heights costs nothing.
    tip:   the point all facets end in.
    xf:    optional function applied to every position (a leaning sub-crystal); UVs are taken before it.
    """
    N = CRYSTAL_N
    R = [np.array(p, float) for p in ring]
    T = np.array(tip, float)
    zb = min(p[2] for p in R)
    Z = np.array((0.0, 0.0, 1.0))
    place = xf or (lambda p: p)
    vid = lambda p: b.vert(place(p))
    U = lambda p: CRYSTAL_U0 + (1.0 - CRYSTAL_U0) * (p[2] - zb) / (T[2] - zb)
    uv = lambda p, k, t: (U(p), crystal_band(k, t, slot))

    # base cap: a fan; every triangle continues its facet's band from the base edge down to U = 0
    cen = sum(R) / N + np.array(cap_push, float)
    for k in range(N):
        k1 = (k + 1) % N
        b.face([vid(R[k]), vid(R[k1]), vid(cen)], [uv(R[k], k, 0), uv(R[k1], k, 1), (0.0, crystal_band(k, 0.5, slot))], False)

    for tier in tiers:
        over, heights = tier.get("over", {}), tier.get("h", {})
        mid = sum(R) / N
        normals = []
        for k in range(N):
            a, c = R[k], R[(k + 1) % N]
            e = (c - a) / np.linalg.norm(c - a)
            spec = over.get(k, tier["apex"])
            if isinstance(spec, (int, float)):
                o = np.cross(Z, e)
                o /= np.linalg.norm(o)  # horizontal, outward for a clockwise ring
                w = np.cross(e, o)
                n = math.cos(math.radians(spec)) * o + math.sin(math.radians(spec)) * w
            else:
                n = np.cross(e, np.array(spec, float) - a)
                n /= np.linalg.norm(n)
                if n.dot(mid - a) > 0:
                    n = -n
            normals.append(n)
        new = []
        for k in range(N):
            if k not in heights:
                new.append(R[k])
                continue
            d = np.cross(normals[k - 1], normals[k])
            if d[2] < 0:
                d = -d
            new.append(R[k] + d * (heights[k] - R[k][2]) / d[2])
        for k in range(N):
            k1 = (k + 1) % N
            if (new[k1] - new[k])[:2].dot((R[k1] - R[k])[:2]) <= 0:  # seen from the tip; validation would not see it
                raise ValueError(f"crystal_body: corner {k} or {k1} overshoots its neighbour (ledge too deep or tier too tall)")
            if new[k] is not R[k] or new[k1] is not R[k1]:  # a corner that stays collapses the quad to a triangle
                quad = [(R[k], 0), (new[k], 0), (new[k1], 1), (R[k1], 1)]
                b.face([vid(p) for p, _ in quad], [uv(p, k, t) for p, t in quad], False)
        R = new

    for k in range(N):
        k1 = (k + 1) % N
        if CRYSTAL_TIP_PINCH:
            # three coplanar triangles around a point q a little above the middle of the facet's lower edge: the
            # tip corner gets V = first border in one and V = second border in the other, so both borders run
            # along the tip edges; q lies inside the facet, so no neighbour needs an extra vertex
            m = (R[k] + R[k1]) / 2
            q = m + CRYSTAL_TIP_PINCH * (T - m)
            b.face([vid(R[k]), vid(T), vid(q)], [uv(R[k], k, 0), uv(T, k, 0), uv(q, k, 0.5)], False)
            b.face([vid(q), vid(T), vid(R[k1])], [uv(q, k, 0.5), uv(T, k, 1), uv(R[k1], k, 1)], False)
            b.face([vid(R[k]), vid(q), vid(R[k1])], [uv(R[k], k, 0), uv(q, k, 0.5), uv(R[k1], k, 1)], False)
        else:
            b.face([vid(R[k]), vid(T), vid(R[k1])], [uv(R[k], k, 0), uv(T, k, 0.5), uv(R[k1], k, 1)], False)
    return b


def crystal_union(parts, ground=False, slots=1):
    """Boolean union (exact solver) of closed Builders: one closed Builder with no faces left inside, UVs kept.

    ground: also cut everything below z = 0 away and close the cut with a fan around the origin; every fan triangle
            continues the band of the facet it hangs on down to U = 0, after U of each of the `slots` stacked
            sub-crystals is stretched so that its lowest point on the ground has U = CRYSTAL_U0."""
    objs = [to_object(p, f"_crystal_part_{i}")[0] for i, p in enumerate(parts)]
    for o in objs[1:]:
        mod = objs[0].modifiers.new("union", "BOOLEAN")
        mod.operation, mod.object, mod.solver = "UNION", o, "EXACT"
    bm = bmesh.new()
    bm.from_object(objs[0], bpy.context.evaluated_depsgraph_get())
    for o in objs:
        me = o.data
        bpy.data.objects.remove(o, do_unlink=True)
        bpy.data.meshes.remove(me)
    bmesh.ops.remove_doubles(bm, verts=list(bm.verts), dist=1e-6)
    uvl = bm.loops.layers.uv.active
    if ground:
        bmesh.ops.bisect_plane(bm, geom=list(bm.verts) + list(bm.edges) + list(bm.faces), dist=1e-6,
                               plane_co=(0.0, 0.0, 0.0), plane_no=(0.0, 0.0, 1.0), clear_inner=True)
        loops = [l for f in bm.faces for l in f.loops]
        sub = lambda l: min(slots - 1, int(l[uvl].uv.y * slots))
        for j in range(slots):
            mine = [l for l in loops if sub(l) == j]
            u_min = min(l[uvl].uv.x for l in mine)
            for l in mine:
                l[uvl].uv.x = CRYSTAL_U0 + (1.0 - CRYSTAL_U0) * (l[uvl].uv.x - u_min) / (1.0 - u_min)
        rim = [(l.link_loop_next.vert, l.vert, l.link_loop_next[uvl].uv.copy(), l[uvl].uv.copy())
               for e in bm.edges if len(e.link_faces) == 1 for l in e.link_loops]
        cen = bm.verts.new((0.0, 0.0, 0.0))
        for v2, v1, uv2, uv1 in rim:
            f = bm.faces.new([v2, v1, cen])
            f.normal_update()
            if f.normal.z > -0.5 or f.calc_area() < 1e-7:
                raise ValueError("crystal_union: the footprint is not star-shaped around the origin")
            # the fan corner sits at U = 0 straight below the middle of its ground edge: never flipped, never overlapping
            for l, t in zip(f.loops, (uv2, uv1, (0.0, (uv1.y + uv2.y) / 2))):
                l[uvl].uv = t
    b = Builder()
    for f in bm.faces:
        b.face([b.vert(v.co) for v in f.verts], [tuple(l[uvl].uv) for l in f.loops], False)
    bm.free()
    return b


def crystal_barb(phi, z_front, z_back, z_ridge, thick, tip, kink, band, r_root=0.02):
    """A thin swept-back blade for crystal_lance, in the half-plane at angle phi around +Z (closed; its root sits
    inside the lance body and is removed by the union).  Section: a flat diamond, sharp at the leading edge
    (root front -> tip) and at the trailing edge (root back -> kink -> tip), with a ridge on both flanks.
    UV: U from the root to the tip along the barb's own direction; each flank fills the whole V band `band`, with
    the leading edge on one band border, the trailing edge on the other and the ridge on the band's middle."""
    a = math.radians(phi)
    rad, tan, Z = np.array((math.cos(a), math.sin(a), 0.0)), np.array((-math.sin(a), math.cos(a), 0.0)), np.array((0.0, 0.0, 1.0))
    P = lambda r, z, s=0.0: r * rad + s * tan + z * Z
    F, B, T = P(r_root, z_front), P(r_root, z_back), P(tip[0], tip[1])
    K = P(r_root + kink[0] * (tip[0] - r_root), z_back + kink[0] * (tip[1] - z_back) + kink[1])
    axis = T - (F + B) / 2
    U = lambda p: float((p - F).dot(axis) / (T - F).dot(axis))
    b = Builder()
    for s in (1.0, -1.0):
        M = P(r_root, z_ridge, s * thick / 2)
        lead, trail = (0.0, 1.0) if s > 0 else (1.0, 0.0)
        for tri in ([(F, lead), (T, lead), (M, 0.5)], [(M, 0.5), (T, trail), (K, trail)], [(M, 0.5), (K, trail), (B, trail)]):
            if np.cross(tri[1][0] - tri[0][0], tri[2][0] - tri[0][0]).dot(tan) * s < 0:
                tri = tri[::-1]
            b.face([b.vert(p) for p, _ in tri], [(U(p), crystal_band(band, t)) for p, t in tri], False)
    Mp, Mm = P(r_root, z_ridge, thick / 2), P(r_root, z_ridge, -thick / 2)
    cap = [F, Mp, B, Mm]
    if np.cross(cap[1] - cap[0], cap[2] - cap[0]).dot(rad) > 0:
        cap = cap[::-1]
    b.face([b.vert(p) for p in cap], [(0.0, crystal_band(band, t)) for t in (0.2, 0.4, 0.6, 0.8)], False)
    return b


def crystal_fit(b, length=2.0):
    """Put the lowest point on z = 0 and the highest on z = length (an affine stretch along Z keeps facets planar)."""
    zs = [c[2] for c in b.co]
    lo, s = min(zs), length / (max(zs) - min(zs))
    b.co = [(x, y, (z - lo) * s) for x, y, z in b.co]
    return b


CRYSTAL_ANGLES = [84, 20, -38, -100, -152, -222]  # corner k; facet k lies between corners k and k + 1


def build_crystal_spike():
    # One ice stake: a short flared base (widest ring, 0.55 across, zigzags around z 0.5), long faces converging on
    # a point above the tip, two stepped shoulders (facets 1 and 4) and six tip facets ending off-centre.
    b = Builder()
    ring = crystal_ring(CRYSTAL_ANGLES, [0.19, 0.165, 0.20, 0.17, 0.195, 0.16])
    ring[2] = (ring[2][0], ring[2][1], 0.08)  # two chipped base corners: the foot is broken, not sawn off
    ring[5] = (ring[5][0], ring[5][1], 0.035)
    body = (0.07, -0.05, 2.7)
    tiers = [
        dict(apex=(0.02, -0.01, -0.95), h={0: 0.42, 1: 0.60, 2: 0.38, 3: 0.64, 4: 0.44, 5: 0.56}),
        dict(apex=body, h={0: 1.40, 3: 1.26, 1: 0.90, 2: 0.97, 4: 1.14, 5: 1.08}),
        dict(apex=body, over={1: 50.0, 4: 54.0}, h={1: 0.95, 2: 1.02, 4: 1.19, 5: 1.13}),
        dict(apex=body, h={1: 1.20, 2: 1.48, 4: 1.52, 5: 1.30}),
    ]
    return crystal_body(b, ring, tiers, (0.06, -0.045, 2.0))


def build_crystal_cluster():
    # One tall crystal (sub-crystal 0) and three smaller ones leaning outward, grown from one base and joined into
    # one closed shell.  Sub-crystal j owns the V slot [j/4, (j+1)/4]; its six facets take equal bands inside it.
    m = 4
    parts = []

    def sub(j, radius, length, lean, azim, offset, rot, tipoff, zig, step=None):
        b = Builder()
        la, az = math.radians(lean), math.radians(azim)
        ax = np.array((-math.sin(az), math.cos(az), 0.0))  # leaning axis: turns +Z toward the azimuth
        base = np.array((offset * math.cos(az), offset * math.sin(az), 0.0))

        def xf(p):
            return p * math.cos(la) + np.cross(ax, p) * math.sin(la) + ax * ax.dot(p) * (1 - math.cos(la)) + base

        radii = [radius * f for f in (1.0, 0.86, 1.05, 0.9, 1.02, 0.84)]
        ring = crystal_ring(CRYSTAL_ANGLES, radii, z=-0.3, rot=rot)  # starts below the ground; crystal_union cuts it
        body = (tipoff[0] * 1.2, tipoff[1] * 1.2, 1.85 * length)
        hs = {k: zig[k] * length for k in range(CRYSTAL_N)}
        tiers = []
        if step:
            k, z0, tilt, dz = step
            k1 = (k + 1) % CRYSTAL_N
            tiers += [dict(apex=body, h={**hs, k: z0 * length, k1: (z0 + 0.03) * length}),
                      dict(apex=body, over={k: tilt}, h={k: z0 * length + dz, k1: (z0 + 0.03) * length + dz}),
                      dict(apex=body, h={k: hs[k], k1: hs[k1]})]
        else:
            tiers += [dict(apex=body, h=hs)]
        crystal_body(b, ring, tiers, (tipoff[0], tipoff[1], length), slot=(j, m), xf=xf)
        parts.append(b)

    sub(0, 0.300, 2.00, 0, 0, 0.0, 0, (0.05, 0.04), [0.71, 0.60, 0.75, 0.63, 0.77, 0.58], step=(2, 0.44, 52.0, 0.05))
    sub(1, 0.200, 1.36, 17, 165, 0.14, 25, (0.03, -0.02), [0.60, 0.76, 0.56, 0.80, 0.64, 0.72])
    sub(2, 0.175, 1.16, 23, 50, 0.15, -18, (-0.02, 0.03), [0.74, 0.58, 0.78, 0.62, 0.70, 0.55])
    sub(3, 0.155, 1.06, 28, 285, 0.14, 40, (0.02, 0.02), [0.58, 0.72, 0.62, 0.78, 0.55, 0.68])
    return crystal_union(parts, ground=True, slots=m)


def build_crystal_shard():
    # A broken fragment: flattened section, an angled fracture face at the base end (the origin), widest well up
    # its length, a deep step on one flank and a tip far off the axis, so it reads differently from every side.
    b = Builder()
    ring = crystal_ring([70, 15, -35, -110, -165, -215], [0.275, 0.235, 0.285, 0.25, 0.275, 0.22], sx=1.0, sy=0.62,
                        z=0.3, tilt=(0.95, 0.30))
    body = (-0.24, 0.06, 2.9)
    tiers = [
        dict(apex=(0.05, -0.02, -2.6), h={0: 0.70, 1: 1.02, 2: 0.82, 3: 0.92, 4: 0.60, 5: 0.74}),
        dict(apex=body, h={1: 1.66, 4: 1.20, 2: 1.04, 3: 1.14, 5: 1.00, 0: 0.96}),
        dict(apex=body, over={2: 60.0, 5: 50.0}, h={2: 1.12, 3: 1.22, 5: 1.06, 0: 1.02}),
        dict(apex=body, h={2: 1.46, 3: 1.72, 5: 1.56, 0: 1.40}),
    ]
    crystal_body(b, ring, tiers, (-0.21, 0.05, 2.0), cap_push=(0.05, 0.0, 0.10))
    return crystal_fit(b)


def build_crystal_lance():
    # The flying body: a slim shaft from a broken butt at the origin, a spearhead that is widest (0.34) at 70 % of
    # the length and ends in a long sharp tip, and three unequal swept-back barbs rooted at 60 %.
    body = Builder()
    ring = crystal_ring([75, 20, -45, -100, -160, -225], [0.069, 0.060, 0.071, 0.063, 0.069, 0.058], sy=0.72,
                        z=0.05, tilt=(0.45, -0.3))
    tiers = [
        dict(apex=(0.0, 0.0, -2.3), h={0: 0.98, 1: 1.06, 2: 0.95, 3: 1.08, 4: 1.00, 5: 1.04}),
        dict(apex=(0.0, 0.0, 0.62), h={0: 1.37, 1: 1.43, 2: 1.36, 3: 1.44, 4: 1.38, 5: 1.42}),
    ]
    crystal_body(body, ring, tiers, (0.015, -0.01, 2.0), cap_push=(0.0, 0.0, 0.02))
    crystal_fit(body)
    barbs = [crystal_barb(0, 1.37, 0.99, 1.26, 0.085, (0.50, 0.70), (0.42, 0.02), band=1),
             crystal_barb(105, 1.34, 1.03, 1.24, 0.075, (0.42, 0.88), (0.45, 0.015), band=5),
             crystal_barb(230, 1.36, 1.00, 1.25, 0.080, (0.46, 0.78), (0.40, 0.02), band=3)]
    return crystal_union([body] + barbs)


# --------------------------------------------------------------------------------------
# Katana prop
# --------------------------------------------------------------------------------------
def lathe(b, rings, n, rx, ry, band_col, smooth=True, bump=None, sharp_rings=()):
    idx = []
    for z, s in rings:
        row = []
        for k in range(n + 1):
            ph = TAU * k / n
            sc = s * (bump(ph, z) if (bump and s > 0) else 1.0)
            row.append(b.vert((sc * rx * math.cos(ph), sc * ry * math.sin(ph), z)))
        idx.append(row)
    for r in range(len(rings) - 1):
        zc = (rings[r][0] + rings[r + 1][0]) / 2
        for k in range(n):
            b.face([idx[r][k], idx[r][k + 1], idx[r + 1][k + 1], idx[r + 1][k]], None, smooth,
                   band_col(r, TAU * (k + 0.5) / n, zc))
    for r in sharp_rings:
        for k in range(n):
            b.mark_sharp(idx[r][k], idx[r][k + 1])
    return idx


def build_katana():
    b = Builder()
    b.smart_uv = True
    b.recalc = True
    STEEL, EDGE, SPINE = (0.70, 0.72, 0.76), (0.97, 0.98, 1.0), (0.55, 0.57, 0.61)
    BRONZE_D, BRONZE, HABAKI = (0.30, 0.20, 0.10), (0.60, 0.43, 0.20), (0.74, 0.56, 0.28)
    BLACK, RED = (0.045, 0.040, 0.045), (0.46, 0.05, 0.07)

    # ---- blade: z 0.47 (inside guard) -> 3.15 tip; spine +Y, edge -Y; sori bends the tip toward +Y
    L0, LT = 0.47, 3.15
    L = LT - L0
    KL = 0.25
    sy = 1 - KL / L
    W0, WY, TR0, TRY, SORI = 0.135, 0.104, 0.017, 0.011, 0.085
    D = 0.22 * WY
    fh, fr, fs = 0.30, 0.68, 0.93  # hamon line, ridge (shinogi), spine shoulder as fraction edge->spine

    def section(s):
        ys = W0 / 2 + SORI * s * s
        if s <= sy:
            f = s / sy
            W = W0 + (WY - W0) * f
            tr = TR0 + (TRY - TR0) * f
            spine, ye = ys, ys - W
        else:
            t = (s - sy) / (1 - sy)
            spine = ys - D * t * t
            ye = ys - D - (WY - D) * math.sqrt(max(0.0, 1 - t * t))
            W = spine - ye
            tr = TRY * W / WY
        ts, th = 0.78 * tr, tr * (fh / fr) * 1.15
        z = L0 + s * L
        pts = [(0, ye), (th, ye + fh * W), (tr, ye + fr * W), (ts, ye + fs * W), (0, spine),
               (-ts, ye + fs * W), (-tr, ye + fr * W), (-th, ye + fh * W)]
        return [b.vert((x, y, z)) for x, y in pts]

    ss = [sy * k / 22 for k in range(23)] + [sy + (1 - sy) * math.sin(math.pi / 2 * k / 9) for k in range(1, 10)]
    secs = [section(s) for s in ss]
    colcol = {7: EDGE, 0: EDGE, 3: SPINE, 4: SPINE}
    for a, c in zip(secs[:-1], secs[1:]):
        for k in range(8):
            k1 = (k + 1) % 8
            b.face([a[k], a[k1], c[k1], c[k]], None, True, colcol.get(k, STEEL))
        for k in (0, 2, 3, 4, 5, 6):
            b.mark_sharp(a[k], c[k])
    b.face(list(reversed(secs[0])), None, True, STEEL)
    for k in range(8):
        b.mark_sharp(secs[0][k], secs[0][(k + 1) % 8])

    # ---- habaki (blade collar)
    base = [b.co[i] for i in secs[0]]
    rings = []
    for z, sc in ((0.486, 1.0), (0.585, 0.94)):
        rings.append([b.vert((x * 1.75 * sc, y * 1.10 * sc, z)) for x, y, _ in base])
    for k in range(8):
        k1 = (k + 1) % 8
        b.face([rings[0][k], rings[0][k1], rings[1][k1], rings[1][k]], None, False, HABAKI)
    b.face(list(reversed(rings[0])), None, False, HABAKI)
    b.face(list(rings[1]), None, False, HABAKI)

    # ---- tsuba (oval guard)
    lathe(b, [(0.445, 0.0), (0.445, 0.93), (0.448, 1.0), (0.487, 1.0), (0.49, 0.93), (0.49, 0.0)],
          32, 0.15, 0.19, lambda r, ph, z: BRONZE_D, True, sharp_rings=(1, 4))

    # ---- tsuka (handle) with kashira (pommel cap) and fuchi (collar)
    WZ0, WZ1, NDIA = -0.40, 0.40, 5
    P = (WZ1 - WZ0) / NDIA

    def pattern(ph, z):
        tri = abs(((z - WZ0) / P) % 1.0 - 0.5) * 2
        return tri + 1.2 * abs(math.sin(ph))  # < 1.03 -> diamond window, else wrap

    def hour(z):
        return 1.0 - 0.05 * math.sin(math.pi * (z - WZ0) / (WZ1 - WZ0))

    wrap_rows = 25
    rings = [(-0.45, 0.0), (-0.45, 0.62), (-0.444, 0.94), (-0.432, 1.09), (-0.405, 1.09), (-0.40, 1.03)]
    rings += [(WZ0 + (WZ1 - WZ0) * i / wrap_rows, hour(WZ0 + (WZ1 - WZ0) * i / wrap_rows)) for i in range(wrap_rows + 1)]
    rings += [(0.40, 1.05), (0.405, 1.08), (0.45, 1.08), (0.45, 0.0)]

    def band(r, ph, z):
        if z <= WZ0 + 1e-4 or z >= WZ1 - 1e-4:
            return BRONZE
        return BLACK if pattern(ph, z) < 1.03 else RED

    def bump(ph, z):
        if WZ0 + 1e-4 < z < WZ1 - 1e-4:
            return 1.07 if pattern(ph, z) >= 1.03 else 1.0
        return 1.0

    lathe(b, rings, 20, 0.040, 0.056, band, True, bump, sharp_rings=(4, 5, 31, 32, 33))
    return b


# --------------------------------------------------------------------------------------
# Registry
# --------------------------------------------------------------------------------------
FLAT_UP = "flat in Blender XY (normal +Z) -> lies flat on the ground in Roblox (normal +Y)"
MESHES = [
    dict(name="vfx_crescent_flat", build=build_crescent_flat, expect="flat", shading="smooth",
         uv="U along the arc (0 = left tip, 1 = right tip, clockwise seen from the normal side); V inner edge 0 -> outer edge 1",
         use="slash crescent lying in the swing plane; scroll a strip texture along U (OffsetStudsU) for the sweep",
         up=FLAT_UP + "; arc middle points to Roblox -Z (front)"),
    dict(name="vfx_crescent_wedge", build=build_crescent_wedge, expect="closed", shading="smooth (sharp rims)",
         uv="U along the arc; V wraps the cross-section: top inner 0 -> top outer 0.42 -> outer wall -> bottom outer 0.58 -> bottom inner 1 (use V-mirrored textures)",
         use="slash with a thick outer leading edge that catches light and reads from the side",
         up=FLAT_UP + "; arc middle points to Roblox -Z (front)"),
    dict(name="vfx_crescent_wide", build=build_crescent_wide, expect="flat", shading="smooth",
         uv="U along the 220 degree arc (clockwise seen from the normal side); V inner 0 -> outer 1",
         use="big sweeping slash / spin attack", up=FLAT_UP + "; arc middle points to Roblox -Z (front)"),
    dict(name="vfx_ring_flat", build=build_ring_flat, expect="flat", shading="smooth",
         uv="U around (clockwise seen from +Z, seam at +X); V inner (r 0.78) 0 -> outer (r 1) 1",
         use="ground shockwave ring; tween Size up and Transparency to 1", up=FLAT_UP),
    dict(name="vfx_ring_band", build=build_ring_band, expect="radial", shading="smooth",
         uv="U around (counter-clockwise seen from +Z, seam at +X); V bottom 0 -> top 1",
         use="vertical shock wall / aura band rising from the ground", up="height axis Blender Z -> Roblox Y"),
    dict(name="vfx_disc", build=build_disc, expect="flat", shading="smooth",
         uv="polar: U around (clockwise seen from +Z, seam at +X); V centre 0 -> rim 1",
         use="radial glow / portal disc with radial strip textures", up=FLAT_UP),
    dict(name="vfx_disc_planar", build=build_disc_planar, expect="flat", shading="smooth",
         uv="planar: U = (x+1)/2, V = (y+1)/2 (Blender XY); whole disc fills 0..1",
         use="decal-like ground textures (magic circles, cracks)", up=FLAT_UP),
    dict(name="vfx_dome", build=build_dome, expect="outward", shading="smooth",
         uv="U around (counter-clockwise seen from the pole, seam at +X); V rim 0 -> pole 1",
         use="shield / explosion dome; rim sits on the ground at the origin", up="pole along Blender +Z -> Roblox +Y"),
    dict(name="vfx_sphere", build=build_sphere, expect="closed_open", shading="smooth",
         uv="U around (counter-clockwise from above, seam at +X); V south pole 0 -> north pole 1",
         use="orb shells, energy balls; spin it so U-scrolling textures flow", up="poles on Blender Z -> Roblox Y"),
    dict(name="vfx_cone_swirl", build=build_cone_swirl, expect="radial", shading="smooth",
         uv="U around, sheared: U = around + V, so U spans 0..2 and a horizontally tiling texture spirals one full turn bottom->top (texture must wrap); V bottom (r 0.35) 0 -> top (r 1) 1",
         use="tornado / funnel / charge-up swirl; scroll U to spin", up="height axis Blender Z -> Roblox Y (wide end up)"),
    dict(name="vfx_spiral_ribbon", build=build_spiral_ribbon, expect="radial", shading="smooth",
         uv="U along the ribbon (0 = bottom end, 1 = top end, 2 counter-clockwise turns); V bottom edge 0 -> top edge 1",
         use="spiral aura / wind wrap around a character; scroll U for flow", up="helix axis Blender Z -> Roblox Y"),
    dict(name="vfx_tube", build=build_tube, expect="radial", shading="smooth",
         uv="U along the length (z -1 -> +1); V around (clockwise seen from +Z, seam at +X)",
         use="beams, lasers, wind tunnels; scroll U along the beam", up="length axis Blender Z -> Roblox Y; rotate the part to aim it"),
    dict(name="vfx_spike", build=build_spike, expect="closed", shading="flat",
         uv="sides: U around the 6 faces, V base (0.12) -> tip (1); base cap in the corner square u,v < 0.11",
         use="ground spikes / crystal eruptions; base at the origin so it can grow by Size Y", up="length Blender +Z -> Roblox +Y (base at origin)"),
    dict(name="vfx_shard_a", build=build_shard_a, expect="closed", shading="flat",
         uv="smart-projected islands packed in 0..1 (no flow direction)", use="ice / glass / crystal debris", up="long axis Blender Z -> Roblox Y"),
    dict(name="vfx_shard_b", build=build_shard_b, expect="closed", shading="flat",
         uv="smart-projected islands packed in 0..1 (no flow direction)", use="broken shard debris", up="long axis Blender Z -> Roblox Y"),
    dict(name="vfx_shard_c", build=build_shard_c, expect="closed", shading="flat",
         uv="smart-projected islands packed in 0..1 (no flow direction)", use="flat blade-like shard debris", up="long axis Blender Z -> Roblox Y"),
    dict(name="vfx_rock_a", build=build_rock_a, expect="closed", shading="flat",
         uv="smart-projected islands packed in 0..1", use="ground-slam rock chunks", up="flattest axis Blender Z -> Roblox Y"),
    dict(name="vfx_rock_b", build=build_rock_b, expect="closed", shading="flat",
         uv="smart-projected islands packed in 0..1", use="ground-slam rock chunks", up="flattest axis Blender Z -> Roblox Y"),
    dict(name="vfx_quad", build=build_quad, expect="flat", shading="smooth", views4=True,
         uv="planar: U = (x+1)/2, V = (y+1)/2 (Blender XY); the whole square fills 0..1",
         use="flat carrier for Kit.decal drawings (lane markings, impact frames, scorch strips); set a Vector3 Scale for a rectangle",
         up=FLAT_UP),
    dict(name="vfx_wave_blade", build=build_wave_blade, expect="closed", shading="smooth (sharp lower and upper edge)", views4=True,
         uv="U along the length (0 = tail at the origin, 1 = tip); V wraps the section: lower edge 0 -> one flank -> upper edge 0.5 -> other flank -> lower edge 1 (seam on the ground line; use strips that are symmetric in V)",
         use="body of a travelling shock wave or flying blade; origin at the tail on the ground line, so Scale0 -> Scale1 grows it forward along a lane",
         up="length Blender +Y -> the pivot's LookVector (tail at the origin, tip 1 unit ahead); height Blender +Z -> Roblox +Y; the lower edge is the ground line"),
    dict(name="vfx_arch_ribbon", build=build_arch_ribbon, expect="outward", shading="smooth", views4=True,
         uv="U along the arch (0 = foot at -X, 1 = foot at +X, over the crown); V inner edge 0 -> outer edge 1",
         use="tall arch, claw or rib of energy standing over a lane; origin on the ground midway between the feet",
         up="arch plane Blender XZ -> stands upright across the pivot's LookVector; crown at Roblox +Y 1; the outer edge sweeps toward the front"),
    dict(name="vfx_crescent_shell", build=build_crescent_shell, expect="outward", shading="smooth", views4=True,
         uv="U along the 220 degree arc (clockwise seen from the normal side); V inner 0 -> outer 1 (as vfx_crescent_wide)",
         use="slash crescent with depth: the crescent_wide outline on a sphere, so the cut still shows a curved body from the side and from behind",
         up=FLAT_UP + " with the inner edge raised (0.30 at the middle of the arc); arc middle points to Roblox -Z (front)"),
    dict(name="vfx_crystal_spike", build=build_crystal_spike, expect="closed", shading="flat", views4=True,
         uv="crystal strip layout: U base (0.02) -> tip (1), base cap fanned from its ring to U 0 at its centre; V = 6 equal bands, side facet k in "
            "[k/6, (k+1)/6] inset 0.004 on both sides, counted clockwise seen from the tip (facet 0 faces Blender +X+Y); every facet's long edges lie on its "
            "band's borders up to the tip (tip facets are pinched: both borders meet at the tip)",
         use="ice stake / crystal eruption with designed facets for a 6-band strip texture (SurfaceAppearance); base at the origin, 2 tall like vfx_spike",
         up="length Blender +Z -> Roblox +Y (base at origin, tip at 2)"),
    dict(name="vfx_crystal_cluster", build=build_crystal_cluster, expect="closed", shading="flat", views4=True,
         uv="crystal strip layout stacked m = 4 times along V: sub-crystal j (0 = the tall one, 1 = toward Blender -X, 2 = toward +X+Y, 3 = toward -Y) in "
            "V [j/4, (j+1)/4], its 6 facets in equal bands of 1/24 inside that slot, inset 0.001 (tile the 6-band texture 4 times along V); "
            "U along each sub-crystal's own axis, 0.02 at its lowest point on the ground -> 1 at its own tip; ground cap fanned from the ground outline to U 0 at the origin",
         use="crystal cluster: one tall crystal and three smaller ones leaning outward from one base; base on the ground at the origin, 2 tall",
         up="height Blender +Z -> Roblox +Y (ground at the origin, tall tip at 2)"),
    dict(name="vfx_crystal_shard", build=build_crystal_shard, expect="closed", shading="flat", views4=True,
         uv="crystal strip layout as vfx_crystal_spike: U fractured end (0.02 at its lowest corner) -> sharp end (1); V = 6 equal bands; the slanted "
            "fracture face is fanned from its ring (U 0.02 .. about 0.29) to U 0 at its centre",
         use="broken crystal fragment for debris and for stubs left in a wall; fractured end at the origin, 2 long",
         up="length Blender +Z -> Roblox +Y (fractured end at origin, sharp end at 2)"),
    dict(name="vfx_crystal_lance", build=build_crystal_lance, expect="closed", shading="flat", views4=True,
         uv_shared="the three barbs lie inside body bands 1, 5 and 3 on purpose (both flanks of a barb fill the band)",
         uv="crystal strip layout as vfx_crystal_spike for the body: U butt (0.02) -> tip (1), V = 6 equal bands; barbs: U along the barb from its root "
            "(about 0.2 where it leaves the body) -> barb tip (1), each flank fills one whole body band (barb at 0 degrees: band 1, 105 degrees: band 5, "
            "230 degrees: band 3) with the leading and the trailing edge on the band's borders and the ridge on its middle",
         use="flying crystal projectile: slim shaft, spearhead widest at 70 % of the length, three unequal swept-back barbs that show the roll; butt at the origin, tip at 2",
         up="length Blender +Z -> Roblox +Y (butt at origin, tip at 2); barb angles are measured from Blender +X toward +Y"),
    dict(name="katana", build=build_katana, expect="closed", shading="smooth with sharp edges (blade facets, rims)",
         uv="smart-projected (for optional textures); colour comes from vertex colours (corner domain, sRGB)",
         use="prop; grip point (handle middle) at the origin, blade along +Z (Roblox +Y), cutting edge toward Blender -Y (Roblox +Z)",
         up="blade along Blender +Z -> Roblox +Y; edge Blender -Y -> Roblox +Z", prop=True),
]
VIEWS4 = {m["name"] for m in MESHES if m.get("views4")}  # these also get a side and a front tile (sheets.py: meshes_views_NN.jpg)


# --------------------------------------------------------------------------------------
# Object creation, cleanup, validation, export
# --------------------------------------------------------------------------------------
def to_object(b, name):
    bm = bmesh.new()
    verts = [bm.verts.new(c) for c in b.co]
    bm.verts.ensure_lookup_table()
    uvl = bm.loops.layers.uv.new("UVMap")
    coll = bm.loops.layers.color.new("Col") if any(f[3] is not None for f in b.faces) else None
    dup = 0
    for vids, uvs, smooth, col in b.faces:
        try:
            f = bm.faces.new([verts[i] for i in vids])
        except ValueError:
            dup += 1
            continue
        f.smooth = smooth
        for loop, uv in zip(f.loops, uvs):
            loop[uvl].uv = uv
            if coll is not None:
                c = col or (1, 1, 1)
                loop[coll] = (c[0], c[1], c[2], 1.0)
    bm.edges.ensure_lookup_table()
    for a, c in b.sharp:
        e = bm.edges.get((verts[a], verts[c]))
        if e:
            e.smooth = False
    loose = [v for v in bm.verts if not v.link_faces]
    if loose:
        bmesh.ops.delete(bm, geom=loose, context="VERTS")
    if b.recalc:
        bmesh.ops.recalc_face_normals(bm, faces=list(bm.faces))
    me = bpy.data.meshes.new(name)
    bm.to_mesh(me)
    bm.free()
    if coll is not None:
        me.color_attributes.active_color = me.color_attributes["Col"]
        me.color_attributes.render_color_index = me.color_attributes.active_color_index
    obj = bpy.data.objects.new(name, me)
    bpy.context.scene.collection.objects.link(obj)
    if b.smart_uv:
        smart_uv(obj)
    return obj, dup


def activate(obj):
    bpy.context.view_layer.update()
    for o in bpy.context.scene.objects:
        if o is not None and o is not obj:
            o.select_set(False)
    obj.select_set(True)
    bpy.context.view_layer.objects.active = obj


def smart_uv(obj):
    activate(obj)
    bpy.ops.object.mode_set(mode="EDIT")
    bpy.ops.mesh.select_all(action="SELECT")
    bpy.ops.uv.smart_project(angle_limit=math.radians(60), island_margin=0.02)
    bpy.ops.object.mode_set(mode="OBJECT")


def cleanup(obj):
    """Fix what validation would complain about: doubles, degenerate faces, inverted closed meshes."""
    me = obj.data
    bm = bmesh.new()
    bm.from_mesh(me)
    nv = len(bm.verts)
    bmesh.ops.remove_doubles(bm, verts=list(bm.verts), dist=1e-6)
    merged = nv - len(bm.verts)
    nf = len(bm.faces)
    bmesh.ops.dissolve_degenerate(bm, edges=list(bm.edges), dist=1e-7)
    degenerate = nf - len(bm.faces)
    bm.to_mesh(me)
    bm.free()
    return dict(merged_doubles=merged, removed_degenerate=degenerate)


def signed_volume(me):
    me.calc_loop_triangles()
    co = np.array([v.co[:] for v in me.vertices])
    tri = np.array([t.vertices[:] for t in me.loop_triangles])
    a, b, c = co[tri[:, 0]], co[tri[:, 1]], co[tri[:, 2]]
    return float(np.einsum("ij,ij->i", a, np.cross(b, c)).sum() / 6.0)


def uv_overlap_pixels(me, res=512):
    me.calc_loop_triangles()
    uvd = me.uv_layers.active.data
    tris = np.array([[uvd[l].uv[:] for l in t.loops] for t in me.loop_triangles])
    lo, hi = tris.reshape(-1, 2).min(0), tris.reshape(-1, 2).max(0)
    span = max(hi - lo)
    cnt = np.zeros((res, res), np.int32)
    px = lambda a: (a - lo) / span * res
    for t in tris:
        p = px(t)
        x0, y0 = np.floor(p.min(0)).astype(int)
        x1, y1 = np.ceil(p.max(0)).astype(int)
        x0, y0, x1, y1 = max(x0, 0), max(y0, 0), min(x1, res), min(y1, res)
        if x1 <= x0 or y1 <= y0:
            continue
        gx, gy = np.meshgrid(np.arange(x0, x1) + 0.37, np.arange(y0, y1) + 0.41)
        (ax, ay), (bx, by), (cx, cy) = p
        d = (by - cy) * (ax - cx) + (cx - bx) * (ay - cy)
        if abs(d) < 1e-12:
            continue
        l1 = ((by - cy) * (gx - cx) + (cx - bx) * (gy - cy)) / d
        l2 = ((cy - ay) * (gx - cx) + (ax - cx) * (gy - cy)) / d
        l3 = 1 - l1 - l2
        inside = (l1 > 1e-9) & (l2 > 1e-9) & (l3 > 1e-9)
        cnt[y0:y1, x0:x1] += inside
    return int((cnt > 1).sum()), int((cnt > 0).sum())


def validate(obj, spec):
    me = obj.data
    bm = bmesh.new()
    bm.from_mesh(me)
    bm.verts.ensure_lookup_table()
    nonman = sum(1 for e in bm.edges if len(e.link_faces) > 2)
    boundary = sum(1 for e in bm.edges if len(e.link_faces) == 1)
    wire = sum(1 for e in bm.edges if len(e.link_faces) == 0)
    zero = sum(1 for f in bm.faces if f.calc_area() < 1e-9)
    kd = KDTree(len(bm.verts))
    for v in bm.verts:
        kd.insert(v.co, v.index)
    kd.balance()
    doubles = sum(1 for v in bm.verts if len(kd.find_range(v.co, 1e-6)) > 1)
    uvl = bm.loops.layers.uv.active
    flipped, uvs = 0, []
    for f in bm.faces:
        pts = [l[uvl].uv.copy() for l in f.loops]
        uvs += pts
        area = sum(pts[i].x * pts[(i + 1) % len(pts)].y - pts[(i + 1) % len(pts)].x * pts[i].y for i in range(len(pts)))
        if area <= 1e-12:
            flipped += 1
    uva = np.array([p[:] for p in uvs])
    exp = spec["expect"]
    bad_normals = 0
    if exp == "flat":
        bad_normals = sum(1 for f in bm.faces if f.normal.z <= 0.5)
    elif exp == "radial":
        bad_normals = sum(1 for f in bm.faces if f.normal.x * f.calc_center_median().x + f.normal.y * f.calc_center_median().y <= 0)
    elif exp in ("outward", "closed_open"):
        bad_normals = sum(1 for f in bm.faces if f.normal.dot(f.calc_center_median()) <= 0)
    tris = sum(len(f.verts) - 2 for f in bm.faces)
    nverts, nfaces = len(bm.verts), len(bm.faces)
    bm.free()
    vol = signed_volume(me)
    if exp == "closed" and (boundary or vol <= 0):
        bad_normals += 1
    ov, cov = uv_overlap_pixels(me)
    co = np.array([v.co[:] for v in me.vertices])
    lo, hi = co.min(0), co.max(0)
    rep = dict(
        tris=tris, verts=nverts, faces=nfaces,
        non_manifold_edges=nonman, boundary_edges=boundary, wire_edges=wire,
        zero_area_faces=zero, doubled_verts=doubles,
        uv_min=[round(float(x), 4) for x in uva.min(0)], uv_max=[round(float(x), 4) for x in uva.max(0)],
        flipped_uv_faces=flipped, uv_overlap_px=ov, uv_coverage_px=cov,
        bad_normal_faces=bad_normals, signed_volume=round(vol, 5),
        bbox_min=[round(float(x), 4) for x in lo], bbox_max=[round(float(x), 4) for x in hi],
    )
    problems = []
    if nonman: problems.append("non-manifold edges")
    if exp == "closed" and boundary: problems.append("open edges on a closed mesh")
    if wire: problems.append("wire edges")
    if zero: problems.append("zero-area faces")
    if doubles: problems.append("doubled verts")
    if flipped: problems.append("flipped UV faces")
    if ov > 0.001 * max(cov, 1):
        if spec.get("uv_shared"):  # per-mesh option: islands share texture space on purpose; recorded, not a problem
            rep["uv_shared"] = spec["uv_shared"]
        else:
            problems.append("overlapping UVs")
    if bad_normals: problems.append("normals not outward")
    out_of_range = (uva.min() < -1e-4) or (uva.max() > 1 + 1e-4)
    if out_of_range and spec["name"] != "vfx_cone_swirl": problems.append("UVs outside 0..1")
    rep["problems"] = problems
    return rep


def fbx_check(path):
    """Read the exported FBX back (raw vertex array) to confirm axes and units."""
    try:
        try:
            from io_scene_fbx import parse_fbx
        except ImportError:
            import addon_utils
            addon_utils.enable("io_scene_fbx")
            from io_scene_fbx import parse_fbx
        root, _ = parse_fbx.parse(path)
        find = lambda e, k: [x for x in e.elems if x.id == k]
        geo = find(find(root, b"Objects")[0], b"Geometry")[0]
        v = np.array(find(geo, b"Vertices")[0].props[0]).reshape(-1, 3)
        unit = None
        for p in find(find(find(root, b"GlobalSettings")[0], b"Properties70")[0], b"P"):
            if p.props[0] == b"UnitScaleFactor":
                unit = float(p.props[4])
        models = find(find(root, b"Objects")[0], b"Model")
        rot = None
        for m in models:
            for p in find(find(m, b"Properties70")[0], b"P"):
                if p.props[0] in (b"Lcl Rotation",):
                    rot = [round(float(x), 4) for x in p.props[4:7]]
        return dict(file_bbox_min=[round(float(x), 4) for x in v.min(0)], file_bbox_max=[round(float(x), 4) for x in v.max(0)],
                    unit_scale_factor=unit, model_rotation=rot or [0, 0, 0])
    except Exception as ex:  # keep the build going
        return dict(error=repr(ex))


def export_fbx(obj, path):
    activate(obj)
    bpy.ops.export_scene.fbx(
        filepath=path, use_selection=True, object_types={"MESH"},
        axis_forward=AXIS_FORWARD, axis_up=AXIS_UP, bake_space_transform=True,
        apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", global_scale=1.0,
        mesh_smooth_type="FACE", use_mesh_modifiers=True, use_triangles=True,
        add_leaf_bones=False, bake_anim=False, colors_type="SRGB", use_custom_props=False,
        path_mode="AUTO", embed_textures=False)


# --------------------------------------------------------------------------------------
# Preview tiles (Workbench)
# --------------------------------------------------------------------------------------
def uv_flow_image(n=512):
    u = (np.arange(n) + 0.5) / n
    U, V = np.meshgrid(u, u)  # rows = V (Blender images start bottom-left)
    h = 0.8 * U
    i = np.floor(h * 6).astype(int) % 6
    f = h * 6 - np.floor(h * 6)
    p, q, t = np.zeros_like(h), 1 - f, f
    one = np.ones_like(h)
    r = np.choose(i, [one, q, p, p, t, one])
    g = np.choose(i, [t, one, one, q, p, p])
    b = np.choose(i, [p, p, t, one, one, q])
    rgb = np.stack([r, g, b], -1) * (0.30 + 0.70 * V)[..., None]
    # grid every 1/8 U and 1/4 V
    gu = np.abs(((U * 8) % 1) - 0.5) > 0.47
    gv = np.abs(((V * 4) % 1) - 0.5) > 0.47
    rgb[gu | gv] *= 0.25
    # chevrons pointing +U in every cell
    a, c = (U * 8) % 1, (V * 4) % 1
    chev = (np.abs((a - (0.68 - 0.55 * np.abs(c - 0.5)))) < 0.045) & (np.abs(c - 0.5) < 0.3)
    rgb[chev] = rgb[chev] * 0.15 + 0.85
    img = np.concatenate([rgb, np.ones_like(rgb[..., :1])], -1).astype(np.float32)
    im = bpy.data.images.new("uvflow", n, n, alpha=False)
    im.pixels.foreach_set(img.ravel())
    return im, img


def setup_render(tiles):
    sc = bpy.context.scene
    sc.render.engine = "BLENDER_WORKBENCH"
    sc.render.image_settings.file_format = "PNG"
    sc.render.resolution_percentage = 100
    try:
        sc.display.render_aa = "8"
    except Exception:
        pass
    sc.view_settings.view_transform = "Standard"
    sh = sc.display.shading
    sh.light = "STUDIO"
    sh.show_cavity = True
    sh.cavity_type = "BOTH"
    sh.show_object_outline = True
    sh.object_outline_color = (0.02, 0.02, 0.02)
    w = bpy.data.worlds.new("bg")
    w.color = (0.10, 0.105, 0.12)
    sc.world = w
    cam_data = bpy.data.cameras.new("cam")
    cam_data.type = "ORTHO"
    cam_data.clip_end = 200
    cam = bpy.data.objects.new("cam", cam_data)
    sc.collection.objects.link(cam)
    sc.camera = cam
    im, arr = uv_flow_image()
    im.filepath_raw = os.path.join(tiles, "_uvflow.png")
    im.file_format = "PNG"
    im.save()
    mat = bpy.data.materials.new("uvflow")
    try:
        mat.use_nodes = True
    except Exception:
        pass
    nt = mat.node_tree
    tex = nt.nodes.new("ShaderNodeTexImage")
    tex.image = im
    tex.extension = "REPEAT"
    bsdf = next(n for n in nt.nodes if n.type == "BSDF_PRINCIPLED")
    nt.links.new(tex.outputs["Color"], bsdf.inputs["Base Color"])
    nt.nodes.active = tex
    return cam, mat


def aim_camera(cam, obj, d, up_hint, w, h, margin=1.12):
    d = Vector(d).normalized()
    f = -d
    up_hint = Vector(up_hint)
    right = f.cross(up_hint)
    if right.length < 1e-6:
        right = f.cross(Vector((0, 1, 0)))
    right.normalize()
    up = right.cross(f).normalized()
    co = [obj.matrix_world @ v.co for v in obj.data.vertices]
    xs = [right.dot(p) for p in co]
    ys = [up.dot(p) for p in co]
    zs = [d.dot(p) for p in co]
    cx, cy = (min(xs) + max(xs)) / 2, (min(ys) + max(ys)) / 2
    ex, ey = (max(xs) - min(xs)) * margin, (max(ys) - min(ys)) * margin
    cam.data.ortho_scale = max(ex, ey * w / h) if w >= h else max(ey, ex * h / w)
    pos = right * cx + up * cy + d * (max(zs) + 20)
    m = Matrix((right, up, d)).transposed().to_4x4()
    m.translation = pos
    cam.matrix_world = m
    sc = bpy.context.scene
    sc.render.resolution_x, sc.render.resolution_y = w, h


def render_tile(path):
    bpy.context.scene.render.filepath = path
    bpy.ops.render.render(write_still=True)


def render_previews(objs, tiles):
    os.makedirs(tiles, exist_ok=True)
    cam, mat = setup_render(tiles)
    sh = bpy.context.scene.display.shading
    for name, obj in objs.items():
        for o in objs.values():
            o.hide_render = o is not obj
        if name == "katana":
            sh.color_type = "VERTEX"
            views = [("side", (1, 0, 0), (0, 1, 0), 1500, 360), ("spine", (0, 1, 0), (1, 0, 0), 1500, 300),
                     ("34", (0.75, -0.5, 0.45), (0, 1, 0), 1500, 420), ("far", (0.75, -0.5, 0.45), (0, 1, 0), 190, 54)]
        else:
            obj.data.materials.clear()
            obj.data.materials.append(mat)
            sh.color_type = "TEXTURE"
            views = [("34", (0.9, -1.3, 1.0), (0, 0, 1), 300, 300), ("top", (0, 0, 1), (0, 1, 0), 300, 300)]
            if name in VIEWS4:  # side (camera on +X) and front (camera on +Y, looking back along the lane)
                views += [("side", (1, 0, 0), (0, 0, 1), 300, 300), ("front", (0, 1, 0), (0, 0, 1), 300, 300)]
        for view, d, up, w, h in views:
            aim_camera(cam, obj, d, up, w, h)
            render_tile(os.path.join(tiles, f"{name}_{view}.png"))


# --------------------------------------------------------------------------------------
def main():
    argv = sys.argv[sys.argv.index("--") + 1:] if "--" in sys.argv else []
    ap = argparse.ArgumentParser()
    ap.add_argument("--only", default="")
    ap.add_argument("--out", default=DEFAULT_OUT)
    ap.add_argument("--render", default="")
    ap.add_argument("--no-export", action="store_true")
    args = ap.parse_args(argv)
    only = {s.strip() for s in args.only.split(",") if s.strip()}
    os.makedirs(args.out, exist_ok=True)

    # clean scene
    for o in list(bpy.data.objects):
        bpy.data.objects.remove(o, do_unlink=True)

    man_path = os.path.join(args.out, "manifest.json")
    manifest = {"meshes": {}}
    if os.path.exists(man_path):
        try:
            manifest = json.load(open(man_path, encoding="utf-8"))
        except Exception:
            pass
    manifest.update({
        "generator": "scripts/meshgen/make_meshes.py",
        "units": "1 Blender unit = main radius / half-length. Set MeshPart.Size at runtime; Roblox may rescale on import (see fbx.unit_scale_factor).",
        "export": dict(axis_forward=AXIS_FORWARD, axis_up=AXIS_UP, bake_space_transform=True, triangulated=True,
                       roblox_axes=ROBLOX_AXES),
    })
    order = [m["name"] for m in MESHES]
    objs, failed = {}, []
    for spec in MESHES:
        name = spec["name"]
        if only and name not in only:
            continue
        b = spec["build"]()
        obj, dup = to_object(b, name)
        fixes = cleanup(obj)
        fixes["duplicate_faces_skipped"] = dup
        rep = validate(obj, spec)
        objs[name] = obj
        entry = dict(
            file=f"{name}.fbx", kind="prop" if spec.get("prop") else "vfx", tris=rep["tris"], verts=rep["verts"],
            shading=spec["shading"], uv=spec["uv"], use=spec["use"], roblox_up=spec["up"],
            bbox_blender=dict(min=rep["bbox_min"], max=rep["bbox_max"],
                              size=[round(a - c, 4) for a, c in zip(rep["bbox_max"], rep["bbox_min"])]),
            bbox_roblox_xyz=dict(min=[rep["bbox_min"][0], rep["bbox_min"][2], -rep["bbox_max"][1]],
                                 max=[rep["bbox_max"][0], rep["bbox_max"][2], -rep["bbox_min"][1]]),
            validation={k: v for k, v in rep.items() if k not in ("bbox_min", "bbox_max")}, fixes=fixes,
        )
        if spec.get("views4"):
            entry["views4"] = True
        if not args.no_export:
            path = os.path.join(args.out, f"{name}.fbx")
            export_fbx(obj, path)
            entry["fbx"] = fbx_check(path)
        manifest["meshes"][name] = entry
        status = "OK" if not rep["problems"] else "PROBLEMS: " + ", ".join(rep["problems"])
        if rep["problems"]:
            failed.append(name)
        print(f"[meshgen] {name:20s} tris {rep['tris']:5d} verts {rep['verts']:5d} uv {rep['uv_min']}..{rep['uv_max']} "
              f"flipUV {rep['flipped_uv_faces']} ovl {rep['uv_overlap_px']} nonman {rep['non_manifold_edges']} "
              f"zero {rep['zero_area_faces']} dbl {rep['doubled_verts']} badN {rep['bad_normal_faces']} fixes {fixes} -> {status}")
    # one combined file with every VFX mesh (not the props): one upload gives one Model asset holding all MeshParts
    if not args.no_export and not only:
        kit = [o for n, o in objs.items() if manifest["meshes"][n]["kind"] == "vfx"]
        bpy.ops.object.select_all(action="DESELECT")
        for o in kit:
            o.hide_set(False)
            o.select_set(True)
        bpy.context.view_layer.objects.active = kit[0]
        kit_path = os.path.join(args.out, "vfx_mesh_kit.fbx")
        bpy.ops.export_scene.fbx(
            filepath=kit_path, use_selection=True, object_types={"MESH"},
            axis_forward=AXIS_FORWARD, axis_up=AXIS_UP, bake_space_transform=True,
            apply_unit_scale=True, apply_scale_options="FBX_SCALE_UNITS", global_scale=1.0,
            mesh_smooth_type="FACE", use_mesh_modifiers=True, use_triangles=True,
            add_leaf_bones=False, bake_anim=False, colors_type="SRGB", use_custom_props=False,
            path_mode="AUTO", embed_textures=False)
        manifest["kit"] = dict(file="vfx_mesh_kit.fbx", meshes=[o.name for o in kit],
                               note="all VFX meshes share the origin; vfx_sphere's bounding-box centre is the origin, "
                                    "so after import its CFrame is the kit's origin frame")
        print(f"[meshgen] kit -> {kit_path} ({len(kit)} meshes)")
    manifest["meshes"] = {k: manifest["meshes"][k] for k in order if k in manifest["meshes"]}
    manifest["order"] = order
    with open(man_path, "w", encoding="utf-8") as fh:
        json.dump(manifest, fh, indent=2)
    print(f"[meshgen] manifest -> {man_path}; {len(objs)} built, problems in: {failed or 'none'}")
    if args.render:
        render_previews(objs, args.render)
        print(f"[meshgen] tiles -> {args.render}")


if __name__ == "__main__":
    main()
