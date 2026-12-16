"""Hero set B: cel explosions, toon smoke burst, radial fire burst, scorch decal, debris chunks,
light pillar and ray fan."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, linstep, polar, rotate, fbm2, noise1, n01, worley, hash01,
                    rgba, ease_out, ease_in, finish, blur, sd_polygon)
from ..flipbook import build_sheet
from . import recipe, pe
from .hero_kit import FILL, hard, bands, taper, keep_above, blob_sd, cell_holes, polar_streak_noise, light_shade


def _ring_blobs(rng, n, D=(0.55, 0.72), R=(0.2, 0.3), center=0.5):
    angs = np.sort((np.arange(n) + rng.uniform(-0.3, 0.3, n)) / n * TAU)
    bl = [(0.0, 0.0, center)]
    for a in angs:
        d = rng.uniform(*D)
        bl.append((d * math.cos(a), d * math.sin(a), rng.uniform(*R)))
    return bl


def _fit_blobs(blobs, target=FILL):
    """Centre the union's bounding box and scale its larger half-extent to `target`."""
    x0 = min(x - r for x, y, r in blobs)
    x1 = max(x + r for x, y, r in blobs)
    y0 = min(y - r for x, y, r in blobs)
    y1 = max(y + r for x, y, r in blobs)
    cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
    k = target / (max(x1 - x0, y1 - y0) / 2)
    return [((x - cx) * k, (y - cy) * k, r * k) for x, y, r in blobs]


# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="Hero one-shot cel fireball: white core pops into a lumpy scalloped ball with 3 flat bands "
        "(white core, mid, dark rim), holes open from the centre, a hollow ring of wisps, then a few flecks.",
        roblox=pe("Grid4x4", "OneShot", (0.4, 1.0), {"Lifetime": "0.5-0.8", "Size": "8-14 studs", "Rotation": "random",
                                                      "Color": "white->yellow->orange->dark red over life"}),
        tint=(1.0, 0.62, 0.22))
def explosion_toon_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    blobs = _fit_blobs(_ring_blobs(rng0, 11, (0.5, 0.66), (0.2, 0.31), 0.56), FILL / 1.05)
    core = [(x * 0.5, y * 0.5, r * 0.62) for x, y, r in blobs]
    phase = rng0.uniform(0, TAU, len(blobs))

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        r, th = polar(X, Y)
        S = 0.3 + 0.7 * ease_out(t / 0.2, 2.2) if t < 0.2 else 1.0 + 0.02 * (t - 0.2)
        bl = [(x * S, y * S, rr * S * (1 + 0.05 * math.sin(phase[i] + t * 7))) for i, (x, y, rr) in enumerate(blobs)]
        sd = blob_sd(X, Y, bl)
        alpha = hard(sd, cv.px)
        depth = -sd
        # bands: dark rim, mid, white lumpy core that shrinks as it cools
        rim = (0.05 + 0.03 * n01(noise1(th / TAU * 9, period=9, seed=seed + 1), 1.6)) * S * (1 + 1.3 * t)
        lum = bands(depth, [rim], [0.42, 0.74], cv.px)
        ck = 1.45 - 1.25 * float(smoothstep(0.0, 0.55, t))
        sdc = blob_sd(X, Y, [(x * S * min(1.0, ck + 0.3), y * S * min(1.0, ck + 0.3), rr * S * ck) for x, y, rr in core])
        lum = np.where(sdc < 0, 1.0, lum) if ck > 0 else lum
        lum = np.maximum(lum, hard(sdc, cv.px))
        # holes from the centre -> hollow lumpy ring
        if t > 0.28:
            b = float(linstep(0.28, 1.0, t))
            Hr = (0.5 * ease_out(b / 0.45, 1.6) + 0.14 * b) * S * (1 + 0.16 * noise1(th / TAU * 7, period=7, seed=seed + 2))
            hole_sd = r - Hr
            wx = X + 0.1 * fbm2(X * 2.2, Y * 2.2, 2, seed=seed + 8)
            wy = Y + 0.1 * fbm2(X * 2.2 + 4, Y * 2.2, 2, seed=seed + 9)
            hsd = cell_holes(wx, wy, 3.0, 0.6 * b, seed + 3)
            hsd = np.minimum(hsd, hole_sd)
            alpha *= hard(-hsd, cv.px)
            lum = np.where(hsd < 0.03 * S, np.minimum(lum, 0.42), lum)
            # ring breaks into wisps, then flecks
            if b > 0.3:
                ca, sa = np.cos(0.6 * r), np.sin(0.6 * r)
                sw_x, sw_y = X * ca + Y * sa, -X * sa + Y * ca
                N = n01(fbm2(sw_x * 2.6 + 3, sw_y * 2.6, 3, seed=seed + 4), 1.8)
                alpha *= keep_above(N, 0.9 * float(linstep(0.3, 1.0, b)) ** 1.35, 0.01)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="Hero one-shot cel smoke burst: big billowing mass, two flat tones + thin dark contour line "
        "inside the edge, rolls outward and dissolves through growing holes. Fills the cell.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.3), {"Lifetime": "0.8-1.4", "Size": "10-18 studs", "Rotation": "random",
                                                      "LightInfluence": "0-0.5"}),
        tint=(0.85, 0.83, 0.86))
def explosion_smoke_toon_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    blobs = _ring_blobs(rng0, 12, (0.48, 0.64), (0.2, 0.3), 0.5)
    inner = _ring_blobs(rng0, 6, (0.2, 0.32), (0.22, 0.3), 0.3)[1:]
    blobs = _fit_blobs(blobs + inner, FILL / 1.04)
    spin = rng0.choice([-1, 1]) * 0.25

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        S = 0.6 + 0.38 * ease_out(t / 0.42, 2.0) + 0.03 * t
        ang = spin * t
        bl = []
        for i, (x, y, rr) in enumerate(blobs):
            xr, yr = x * math.cos(ang) - y * math.sin(ang), x * math.sin(ang) + y * math.cos(ang)
            bl.append((xr * S, yr * S, rr * S * (1 + 0.06 * math.sin(i * 1.7 + t * 6))))
        wob = 0.018 * fbm2(X * 5 + seed, Y * 5, 2, seed=seed + 1)
        sd = blob_sd(X, Y, bl) + wob
        alpha = hard(sd, cv.px)
        # per-lump cel shading: each lump is lit on its upper-left, shadowed lower-right
        best = np.full_like(X, -9.0)
        lit = cv.zeros()
        for bx, by, br in bl:
            d = np.sqrt((X - bx) ** 2 + (Y - by) ** 2)
            f = 1.0 - d / br
            dl = np.sqrt((X - bx + 0.34 * br) ** 2 + (Y - by - 0.34 * br) ** 2) - 0.8 * br
            own = f > best
            lit = np.where(own, hard(dl + wob, cv.px * 1.5), lit)
            best = np.maximum(best, f)
        lum = 0.64 + 0.36 * lit
        if t > 0.4:
            b = float(linstep(0.4, 1.0, t))
            wx = X + 0.12 * fbm2(X * 2.5, Y * 2.5, 2, seed=seed + 8)
            wy = Y + 0.12 * fbm2(X * 2.5 + 4, Y * 2.5, 2, seed=seed + 9)
            hsd = cell_holes(wx, wy, 2.6, 0.95 * b ** 0.85, seed + 2, var=1.0)
            edge_er = n01(fbm2(X * 3 + 7, Y * 3, 3, seed=seed + 3), 1.6)
            hsd = np.minimum(hsd, -sd - 0.5 * b * S * (0.2 + 0.8 * edge_er))
            alpha *= hard(-hsd, cv.px)
            contour_hole = (hsd > 0) & (hsd < 0.026)
        else:
            contour_hole = np.zeros_like(alpha, bool)
        depth = -sd
        line = ((depth > 0.016) & (depth < 0.034)) | contour_hole
        lum = np.where(line, 0.34, lum)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="Hero one-shot radial fire burst: pointed curling flame tongues explode outward from the "
        "centre, two flat tones; the centre burns out and the tongues break into licks and flecks.",
        roblox=pe("Grid4x4", "OneShot", (0.6, 1.0), {"Lifetime": "0.4-0.7", "Size": "6-12 studs", "Rotation": "random"}),
        tint=(1.0, 0.55, 0.15))
def fire_burst_radial_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed)
    n = 11
    angs = np.sort((np.arange(n) + rng0.uniform(-0.3, 0.3, n)) / n * TAU)
    tongues = [dict(a=float(a), L=rng0.uniform(0.62, 1.0), W=rng0.uniform(0.15, 0.23), c=rng0.uniform(-0.7, 0.7),
                    d=rng0.uniform(0, 0.08)) for a in angs]
    Lmax = max(tg["L"] for tg in tongues)
    for tg in tongues:
        tg["L"] *= FILL / Lmax
        tg["W"] *= FILL / Lmax

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        r, th = polar(X, Y)
        alpha = cv.zeros()
        inner = cv.zeros()
        b = float(linstep(0.3, 1.0, t))
        for i, tg in enumerate(tongues):
            tt = float(np.clip((t - tg["d"]) / (1 - tg["d"]), 0, 1))
            g = 0.25 + 0.75 * ease_out(tt / 0.2, 2.2) if tt < 0.2 else 1.0
            L = tg["L"] * g
            x = r / L
            curl = tg["c"] * (x ** 2) + 0.12 * math.sin(t * 5 + i)
            dth = np.abs(np.mod(th - tg["a"] - curl + math.pi, TAU) - math.pi)
            dist = r * dth
            wob = 1 + 0.18 * noise1(x * 4 - t * 3, seed=seed + i)
            hw = tg["W"] * g * taper(x, 0.22, 1.25) * wob * (1 - 0.55 * b)
            m = hard(dist - hw, cv.px) * (x < 1)
            np.maximum(alpha, m, out=alpha)
            np.maximum(inner, hard(dist - 0.45 * hw, cv.px) * (x < 0.72), out=inner)
        Rc = 0.24 * FILL * min(1.0, 0.4 + 2.5 * t) * (1 + 0.15 * noise1(th / TAU * 6, period=6, seed=seed + 20))
        disc = hard(r - Rc, cv.px)
        alpha = np.maximum(alpha, disc)
        inner = np.maximum(inner, hard(r - Rc * 0.8, cv.px))
        if b > 0:
            hole = 0.62 * FILL * ease_out(b / 0.9, 1.4) * (1 + 0.2 * noise1(th / TAU * 8, period=8, seed=seed + 21))
            alpha *= hard(hole - r, cv.px)
            # tongues break into licks along their length
            N = n01(fbm2(th / TAU * 14, r * 3.2 - t * 2, 3, px=14, seed=seed + 22), 1.8)
            alpha *= keep_above(N, 0.9 * b ** 1.35, 0.012)
            inner *= 1 - float(smoothstep(0.3, 0.9, b))
        lum = 0.66 + 0.34 * inner
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("single", use="Scorch mark decal: irregular soft burn with a ragged, streaky rim. Dark-on-transparent: low luminance, "
        "alpha carries the shape (use as Decal or flat ParticleEmitter with a dark Color, LightEmission 0).",
        roblox={"class": "Decal / flat ParticleEmitter", "LightEmission": [0, 0], "note": "Color near black/brown; fade Transparency"},
        tint=(0.25, 0.2, 0.18))
def scorch_decal(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    u = th / TAU
    Re = 0.58 * (1 + 0.2 * noise1(u * 6, period=6, seed=seed) + 0.08 * noise1(u * 17, period=17, seed=seed + 1))
    st = polar_streak_noise(th, r, 48, 1.2, seed + 2)
    Re = Re + 0.22 * st ** 3
    N = n01(fbm2(X * 5, Y * 5, 5, seed=seed + 3), 1.6)
    d = (Re - r) / Re
    body = smoothstep(-0.05, 0.55, d + 0.25 * (N - 0.5))
    rimn = n01(fbm2(X * 14, Y * 14, 3, seed=seed + 4), 2.0)
    rag = keep_above(rimn + 2.2 * d, 0.62, 0.04)
    alpha = clip01(body * 0.95) * rag
    alpha = alpha * smoothstep(0.98, 0.9, np.maximum(np.abs(X), np.abs(Y)))
    alpha = np.maximum(alpha, 0.0)
    lum = 0.08 + 0.12 * N + 0.06 * smoothstep(0.4, 0.0, d)
    return finish(lum, alpha, size, size)


# ----------------------------------------------------------------------------
def _rock_poly(r, k):
    angs = np.sort(r.uniform(0, TAU, k))
    gaps = np.diff(np.concatenate([angs, [angs[0] + TAU]]))
    if gaps.max() > 1.6:
        angs = np.sort((np.arange(k) + r.uniform(-0.3, 0.3, k)) / k * TAU + r.uniform(0, TAU))
    rad = r.uniform(0.72, 1.0, k)
    v = np.stack([rad * np.cos(angs), rad * np.sin(angs)], 1)
    v[:, 1] *= r.uniform(0.6, 0.95)
    a = r.uniform(0, TAU)
    c, s = math.cos(a), math.sin(a)
    return (v @ np.array([[c, s], [-s, c]], F)).astype(F)


@recipe("flipbook", grid=(4, 4), use="16 different angular rock chunks, each with 3 flat lit facets (upper-left light) and a crisp "
        "silhouette. Static variants: FlipbookMode Random / FlipbookStartRandom.",
        roblox=pe("Grid4x4", "Random", (0.0, 0.0), {"FlipbookStartRandom": True, "LightInfluence": "0.5-1", "RotSpeed": "random",
                                                     "Color": "rock tone"}),
        tint=(0.72, 0.64, 0.56))
def debris_chunks_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 577 + i * 41)
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        k = int(r.integers(5, 9))
        v = _rock_poly(r, k)
        v -= (v.max(0) + v.min(0)) / 2
        v = v * (FILL * r.uniform(0.92, 1.02) / np.abs(v).max())
        P = v.mean(0) + np.array([-0.18, 0.16], F) * FILL * r.uniform(0.3, 1.0)
        idx = np.sort(r.choice(k, 3, replace=False))
        lum = np.full((res, res), 0.6, F)
        alpha = hard(sd_polygon(X, Y, v), cv.px)
        tones = []
        facets = []
        for j in range(3):
            a0, a1 = idx[j], idx[(j + 1) % 3]
            seq = [a0]
            q = a0
            while q != a1:
                q = (q + 1) % k
                seq.append(q)
            poly = np.vstack([P[None], v[seq]])
            mid = v[seq].mean(0) - P
            facets.append(poly)
            tones.append((mid[0] * -0.7 + mid[1] * 0.7) / (np.hypot(*mid) + 1e-6))
        order = np.argsort(tones)
        vals = [0.42, 0.68, 1.0]
        for rank, fi in enumerate(order):
            m = hard(sd_polygon(X, Y, facets[fi]), cv.px)
            lum = lum * (1 - m) + vals[rank] * m
        # thin highlight on the ridges between facets
        ridge = cv.zeros()
        for j in range(3):
            cv.stroke(ridge, np.array([P, v[idx[j]]], F), cv.px * 1.1, 1.0)
        lum = np.where(ridge > 0.5, np.maximum(lum, 0.9), lum)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


# ----------------------------------------------------------------------------
@recipe("single", use="Vertical light pillar: bright narrow core, soft falloff, faint vertical streaks, fades at top and bottom "
        "(Beam with TextureMode Stretch, or a tall FacingCamera particle).",
        roblox={"class": "Beam / tall ParticleEmitter", "TextureMode": "Stretch", "LightEmission": [1, 1], "LightInfluence": 0,
                "note": "V (image height) runs along the pillar"}, tint=(1.0, 0.92, 0.6))
def light_pillar(seed=0, w=512, h=1024, ss=2):
    cv = Canvas(h * ss, w * ss)
    X, Y = cv.X, cv.Y
    ax = np.abs(X)
    st = n01(fbm2(X * 30, Y * 1.2, 3, seed=seed), 1.8)
    core = np.exp(-(ax / 0.03) ** 4)
    mid = np.exp(-(ax / 0.1) ** 2) * (0.65 + 0.35 * st)
    halo = np.exp(-(ax / 0.24) ** 2) * (0.75 + 0.25 * st)
    vfade = smoothstep(-0.97, -0.7, Y) * smoothstep(0.97, 0.25, Y) ** 1.3
    alpha = (core * 0.95 + mid * 0.62 + halo * 0.28) * vfade
    alpha = clip01(alpha) * smoothstep(0.5, 0.4, ax)
    lum = 0.78 + 0.22 * clip01(core * 1.2 + 0.4 * mid * st)
    return finish(lum, alpha, w, h)


@recipe("single", use="Fan of 9-13 god rays from the bottom centre, uneven widths and lengths (holy bursts, reveals, level-up).",
        roblox=pe(light=(1.0, 1.0), extra={"Orientation": "FacingCamera", "Size": "8-16 studs", "note": "rays spread upward"}),
        tint=(1.0, 0.95, 0.7))
def ray_fan(seed=0, size=1024, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    ox, oy = 0.0, -0.86
    dx, dy = X - ox, Y - oy
    r = np.sqrt(dx * dx + dy * dy)
    ang = np.arctan2(dx, dy)  # 0 = straight up
    n = int(rng.integers(10, 13))
    cent = np.sort((np.arange(n) + rng.uniform(-0.32, 0.32, n)) / (n - 1) - 0.5) * math.radians(118)
    alpha = cv.zeros()
    lum = np.full_like(alpha, 0.82)
    for c in cent:
        wd = math.radians(rng.uniform(1.3, 6.5))
        L = rng.uniform(1.05, 1.7)
        b = rng.uniform(0.55, 1.0)
        dd = np.abs(ang - c)
        prof = smoothstep(wd, wd * 0.45, dd)
        along = smoothstep(0.0, 0.08, r) * clip01(1 - r / L) ** 1.1
        streak = 0.75 + 0.25 * n01(fbm2(dd / wd * 2, r * 6, 2, seed=seed + int(c * 100)), 1.4)
        ray = prof * along * b * streak
        np.maximum(alpha, ray, out=alpha)
    glow = np.exp(-(r / 0.2) ** 2) * 0.9
    alpha = np.maximum(alpha, glow)
    lum = np.maximum(lum, clip01(glow * 1.2))
    alpha = alpha * smoothstep(0.97, 0.9, np.maximum(np.abs(X), np.abs(Y)))
    return finish(lum, alpha, size, size)
