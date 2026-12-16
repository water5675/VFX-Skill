"""Element textures: ice, water, wind, nature, holy, dark."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, rotate, fbm2, fbm3, noise1, n01, worley, hash01,
                    erode, erode_soft, blur, finish, rgba, ease_out, ease_in, ease_out_back, cover, sd_polygon,
                    sd_teardrop, sd_arc, sub_polyline, spow)
from ..flipbook import build_sheet
from . import recipe, pe, beam
from .smoke import make_blobs, puff_density, erode_density
from .impact import flare
from .fire import strip_uv

LIGHT2 = np.array([-0.7, 0.7], F)


def crystal(cv, lum, alpha, base, ang, length, width, rng, interior=0.8, shades=None):
    """Faceted crystal pointing along `ang` from `base`. Writes into lum/alpha (max alpha)."""
    if length < 0.01:
        return
    j = lambda s: 1 + rng.uniform(-s, s)  # noqa: E731
    loc = np.array([
        (-width * 0.75 * j(0.15), 0.0),
        (-width * j(0.1), length * 0.6 * j(0.12)),
        (width * 0.08 * rng.uniform(-1, 1), length),
        (width * j(0.1), length * 0.52 * j(0.12)),
        (width * 0.8 * j(0.15), 0.0),
    ], F)
    mid = np.array([width * 0.12 * rng.uniform(-1, 1), length * 0.56], F)
    bc = np.array([width * 0.05 * rng.uniform(-1, 1), 0.0], F)
    c, s = math.cos(ang - math.pi / 2), math.sin(ang - math.pi / 2)
    R = np.array([[c, -s], [s, c]], F)
    tw = lambda p: (np.asarray(p, F) @ R.T) + np.asarray(base, F)  # noqa: E731
    outline = tw(loc)
    facets = [
        (tw([loc[0], loc[1], mid, bc]), 0.62),
        (tw([loc[1], loc[2], mid]), 0.98),
        (tw([mid, loc[2], loc[3]]), 0.7),
        (tw([bc, mid, loc[3], loc[4]]), 0.42),
    ]
    if shades:
        facets = [(f, sh) for (f, _), sh in zip(facets, shades)]
    # lighting depends on orientation: flip bright side if crystal points to the right
    flip = math.cos(ang) > 0.35
    m = cv.polygon_mask(outline)
    for poly, sh in facets:
        if flip:
            sh = 1.4 - sh
        tm = cv.polygon_mask(poly) * m
        lum[:] = lum * (1 - tm) + sh * tm
    sd = sd_polygon(cv.X, cv.Y, outline)
    edge = 1 - cover(-sd - 0.012 * max(0.4, width / 0.1), cv.px)
    ridge = cv.zeros()
    cv.stroke(ridge, np.array([tw(bc), tw(mid), tw(loc[2])], F), cv.px * 1.2, 1.0)
    lum[:] = np.where(m > 0.01, np.maximum(lum, np.maximum(edge * 0.95, ridge)), lum)
    np.maximum(alpha, m * (interior + (1 - interior) * np.maximum(edge, ridge)), out=alpha)


@recipe("single", use="Faceted ice crystal shard (ice spikes, frozen projectiles, crystal growth).",
        roblox=pe(light=(0.2, 0.7)), tint=(0.6, 0.88, 1.0))
def ice_shard(seed=0, size=512, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    lum = np.full((cv.h, cv.w), 0.6, F)
    alpha = cv.zeros()
    crystal(cv, lum, alpha, (0.2, -0.78), math.radians(70), 0.75, 0.11, rng)
    crystal(cv, lum, alpha, (-0.25, -0.8), math.radians(112), 0.55, 0.09, rng)
    crystal(cv, lum, alpha, (0.0, -0.86), math.radians(88), 1.68, 0.21, rng, interior=0.82)
    cracks = cv.zeros()
    for _ in range(3):
        p0 = np.array([rng.uniform(-0.08, 0.08), rng.uniform(-0.5, 0.3)], F)
        p1 = p0 + np.array([rng.uniform(-0.12, 0.12), rng.uniform(0.1, 0.3)], F)
        cv.stroke(cracks, np.array([p0, (p0 + p1) / 2 + rng.normal(0, 0.02, 2), p1], F), cv.px * 1.3, 0.9)
    lum = np.maximum(lum, cracks * (alpha > 0.5))
    g = blur(alpha, size * ss * 0.01)
    alpha = np.maximum(alpha, 0.25 * g)
    return finish(lum, alpha, size, size)


@recipe("flipbook", grid=(4, 4), use="One-shot ice burst (8 spikes): faceted crystals spike out with overshoot, hold, shatter into "
        "drifting shards. Same engine as ice_burst_toon_4x4.",
        roblox=pe("Grid4x4", "OneShot", (0.2, 0.7), {"Lifetime": "0.5-0.9"}), tint=(0.6, 0.88, 1.0))
def ice_crystal_burst_4x4(seed=0, size=1024, ss=2, n=8):
    from .hero_elem import ice_burst_toon_4x4
    return ice_burst_toon_4x4(seed=seed, size=size, ss=ss, n=n)

@recipe("single", use="Frost ring: crystals pointing in/out of a frosty band (freeze AoE, ice nova ground ring).",
        roblox=pe(light=(0.3, 0.8), extra={"Orientation": "VelocityPerpendicular"}), tint=(0.6, 0.9, 1.0))
def frost_ring(seed=0, size=1024, ss=2, R=0.6):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    lum = np.full((cv.h, cv.w), 0.7, F)
    alpha = cv.zeros()
    band_n = fbm2(th / TAU * 24, r * 18, 5, px=24, seed=seed, kind="ridged")
    gaps = smoothstep(0.22, 0.4, n01(noise1(th / TAU * 7, period=7, seed=seed + 1), 1.6))
    band = np.exp(-((r - R) / 0.045) ** 2) * (0.3 + 0.7 * band_n ** 2) * (0.35 + 0.65 * gaps)
    for k in range(30):
        a = TAU * k / 30 + rng.uniform(-0.08, 0.08)
        outw = k % 3 != 0
        L = rng.uniform(0.1, 0.26) if outw else rng.uniform(0.06, 0.13)
        W = L * rng.uniform(0.18, 0.28)
        b = (R * math.cos(a), R * math.sin(a))
        crystal(cv, lum, alpha, b, a if outw else a + math.pi, L, W, rng, interior=0.75)
    alpha = np.maximum(alpha, band)
    sp = cv.zeros()
    for _ in range(40):
        a = rng.uniform(0, TAU)
        rr = R + rng.normal(0, 0.06)
        p = np.array([rr * math.cos(a), rr * math.sin(a)], F)
        cv.stroke(sp, np.array([p, p + 0.0005], F), rng.uniform(0.002, 0.005), 1.0)
    alpha = np.maximum(alpha, np.maximum(sp, 0.6 * blur(sp, size * ss * 0.006) * 4))
    lum = np.maximum(lum, sp)
    alpha = np.maximum(alpha, 0.18 * blur(alpha, size * ss * 0.012))
    return finish(lum, alpha, size, size)


def toon_water_shade(mask, res, light_shift=0.03):
    k = max(1, int(res * light_shift))
    sh = np.roll(np.roll(mask, k, axis=0), -k, axis=1)   # neighbour toward the upper-left light
    lit = clip01(mask - np.roll(np.roll(mask, k, axis=0), k, axis=1))
    dark = clip01(mask - np.roll(np.roll(mask, -k, axis=0), -k, axis=1))
    lum = 0.72 + 0.28 * lit - 0.2 * dark
    del sh
    return clip01(lum)


@recipe("flipbook", grid=(4, 4), use="One-shot side-view splash: crown fingers rise and throw droplets, pool spreads, breaks up.",
        roblox=pe("Grid4x4", "OneShot", (0.1, 0.5), {"Lifetime": "0.5-0.8", "Orientation": "FacingCameraWorldUp"}),
        tint=(0.55, 0.8, 1.0))
def water_splash_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    y0 = -0.6

    def frame(t, rng):
        cv = Canvas(res)
        m = cv.zeros()
        nf = 7
        fingers = []
        for i in range(nf):
            x = (i - (nf - 1) / 2) / ((nf - 1) / 2) * 0.32 + rng.uniform(-0.03, 0.03)
            lean = x * 1.3 + rng.uniform(-0.12, 0.12)
            Lm = rng.uniform(0.45, 0.85) * (1.0 - 0.35 * abs(x) / 0.32)
            w = rng.uniform(0.03, 0.045)
            fingers.append((x, lean, Lm, w))
        grow = ease_out(t / 0.32, 2.2) if t < 0.32 else 1.0 - ease_in((t - 0.32) / 0.68, 1.6)
        # crown wall: an outward-leaning cup with a wavy rim; fingers rise from the rim
        X, Y = cv.X, cv.Y
        xr = 0.2 + 0.12 * ease_out(t, 2)
        hc = 0.26 * grow
        rim = y0 + hc * (0.8 + 0.2 * np.cos(X * 23 + seed))
        yy = Y - y0
        wall_x = xr + 0.55 * np.clip(yy, 0, None)
        crown = cover(np.abs(X) - wall_x, cv.px) * cover(Y - rim, cv.px) * (yy > -0.03)
        hollow = 0.55 + 0.45 * smoothstep(wall_x * 0.55, wall_x * 0.95, np.abs(X))
        m = np.maximum(m, crown * hollow)
        for x, lean, Lm, w in fingers:
            L = Lm * grow * 0.75
            if L < 0.02:
                continue
            ks = np.linspace(0, 1, 14)
            xb = x * (xr + 0.55 * hc * 0.8) / 0.32
            pts = np.stack([xb + lean * L * ks ** 1.6 * 0.8, y0 + hc * 0.8 + L * ks], 1).astype(F)
            ww = w * (1 - 0.7 * ks) * (1 - 0.4 * t)
            ww[-1] = w * 0.75 * (1 - 0.5 * t)
            cv.stroke(m, pts, ww)
        for k in range(16):
            fi = fingers[int(rng.integers(0, nf))]
            tl = rng.uniform(0.1, 0.42)
            sp = rng.uniform(1.2, 2.3)
            ang = math.atan2(1.0, fi[1] * 1.3) + rng.uniform(-0.3, 0.3)
            rad = rng.uniform(0.012, 0.028)
            if t < tl:
                continue
            dt = (t - tl) * 0.75
            vx, vy = sp * math.cos(ang), sp * math.sin(ang)
            p0 = np.array([fi[0] * 1.25 + fi[1] * fi[2] * 0.5, y0 + 0.2 + fi[2] * 0.6 * ease_out(tl / 0.32)], F)
            p = p0 + np.array([vx * dt, vy * dt - 3.2 * dt * dt], F)
            v = np.array([vx, vy - 6.4 * dt], F)
            if np.any(np.abs(p) > 0.82 - rad):
                continue
            rr = rad * (1 - 0.6 * t)
            tail = p - v / (np.hypot(*v) + 1e-6) * rr * 3.0
            cv.stroke(m, np.array([tail, p], F), [rr * 0.25, rr])
        ex = 0.3 + 0.48 * ease_out(t, 2)
        ey = 0.07 * (1 - 0.5 * t)
        pool = cover(np.sqrt((X / ex) ** 2 + ((Y - y0 + 0.02) / ey) ** 2) - 1.0, cv.px / ey)
        m = np.maximum(m, pool)
        if t > 0.3:
            nz = n01(fbm2(X * 7 + seed, Y * 7, 3, seed=seed + 1), 1.8)
            m = erode(m, nz, float(smoothstep(0.3, 1.0, t)) * 0.95, soft=0.03, bias=0.3)
        lum = toon_water_shade(m, res)
        return rgba(lum, m)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("single", use="Water droplet with refraction shading and spec highlight (rain, sweat, splash drops).",
        roblox=pe(light=(0.0, 0.4), extra={"Orientation": "VelocityParallel"}), tint=(0.6, 0.85, 1.0))
def droplet(seed=0, size=512, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    sd = sd_teardrop(X, Y + 0.42, 0.4, 0.015, 1.22)
    m = cover(sd, cv.px)
    inner = cover(sd + 0.045, cv.px * 6)
    sd_sh = sd_teardrop(X - 0.07, Y + 0.42 + 0.07, 0.4, 0.015, 1.22)
    caust = clip01(m - cover(sd_sh, cv.px * 10)) * smoothstep(-0.1, -0.6, Y)
    lum = 0.42 + 0.25 * smoothstep(0.0, -0.4, sd) + 0.3 * (1 - inner) + 0.6 * caust
    spec = cover(np.sqrt(((X + 0.15) / 0.55) ** 2 + ((Y + 0.2) / 1.0) ** 2) - 0.1, cv.px * 2)
    spec2 = cover(np.sqrt((X + 0.02) ** 2 + (Y + 0.52) ** 2) - 0.025, cv.px * 2) * 0.8
    lum = clip01(np.maximum(lum, np.maximum(spec, spec2)))
    a = m * clip01(0.72 + 0.28 * (1 - inner) + spec + caust)
    return finish(lum, a, size, size)


@recipe("single", use="Soap/water bubble: thin bright rim, nearly clear centre, highlight arcs.",
        roblox=pe(light=(0.2, 0.6)), tint=(0.8, 0.95, 1.0))
def bubble(seed=0, size=512, ss=2, R=0.8):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    disc = cover(r - R, cv.px)
    rim = np.exp(-np.clip(R - r, 0, None) / 0.06)
    irid = n01(noise1(th / TAU * 5, period=5, seed=seed), 1.5)
    a = disc * clip01(0.06 + 0.8 * rim ** 1.4 * (0.75 + 0.25 * irid))
    hl = cover(sd_arc(X, Y, R * 0.8, 0.022, math.radians(105), math.radians(165)), cv.px)
    hl2 = cover(sd_arc(X, Y, R * 0.84, 0.009, math.radians(-75), math.radians(-25)), cv.px) * 0.55
    spot = cover(np.sqrt(((X + 0.3) / 1.4) ** 2 + ((Y - 0.47) / 0.8) ** 2) - 0.05, cv.px * 2)
    a = np.maximum(a, np.maximum(np.maximum(hl, hl2), spot))
    lum = 0.78 + 0.22 * np.maximum(irid * rim, np.maximum(hl, spot))
    return finish(lum, a, size, size)


def wisp_path(rng, y, x0=-0.84, curl_dir=1):
    xs = np.linspace(x0, rng.uniform(0.25, 0.45), 30)
    A = rng.uniform(0.03, 0.08)
    ph = rng.uniform(0, TAU)
    ys = y + A * np.sin(ph + (xs - x0) * rng.uniform(3, 5))
    p = list(np.stack([xs, ys], 1))
    rc = rng.uniform(0.12, 0.17)
    d = p[-1] - p[-2]
    a = math.atan2(d[1], d[0])
    c = p[-1] + rc * np.array([math.cos(a + curl_dir * math.pi / 2), math.sin(a + curl_dir * math.pi / 2)])
    turns = rng.uniform(1.1, 1.5)
    start = a - curl_dir * math.pi / 2
    for k in np.linspace(0, 1, 40)[1:]:
        ang = start + curl_dir * TAU * turns * k
        rr = rc * (1 - 0.72 * k)
        p.append(c + rr * np.array([math.cos(ang), math.sin(ang)]))
    return np.clip(np.array(p, F), -0.86, 0.86)


@recipe("flipbook", grid=(4, 4), use="One-shot wind wisps: thin curling lines draw on and trail off (dashes, gusts).",
        roblox=pe("Grid4x4", "OneShot", (0.4, 1.0), {"Lifetime": "0.4-0.7"}), tint=(0.85, 1.0, 0.95))
def wind_wisp_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        L = cv.zeros()
        specs = [(rng.uniform(0.15, 0.4), 0.018, 1.0, 0.0), (rng.uniform(-0.15, 0.05), 0.012, 0.8, 0.08),
                 (rng.uniform(-0.55, -0.3), 0.009, 0.65, 0.14)]
        for y, w, val, delay in specs:
            path = wisp_path(rng, y, curl_dir=rng.choice([-1, 1]))
            tt = float(np.clip((t - delay) / (1 - delay), 0, 1))
            s_hi = 0.22 + 0.78 * ease_out(tt / 0.5, 2.2)
            s_lo = 0.96 * ease_in((tt - 0.25) / 0.75, 1.5) if tt > 0.25 else 0.0
            if s_hi - s_lo < 0.01:
                continue
            sub = sub_polyline(path, s_lo, s_hi, 70)
            u = np.linspace(0, 1, len(sub))
            ww = w * np.sin(np.pi * np.clip(u, 0.0, 1.0)) ** 0.7 * (1 - 0.4 * tt)
            vv = val * (0.45 + 0.55 * u)
            cv.stroke(L, sub, ww, vv)
        g = blur(L, res * 0.01)
        a = clip01(L + 0.4 * g / (g.max() + 1e-6) * L.max())
        return rgba(0.82 + 0.18 * L, a)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("single", use="Leaf / petal with midrib and veins (nature magic, falling leaves, petal storms).",
        roblox=pe(light=(0.0, 0.2), extra={"RotSpeed": "random", "Rotation": "random"}), tint=(0.55, 0.85, 0.35))
def leaf_petal(seed=0, size=512, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    X, Y = rotate(cv.X, cv.Y, math.radians(-18))
    s = (Y + 0.86) / 1.66
    sc = np.clip(s, 0, 1)
    xc = 0.07 * np.sin(math.pi * sc) * (1 + 0.3 * sc)
    dx = X - xc
    side = np.where(dx < 0, 1.0, 0.9)
    hw = 0.37 * spow(np.sin(math.pi * sc), 0.8) * (1 - 0.3 * sc) * side
    hw = hw * (1 + 0.025 * noise1(sc * 20, seed=seed))
    inside = (s > 0) & (s < 1)
    sdv = np.abs(dx) - hw
    m = cover(sdv, cv.px) * inside
    d = np.abs(dx) / (hw + 1e-4)
    vein_ph = (s - np.abs(dx) * 1.05) * 11 + 0.2 * (dx < 0)
    vf = np.abs(vein_ph - np.round(vein_ph))
    veins = np.exp(-(vf / 0.04) ** 2) * smoothstep(1.0, 0.15, d) * smoothstep(0.05, 0.2, s)
    mid = cover(np.abs(dx) - 0.008 * (1.2 - sc), cv.px) * inside
    lum = 0.55 + 0.25 * clip01(1 - d) + 0.2 * veins
    lum = np.where(dx > 0, lum * 0.86, lum)
    lum = np.maximum(lum, mid * 0.95)
    stem = cover(np.abs(X - 0.0) - 0.012, cv.px) * (Y < -0.84) * (Y > -0.95)
    m = np.maximum(m, stem)
    lum = np.where(stem > 0.5, 0.7, lum)
    return finish(clip01(lum), m, size, size)


@recipe("strip", axis="u", use="Tileable god-ray streaks for a light-shaft Beam (holy pillars, heal beams). Width0 small, Width1 big.",
        roblox=beam("Wrap", (1.0, 1.0), {"TextureSpeed": "0.1-0.4", "Transparency": "fade at ends"}), tint=(1.0, 0.92, 0.6))
def holy_ray_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    n = fbm2(U * 3, V * 9, 4, px=3, seed=seed)
    rays = smoothstep(0.15, 0.95, n01(n, 1.6)) ** 1.6
    fine = fbm2(U * 2, V * 30, 2, px=2, seed=seed + 1, kind="ridged") ** 3
    env = smoothstep(1.0, 0.3, np.abs(V))
    a = clip01(env * (0.12 + 0.7 * rays + 0.3 * fine) + 0.35 * np.exp(-(V / 0.28) ** 2) * env)
    lum = 0.82 + 0.18 * rays
    return finish(lum, a, w, h)


@recipe("single", use="Feather with rachis, barbs and splits (angelic/bird effects, floaty debris).",
        roblox=pe(light=(0.0, 0.3), extra={"RotSpeed": "random"}), tint=(1.0, 1.0, 1.0))
def feather(seed=0, size=512, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    X, Y = rotate(cv.X, cv.Y, math.radians(-22))
    s = (Y + 0.86) / 1.74
    xr = -0.04 + 0.12 * np.clip(s, 0, 1) ** 2
    dx = X - xr
    d = np.abs(dx)
    left = dx < 0
    k = 0.9
    sa = s - d * k
    sac = np.clip(sa, 0, 1)
    wl = 0.29 * spow(np.sin(math.pi * np.clip(sac * 1.03, 0, 1)), 0.65) * (1 - 0.25 * sac)
    wr = 0.24 * spow(np.sin(math.pi * np.clip(sac * 1.03, 0, 1)), 0.7) * (1 - 0.3 * sac)
    wv = np.where(left, wl, wr) * (1 + 0.05 * noise1(sac * 40 + left * 7.0, seed=seed))
    vane = cover(d - wv, cv.px) * (sa > 0.1) * (sa < 0.985)
    splits = np.ones_like(X)
    for _ in range(6):
        sk = rng.uniform(0.25, 0.9)
        frac = rng.uniform(0.25, 0.7)
        sd_ = rng.choice([-1, 1])
        gap = cover(np.abs(sa - sk) - 0.004, cv.px) * (d > wv * frac) * ((dx * sd_) > 0)
        splits *= 1 - gap
    ph = sa * 120 + 2.0 * noise1(sa * 8, seed=seed + 2)
    barb = 0.5 + 0.5 * np.cos(TAU * ph)
    down = (sa > 0.0) & (sa < 0.16)
    fluff = n01(fbm2(X * 30, Y * 30, 3, seed=seed + 4), 1.6)
    downy = cover(d - 0.2 * np.sin(math.pi * np.clip(sa / 0.16, 0, 1)), cv.px * 8) * down * fluff
    a = np.maximum(vane * splits * (0.82 + 0.18 * barb), downy * 0.7)
    lum = 0.72 + 0.2 * (1 - d / (wv + 1e-4)).clip(0, 1) + 0.08 * barb
    shaft_w = 0.016 * (1 - 0.8 * np.clip(s, 0, 1))
    shaft = cover(d - shaft_w, cv.px) * (s > -0.03) * (s < 0.99)
    a = np.maximum(a, shaft)
    lum = np.where(shaft > 0.5, 0.98, lum)
    return finish(clip01(lum), a, size, size)


@recipe("single", use="Soft four-lobed healing sparkle (heal pops, buffs, pickups).",
        roblox=pe(light=(1.0, 1.0)), tint=(0.5, 1.0, 0.55))
def heal_plus_glint(seed=0, size=512, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    I = np.zeros_like(X)
    for k in range(4):
        ang = TAU * k / 4
        d = np.mod(th - ang + math.pi, TAU) - math.pi
        along = r * np.cos(d)
        perp = r * np.abs(np.sin(d))
        L = 0.84 if k % 2 else 0.74
        sl = np.clip(along / L, 0, 1)
        w = 0.15 * (1 - sl) ** 0.55 + 0.006
        I = np.maximum(I, (along > 0) * np.exp(-(perp / w) ** 2) * (1 - sl) ** 1.2)
    rays = flare(X, Y, [(TAU * k / 4 + math.pi / 4, 0.38, 0.008, 0.6) for k in range(4)], core_r=0.1, core_gain=0.9,
                 halo=0.15)
    a = clip01(I * 0.9 + rays)
    lum = 0.85 + 0.15 * a
    return finish(lum, a, size, size)


def tendril_path(rng, base, ang0, L, curl):
    p = [np.array(base, F)]
    a = ang0
    n = 60
    ds = L / n
    for i in range(n):
        s = i / n
        a += curl * (0.4 + 6.5 * s ** 2.2) * ds * 2.2 + rng.normal(0, 0.03)
        q = p[-1] + ds * np.array([math.cos(a), math.sin(a)], F)
        if np.any(np.abs(q) > 0.84):
            break
        p.append(q)
    return np.array(p, F)


@recipe("flipbook", grid=(4, 4), use="One-shot dark tendrils: curling thorny tendrils grow, then wither and crumble.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.3), {"Lifetime": "0.6-1.0", "Color": "dark purple/black"}),
        tint=(0.35, 0.1, 0.5))
def dark_tendril_4x4(seed=0, size=1024, ss=2, n=5):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        m = cv.zeros()
        grow = 0.2 + 0.8 * ease_out(t / 0.42, 2) if t < 0.42 else 1.0
        wither = float(smoothstep(0.45, 1.0, t))
        for i in range(n):
            bx = (i - (n - 1) / 2) * 0.14 + rng.uniform(-0.04, 0.04)
            ang = math.pi / 2 - (bx * 3.0) + rng.uniform(-0.2, 0.2)
            curl = (-1 if bx > 0 else 1) * rng.uniform(0.8, 1.3) * (1 if rng.random() < 0.75 else -1)
            L = rng.uniform(1.0, 1.5)
            path = tendril_path(rng, (bx, -0.82), ang, L, curl)
            if len(path) < 4:
                continue
            sub = sub_polyline(path, 0.0, grow, 60)
            u = np.linspace(0, 1, len(sub))
            w0 = rng.uniform(0.05, 0.075) * (1 - 0.5 * wither)
            ww = w0 * (1 - u) ** 0.9
            cv.stroke(m, sub, ww)
            for _ in range(3):
                kk = int(rng.uniform(0.2, 0.8) * (len(sub) - 1))
                if kk < 1:
                    continue
                d = sub[kk] - sub[kk - 1]
                a = math.atan2(d[1], d[0]) + rng.choice([-1, 1]) * rng.uniform(0.6, 1.0)
                tl = rng.uniform(0.05, 0.1) * (1 - 0.5 * wither)
                tip = np.clip(sub[kk] + tl * np.array([math.cos(a), math.sin(a)], F), -0.86, 0.86)
                cv.stroke(m, np.array([sub[kk], tip], F), [ww[kk] * 0.55, 0.0])
        if wither > 0:
            nz = n01(fbm2(cv.X * 9 + seed, cv.Y * 9, 3, seed=seed + 1), 1.8)
            m = erode(m, nz, wither * 0.97, soft=0.04, bias=0.35)
        inner = blur(m, res * 0.01)
        lum = clip01(0.4 + 0.6 * (1 - inner) + 0.1)
        return rgba(lum, m)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(8, 8), use="One-shot dense void smoke with tendrils; dark core / brighter edges for darkening layers.",
        roblox=pe("Grid8x8", "OneShot", (0.0, 0.0), {"Color": "near black / deep purple", "Brightness": "1",
                                                    "note": "LightEmission 0 (or negative where supported) to darken"}),
        tint=(0.25, 0.1, 0.35))
def void_smoke_8x8(seed=0, size=1024, ss=2):
    res = size // 8 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        blobs = make_blobs(rng, 7, (0.14, 0.13), (0.26, 0.38))
        s = 0.82 + 0.3 * ease_out(t, 2)
        d0 = puff_density(X, Y, blobs, s, 0.05 * t, t * 1.2, seed, warp=0.3 + 0.35 * t, billow=0.9, freq=3.0)
        en = n01(fbm3(X * 4 / s, Y * 4 / s, t * 2 + 3, 4, seed=seed + 9), 1.8)
        amt = 0.98 * float(smoothstep(0.15, 1.0, t)) ** 1.8
        d0 = erode_density(d0, en, amt, 1.0)
        a = smoothstep(0.0, 0.2, d0)
        lum = 0.12 + 0.6 * (1 - smoothstep(0.05, 0.7, d0))
        return rgba(lum, a)

    return build_sheet(frame, 8, size, ss, seed)
