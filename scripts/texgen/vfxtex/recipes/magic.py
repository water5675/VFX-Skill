"""Magic circles, abstract rune glyphs, vortex, portal, orbs."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, fbm2, fbm3, noise1, n01, worley, blur, finish, rgba,
                    cover, warp2)
from ..flipbook import build_sheet
from . import recipe, pe

# ----------------------------------------------------------------------------
# abstract glyphs: strokes on a 3x3 lattice, arcs, hooks, dots (never letters)
# ----------------------------------------------------------------------------
_LAT = [(x, y) for y in (-1, 0, 1) for x in (-1, 0, 1)]


def glyph_strokes(rng, n_min=3, n_max=5):
    strokes = []
    n = int(rng.integers(n_min, n_max + 1))
    kinds = ["arc", "line", "hook", "chev", "dot", "arc"]
    used_arc = False
    for k in range(n):
        kind = kinds[int(rng.integers(0, len(kinds)))] if k else "arc"
        if kind == "arc":
            c = np.array(_LAT[int(rng.integers(0, 9))], F) * 0.5
            rad = rng.uniform(0.45, 0.9)
            a0 = rng.uniform(0, TAU)
            span = rng.uniform(1.6, 3.6)
            a = np.linspace(a0, a0 + span, 16)
            pts = np.stack([c[0] + rad * np.cos(a), c[1] + rad * np.sin(a)], 1)
            used_arc = True
        elif kind == "line":
            i, j = rng.choice(9, 2, replace=False)
            pts = np.array([_LAT[i], _LAT[j]], F)
        elif kind == "hook":
            i, j = rng.choice(9, 2, replace=False)
            p0, p1 = np.array(_LAT[i], F), np.array(_LAT[j], F)
            d = p1 - p0
            nrm = np.array([-d[1], d[0]], F) * rng.choice([-0.35, 0.35])
            pts = np.array([p0, p1, p1 + nrm - d * 0.15], F)
        elif kind == "chev":
            i, j, l = rng.choice(9, 3, replace=False)
            pts = np.array([_LAT[i], _LAT[j], _LAT[l]], F) * 0.85
        elif kind == "zig":
            x = np.linspace(-0.9, 0.9, 4)
            y = np.array([0.6, -0.6, 0.6, -0.6]) * rng.uniform(0.4, 0.9)
            ang = rng.uniform(0, math.pi)
            c, s = math.cos(ang), math.sin(ang)
            pts = np.stack([x * c - y * s, x * s + y * c], 1)
        else:
            c = np.array(_LAT[int(rng.integers(0, 9))], F) * 0.8
            pts = np.array([c, c + 0.001], F)
        strokes.append((kind, np.clip(np.asarray(pts, F), -1.05, 1.05)))
    if not used_arc:
        a = np.linspace(0, TAU, 24)
        rad = rng.uniform(0.2, 0.35)
        c = np.array(_LAT[int(rng.integers(0, 9))], F) * 0.6
        strokes.append(("ring", np.stack([c[0] + rad * np.cos(a), c[1] + rad * np.sin(a)], 1).astype(F)))
    return strokes


def draw_glyph(cv, target, strokes, center, size, ang, w, taper=False, value=1.0):
    c, s = math.cos(ang), math.sin(ang)
    for kind, pts in strokes:
        p = pts * size
        q = np.stack([p[:, 0] * c - p[:, 1] * s, p[:, 0] * s + p[:, 1] * c], 1) + np.asarray(center, F)
        n = len(q)
        if kind == "dot":
            cv.stroke(target, q, w * 1.9, value)
        elif taper:
            ww = w * (0.35 + 0.9 * np.sin(np.linspace(0.15, math.pi - 0.15, n)))
            cv.stroke(target, q, ww, value)
        else:
            cv.stroke(target, q, w, value)


def ring_line(r, R, w, px):
    return cover(np.abs(r - R) - w, px)


def ticks(r, th, n, r0, r1, w, px, phase=0.0):
    u = th * n / TAU + phase
    dist = np.abs(u - np.round(u)) * TAU * r / n
    return cover(dist - w, px) * cover(r0 - r, px) * cover(r - r1, px)


def dashes(r, th, R, w, n, duty, px, phase=0.0):
    u = th * n / TAU + phase
    f = u - np.floor(u)
    seg = TAU * R / n
    d_arc = np.maximum(-f, f - duty) * seg
    return ring_line(r, R, w, px) * cover(d_arc, px)


def poly_path(n, k, R, rot):
    idx = [(i * k) % n for i in range(n + 1)]
    if math.gcd(n, k) != 1:
        return None
    return np.array([(R * math.cos(rot + TAU * i / n), R * math.sin(rot + TAU * i / n)) for i in idx], F)


def _glow_lines(lines, res, amt=1.0):
    g1 = blur(lines, res * 0.005)
    g2 = blur(lines, res * 0.025)
    a = clip01(lines + amt * (0.9 * g1 + 0.6 * g2))
    lum = 0.82 + 0.18 * lines
    return lum, a


@recipe("single", use="Original magic circle / sigil (presets: arcane, tech, sun). Ground decals, cast circles.",
        roblox=pe(light=(0.8, 1.0), extra={"Orientation": "VelocityPerpendicular (flat)", "RotSpeed": "10-40",
                                          "also": "Decal / SurfaceGui ImageLabel"}), tint=(0.6, 0.8, 1.0))
def magic_circle(seed=0, size=1024, ss=2, preset="arcane"):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    px = cv.px
    r, th = polar(cv.X, cv.Y)
    L = cv.zeros()

    def add(m):
        np.maximum(L, m, out=L)

    def glyph_ring(R, count, gsize, w, rot=0.0):
        for j in range(count):
            a = rot + TAU * j / count
            ctr = (R * math.cos(a), R * math.sin(a))
            draw_glyph(cv, L, glyph_strokes(rng, 2, 3), ctr, gsize, a - math.pi / 2, w)

    def small_rings(R, count, rad, w, rot=0.0):
        for j in range(count):
            a = rot + TAU * j / count
            add(ring_line(np.sqrt((cv.X - R * math.cos(a)) ** 2 + (cv.Y - R * math.sin(a)) ** 2), rad, w, px))

    if preset == "arcane":
        add(ring_line(r, 0.93, 0.006, px))
        add(ring_line(r, 0.895, 0.0025, px))
        glyph_ring(0.825, 18, 0.03, 0.004)
        add(ring_line(r, 0.755, 0.005, px))
        add(ticks(r, th, 72, 0.705, 0.74, 0.0018, px))
        add(ticks(r, th, 12, 0.685, 0.745, 0.004, px, 0.5))
        rot = rng.uniform(0, TAU)
        for k in (0, 1):
            pp = poly_path(3, 1, 0.66, rot + k * math.pi)
            cv.stroke(L, pp, 0.0045)
        add(ring_line(r, 0.66, 0.003, px))
        small_rings(0.66, 6, 0.045, 0.003, rot + math.pi / 6 * 0 + math.pi / 2 * 0)
        add(ring_line(r, 0.36, 0.004, px))
        add(ring_line(r, 0.325, 0.002, px))
        glyph_ring(0.27, 8, 0.028, 0.0035, 0.2)
        add(ring_line(r, 0.19, 0.003, px))
        draw_glyph(cv, L, glyph_strokes(rng, 3, 4), (0, 0), 0.1, 0.0, 0.006)
    elif preset == "tech":
        add(dashes(r, th, 0.93, 0.007, 40, 0.7, px))
        add(ring_line(r, 0.9, 0.002, px))
        add(ticks(r, th, 120, 0.85, 0.88, 0.0016, px))
        add(ticks(r, th, 24, 0.83, 0.88, 0.0045, px))
        for j in range(3):
            a0 = rng.uniform(0, TAU)
            seg = dashes(r, th, 0.77, 0.014, 1, 0.11, px, -a0 / TAU)
            add(seg)
        add(ring_line(r, 0.74, 0.0025, px))
        for k in range(36):
            a = TAU * k / 36
            add(cover(np.sqrt((cv.X - 0.705 * math.cos(a)) ** 2 + (cv.Y - 0.705 * math.sin(a)) ** 2) - (0.007 if k % 3 else 0.011), px))
        rot = rng.uniform(0, TAU)
        for k in (0, 1):
            cv.stroke(L, poly_path(4, 1, 0.64, rot + k * math.pi / 4), 0.004)
        cv.stroke(L, poly_path(3, 1, 0.47, rot + 0.3), 0.0035)
        add(ring_line(r, 0.47, 0.0025, px))
        add(dashes(r, th, 0.4, 0.004, 12, 0.5, px, 0.25))
        for k in range(4):
            a = rot + TAU * k / 4
            d = np.array([math.cos(a), math.sin(a)], F)
            cv.stroke(L, np.array([d * 0.13, d * 0.3], F), [0.006, 0.002])
        add(ring_line(r, 0.12, 0.004, px))
        add(cover(r - 0.035, px))
    else:  # sun
        add(ring_line(r, 0.92, 0.0055, px))
        add(ring_line(r, 0.885, 0.0022, px))
        n = 12
        for j in range(n):
            a = TAU * j / n
            c, s = math.cos(a), math.sin(a)
            tt = np.linspace(-1, 1, 21)
            hw = 0.045 * (1 - tt ** 2)
            for sgn in (-1, 1):
                pts = np.stack([(0.75 + tt * 0.11) * c - sgn * hw * s, (0.75 + tt * 0.11) * s + sgn * hw * c], 1)
                cv.stroke(L, pts.astype(F), 0.0035)
            cv.stroke(L, np.array([(0.69 * c, 0.69 * s), (0.81 * c, 0.81 * s)], F), [0.0015, 0.004])
        add(ring_line(r, 0.62, 0.008, px))
        add(ring_line(r, 0.595, 0.002, px))
        for k in range(24):
            a = TAU * k / 24 + TAU / 48
            d = np.array([math.cos(a), math.sin(a)], F)
            r1 = 0.57 if k % 2 == 0 else 0.5
            cv.stroke(L, np.array([d * 0.41, d * r1], F), [0.004, 0.0008])
        rot = rng.uniform(0, TAU)
        for k in (0, 1):
            cv.stroke(L, poly_path(3, 1, 0.38, rot + k * math.pi), 0.004)
        add(ring_line(r, 0.38, 0.0045, px))
        for k in range(18):
            a = TAU * k / 18
            add(cover(np.sqrt((cv.X - 0.3 * math.cos(a)) ** 2 + (cv.Y - 0.3 * math.sin(a)) ** 2) - 0.008, px))
        add(ring_line(r, 0.13, 0.005, px))
        add(cover(r - 0.06, px, 0.01))
    lum, a = _glow_lines(L, size * ss, 0.55)
    a = a * smoothstep(0.975, 0.94, np.maximum(np.abs(cv.X), np.abs(cv.Y)))
    return finish(lum, a, size, size)


@recipe("flipbook", grid=(4, 4), use="16 abstract rune glyphs (calligraphic strokes + glow). Random frame for floating runes.",
        roblox=pe("Grid4x4", "Random", (0.8, 1.0), {"FlipbookStartRandom": True}), tint=(0.55, 0.85, 1.0))
def rune_glyphs_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 557 + i * 41)
        cv = Canvas(res)
        L = cv.zeros()
        # Bilaterally mirrored strokes around a central stem: reads as a sigil, never as a letter.
        half = []
        for kind, pts in glyph_strokes(r, 2, 4):
            p = pts * 0.62 + np.array([0.38, 0.0], F)
            half.append((kind, p))
            half.append((kind, p * np.array([-1.0, 1.0], F)))
        stem_top, stem_bot = r.uniform(0.55, 1.0), -r.uniform(0.55, 1.0)
        half.append(("line", np.array([[0.0, stem_bot], [0.0, stem_top]], F)))
        a = np.linspace(0, TAU, 28)
        rad = r.uniform(0.12, 0.2)
        cy = r.uniform(-0.4, 0.4)
        half.append(("ring", np.stack([rad * np.cos(a), cy + rad * np.sin(a)], 1).astype(F)))
        half.append(("dot", np.array([[0.0, stem_top + 0.22], [0.0, stem_top + 0.221]], F)))
        draw_glyph(cv, L, half, (0, 0), 0.5, r.uniform(-0.08, 0.08), 0.03, taper=True)
        g1 = blur(L, res * 0.02)
        g2 = blur(L, res * 0.06)
        a = clip01(L + 0.55 * g1 / (g1.max() + 1e-6) + 0.25 * g2 / (g2.max() + 1e-6))
        return rgba(0.8 + 0.2 * L, a)

    return build_sheet(frame, 4, size, ss, seed)


def spiral_streaks(r, th, twist, P, seed, scale=3.0, octaves=4):
    lr = np.log(r + 0.03)
    phi = th + twist * lr
    return fbm2(phi / TAU * P, lr * scale, octaves, px=P, seed=seed, kind="ridged"), phi


@recipe("single", use="Spiral vortex arms with streak detail (tornado tops, suction, charge-up). Spin with RotSpeed.",
        roblox=pe(light=(0.6, 1.0), extra={"RotSpeed": "90-360"}), tint=(0.6, 0.9, 1.0))
def vortex_swirl(seed=0, size=1024, ss=2, arms=3):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    st, phi = spiral_streaks(r, th, 2.4, 9, seed, 3.0)
    nz = fbm2(phi / TAU * 4, np.log(r + 0.03) * 2, 3, px=4, seed=seed + 3)
    arm = (0.5 + 0.5 * np.cos(arms * phi + 1.4 * nz)) ** 2.2
    env = smoothstep(0.93, 0.45, r) * smoothstep(0.0, 0.12, r)
    a = env * clip01(0.18 * arm + 0.95 * arm * st ** 2 + 0.25 * st ** 3)
    core = np.exp(-(r / 0.09) ** 2) * 0.9
    a = clip01(np.maximum(a, core) + 0.12 * smoothstep(0.6, 0.0, r) * arm)
    lum = 0.6 + 0.4 * clip01(st ** 2 * arm * 1.6 + core)
    return finish(lum, a, size, size)


@recipe("single", use="Swirling portal disc with dark centre and energetic rim (alpha-blended, LightEmission low).",
        roblox=pe(light=(0.0, 0.6), extra={"RotSpeed": "30-120", "note": "dark centre needs LightEmission < 1"}),
        tint=(0.7, 0.45, 1.0))
def portal_disc(seed=0, size=1024, ss=2, R=0.78):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    st, phi = spiral_streaks(r, th, 3.2, 12, seed, 4.0, 5)
    edge = R * (1 + 0.025 * noise1(th / TAU * 11, period=11, seed=seed + 2))
    disc = cover(r - edge, cv.px * 1.5)
    rr = clip01(r / R)
    rim = np.exp(-((edge - r) / 0.045) ** 2)
    lum = (0.06 + 0.94 * smoothstep(0.12, 0.95, rr) ** 1.6) * (0.5 + 0.5 * st ** 1.5)
    lum = np.maximum(lum, rim)
    out_r = np.clip(r - edge, 0, None)
    wisp = fbm2(th / TAU * 16, r * 9, 4, px=16, seed=seed + 4, kind="ridged") ** 3
    outer = wisp * np.exp(-out_r / 0.05) * (r > edge) * smoothstep(0.97, 0.85, r)
    a = np.maximum(disc * (0.86 + 0.14 * st), outer * 0.9)
    lum = np.where(disc > 0.01, lum, 0.95)
    return finish(lum, a, size, size)


@recipe("single", use="Energy orb with internal caustic web, fresnel rim and spec highlight (orbs, projectiles, cores).",
        roblox=pe(light=(0.5, 1.0)), tint=(0.5, 0.85, 1.0))
def orb_core(seed=0, size=1024, ss=2, R=0.6):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r = np.sqrt(X * X + Y * Y)
    q = clip01(r / R)
    z = np.sqrt(clip01(1 - q * q))
    sx = X / R / (0.55 + 0.45 * z)
    sy = Y / R / (0.55 + 0.45 * z)
    wx, wy = warp2(sx * 2, sy * 2, 0.3, 1.0, 3, seed=seed)
    f1, f2, _ = worley(wx * 1.6 + 30, wy * 1.6 + 30, seed=seed + 1)
    web = 1 - smoothstep(0.0, 0.1, f2 - f1)
    f1b, f2b, _ = worley(wx * 3.2 + 60, wy * 3.2 + 60, seed=seed + 2)
    web2 = 1 - smoothstep(0.0, 0.08, f2b - f1b)
    fres = (1 - z) ** 2.2
    core = np.exp(-(r / (0.32 * R)) ** 2)
    disc = cover(r - R, cv.px)
    spec = 0.75 * cover(np.sqrt(((X + 0.34 * R) / 1.3) ** 2 + ((Y - 0.4 * R) / 0.8) ** 2) - 0.055 * R, cv.px * 2, 0.04)
    lum = clip01(0.3 + 0.45 * web * (0.4 + 0.6 * z) + 0.2 * web2 + 0.45 * fres + 0.5 * core + spec)
    a_in = clip01(0.62 + 0.38 * np.maximum(web, fres) + 0.3 * core + spec)
    halo = 0.45 * np.exp(-np.clip(r - R, 0, None) / 0.06) * (r > R)
    a = np.maximum(disc * a_in, halo * smoothstep(0.97, 0.8, r))
    lum = np.where(disc > 0.01, lum, 0.9)
    return finish(lum, a, size, size)


@recipe("flipbook", grid=(8, 8), loop=True, use="Looping swirling energy shell (shields, bubbles of power, charge orbs).",
        roblox=pe("Grid8x8", "Loop", (0.8, 1.0), {"FlipbookFramerate": "24-30"}), tint=(0.45, 0.8, 1.0))
def orb_shell_8x8(seed=0, size=1024, ss=2, R=0.8):
    res = size // 8 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X / R, cv.Y / R
        q2 = X * X + Y * Y
        inside = q2 < 1
        z = np.sqrt(clip01(1 - q2))
        lat = np.arcsin(np.clip(Y, -1, 1))
        out = np.zeros_like(X)
        for sgn, wgt in ((1.0, 1.0), (-1.0, 0.4)):
            lon = np.arctan2(X, sgn * z)
            u = lon / TAU * 6 + t * 6
            st = fbm3(u, lat * 2.2, t * 2.0, 4, 6, 0, 2, seed=seed + (0 if sgn > 0 else 5), kind="ridged")
            out += wgt * st ** 2.5
        fres = (1 - z) ** 2.4
        a = inside * clip01(0.06 + 0.55 * fres + out * (0.45 + 0.75 * fres))
        r = np.sqrt(q2) * R
        rim = np.exp(-((r - R) / 0.02) ** 2) * 0.7
        halo = 0.3 * np.exp(-np.clip(r - R, 0, None) / 0.04) * (r > R)
        a = clip01(np.maximum(a, np.maximum(rim, halo)))
        lum = 0.7 + 0.3 * clip01(out * 1.5 + fres)
        return rgba(lum, a)

    return build_sheet(frame, 8, size, ss, seed, loop=True)
