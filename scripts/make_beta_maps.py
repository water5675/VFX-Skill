"""Maps for Roblox's ParticleEmitter Detail / Warp beta (own art, no text). Package: assets/beta_maps/README.md.

python make_beta_maps.py <out dir>        (needs numpy and Pillow; seeded, so a re-run gives the same files)

Detail maps (grey RGB, opaque, seamless): the beta paints the Detail colour INSIDE the base texture's alpha and reads
the map's RGB only, so the pattern is in RGB.
  detail_nebula.png  512: night gas, dark gaps, bright filaments and a few pin stars
  detail_caustic.png 512: water caustics, a wavy bright network of uneven lines
  detail_fire.png    512: long licking streaks (stretched along V)

Warp maps (RG = signed UV push, 128 = none; small: the warp map goes to the GPU uncompressed):
  warp_flow.png      128: two independent seamless noises, streaked along V (flames lick up)
  warp_swirl.png     256: a vortex: tangential push round the centre, zero at the centre and the rim (no edge cut),
                          modulated by noise into arms. Ramping BaseWarpStrength over a life winds a puff into a spiral.
"""
import math
import sys

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

OUT = sys.argv[1] if len(sys.argv) > 1 else "."
rng = np.random.default_rng(20261209)


def fbm(n, beta=2.0, aniso=(1.0, 1.0), seed=None, lo=2.0):
    """seamless 1/f^beta noise (FFT-filtered white noise), normalised to 0..1. aniso scales the frequency axes
    (x, y): (1, 4) = features 4x longer along y than along x (streaks along V)."""
    r = np.random.default_rng(seed) if seed is not None else rng
    w = r.standard_normal((n, n))
    F = np.fft.fft2(w)
    fy = np.fft.fftfreq(n)[:, None] * n * aniso[1]
    fx = np.fft.fftfreq(n)[None, :] * n * aniso[0]
    f = np.sqrt(fx * fx + fy * fy)
    f[0, 0] = 1
    amp = 1.0 / np.power(np.maximum(f, lo), beta / 2.0)
    amp[0, 0] = 0
    v = np.real(np.fft.ifft2(F * amp))
    v = (v - v.min()) / (v.max() - v.min())
    return v


def save_grey(a, name):
    a = np.clip(a, 0, 1)
    g = (a * 255).astype(np.uint8)
    img = Image.fromarray(np.dstack([g, g, g, np.full_like(g, 255)]), "RGBA")
    img.save(f"{OUT}/{name}")


def save_rg(rx, gy, name):
    """rx, gy in -1..1 -> R, G around 128; B 128, opaque"""
    R = np.clip(128 + rx * 127, 0, 255).astype(np.uint8)
    G = np.clip(128 + gy * 127, 0, 255).astype(np.uint8)
    B = np.full_like(R, 128)
    Image.fromarray(np.dstack([R, G, B, np.full_like(R, 255)]), "RGBA").save(f"{OUT}/{name}")


def nebula():
    n = 512
    gas = fbm(n, 2.6, seed=1)
    fil = fbm(n, 1.6, seed=2)
    # ridged filaments: bright where the mid noise crosses its median
    ridge = 1 - np.abs(fil - 0.5) * 2
    ridge = ridge ** 6
    a = 0.12 + 0.75 * np.clip((gas - 0.35) / 0.5, 0, 1) ** 1.6 + 0.35 * ridge * np.clip(gas * 1.4, 0, 1)
    # pin stars (wrap-safe: drawn with a periodic gaussian)
    yy, xx = np.mgrid[0:n, 0:n]
    stars = np.zeros((n, n))
    for _ in range(70):
        cx, cy = rng.uniform(0, n, 2)
        s = rng.uniform(0.6, 1.6)
        b = rng.uniform(0.5, 1.0)
        dx = np.minimum(np.abs(xx - cx), n - np.abs(xx - cx))
        dy = np.minimum(np.abs(yy - cy), n - np.abs(yy - cy))
        stars += b * np.exp(-(dx * dx + dy * dy) / (2 * s * s))
    a = a + stars
    save_grey(a / max(1.0, np.percentile(a, 99.7)), "detail_nebula.png")


def caustic():
    n = 512
    # jittered 7 x 7 grid (pure random points can land nearly on top of each other: a filled grey cell)
    g = 7
    pts = [((i + 0.5 + rng.uniform(-0.32, 0.32)) / g, (j + 0.5 + rng.uniform(-0.32, 0.32)) / g)
           for i in range(g) for j in range(g)]
    # warp the lookup with seamless noise so the network wobbles like water
    wx = (fbm(n, 2.4, seed=3) - 0.5) * 0.05
    wy = (fbm(n, 2.4, seed=4) - 0.5) * 0.05
    yy, xx = np.mgrid[0:n, 0:n] / n
    u = (xx + wx) % 1.0
    v = (yy + wy) % 1.0
    f1 = np.full((n, n), 9.0)
    f2 = np.full((n, n), 9.0)
    for px, py in pts:
        dx = np.abs(u - px)
        dx = np.minimum(dx, 1 - dx)
        dy = np.abs(v - py)
        dy = np.minimum(dy, 1 - dy)
        d = np.sqrt(dx * dx + dy * dy)
        nf1 = np.minimum(f1, d)
        f2 = np.where(d < f1, f1, np.minimum(f2, d))
        f1 = nf1
    edge = np.exp(-(f2 - f1) * 140)
    glow = np.exp(-(f2 - f1) * 30) * 0.3
    vary = 0.45 + 0.75 * fbm(n, 2.0, seed=11) # caustic lines are uneven: some bright, some faint
    a = 0.04 + (edge * 0.95 + glow) * vary
    save_grey(a, "detail_caustic.png")


def fire():
    n = 512
    s1 = fbm(n, 2.2, aniso=(1.0, 4.5), seed=5)
    s2 = fbm(n, 1.7, aniso=(1.0, 3.3), seed=6)
    ridge = (1 - np.abs(s2 - 0.5) * 2) ** 4
    a = 0.1 + 0.6 * np.clip((s1 - 0.3) / 0.55, 0, 1) ** 1.4 + 0.45 * ridge
    save_grey(a / a.max(), "detail_fire.png")


def warp_flow():
    n = 128
    rx = fbm(n, 2.4, aniso=(1.0, 2.2), seed=7)
    gy = fbm(n, 2.4, aniso=(1.0, 2.2), seed=8)
    rx = (rx - rx.mean()) / (np.abs(rx - rx.mean()).max())
    gy = (gy - gy.mean()) / (np.abs(gy - gy.mean()).max())
    save_rg(rx, gy, "warp_flow.png")


def warp_swirl():
    n = 256
    yy, xx = (np.mgrid[0:n, 0:n] + 0.5) / n - 0.5
    r = np.sqrt(xx * xx + yy * yy) / 0.5
    tx = -yy / np.maximum(r * 0.5, 1e-6)
    ty = xx / np.maximum(r * 0.5, 1e-6)
    # magnitude: 0 at the centre, peak near 0.45 of the radius, 0 by the rim
    m = np.sin(np.clip(r, 0, 1) * math.pi) ** 1.2
    m = m * (0.7 + 0.6 * fbm(n, 2.2, seed=9))
    m = m / m.max()
    save_rg(tx * m, ty * m, "warp_swirl.png")


nebula()
caustic()
fire()
warp_flow()
warp_swirl()
print("ok")
