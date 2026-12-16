"""Sparks, shards, faceted rock chunks and ember dots."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, worley, hash01, blur, finish, rgba, cover, sd_polygon)
from ..flipbook import build_sheet
from . import recipe, pe

LIGHT = np.array([-0.55, 0.6, 0.58], F) / np.linalg.norm([-0.55, 0.6, 0.58])


def spark_stroke(cv, core, pts, w, val=1.0):
    n = len(pts)
    widths = np.linspace(0.0, w, n) ** 1.0
    vals = np.linspace(0.2, 1.0, n) ** 1.3 * val
    cv.stroke(core, pts, widths, vals)


@recipe("flipbook", grid=(4, 4), use="16 spark variants (streaks, clusters, curved, dotted). FlipbookMode Random per particle.",
        roblox=pe("Grid4x4", "Random", (1.0, 1.0), {"Orientation": "VelocityParallel", "FlipbookStartRandom": True}),
        tint=(1.0, 0.75, 0.35))
def sparks_sheet_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 977 + i * 31)
        cv = Canvas(res)
        core = cv.zeros()
        kind = i % 4
        ang = r.uniform(0, TAU)
        d = np.array([math.cos(ang), math.sin(ang)], F)
        if kind == 0:
            L = r.uniform(1.2, 1.5)
            head = d * L / 2
            pts = np.array([head - d * L * k for k in np.linspace(1, 0, 12)], F)
            spark_stroke(cv, core, pts, r.uniform(0.018, 0.03))
        elif kind == 1:
            c = r.uniform(-0.15, 0.15, 2)
            for _ in range(int(r.integers(4, 8))):
                a = r.uniform(0, TAU)
                dd = np.array([math.cos(a), math.sin(a)], F)
                L = r.uniform(0.25, 0.72)
                s0 = r.uniform(0.05, 0.2)
                pts = np.array([c + dd * (s0 + L * k) for k in np.linspace(0, 1, 8)], F)
                pts = np.clip(pts, -0.85, 0.85)
                spark_stroke(cv, core, pts, r.uniform(0.01, 0.022), r.uniform(0.6, 1.0))
        elif kind == 2:
            L = r.uniform(1.0, 1.4)
            bend = r.uniform(0.25, 0.5) * r.choice([-1, 1])
            nrm = np.array([-d[1], d[0]], F)
            ks = np.linspace(0, 1, 20)
            pts = np.array([d * (k - 0.5) * L + nrm * bend * (k - 0.5) ** 2 * 1.6 - nrm * bend * 0.2 for k in ks], F)
            pts = np.clip(pts, -0.85, 0.85)
            spark_stroke(cv, core, pts, r.uniform(0.016, 0.026))
        else:
            L = r.uniform(1.1, 1.45)
            ks = np.linspace(0, 1, 7)
            for j in range(len(ks) - 1):
                if j % 2 == 0 or j == len(ks) - 2:
                    a0, a1 = ks[j], ks[j + 1] * 0.97 + ks[j] * 0.03
                    p0 = d * (a0 - 0.5) * L
                    p1 = d * (a1 - 0.5) * L
                    w = 0.008 + 0.02 * a1
                    cv.stroke(core, np.array([p0, p1], F), [w * 0.3, w], [0.3 + 0.7 * a0, 0.3 + 0.7 * a1])
        g = blur(core, res * 0.012)
        g = g / (g.max() + 1e-6)
        a = clip01(core + 0.35 * g)
        lum = 0.75 + 0.25 * clip01(core * 1.3)
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)


def irregular_poly(rng, L, W, k=None, jit=0.25):
    k = k or int(rng.integers(5, 8))
    angs = np.sort(rng.uniform(0, TAU, k))
    angs = np.sort((angs + np.linspace(0, TAU, k, endpoint=False)) / 2)
    rr = rng.uniform(1 - jit, 1 + jit * 0.4, k)
    return np.stack([L * np.cos(angs) * rr, W * np.sin(angs) * rr], 1).astype(F)


def xform(verts, ang, off):
    c, s = math.cos(ang), math.sin(ang)
    R = np.array([[c, -s], [s, c]], F)
    return verts @ R.T + np.asarray(off, F)


def faceted(cv, lum, alpha, verts, rng, ridge=True, outline=0.0, ridge_lines=True):
    """Fan-faceted polygon with flat shaded facets and bright ridge lines."""
    verts = np.asarray(verts, F)
    c = verts.mean(0) + rng.uniform(-0.25, 0.25, 2).astype(F) * (verts.max(0) - verts.min(0)) * 0.3
    m = cv.polygon_mask(verts)
    n = len(verts)
    for i in range(n):
        a, b = verts[i], verts[(i + 1) % n]
        mid = (a + b) / 2 - c
        nrm = np.array([mid[0] * 2.2 + rng.normal(0, 0.25), mid[1] * 2.2 + rng.normal(0, 0.25), 1.0], F)
        nrm /= np.linalg.norm(nrm)
        shade = 0.3 + 0.7 * max(0.0, float(nrm @ LIGHT))
        tm = cv.polygon_mask(np.array([c, a, b], F)) * m
        lum[:] = lum * (1 - tm) + shade * tm
    if ridge_lines:
        rl = cv.zeros()
        for v in verts:
            cv.stroke(rl, np.array([c, v], F), [cv.px * 1.6, cv.px * 0.6], 1.0)
        rl *= m
        lum[:] = np.maximum(lum, rl * 0.98)
    if outline > 0:
        sd = sd_polygon(cv.X, cv.Y, verts)
        edge = cover(-sd - outline, cv.px)
        lum[:] = np.where(m > 0, lum * (0.45 + 0.55 * edge), lum)
    np.maximum(alpha, m, out=alpha)


@recipe("flipbook", grid=(4, 4), use="16 angular fragments with shaded facets (glass, crystal, stone shrapnel). Random frame.",
        roblox=pe("Grid4x4", "Random", (0.0, 0.5), {"RotSpeed": "random", "FlipbookStartRandom": True}),
        tint=(0.7, 0.9, 1.0))
def shards_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 733 + i * 17)
        cv = Canvas(res)
        lum = np.full((res, res), 0.6, F)
        alpha = cv.zeros()
        count = 1 if i % 3 else int(r.integers(2, 4))
        for k in range(count):
            sc = 1.0 if count == 1 else r.uniform(0.38, 0.55)
            L = r.uniform(0.55, 0.82) * sc
            W = L * r.uniform(0.28, 0.55)
            v = irregular_poly(r, L, W)
            off = (0, 0) if count == 1 else r.uniform(-0.4, 0.4, 2)
            v = xform(v, r.uniform(0, TAU), off)
            v = np.clip(v, -0.86, 0.86)
            faceted(cv, lum, alpha, v, r)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(2, 2), use="4 stylised faceted rocks (flat-shaded planes, toon outline). Random frame debris.",
        roblox=pe("Grid2x2", "Random", (0.0, 0.0), {"LightInfluence": "0.5-1", "RotSpeed": "random", "Color": "rock tone"}),
        tint=(0.78, 0.7, 0.6))
def rock_chunks_2x2(seed=0, size=1024, ss=2):
    res = size // 2 * ss

    def frame(t, rng):
        i = int(round(t * 3))
        r = np.random.default_rng(seed * 311 + i * 101)
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        k = int(r.integers(8, 12))
        L, W = r.uniform(0.62, 0.8), r.uniform(0.48, 0.66)
        v = xform(irregular_poly(r, L, W, k, jit=0.16), r.uniform(0, TAU), (0, 0))
        v = np.clip(v, -0.86, 0.86)
        m = cv.polygon_mask(v)
        sd = sd_polygon(X, Y, v)
        f1, f2, cid = worley(X * 2.1 + 20 + i * 7, Y * 2.1 + 20, seed=seed + i, jitter=0.85)
        ids = cid.ravel()
        wts = (m > 0.5).ravel().astype(np.float64)
        cnt = np.bincount(ids, wts, minlength=ids.max() + 1) + 1e-6
        cx = (np.bincount(ids, X.ravel() * wts, minlength=len(cnt)) / cnt)[cid]
        cy = (np.bincount(ids, Y.ravel() * wts, minlength=len(cnt)) / cnt)[cid]
        h1, h2 = hash01(cid, seed + i), hash01(cid, seed + i + 9)
        # facets tilt outward with their centre position so the rock reads round
        nx = cx * 2.2 + (h1 - 0.5) * 0.9
        ny = cy * 2.2 + (h2 - 0.5) * 0.9
        nz = 1.1
        nl = np.sqrt(nx * nx + ny * ny + nz * nz)
        dif = np.clip((nx * LIGHT[0] + ny * LIGHT[1] + nz * LIGHT[2]) / nl, 0, 1)
        lum = 0.34 + 0.75 * dif ** 1.1
        crease = smoothstep(0.0, 0.03, f2 - f1)
        lum = lum * (0.72 + 0.28 * crease)
        lum = lum * (1 - 0.15 * (hash01(cid, seed + 77) > 0.8))
        edge = cover(-sd - 0.012, cv.px)
        lum = lum * (0.45 + 0.55 * edge)
        return rgba(clip01(lum), m)

    return build_sheet(frame, (2, 2), size, ss, seed)


@recipe("single", use="Glowing ember dots (scattered): fire embers, magic dust, sparkle fields.",
        roblox=pe(light=(1.0, 1.0)), tint=(1.0, 0.55, 0.15))
def ember_dots(seed=0, size=512, ss=2, n=30):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    core = cv.zeros()
    for _ in range(n):
        p = rng.normal(0, 0.3, 2)
        if np.hypot(*p) > 0.8:
            p = p / np.hypot(*p) * rng.uniform(0.4, 0.8)
        rc = float(np.clip(0.008 * math.exp(rng.normal(0, 0.5)), 0.004, 0.022))
        a = rng.uniform(0, TAU)
        e = rng.uniform(0.0, 2.5) * rc
        q = p + e * np.array([math.cos(a), math.sin(a)])
        cv.stroke(core, np.array([p, q], F), [rc, rc * 0.7], rng.uniform(0.6, 1.0))
    g1 = blur(core, size * ss * 0.008)
    g2 = blur(core, size * ss * 0.025)
    a = clip01(core + 0.9 * g1 / (g1.max() + 1e-6) + 0.35 * g2 / (g2.max() + 1e-6))
    lum = 0.8 + 0.2 * core
    return finish(lum, a, size, size)
