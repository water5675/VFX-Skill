"""Hero sets C-E: aura flame wisp, rising streak, ground aura ring, energy arcs, plasma orb, gyro ring,
toon ice burst, frost mist and the ice trail strip."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, linstep, polar, fbm2, fbm3, noise1, n01, rgba, ease_out,
                    ease_out_back, finish, blur, erode_soft)
from ..flipbook import build_sheet
from . import recipe, pe, beam
from .hero_kit import FILL, hard, bands, taper, keep_above
from .smoke import make_blobs, puff_density, erode_density


# ----------------------------------------------------------------------------
# C. Aura
# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), loop=True, use="Hero looping aura flame tongue: tall thin two-tone flame that licks upward "
        "with a pointed curling tip; fills the cell height. Stack several around a character.",
        roblox=pe("Grid4x4", "Loop", (0.8, 1.0), {"Lifetime": "0.4-0.8", "FlipbookFramerate": "20-30",
                                                   "Orientation": "FacingCamera", "LockedToPart": True}),
        tint=(1.0, 0.5, 0.15))
def aura_flame_wisp_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    ph = rng0.uniform(0, TAU, 4)
    y0, y1 = -0.86, 0.92

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        H = y1 - y0
        v = (Y - y0) / H
        w = TAU * t
        # centreline: gentle sway at the base, a whipping, curling tip
        xc = (0.03 + 0.2 * v ** 2) * np.sin(w + ph[0] - v * 2.2) + 0.1 * v ** 4 * np.cos(2 * w + ph[1])
        # licks travel upward (integer cycles per loop -> seamless)
        lick = 1 + 0.2 * np.sin(TAU * (v * 2.3 - 2 * t) + ph[2]) + 0.1 * noise1(v * 3 - 4 * t, period=4, seed=seed)
        hw = 0.25 * (1 - v) ** 1.2 * np.sqrt(clip01(v / 0.1)) * lick
        tip_cut = 0.93 + 0.04 * np.sin(w + ph[3])
        d = np.abs(X - xc) - hw
        alpha = hard(d, cv.px) * hard(v - tip_cut, cv.px / H) * (v > 0)
        # a side lick that peels off and rises once per loop
        q = (t + ph[1] / TAU) % 1.0
        v0 = 0.25 + 0.3 * q
        sv = (v - v0) / 0.42
        side = np.sign(np.sin(ph[2])) or 1.0
        xs = xc + side * (0.55 * hw + 0.16 * clip01(sv) ** 1.4 + 0.05 * q)
        hw2 = 0.085 * taper(sv, 0.3, 1.3) * math.sin(math.pi * q) ** 0.5 * (sv > 0) * (sv < 1)
        lick2 = hard(np.abs(X - xs) - hw2, cv.px) * (hw2 > 1e-4)
        alpha = np.maximum(alpha, lick2)
        inner = hard(np.abs(X - xc - 0.04 * v) - 0.48 * hw, cv.px) * hard(v - 0.72 * tip_cut, cv.px / H)
        lum = 0.68 + 0.32 * inner
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed, loop=True)


@recipe("single", use="Single rising streak: bright rounded head (top) with a long thinning tail (power-up rises, aura sparks).",
        roblox=pe(light=(1.0, 1.0), extra={"Orientation": "VelocityParallel", "Speed": "up", "Size": "0.5-2 studs"}),
        tint=(1.0, 0.85, 0.4))
def aura_streak_rise(seed=0, w=256, h=1024, ss=2):
    cv = Canvas(h * ss, w * ss)
    X, Y = cv.X, cv.Y
    s = (Y + 0.92) / 1.72
    W = 0.11
    body = W * clip01(s / 0.86) ** 1.7
    cap = W * np.sqrt(clip01(1 - ((s - 0.86) / 0.14) ** 2))
    hw = np.where(s < 0.86, body, cap) * (s > 0) * (s < 1)
    alpha = hard(np.abs(X) - hw, cv.px)
    head = hard(np.abs(X) - 0.55 * hw, cv.px) * (s > 0.55)
    core = hard(np.abs(X) - 0.22 * hw, cv.px)
    lum = 0.66 + 0.2 * core + 0.34 * head
    lum = np.minimum(lum, 1.0)
    glow = np.exp(-((X / 0.1) ** 2 + ((s - 0.9) / 0.06) ** 2)) * 0.35
    alpha = np.maximum(alpha, glow) * smoothstep(0.24, 0.18, np.abs(X))
    return finish(lum, alpha, w, h)


@recipe("single", use="Top-down ground aura ring: crisp ring with inward-leaning two-tone flame licks on its inner edge and a soft "
        "outer glow (flat ParticleEmitter / Decal under a powered-up character; spin it with Rotation).",
        roblox=pe(light=(0.8, 1.0), extra={"Orientation": "VelocityPerpendicular", "Speed": 0, "RotSpeed": "30-90"}),
        tint=(0.55, 0.75, 1.0))
def ground_aura_ring(seed=0, size=1024, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    R = 0.66
    band = 0.035
    ring = hard(np.abs(r - R) - band, cv.px)
    alpha = ring.copy()
    inner = hard(np.abs(r - R + 0.005) - band * 0.4, cv.px)
    n = 24
    angs = np.sort((np.arange(n) + rng.uniform(-0.3, 0.3, n)) / n * TAU)
    for a in angs:
        L = rng.uniform(0.14, 0.3)
        Wd = rng.uniform(0.045, 0.075)
        lean = rng.uniform(0.25, 0.45)
        rho = (R - band * 0.5 - r) / L
        ok = (rho > -0.2) & (rho < 1)
        cen = a + lean * clip01(rho) ** 1.4
        dth = np.abs(np.mod(th - cen + math.pi, TAU) - math.pi)
        dist = r * dth
        hw = Wd * taper(clip01(rho + 0.2) / 1.2, 0.22, 1.3)
        m = hard(dist - hw, cv.px) * ok
        np.maximum(alpha, m, out=alpha)
        np.maximum(inner, hard(dist - 0.45 * hw, cv.px) * ok * (rho < 0.6), out=inner)
    lum = 0.7 + 0.3 * inner
    glow = 0.5 * np.exp(-(np.clip(r - R, 0, None) / 0.07) ** 1.5) * (r > R)
    alpha = np.maximum(alpha, glow * smoothstep(0.92, 0.82, r))
    return finish(lum, alpha, size, size)


def _jag(rng, p0, p1, depth=5, amp=0.08):
    """Midpoint-displaced jagged polyline from p0 to p1."""
    pts = [np.asarray(p0, F), np.asarray(p1, F)]
    a = amp
    for _ in range(depth):
        out = [pts[0]]
        for i in range(len(pts) - 1):
            m = (pts[i] + pts[i + 1]) / 2
            d = pts[i + 1] - pts[i]
            nrm = np.array([-d[1], d[0]], F) / (np.hypot(*d) + 1e-9)
            out += [m + nrm * rng.uniform(-a, a) * np.hypot(*d), pts[i + 1]]
        pts = out
        a *= 0.62
    return np.array(pts, F)


@recipe("flipbook", grid=(4, 4), use="16 different short curved electric arcs with 1-2 forks, crisp two-tone strokes. Static "
        "variants: FlipbookMode Random / FlipbookStartRandom.",
        roblox=pe("Grid4x4", "Random", (1.0, 1.0), {"FlipbookStartRandom": True, "Lifetime": "0.05-0.15", "Rotation": "random"}),
        tint=(0.55, 0.8, 1.0))
def energy_arc_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 389 + i * 53)
        cv = Canvas(res)
        outer = cv.zeros()
        core = cv.zeros()
        a0 = r.uniform(0, TAU)
        span = r.uniform(1.4, 1.62)
        bend = r.uniform(0.18, 0.4) * r.choice([-1, 1])
        p0 = np.array([math.cos(a0), math.sin(a0)], F) * span / 2
        p1 = -p0
        mid = np.array([-p0[1], p0[0]], F) / (np.hypot(*p0) + 1e-9) * bend
        n = 6
        ts = np.linspace(0, 1, n)
        arc = np.array([(1 - s) ** 2 * p0 + 2 * (1 - s) * s * mid + s ** 2 * p1 for s in ts], F)
        # few, decisive zigzags (no per-point jitter: that reads as beads at 64 px)
        main = np.concatenate([_jag(r, arc[k], arc[k + 1], 2, 0.42)[:-1] for k in range(n - 1)] + [arc[-1:]], 0)
        # centre the bolt's bounding box and scale it to the fill target
        lo, hi = main.min(0), main.max(0)
        main = (main - (lo + hi) / 2) * (0.79 / max(1e-6, float(np.max(hi - lo)) / 2))
        main = np.clip(main, -0.79, 0.79)
        prof = np.sin(np.linspace(0, math.pi, len(main))) ** 0.5
        hw = r.uniform(0.016, 0.024)
        cv.stroke(outer, main, hw * 2.4 * prof)
        cv.stroke(core, main, hw * prof)
        for _ in range(int(r.integers(1, 3))):
            k = int(r.uniform(0.25, 0.7) * len(main))
            d = main[min(k + 3, len(main) - 1)] - main[k]
            ang = math.atan2(d[1], d[0]) + r.choice([-1, 1]) * r.uniform(0.4, 0.9)
            L = r.uniform(0.28, 0.5)
            q1 = main[k] + L * np.array([math.cos(ang), math.sin(ang)], F)
            br = np.clip(_jag(r, main[k], q1, 4, 0.22), -0.79, 0.79)
            bp = np.linspace(1, 0, len(br)) ** 0.8
            cv.stroke(outer, br, hw * 1.8 * bp)
            cv.stroke(core, br, hw * 0.7 * bp)
        alpha = np.maximum(outer, 0.22 * blur(outer, res * 0.02))
        lum = 0.66 + 0.34 * core
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
# D. Orb
# ----------------------------------------------------------------------------
def _rot_y(x, y, z, a):
    c, s = np.cos(a), np.sin(a)
    return x * c + z * s, y, -x * s + z * c


@recipe("flipbook", grid=(8, 8), loop=True, use="Hero looping plasma orb: bright filaments swirl around a darker centre, limb "
        "brightened, crisp disc edge with a short glow. Seamless loop.",
        roblox=pe("Grid8x8", "Loop", (1.0, 1.0), {"Lifetime": "1-2", "FlipbookFramerate": "24-30", "LockedToPart": True}),
        tint=(0.7, 0.5, 1.0))
def orb_plasma_8x8(seed=0, size=1024, ss=2):
    res = size // 8 * ss
    R = 0.76

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        r = np.sqrt(X * X + Y * Y)
        rr = clip01(r / R)
        z = np.sqrt(clip01(1 - rr * rr))
        px, py, pz = X / R, Y / R, z
        tilt = 0.45
        py2 = py * math.cos(tilt) - pz * math.sin(tilt)
        pz2 = py * math.sin(tilt) + pz * math.cos(tilt)
        a1 = TAU * t + 1.4 * py2
        x1, y1, z1 = _rot_y(px, py2, pz2, a1)
        f1 = fbm3(x1 * 1.1 + 5, y1 * 1.1, z1 * 1.1, 3, seed=seed, kind="ridged", gain=0.4)
        a2 = -TAU * 2 * t - 0.8 * py2
        x2, y2, z2 = _rot_y(px, py2, pz2, a2)
        f2 = fbm3(x2 * 1.7, y2 * 1.7 + 3, z2 * 1.7, 2, seed=seed + 7, kind="ridged", gain=0.4)
        fil = clip01((np.maximum(f1, 0.92 * f2) - 0.6) / 0.22)
        fil = fil ** 1.3
        limb = (1 - z) ** 2.2
        inside = hard(r - R, cv.px)
        lum = clip01(0.22 + 0.6 * limb + 0.8 * fil)
        a_in = clip01(0.42 + 0.45 * limb + 0.55 * fil)
        rim = hard(np.abs(r - R + 0.012) - 0.01, cv.px)
        glow = 0.4 * np.exp(-np.clip(r - R, 0, None) / 0.03) * (r > R)
        alpha = np.maximum(inside * a_in, np.maximum(rim * 0.95, glow))
        lum = np.where(rim > 0.5, 1.0, lum)
        lum = np.where(r > R, 1.0, lum)
        return rgba(lum, alpha * smoothstep(0.87, 0.84, r))

    return build_sheet(frame, 8, size, ss, seed, loop=True)


@recipe("single", use="Precise gyro ring: thin ring with 3 gaps, tick marks and one thicker arc segment (orb shells, targeting, "
        "tech/arcane HUD-in-world). Spin several at different speeds.",
        roblox=pe(light=(1.0, 1.0), extra={"RotSpeed": "60-180", "Orientation": "FacingCamera or VelocityPerpendicular"}),
        tint=(0.6, 0.9, 1.0))
def gyro_ring(seed=0, size=1024, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    R = 0.78
    gaps = np.sort(rng.uniform(0, TAU, 3))
    while np.min(np.diff(np.concatenate([gaps, [gaps[0] + TAU]]))) < 1.2:
        gaps = np.sort(rng.uniform(0, TAU, 3))
    gw = rng.uniform(math.radians(5), math.radians(9), 3)

    def gap_mask(ang_arr, extra=0.0):
        m = np.ones_like(ang_arr)
        for g, w in zip(gaps, gw):
            d = np.abs(np.mod(ang_arr - g + math.pi, TAU) - math.pi) * r
            m = m * hard(-(d - (w + extra) * R), cv.px)
        return m

    ring = hard(np.abs(r - R) - 0.006, cv.px) * gap_mask(th)
    # thicker arc segment between the first two gaps
    a0 = gaps[0] + gw[0] + 0.15
    a1 = a0 + math.radians(48)
    dd = np.mod(th - a0, TAU)
    seg_on = dd < (a1 - a0)
    edge = np.minimum(dd, (a1 - a0) - dd) * r
    seg = hard(np.abs(r - (R - 0.03)) - 0.016, cv.px) * seg_on * hard(-edge, cv.px)
    # tick marks inside the ring
    k = 48
    tick_a = np.round(th / TAU * k) * TAU / k
    dt = np.abs(np.mod(th - tick_a + math.pi, TAU) - math.pi) * r
    major = (np.mod(np.round(th / TAU * k), 6) == 0)
    t_in = np.where(major, R - 0.085, R - 0.05)
    ticks = hard(dt - np.where(major, 0.004, 0.0025), cv.px) * (r < R - 0.018) * (r > t_in) * gap_mask(th, 0.03)
    outer_ticks = hard(dt - 0.003, cv.px) * major * (r > R + 0.02) * (r < R + 0.05) * gap_mask(th, 0.03)
    alpha = np.maximum.reduce([ring, seg, ticks, outer_ticks])
    lum = np.where(seg > 0.5, 0.86, 1.0)
    alpha = np.maximum(alpha, 0.12 * blur(alpha, size * ss * 0.006))
    return finish(lum, alpha, size, size)


# ----------------------------------------------------------------------------
# E. Ice
# ----------------------------------------------------------------------------
def _spike_local(X, Y, a):
    c, s = math.cos(a), math.sin(a)
    return X * c + Y * s, -X * s + Y * c


def _spike_shade(u, v, sp, px):
    """Faceted spike in its own frame (u along axis). Returns (mask, lum)."""
    L, W, r0, rid = sp["L"], sp["W"], sp["r0"], sp["rid"]
    hw = W * clip01((L - u) / (L - r0)) * (u > -0.02)
    m = hard(np.abs(v) - hw, px) * hard(u - L, px) * hard(-u - 0.02, px)
    ridge = rid * clip01((L - u) / L) * W
    left = v > ridge
    lum = np.where(left, sp["l_left"], sp["l_right"]).astype(F)
    tipc = u > L * sp["tipc"] + 0.6 * v * sp["tips"]
    lum = np.where(tipc, sp["l_tip"], lum)
    return m, lum


@recipe("flipbook", grid=(4, 4), use="Hero one-shot toon ice burst: sharp faceted crystal spikes (2-3 flat facets each) shoot "
        "out with overshoot, hold, then shatter into drifting shards.",
        roblox=pe("Grid4x4", "OneShot", (0.3, 0.8), {"Lifetime": "0.5-0.9", "Size": "6-12 studs", "Rotation": "random"}),
        tint=(0.6, 0.88, 1.0))
def ice_burst_toon_4x4(seed=0, size=1024, ss=2, n=10):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    angs = np.sort((np.arange(n) + rng0.uniform(-0.3, 0.3, n)) / n * TAU)
    light = np.array([-0.7, 0.7])
    spikes = []
    for a in angs:
        L = rng0.uniform(0.55, 1.0)
        nl = np.array([-math.sin(a), math.cos(a)])
        bright_left = float(nl @ light) > 0
        sp = dict(a=float(a), L=L, W=rng0.uniform(0.1, 0.16) * (0.6 + 0.4 * L), r0=0.06, rid=rng0.uniform(-0.25, 0.25),
                  tipc=rng0.uniform(0.62, 0.78), tips=rng0.choice([-1, 1]) * rng0.uniform(0.3, 1.0),
                  l_left=1.0 if bright_left else 0.55, l_right=0.55 if bright_left else 1.0, l_tip=0.8,
                  cuts=sorted(rng0.uniform(0.3, 0.75, 2).tolist()), slope=rng0.uniform(-0.8, 0.8, 3),
                  rot=rng0.uniform(-0.6, 0.6, 3), life=rng0.uniform(0.7, 1.08, 3), drift=rng0.uniform(0.04, 0.12, 3))
        spikes.append(sp)
    # scale so the burst's bounding box reaches the fill target (tips stay inside the margin)
    # (the burst is re-centred on its own bounding box, so lopsided bursts still fill the cell)
    tx = [0.0] + [sp["L"] * math.cos(sp["a"]) for sp in spikes]
    ty = [0.0] + [sp["L"] * math.sin(sp["a"]) for sp in spikes]
    half = max(max(tx) - min(tx), max(ty) - min(ty)) / 2
    k = 0.84 / half
    ox, oy = (max(tx) + min(tx)) / 2 * k, (max(ty) + min(ty)) / 2 * k
    for sp in spikes:
        sp["L"] *= k
        sp["W"] *= k
    spikes.sort(key=lambda s: -s["L"])

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X + ox, cv.Y + oy
        if t < 0.25:
            g = max(0.25, ease_out_back(t / 0.2, 1.5)) if t < 0.2 else 1.0 + 0.04 * (1 - (t - 0.2) / 0.05)
        else:
            g = 1.0
        g = min(g, 1.02)
        b = float(linstep(0.4, 1.0, t))
        alpha = cv.zeros()
        lum = np.full_like(alpha, 0.55)
        core_r = 0.13 * k * (1 - b) ** 0.5
        if core_r > 0.005:
            r, th = polar(X, Y)
            core = hard(r - core_r * (1 + 0.15 * np.cos(th * 5 + 1)), cv.px)
            alpha = np.maximum(alpha, core)
            lum = np.where(core > 0.5, np.where(X * -0.7 + Y * 0.7 > 0, 0.95, 0.7), lum)
        for sp in spikes:
            if b <= 0:
                u, v = _spike_local(X, Y, sp["a"])
                spg = dict(sp, L=sp["L"] * g, W=sp["W"] * min(1.0, g))
                m, l = _spike_shade(u, v, spg, cv.px)
                lum = np.where(m > 0.5, l, lum)
                alpha = np.maximum(alpha, m)
                continue
            edges = [0.0] + sp["cuts"] + [1.0]
            for j in range(3):
                life = sp["life"][j]
                if b > life:
                    continue
                sc = (1 - 0.5 * b) * (1 - float(smoothstep(life - 0.3, life, b)))
                if sc < 0.03:
                    continue
                c0, c1 = edges[j], edges[j + 1]
                cu = (c0 + c1) / 2 * sp["L"]
                d = np.array([math.cos(sp["a"]), math.sin(sp["a"])])
                cen = d * cu
                off = d * sp["drift"][j] * ease_out(b, 2) * (1 + j)
                ang = sp["rot"][j] * b
                x = X - cen[0] - off[0]
                y = Y - cen[1] - off[1]
                ca, sa = math.cos(-ang), math.sin(-ang)
                lx = (x * ca - y * sa) / sc + cen[0]
                ly = (x * sa + y * ca) / sc + cen[1]
                u, v = _spike_local(lx, ly, sp["a"])
                m, l = _spike_shade(u, v, sp, cv.px / sc)
                s0 = c0 * sp["L"] + sp["slope"][j] * v
                s1 = c1 * sp["L"] + sp["slope"][(j + 1) % 3] * v
                piece = m * (hard(s0 - u, cv.px / sc) if j > 0 else 1.0) * (hard(u - s1, cv.px / sc) if j < 2 else 1.0)
                lum = np.where(piece > 0.5, l, lum)
                alpha = np.maximum(alpha, piece)
        return rgba(lum * (1 - 0.15 * b), alpha)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(4, 4), use="One-shot soft cold mist puff with a few twinkling sparkles; billows out and dissolves.",
        roblox=pe("Grid4x4", "OneShot", (0.3, 0.8), {"Lifetime": "0.8-1.5", "Rotation": "random", "Size": "grow over life"}),
        tint=(0.75, 0.92, 1.0))
def frost_mist_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    sparks = [(rng0.uniform(-0.55, 0.55), rng0.uniform(-0.45, 0.5), rng0.uniform(0.07, 0.15), rng0.uniform(0, 1),
               rng0.uniform(0, 0.8)) for _ in range(7)]

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        blobs = make_blobs(rng, 7, (0.16, 0.12), (0.3, 0.42))
        s = 1.25 + 0.3 * ease_out(t, 2.0)
        d = puff_density(X, Y, blobs, s, 0.03 * t, t * 0.9, seed, warp=0.25, billow=0.55, freq=2.0, octaves=4)
        en = n01(fbm2(X * 2.6 + t, Y * 2.6, 3, seed=seed + 5), 1.6)
        d = erode_density(d, en, 0.62 * float(smoothstep(0.15, 1.0, t)) ** 1.25)
        alpha = smoothstep(0.0, 0.6, d) * 0.8 * smoothstep(0.0, 0.08, t + 0.04)
        alpha = alpha * smoothstep(0.87, 0.77, np.sqrt(X * X + Y * Y))
        lum = 0.82 + 0.18 * smoothstep(0.2, 0.8, d)
        spark = cv.zeros()
        for sx, sy, sz, ph, t0 in sparks:
            life = float(np.clip((t - t0 * 0.6) / 0.45, 0, 1))
            k = math.sin(math.pi * life) * (0.75 + 0.25 * math.sin(TAU * (t * 3 + ph)))
            if k <= 0.02:
                continue
            L = sz * k
            for ang in (0.0, math.pi / 2):
                dvec = np.array([math.cos(ang), math.sin(ang)], F) * L
                p = np.array([sx, sy], F)
                cv.stroke(spark, np.array([p - dvec, p, p + dvec], F), np.array([0, 0.012 * k + 0.004, 0], F))
            cv.stroke(spark, np.array([[sx, sy], [sx, sy]], F) + np.array([[-1e-3, 0], [1e-3, 0]], F), 0.016 * k)
        alpha = np.maximum(alpha, spark)
        lum = np.maximum(lum, spark)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("strip", axis="u", use="Tileable ice trail (Beam/Trail, Wrap): bright centre line with faceted crystal streaks and "
        "sparkles around it.",
        roblox=beam("Wrap", (0.6, 1.0), {"TextureSpeed": "0.5-2", "TextureLength": "4-8"}), tint=(0.65, 0.9, 1.0))
def ice_trail_strip(seed=0, w=1024, h=256, ss=2, n=34):
    rng = np.random.default_rng(seed)
    cv = Canvas(h * ss, w * ss, wrap_x=True)
    X, Y = cv.X, cv.Y
    half = cv.period_x / 2
    alpha = cv.zeros()
    lum = np.full_like(alpha, 0.62)
    # crystal streaks: thin faceted diamonds along U
    for i in range(n):
        x = rng.uniform(-half, half)
        y = float(np.clip(rng.normal(0, 0.3), -0.66, 0.66))
        L = rng.uniform(0.25, 0.9) * (1 - 0.5 * abs(y))
        Wd = rng.uniform(0.018, 0.05) * (1 - 0.4 * abs(y))
        ang = rng.uniform(-0.12, 0.12)
        c, s = math.cos(ang), math.sin(ang)
        loc = np.array([[-L * 0.6, 0], [0.1 * L, Wd], [L * 0.4, 0], [0.1 * L, -Wd]], F)
        pts = loc @ np.array([[c, s], [-s, c]], F) + np.array([x, y], F)
        top = cv.polygon_mask(pts[[0, 1, 2]])
        bot = cv.polygon_mask(pts[[0, 2, 3]])
        np.maximum(alpha, np.maximum(top, bot), out=alpha)
        lum = np.where(top > 0.5, 1.0, np.where(bot > 0.5, 0.66, lum))
    # sparkles
    sp = cv.zeros()
    for i in range(22):
        x = rng.uniform(-half, half)
        y = float(np.clip(rng.normal(0, 0.35), -0.72, 0.72))
        L = rng.uniform(0.03, 0.08)
        for a in (0.0, math.pi / 2):
            d = np.array([math.cos(a), math.sin(a)], F) * L
            p = np.array([x, y], F)
            cv.stroke(sp, np.array([p - d, p, p + d], F), np.array([0, 0.008, 0], F))
    alpha = np.maximum(alpha, sp)
    lum = np.maximum(lum, sp)
    # bright centre line + glow
    line = hard(np.abs(Y) - 0.018, cv.px)
    glow = 0.4 * np.exp(-(Y / 0.14) ** 2)
    alpha = np.maximum.reduce([alpha, line, glow])
    lum = np.where(line > 0.5, 1.0, lum)
    alpha = alpha * smoothstep(0.98, 0.86, np.abs(Y))
    return finish(lum, alpha, w, h)
