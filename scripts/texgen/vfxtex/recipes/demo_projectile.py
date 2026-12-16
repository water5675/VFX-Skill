"""DEMO-PROJECTILE ("Glacier Lance") textures: a rooting ice skill shot.

The motif is the six-fold frost dendrite (a hoar-frost fern): it is what the lance "plants" in the ground when it roots
a character, so the floor mark names the effect (a frozen area with a hard edge), not a generic blue ring.

    gl_frost_patch        the root area, 7 studs radius on disc_planar (image edge = disc edge).  Opaque deep-navy
                          body (holds on a white floor), six frost ferns from the centre, a crisp pale rim at the
                          gameplay edge (R 0.955) with short inward ticks, faint crystal grain.  Coloured: tint white.
    gl_frost_patch_mask   emissive mask for it (rim and fern spines glow, body black).
    gl_frost_patch_shade  soft dark skirt under the patch (tint near-black, ZIndex under it), stops at the rim.
    gl_crack_star         wall / floor shatter: jagged radial cracks from a frosted pit, short frost ferns along the
                          cracks, a dark navy body under every line.  Coloured: tint white.
    gl_crack_star_mask    emissive mask for it.

Palette (our own, not the ICESHOT keys): ink navy -> deep -> glacier blue -> pale ice -> blue-white.  No white keys.
No reference image is read; everything is drawn from code.

Build (from skill/scripts/texgen):  python -m vfxtex.recipes.demo_projectile  [names...]
Writes skill/assets/textures/demo_projectile/<name>.png and _preview.jpg (each texture on black, grey and sky).
"""
from __future__ import annotations

import math

import numpy as np

from ..core import F, clip01, smoothstep, fbm2, n01, coords, blur, resolve, bleed, worley
from . import recipe

TAU = 2 * math.pi

INK = np.array([0.03, 0.05, 0.13], np.float32)     # ink navy     #080d21
DEEP = np.array([0.08, 0.15, 0.34], np.float32)    # deep         #142657
BODY = np.array([0.24, 0.52, 0.92], np.float32)    # glacier blue #3d85eb
PALE = np.array([0.66, 0.85, 1.00], np.float32)    # pale ice     #a8d9ff
BW = np.array([0.90, 0.97, 1.00], np.float32)      # blue-white   #e6f7ff


def _mix(c0, c1, t):
    t = np.asarray(t, np.float32)[..., None]
    return c0 * (1 - t) + c1 * t


def _rgba(rgb, a):
    return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)


def _finish(rgb, a, w, h):
    return bleed(resolve(_rgba(rgb, a), w, h))


def _seg(X, Y, ax, ay, bx, by):
    """Distance to a segment and the fraction along it."""
    pax, pay = X - ax, Y - ay
    bax, bay = bx - ax, by - ay
    h = np.clip((pax * bax + pay * bay) / (bax * bax + bay * bay + 1e-12), 0, 1)
    return np.sqrt((pax - bax * h) ** 2 + (pay - bay * h) ** 2), h


def _fern(X, Y, x0, y0, ang, L, half0, branches=7, blen=0.34, bang=math.radians(58), rng=None):
    """A frost fern: a tapering spine from (x0, y0) along ang, length L, with paired side branches that shorten
    toward the tip.  Returns a signed-ish 'cover' (0..1, antialiased by the caller) as a distance minus half width."""
    c, s = math.cos(ang), math.sin(ang)
    bx, by = x0 + c * L, y0 + s * L
    d, h = _seg(X, Y, x0, y0, bx, by)
    D = d - half0 * (1 - 0.75 * h)
    for i in range(branches):
        f = (i + 1) / (branches + 1)
        px, py = x0 + c * L * f, y0 + s * L * f
        bl = L * blen * (1 - f) ** 0.8 * (rng.uniform(0.8, 1.15) if rng is not None else 1.0)
        for side in (-1, 1):
            a2 = ang + side * bang
            ex, ey = px + math.cos(a2) * bl, py + math.sin(a2) * bl
            d2, h2 = _seg(X, Y, px, py, ex, ey)
            D = np.minimum(D, d2 - half0 * 0.55 * (1 - 0.8 * h2) * (1 - 0.5 * f))
    return D


def _line(D, px, soft=1.5):
    return clip01(0.5 - D / (soft * px))


# ======================================================================================================================
# 1. frost patch (root area)
# ======================================================================================================================
def _patch_parts(W, seed):
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    px = 2.0 / W
    rng = np.random.default_rng(seed + 3)
    RIM = 0.955
    # 1. opaque dark body inside the gameplay edge, a touch lighter toward the centre (ice depth), crystal grain
    F1, F2, _ = worley(X * 7.0 + 30, Y * 7.0 + 30, seed=seed + 1)
    cell = smoothstep(0.0, 0.10, F2 - F1)                      # 0 on cell borders
    grain = n01(fbm2(X * 6, Y * 6, 4, seed=seed + 2), 1.1)
    rgb = _mix(INK, DEEP, 0.55 + 0.35 * grain * smoothstep(0.95, 0.2, R))
    rgb = _mix(rgb, BODY, 0.22 * (1 - cell) * smoothstep(0.92, 0.3, R))   # faint crystal facets
    body = smoothstep(RIM + 0.004, RIM - 0.004, R)
    a = body * 0.90
    mask = (1 - cell) * 0.10 * body
    # 2. six frost ferns from the centre to near the rim, and six shorter ones between them
    D = np.full(X.shape, 1e9, np.float32)
    for k in range(6):
        th = TAU * k / 6 + 0.26
        D = np.minimum(D, _fern(X, Y, 0.0, 0.0, th, 0.80, 0.020, branches=8, blen=0.30, rng=rng))
        th2 = th + TAU / 12
        D = np.minimum(D, _fern(X, Y, 0.10 * math.cos(th2), 0.10 * math.sin(th2), th2, 0.44, 0.013, branches=4,
                                blen=0.32, rng=rng))
    # 3. frost creeping in from the rim (short inward ferns, the edge "bites" inward)
    for k in range(18):
        th = TAU * (k + 0.5) / 18 + 0.26 + rng.uniform(-0.04, 0.04)
        r0 = RIM - 0.01
        D = np.minimum(D, _fern(X, Y, r0 * math.cos(th), r0 * math.sin(th), th + math.pi + rng.uniform(-0.2, 0.2),
                                rng.uniform(0.12, 0.20), 0.009, branches=3, blen=0.45, rng=rng))
    fern = _line(D, px) * body
    glow = clip01(0.5 - (D - 0.022) / (10 * px)) * 0.55 * body
    rgb = _mix(rgb, BODY, glow)
    rgb = _mix(rgb, PALE, fern)
    rgb = _mix(rgb, BW, fern * (1 - smoothstep(0.0, 0.35, R)) * 0.7)
    mask = np.maximum(mask, fern * (0.55 + 0.45 * smoothstep(0.7, 0.1, R)) + glow * 0.3)
    # 4. the gameplay edge: a crisp pale double rim (outer bright, inner thin), nothing outside but a short frost fuzz
    rim = _line(np.abs(R - RIM) - 0.010, px)
    rim2 = _line(np.abs(R - (RIM - 0.035)) - 0.004, px)
    rgb = _mix(rgb, BW, rim)
    rgb = _mix(rgb, PALE, rim2 * (1 - rim))
    a = np.maximum(a, np.maximum(rim, rim2))
    mask = np.maximum(mask, np.maximum(rim, rim2 * 0.7))
    # a tight frost fuzz just outside the rim (crystals on the edge, at most 2 % of the radius)
    fuzz = clip01(0.5 - (R - RIM) / (0.018)) * smoothstep(RIM - 0.002, RIM + 0.004, R)
    fz = n01(fbm2(np.cos(TH) * 18, np.sin(TH) * 18, 3, seed=seed + 9), 1.6)
    fuzz = fuzz * (0.35 + 0.65 * fz) * 0.7
    rgb = _mix(rgb, PALE, fuzz * (1 - a))
    a = np.maximum(a, fuzz)
    a = a * smoothstep(0.999, 0.985, R)
    return rgb, a, mask, body


@recipe("single", use="DEMO-PROJECTILE root area: opaque deep-navy ice disc with six frost ferns from the centre, frost "
        "creeping in from the edge and a crisp pale double rim at R 0.955 (the 7-stud gameplay edge on disc_planar "
        "Scale 7.33). Coloured; tint white, Emissive with gl_frost_patch_mask.", roblox={"class": "Decal"})
def gl_frost_patch(seed=0, size=1024, ss=2):
    rgb, a, _, _ = _patch_parts(size * ss, seed)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-PROJECTILE emissive mask for gl_frost_patch (rim and fern spines bright, body dark).",
        roblox={"class": "Decal.EmissiveMaskContent"})
def gl_frost_patch_mask(seed=0, size=1024, ss=2):
    _, a, m, _ = _patch_parts(size * ss, seed)
    return _finish(np.repeat(clip01(m)[..., None], 3, axis=2), np.ones_like(a), size, size)


@recipe("single", use="DEMO-PROJECTILE soft dark skirt under gl_frost_patch: the body blurred inward, it never passes "
        "the rim (tint near-black, ZIndex under the patch).", roblox={"class": "Decal"})
def gl_frost_patch_shade(seed=0, size=512, ss=2):
    W = size * ss
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    a = smoothstep(0.96, 0.80, R) * 0.85
    return _finish(np.ones(a.shape + (3,), np.float32), a, size, size)


# ======================================================================================================================
# 2. crack star (wall / floor shatter)
# ======================================================================================================================
def _crack_parts(W, seed):
    X, Y = coords(W)
    R = np.sqrt(X * X + Y * Y)
    px = 2.0 / W
    rng = np.random.default_rng(seed + 21)
    D = np.full(X.shape, 1e9, np.float32)
    # main cracks: 9 jagged polylines from the pit, each forking once
    n = 9
    for k in range(n):
        th = TAU * k / n + rng.uniform(-0.18, 0.18)
        x, y = 0.0, 0.0
        L = rng.uniform(0.70, 0.92)
        steps = 6
        half = 0.012
        for i in range(steps):
            seg_len = L / steps * rng.uniform(0.8, 1.2)
            th_i = th + rng.uniform(-0.35, 0.35)
            nx, ny = x + math.cos(th_i) * seg_len, y + math.sin(th_i) * seg_len
            d, h = _seg(X, Y, x, y, nx, ny)
            w = half * (1 - (i + h) / steps * 0.8)
            D = np.minimum(D, d - w)
            if i == 2:
                # a fork
                fa = th_i + rng.choice([-1, 1]) * rng.uniform(0.45, 0.8)
                fl = L * rng.uniform(0.25, 0.38)
                fx, fy = nx + math.cos(fa) * fl, ny + math.sin(fa) * fl
                d2, h2 = _seg(X, Y, nx, ny, fx, fy)
                D = np.minimum(D, d2 - half * 0.5 * (1 - h2 * 0.8))
            x, y = nx, ny
    # a broken ring of short cross cracks (the impact's stress ring)
    for k in range(14):
        th = TAU * k / 14 + rng.uniform(-0.1, 0.1)
        r = rng.uniform(0.30, 0.40)
        a0, a1 = th - 0.13, th + 0.13
        d, h = _seg(X, Y, r * math.cos(a0), r * math.sin(a0), r * 1.04 * math.cos(a1), r * 1.04 * math.sin(a1))
        D = np.minimum(D, d - 0.005)
    lines = _line(D, px)
    # the dark navy body under every line (dilated), plus a dark pit
    under = clip01(blur(lines, W * 0.010) * 3.0) * 0.85
    pit = smoothstep(0.24, 0.10, R)
    body = np.maximum(under, pit * 0.95)
    rgb = _mix(DEEP, INK, smoothstep(0.0, 0.6, R) * 0.6) * np.ones(X.shape + (3,), np.float32)
    a = body
    # frost in the pit: a pale crystal rosette (small fern star)
    Df = np.full(X.shape, 1e9, np.float32)
    for k in range(6):
        Df = np.minimum(Df, _fern(X, Y, 0, 0, TAU * k / 6 + 0.4, 0.20, 0.012, branches=3, blen=0.4, rng=rng))
    frost = _line(Df, px)
    glow = clip01(blur(lines, W * 0.004) * 1.5) * 0.6
    rgb = _mix(rgb, BODY, glow)
    rgb = _mix(rgb, PALE, lines)
    rgb = _mix(rgb, BW, lines * smoothstep(0.5, 0.0, R) * 0.6)
    rgb = _mix(rgb, BW, frost)
    a = np.maximum(a, np.maximum(lines, frost))
    mask = np.maximum(lines * (0.5 + 0.5 * smoothstep(0.7, 0.0, R)), frost) + glow * 0.3
    a = a * smoothstep(0.99, 0.94, R)
    return rgb, a, clip01(mask)


@recipe("single", use="DEMO-PROJECTILE wall / floor shatter: nine jagged forking cracks and a broken stress ring "
        "around a dark pit with a frost rosette; a navy body under every line. Coloured; disc_planar + Kit.decal, "
        "tint white, Emissive with gl_crack_star_mask.", roblox={"class": "Decal"})
def gl_crack_star(seed=0, size=1024, ss=2):
    rgb, a, _ = _crack_parts(size * ss, seed)
    return _finish(rgb, a, size, size)


@recipe("single", use="DEMO-PROJECTILE emissive mask for gl_crack_star.", roblox={"class": "Decal.EmissiveMaskContent"})
def gl_crack_star_mask(seed=0, size=1024, ss=2):
    _, a, m = _crack_parts(size * ss, seed)
    return _finish(np.repeat(m[..., None], 3, axis=2), np.ones_like(a), size, size)


# ======================================================================================================================
# 3. crystal strip (round 2): the surface of the kit's crystal meshes (crystal_spike / _shard / _lance / _cluster)
# ======================================================================================================================
# The meshes' UV layout (scripts/meshgen, "crystal strip layout"): U runs base -> tip along the image's X; V is cut
# into 6 equal bands, one per side facet, so a value per band is a value per FACE and a line on a band border is a
# bright EDGE.  The cluster stacks its 4 sub-crystals along V (24 bands): its texture is this strip tiled 4 times.
DEEPF = np.array([0.07, 0.24, 0.66], np.float32)   # the dark face: deep glacier blue, never navy-black (it is light)
FACE = (0.92, 0.22, 0.62, 0.10, 0.78, 0.40)        # value of the 6 faces: light next to dark all the way round


def _crystal_parts(W, H, seed, cracked, tiles=1):
    """Colour (H, W, 3) and emissive mask (H, W) of the crystal strip.  W along U (base -> tip), H along V."""
    u = (np.arange(W, dtype=np.float32) + 0.5) / W
    v = (np.arange(H, dtype=np.float32) + 0.5) / H
    U, V = np.meshgrid(u, v)
    T = V * tiles                                   # 0..tiles
    tile = np.floor(T)
    Bf = (T - tile) * 6.0                           # 0..6 inside a tile
    band = np.clip(np.floor(Bf), 0, 5).astype(np.int32)
    inband = Bf - band                              # 0..1 across a face
    band_px = H / (tiles * 6.0)
    edge_d = np.minimum(inband, 1 - inband) * band_px          # pixels to the nearest edge
    px = W / 1024.0                                 # supersample factor (1 at 1024 wide)
    # 1. a value per face, rotated per tile so the four crystals of a cluster differ
    face = np.zeros_like(U)
    for t in range(tiles):
        for k in range(6):
            sel = (tile == t) & (band == k)
            face[sel] = FACE[(k + 2 * t) % 6]
    # 2. depth: darker in the middle of the length, lighter at the frosted base and toward the tip
    f = face * (0.70 + 0.30 * smoothstep(0.55, 1.0, U) + 0.18 * smoothstep(0.30, 0.0, U))
    # 3. light caught inside: long soft streaks along the length, a brighter core line off-centre in each face
    streak = n01(fbm2(U * 3.2 + 5, V * tiles * 34.0, 4, seed=seed + 31), 1.5)
    f = f + 0.22 * (streak - 0.45)
    core = np.exp(-((inband - 0.36) / 0.10) ** 2) * (0.5 + 0.5 * n01(fbm2(U * 5.0, tile * 7.7 + band * 1.3, 3, seed=seed + 33), 1.4))
    f = f + 0.20 * core * smoothstep(0.05, 0.3, U) * smoothstep(1.0, 0.75, U)
    # 4. cleavage planes: a few thin slanted lines, each inside one face (they never cross an edge)
    rng = np.random.default_rng(seed + 37)
    cleave = np.zeros_like(U)
    for t in range(tiles):
        for k in range(6):
            for _ in range(2):
                u0 = rng.uniform(0.12, 0.85)
                slope = rng.uniform(-0.9, 0.9)       # U per face width
                sel = (tile == t) & (band == k)
                d = np.abs((U - u0) - slope * (inband - 0.5) * 0.10) * W
                cleave = np.maximum(cleave, np.where(sel, clip01(1.0 - d / (1.6 * px)), 0.0) * rng.uniform(0.35, 0.8))
    f = f + 0.30 * cleave
    # 5. frost at the base (where the stake meets the ground): dense pale crystals that thin out upward
    F1, F2, _ = worley(U * 90.0, V * tiles * 22.0, seed=seed + 41)
    grains = smoothstep(0.42, 0.10, F1)
    frost = clip01(smoothstep(0.26, 0.0, U) * (0.35 + 0.9 * grains) + smoothstep(0.07, 0.0, U))
    # 6. the tip: white-hot
    tip = smoothstep(0.86, 1.0, U)
    # 7. edges: a crisp bright line on every band border with a soft pale shoulder inside the face
    edge = clip01(1.0 - (edge_d - 1.2 * px) / (2.2 * px))
    shoulder = np.exp(-(edge_d / (7.0 * px)) ** 2) * 0.55
    # 8. cracks (the countdown state): jagged white lines that run up the crystal and fork, with a pale halo
    crack = np.zeros_like(U)
    halo = np.zeros_like(U)
    if cracked:
        yy = (np.arange(H, dtype=np.float32) + 0.5)[:, None]
        xx = (np.arange(W, dtype=np.float32) + 0.5)[None, :]
        for t in range(tiles):
            y0t, y1t = t * H / tiles, (t + 1) * H / tiles
            for c in range(4):
                x = rng.uniform(0.02, 0.10) * W
                y = y0t + rng.uniform(0.08, 0.92) * (y1t - y0t)
                top = rng.uniform(0.62, 0.95) * W
                while x < top:
                    step = rng.uniform(0.035, 0.075) * W
                    nx = x + step
                    ny = float(np.clip(y + rng.uniform(-0.55, 0.55) * band_px, y0t + 2 * px, y1t - 2 * px))
                    d, h = _seg(xx, yy, x, y, nx, ny)
                    wdt = (1.7 - 0.9 * (x / W)) * px
                    crack = np.maximum(crack, clip01(1.0 - (d - wdt) / (1.2 * px)))
                    halo = np.maximum(halo, np.exp(-(d / (6.0 * px)) ** 2))
                    if rng.uniform() < 0.45:
                        fx = nx + rng.uniform(0.02, 0.05) * W
                        fy = float(np.clip(ny + rng.choice([-1, 1]) * rng.uniform(0.4, 0.9) * band_px, y0t + 2 * px, y1t - 2 * px))
                        d2, _ = _seg(xx, yy, nx, ny, fx, fy)
                        crack = np.maximum(crack, clip01(1.0 - (d2 - 0.9 * px) / (1.2 * px)) * 0.85)
                        halo = np.maximum(halo, np.exp(-(d2 / (5.0 * px)) ** 2) * 0.8)
                    x, y = nx, ny
        f = f + 0.16                                 # the whole crystal whitens as it fails
    f = clip01(f)
    # colour: deep face -> glacier blue -> pale ice, then the white layers
    lo = _mix(DEEPF, BODY, clip01(f * 2.0))
    hi = _mix(BODY, PALE, clip01(f * 2.0 - 1.0))
    rgb = np.where((f < 0.5)[..., None], lo, hi)
    rgb = _mix(rgb, PALE, clip01(shoulder))
    rgb = _mix(rgb, BW, clip01(frost))
    rgb = _mix(rgb, BW, tip * 0.9)
    rgb = _mix(rgb, PALE, halo * 0.7)
    rgb = _mix(rgb, np.ones(3, np.float32), np.maximum(edge * 0.95, crack))
    # emissive mask: edges, cracks and the tip carry the light; faces glow a little by their value
    mask = 0.07 + 0.26 * f + 0.20 * shoulder + 0.45 * frost + 0.55 * tip + 0.35 * halo
    mask = np.maximum(mask, np.maximum(edge * 0.95, crack))
    if cracked:
        mask = mask + 0.10
    return rgb.astype(np.float32), clip01(mask).astype(np.float32)


def _crystal(seed, cracked, tiles, want_mask, size=1024, ss=2):
    W = size * ss
    H = (256 if tiles == 1 else 1024) * ss
    rgb, m = _crystal_parts(W, H, seed, cracked, tiles)
    if want_mask:
        rgb = np.repeat(m[..., None], 3, axis=2)
    return resolve(_rgba(rgb, np.ones(rgb.shape[:2], np.float32)), size, H // ss)


_CRYSTAL_USE = ("DEMO-PROJECTILE crystal surface for the kit's crystal meshes (Kit.surface; U = base -> tip along X, "
                "6 face bands along V): light and dark faces, a bright line on every edge, light caught inside, frost "
                "at the base, a white tip. Opaque. ")


@recipe("strip", use=_CRYSTAL_USE + "For crystal_spike, crystal_shard, crystal_lance.", roblox={"class": "SurfaceAppearance.ColorMap"})
def gl_crystal_strip(seed=0, size=1024, ss=2):
    return _crystal(seed, False, 1, False, size, ss)


@recipe("strip", use="DEMO-PROJECTILE emissive mask for gl_crystal_strip (edges, frost and tip bright, faces by value).",
        roblox={"class": "SurfaceAppearance.EmissiveMaskContent"})
def gl_crystal_strip_mask(seed=0, size=1024, ss=2):
    return _crystal(seed, False, 1, True, size, ss)


@recipe("strip", use=_CRYSTAL_USE + "The countdown state: white cracks run up the faces and fork, the whole crystal "
        "whitens. Swap it in on a twin mesh when the held state is about to break.", roblox={"class": "SurfaceAppearance.ColorMap"})
def gl_crystal_cracked(seed=0, size=1024, ss=2):
    return _crystal(seed, True, 1, False, size, ss)


@recipe("strip", use="DEMO-PROJECTILE emissive mask for gl_crystal_cracked.", roblox={"class": "SurfaceAppearance.EmissiveMaskContent"})
def gl_crystal_cracked_mask(seed=0, size=1024, ss=2):
    return _crystal(seed, True, 1, True, size, ss)


@recipe("single", use=_CRYSTAL_USE + "Tiled 4 times along V for crystal_cluster (its 4 sub-crystals stack along V).",
        roblox={"class": "SurfaceAppearance.ColorMap"})
def gl_crystal_x4(seed=0, size=1024, ss=2):
    return _crystal(seed, False, 4, False, size, ss)


@recipe("single", use="DEMO-PROJECTILE emissive mask for gl_crystal_x4.", roblox={"class": "SurfaceAppearance.EmissiveMaskContent"})
def gl_crystal_x4_mask(seed=0, size=1024, ss=2):
    return _crystal(seed, False, 4, True, size, ss)


@recipe("single", use=_CRYSTAL_USE + "Cracked state, tiled 4 times along V for crystal_cluster.",
        roblox={"class": "SurfaceAppearance.ColorMap"})
def gl_crystal_cracked_x4(seed=0, size=1024, ss=2):
    return _crystal(seed, True, 4, False, size, ss)


@recipe("single", use="DEMO-PROJECTILE emissive mask for gl_crystal_cracked_x4.", roblox={"class": "SurfaceAppearance.EmissiveMaskContent"})
def gl_crystal_cracked_x4_mask(seed=0, size=1024, ss=2):
    return _crystal(seed, True, 4, True, size, ss)


# ======================================================================================================================
# build: python -m vfxtex.recipes.demo_projectile [names...]   (run from skill/scripts/texgen)
# ======================================================================================================================
ALL = ["gl_frost_patch", "gl_frost_patch_mask", "gl_frost_patch_shade", "gl_crack_star", "gl_crack_star_mask",
       "gl_crystal_strip", "gl_crystal_strip_mask", "gl_crystal_cracked", "gl_crystal_cracked_mask",
       "gl_crystal_x4", "gl_crystal_x4_mask", "gl_crystal_cracked_x4", "gl_crystal_cracked_x4_mask"]


def _main(argv):
    import os
    from PIL import Image
    from ..core import save_png, to_u8
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.normpath(os.path.join(here, "..", "..", "..", "..", "assets", "textures", "demo_projectile"))
    os.makedirs(out, exist_ok=True)
    names = argv or ALL
    tiles = []
    for n in names:
        img = globals()[n](seed=5)
        save_png(os.path.join(out, n + ".png"), img)
        rgb, a = img[..., :3], img[..., 3:4]
        rows = []
        for bg in ((0.0, 0.0, 0.0), (0.45, 0.45, 0.45), (0.92, 0.92, 0.92)):
            b = np.zeros_like(rgb)
            b[...] = bg
            rows.append(b * (1 - a) + rgb * a)
        tile = np.concatenate(rows, axis=1)
        h = 360
        wd = int(tile.shape[1] * h / tile.shape[0])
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
