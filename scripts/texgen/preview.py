"""Frame-by-frame review strip of a flipbook (or a tiled view of a strip / single).

    python preview.py tex.png --grid 4x4            -> tex_preview.jpg
    python preview.py strip.png --tile 3            -> strip repeated 3x (check seams)
    python preview.py tex.png --grid 8x8 --cell 120 --out review.jpg --tint 255,140,40

Top row: frames over a dark background (tinted, additive look).
Bottom row: frames alpha-composited over a light background with a darker tint,
which shows the alpha silhouette honestly.
"""
from __future__ import annotations

import argparse
import math
import os
import sys

import numpy as np
import cv2

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from vfxtex.core import load_png  # noqa: E402
from vfxtex.flipbook import split_sheet, parse_grid  # noqa: E402


def compose(frames, cell, tint, per_row):
    tint = np.array(tint, np.float32)
    n = len(frames)
    rows = math.ceil(n / per_row)
    gap = 4
    W = per_row * (cell + gap) + gap
    H = rows * 2 * (cell + gap) + gap
    out = np.full((H, W, 3), 0.2, np.float32)
    for i, fr in enumerate(frames):
        fh, fw = fr.shape[:2]
        s = cell / max(fh, fw)
        sm = cv2.resize(fr, (max(1, int(fw * s)), max(1, int(fh * s))),
                        interpolation=cv2.INTER_AREA if s < 1 else cv2.INTER_LINEAR)
        h, w = sm.shape[:2]
        rgb, a = sm[..., :3], sm[..., 3:4]
        r, c = divmod(i, per_row)
        x0 = gap + c * (cell + gap)
        for k in range(2):
            y0 = gap + (r * 2 + k) * (cell + gap)
            if k == 0:
                bg = np.full((cell, cell, 3), (0.04, 0.045, 0.07), np.float32)
                reg = bg[:h, :w]
                reg[:] = np.clip(reg + rgb * tint * a, 0, 1)
            else:
                bg = np.full((cell, cell, 3), (0.80, 0.86, 0.92), np.float32)
                reg = bg[:h, :w]
                reg[:] = rgb * tint * 0.45 * a + reg * (1 - a)
            out[y0:y0 + cell, x0:x0 + cell] = bg
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("png")
    ap.add_argument("--grid", default="")
    ap.add_argument("--tile", type=int, default=0, help="repeat a strip N times horizontally")
    ap.add_argument("--cell", type=int, default=0)
    ap.add_argument("--per-row", type=int, default=0)
    ap.add_argument("--tint", default="255,255,255")
    ap.add_argument("--out", default="")
    a = ap.parse_args()
    img = load_png(a.png)
    tint = [int(v) / 255 for v in a.tint.split(",")]
    g = parse_grid(a.grid)
    if g:
        frames = split_sheet(img, g)
        per_row = a.per_row or min(len(frames), 8)
        cell = a.cell or (190 if len(frames) <= 16 else 150)
    elif a.tile:
        frames = [np.concatenate([img] * a.tile, axis=1)]
        per_row, cell = 1, a.cell or 1500
    else:
        frames = [img]
        per_row, cell = 1, a.cell or 700
    out = compose(frames, cell, tint, per_row)
    path = a.out or os.path.splitext(a.png)[0] + "_preview.jpg"
    cv2.imwrite(path, cv2.cvtColor((out * 255).astype(np.uint8), cv2.COLOR_RGB2BGR), [cv2.IMWRITE_JPEG_QUALITY, 90])
    print(path)


if __name__ == "__main__":
    main()
