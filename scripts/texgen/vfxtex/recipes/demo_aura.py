"""DEMO-AURA ("Verdant Crown") textures: a nature-spirit aura built on one motif, the pointed leaf blade.

The leaf appears at three scales: the ground sigil's crown of outward blades (large), the leaf-flame wisps and the
vine ribbon's leaves (medium), the tumbling leaf motes (small); the head circlet is a ring of upright blades.

Every texture here is COLOURED (tint white in Roblox): the value ladder lives in the picture itself, as the slash
builder's three-value sprites did (findings_round3 B3):
    lime-white core / midrib  ->  lime  ->  emerald body  ->  deep forest edge  ->  a thin lime rim outside the edge
so a sprite keeps a dark edge on a bright sky and a lit rim on a dark floor.  Gold is the one accent (crown tips,
sigil seeds).  No reference image is read; everything is drawn from code.

Build (from skill/scripts/texgen):  python -m vfxtex.recipes.demo_aura  [names...]
Writes skill/assets/textures/demo_aura/<name>.png and _preview.jpg (each texture on black, grey and sky).
"""
from __future__ import annotations

import math

import numpy as np

from ..core import F, clip01, smoothstep, fbm2, n01, coords, blur, resolve, bleed
from . import recipe, pe, beam

TAU = 2 * math.pi

LIMEW = np.array([0.93, 1.00, 0.80], np.float32)   # lime-white core   #edffcc
LIME = np.array([0.62, 1.00, 0.30], np.float32)    # lime              #9eff4d
EMER = np.array([0.10, 0.78, 0.38], np.float32)    # emerald           #19c761
DEEP = np.array([0.03, 0.30, 0.14], np.float32)    # deep forest       #084d24
INK = np.array([0.01, 0.08, 0.04], np.float32)     # forest ink        #03140a
GOLD = np.array([1.00, 0.80, 0.25], np.float32)    # gold accent       #ffcc40
GOLDW = np.array([1.00, 0.95, 0.70], np.float32)   # gold-white


def _mix(c0, c1, t):
    t = np.asarray(t, np.float32)[..., None]
    return c0 * (1 - t) + c1 * t


def _rgba(rgb, a):
    return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)


def _finish(rgb, a, w, h):
    return bleed(resolve(_rgba(rgb, a), w, h))


def leaf_field(X, Y, x0, y0, ang, L, W, bend=0.0, power=0.75, round_base=0.18, notch=None):
    """Distance across a pointed leaf blade rooted at (x0, y0), pointing along `ang` (radians), length L, half width W.
    Returns u (0 on the midrib .. 1 on the edge, large outside) and s (0 root .. 1 tip).
    bend curls the blade sideways toward its tip (fraction of L); notch(s, side) -> extra width factor (serration)."""
    c, sn = math.cos(ang), math.sin(ang)
    dx, dy = X - x0, Y - y0
    S = dx * c + dy * sn
    P = -dx * sn + dy * c
    s = S / max(L, 1e-5)
    P = P - bend * L * np.clip(s, 0, 1) ** 2
    sc = np.clip(s, 0, 1)
    # lanceolate profile: rounded near the root, widest near 0.35, a long pointed tip
    prof = np.maximum(np.sin(math.pi * sc ** power), 0.0) ** 0.85
    prof = prof * smoothstep(-0.02, round_base, s) ** 0.5
    hw = W * prof
    if notch is not None:
        hw = hw * notch(sc, P > 0)
    u = np.abs(P) / np.maximum(hw, 1e-5)
    u = np.where((s > -0.01) & (s < 1.0), u, 1e9)
    return u.astype(F), sc.astype(F)


def leaf_colour(u, s, t=0.0, veins=True, rim=0.10, tip_gold=0.0, dark=1.0):
    """Coloured leaf: lime-white midrib, lime -> emerald blade, side veins, deep-forest edge, thin lime rim.
    t (0..1) = age: the bright parts shrink as it dies.  tip_gold tints the last part of the blade gold."""
    mid = 0.10 * (1 - 0.7 * s) * (1 - 0.5 * t)
    rgb = _mix(LIME, EMER, smoothstep(0.12, 0.62, u + 0.25 * s))
    if veins:
        v = np.abs(((s * 7.0 - u * 1.6) % 1.0) - 0.5)
        vein = (1 - smoothstep(0.04, 0.09, v)) * (1 - smoothstep(0.55, 0.70, u)) * smoothstep(0.05, 0.2, s)
        rgb = _mix(rgb, LIME, 0.65 * vein)
    rgb = _mix(rgb, LIMEW, (1 - smoothstep(mid, mid + 0.06, u)) * (1 - 0.5 * t))
    edge0 = 0.70 - 0.08 * t
    rgb = _mix(rgb, DEEP, dark * smoothstep(edge0 - 0.06, edge0 + 0.02, u))
    rgb = _mix(rgb, INK, dark * 0.6 * smoothstep(edge0 + 0.10, edge0 + 0.18, u))
    if rim > 0:
        rgb = _mix(rgb, LIME, smoothstep(1.0 - rim - 0.03, 1.0 - rim + 0.02, u))
    if tip_gold > 0:
        g = smoothstep(0.62, 0.86, s) * tip_gold
        rgb = _mix(rgb, _mix(GOLD, GOLDW, 1 - smoothstep(0.0, 0.4, u)), g * (1 - smoothstep(0.75, 0.95, u)))
    a = smoothstep(1.03, 0.96, u)
    return rgb, a


def _merge(U, S, u, s):
    m = u < U
    return np.where(m, u, U), np.where(m, s, S), m


# ======================================================================================================================
# 1. leaf-flame wisp (looping 4x4): the medium-scale carrier of the body silhouette
# ======================================================================================================================
@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-AURA leaf-flame wisp: a pointed leaf blade that sways and curls "
        "like a flame tongue, midrib + veins, deep-forest edge, lime rim; a flake tears off the tip and rises. Looping "
        "(t periodic). Coloured: tint white, LE 0-0.3, FacingCameraWorldUp.",
        roblox=pe("Grid4x4", "Loop", (0.0, 0.3), {"FlipbookFramerate": "10-16", "FlipbookStartRandom": True}))
def vc_leafwisp_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        ph = TAU * t
        sway = 0.20 * math.sin(ph) + 0.06 * math.sin(2 * ph + 1.0)
        # a serrated edge whose notches travel up the blade (periodic in t: noise sampled on a circle)
        cx, cy = math.cos(ph) * 0.6, math.sin(ph) * 0.6

        def notch(sc, side):
            k = np.where(side, 0.0, 3.7)
            n = fbm2(sc * 5.0 + cx + k, np.full_like(sc, cy + seed * 0.3), 3, seed=seed + 5)
            return 0.86 + 0.22 * n

        # main tongue: a wide leaf blade whose tip curls like a flame lick
        u, s = leaf_field(X, Y, sway * 0.25, -0.86, math.pi / 2 + sway * 0.5, 1.66, 0.40, bend=0.12 + 0.9 * sway,
                          power=0.68, notch=notch)
        # two side tongues splitting from the base, breathing out of phase (the flame's flicker)
        l1 = 0.5 + 0.5 * math.sin(ph + 2.2)
        l2 = 0.5 + 0.5 * math.sin(ph + 4.6)
        u2, s2 = leaf_field(X, Y, -0.04, -0.70, math.pi / 2 + 0.62, 0.62 + 0.34 * l1, 0.15, bend=-0.35, power=0.7)
        u3, s3 = leaf_field(X, Y, 0.05, -0.66, math.pi / 2 - 0.55, 0.50 + 0.30 * l2, 0.13, bend=0.35, power=0.7)
        U, S, _ = _merge(u, s, u2, 0.25 + 0.6 * s2)
        U, S, _ = _merge(U, S, u3, 0.25 + 0.6 * s3)
        rgb, a = leaf_colour(U, S, t=0.0)
        # a soft lime glow around the blades (it reads as light, not as a cut-out leaf)
        halo = blur(a, res * 0.035) * 0.55
        rgb = _mix(rgb, LIME, (halo > a) * 1.0)
        a = np.maximum(a, halo)
        # the root grows out of nothing (particles are born at the wearer's skin)
        a = a * smoothstep(-0.92, -0.64, Y)
        # a flake breaks from the tip and rises (one per loop, periodic)
        fy = 0.55 + 0.42 * t
        fx = 0.08 + sway * 0.8 + 0.05 * math.sin(ph * 2)
        uf, sf = leaf_field(X, Y, fx, fy - 0.07, math.pi / 2 + 0.4 * math.sin(ph * 3), 0.14, 0.05)
        fa = smoothstep(1.03, 0.96, uf) * (1 - smoothstep(0.55, 0.95, t)) * smoothstep(0.0, 0.08, t)
        frgb = _mix(LIME, EMER, smoothstep(0.2, 0.8, uf))
        rgb = _mix(rgb, frgb, fa * (1 - a))
        a = np.maximum(a, fa)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=True)


# ======================================================================================================================
# 2. ground sigil (single, square drawing for disc_planar + Kit.decal) and its soft dark partner
# ======================================================================================================================
def _sigil_parts(W, seed):
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    px = 2.0 / W
    rgb = np.zeros(X.shape + (3,), np.float32)
    a = np.zeros(X.shape, np.float32)
    mask = np.zeros(X.shape, np.float32)   # emissive weight

    def line(dist, half, col, val, m):
        nonlocal rgb, a, mask
        cov = clip01(0.5 - (dist - half) / (1.5 * px))
        rgb = _mix(rgb, col, cov)
        a = np.maximum(a, cov * val)
        mask = np.maximum(mask, cov * m)

    # main ring and its inner partner ring
    line(np.abs(R - 0.60), 0.011, LIMEW, 1.0, 1.0)
    line(np.abs(R - 0.535), 0.005, LIME, 0.85, 0.7)
    # a vine weaving between them (12 waves)
    rv = 0.567 + 0.022 * np.sin(12 * TH + 0.4)
    line(np.abs(R - rv), 0.0045, LIME, 0.9, 0.8)
    # outer crown: 14 blades rooted on the main ring, alternating long / short, leaning with the spin
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    n = 14
    for k in range(n):
        th = TAU * k / n + 0.11
        L = 0.30 if k % 2 == 0 else 0.19
        Wd = 0.062 if k % 2 == 0 else 0.045
        x0, y0 = 0.605 * math.cos(th), 0.605 * math.sin(th)
        u, s = leaf_field(X, Y, x0, y0, th + 0.20, L, Wd, bend=0.12, power=0.8)
        U, S, _ = _merge(U, S, u, s)
    lrgb, la = leaf_colour(U, S, veins=True, rim=0.12, tip_gold=0.0)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    mask = np.maximum(mask, la * (0.35 + 0.65 * (1 - smoothstep(0.05, 0.25, U))))
    # inner buds pointing to the centre and gold seeds between them
    U2 = np.full(X.shape, 1e9, np.float32)
    S2 = np.zeros(X.shape, np.float32)
    for k in range(7):
        th = TAU * k / 7 + 0.3
        x0, y0 = 0.53 * math.cos(th), 0.53 * math.sin(th)
        u, s = leaf_field(X, Y, x0, y0, th + math.pi, 0.11, 0.032, power=0.8)
        U2, S2, _ = _merge(U2, S2, u, s)
    brgb, ba = leaf_colour(U2, S2, veins=False, rim=0.15)
    rgb = _mix(rgb, brgb, ba)
    a = np.maximum(a, ba)
    mask = np.maximum(mask, ba * 0.5)
    for k in range(14):
        th = TAU * (k + 0.5) / 14 + 0.3
        d = np.sqrt((X - 0.47 * math.cos(th)) ** 2 + (Y - 0.47 * math.sin(th)) ** 2)
        cov = clip01(0.5 - (d - (0.010 if k % 2 else 0.007)) / (1.5 * px))
        rgb = _mix(rgb, GOLD, cov)
        a = np.maximum(a, cov)
        mask = np.maximum(mask, cov * 0.9)
    # a faint pool of light inside the ring (presence without covering the floor)
    pool = 0.10 * smoothstep(0.62, 0.40, R) * (0.6 + 0.4 * n01(fbm2(X * 3, Y * 3, 3, seed=seed + 3), 1.2))
    rgb = _mix(rgb, EMER, (pool > a) * 1.0)
    a = np.maximum(a, pool)
    # soft glow halo around every line (reads as light, not as a printed decal)
    halo = blur(a, W * 0.006) * 0.45
    rgb = _mix(rgb, LIME, clip01(halo - a) / np.maximum(halo, 1e-4) * (halo > a))
    a = np.maximum(a, halo)
    a = a * smoothstep(0.98, 0.93, R)
    return rgb, a, mask


@recipe("single", use="DEMO-AURA ground sigil: crown of 14 outward leaf blades on a vine double ring, inner buds and "
        "gold seeds. Coloured square drawing for disc_planar + Kit.decal (tint white, Emissive with vc_sigil_mask).",
        roblox={"class": "Decal"})
def vc_sigil(seed=0, size=1024, ss=2):
    rgb, a, _ = _sigil_parts(size * ss, seed)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-AURA emissive mask for vc_sigil (grey).", roblox={"class": "Decal.EmissiveMaskContent"})
def vc_sigil_mask(seed=0, size=1024, ss=2):
    _, a, m = _sigil_parts(size * ss, seed)
    g = np.repeat(m[..., None], 3, axis=2)
    return _finish(g, np.ones_like(a), size, size)


@recipe("single", use="DEMO-AURA dark partner of the sigil: the sigil's footprint dilated and blurred (tint deep forest, "
        "ZIndex under the sigil).", roblox={"class": "Decal"})
def vc_sigil_shade(seed=0, size=1024, ss=1):
    W = size * ss
    _, a, _ = _sigil_parts(W, seed)
    a = clip01(blur((a > 0.3).astype(F), W * 0.010) * 1.6)
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    a = np.maximum(a * 0.9, 0.35 * smoothstep(0.64, 0.45, R))
    a = a * smoothstep(0.99, 0.93, R)
    return _finish(np.ones(a.shape + (3,), np.float32), a, size, size)


# ======================================================================================================================
# 3. vine strip for the spiral ribbon (Kit.surface: U runs along the ribbon, V across it, top of the image = upper edge)
# ======================================================================================================================
def _vine_parts(w, h, ss, seed, n_leaves=14, stretch=4.0):
    """stretch = how much wider one texture pixel is along U than along V once on the mesh (ribbon aspect / image
    aspect: spiral_ribbon at Scale (2, 2.3, 2) is about 33:1, the 1024x128 image 8:1 -> about 4).  Shapes are drawn in
    a space whose U axis is compressed by `stretch` so they look right on the ribbon."""
    W, H = w * ss, h * ss
    xs = (np.arange(W, dtype=F) + 0.5) / W          # U 0..1
    ys = 1.0 - (np.arange(H, dtype=F) + 0.5) / H * 2.0  # V +1 top .. -1 bottom
    U, V = np.meshgrid(xs, ys)
    # work in "ribbon units": x along the ribbon, y across (band height = 2)
    k = (2.0 * W / H) * stretch                     # ribbon length in band half-heights
    Xr = U * k
    px = 2.0 / H
    rgb = np.zeros(U.shape + (3,), np.float32)
    a = np.zeros(U.shape, np.float32)
    m = np.zeros(U.shape, np.float32)
    # the vine: a periodic wave along U (whole periods so the strip tiles)
    vy = 0.18 * np.sin(TAU * n_leaves * 0.5 * U) + 0.05 * np.sin(TAU * n_leaves * U + 1.3)
    d = np.abs(V - vy)
    core = clip01(0.5 - (d - 0.07) / (1.5 * px))
    glow = clip01(0.5 - (d - 0.20) / (6 * px)) * 0.55
    rgb = _mix(rgb, LIME, glow)
    a = np.maximum(a, glow)
    rgb = _mix(rgb, LIMEW, core)
    a = np.maximum(a, core)
    m = np.maximum(m, core * 1.0 + glow * 0.5)
    # leaves alternately above and below the vine, leaning forward along +U (the direction the ribbon carries them)
    UU = np.full(U.shape, 1e9, np.float32)
    SS = np.zeros(U.shape, np.float32)
    step = k / n_leaves
    rng = np.random.default_rng(seed + 9)
    for i in range(n_leaves + 1):                      # one extra so the seam is covered
        x0 = (i + 0.25) * step
        up = 1 if i % 2 == 0 else -1
        uu = (x0 / k)
        y0 = 0.18 * math.sin(TAU * n_leaves * 0.5 * uu) + 0.05 * math.sin(TAU * n_leaves * uu + 1.3)
        ang = up * math.radians(rng.uniform(28, 38))
        L = rng.uniform(1.75, 2.05)
        for off in (-k, 0.0, k):
            u_, s_ = leaf_field(Xr, V, x0 + off, y0, ang, L, 0.44, bend=-0.12 * up, power=0.8)
            UU, SS, _ = _merge(UU, SS, u_, s_)
    lrgb, la = leaf_colour(UU, SS, veins=True, rim=0.12)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    m = np.maximum(m, la * (0.30 + 0.55 * (1 - smoothstep(0.08, 0.3, UU))))
    a = a * smoothstep(1.0, 0.9, np.abs(V))
    return rgb, a, m, w, h


@recipe("strip", axis="u", use="DEMO-AURA vine strip for the spiral ribbon (Kit.surface): lime-white vine with 14 "
        "alternating emerald leaves leaning toward +U, deep edges, lime rims. Coloured; tiles along U.",
        roblox={"class": "SurfaceAppearance", "AlphaMode": "Transparency"})
def vc_vine_strip(seed=0, w=1024, h=128, ss=2):
    rgb, a, _, w, h = _vine_parts(w, h, ss, seed)
    return _finish(rgb, a, w, h)


@recipe("strip", axis="u", use="DEMO-AURA emissive mask for vc_vine_strip.", roblox={"class": "SurfaceAppearance.Emissive"})
def vc_vine_mask(seed=0, w=1024, h=128, ss=2):
    _, a, m, w, h = _vine_parts(w, h, ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), w, h)


# ======================================================================================================================
# 4. crown strip for the head circlet (ring_band + Kit.surface: U once around, V bottom..top)
# ======================================================================================================================
def _crown_parts(w, h, ss, seed, n=7, stretch=1.05):
    W, H = w * ss, h * ss
    xs = (np.arange(W, dtype=F) + 0.5) / W
    ys = 1.0 - (np.arange(H, dtype=F) + 0.5) / H * 2.0
    U, V = np.meshgrid(xs, ys)
    k = (2.0 * W / H) * stretch
    Xr = U * k
    px = 2.0 / H
    rgb = np.zeros(U.shape + (3,), np.float32)
    a = np.zeros(U.shape, np.float32)
    m = np.zeros(U.shape, np.float32)
    # the circlet band at the base
    d = np.abs(V + 0.72)
    band = clip01(0.5 - (d - 0.09) / (1.5 * px))
    rgb = _mix(rgb, LIMEW, band)
    a = np.maximum(a, band)
    m = np.maximum(m, band)
    UU = np.full(U.shape, 1e9, np.float32)
    SS = np.zeros(U.shape, np.float32)
    step = k / (2 * n)
    for i in range(2 * n):
        big = i % 2 == 0
        x0 = (i + 0.5) * step
        lean = 0.0 if big else (0.35 if (i // 2) % 2 else -0.35)
        L = 1.55 if big else 0.95
        Wd = 0.62 if big else 0.40
        for off in (-k, 0.0, k):
            u_, s_ = leaf_field(Xr, V, x0 + off, -0.78, math.pi / 2 + lean, L, Wd, power=0.85)
            UU, SS, _ = _merge(UU, SS, u_, s_)
    lrgb, la = leaf_colour(UU, SS, veins=True, rim=0.10, tip_gold=1.0)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    m = np.maximum(m, la * (0.35 + 0.5 * smoothstep(0.6, 0.85, SS) + 0.3 * (1 - smoothstep(0.05, 0.2, UU))))
    return rgb, a, m, w, h


@recipe("strip", axis="u", use="DEMO-AURA crown strip for the head circlet (ring_band + Kit.surface): 7 tall + 7 short "
        "upright leaf blades on a lime-white band, gold tips. Coloured; tiles once around U.",
        roblox={"class": "SurfaceAppearance", "AlphaMode": "Transparency"})
def vc_crown_strip(seed=0, w=1024, h=128, ss=2):
    rgb, a, _, w, h = _crown_parts(w, h, ss, seed)
    return _finish(rgb, a, w, h)


@recipe("strip", axis="u", use="DEMO-AURA emissive mask for vc_crown_strip.", roblox={"class": "SurfaceAppearance.Emissive"})
def vc_crown_mask(seed=0, w=1024, h=128, ss=2):
    _, a, m, w, h = _crown_parts(w, h, ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), w, h)


# ======================================================================================================================
# 5. tumbling leaf mote (looping 4x4): the small scale
# ======================================================================================================================
@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-AURA leaf mote: a small leaf turning about its long axis (width "
        "|cos|), its lit face flashing lime-white once per turn. Coloured; Loop, random start.",
        roblox=pe("Grid4x4", "Loop", (0.2, 0.6), {"FlipbookFramerate": "8-14", "FlipbookStartRandom": True}))
def vc_leafmote_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        ph = TAU * t
        wfac = 0.18 + 0.82 * abs(math.cos(ph))
        ang = math.radians(60) + 0.5 * math.sin(ph)
        L = 1.45
        x0, y0 = -0.70 * math.cos(ang), -0.70 * math.sin(ang)
        u, s = leaf_field(X, Y, x0, y0, ang, L, 0.34 * wfac, bend=0.08 * math.sin(ph), power=0.8)
        face = max(0.0, math.cos(ph)) ** 6
        rgb, a = leaf_colour(u, s, veins=wfac > 0.5, rim=0.12)
        rgb = _mix(rgb, LIMEW, face * 0.55 * (1 - smoothstep(0.3, 0.8, u)))
        # a short stem
        d = np.abs((X - x0) * -math.sin(ang) + (Y - y0) * math.cos(ang))
        along = (X - x0) * math.cos(ang) + (Y - y0) * math.sin(ang)
        stem = clip01(0.5 - (d - 0.02) / (2.0 / res * 1.5)) * smoothstep(-0.16, -0.14, along) * smoothstep(0.01, -0.01, along)
        rgb = _mix(rgb, EMER, stem * (1 - a))
        a = np.maximum(a, stem)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=True)


# ======================================================================================================================
# 6. snap ring (single): startup snap and shutdown contraction
# ======================================================================================================================
@recipe("single", use="DEMO-AURA snap ring: a bright lime-white ring with 28 short leaf blades thrown outward, for the "
        "startup snap and the shutdown contraction (disc_planar + Kit.decal). Coloured.", roblox={"class": "Decal"})
def vc_snap_ring(seed=0, size=1024, ss=2):
    W = size * ss
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    px = 2.0 / W
    rgb = np.zeros(X.shape + (3,), np.float32)
    a = np.zeros(X.shape, np.float32)
    d = np.abs(R - 0.66)
    core = clip01(0.5 - (d - 0.016) / (1.5 * px))
    halo = clip01(0.5 - (d - 0.06) / (14 * px)) * 0.5
    rgb = _mix(rgb, LIME, halo)
    a = np.maximum(a, halo)
    rgb = _mix(rgb, LIMEW, core)
    a = np.maximum(a, core)
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    rng = np.random.default_rng(seed + 4)
    for k in range(28):
        th = TAU * k / 28 + rng.uniform(-0.05, 0.05)
        r0 = 0.66 + rng.uniform(-0.02, 0.05)
        L = rng.uniform(0.12, 0.26)
        u, s = leaf_field(X, Y, r0 * math.cos(th), r0 * math.sin(th), th + rng.uniform(-0.25, 0.25), L, 0.035, power=0.8)
        U, S, _ = _merge(U, S, u, s)
    lrgb, la = leaf_colour(U, S, veins=False, rim=0.15)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    a = a * smoothstep(0.99, 0.94, R)
    return _finish(rgb, a, size, size)


# ======================================================================================================================
# ROUND 2 (BUILD 5+): the awakened form.  Lead's review of round 1: the wisp read as grass, the sigil died on white.
#   vc_mantle_4x4      the hero: a tall flame MADE OF broad leaves on a curling stem; leaves flow up the tongue, the tip
#                      tears into loose leaves that curl away; three values in one sprite (ink edge, emerald/lime mid,
#                      small lime-white core at the root)
#   vc_seal (+mask, +shade)  the floor seal: an OPAQUE deep-forest rosette body, saturated emerald leaves, bright only
#                      as thin midribs and ring lines (holds on a white floor)
#   vc_crownleaf_strip (+mask) the crown: broad veined leaves and gold-tipped spikes on a twisted vine band
#   vc_autumnleaf_4x4  the "about to end" leaf: gold / amber / rust, dark brown edge, tumbling
# ======================================================================================================================
AUT = dict(core=np.array([1.00, 0.93, 0.62], np.float32), mid=np.array([1.00, 0.66, 0.16], np.float32),
           body=np.array([0.78, 0.33, 0.07], np.float32), edge=np.array([0.30, 0.10, 0.03], np.float32),
           ink=np.array([0.09, 0.03, 0.01], np.float32))


def leaf_colour_pal(u, s, pal, rim=0.10):
    """leaf_colour with another palette (autumn): core midrib, mid -> body blade, edge, ink, thin mid-coloured rim."""
    rgb = _mix(pal["mid"], pal["body"], smoothstep(0.15, 0.65, u + 0.25 * s))
    v = np.abs(((s * 7.0 - u * 1.6) % 1.0) - 0.5)
    vein = (1 - smoothstep(0.04, 0.09, v)) * (1 - smoothstep(0.55, 0.70, u)) * smoothstep(0.05, 0.2, s)
    rgb = _mix(rgb, pal["mid"], 0.6 * vein)
    mid = 0.09 * (1 - 0.7 * s)
    rgb = _mix(rgb, pal["core"], 1 - smoothstep(mid, mid + 0.06, u))
    rgb = _mix(rgb, pal["edge"], smoothstep(0.64, 0.72, u))
    rgb = _mix(rgb, pal["ink"], 0.6 * smoothstep(0.80, 0.88, u))
    rgb = _mix(rgb, pal["mid"], smoothstep(1.0 - rim - 0.03, 1.0 - rim + 0.02, u))
    return rgb, smoothstep(1.03, 0.96, u)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-AURA round 2 hero: a tall flame made of broad leaves on a curling "
        "stem. Leaves flow up the tongue (one row per loop), the tip tears into loose curling leaves; ink outer edge, "
        "emerald / lime leaves, a small lime-white core at the root. Coloured; tint white (or near-black for the dark "
        "partner), LE 0-0.25, FacingCameraWorldUp, Loop, random start.",
        roblox=pe("Grid4x4", "Loop", (0.0, 0.25), {"FlipbookFramerate": "9-14", "FlipbookStartRandom": True}))
def vc_mantle_4x4(seed=0, size=1024, ss=2):
    """(round 2, rev b) The first try stacked rows of small leaves on a stem and read as a wheat ear, not a flame
    (_mantle_rev_a.jpg).  Now the flame licks ARE the leaves: three curling tongues, each one long veined leaf,
    with flared base leaves and loose leaves breaking off the tips."""
    res = size // 4 * ss

    def tongue(X, Y, bx, by, Ht, W, sway, lean, ph, phi):
        # a vertical flame lick shaped as a leaf: centreline sways (S-curve travelling up) and curls (lean grows as s^2)
        s = (Y - by) / Ht
        sc = np.clip(s, 0, 1)
        xc = bx + sway * sc * np.sin(math.pi * 1.3 * sc - ph + phi) + lean * sc ** 2.6
        hw = W * np.maximum(np.sin(math.pi * sc ** 0.55), 0) ** 0.85 * smoothstep(-0.02, 0.10, s) ** 0.5
        u = np.abs(X - xc) / np.maximum(hw, 1e-5)
        u = np.where((s > -0.01) & (s < 1.0), u, 1e9)
        return u.astype(F), sc.astype(F)

    def frame(t, rng):
        X, Y = coords(res)
        ph = TAU * t
        U = np.full(X.shape, 1e9, np.float32)
        S = np.zeros(X.shape, np.float32)
        C = np.zeros(X.shape, np.float32)   # 1 on the central tongue (it carries the bright core)
        parts = [
            # bx, by, height, half width, sway, lean, phase, central?
            (-0.13, -0.80, 1.10 + 0.20 * math.sin(ph + 2.1), 0.21, 0.08, -0.36, ph, 2.0, 0.0),
            (0.13, -0.78, 1.00 + 0.22 * math.sin(ph + 4.2), 0.20, 0.08, 0.38, ph, 4.0, 0.0),
            (0.0, -0.84, 1.68 + 0.10 * math.sin(ph), 0.31, 0.13, 0.16 * math.sin(ph + 1.0), ph, 0.0, 1.0),
        ]
        for bx, by, Ht, W, sw, ln, p, phi, cen in parts:
            u, s = tongue(X, Y, bx, by, Ht, W, sw, ln, p, phi)
            m = u < U
            U = np.where(m, u, U)
            S = np.where(m, s, S)
            C = np.where(m, cen, C)
        # flared leaves at the base (the flame's foot spreads like a rosette)
        for side in (-1, 1):
            u, s = leaf_field(X, Y, side * 0.05, -0.86, math.pi / 2 - side * math.radians(58 + 6 * math.sin(ph + side)),
                              0.46, 0.13, bend=0.08 * side, power=0.7)
            m = u < U
            U = np.where(m, u, U)
            S = np.where(m, s, S)
            C = np.where(m, 0.0, C)
        rgb, a = leaf_colour(U, S, veins=True, rim=0.09)
        # small bright core: the root and lower midrib of the central tongue
        core = np.exp(-((X / 0.10) ** 2 + ((Y + 0.62) / 0.24) ** 2))
        rgb = _mix(rgb, LIMEW, clip01(core * 1.3 * C) * (a > 0.3))
        # the dark outer edge of the flame body (ink), under it; the loose leaves get none (a fading leaf with an ink
        # halo read as a dark dot)
        ink = clip01(blur(a, res * 0.014) * 2.4) * 0.88
        rgb = np.where((ink > a)[..., None], _mix(INK, DEEP, 0.35) * np.ones_like(rgb), rgb)
        a = np.maximum(a, ink)
        # loose leaves tearing off the tips and curling away (each one leaves, rises, turns and fades once per loop)
        for k, (side, off) in enumerate(((1, 0.0), (-1, 0.5), (1, 0.27))):
            tl = (t + off) % 1.0
            fx = side * (0.06 + 0.22 * tl) + 0.05 * math.sin(ph * 2 + k)
            fy = 0.42 + 0.50 * tl - 0.10 * k
            ang = math.pi / 2 + side * (0.4 + 1.6 * tl)
            ul, sl = leaf_field(X, Y, fx, fy, ang, 0.30 * (1 - 0.3 * tl), 0.10, bend=0.1 * side, power=0.75)
            la_rgb, la = leaf_colour(ul, sl, veins=True, rim=0.12)
            fade = smoothstep(0.0, 0.12, tl) * (1 - smoothstep(0.55, 0.95, tl))
            la = la * fade
            rgb = _mix(rgb, la_rgb, la * (1 - a))
            a = np.maximum(a, la)
        a = a * smoothstep(-0.98, -0.84, Y)
        return _rgba(rgb, a)

    def frame_rev_a(t, rng):
        X, Y = coords(res)
        ph = TAU * t
        y0, y1 = -0.94, 0.96
        S = np.clip((Y - y0) / (y1 - y0), 0, 1)

        def centre(s):
            # a lean that grows with height, a travelling curl and a small fast flutter near the tip (all periodic in t)
            return (0.05 * s + 0.16 * s ** 1.6 * np.sin(2.6 * s * math.pi - ph)
                    + 0.05 * s ** 2 * np.sin(5.0 * s * math.pi - 2 * ph + 1.1))

        def halfw(s):
            return 0.40 * np.maximum(np.sin(math.pi * np.clip(s, 0, 1) ** 0.62), 0) ** 0.9

        U = np.full(X.shape, 1e9, np.float32)
        SS = np.zeros(X.shape, np.float32)
        loose = np.zeros(X.shape, np.float32)  # 1 where the nearest leaf is a torn-off one (fades with height)
        ds = 0.105
        n = int(1.0 / ds) + 2
        for i in range(-1, n):
            s = (i + t) * ds               # the row climbs one spacing per loop: periodic
            if s < 0.02 or s > 1.08:
                continue
            yc = y0 + s * (y1 - y0)
            xc = float(centre(np.float32(s)))
            hw = float(halfw(np.float32(min(s, 0.99))))
            tear = float(smoothstep(0.70, 1.0, s))     # leaves near the tip break away and curl outward
            for side in (-1, 1):
                ang = math.pi / 2 - side * math.radians(24 + 30 * s + 40 * tear)
                L = 0.22 + 0.36 * hw + 0.05 * (1 - s)
                Wd = 0.07 + 0.20 * hw
                rx = xc + side * (0.10 * hw + 0.20 * tear * (0.4 + s))
                ry = yc + 0.10 * tear
                L *= 1 - 0.45 * tear
                Wd *= 1 - 0.40 * tear
                u, sl = leaf_field(X, Y, rx, ry, ang, L, Wd, bend=0.10 * side * (1 + 2 * tear), power=0.72)
                m = u < U
                U = np.where(m, u, U)
                SS = np.where(m, sl, SS)
                loose = np.where(m, tear, loose)
            # a central leaf every other row keeps the tongue closed (no hole down the middle)
            if i % 2 == 0 and s < 0.85:
                u, sl = leaf_field(X, Y, xc, yc - 0.02, math.pi / 2 + 0.3 * (xc - float(centre(np.float32(s + 0.1)))),
                                   0.20 + 0.30 * hw, 0.06 + 0.15 * hw, power=0.72)
                m = u < U
                U = np.where(m, u, U)
                SS = np.where(m, sl, SS)
                loose = np.where(m, 0.0, loose)
        rgb, a = leaf_colour(U, SS, veins=True, rim=0.09)
        # leaves darken and thin as they tear away (the tip burns out)
        rgb = _mix(rgb, EMER, 0.35 * loose)
        a = a * (1 - 0.55 * loose)
        # the stem: a curling lime vine up the middle of the tongue (lower two thirds)
        xs = centre(S)
        dstem = np.abs(X - xs)
        stem = clip01(0.5 - (dstem - 0.018 * (1 - S)) / (2.0 / res * 1.5)) * smoothstep(0.0, 0.05, S) * (1 - smoothstep(0.55, 0.75, S))
        rgb = _mix(rgb, LIME, stem * 0.85)
        a = np.maximum(a, stem * 0.9)
        # small bright core at the root, inside the lowest leaves
        core = np.exp(-(((X - xs) / 0.12) ** 2 + ((Y - (y0 + 0.20)) / 0.22) ** 2))
        rgb = _mix(rgb, LIMEW, clip01(core * 1.2) * (a > 0.2))
        # the dark outer edge of the whole tongue: the union dilated in forest ink, under everything
        ink = clip01(blur(a, res * 0.012) * 2.2) * 0.85
        rgb = np.where((ink > a)[..., None], _mix(INK, DEEP, 0.3) * np.ones_like(rgb), rgb)
        a = np.maximum(a, ink * (1 - 0.6 * smoothstep(0.75, 1.0, S)))
        # the root grows out of nothing
        a = a * smoothstep(-0.97, -0.80, Y)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=True)


def _seal_parts(W, seed):
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    px = 2.0 / W
    # 1. the opaque body: a rosette of 8 broad leaves and a disc, deep forest to ink
    UB = np.full(X.shape, 1e9, np.float32)
    SB = np.zeros(X.shape, np.float32)
    for k in range(8):
        th = TAU * k / 8 + 0.2
        u, s = leaf_field(X, Y, 0.0, 0.0, th, 0.93, 0.34, bend=0.06, power=0.70, round_base=0.0)
        UB, SB, _ = _merge(UB, SB, u, s)
    body_a = np.maximum(smoothstep(1.02, 0.97, UB), smoothstep(0.50, 0.48, R))
    rgb = _mix(DEEP, INK, smoothstep(0.2, 0.9, R) * 0.7)
    a = body_a * 0.94
    mask = np.zeros(X.shape, np.float32)
    # 2. the saturated mid: 8 emerald leaves inside the body leaves (same shapes, smaller) and 8 small ones between
    UL = np.full(X.shape, 1e9, np.float32)
    SL = np.zeros(X.shape, np.float32)
    for k in range(8):
        th = TAU * k / 8 + 0.2
        u, s = leaf_field(X, Y, 0.47 * math.cos(th), 0.47 * math.sin(th), th, 0.42, 0.16, bend=0.06, power=0.75)
        UL, SL, _ = _merge(UL, SL, u, s)
        th2 = th + TAU / 16
        u, s = leaf_field(X, Y, 0.47 * math.cos(th2), 0.47 * math.sin(th2), th2, 0.24, 0.085, power=0.75)
        UL, SL, _ = _merge(UL, SL, u, s)
    lrgb, la = leaf_colour(UL, SL, veins=True, rim=0.12)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    mask = np.maximum(mask, la * 0.30 + la * 0.7 * (1 - smoothstep(0.06, 0.16, UL)))   # midribs glow most
    # 3. thin bright lines: the main ring, an inner ring, a vine weaving between them, spokes toward each big leaf
    def line(dist, half, col, val, m):
        nonlocal rgb, a, mask
        cov = clip01(0.5 - (dist - half) / (1.5 * px))
        rgb = _mix(rgb, col, cov)
        a = np.maximum(a, cov * val)
        mask = np.maximum(mask, cov * m)
    line(np.abs(R - 0.47), 0.008, LIMEW, 1.0, 1.0)
    line(np.abs(R - 0.40), 0.004, LIME, 1.0, 0.75)
    rv = 0.435 + 0.022 * np.sin(16 * TH + 0.2)
    line(np.abs(R - rv), 0.004, LIME, 1.0, 0.8)
    line(np.abs(R - 0.16), 0.004, LIME, 1.0, 0.6)
    # inner sprouts pointing in from the inner ring (the "gathering" direction)
    UI = np.full(X.shape, 1e9, np.float32)
    SI = np.zeros(X.shape, np.float32)
    for k in range(8):
        th = TAU * (k + 0.5) / 8 + 0.2
        u, s = leaf_field(X, Y, 0.39 * math.cos(th), 0.39 * math.sin(th), th + math.pi, 0.20, 0.05, power=0.8)
        UI, SI, _ = _merge(UI, SI, u, s)
    irgb, ia = leaf_colour(UI, SI, veins=False, rim=0.15)
    rgb = _mix(rgb, irgb, ia)
    a = np.maximum(a, ia)
    mask = np.maximum(mask, ia * 0.45)
    # gold seeds on the vine (the rare accent)
    for k in range(16):
        th = TAU * (k + 0.25) / 16 + 0.2
        d = np.sqrt((X - 0.435 * math.cos(th)) ** 2 + (Y - 0.435 * math.sin(th)) ** 2)
        cov = clip01(0.5 - (d - (0.011 if k % 2 else 0.007)) / (1.5 * px))
        rgb = _mix(rgb, GOLD, cov)
        a = np.maximum(a, cov)
        mask = np.maximum(mask, cov * 0.9)
    # a faint grain in the dark body so it is not a flat plate up close
    g = n01(fbm2(X * 9, Y * 9, 3, seed=seed + 7), 1.0)
    rgb = rgb * (0.88 + 0.24 * g * (1 - smoothstep(0.1, 0.5, la)))[..., None]
    a = a * smoothstep(0.995, 0.96, R)
    return rgb, a, mask, body_a


@recipe("single", use="DEMO-AURA round 2 floor seal: opaque deep-forest rosette body (8 broad leaves), saturated "
        "emerald leaves, thin lime-white rings and midribs, gold seeds. disc_planar + Kit.decal, tint white, Emissive "
        "with vc_seal_mask (only the lines glow).", roblox={"class": "Decal"})
def vc_seal(seed=0, size=1024, ss=2):
    rgb, a, _, _ = _seal_parts(size * ss, seed)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-AURA emissive mask for vc_seal (lines and midribs bright, body black).",
        roblox={"class": "Decal.EmissiveMaskContent"})
def vc_seal_mask(seed=0, size=1024, ss=2):
    _, a, m, _ = _seal_parts(size * ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), size, size)


@recipe("single", use="DEMO-AURA soft ink skirt under vc_seal (the body dilated): tint near-black, ZIndex under the seal.",
        roblox={"class": "Decal"})
def vc_seal_shade(seed=0, size=512, ss=2):
    W = size * ss
    _, _, _, body = _seal_parts(W, seed)
    a = clip01(blur(body, W * 0.02) * 1.3) * 0.8
    return _finish(np.ones(a.shape + (3,), np.float32), a, size, size)


def _crownleaf_parts(w, h, ss, seed, n=5, stretch=1.05):
    W, H = w * ss, h * ss
    xs = (np.arange(W, dtype=F) + 0.5) / W
    ys = 1.0 - (np.arange(H, dtype=F) + 0.5) / H * 2.0
    U, V = np.meshgrid(xs, ys)
    k = (2.0 * W / H) * stretch
    Xr = U * k
    px = 2.0 / H
    rgb = np.zeros(U.shape + (3,), np.float32)
    a = np.zeros(U.shape, np.float32)
    m = np.zeros(U.shape, np.float32)
    # the twisted vine band: a dark under-band and two lime strands crossing (whole periods so U tiles)
    dband = np.abs(V + 0.70)
    under = clip01(0.5 - (dband - 0.16) / (2 * px))
    rgb = _mix(rgb, DEEP, under)
    a = np.maximum(a, under * 0.95)
    for ph0 in (0.0, math.pi):
        vy = -0.70 + 0.09 * np.sin(TAU * 2 * n * U + ph0)
        d = np.abs(V - vy)
        cov = clip01(0.5 - (d - 0.045) / (1.5 * px))
        rgb = _mix(rgb, LIME, cov)
        a = np.maximum(a, cov)
        m = np.maximum(m, cov * 0.9)
    UU = np.full(U.shape, 1e9, np.float32)
    SS = np.zeros(U.shape, np.float32)
    GG = np.zeros(U.shape, np.float32)
    step = k / (2 * n)
    for i in range(2 * n):
        broad = i % 2 == 0
        x0 = (i + 0.5) * step
        for off in (-k, 0.0, k):
            if broad:   # a broad veined leaf, slightly leaning out of the ring's rhythm
                u_, s_ = leaf_field(Xr, V, x0 + off, -0.74, math.pi / 2 + (0.12 if (i // 2) % 2 else -0.12), 1.62, 0.78,
                                    power=0.70)
                g = 0.0
            else:       # a tall narrow gold-tipped spike
                u_, s_ = leaf_field(Xr, V, x0 + off, -0.74, math.pi / 2, 1.70, 0.30, power=0.9)
                g = 1.0
            mm = u_ < UU
            UU = np.where(mm, u_, UU)
            SS = np.where(mm, s_, SS)
            GG = np.where(mm, g, GG)
    lrgb, la = leaf_colour(UU, SS, veins=True, rim=0.09)
    grgb, _ = leaf_colour(UU, SS, veins=False, rim=0.09, tip_gold=1.0)
    lrgb = _mix(lrgb, grgb, GG)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    m = np.maximum(m, la * (0.30 + 0.45 * (1 - smoothstep(0.05, 0.2, UU)) + 0.5 * GG * smoothstep(0.55, 0.85, SS)))
    return rgb, a, m, w, h


@recipe("strip", axis="u", use="DEMO-AURA round 2 crown strip (ring_band + Kit.surface): 5 broad veined leaves and 5 tall "
        "gold-tipped spikes on a twisted vine band with a dark under-band. Coloured; tiles once around U.",
        roblox={"class": "SurfaceAppearance", "AlphaMode": "Transparency"})
def vc_crownleaf_strip(seed=0, w=1024, h=192, ss=2):
    rgb, a, _, w, h = _crownleaf_parts(w, h, ss, seed)
    return _finish(rgb, a, w, h)


@recipe("strip", axis="u", use="DEMO-AURA emissive mask for vc_crownleaf_strip.", roblox={"class": "SurfaceAppearance.Emissive"})
def vc_crownleaf_mask(seed=0, w=1024, h=192, ss=2):
    _, a, m, w, h = _crownleaf_parts(w, h, ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), w, h)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-AURA 'about to end' leaf: a gold / amber / rust leaf with a dark "
        "brown edge, turning about its long axis. Coloured; Loop, random start; falls with gravity.",
        roblox=pe("Grid4x4", "Loop", (0.0, 0.2), {"FlipbookFramerate": "8-14", "FlipbookStartRandom": True}))
def vc_autumnleaf_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        ph = TAU * t
        wfac = 0.18 + 0.82 * abs(math.cos(ph))
        ang = math.radians(60) + 0.5 * math.sin(ph)
        x0, y0 = -0.70 * math.cos(ang), -0.70 * math.sin(ang)
        u, s = leaf_field(X, Y, x0, y0, ang, 1.45, 0.40 * wfac, bend=0.10 * math.sin(ph), power=0.75)
        rgb, a = leaf_colour_pal(u, s, AUT, rim=0.12)
        face = max(0.0, math.cos(ph)) ** 6
        rgb = _mix(rgb, AUT["core"], face * 0.5 * (1 - smoothstep(0.3, 0.8, u)))
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=True)


# ======================================================================================================================
# ROUND 3 (2026-12-05): flow, values, small-scale life, a richer floor, a far-readable crown
#   vc_tongue_4x4 / vc_tongue_m_4x4  OneShot: ONE leaf-flame tongue's life (born at the base, rises, stretches, pinches,
#                                    the tip tears off as a curling leaf, the stump sinks).  Dark emerald edge, saturated
#                                    mid, a small lime-white core on the midrib that RISES with the tongue.  _m = mirror.
#   vc_core_4x4       OneShot: a thin lime-white sap flame (the bright core near the spine, rising)
#   vc_pollen_4x4     Loop: a pollen grain with a lime halo; a gold four-point glint opens on 3 of 16 frames
#   vc_seal_inner     the seal's counter-turning inner tier: 12 slim leaves round a small gold-centred bloom
#   vc_seal_ring      the large faint ring (r 3.2 studs on disc_planar): a vine line with outward leaf ticks
#   vc_vein_pulse     light running out along the seal's 8 leaves (a ring of 8 bright arcs and spokes), additive
#   vc_halo_ring      thin gold ring of light with leaf ticks and a dark outer line, behind the head (far crown read)
#   vc_vinetrail_v    256 x 1024 Trail strip flowing DOWN the image (head at the top): bright vine, leaf flecks
#   vc_crownamber_strip (+mask)  the crown in the autumn palette, for the last 3 s (a twin mesh is swapped in)
# ======================================================================================================================
def _tongue_frame(X, Y, t, res, seed, mirror=False):
    """One frame of the tongue's life at age t (0..1)."""
    if mirror:
        X = -X
    base = -0.93
    # height: fast growth (ease-out), a held stretch, then the stump sinks after the tear
    grow = 1 - (1 - min(1.0, t / 0.42)) ** 2.4
    H = 0.30 + 1.42 * grow
    t_tear = 0.52
    pinch = float(smoothstep(0.38, t_tear, t))
    torn = t > t_tear
    after = float(smoothstep(t_tear, 1.0, t))
    s_n = 0.64                                       # where the neck forms (fraction of the height)
    Hs = H if not torn else H * s_n * (1.0 - 0.55 * after) + 0.02
    W = 0.17 + 0.21 * float(smoothstep(0.0, 0.22, t)) - 0.06 * float(smoothstep(0.25, 0.6, t))
    ph = TAU * 1.15 * t
    s = (Y - base) / Hs
    sc = np.clip(s, 0, 1)
    # centreline: a lean to one side that grows with height + an S-curve travelling up (curl)
    xc = 0.10 * sc ** 2.2 + (0.10 + 0.05 * grow) * sc ** 1.3 * np.sin(math.pi * 1.5 * sc - ph + 0.6)
    prof = np.maximum(np.sin(math.pi * sc ** 0.68), 0) ** 0.9 * smoothstep(-0.02, 0.10, s) ** 0.6
    # leafy lobes along the edge (serration) that travel up with the flow
    lob = 0.88 + 0.13 * np.sin(sc * 15.0 - ph * 1.6 + (X > xc) * 1.9)
    hw = W * prof * lob
    if not torn:
        neck = 1.0 - 0.78 * pinch * np.exp(-((sc - s_n) / 0.07) ** 2)
        hw = hw * neck
    u = np.abs(X - xc) / np.maximum(hw, 1e-5)
    u = np.where((s > -0.01) & (s < 1.0), u, 1e9).astype(F)
    S = sc.astype(F)
    # value structure: saturated mid (emerald -> lime toward the middle), diagonal veins (few), small rising core,
    # deep emerald edge band and a forest-ink outline (the dark partner is IN the sprite)
    rgb = _mix(LIME, EMER, smoothstep(0.02, 0.50, u + 0.15 * S))
    v = np.abs(((S * 5.0 - u * 1.4 - 1.2 * t) % 1.0) - 0.5)
    vein = (1 - smoothstep(0.03, 0.07, v)) * (1 - smoothstep(0.42, 0.58, u)) * smoothstep(0.08, 0.25, S)
    rgb = _mix(rgb, LIME, 0.40 * vein)
    # the base is dark emerald (the flame comes out of shadow), the light is in the middle and the core
    rgb = _mix(rgb, _mix(DEEP, EMER, 0.45), 0.75 * (1 - smoothstep(0.02, 0.30, S)))
    core_s = 0.12 + 0.55 * min(1.0, t / 0.55)
    if torn:
        core_s = max(0.05, core_s * (1.0 - after))
    core = (1 - smoothstep(0.10, 0.20, u)) * np.exp(-((S - core_s) / 0.16) ** 2) * (1.0 - 0.8 * after)
    rgb = _mix(rgb, LIMEW, clip01(core * 1.15))
    rgb = _mix(rgb, _mix(DEEP, EMER, 0.25), smoothstep(0.60, 0.72, u))
    rgb = _mix(rgb, INK, 0.75 * smoothstep(0.80, 0.92, u))
    a = smoothstep(1.03, 0.96, u)
    # the stump darkens as it sinks (the flame burns down into the body)
    if torn:
        rgb = _mix(rgb, DEEP, 0.45 * after)
        a = a * (1.0 - smoothstep(0.70, 1.0, t))
    a = a * smoothstep(-0.99, -0.88, Y)
    # the torn tip: a curling leaf that lifts off from the neck, turns and fades
    if t > t_tear - 0.04:
        tl = float(smoothstep(t_tear - 0.04, 1.0, t))
        ny = base + H * s_n
        fx = float(0.10 * s_n ** 2.2) + 0.06 + 0.26 * tl ** 1.3
        fy = ny + 0.05 + 0.55 * tl ** 1.4
        ang = math.pi / 2 - 0.35 - 1.7 * tl ** 1.2
        L = (H * (1 - s_n) + 0.10) * (1.0 - 0.35 * tl)
        uf, sf = leaf_field(X, Y, fx, fy, ang, L, 0.12 * (1.0 - 0.25 * tl), bend=0.18, power=0.72)
        frgb, fa = leaf_colour(uf, sf, veins=True, rim=0.10)
        frgb = _mix(frgb, EMER, 0.3 * tl)
        fa = fa * (1.0 - smoothstep(0.55, 1.0, tl)) * smoothstep(t_tear - 0.04, t_tear + 0.02, t)
        rgb = _mix(rgb, frgb, fa * (1 - a))
        a = np.maximum(a, fa)
    return rgb, a


@recipe("flipbook", grid=(4, 4), loop=False, use="DEMO-AURA round 3 hero tongue (OneShot over the life): a leaf-flame "
        "tongue is born at the base, rises, stretches, pinches and tears; the tip leaves as a curling leaf, the stump "
        "sinks.  Dark emerald edge + ink outline, saturated mid, a small lime-white core that rises.  Tint white.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.2)))
def vc_tongue_4x4(seed=0, size=1024, ss=2, mirror=False):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        rgb, a = _tongue_frame(X, Y, t, res, seed, mirror=mirror)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=False)


@recipe("flipbook", grid=(4, 4), loop=False, use="DEMO-AURA round 3: vc_tongue_4x4 mirrored (leans and tears the other way).",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.2)))
def vc_tongue_m_4x4(seed=0, size=1024, ss=2):
    return vc_tongue_4x4(seed=seed, size=size, ss=ss, mirror=True)


@recipe("flipbook", grid=(4, 4), loop=False, use="DEMO-AURA round 3 sap flame (OneShot): a thin lime-white flame that rises, "
        "stretches and thins at the top; soft lime glow, no dark edge.  LE 0.5-1.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0)))
def vc_core_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        base = -0.90
        H = 0.35 + 1.4 * (1 - (1 - min(1.0, t / 0.5)) ** 2)
        lift = 0.55 * float(smoothstep(0.45, 1.0, t))
        s = (Y - base - lift) / H
        sc = np.clip(s, 0, 1)
        ph = TAU * t
        xc = 0.06 * sc ** 1.4 * np.sin(math.pi * 1.8 * sc - ph * 1.3)
        hw = (0.075 - 0.02 * t) * np.maximum(np.sin(math.pi * sc ** 0.5), 0) ** 0.9 * smoothstep(-0.02, 0.06, s) ** 0.5
        u = np.abs(X - xc) / np.maximum(hw, 1e-5)
        u = np.where((s > -0.01) & (s < 1.0), u, 1e9)
        body = smoothstep(1.05, 0.9, u)
        rgb = _mix(LIMEW, LIME, smoothstep(0.15, 0.85, u + 0.3 * sc))
        glow_a = clip01(blur(body.astype(F), res * 0.03) * 1.6) * 0.55
        rgb = np.where((glow_a > body)[..., None], LIME * np.ones_like(rgb), rgb)
        a = np.maximum(body, glow_a)
        a = a * (1 - smoothstep(0.6, 1.0, t)) * smoothstep(-0.98, -0.85, Y)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=False)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-AURA round 3 pollen mote: a small grain with a lime halo; a gold "
        "four-point glint opens on 3 of 16 frames (random start = each mote glints at its own time). LE 0.6-1.",
        roblox=pe("Grid4x4", "Loop", (0.6, 1.0), {"FlipbookFramerate": "7-11", "FlipbookStartRandom": True}))
def vc_pollen_4x4(seed=0, size=512, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        R = np.sqrt(X * X + Y * Y)
        i = int(round(t * 16)) % 16
        g = {0: 0.55, 1: 1.0, 2: 0.45}.get(i, 0.0)
        grain = smoothstep(0.20, 0.15, R)
        halo = np.exp(-(R / 0.34) ** 2) * 0.55
        rgb = _mix(LIME, LIMEW, smoothstep(0.17, 0.05, R))
        a = np.maximum(grain, halo)
        if g > 0:
            ax = np.abs(X)
            ay = np.abs(Y)
            ray = np.maximum(np.exp(-(ay / 0.035) ** 2) * smoothstep(0.95 * g, 0.0, ax),
                             np.exp(-(ax / 0.035) ** 2) * smoothstep(0.95 * g, 0.0, ay))
            gold = clip01(ray * 1.3 + np.exp(-(R / 0.22) ** 2) * g)
            rgb = _mix(rgb, _mix(GOLD, GOLDW, clip01(ray)), gold)
            a = np.maximum(a, gold)
        return _rgba(rgb, a)

    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=True)


def _seal_inner_parts(W, seed):
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    px = 2.0 / W
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    for k in range(12):
        th = TAU * k / 12 + 0.13
        L = 0.78 if k % 2 == 0 else 0.56
        u, s = leaf_field(X, Y, 0.17 * math.cos(th), 0.17 * math.sin(th), th + (0.18 if k % 2 else -0.18) * 0.5, L,
                          0.085 if k % 2 == 0 else 0.07, bend=0.10, power=0.78)
        U, S, _ = _merge(U, S, u, s)
    rgb, a = leaf_colour(U, S, veins=True, rim=0.12)
    mask = a * 0.25 + a * 0.75 * (1 - smoothstep(0.06, 0.16, U))
    # a five-petal bloom in the middle with a gold seed
    for k in range(5):
        th = TAU * k / 5 + 0.3
        u, s = leaf_field(X, Y, 0.0, 0.0, th, 0.24, 0.10, power=0.6, round_base=0.0)
        prgb, pa = leaf_colour(u, s, veins=False, rim=0.15)
        rgb = _mix(rgb, prgb, pa)
        a = np.maximum(a, pa)
        mask = np.maximum(mask, pa * 0.55)
    seed_cov = clip01(0.5 - (R - 0.045) / (1.5 * px))
    rgb = _mix(rgb, GOLD, seed_cov)
    a = np.maximum(a, seed_cov)
    mask = np.maximum(mask, seed_cov)
    ring = clip01(0.5 - (np.abs(R - 0.30) - 0.005) / (1.5 * px))
    rgb = _mix(rgb, LIME, ring * (1 - a))
    a = np.maximum(a, ring)
    mask = np.maximum(mask, ring * 0.8)
    a = a * smoothstep(0.995, 0.96, R)
    return rgb, a, mask


@recipe("single", use="DEMO-AURA round 3 inner seal tier (disc_planar 1.5, counter-spin): 12 slim veined leaves round a "
        "five-petal bloom with a gold seed. Decal, tint white, Emissive with vc_seal_inner_mask.", roblox={"class": "Decal"})
def vc_seal_inner(seed=0, size=512, ss=2):
    rgb, a, _ = _seal_inner_parts(size * ss, seed)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-AURA round 3 emissive mask for vc_seal_inner.", roblox={"class": "Decal.EmissiveMaskContent"})
def vc_seal_inner_mask(seed=0, size=512, ss=2):
    _, a, m = _seal_inner_parts(size * ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), size, size)


@recipe("single", use="DEMO-AURA round 3 large faint ring (disc_planar ~3.2 studs): a thin lime vine line on a deep line, "
        "32 small outward leaf ticks. Decal, low alpha, slow spin.", roblox={"class": "Decal"})
def vc_seal_ring(seed=0, size=1024, ss=2):
    W = size * ss
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    px = 2.0 / W
    rgb = np.zeros(X.shape + (3,), np.float32)
    a = np.zeros(X.shape, np.float32)
    rv = 0.90 + 0.008 * np.sin(32 * TH)
    under = clip01(0.5 - (np.abs(R - 0.90) - 0.016) / (1.5 * px))
    rgb = _mix(rgb, DEEP, under)
    a = np.maximum(a, under * 0.9)
    line = clip01(0.5 - (np.abs(R - rv) - 0.005) / (1.5 * px))
    rgb = _mix(rgb, LIME, line)
    a = np.maximum(a, line)
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    for k in range(32):
        th = TAU * k / 32
        L = 0.085 if k % 2 == 0 else 0.055
        u, s = leaf_field(X, Y, 0.905 * math.cos(th), 0.905 * math.sin(th), th + 0.35, L, 0.022, power=0.8)
        U, S, _ = _merge(U, S, u, s)
    lrgb, la = leaf_colour(U, S, veins=False, rim=0.0)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la)
    a = a * smoothstep(0.999, 0.985, R)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-AURA round 3 vein pulse: a ring of 8 bright arcs (one per seal leaf) and 8 short spokes, "
        "soft glow; additive, flat (VelocityPerpendicular), grows 0.8 -> 2.5 inside the seal.", roblox=pe(None, None, (1, 1)))
def vc_vein_pulse(seed=0, size=512, ss=2):
    W = size * ss
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    seg = 0.5 + 0.5 * np.cos(8 * (TH - 0.2))            # bright over each leaf, dark between (the seal's 8 leaves)
    arc = np.exp(-((R - 0.86) / 0.022) ** 2) * seg ** 1.5
    spoke = np.exp(-(((TH - 0.2) * 8 / TAU + 0.5) % 1.0 - 0.5) ** 2 / 0.0012) * smoothstep(0.55, 0.80, R) * smoothstep(0.90, 0.84, R)
    core = clip01(arc + 0.7 * spoke)
    glow = blur(core.astype(F), W * 0.012) * 1.4
    rgb = _mix(LIME, LIMEW, clip01(core * 1.2))
    a = clip01(np.maximum(core, glow * 0.6)) * smoothstep(0.99, 0.95, R)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-AURA round 3 crown halo: a thin gold ring of light (r 0.80) with 12 small outward leaf ticks "
        "and a thin dark outer line, soft inner glow, empty centre. FacingCamera behind the head, LE 1.", roblox=pe(None, None, (1, 1)))
def vc_halo_ring(seed=0, size=512, ss=2):
    W = size * ss
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    px = 2.0 / W
    rgb = np.zeros(X.shape + (3,), np.float32)
    a = np.zeros(X.shape, np.float32)
    dark = clip01(0.5 - (np.abs(R - 0.80) - 0.045) / (1.5 * px)) * 0.85
    rgb = _mix(rgb, _mix(INK, DEEP, 0.5), dark)
    a = np.maximum(a, dark)
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    for k in range(12):
        th = TAU * k / 12 + math.pi / 2
        u, s = leaf_field(X, Y, 0.80 * math.cos(th), 0.80 * math.sin(th), th, 0.16 if k % 3 == 0 else 0.10, 0.035, power=0.8)
        U, S, _ = _merge(U, S, u, s)
    tick = smoothstep(1.03, 0.96, U)
    tdark = clip01(blur(tick.astype(F), W * 0.006) * 2.5) * 0.85
    rgb = _mix(rgb, _mix(INK, DEEP, 0.5), tdark * (1 - dark))
    a = np.maximum(a, tdark)
    ring = clip01(0.5 - (np.abs(R - 0.80) - 0.018) / (1.5 * px))
    gold = np.maximum(ring, tick * smoothstep(0.9, 0.3, U))
    rgb = _mix(rgb, _mix(GOLD, GOLDW, clip01(ring)), gold)
    a = np.maximum(a, gold)
    inner = np.exp(-((R - 0.74) / 0.06) ** 2) * 0.35 * (R < 0.80)
    rgb = np.where((inner > a)[..., None], GOLD * np.ones_like(rgb), rgb)
    a = np.maximum(a, inner)
    return _finish(rgb, a, size, size)


@recipe("strip", axis="v", use="DEMO-AURA round 3 trail strip, 256 x 1024, flows DOWN the image (top = the head of a "
        "Trail): lime-white vine core, emerald body, small leaf flecks on the edges, tapering to nothing at the bottom.",
        roblox={"class": "Trail", "TextureMode": "Stretch"})
def vc_vinetrail_v(seed=0, w=256, h=1024, ss=2):
    Wp, Hp = w * ss, h * ss
    xs = ((np.arange(Wp, dtype=F) + 0.5) / Wp) * 2 - 1           # -1..1 across the width
    ys = (np.arange(Hp, dtype=F) + 0.5) / Hp                     # 0 head .. 1 tail
    X, T = np.meshgrid(xs, ys)
    taper = (1 - T) ** 0.8
    xc = 0.10 * np.sin(T * TAU * 2.2)
    d = np.abs(X - xc)
    core = clip01(1 - d / (0.10 * taper + 0.02)) ** 1.5
    body = clip01(1 - d / (0.42 * taper + 0.03))
    rgb = _mix(EMER, LIME, clip01(body * 1.3))
    rgb = _mix(rgb, LIMEW, core)
    a = clip01(body * 1.6) * (0.55 + 0.45 * (1 - T)) * smoothstep(0.0, 0.03, T)
    # leaf flecks: small leaves on alternate sides, pointing back along the trail
    rng = np.random.default_rng(seed + 31)
    Xa = X * (Wp / Hp) * 4.0    # make the leaf drawing isotropic in pixel space
    Ya = (1 - T) * 4.0
    U = np.full(X.shape, 1e9, np.float32)
    S = np.zeros(X.shape, np.float32)
    for i in range(9):
        tt = 0.08 + i * 0.095 + rng.uniform(-0.02, 0.02)
        side = 1 if i % 2 == 0 else -1
        x0 = (float(0.10 * math.sin(tt * TAU * 2.2)) + side * 0.20 * (1 - tt) ** 0.8) * (Wp / Hp) * 4.0
        y0 = (1 - tt) * 4.0
        u, s = leaf_field(Xa, Ya, x0, y0, -math.pi / 2 + side * 0.9, 0.17 * (1 - 0.6 * tt), 0.06 * (1 - 0.5 * tt), power=0.75)
        U, S, _ = _merge(U, S, u, s)
    lrgb, la = leaf_colour(U, S, veins=False, rim=0.0)
    rgb = _mix(rgb, lrgb, la)
    a = np.maximum(a, la * (1 - 0.6 * T))
    out = _rgba(rgb, a)
    return bleed(resolve(out, w, h))


def _crownamber_parts(w, h, ss, seed):
    rgb, a, m, w, h = _crownleaf_parts(w, h, ss, seed)
    # recolour by value: keep the drawing's light structure, map it onto the autumn ladder
    lum = rgb[..., 0] * 0.3 + rgb[..., 1] * 0.59 + rgb[..., 2] * 0.11
    t = clip01(lum / 0.95)
    lad = _mix(AUT["ink"], AUT["edge"], smoothstep(0.0, 0.25, t))
    lad = _mix(lad, AUT["body"], smoothstep(0.2, 0.5, t))
    lad = _mix(lad, AUT["mid"], smoothstep(0.45, 0.8, t))
    lad = _mix(lad, AUT["core"], smoothstep(0.8, 1.0, t))
    return lad, a, m * 0.8, w, h


@recipe("strip", axis="u", use="DEMO-AURA round 3 crown in the autumn palette (the last 3 s): same drawing as "
        "vc_crownleaf_strip, recoloured by value. ring_band + Kit.surface.", roblox={"class": "SurfaceAppearance"})
def vc_crownamber_strip(seed=0, w=1024, h=192, ss=2):
    rgb, a, _, w, h = _crownamber_parts(w, h, ss, seed)
    return _finish(rgb, a, w, h)


@recipe("strip", axis="u", use="DEMO-AURA round 3 emissive mask for vc_crownamber_strip.", roblox={"class": "SurfaceAppearance.Emissive"})
def vc_crownamber_mask(seed=0, w=1024, h=192, ss=2):
    _, a, m, w, h = _crownamber_parts(w, h, ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), w, h)


ALL3 = ["vc_tongue_4x4", "vc_tongue_m_4x4", "vc_core_4x4", "vc_pollen_4x4", "vc_seal_inner", "vc_seal_inner_mask",
        "vc_seal_ring", "vc_vein_pulse", "vc_halo_ring", "vc_vinetrail_v", "vc_crownamber_strip", "vc_crownamber_mask"]


# ======================================================================================================================
# build: python -m vfxtex.recipes.demo_aura [names...]   (run from skill/scripts/texgen)
#        python -m vfxtex.recipes.demo_aura round3          (the round-3 set only)
# ======================================================================================================================
ALL = ["vc_leafwisp_4x4", "vc_sigil", "vc_sigil_mask", "vc_sigil_shade", "vc_vine_strip", "vc_vine_mask",
       "vc_crown_strip", "vc_crown_mask", "vc_leafmote_4x4", "vc_snap_ring",
       "vc_mantle_4x4", "vc_seal", "vc_seal_mask", "vc_seal_shade", "vc_crownleaf_strip", "vc_crownleaf_mask",
       "vc_autumnleaf_4x4"]


def _main(argv):
    import os
    import sys
    from PIL import Image
    from ..core import save_png, to_u8
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.normpath(os.path.join(here, "..", "..", "..", "..", "assets", "textures", "demo_aura"))
    os.makedirs(out, exist_ok=True)
    names = argv or ALL + ALL3
    if names == ["round3"]:
        names = ALL3
    tiles = []
    for n in names:
        img = globals()[n](seed=11)
        save_png(os.path.join(out, n + ".png"), img)
        rgb, a = img[..., :3], img[..., 3:4]
        rows = []
        for bg in ((0.0, 0.0, 0.0), (0.45, 0.45, 0.45), (0.55, 0.75, 0.95)):
            b = np.zeros_like(rgb)
            b[...] = bg
            rows.append(b * (1 - a) + rgb * a)
        tile = np.concatenate(rows, axis=1)
        h = 256
        wd = int(tile.shape[1] * h / tile.shape[0])
        if wd > 1536:
            wd = 1536
            h = int(tile.shape[0] * wd / tile.shape[1])
        t8 = Image.fromarray(to_u8(tile)).resize((wd, h))
        tiles.append((n, t8))
        print(n, img.shape, "alpha mean %.3f" % float(a.mean()))
    W = max(t.size[0] for _, t in tiles)
    H = sum(t.size[1] + 4 for _, t in tiles)
    sheet = Image.new("RGB", (W, H), (30, 30, 30))
    y = 0
    for _, t in tiles:
        sheet.paste(t, (0, y))
        y += t.size[1] + 4
    sheet.save(os.path.join(out, "_preview.jpg" if not argv else "_preview_part.jpg"), quality=88)


if __name__ == "__main__":
    import sys
    _main(sys.argv[1:])
