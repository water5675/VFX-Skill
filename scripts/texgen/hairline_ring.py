"""hairline_ring.py : draws hairline_ring.png (1024 x 1024, white with alpha), 1.1.0 pass 2c (final).

    python hairline_ring.py                  into skill/assets/textures/
    python hairline_ring.py --out D:\\tmp\\tex

A clock line with NO glow: one crisp hairline ring at exactly 0.90 of the half-width, a fainter hairline at 0.865, and
short inward ticks every 7.5 degrees (every fourth one longer).  Drawn at 4x and reduced (anti-aliased edges, nothing
soft).  No text, no runes: lines only.

The maker is the sixth demo's builder's own (round 3 of "Tempest Verdict"; numpy + Pillow, no random part), kept as
written except for where the file goes; the file in assets/textures/ is byte-identical to the uploaded one
(asset 109516089251892).  It is not a `@recipe` of vfxtex: build_library.py does not rebuild it and manifest.json does
not list it.  Use and measured fractions: references/texture-design.md section 5 ("Storm rings").
"""
import math
import os
import sys

import numpy as np
from PIL import Image, ImageDraw

HERE = os.path.dirname(os.path.abspath(__file__))
OUT_DIR = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "textures"))
if "--out" in sys.argv:
    OUT_DIR = sys.argv[sys.argv.index("--out") + 1]

N, SS = 1024, 4
S = N * SS
im = Image.new("L", (S, S), 0)
d = ImageDraw.Draw(im)
c = S / 2
half = S / 2


def ring(frac, width_px, value):
    r = frac * half
    w = width_px * SS
    d.ellipse([c - r - w / 2, c - r - w / 2, c + r + w / 2, c + r + w / 2], outline=value, width=int(round(w)))


ring(0.90, 5.0, 255)      # the clock line: outer edge of the stroke lies on 0.90 + 2.5 px
ring(0.865, 1.6, 150)     # a companion hairline inside it
for k in range(48):
    a = k / 48 * math.tau
    long = k % 4 == 0
    r0 = 0.90 * half
    r1 = (0.90 - (0.05 if long else 0.022)) * half
    w = (3.0 if long else 1.8) * SS
    d.line([c + math.cos(a) * r0, c + math.sin(a) * r0, c + math.cos(a) * r1, c + math.sin(a) * r1], fill=255 if long else 200, width=int(round(w)))
a = np.asarray(im.resize((N, N), Image.LANCZOS), dtype=np.uint8)
rgba = np.zeros((N, N, 4), dtype=np.uint8)
rgba[..., :3] = 255
rgba[..., 3] = a
os.makedirs(OUT_DIR, exist_ok=True)
out = os.path.join(OUT_DIR, "hairline_ring.png")
Image.fromarray(rgba, "RGBA").save(out)
ys, xs = np.nonzero(a > 128)
rr = np.sqrt((xs - (N - 1) / 2) ** 2 + (ys - (N - 1) / 2) ** 2) / (N / 2)
print(out, "outermost solid radius", round(float(rr.max()), 4), "coverage", round(float((a > 25).mean()), 4))
