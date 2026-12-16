"""Hero set A: bold slashes, smears, speed lines, toon impact flash, rough shockwave.

Graphic, cel-shaded shapes that fill 80-92 % of the cell at their peak frame, with hard edges,
2-3 flat value bands and dissolves that break into slivers / shards instead of fading.
"""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, linstep, polar, rotate, fbm2, noise1, n01, rgba, ease_out, ease_in,
                    sd_polygon, blur)
from ..flipbook import build_sheet
from . import recipe, pe
from .hero_kit import (FILL, hard, bands, taper, fit, keep_above, polar_streak_noise, star_poly, xform_pts,
                       rough_ring)


# ----------------------------------------------------------------------------
# crescent geometry: outer circle minus an offset inner circle (moon crescent)
# ----------------------------------------------------------------------------
def _crescent_setup(rng):
    R1 = 1.0
    ex = rng.uniform(0.1, 0.16)
    oy = rng.uniform(0.5, 0.54)
    R2 = 0.97
    dx, dy = ex, -oy
    d = math.hypot(dx, dy)
    a = (R1 * R1 - R2 * R2 + d * d) / (2 * d)
    h = math.sqrt(max(1e-9, R1 * R1 - a * a))
    mx, my = a * dx / d, a * dy / d
    p1 = (mx - h * dy / d, my + h * dx / d)
    p2 = (mx + h * dy / d, my - h * dx / d)
    tail, head = (p1, p2) if p1[0] > p2[0] else (p2, p1)
    a_tail = math.atan2(tail[1], tail[0])
    a_head = math.atan2(head[1], head[0])
    span = (a_head - a_tail) % TAU
    return dict(R1=R1, R2=R2, ex=ex, oy=oy, a_tail=a_tail, span=span, rot=math.radians(rng.uniform(-14, -6)))


def _crescent_geo(u, v, G):
    r1 = np.sqrt(u * u + v * v)
    th = np.arctan2(v, u)
    s = np.mod(th - G["a_tail"], TAU) / G["span"]
    valid = s <= 1.0
    s = np.where(valid, s, np.where(s > 0.5 * (1 + TAU / G["span"]), 0.0, 1.0)).astype(F)
    r2 = np.sqrt((u - G["ex"]) ** 2 + (v + G["oy"]) ** 2)
    dout = (G["R1"] - r1).astype(F)
    din = (r2 - G["R2"]).astype(F)
    W = np.maximum(dout + din, 1e-4)
    return s, dout, din, W


def _crescent_mask(G):
    def m(U, V):
        u, v = rotate(U, V, G["rot"])
        _, dout, din, _ = _crescent_geo(u, v, G)
        return (dout > 0) & (din > 0)
    return m


@recipe("flipbook", grid=(4, 4), use="Hero one-shot crescent slash: thick blade sweep grows from one tip, holds with a hard bright "
        "leading edge and cel bands, then erodes from the tail into long slivers. Fills the cell.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.25-0.4", "Size": "6-12 studs",
                                                      "Rotation": "align to swing", "note": "lead edge = outer (convex) edge"}),
        tint=(0.7, 0.9, 1.0))
def slash_crescent_bold_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    G = _crescent_setup(np.random.default_rng(seed))
    k, uc, vc = fit(_crescent_mask(G), target=0.81)
    rng0 = np.random.default_rng(seed + 5)
    streaks = []
    for i in range(5):
        e = [0.3, 0.46, 0.62, 0.74, 0.86][i] + rng0.uniform(-0.04, 0.04)
        a = rng0.uniform(0.04, 0.3)
        b = min(0.97, a + rng0.uniform(0.45, 0.7))
        streaks.append((e, a, b, rng0.uniform(0.008, 0.016), i % 2 == 1))

    def frame(t, rng):
        cv = Canvas(res)
        g = 0.93 + 0.07 * ease_out(t / 0.27, 2.0)
        U = cv.X / (k * g) + uc
        V = cv.Y / (k * g) + vc
        # the blade keeps sweeping a little while it holds (rotation about the fitted centre)
        U, V = rotate(U - uc, V - vc, -0.1 * ease_out(t, 1.5) + 0.05)
        u, v = rotate(U + uc, V + vc, G["rot"])
        pxl = cv.px / (k * g)
        s, dout, din, W = _crescent_geo(u, v, G)
        d = clip01(dout / W)
        # silhouette: hard outer (leading) edge; trailing (inner) edge torn into slanted teeth
        q = s * 8.0 + 1.1 * noise1(s * 2.5, seed=seed + 3) - 0.5 * t
        tooth = q - np.floor(q)
        tdepth = 0.18 + 0.5 * n01(noise1(np.floor(q) * 0.61, seed=seed + 4), 2.6)
        rag = tdepth * tooth ** 2.6 * smoothstep(0.03, 0.25, s) * smoothstep(1.0, 0.85, s)
        alpha = hard(-dout, pxl) * hard(-(din - rag * W), pxl)
        tear = n01(fbm2(s * 3.0, d * 9.0, 3, seed=seed + 7), 1.9)
        alpha *= keep_above(tear - 0.9 * smoothstep(0.62, 1.0, d), 0.0, 0.03)
        # cel bands: bright leading edge, mid, dark inner
        e1 = (0.26 + 0.05 * noise1(s * 5.0, seed=seed + 11)) * W
        e2 = (0.58 + 0.08 * noise1(s * 3.0, seed=seed + 12)) * W
        lum = bands(dout, [e1, e2], [1.0, 0.8, 0.6], pxl)
        # long streaks following the curve (bright lines and cut gaps)
        for e, a, b, w, gap in streaks:
            hw = w * taper((s - a) / (b - a), 0.55, 1.2) * ((s > a) & (s < b))
            line = hard(np.abs(dout - e * W) - hw, pxl) * (hw > 1e-4)
            if gap:
                alpha = alpha * (1 - line)
            else:
                lum = np.maximum(lum, line)
        # grow from the tail tip with a slanted blade-like front
        s_hi = 0.34 + 0.8 * ease_out(t / 0.2, 1.6) if t < 0.2 else 1.14
        alpha *= hard((s - s_hi + 0.14 * d) * G["span"], pxl)
        # erode from the tail into long slivers
        if t > 0.38:
            amt = 0.97 * float(linstep(0.38, 1.0, t)) ** 0.8
            N = n01(fbm2(s * 2.4, d * 7.5, 3, seed=seed + 21), 1.8)
            E = 0.5 * s + 0.32 * N + 0.18 * (1 - d)
            alpha *= keep_above(E, amt, 0.008)
            lum = lum * (1 - 0.2 * amt)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="Hero one-shot blade smear: flat 5:1 lens, sharp both ends, saw-toothed trailing edge and "
        "speed streaks; dissolves into jagged zigzag remnants. Aligned to +X.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.2-0.35", "Orientation": "VelocityParallel or rotate to swing",
                                                      "Size": "NumberSequence, X stretched by the swing"}),
        tint=(0.85, 0.95, 1.0))
def slash_smear_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    thick0 = 0.4
    bend = 0.12
    teeth_f = rng0.uniform(9.0, 10.5)
    streaks = [(0.36, -0.75, 0.55, 0.012, True), (0.56, -0.55, 0.85, 0.009, True), (0.2, -0.4, 0.72, 0.008, False)]
    k = 0.83

    def frame(t, rng):
        cv = Canvas(res)
        g = 0.9 + 0.1 * ease_out(t / 0.2, 2)
        u = cv.X / (k * g) + 0.05 - 0.07 * ease_out(t, 1.5)
        v = cv.Y / (k * g) - bend * (1 - u * u)
        pxl = cv.px / (k * g)
        sl = (u + 1) / 2
        w = thick0 * taper(sl, 0.62, 0.85) * (0.55 + 0.45 * ease_out(t / 0.12, 2))
        top = 0.5 * w
        bot = -0.5 * w
        q = u * teeth_f + 1.2 * noise1(u * 2.0, seed=seed + 1) + 0.5 * t
        saw = q - np.floor(q)
        depth = 0.55 * w * n01(noise1(np.floor(q) * 0.53, seed=seed + 2), 2.6) ** 2 * smoothstep(-0.95, -0.7, u)
        bot_e = bot + depth * saw ** 2.6
        alpha = hard(v - top, pxl) * hard(bot_e - v, pxl)
        thick = np.maximum(top - bot, 1e-4)
        dtop = top - v
        lum = bands(dtop, [0.26 * thick, 0.6 * thick], [1.0, 0.8, 0.6], pxl)
        for fr, a, b, ww, gap in streaks:
            hh = ww * taper((u - a) / (b - a), 0.6, 1.0) * ((u > a) & (u < b))
            line = hard(np.abs(dtop - fr * thick) - hh, pxl) * (hh > 1e-4)
            if gap:
                alpha = alpha * (1 - line)
            else:
                lum = np.maximum(lum, line)
        # wipe in from the left tip
        u_hi = -0.2 + 1.4 * ease_out(t / 0.14, 1.8) if t < 0.14 else 1.3
        alpha *= hard(u - u_hi + 0.25 * (dtop / thick), pxl)
        if t > 0.33:
            amt = 0.9 * float(linstep(0.33, 1.0, t)) ** 0.85
            vn = dtop / thick - 0.5
            zq = u * 13.0 + 0.4 * noise1(u * 3.0, seed=seed + 5)
            zig = np.abs(zq - np.floor(zq) - 0.5) * 2
            N = n01(fbm2(u * 1.3, vn * 4.0 + 0.3 * zig, 3, seed=seed + 6), 1.9)
            E = 0.5 * sl + 0.5 * N
            alpha *= keep_above(E, amt, 0.008)
            lum = lum * (1 - 0.18 * amt)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
def _taper_stroke(cv, alpha, lum, p0, p1, hw, val, head=0.75, pa=0.75, pb=0.6, n=13):
    """Needle from p0 (tail) to p1: width rises as s^pa to `head`, then falls as (1-s)^pb to the tip."""
    ss_ = np.linspace(0, 1, n)
    pts = np.array([p0 + (p1 - p0) * s for s in ss_], F)
    wid = hw * np.where(ss_ < head, (ss_ / head) ** pa, ((1 - ss_) / (1 - head)) ** pb)
    wid[0] = wid[-1] = 0.0
    m = cv.zeros()
    cv.stroke(m, pts, wid)
    np.maximum(alpha, m, out=alpha)
    lum[:] = np.where(m > 0.5, np.maximum(lum, val), lum)


@recipe("flipbook", grid=(4, 4), use="Hero one-shot anime speed lines along +X: 9-14 tapered lines of very different thickness "
        "and length shoot across and thin out.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.2-0.35", "Orientation": "VelocityParallel"}),
        tint=(1.0, 1.0, 1.0))
def speedlines_linear_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    n = int(rng0.integers(11, 14))
    ys = (np.arange(n) + 0.5) / n * 1.58 - 0.79 + rng0.uniform(-0.04, 0.04, n)
    ys[0], ys[-1] = -0.8, 0.8
    fat = set(rng0.choice(np.arange(1, n - 1), 3, replace=False).tolist())
    lines = []
    for i in range(n):
        f = i in fat
        hw = rng0.uniform(0.045, 0.06) if f else rng0.uniform(0.008, 0.024)
        L = rng0.uniform(1.35, 1.7) if f else rng0.uniform(0.7, 1.45)
        lines.append(dict(y=float(ys[i]), hw=hw, L=L, h0=rng0.uniform(-0.1, 0.45), delay=rng0.uniform(0, 0.12),
                          end=0.86 if (f or rng0.random() < 0.4) else rng0.uniform(0.5, 0.8),
                          dur=rng0.uniform(0.75, 0.88), val=1.0 if f else rng0.choice([0.78, 0.9, 1.0])))

    def frame(t, rng):
        cv = Canvas(res)
        alpha = cv.zeros()
        lum = np.full_like(alpha, 0.78)
        for ln in lines:
            E = ln["end"]
            tt = float(np.clip((t - ln["delay"]) / ln["dur"], 0, 1))
            if t < ln["delay"]:
                tt = 0.0
            head = ln["h0"] + (E - ln["h0"]) * ease_out(min(1.0, tt / 0.45), 1.8)
            tail0 = max(-0.86, head - ln["L"])
            tail = tail0 + (E - tail0) * ease_in(float(np.clip((tt - 0.3) / 0.7, 0, 1)), 1.6)
            if head - tail < 0.02:
                continue
            hw = ln["hw"] * (1 - 0.55 * tt) * min(1.0, (head - tail) / 0.5 + 0.3)
            _taper_stroke(cv, alpha, lum, np.array([tail, ln["y"]], F), np.array([head, ln["y"]], F), hw, ln["val"],
                          head=0.8, pa=0.9, pb=0.75)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(4, 4), use="Hero one-shot radial speed lines: tapered spikes shoot outward from an empty centre, uneven "
        "lengths and widths (impact focus lines, dash bursts).",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.2-0.35", "Size": "8-16 studs"}), tint=(1.0, 1.0, 1.0))
def speedlines_radial_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    n = 30
    angs = np.sort((np.arange(n) + rng0.uniform(-0.38, 0.38, n)) / n * TAU)
    spec = []
    for i in range(n):
        fat = rng0.random() < 0.22
        spec.append(dict(a=float(angs[i]), r0=rng0.uniform(0.2, 0.36), L=rng0.uniform(0.3, 0.62) * (1.2 if fat else 1),
                         hw=rng0.uniform(0.032, 0.05) if fat else rng0.uniform(0.008, 0.022), delay=rng0.uniform(0, 0.1),
                         val=1.0 if fat else rng0.choice([0.8, 1.0])))

    def frame(t, rng):
        cv = Canvas(res)
        alpha = cv.zeros()
        lum = np.full_like(alpha, 0.8)
        E = 0.86
        for sp in spec:
            tt = float(np.clip((t - sp["delay"]) / (1 - sp["delay"]), 0, 1))
            d = np.array([math.cos(sp["a"]), math.sin(sp["a"])], F)
            lim = E / max(abs(d[0]), abs(d[1]), 0.70)
            lim = min(lim, E * 1.05)
            r_out = min(lim, sp["r0"] + sp["L"] * (0.45 + 0.55 * ease_out(tt / 0.35, 2)) + 0.25 * ease_out(tt, 2))
            r_in = sp["r0"] + 0.06 * tt + (r_out - sp["r0"]) * ease_in(float(np.clip((tt - 0.3) / 0.7, 0, 1)), 1.5)
            if r_out - r_in < 0.02:
                continue
            hw = sp["hw"] * (1 - 0.5 * tt)
            _taper_stroke(cv, alpha, lum, d * r_in, d * r_out, hw, sp["val"], head=0.62, pb=0.8)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
def _local(X, Y, c, ang, off, scale):
    """Inverse of: rotate by ang about c, scale about c, then translate by off."""
    x = X - c[0] - off[0]
    y = Y - c[1] - off[1]
    cs, sn = math.cos(-ang), math.sin(-ang)
    return (x * cs - y * sn) / scale + c[0], (x * sn + y * cs) / scale + c[1]


@recipe("flipbook", grid=(4, 4), use="Hero one-shot toon impact flash: hard irregular star (8-12 uneven spikes), white core + grey "
        "rim band, full size by frame 2, then breaks apart into shards and hollows out.",
        roblox=pe("Grid4x4", "OneShot", (0.6, 1.0), {"Lifetime": "0.2-0.35", "Rotation": "random", "Size": "4-8 studs"}),
        tint=(1.0, 0.92, 0.6))
def impact_flash_toon_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    n = int(rng0.integers(9, 12))
    verts, tips = star_poly(rng0, n, 1.0, 0.4, jit_len=0.42, jit_ang=0.32, rot=rng0.uniform(0, TAU))
    verts = verts * (FILL / np.abs(verts).max())
    pieces = []
    for i in range(n):
        tip = verts[2 * i]
        a_in = verts[2 * i - 1]
        b_in = verts[2 * i + 1]
        c = rng0.uniform(0.38, 0.55)
        p1 = a_in + (tip - a_in) * c
        p2 = b_in + (tip - b_in) * c
        dirv = tip / (np.hypot(*tip) + 1e-6)
        for poly, out, kind in (([[0, 0], a_in, b_in], 0.12, 0), ([a_in, p1, p2, b_in], 0.2, 1), ([p1, tip, p2], 0.16, 2)):
            poly = np.array(poly, F)
            pieces.append(dict(poly=poly, c=poly.mean(0), dir=dirv * out * rng0.uniform(0.7, 1.3), kind=kind,
                               rot=rng0.uniform(-0.5, 0.5), life=rng0.uniform(0.62, 1.08) - 0.12 * (kind == 0)))
    inset = 0.1

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        if t <= 1 / 15 + 1e-6:
            g = 0.52 + 0.5 * (t * 15)
        else:
            g = 1.02 - 0.02 * float(smoothstep(1 / 15, 0.2, t))
        b = float(np.clip((t - 0.2) / 0.8, 0, 1)) ** 0.85
        if b <= 0:
            sd = sd_polygon(X / g, Y / g, verts) * g
            alpha = hard(sd, cv.px)
            lum = bands(-sd, [inset * g], [0.66, 1.0], cv.px)
            return rgba(lum, alpha)
        alpha = cv.zeros()
        lum = np.full_like(alpha, 0.66)
        hole = 0.42 * FILL * b ** 0.8
        for p in pieces:
            sc = 1 - 0.62 * b * (0.7 + 0.3 * p["kind"] / 2)
            if b > p["life"] + 0.05:
                continue
            sc *= 1 - float(smoothstep(p["life"] - 0.35, p["life"] + 0.05, b))
            if sc <= 0.02:
                continue
            lx, ly = _local(X, Y, p["c"], p["rot"] * b, p["dir"] * ease_out(b, 2.0), sc)
            sdp = sd_polygon(lx, ly, p["poly"]) * sc
            m = hard(sdp + cv.px * 0.6, cv.px)
            if p["kind"] == 0:
                m = m * hard(hole - np.sqrt(lx * lx + ly * ly), cv.px / sc)
            if m.max() <= 0:
                continue
            sds = sd_polygon(lx, ly, verts)
            l = bands(-sds, [inset], [0.66, 1.0], cv.px / sc)
            lum = np.where(m > alpha, l, lum)
            alpha = np.maximum(alpha, m)
        return rgba(lum * (1 - 0.15 * b), alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="Hero one-shot rough shockwave: thick ring (band ~16 % of radius at birth) with a sharp outer "
        "edge and a noise-eaten streaky inner edge; thins as it grows and breaks into tapered arcs.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.3-0.5", "Orientation": "VelocityPerpendicular for ground rings"}),
        tint=(0.85, 0.93, 1.0))
def shockwave_rough_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        r, th = polar(cv.X, cv.Y)
        R = 0.46 + 0.36 * ease_out(min(1.0, t / 0.5), 2.2) + 0.02 * t
        frac = 0.17 - 0.1 * float(smoothstep(0.1, 1.0, t))
        br = -1.0 if t < 0.36 else 0.1 + 0.72 * float(linstep(0.36, 1.0, t)) ** 0.9
        thin = 1.0 - 0.75 * float(smoothstep(0.7, 1.0, t))
        alpha, lum = rough_ring(cv, r, th, R, R * frac * thin, seed, breaks=br)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)
