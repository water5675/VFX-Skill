"""ring_halo.py : draws ring_halo.png (512 x 512, white with alpha), 1.1.0 pass 2c (final).

    python ring_halo.py                  into skill/assets/textures/
    python ring_halo.py --out D:\\tmp\\tex

A soft halo for a floor ring: the brightest circle lies at exactly 0.80 of the half-width; it falls off inward with
sigma 0.045 and outward with sigma 0.07 (a ring line on r 20 gets about 1.1 studs of soft light inside and 1.75 outside).
No line in it, no text, no letters, no runes.

The maker is the sixth demo's builder's own (round 2 of "Tempest Verdict"; numpy + Pillow, no random part), kept as
written except for where the file goes; the file in assets/textures/ is byte-identical to the uploaded one
(asset 84735602704898).  It is not a `@recipe` of vfxtex: build_library.py does not rebuild it and manifest.json does
not list it.  Use and measured fractions: references/texture-design.md section 5 ("Storm rings").
"""
import os
import sys

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT_DIR = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "textures"))
if "--out" in sys.argv:
    OUT_DIR = sys.argv[sys.argv.index("--out") + 1]
OUT = os.path.join(OUT_DIR, "ring_halo.png")

N = 512
y, x = np.mgrid[0:N, 0:N].astype(np.float64)
c = (N - 1) / 2
r = np.sqrt((x - c) ** 2 + (y - c) ** 2) / (N / 2)
d = r - 0.80
a = np.where(d < 0, np.exp(-(d / 0.045) ** 2), np.exp(-(d / 0.07) ** 2))
a[r > 0.985] = 0
img = np.zeros((N, N, 4), dtype=np.uint8)
img[..., :3] = 255
img[..., 3] = np.clip(a * 255, 0, 255).astype(np.uint8)
os.makedirs(os.path.dirname(OUT), exist_ok=True)
Image.fromarray(img, "RGBA").save(OUT)
print(OUT, os.path.getsize(OUT))
