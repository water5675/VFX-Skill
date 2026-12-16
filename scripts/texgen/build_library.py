"""Build the starter texture library.

    python build_library.py                       # everything
    python build_library.py --only slash_arc,flame_8x8
    python build_library.py --out D:/somewhere --jobs 6 --no-sheets

Writes <out>/<name>.png, <out>/manifest.json and contact sheets in <out>/_sheets/.
"""
from __future__ import annotations

import argparse
import json
import math
import os
import sys
import time
from multiprocessing import Pool

import numpy as np
import cv2

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
DEFAULT_OUT = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "textures"))

# (texture name, recipe, params, seed)
LIBRARY = [
    ("slash_arc", "slash_arc", {}, 11),
    ("slash_sweep_4x4", "slash_sweep_4x4", {}, 12),
    ("slash_toon_4x4", "slash_toon_4x4", {}, 13),
    ("speedline_strip", "speedline_strip", {}, 14),
    ("speedline_4x4", "speedline_4x4", {}, 15),
    ("impact_burst_4x4", "impact_burst_4x4", {}, 21),
    ("spike_ring_4x4", "spike_ring_4x4", {}, 22),
    ("star_flare_4pt", "star_flare", {"points": 4}, 23),
    ("star_flare_6pt", "star_flare", {"points": 6}, 24),
    ("needle", "needle", {}, 25),
    ("soft_glow", "soft_glow", {}, 26),
    ("hard_glow", "hard_glow", {}, 27),
    ("glint_4x4", "glint_4x4", {}, 28),
    ("shockwave_ring", "shockwave_ring", {}, 31),
    ("ring_expand_4x4", "ring_expand_4x4", {}, 32),
    ("ring_double", "ring_double", {}, 33),
    ("ground_crack_decal", "ground_crack_decal", {}, 34),
    ("smoke_puff_8x8", "smoke_puff_8x8", {}, 41),
    ("toon_smoke_4x4", "toon_smoke_4x4", {}, 42),
    ("cloud_soft", "cloud_soft", {}, 43),
    ("dust_specks", "dust_specks", {}, 44),
    ("flame_8x8", "flame_8x8", {}, 51),
    ("flame_toon_4x4", "flame_toon_4x4", {}, 52),
    ("flame_strip", "flame_strip", {}, 53),
    ("energy_strip", "energy_strip", {}, 54),
    ("plasma_strip", "plasma_strip", {}, 55),
    ("caustic_strip", "caustic_strip", {}, 56),
    ("lightning_4x4", "lightning_4x4", {}, 61),
    ("lightning_strip", "lightning_strip", {}, 62),
    ("arc_ring_4x4", "arc_ring_4x4", {}, 63),
    ("sparks_sheet_4x4", "sparks_sheet_4x4", {}, 71),
    ("shards_4x4", "shards_4x4", {}, 72),
    ("rock_chunks_2x2", "rock_chunks_2x2", {}, 73),
    ("ember_dots", "ember_dots", {}, 74),
    ("magic_circle_arcane", "magic_circle", {"preset": "arcane"}, 81),
    ("magic_circle_tech", "magic_circle", {"preset": "tech"}, 82),
    ("magic_circle_sun", "magic_circle", {"preset": "sun"}, 83),
    ("rune_glyphs_4x4", "rune_glyphs_4x4", {}, 84),
    ("vortex_swirl", "vortex_swirl", {}, 85),
    ("portal_disc", "portal_disc", {}, 86),
    ("orb_core", "orb_core", {}, 87),
    ("orb_shell_8x8", "orb_shell_8x8", {}, 88),
    ("ice_shard", "ice_shard", {}, 91),
    ("ice_crystal_burst_4x4", "ice_crystal_burst_4x4", {}, 92),
    ("frost_ring", "frost_ring", {}, 93),
    ("water_splash_4x4", "water_splash_4x4", {}, 94),
    ("droplet", "droplet", {}, 95),
    ("bubble", "bubble", {}, 96),
    ("wind_wisp_4x4", "wind_wisp_4x4", {}, 97),
    ("leaf_petal", "leaf_petal", {}, 98),
    ("holy_ray_strip", "holy_ray_strip", {}, 99),
    ("feather", "feather", {}, 100),
    ("heal_plus_glint", "heal_plus_glint", {}, 101),
    ("dark_tendril_4x4", "dark_tendril_4x4", {}, 102),
    ("void_smoke_8x8", "void_smoke_8x8", {}, 103),
    ("trail_soft", "trail_soft", {}, 111),
    ("trail_streaked", "trail_streaked", {}, 112),
    ("trail_flame", "trail_flame", {}, 113),
    ("trail_tapered_toon", "trail_tapered_toon", {}, 114),
    # hero set (bold, cel-shaded, fills the cell) ------------------------------------
    ("slash_crescent_bold_4x4", "slash_crescent_bold_4x4", {}, 201),
    ("slash_smear_4x4", "slash_smear_4x4", {}, 202),
    ("speedlines_linear_4x4", "speedlines_linear_4x4", {}, 203),
    ("speedlines_radial_4x4", "speedlines_radial_4x4", {}, 204),
    ("impact_flash_toon_4x4", "impact_flash_toon_4x4", {}, 205),
    ("shockwave_rough_4x4", "shockwave_rough_4x4", {}, 206),
    ("explosion_toon_4x4", "explosion_toon_4x4", {}, 211),
    ("explosion_smoke_toon_4x4", "explosion_smoke_toon_4x4", {}, 212),
    ("fire_burst_radial_4x4", "fire_burst_radial_4x4", {}, 213),
    ("scorch_decal", "scorch_decal", {}, 214),
    ("debris_chunks_4x4", "debris_chunks_4x4", {}, 215),
    ("light_pillar", "light_pillar", {}, 216),
    ("ray_fan", "ray_fan", {}, 217),
    ("aura_flame_wisp_4x4", "aura_flame_wisp_4x4", {}, 221),
    ("aura_streak_rise", "aura_streak_rise", {}, 222),
    ("ground_aura_ring", "ground_aura_ring", {}, 223),
    ("energy_arc_4x4", "energy_arc_4x4", {}, 224),
    ("orb_plasma_8x8", "orb_plasma_8x8", {}, 231),
    ("gyro_ring", "gyro_ring", {}, 232),
    ("ice_burst_toon_4x4", "ice_burst_toon_4x4", {}, 241),
    ("frost_mist_4x4", "frost_mist_4x4", {}, 242),
    ("ice_trail_strip", "ice_trail_strip", {}, 243),
]

# Length-wise twins for Beams and Trails.  Roblox draws a texture's X axis ACROSS the width of a Beam or Trail and its
# Y axis along the length (measured: evidence/tests/AXIS/axis_particle_beam_trail_top.jpg), so a strip that flows along
# X draws sideways there.  "<name>_v" is the same picture transposed (same recipe and seed): 256 x 1024, flowing along Y,
# top of the image at Attachment0 of a Beam and at the head of a Trail.  The X-flowing original stays for mesh surfaces
# and decals that scroll along U.
STRIPS_V = ["speedline_strip", "flame_strip", "energy_strip", "plasma_strip", "caustic_strip", "lightning_strip",
            "holy_ray_strip", "trail_soft", "trail_streaked", "trail_flame", "trail_tapered_toon", "ice_trail_strip"]
LIBRARY += [(n + "_v", r, p, s) for n, r, p, s in list(LIBRARY) if n in STRIPS_V]

# Inked set (1.1.0 pass 2c, recipes/inked.py): drawn 256 x 1024 for Beams from the start (no X-flowing twin), plus the
# tick dial.  Sheet and measured fractions: build_inked_set.py.
LIBRARY += [
    ("ink_bolt_a", "ink_bolt", {"shape": "a"}, 301),
    ("ink_bolt_b", "ink_bolt", {"shape": "b"}, 302),
    ("ink_bolt_c", "ink_bolt", {"shape": "c"}, 303),
    ("ink_bolt_tip", "ink_bolt_tip", {}, 304),
    ("ink_seg", "ink_seg", {}, 305),
    ("tick_dial", "tick_dial", {}, 306),
]


def _work(job):
    name, rname, params, seed, out = job
    from vfxtex.recipes import load_all
    from vfxtex import core, checks
    reg = load_all()
    meta = dict(reg[rname])
    vert = name.endswith("_v") and name[:-2] in STRIPS_V
    t0 = time.time()
    img = meta["fn"](seed=seed, **params)
    if vert:
        img = np.ascontiguousarray(np.transpose(img, (1, 0, 2)))
        meta["axis"] = "v" if meta["axis"] == "u" else meta["axis"]
    dt = time.time() - t0
    path = os.path.join(out, name + ".png")
    core.save_png(path, img)
    img = core.load_png(path)
    h, w = img.shape[:2]
    res = {"name": name, "recipe": rname, "params": params, "seed": seed, "size": [w, h],
           "seconds": round(dt, 2)}
    if vert:
        res["transposed"] = True
    chk = {"dark_fringe_fraction": round(checks.dark_fringe_fraction(img), 4)}
    if meta["kind"] == "flipbook":
        g = meta["grid"]
        chk["cell_margin_max_alpha"] = round(checks.cell_margin_max(img, g), 4)
        from vfxtex.flipbook import LAST_STATS
        chk["energy_cut_by_margin"] = LAST_STATS.get("clipped_by_margin_max")
        curve = checks.life_curve(img, g)
        peak = max(curve) + 1e-9
        chk["life_curve"] = [round(c / peak, 3) for c in curve]
        if meta["loop"]:
            chk["loop_ratio"] = round(checks.loop_ratio(img, g), 3)
        chk["continuity_spike"] = round(checks.continuity(img, g), 2)
    elif meta["kind"] == "strip":
        chk["wrap_ratio"] = round(checks.wrap_ratio(img, meta["axis"]), 3) if meta["axis"] else None
        chk["edge_max_alpha"] = round(checks.border_max(img, 0.01, {"u": "tb", "v": "lr"}.get(meta["axis"], "all")), 4)
    else:
        chk["border_max_alpha"] = round(checks.border_max(img, 0.01), 4)
    res["checks"] = chk
    return res


def _fit(img, P):
    h, w = img.shape[:2]
    s = min(P / w, P / h)
    nw, nh = max(1, int(round(w * s))), max(1, int(round(h * s)))
    return cv2.resize(img, (nw, nh), interpolation=cv2.INTER_AREA)


def _scene(P):
    y = np.linspace(0, 1, P, dtype=np.float32)[:, None, None]
    top = np.array([0.03, 0.035, 0.07], np.float32)
    bot = np.array([0.09, 0.07, 0.10], np.float32)
    sc = np.broadcast_to(top * (1 - y) + bot * y, (P, P, 3)).copy()
    sc[int(P * 0.78):, :, :] *= 0.6
    return sc


def _sky(P):
    y = np.linspace(0, 1, P, dtype=np.float32)[:, None, None]
    top = np.array([0.40, 0.66, 0.95], np.float32)
    bot = np.array([0.78, 0.89, 1.0], np.float32)
    return np.broadcast_to(top * (1 - y) + bot * y, (P, P, 3)).copy()


def panels(img, tint, P=188):
    """Four review panels: black, grey, tinted additive over dark scene, tinted alpha over sky."""
    small = _fit(img, P)
    h, w = small.shape[:2]
    oy, ox = (P - h) // 2, (P - w) // 2
    rgb, a = small[..., :3], small[..., 3:4]
    tint = np.array(tint, np.float32)
    out = []
    for kind in range(4):
        if kind == 0:
            bg = np.zeros((P, P, 3), np.float32)
        elif kind == 1:
            bg = np.full((P, P, 3), 0.5, np.float32)
        elif kind == 2:
            bg = _scene(P)
        else:
            bg = _sky(P)
        reg = bg[oy:oy + h, ox:ox + w]
        if kind < 2:
            reg[:] = rgb * a + reg * (1 - a)
        elif kind == 2:
            reg[:] = np.clip(reg + rgb * tint * a * 1.15, 0, 1)
        else:
            reg[:] = rgb * tint * a + reg * (1 - a)
        out.append(bg)
    return out


def contact_sheets(results, out, reg, per_sheet=12, P=188):
    sd = os.path.join(out, "_sheets")
    os.makedirs(sd, exist_ok=True)
    for f in os.listdir(sd):
        if f.endswith(".jpg"):
            os.remove(os.path.join(sd, f))
    from vfxtex import core
    gap, lab = 6, 18
    bw = 4 * P + 3 * 2
    cols = 2
    W = cols * bw + (cols + 1) * gap * 2
    pages = math.ceil(len(results) / per_sheet)
    for pg in range(pages):
        items = results[pg * per_sheet:(pg + 1) * per_sheet]
        rows = math.ceil(len(items) / cols)
        H = rows * (P + lab + gap) + gap
        sheet = np.full((H, W, 3), 0.13, np.float32)
        for k, r in enumerate(items):
            img = core.load_png(os.path.join(out, r["name"] + ".png"))
            tint = reg[r["recipe"]]["tint"]
            ps = panels(img, tint, P)
            rr, cc = divmod(k, cols)
            y0 = gap + rr * (P + lab + gap) + lab
            x0 = gap * 2 + cc * (bw + gap * 2)
            for j, p in enumerate(ps):
                sheet[y0:y0 + P, x0 + j * (P + 2):x0 + j * (P + 2) + P] = p
            g = reg[r["recipe"]]["grid"]
            info = f"{r['name']}  {r['size'][0]}x{r['size'][1]}" + (f"  f:{g[0]}x{g[1]}" if g else "")
            if reg[r["recipe"]]["kind"] == "strip":
                info += "  strip-" + str(r.get("strip_axis") or reg[r["recipe"]]["axis"])
            u8 = (sheet * 255).astype(np.uint8)
            cv2.putText(u8, info, (x0, y0 - 5), cv2.FONT_HERSHEY_SIMPLEX, 0.42, (230, 230, 230), 1, cv2.LINE_AA)
            sheet = u8.astype(np.float32) / 255
        path = os.path.join(sd, f"sheet_{pg + 1:02d}.jpg")
        cv2.imwrite(path, cv2.cvtColor((sheet * 255).astype(np.uint8), cv2.COLOR_RGB2BGR), [cv2.IMWRITE_JPEG_QUALITY, 90])


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=DEFAULT_OUT)
    ap.add_argument("--only", default="")
    ap.add_argument("--jobs", type=int, default=max(1, (os.cpu_count() or 2) - 1))
    ap.add_argument("--no-sheets", action="store_true")
    args = ap.parse_args()
    os.makedirs(args.out, exist_ok=True)
    from vfxtex.recipes import load_all
    reg = load_all()
    only = set(x for x in args.only.split(",") if x)
    lib = [e for e in LIBRARY if not only or e[0] in only or e[1] in only]
    t0 = time.time()
    jobs = [(n, r, p, s, args.out) for n, r, p, s in lib]
    # heaviest first for better packing
    with Pool(args.jobs) as pool:
        results = pool.map(_work, jobs, chunksize=1)
    total = time.time() - t0
    man_path = os.path.join(args.out, "manifest.json")
    old = {}
    if only and os.path.exists(man_path):
        with open(man_path) as f:
            old = {e["name"]: e for e in json.load(f)["textures"]}
    for r in results:
        m = reg[r["recipe"]]
        r.update({"kind": m["kind"], "flipbook_grid": f"{m['grid'][0]}x{m['grid'][1]}" if m["grid"] else None,
                  "flipbook_loops": m["loop"] if m["kind"] == "flipbook" else None,
                  "strip_axis": m["axis"], "intended_use": m["use"], "roblox": m["roblox"],
                  "suggested_tint_rgb": [round(c * 255) for c in m["tint"]],
                  "convention": "white+alpha, straight alpha, RGB bled under transparent pixels"})
        if r.get("transposed"):
            r["strip_axis"] = "v" if m["axis"] == "u" else m["axis"]
            r["intended_use"] = ("For Beams and Trails: flows along the length (image Y; top = Attachment0 of a Beam, "
                                 "the head of a Trail). " + m["use"])
        elif r["name"] in STRIPS_V:
            r["intended_use"] = (m["use"] + " This file flows along image X: use it on mesh surfaces and decals that "
                                 "scroll along U. On a Beam or Trail use " + r["name"] + "_v.")
        old[r["name"]] = r
    order = [e[0] for e in LIBRARY]
    allres = sorted(old.values(), key=lambda e: order.index(e["name"]) if e["name"] in order else 999)
    with open(man_path, "w") as f:
        json.dump({"generator": "texgen/vfxtex", "count": len(allres), "textures": allres}, f, indent=1)
    if not args.no_sheets:
        contact_sheets(allres, args.out, reg)
    for r in results:
        print(f"{r['name']:24s} {r['seconds']:6.1f}s  {json.dumps(r['checks'])[:200]}")
    print(f"built {len(results)} textures in {total:.1f}s with {args.jobs} jobs")


if __name__ == "__main__":
    main()
