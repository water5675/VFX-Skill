"""Trail / Beam textures. U (image width) runs along the trail length."""
from __future__ import annotations

import numpy as np

from ..core import (F, clip01, smoothstep, fbm2, noise1, n01, finish, cover)
from . import recipe, beam
from .fire import strip_uv


@recipe("strip", axis="u", use="Soft glowing trail with gentle streak variation (generic swing/dash trails).",
        roblox=beam("Wrap", (0.6, 1.0), {"Trail.Lifetime": "0.2-0.5", "WidthScale": "1 -> 0"}), tint=(0.6, 0.85, 1.0))
def trail_soft(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    env = np.exp(-(V / 0.6) ** 2) * smoothstep(1.0, 0.75, np.abs(V))
    core = np.exp(-(V / 0.18) ** 2)
    var = 0.65 + 0.35 * n01(fbm2(U * 4, V * 2, 3, px=4, seed=seed), 1.6)
    st = 0.72 + 0.28 * n01(fbm2(U * 3, V * 12, 3, px=3, seed=seed + 1), 1.8)
    a = clip01(env * 0.75 * var * st + 0.4 * core)
    lum = 0.78 + 0.22 * core
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="Streaky trail: many thin bright lines with varying intensity (fast swings, wind trails).",
        roblox=beam("Wrap", (0.7, 1.0), {"TextureSpeed": "1-3"}), tint=(0.85, 0.95, 1.0))
def trail_streaked(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    wy = fbm2(U * 2, V * 2, 2, px=2, seed=seed + 5)
    lines = fbm2(U * 3, V * 20 + 0.6 * wy, 4, px=3, seed=seed, kind="ridged") ** 3.5
    var = n01(fbm2(U * 6, V * 6, 3, px=6, seed=seed + 1), 1.8)
    env = smoothstep(1.0, 0.25, np.abs(V))
    core = np.exp(-(V / 0.12) ** 2)
    a = clip01(env * (0.08 + lines * (0.6 + 1.1 * var)) + 0.35 * core * (0.6 + 0.4 * var))
    lum = 0.7 + 0.3 * clip01(lines * 2)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="Flame trail: tongues licking off both edges, hot core (fire swings, meteors).",
        roblox=beam("Wrap", (0.8, 1.0), {"TextureSpeed": "1-2"}), tint=(1.0, 0.5, 0.12))
def trail_flame(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    top = V > 0
    warp = 0.03 * fbm2(U * 6, V * 2, 2, px=6, seed=seed)
    wtop = 0.4 + 0.5 * n01(fbm2((U + warp) * 9, np.full_like(U, 0.3), 2, px=9, seed=seed + 1), 1.7)
    wbot = 0.35 + 0.45 * n01(fbm2((U + warp) * 9, np.full_like(U, 2.7), 2, px=9, seed=seed + 2), 1.7)
    wv = np.where(top, wtop, wbot)
    turb = n01(fbm2(U * 16 + 0.5 * warp * 16, V * 5, 4, px=16, seed=seed + 3), 1.5)
    d = 1 - np.abs(V) / wv - 0.6 * np.abs(V) * turb
    a = smoothstep(0.0, 0.2, d) * smoothstep(1.0, 0.92, np.abs(V))
    lum = 0.45 + 0.55 * smoothstep(0.2, 0.85, d)
    return finish(lum, a, w, h)


@recipe("strip", axis=None, use="Hard-edged toon trail tapering from a round head (U=0) to a broken tail (U=1). Stretch, not tiled.",
        roblox=beam("Stretch", (0.3, 1.0), {"note": "U=0 = head/newest end; flip the image if your Trail runs the other way"}),
        tint=(1.0, 0.95, 0.7))
def trail_tapered_toon(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    px = 2.0 / H
    hw0, uc = 0.82, 0.13
    cap_len = hw0 * H / 2 / W              # head radius expressed in U units (round cap in pixels)
    body_w = hw0 * ((1 - U) / (1 - uc)) ** 0.85
    cap = hw0 * np.sqrt(clip01(1 - ((uc - U) / cap_len) ** 2))
    hw = np.where(U < uc, cap, body_w)
    wob = 0.04 * noise1(U * 6, seed=seed) * hw
    vv = V - wob
    body = cover(np.abs(vv) - hw, px)
    gap_c = 0.3 * hw
    gap_w = 0.05 * (1 - U) * smoothstep(0.05, 0.12, U) * smoothstep(0.8, 0.6, U)
    gap = cover(np.abs(vv - gap_c) - gap_w, px) * (gap_w > 0.002)
    body = body * (1 - gap)
    lum = np.where(vv > gap_c, 1.0, 0.76).astype(F)
    nz = n01(fbm2(U * 14, V * 3, 3, seed=seed + 1), 1.8)
    k = smoothstep(0.55, 1.0, U)
    keep = smoothstep(k * 0.9 - 0.02, k * 0.9 + 0.02, nz * 0.75 + 0.25 * (1 - U))
    a = body * np.where(U > 0.5, keep, 1.0)
    return finish(lum, a, w, h)
