"""DEMO-ORB ("Tidal Core") textures: a charge objective that fills like a tide.

The motif is the tide inside a glass core: liquid light that rises in the shell as players channel into it, a whirlpool
on the floor that draws the arena's energy in, and solid gyro rings with lit inlays that lock on one by one.  Nothing
here is taken from the reference ORB (no sigil, no compass ring, no grid funnel, no horizontal glare).

    to_tide          sphere / dome surface (U around, V rim -> pole), opaque: navy liquid with wave crests running
                     around it, a caustic web and a foam band at the waterline (V = 0).  Coloured; tint white.
    to_tide_mask     emissive mask for it (crests, foam and caustic web glow; the navy body does not).
    to_shell         outer glass shell (sphere, U around, V pole -> pole), transparent: thin tidal current lines
                     with beads, three faint meridian ribs, nothing near the poles.  White; tint cyan.
    to_veil          counter-turning veil (sphere), transparent: two broad helical current bands with a bright
                     leading edge, broken by noise.  White; tint deep blue.
    to_ring          gyro ring inlay strip (ring_band / ring_flat, U around): a lit channel with beads and notches,
                     two thin rim lines; transparent elsewhere so the part's own navy shows (AlphaMode Overlay).
    to_pool          floor whirlpool (disc_planar decal): log-spiral arms that wind in, broken ripple rings, a
                     caustic web; fades to nothing at the edge.  White; tint cyan.
    to_pool_shade    soft navy skirt under the whirlpool (dark partner on a light floor).
    to_ripple        one ripple crest for floor particles that shrink inward: a crisp inner crest with a soft wake
                     outside it, broken into arcs.
    to_stream_v      intake stream for Beams (256 x 1024, flows down the image, tiles along V): a narrow core with
                     travelling beads and side filaments.
    to_arc_v         crawling arc for Beams (256 x 1024, tiles along V): a jagged bolt with a hot core, a soft glow
                     and short forks.
    to_core_4x4      white-hot core, looping 4x4 flipbook: a hard white heart, a churning cyan corona of short
                     filaments, no spikes and no glare streak.

Palette (our own): ink #050a1f -> navy #0b1c4f -> deep #1745b0 -> cyan #3fe0ff -> ice #c4f7ff -> white.
Orange #ff8a2a is a tint on to_ring and on library sparks, never baked.

Build (from skill/scripts/texgen):  python -m vfxtex.recipes.demo_orb  [names...]
Writes skill/assets/textures/demo_orb/<name>.png and _preview.jpg.
"""
from __future__ import annotations

import math

import numpy as np

from ..core import F, clip01, smoothstep, fbm2, fbm3, n01, coords, blur, resolve, bleed, worley
from ..flipbook import build_sheet
from . import recipe

TAU = 2 * math.pi

INK = np.array([0.020, 0.040, 0.120], np.float32)
NAVY = np.array([0.045, 0.110, 0.310], np.float32)
DEEP = np.array([0.090, 0.270, 0.690], np.float32)
CYAN = np.array([0.250, 0.880, 1.000], np.float32)
ICE = np.array([0.770, 0.970, 1.000], np.float32)
WHITE = np.array([1.0, 1.0, 1.0], np.float32)


def _mix(c0, c1, t):
    t = np.asarray(t, np.float32)[..., None]
    return c0 * (1 - t) + c1 * t


def _rgba(rgb, a):
    return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)


def _finish(rgb, a, w, h):
    return bleed(resolve(_rgba(rgb, a), w, h))


def _grey(lum, a, w, h):
    lum = clip01(lum)
    return _finish(np.repeat(lum[..., None], 3, axis=2), a, w, h)


def _uv(W, H):
    """u in [0, 1) across the width (periodic), v in [0, 1] down the height (row 0 = v 0)."""
    u = (np.arange(W, dtype=F) + 0.5) / W
    v = (np.arange(H, dtype=F) + 0.5) / H
    return np.meshgrid(u, v)


def _line(d, w, px, soft=1.2):
    """Antialiased line of half width w (in the same units as d) given the pixel size px."""
    return clip01(0.5 - (np.abs(d) - w) / (soft * px))


# ======================================================================================================================
# 1. tide (the liquid light inside the shell)
# ======================================================================================================================
def _tide_parts(W, H, seed):
    U, V = _uv(W, H)
    px = 1.0 / H
    P = 6  # noise periods around
    # body: navy at the waterline, deeper toward the pole, slow large swirls of deep blue inside
    sw = n01(fbm2(U * P, V * 3.0, 4, px=P, seed=seed + 1), 1.4)
    rgb = _mix(NAVY, INK, smoothstep(0.1, 1.0, V) * 0.55)
    rgb = _mix(rgb, DEEP, sw * 0.55 * (1 - 0.5 * V))
    mask = np.zeros_like(U)
    # wave crests: sinuous bands running around, denser and brighter near the waterline (V = 0)
    crest = np.zeros_like(U)
    rng = np.random.default_rng(seed + 2)
    nb = 13
    for k in range(nb):
        v0 = 0.05 + 0.88 * (k / (nb - 1)) ** 1.35
        m = int(rng.integers(2, 5))
        ph = rng.uniform(0, TAU)
        amp = 0.018 + 0.02 * rng.uniform()
        wob = fbm2(U * 4 + k * 3.1, np.full_like(U, k * 0.7), 3, px=4, seed=seed + 10 + k) * 0.015
        yk = v0 + amp * np.sin(TAU * m * U + ph) + wob
        w = (0.0045 + 0.0035 * (1 - v0)) * (0.65 + 0.35 * n01(fbm2(U * 8, np.full_like(U, k), 2, px=8, seed=seed + 40 + k)))
        # broken: each crest breaks where a low-frequency noise dips (spray gaps)
        gate = smoothstep(-0.25, 0.05, fbm2(U * 5 + k * 1.7, np.full_like(U, k * 2.3), 2, px=5, seed=seed + 70 + k))
        c = _line(V - yk, w, px) * gate * (1.0 - 0.55 * v0)
        crest = np.maximum(crest, c)
    # caustic web (periodic worley on the cylinder)
    nx = 30
    wu, wv = U * nx + 0.25 * fbm2(U * 6, V * 6, 2, px=6, seed=seed + 6), V * nx * H / W * 2.0 + 3.0
    F1, F2, _ = worley(wu, wv, nx=nx, seed=seed + 5)
    web = clip01(1.0 - (F2 - F1) / 0.16) ** 3 * (0.15 + 0.55 * sw) * (1 - 0.6 * V)
    # foam band at the waterline (V 0 .. 0.06), torn by noise
    fn = n01(fbm2(U * 16, V * 20, 3, px=16, seed=seed + 8), 1.6)
    foam = smoothstep(0.075, 0.0, V) * clip01(fn * 1.6 - 0.25)
    glowc = blur(crest, H * 0.006, wrap_x=True)
    rgb = _mix(rgb, DEEP * 1.25, clip01(glowc * 1.8) * 0.8)
    rgb = _mix(rgb, CYAN, clip01(web * 0.9))
    rgb = _mix(rgb, CYAN, crest)
    rgb = _mix(rgb, ICE, crest * smoothstep(0.5, 0.05, V) * 0.7)
    rgb = _mix(rgb, ICE, foam)
    rgb = _mix(rgb, WHITE, foam * fn * 0.6)
    mask = np.maximum.reduce([crest * (0.75 + 0.25 * (1 - V)), web * 0.55, foam, clip01(glowc * 1.5) * 0.25])
    a = np.ones_like(U)
    return rgb, a, clip01(mask)


@recipe("strip", axis="u", use="DEMO-ORB tide: opaque navy liquid with wave crests running around, a caustic web and a "
        "foam band at V 0 (the waterline). sphere / dome Kit.surface, AlphaMode Overlay, Emissive with to_tide_mask.",
        roblox={"class": "SurfaceAppearance.ColorMap"})
def to_tide(seed=0, size=1024, ss=2):
    W, H = size * ss, size * ss // 2
    rgb, a, _ = _tide_parts(W, H, seed)
    return _finish(rgb, a, size, size // 2)


@recipe("strip", axis="u", use="DEMO-ORB emissive mask for to_tide.", roblox={"class": "SurfaceAppearance.EmissiveMask"})
def to_tide_mask(seed=0, size=1024, ss=2):
    W, H = size * ss, size * ss // 2
    _, a, m = _tide_parts(W, H, seed)
    return _grey(m, a, size, size // 2)


# ======================================================================================================================
# 2. glass shell and counter-turning veil (sphere: U around, V pole -> pole)
# ======================================================================================================================
@recipe("strip", axis="u", use="DEMO-ORB outer glass shell on sphere (Kit.surface, transparent): thin wavy current "
        "lines with beads, three faint meridian ribs, empty near both poles. White; tint cyan, Emissive 2-4.",
        roblox={"class": "SurfaceAppearance.ColorMap"})
def to_shell(seed=0, size=1024, ss=2):
    W, H = size * ss, size * ss // 2
    U, V = _uv(W, H)
    px = 1.0 / H
    rng = np.random.default_rng(seed + 11)
    lines = np.zeros_like(U)
    beads = np.zeros_like(U)
    lat = [0.27, 0.36, 0.44, 0.52, 0.60, 0.68, 0.76]
    for k, v0 in enumerate(lat):
        m = int(rng.integers(2, 4))
        ph = rng.uniform(0, TAU)
        amp = 0.012 + 0.012 * rng.uniform()
        yk = v0 + amp * np.sin(TAU * m * U + ph) + 0.006 * np.sin(TAU * (m + 3) * U + 2 * ph)
        gate = smoothstep(-0.35, -0.05, fbm2(U * 6 + k * 2.1, np.full_like(U, k * 1.9), 2, px=6, seed=seed + 20 + k))
        lines = np.maximum(lines, _line(V - yk, 0.0022, px) * gate * (0.55 + 0.45 * math.sin(math.pi * (v0 - 0.2) / 0.6)))
        # beads: small bright dots every 1/8 turn along every other line
        if k % 2 == 0:
            nb = 8 + 2 * k
            phase = rng.uniform()
            du = (np.mod(U * nb + phase, 1.0) - 0.5) / nb
            d = np.sqrt((du * W / H) ** 2 + (V - yk) ** 2)
            beads = np.maximum(beads, clip01(0.5 - (d - 0.006) / (1.2 * px)) * gate)
    # three meridian ribs, dashed
    ribs = np.zeros_like(U)
    for k in range(3):
        u0 = k / 3 + 0.08
        du = (np.mod(U - u0 + 0.5, 1.0) - 0.5) * W / H
        dash = smoothstep(0.2, 0.35, np.abs(np.sin(V * TAU * 9)))
        ribs = np.maximum(ribs, _line(du, 0.0016, px) * dash * 0.45)
    pole = smoothstep(0.12, 0.26, V) * smoothstep(0.88, 0.74, V)
    a = np.maximum.reduce([lines, beads, ribs]) * pole
    glow = blur(np.maximum(lines, beads), H * 0.004, wrap_x=True) * 0.35 * pole
    a = np.maximum(a, glow)
    lum = 0.75 + 0.25 * np.maximum(lines, beads)
    return _grey(lum, a, size, size // 2)


@recipe("strip", axis="u", use="DEMO-ORB counter-turning veil on sphere (Kit.surface, transparent): two broad helical "
        "current bands with a bright leading edge, broken by noise. White; tint deep blue / cyan, Emissive 1-2.",
        roblox={"class": "SurfaceAppearance.ColorMap"})
def to_veil(seed=0, size=1024, ss=2):
    W, H = size * ss, size * ss // 2
    U, V = _uv(W, H)
    px = 1.0 / H
    # helical current threads: three bundles of two thin lines that wind against the shell's latitude lines
    s = np.mod(3 * (U - 0.9 * V) + 0.12 * fbm2(U * 4, V * 4, 3, px=4, seed=seed + 3), 1.0)
    pxs = math.sqrt((3.0 / W) ** 2 + (2.7 / H) ** 2)  # one pixel in s units
    d1 = np.minimum(s, 1 - s)
    s2 = np.mod(s - 0.07, 1.0)
    d2 = np.minimum(s2, 1 - s2)
    # v3: 2.6 / 1.6 px threads vanished on the 3.6-stud sphere at 12 studs (d4_edit_mid_close): about twice as wide
    edge = np.maximum(_line(d1, 5.5 * pxs, pxs), _line(d2, 3.2 * pxs, pxs) * 0.65)
    body = smoothstep(0.0, 0.01, s) * smoothstep(0.07, 0.015, s) * 0.16
    brk = smoothstep(-0.3, 0.15, fbm2(U * 8, V * 6, 3, px=8, seed=seed + 4))
    pole = smoothstep(0.08, 0.26, V) * smoothstep(0.92, 0.74, V)
    a = np.maximum(edge * (0.35 + 0.65 * brk), body * brk) * pole
    a = np.maximum(a, blur(edge, H * 0.004, wrap_x=True) * 0.3 * pole)
    lum = 0.6 + 0.4 * edge
    return _grey(lum, a, size, size // 2)


# ======================================================================================================================
# 3. gyro ring inlay (ring_band: V bottom -> top; ring_flat: V inner -> outer; symmetric in V)
# ======================================================================================================================
@recipe("strip", axis="u", use="DEMO-ORB gyro ring inlay (ring_band / ring_flat, Kit.surface then AlphaMode Overlay on a "
        "navy part): a lit channel with beads every 1/16 turn, notches, two thin rim lines. White; tint cyan / orange, "
        "Emissive 3-5.", roblox={"class": "SurfaceAppearance.ColorMap"})
def to_ring(seed=0, size=1024, ss=2):
    a, lum = _ring_parts(size * ss, size * ss // 4)
    return _grey(lum / np.maximum(a, 1e-3), a, size, size // 4)


@recipe("strip", axis="u", use="DEMO-ORB emissive mask for to_ring: only the inlay glows (the colour map is white where "
        "transparent, so used as its own mask the whole band glowed).", roblox={"class": "SurfaceAppearance.EmissiveMask"})
def to_ring_mask(seed=0, size=1024, ss=2):
    a, lum = _ring_parts(size * ss, size * ss // 4)
    return _grey(lum, np.ones_like(a), size, size // 4)


def _ring_parts(W, H):
    U, V = _uv(W, H)
    pxv = 1.0 / H
    asp = W / H  # one u unit in v units
    dv = V - 0.5
    channel = _line(dv, 0.085, pxv)
    # channel broken into long dashes with rounded notches (so turning reads)
    nseg = 16
    su = np.mod(U * nseg, 1.0)
    gap = smoothstep(0.035, 0.06, np.minimum(su, 1 - su))
    channel = channel * gap
    core = _line(dv, 0.035, pxv) * gap
    # beads: a brighter diamond at the middle of every dash
    du = (su - 0.5) / nseg * asp
    dia = np.abs(du) + np.abs(dv) * 1.3
    bead = clip01(0.5 - (dia - 0.13) / (1.5 * pxv))
    rims = np.maximum(_line(V - 0.10, 0.018, pxv), _line(V - 0.90, 0.018, pxv))
    # one long "index" mark per turn (the ring's rotation reads even when the dashes blur)
    idx = _line((np.mod(U - 0.5 / nseg + 0.5, 1.0) - 0.5) * asp, 0.045, pxv) * smoothstep(0.40, 0.30, np.abs(dv)) * 0.85
    a = np.maximum.reduce([channel * 0.9, rims * 0.75, bead, idx])
    lum = np.maximum.reduce([channel * 0.62, core * 0.95, rims * 0.45, bead, idx])
    return a, lum


@recipe("single", use="DEMO-ORB glass rim: a camera-facing sprite the size of the shell (Size = shell radius / 0.965): a "
        "thin bright silhouette line and a fresnel skirt inside it, empty centre. White; tint ice.",
        roblox={"class": "ParticleEmitter"})
def to_rim(seed=0, size=1024, ss=2):
    Wd = size * ss
    X, Y = coords(Wd)
    px = 2.0 / Wd
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    var = n01(fbm2(np.cos(TH) * 3 + 7, np.sin(TH) * 3 + 7, 3, seed=seed + 31), 1.3)
    edge = _line(R - 0.965, 0.006 + 0.004 * var, px)
    skirt = smoothstep(0.62, 0.965, R) ** 2.6 * smoothstep(0.985, 0.965, R) * (0.22 + 0.12 * var)
    halo = smoothstep(1.0, 0.965, R) * smoothstep(0.93, 0.965, R) * 0.25
    a = np.maximum.reduce([edge * (0.75 + 0.25 * var), skirt, halo])
    lum = 0.75 + 0.25 * edge
    return _grey(lum, a, size, size)


# ======================================================================================================================
# 4. floor whirlpool, its shade and the ripple crest
# ======================================================================================================================
@recipe("single", use="DEMO-ORB floor whirlpool on disc_planar (Kit.decal): log-spiral arms winding in, broken ripple "
        "rings, a caustic web, empty edge. White; tint cyan, Emissive 4-8, Spin turns it.", roblox={"class": "Decal"})
def to_pool(seed=0, size=1024, ss=2):
    Wd = size * ss
    X, Y = coords(Wd)
    px = 2.0 / Wd
    R = np.sqrt(X * X + Y * Y) + 1e-6
    TH = np.arctan2(Y, X)
    # spiral arms: angle + k * log(R) constant along an arm
    k = 2.2
    arms = 5
    ph = (TH + k * np.log(R)) * arms / TAU
    s = np.mod(ph, 1.0)
    d = np.minimum(s, 1 - s)
    nz = fbm2(X * 3 + 9, Y * 3 + 9, 4, seed=seed + 1)
    arm = smoothstep(0.16, 0.02, d + 0.05 * nz) * smoothstep(0.08, 0.25, R) * smoothstep(0.98, 0.55, R)
    arm = arm * smoothstep(-0.3, 0.2, fbm2(X * 5, Y * 5, 3, seed=seed + 2))
    # ripple rings, broken into arcs
    rings = np.zeros_like(R)
    for i, r0 in enumerate([0.36, 0.55, 0.74, 0.90]):
        gate = smoothstep(-0.2, 0.15, fbm2(np.cos(TH) * (3 + i) + i * 5.0, np.sin(TH) * (3 + i), 2, seed=seed + 10 + i))
        rings = np.maximum(rings, _line(R - r0 - 0.01 * nz, 0.006, px) * gate * (1.0 - 0.35 * r0))
    F1, F2, _ = worley(X * 6 + 40, Y * 6 + 40, seed=seed + 4)
    web = clip01(1.0 - (F2 - F1) / 0.09) ** 2 * smoothstep(0.95, 0.4, R) * 0.45
    centre = smoothstep(0.22, 0.0, R) * 0.5
    a = np.maximum.reduce([arm * 0.55, rings, web, centre]) * smoothstep(0.99, 0.93, R)
    lum = 0.7 + 0.3 * np.maximum(rings, centre * 2)
    return _grey(lum, a, size, size)


@recipe("single", use="DEMO-ORB soft navy skirt under to_pool (tint navy, ZIndex below): dark partner on a light floor.",
        roblox={"class": "Decal"})
def to_pool_shade(seed=0, size=512, ss=2):
    Wd = size * ss
    X, Y = coords(Wd)
    R = np.sqrt(X * X + Y * Y)
    a = smoothstep(0.97, 0.35, R) * 0.8
    return _grey(np.ones_like(R), a, size, size)


@recipe("single", use="DEMO-ORB ripple crest for floor particles that shrink inward (VelocityPerpendicular): crisp crest "
        "at R 0.86 with a soft wake outside it, broken into arcs. White; tint cyan.", roblox={"class": "ParticleEmitter"})
def to_ripple(seed=0, size=512, ss=2):
    Wd = size * ss
    X, Y = coords(Wd)
    px = 2.0 / Wd
    R = np.sqrt(X * X + Y * Y)
    TH = np.arctan2(Y, X)
    gate = smoothstep(-0.35, 0.1, fbm2(np.cos(TH) * 2.5, np.sin(TH) * 2.5, 3, seed=seed + 1))
    crest = _line(R - 0.86, 0.012, px)
    wake = smoothstep(0.86, 0.88, R) * smoothstep(0.99, 0.88, R) * 0.45
    inner = smoothstep(0.70, 0.86, R) * smoothstep(0.87, 0.85, R) * 0.18
    a = np.maximum.reduce([crest, wake, inner]) * gate
    lum = 0.6 + 0.4 * crest
    return _grey(lum, a, size, size)


# ======================================================================================================================
# 5. beam strips (256 x 1024, flow down the image, tile along V)
# ======================================================================================================================
@recipe("strip", axis="v", use="DEMO-ORB intake stream for Beams (256 x 1024, flows down, tiles along V): narrow core, "
        "travelling beads, side filaments. White; tint cyan, TextureMode Wrap.", roblox={"class": "Beam"})
def to_stream_v(seed=0, size=1024, ss=2):
    H, W = size * ss, size * ss // 4
    U, V = _uv(W, H)
    x = (U - 0.5) * 2  # -1 .. 1 across
    pxx = 2.0 / W
    P = 4
    wob = 0.10 * fbm2(np.full_like(V, 0.3), V * P, 3, py=P, seed=seed + 1)
    core = _line(x - wob, 0.10, pxx * 1.5) * 0.85
    soft = np.exp(-((x - wob) / 0.45) ** 2) * 0.35
    rng = np.random.default_rng(seed + 2)
    beads = np.zeros_like(U)
    nbd = 5
    for i in range(nbd):
        v0 = (i + rng.uniform(0.1, 0.9)) / nbd
        dv = (np.mod(V - v0 + 0.5, 1.0) - 0.5) * 4.0  # in x units (H = 4 W)
        r = 0.28 * rng.uniform(0.7, 1.1)
        d = np.sqrt((x - wob) ** 2 + (dv / 1.8) ** 2)
        beads = np.maximum(beads, smoothstep(r, r * 0.35, d))
    fil = np.zeros_like(U)
    for side in (-1, 1):
        off = side * (0.32 + 0.12 * fbm2(np.full_like(V, 2.0 + side), V * P * 2, 2, py=P * 2, seed=seed + 5 + side))
        g = smoothstep(-0.1, 0.3, fbm2(np.full_like(V, 5.0 + side), V * P * 2, 2, py=P * 2, seed=seed + 9 + side))
        fil = np.maximum(fil, _line(x - wob - off, 0.035, pxx * 1.5) * g * 0.5)
    edge = smoothstep(1.0, 0.75, np.abs(x))
    a = np.maximum.reduce([core, soft, beads, fil]) * edge
    lum = 0.7 + 0.3 * np.maximum(beads, core)
    return _grey(lum, a, size // 4, size)


@recipe("strip", axis="v", use="DEMO-ORB crawling arc for Beams (256 x 1024, tiles along V): jagged bolt, hot core, "
        "soft glow, short forks. White; tint cyan / ice, TextureMode Wrap with TextureSpeed for crackle.",
        roblox={"class": "Beam"})
def to_arc_v(seed=0, size=1024, ss=2):
    H, W = size * ss, size * ss // 4
    U, V = _uv(W, H)
    x = (U - 0.5) * 2
    pxx = 2.0 / W
    # jagged path: sum of periodic noise, with sharp kinks (piecewise linear between random knots)
    rng = np.random.default_rng(seed + 3)
    n = 24
    knots = rng.uniform(-0.45, 0.45, n)
    knots[-1] = knots[0]
    t = V[:, 0] * n
    i0 = np.floor(t).astype(int) % n
    i1 = (i0 + 1) % n
    f = t - np.floor(t)
    path1d = knots[i0] * (1 - f) + knots[i1] * f
    path = np.repeat(path1d[:, None], W, axis=1).astype(F)
    d = x - path
    core = _line(d, 0.04, pxx * 1.5)
    halo = np.exp(-(d / 0.22) ** 2) * 0.5
    forks = np.zeros_like(U)
    for k in range(5):
        v0 = (k + rng.uniform(0.2, 0.8)) / 5
        j = int(v0 * n) % n
        x0 = knots[j]
        dirx = rng.choice([-1, 1]) * rng.uniform(0.35, 0.6)
        L = 0.08
        dv = (np.mod(V - v0 + 0.5, 1.0) - 0.5)
        h = clip01(dv / L)
        fx = x0 + dirx * h
        on = (dv > 0) & (dv < L)
        forks = np.maximum(forks, _line(x - fx, 0.02 * (1 - h), pxx * 1.5) * on)
    edge = smoothstep(1.0, 0.8, np.abs(x))
    a = np.maximum.reduce([core, halo, forks * 0.8]) * edge
    lum = 0.55 + 0.45 * np.maximum(core, forks)
    return _grey(lum, a, size // 4, size)


# ======================================================================================================================
# 6. core (looping flipbook)
# ======================================================================================================================
def _core_frame(t, rng, W, seed):
    X, Y = coords(W)
    px = 2.0 / W
    R = np.sqrt(X * X + Y * Y) + 1e-6
    TH = np.arctan2(Y, X)
    # churning corona: noise in (angle, radius, time) with a periodic time axis
    ca, sa = np.cos(TH), np.sin(TH)
    z = np.full_like(R, t * 4.0)
    n = fbm3(ca * 2.2 + 3, sa * 2.2 + 3, z + R * 1.5, 4, pz=4, seed=seed + 1)
    fil = fbm3(ca * 7 + 1, sa * 7 + 1, z * 1.0 + R * 3.0, 3, pz=4, seed=seed + 2, kind="ridged")
    rim = 0.40 + 0.09 * n
    corona = smoothstep(rim + 0.22, rim - 0.04, R) * (0.45 + 0.55 * n01(n, 1.5))
    strands = clip01((fil - 0.45) * 2.6) * smoothstep(0.80, 0.25, R) * smoothstep(0.14, 0.24, R)
    heart = smoothstep(0.25 + 0.02 * n, 0.20, R)
    halo = np.exp(-(R / 0.5) ** 2) * 0.55
    a = np.maximum.reduce([corona * 0.75, strands * 0.9, heart, halo]) * smoothstep(0.95, 0.75, R)
    lum = np.maximum.reduce([np.full_like(R, 0.75), heart, strands * 0.95])
    return _rgba(np.repeat(clip01(lum)[..., None], 3, axis=2), a)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-ORB white-hot core: hard heart, churning corona of short filaments, "
        "loop. White; tint white or ice, LE 1.", roblox={"class": "ParticleEmitter"})
def to_core_4x4(seed=0, size=1024, ss=2):
    cw = size // 4 * ss
    return build_sheet(lambda t, rng: _core_frame(t, rng, cw, seed), grid=4, size=size, ss=ss, seed=seed, loop=True)


# ======================================================================================================================
# build: python -m vfxtex.recipes.demo_orb [names...]   (run from skill/scripts/texgen)
# ======================================================================================================================
ALL = ["to_tide", "to_tide_mask", "to_shell", "to_veil", "to_ring", "to_ring_mask", "to_rim", "to_pool",
       "to_pool_shade", "to_ripple", "to_stream_v", "to_arc_v", "to_core_4x4"]


def _main(argv):
    import os
    from PIL import Image
    from ..core import save_png, to_u8
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.normpath(os.path.join(here, "..", "..", "..", "..", "assets", "textures", "demo_orb"))
    os.makedirs(out, exist_ok=True)
    names = argv or ALL
    tiles = []
    for n in names:
        img = globals()[n](seed=4)
        save_png(os.path.join(out, n + ".png"), img)
        rgb, a = img[..., :3], img[..., 3:4]
        rows = []
        for bg in ((0.0, 0.0, 0.0), (0.45, 0.45, 0.45), (0.92, 0.92, 0.92)):
            b = np.zeros_like(rgb)
            b[...] = bg
            rows.append(b * (1 - a) + rgb * a)
        tile = np.concatenate(rows, axis=1)
        h = 300
        wd = int(tile.shape[1] * h / tile.shape[0])
        if wd > 2400:
            wd, h = 2400, int(tile.shape[0] * 2400 / tile.shape[1])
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
