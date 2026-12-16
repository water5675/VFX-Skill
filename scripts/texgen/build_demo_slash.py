"""Build the DEMO-SLASH textures (recipes/demo_slash.py) into skill/assets/textures/demo_slash/ plus a preview.

Run from anywhere:  python skill/scripts/texgen/build_demo_slash.py
These textures are not part of the 81-texture library manifest; their uploaded ids live in examples/DemoSlash.luau.
"""
from __future__ import annotations

import os
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

from vfxtex.core import save_png, to_u8  # noqa: E402
from vfxtex.recipes import demo_slash  # noqa: E402

OUT = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "textures", "demo_slash"))
NAMES = ["rend_ink_strip", "rend_edge_strip", "rend_core_strip"]


def main():
    os.makedirs(OUT, exist_ok=True)
    rows = []
    for n in NAMES:
        img = getattr(demo_slash, n)(seed=11)
        save_png(os.path.join(OUT, n + ".png"), img)
        rgb, a = img[..., :3], img[..., 3:4]
        on_black = rgb * a
        sky = np.zeros_like(rgb)
        sky[..., 0], sky[..., 1], sky[..., 2] = 0.55, 0.75, 0.95
        tint = {"rend_ink_strip": (0.05, 0.02, 0.09), "rend_edge_strip": (0.54, 0.24, 1.0)}.get(n, (1, 1, 1))
        on_sky = sky * (1 - a) + rgb * np.array(tint) * a
        rows.append(np.concatenate([on_black, on_sky], axis=1))
        print(n, img.shape, "alpha mean %.3f" % float(a.mean()))
    sheet = np.concatenate(rows, axis=0)
    from PIL import Image
    Image.fromarray(to_u8(np.concatenate([sheet, np.ones_like(sheet[..., :1])], axis=2))).convert("RGB").save(
        os.path.join(OUT, "_preview.jpg"), quality=90)


if __name__ == "__main__":
    main()
