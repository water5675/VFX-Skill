"""Volumetric smoke puffs, toon smoke, soft clouds and dust specks."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, fbm2, fbm3, noise1, n01, worley, hash01,
                    erode, erode_soft, blur, finish, rgba, ease_out, ease_in, cover, warp2)
from ..flipbook import build_sheet
from . import recipe, pe


def make_blobs(rng, n=6, spread=(0.15, 0.11), rad=(0.17, 0.3)):
    return [(rng.normal(0, spread[0]), rng.normal(0, spread[1]), rng.uniform(*rad)) for _ in range(n)]


def puff_density(X, Y, blobs, s, rise, z, seed, warp=0.0, billow=0.75, freq=2.6, octaves=5):
    """Cauliflower density: soft blob envelope + billow noise (round lumps, sharp creases)."""
    x = X / s
    y = (Y - rise) / s
    if warp:
        wx = fbm3(x * 1.6, y * 1.6, z * 0.6, 3, seed=seed + 40)
        wy = fbm3(x * 1.6 + 3.1, y * 1.6, z * 0.6, 3, seed=seed + 41)
        x, y = x + warp * wx, y + warp * wy
    env = np.zeros_like(X)
    for bx, by, br in blobs:
        env = np.maximum(env, np.exp(-((x - bx) ** 2 + (y - by) ** 2) / (br * br)))
    b = fbm3(x * freq, y * freq, z, octaves, seed=seed, kind="billow")
    return (env * 1.1 - 0.42 + billow * b).astype(F)


def self_shadow(d, res, steps=5, step_norm=0.03, k=0.35):
    """Transmittance toward an upper-left light by marching the density image."""
    st = max(1, int(round(step_norm / (2.0 / res))))
    acc = np.zeros_like(d)
    dp = np.clip(d, 0, None)
    for i in range(1, steps + 1):
        acc += np.roll(dp, (i * st, i * st), axis=(0, 1))
    return np.exp(-acc * k)


def lit_smoke(d, res, soft=0.32):
    alpha = smoothstep(0.0, soft, d)
    T = self_shadow(d, res)
    k = max(1, int(round(0.02 / (2.0 / res))))
    lam = clip01(0.5 + (d - np.roll(d, (k, k), axis=(0, 1))) * 3.0)
    lum = 0.28 + 0.6 * T + 0.3 * lam
    return alpha, clip01(lum)


def erode_density(d, noise01, amount, spread=0.9):
    """Rising threshold on the (unsaturated) density: thin parts vanish first, edges stay soft."""
    return d - amount * (0.55 + spread * (1.0 - noise01))


@recipe("flipbook", grid=(8, 8), use="One-shot soft volumetric smoke puff, lit top-left, fills ~80 % of the cell with wispy torn "
        "edges; billows, then erodes away.",
        roblox=pe("Grid8x8", "OneShot", (0.0, 0.2), {"Lifetime": "1-2.5", "LightInfluence": "0.3-1 for lit smoke",
                                                      "Rotation": "random", "Size": "grow over life"}),
        tint=(0.75, 0.75, 0.78))
def smoke_puff_8x8(seed=0, size=1024, ss=2):
    res = size // 8 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        blobs = make_blobs(rng, 8, (0.16, 0.14), (0.32, 0.42))
        s = 1.12 + 0.26 * ease_out(t, 2.2)
        rise = 0.04 * t
        d = puff_density(X, Y, blobs, s, rise, t * 1.1, seed, warp=0.22 + 0.15 * t)
        # torn, wispy rim: radial fibres eat into the low-density edge
        r = np.sqrt(X * X + (Y - rise) ** 2)
        th = np.arctan2(Y - rise, X)
        fib = fbm2(th / TAU * 7 + 0.9 * fbm2(X * 1.5, Y * 1.5, 2, seed=seed + 3), r * 1.4 - t * 0.6, 3, px=7,
                   seed=seed + 4, kind="ridged")
        edge = smoothstep(0.45, 0.0, d)
        d = d + edge * (0.5 * fib - 0.3)
        en = n01(fbm3(X * 3.2 / s, (Y - rise) * 3.2 / s, t * 1.2 + 7, 4, seed=seed + 9), 1.8)
        amt = 0.8 * float(smoothstep(0.2, 1.0, t)) ** 2.1
        d = erode_density(d, en, amt)
        d = d * smoothstep(0.92, 0.82, r)
        alpha, lum = lit_smoke(d, res)
        lum = lum * (1.0 - 0.15 * t)
        return rgba(lum, alpha)

    return build_sheet(frame, 8, size, ss, seed)


@recipe("flipbook", grid=(4, 4), use="One-shot cel smoke: flat two-tone puffs, holes eat through as it dies.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.3), {"Lifetime": "0.6-1.2"}), tint=(0.92, 0.9, 0.95))
def toon_smoke_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        n = 7
        blobs = [(rng.normal(0, 0.18), rng.normal(-0.02, 0.13), rng.uniform(0.17, 0.3), rng.uniform(0, TAU)) for _ in range(n)]
        g = 0.62 + 0.38 * ease_out(t, 2.2)
        rise = 0.12 * t

        def field(x, y):
            f = np.full_like(x, -9.0)
            for bx, by, br, ph in blobs:
                cx, cy = bx * (0.8 + 0.4 * t) * g, by * g + rise
                d = np.sqrt((x - cx) ** 2 + (y - cy) ** 2)
                f = np.maximum(f, 1.0 - d / (br * g))
            return f + 0.07 * fbm2(x * 3 + seed, y * 3, 2, seed=seed + 1)

        thr = 0.02 + 0.5 * float(smoothstep(0.45, 1.0, t)) ** 1.3
        f0 = field(X, Y)
        f1 = field(X + 0.07, Y - 0.07)
        shape = cover(thr - f0, cv.px)
        lit = cover(thr - f1, cv.px * 2)
        rim_dark = 1.0 - cover(thr - field(X - 0.05, Y + 0.05), cv.px * 2)
        lum = 0.66 + 0.34 * (1 - lit) - 0.12 * rim_dark * lit
        # holes
        hr = 0.62 * float(smoothstep(0.32, 1.0, t)) ** 0.9
        if hr > 0:
            f1c, _, cid = worley(X * 3.2 + 10, (Y - rise) * 3.2 + 10, seed=seed + 2, jitter=0.8)
            hsize = hr * (0.55 + 0.9 * hash01(cid, seed))
            holes = cover(f1c - hsize, cv.px * 3.2)
            shape = shape * (1 - holes)
        return rgba(lum, shape)

    return build_sheet(frame, 4, size, ss, seed + 1)


@recipe("single", use="Soft cloud card: mist layers, dust clouds, aura backdrops.",
        roblox=pe(light=(0.0, 0.3), extra={"Rotation": "random", "Transparency": "0.5-0.8"}), tint=(0.9, 0.9, 0.95))
def cloud_soft(seed=0, size=1024, ss=1):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    yb = np.where(Y < -0.05, (Y + 0.05) * 1.7 - 0.05, Y)

    def dens(x, y):
        yy = np.where(y < -0.05, (y + 0.05) * 1.7 - 0.05, y)
        base = 1 - (x / 0.8) ** 2 - ((yy + 0.02) / 0.52) ** 2
        wx, wy = warp2(x * 2, y * 2, 0.35, 1.0, 3, seed=seed)
        n = fbm2(wx, wy, 6, seed=seed + 3)
        b = fbm2(x * 3.1, y * 3.1, 4, seed=seed + 4, kind="billow")
        return base * 1.15 + 0.5 * n + 0.35 * b - 0.32

    d0 = dens(X, Y)
    d1 = dens(X - 0.04, Y + 0.04)
    a = smoothstep(0.0, 0.7, d0) * smoothstep(0.98, 0.85, np.maximum(np.abs(X), np.abs(Y)))
    lum = np.clip(0.66 + (d0 - d1) * 3.0 + 0.1 * smoothstep(0.2, 1.0, d0), 0.3, 1.0)
    return finish(lum, a, size, size)


@recipe("single", use="Scattered dust / debris specks for random small particles or a dust burst card.",
        roblox=pe(light=(0.0, 0.5), extra={"Rotation": "random"}), tint=(0.85, 0.75, 0.6))
def dust_specks(seed=0, size=512, ss=2, n=150):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    sharp = cv.zeros()
    soft = cv.zeros()
    for i in range(n):
        p = rng.normal(0, 0.32, 2)
        if np.hypot(*p) > 0.85:
            p = p / np.hypot(*p) * rng.uniform(0.5, 0.85)
        rad = float(np.clip(0.006 * math.exp(rng.normal(0, 0.55)), 0.002, 0.03))
        b = rng.uniform(0.45, 1.0)
        k = int(rng.integers(2, 5))
        ang = rng.uniform(0, TAU)
        stretch = rng.uniform(0.3, 1.0) * (3.0 if rng.random() < 0.15 else 1.0)
        pts = [p + rad * stretch * j * np.array([math.cos(ang), math.sin(ang)]) + rng.normal(0, rad * 0.4, 2)
               for j in range(k)]
        w = rad * np.linspace(1.0, 0.45, k) * rng.uniform(0.8, 1.2, k)
        target = soft if rng.random() < 0.3 else sharp
        cv.stroke(target, np.array(pts, F), w, b)
    a = np.maximum(sharp, blur(soft, size * ss * 0.004) * 1.3)
    lum = 0.7 + 0.3 * clip01(a)
    return finish(lum, a, size, size)
