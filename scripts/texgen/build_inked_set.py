r"""Inked set (1.1.0 pass 2c): build the six textures through the library, write their sheet and measure them.

    python build_inked_set.py                 # rebuild into ..\..\assets\textures\ (manifest merged), sheet, numbers
    python build_inked_set.py --no-build      # sheet and numbers from the files on disk
    python build_inked_set.py --out D:\tmp\tex

The textures are registered recipes (vfxtex/recipes/inked.py, rows in build_library.LIBRARY); this script only calls
`build_library.py --only ... --no-sheets` (the library's own sheet pass would delete sheet_storm_set.jpg and this
sheet), then writes `_sheets/sheet_inked_set.jpg` and `_sheets/inked_set_measured.json`.

Sheet panels per texture: on black, on mid-grey, tinted gold and alpha-blended over a sky, tinted cyan and
alpha-blended over a dark scene, and tinted gold ADDED over the dark scene (what LightEmission 1 does: the ink is
gone, which is why the strips want LightEmission 0).
"""
from __future__ import annotations

import argparse
import json
import os
import subprocess
import sys

import cv2
import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import build_library as BL  # noqa: E402
from vfxtex import core  # noqa: E402

NAMES = ["ink_bolt_a", "ink_bolt_b", "ink_bolt_c", "ink_bolt_tip", "ink_seg", "tick_dial"]
GOLD = np.array([1.0, 0.77, 0.16], np.float32)
CYAN = np.array([0.35, 0.85, 1.0], np.float32)


def _bg(kind, h, w):
    if kind == "black":
        return np.zeros((h, w, 3), np.float32)
    if kind == "grey":
        return np.full((h, w, 3), 0.5, np.float32)
    P = max(h, w)
    full = BL._sky(P) if kind == "sky" else BL._scene(P)
    return full[:h, :w].copy()


def _panels(img, h):
    ih, iw = img.shape[:2]
    w = max(1, round(iw * h / ih))
    small = cv2.resize(img, (w, h), interpolation=cv2.INTER_AREA)
    rgb, a = small[..., :3], small[..., 3:4]
    out = []
    for kind, tint, add in (("black", None, False), ("grey", None, False), ("sky", GOLD, False),
                            ("scene", CYAN, False), ("scene", GOLD, True)):
        bg = _bg(kind, h, w)
        col = rgb if tint is None else rgb * tint
        out.append(np.clip(bg + col * a, 0, 1) if add else col * a + bg * (1 - a))
    return out


def sheet(out):
    H = 512
    rows = []
    strips = []
    for n in NAMES[:5]:
        strips += _panels(core.load_png(os.path.join(out, n + ".png")), H) + [np.full((H, 10, 3), 0.13, np.float32)]
    rows.append(np.concatenate(strips, axis=1))
    dial = _panels(core.load_png(os.path.join(out, "tick_dial.png")), H)
    rows.append(np.concatenate(dial, axis=1))
    W = max(r.shape[1] for r in rows)
    lab = 22
    canvas = np.full((sum(r.shape[0] + lab for r in rows) + 6, W, 3), 0.13, np.float32)
    y = 0
    labels = ["ink_bolt_a | ink_bolt_b | ink_bolt_c | ink_bolt_tip | ink_seg  (each 256x1024: black, grey, gold over "
              "sky, cyan over dark, gold ADDED over dark = outline lost)",
              "tick_dial 1024x1024: black, grey, gold over sky, cyan over dark, gold added over dark"]
    u8 = None
    for r, text in zip(rows, labels):
        canvas[y + lab:y + lab + r.shape[0], :r.shape[1]] = r
        u8 = (canvas * 255).astype(np.uint8)
        cv2.putText(u8, text, (4, y + 16), cv2.FONT_HERSHEY_SIMPLEX, 0.45, (230, 230, 230), 1, cv2.LINE_AA)
        canvas = u8.astype(np.float32) / 255
        y += lab + r.shape[0]
    sd = os.path.join(out, "_sheets")
    os.makedirs(sd, exist_ok=True)
    path = os.path.join(sd, "sheet_inked_set.jpg")
    cv2.imwrite(path, cv2.cvtColor(u8, cv2.COLOR_RGB2BGR), [cv2.IMWRITE_JPEG_QUALITY, 92])
    return path


def measure_strip(img, middle=False):
    a = img[..., 3]
    lum = img[..., :3].mean(axis=2)
    solid = a > 0.5
    fill = solid & (lum > 0.5)
    ink = solid & (lum <= 0.5)
    h, w = a.shape
    # widths are read on rows where the stroke runs straight down: the first 2.5 % of a bolt strip (its lead-in),
    # the middle of the straight segment strip
    rows = list(range(int(h * 0.4), int(h * 0.6))) if middle else [r for r in range(4, int(h * 0.025)) if fill[r].any()]
    fw = float(np.median([fill[r].sum() for r in rows])) / w
    ow = float(np.median([ink[r].sum() for r in rows])) / w / 2
    cols = np.where(solid.any(axis=0))[0]
    rws = np.where(solid.any(axis=1))[0]
    return {"fill_width_frac": round(fw, 4), "outline_width_frac_each_side": round(ow, 4),
            "stroke_width_frac": round(fw + 2 * ow, 4),
            "drawn_columns": [round(cols[0] / w, 3), round((cols[-1] + 1) / w, 3)],
            "drawn_rows": [round(rws[0] / h, 4), round((rws[-1] + 1) / h, 4)],
            "ink_luminance": round(float(lum[ink].mean()), 3), "fill_luminance": round(float(lum[fill].mean()), 3),
            "covered_frac": round(float(solid.mean()), 4)}


def _ray(a, ang_deg, n=4096):
    """Alpha along a ray from the centre at ang_deg; returns radius (fraction of the half-width) and alpha."""
    h, w = a.shape
    c = (w - 1) / 2.0
    r = np.linspace(0, 1, n)
    x = c + r * (w / 2.0) * np.cos(np.radians(ang_deg))
    y = c - r * (h / 2.0) * np.sin(np.radians(ang_deg))
    val = cv2.remap(a.astype(np.float32), x.astype(np.float32)[None], y.astype(np.float32)[None], cv2.INTER_LINEAR)[0]
    return r, val


def _runs(r, val, thr=0.5):
    on = val > thr
    edges = np.flatnonzero(np.diff(on.astype(np.int8)))
    return [(round(float(r[edges[i] + 1]), 4), round(float(r[edges[i + 1]]), 4)) for i in range(0, len(edges) - 1, 2)]


def measure_dial(img):
    a = img[..., 3]
    out = {}
    out["between_ticks_3deg"] = _runs(*_ray(a, 3.0))      # inner line, outer line
    out["minor_tick_6deg"] = _runs(*_ray(a, 6.0))         # inner line, tick + outer line
    out["fifth_tick_30deg"] = _runs(*_ray(a, 30.0))
    out["quarter_tick_0deg"] = _runs(*_ray(a, 0.0))
    yy, xx = np.nonzero(a > 0.02)
    c = (a.shape[0] - 1) / 2.0
    rr = np.hypot(xx - c, yy - c) / (a.shape[0] / 2.0)
    out["outermost_pixel_r"] = round(float(rr.max()), 4)
    out["innermost_pixel_r"] = round(float(rr.min()), 4)
    out["covered_frac"] = round(float((a > 0.5).mean()), 4)
    # tick widths in degrees at mid length
    def width_deg(rad):
        th = np.linspace(-3, 3, 2401)
        x = c + rad * (a.shape[1] / 2.0) * np.cos(np.radians(th))
        y = c - rad * (a.shape[0] / 2.0) * np.sin(np.radians(th))
        v = cv2.remap(a.astype(np.float32), x.astype(np.float32)[None], y.astype(np.float32)[None], cv2.INTER_LINEAR)[0]
        return round(float((v > 0.5).sum() * 6 / 2400), 3)
    out["quarter_tick_width_deg_at_r0.88_r0.78"] = [width_deg(0.88), width_deg(0.78)]
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default=BL.DEFAULT_OUT)
    ap.add_argument("--no-build", action="store_true")
    args = ap.parse_args()
    if not args.no_build:
        subprocess.check_call([sys.executable, os.path.join(HERE, "build_library.py"), "--only", ",".join(NAMES),
                               "--no-sheets", "--jobs", "3", "--out", args.out])
    res = {}
    for n in NAMES:
        img = core.load_png(os.path.join(args.out, n + ".png"))
        res[n] = measure_dial(img) if n == "tick_dial" else measure_strip(img, middle=(n == "ink_seg"))
        res[n]["size"] = [img.shape[1], img.shape[0]]
    p = sheet(args.out)
    with open(os.path.join(args.out, "_sheets", "inked_set_measured.json"), "w", newline="\n") as f:
        json.dump(res, f, indent=1)
    print(json.dumps(res, indent=1))
    print("sheet", p)


if __name__ == "__main__":
    main()
