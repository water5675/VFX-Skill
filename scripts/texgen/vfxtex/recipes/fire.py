"""Flames (looping flipbooks and strips) and energy / plasma / caustic strips."""
from __future__ import annotations

import numpy as np

from ..core import (F, Canvas, clip01, smoothstep, fbm2, fbm3, noise1, n01, worley, finish, rgba, cover, spow)
from ..flipbook import build_sheet
from . import recipe, pe, beam


def strip_uv(w, h):
    U = ((np.arange(w, dtype=F) + 0.5) / w)[None, :]
    V = (1.0 - (np.arange(h, dtype=F) + 0.5) / h * 2.0)[:, None]
    return np.broadcast_to(U, (h, w)), np.broadcast_to(V, (h, w))


def flame_density(X, Y, t, seed, width=0.42, warp_amt=0.3, nz_amt=1.4, fx=3.0, fy=1, rise=1.0, rp=1.6, octaves=4,
                  base_y=-0.74, top=1.6, scroll=2):
    """Looping flame density (>0 inside). A solid tapered body at the base; toward the top a
    vertically stretched noise takes over and splits it into tongues. The noise scrolls upward by
    whole periods (y period 3) and evolves on a periodic time axis, so t=1 equals t=0."""
    h = (Y - base_y) / top
    hc = np.clip(h, 0, 1)
    ys = (Y + 1.0) * 1.5 - t * 3.0 * scroll
    wrp = fbm3(X * 1.2, ys, t * 2.0, 3, 0, 3, 2, seed=seed)
    xw = X + warp_amt * hc ** 1.2 * wrp
    wenv = width * spow(1 - hc, 0.45) * (0.42 + 0.58 * smoothstep(-0.2, 0.18, h)) + 1e-4
    core = 1 - np.abs(xw) / wenv
    n = n01(fbm3(xw * fx, ys * fy, t * 2.0 + 0.5, octaves, 0, 3 * fy, 2, seed=seed + 7), 1.8)
    dens = core + nz_amt * hc ** 0.8 * (n - 0.5) - rise * hc ** rp - 2.0 * smoothstep(0.0, -0.14, h)
    return dens.astype(F)


@recipe("flipbook", grid=(8, 8), loop=True, use="Looping flame tongue (soft, hot white core). Torches, burning auras.",
        roblox=pe("Grid8x8", "Loop", (0.8, 1.0), {"FlipbookFramerate": "24-40", "FlipbookStartRandom": True}),
        tint=(1.0, 0.55, 0.15))
def flame_8x8(seed=0, size=1024, ss=2):
    res = size // 8 * ss

    def frame(t, rng):
        cv = Canvas(res)
        d = flame_density(cv.X, cv.Y, t, seed, width=0.52, base_y=-0.8, top=1.68)
        a = smoothstep(0.0, 0.14, d)
        lum = 0.2 + 0.8 * spow(smoothstep(0.0, 0.8, d), 1.2)
        return rgba(lum, a)

    return build_sheet(frame, 8, size, ss, seed, loop=True)


@recipe("flipbook", grid=(4, 4), loop=True, use="Looping toon flame: three flat bands with hard edges, licks and blobs.",
        roblox=pe("Grid4x4", "Loop", (0.6, 1.0), {"FlipbookFramerate": "12-20"}), tint=(1.0, 0.5, 0.1))
def flame_toon_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        d = flame_density(cv.X, cv.Y, t, seed, width=0.56, fx=2.4, nz_amt=1.8, rise=0.95, octaves=3, warp_amt=0.35,
                          base_y=-0.8, top=1.68, scroll=1)
        k = 0.012
        a = smoothstep(-k, k, d)
        mid = smoothstep(0.3 - k, 0.3 + k, d)
        core = smoothstep(0.58 - k, 0.58 + k, d)
        lum = 0.55 + 0.25 * mid + 0.2 * core
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed, loop=True)


@recipe("strip", axis="u", use="Tileable row of flame licks rising from the bottom edge (fire walls, burning ground beams).",
        roblox=beam("Wrap", (0.8, 1.0), {"TextureSpeed": "0.3-1", "note": "bottom edge = ground"}), tint=(1.0, 0.5, 0.12))
def flame_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    hgt = (V + 1) / 2
    wu = U + 0.035 * hgt * fbm2(U * 8, hgt * 3, 3, px=8, seed=seed)
    tall = 0.22 + 0.72 * n01(fbm2(wu * 11, np.zeros_like(U) + 0.3, 2, px=11, seed=seed + 1), 2.0) ** 1.3
    turb = n01(fbm2(wu * 18, hgt * 5, 4, px=18, seed=seed + 2), 1.8)
    tong = n01(fbm2(wu * 30, hgt * 2, 3, px=30, seed=seed + 3), 2.0)
    d = 1 - hgt / tall - 0.6 * hgt * turb - 0.45 * hgt * tong
    a = smoothstep(0.0, 0.18, d) * smoothstep(0.02, 0.12, hgt) * smoothstep(1.0, 0.9, hgt)
    lum = 0.45 + 0.55 * smoothstep(0.15, 0.8, d)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="Tileable flowing energy streaks with a bright core line (laser/energy beams).",
        roblox=beam("Wrap", (1.0, 1.0), {"TextureSpeed": "1-3", "TextureLength": "3-8"}), tint=(0.4, 0.8, 1.0))
def energy_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    wx = fbm2(U * 3, V * 1.5, 3, px=3, seed=seed)
    wy = fbm2(U * 3 + 0.5, V * 1.5 + 2, 3, px=3, seed=seed + 1)
    rid = fbm2(U * 4 + 0.15 * wx, V * 4.5 + 0.7 * wy, 5, px=4, seed=seed + 2, kind="ridged")
    lines = rid ** 4
    env = np.exp(-(V / 0.55) ** 2) * smoothstep(1.0, 0.82, np.abs(V))
    core = np.exp(-(V / 0.075) ** 2) * (0.75 + 0.25 * fbm2(U * 6, V, 2, px=6, seed=seed + 3))
    a = clip01(env * (0.1 + 0.95 * lines) + 0.6 * core)
    lum = 0.62 + 0.38 * clip01(lines * 1.4 + core)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="Tileable turbulent plasma: warped bright filaments and knots (unstable energy, dark magic).",
        roblox=beam("Wrap", (1.0, 1.0), {"TextureSpeed": "0.5-2"}), tint=(0.8, 0.4, 1.0))
def plasma_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    x, y = U * 4, V * 2.0
    w1x = fbm2(x, y, 4, px=4, seed=seed)
    w1y = fbm2(x + 1.7, y + 9.2, 4, px=4, seed=seed + 1)
    w2x = fbm2(x + 1.2 * w1x, y + 1.2 * w1y, 4, px=4, seed=seed + 2)
    rid = fbm2(x * 2 + 1.6 * w2x, y * 2 + 1.6 * w1y, 5, px=8, seed=seed + 3, kind="ridged")
    knots = n01(fbm2(U * 5, V * 2, 3, px=5, seed=seed + 4), 1.8)
    fil = rid ** 3
    env = smoothstep(1.0, 0.25, np.abs(V)) ** 1.3
    a = clip01(env * (0.12 * knots + 1.1 * fil * (0.45 + 0.75 * knots)))
    lum = 0.55 + 0.45 * clip01(fil * 1.6)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="Tileable caustic web of bright lines (water light, holy shields, crystal surfaces).",
        roblox=beam("Wrap", (0.6, 1.0), {"TextureSpeed": "0.2-0.6"}), tint=(0.5, 0.9, 1.0))
def caustic_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    wx = fbm2(U * 6, V * 1.5, 3, px=6, seed=seed)
    wy = fbm2(U * 6 + 3.3, V * 1.5, 3, px=6, seed=seed + 1)
    cu = U * 10 + 0.35 * wx
    cvv = (V + 1) * 1.25 + 0.35 * wy
    f1, f2, _ = worley(cu, cvv, 10, 0, seed=seed + 2)
    web = 1 - smoothstep(0.0, 0.09, f2 - f1)
    f1b, f2b, _ = worley(U * 20 + 0.5 * wy, (V + 1) * 2.5 + 0.5 * wx, 20, 0, seed=seed + 3)
    web2 = 1 - smoothstep(0.0, 0.07, f2b - f1b)
    bright = n01(fbm2(U * 4, V, 2, px=4, seed=seed + 4), 1.6)
    env = smoothstep(1.0, 0.55, np.abs(V))
    a = clip01(env * (web ** 1.4 * (0.55 + 0.45 * bright) + 0.35 * web2 ** 1.5 + 0.05))
    lum = 0.7 + 0.3 * web
    return finish(lum, a, w, h)
