"""Textures for the DEMO-SLASH demo ("Violet Rend"): strips laid on the kit's crescent meshes.

U (image width) runs along the crescent's arc and tiles (the decals scroll along U); V (image height) runs across the
crescent's width. V = +1 (image top) is the convex, leading edge of the cut; V = -1 the concave side.
The pointed ends of the cut come from the mesh shape, so these strips are tileable along U and never taper there.

  rend_ink_strip    the black ink body: a brushed band from just under the leading edge, torn into flakes toward the
                    concave side (alpha only; the Decal tints it near-black, no emission).
  rend_edge_strip   the lit edge: a hot line near the leading edge, a rim that decays into the body and thin streaks
                    along the cut (emissive Decal, violet tint; lum gives the value ladder core > rim > streaks).
  rend_core_strip   only the hairline core of the edge (white emissive Decal on top).
Build: python skill/scripts/texgen/build_demo_slash.py
"""
from __future__ import annotations

import numpy as np

from ..core import (F, clip01, smoothstep, fbm2, n01, noise1, finish)
from . import recipe, beam, pe
from .fire import strip_uv


def _edge_line(U, seed):
    """V position of the leading edge line, wobbling slightly along U (periodic)."""
    return 0.70 + 0.035 * noise1(U * 5, period=5, seed=seed)


@recipe("strip", axis="u", use="DEMO-SLASH ink body on a crescent mesh (Decal, tint near-black, ZIndex under the edge).",
        roblox=beam("Wrap", (0.0, 0.0)), tint=(0.05, 0.02, 0.09))
def rend_ink_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    line = _edge_line(U, seed)
    # brush strokes: long ridged streaks along U modulate the density
    strokes = fbm2(U * 6, V * 7, 4, px=6, seed=seed + 3, kind="ridged")
    grain = n01(fbm2(U * 24, V * 10, 3, px=24, seed=seed + 4), 1.6)
    # lower (torn) boundary: high near the ends of each stroke, ragged; drops toward V = -0.55
    tear = -0.22 + 0.42 * fbm2(U * 7, np.full_like(U, 1.3), 4, px=7, seed=seed + 5) - 0.3 * strokes
    body = smoothstep(tear - 0.04, tear + 0.12, V) * smoothstep(line + 0.16, line + 0.03, V)
    # dry-brush gaps: thin streaks along U that open up toward the torn side
    dry = fbm2(U * 3, V * 34, 4, px=3, seed=seed + 8, kind="ridged")
    gap_amt = smoothstep(line - 0.15, tear + 0.05, V)            # 0 near the edge, 1 at the tear
    body = body * (1 - gap_amt * smoothstep(0.35, 0.6, dry))
    # flakes torn off below the boundary (streaked along U)
    flake_n = fbm2(U * 12, V * 4, 4, px=12, seed=seed + 6, kind="billow")
    flakes = smoothstep(0.55, 0.66, flake_n) * smoothstep(-0.95, -0.6, V) * smoothstep(tear + 0.05, tear - 0.15, V)
    dens = body * (0.75 + 0.25 * strokes) * (0.85 + 0.15 * grain)
    a = clip01(np.maximum(dens, 0.85 * flakes))
    a = a * smoothstep(1.0, 0.92, np.abs(V))
    lum = np.full_like(a, 1.0)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="DEMO-SLASH lit edge on a crescent mesh (emissive Decal, violet tint, scrolls along U).",
        roblox=beam("Wrap", (1.0, 1.0), {"Decal.Emissive": "8-14"}), tint=(0.54, 0.24, 1.0))
def rend_edge_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    line = _edge_line(U, seed)
    d = V - line                                   # 0 at the hot line, negative into the body
    hot = np.exp(-(d / 0.035) ** 2)
    rim = np.exp(-(np.maximum(-d, 0) / 0.16) ** 1.4) * smoothstep(0.07, 0.0, d)
    streak = fbm2(U * 4, V * 26, 4, px=4, seed=seed + 1, kind="ridged") ** 3
    svar = n01(fbm2(U * 8, V * 3, 3, px=8, seed=seed + 2), 1.8)
    streaks = streak * (0.4 + 0.9 * svar) * smoothstep(-0.55, 0.1, V) * smoothstep(line + 0.02, line - 0.08, V)
    a = clip01(hot + 0.75 * rim + 0.7 * streaks)
    a = a * smoothstep(1.0, 0.9, np.abs(V))
    lum = clip01(0.35 + 0.65 * np.maximum(hot, 0.6 * rim) + 0.25 * streaks)
    return finish(lum, a, w, h)


@recipe("strip", axis="u", use="DEMO-SLASH hairline core of the edge (white emissive Decal on top) [round 1].",
        roblox=beam("Wrap", (1.0, 1.0)), tint=(1.0, 1.0, 1.0))
def rend_core_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    line = _edge_line(U, seed)
    d = V - line
    gaps = smoothstep(0.25, 0.45, n01(fbm2(U * 10, np.full_like(U, 0.7), 3, px=10, seed=seed + 7), 1.8))
    hot = np.exp(-(d / 0.018) ** 2) * (0.35 + 0.65 * gaps)
    a = clip01(hot) * smoothstep(1.0, 0.9, np.abs(V))
    lum = np.full_like(a, 1.0)
    return finish(lum, a, w, h)


# ======================================================================================================================
# Round 2 (2026-12-05): coloured textures with the whole value ladder painted in, for Kit.surface (SurfaceAppearance
# follows the mesh UVs) and for camera-facing beams.  Ladder: white, light violet, saturated violet, deep violet, ink.
# ======================================================================================================================
WHITE = np.array([1.0, 1.0, 1.0], np.float32)
LILAC = np.array([0.80, 0.66, 1.0], np.float32)      # light violet  #ccA8ff
VIOLET = np.array([0.50, 0.17, 1.0], np.float32)     # saturated     #802bff
DEEP = np.array([0.22, 0.06, 0.42], np.float32)      # deep violet   #380f6b
INK = np.array([0.03, 0.012, 0.055], np.float32)     # ink           #08030e


def _mix(c0, c1, t):
    t = np.asarray(t, np.float32)[..., None]
    return c0 * (1 - t) + c1 * t


def _finish_rgb(rgb, a, w, h):
    from ..core import resolve, bleed
    img = np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(np.float32)
    return bleed(resolve(img, w, h))


def _hero_fields(seed, W, H):
    """Shared geometry of the hero crescent strip. U 0 = tail .. 1 = head, vv 0 = inner (concave) .. 1 = outer edge."""
    U, V = strip_uv(W, H)
    vv = (V + 1) * 0.5
    head = smoothstep(0.12, 0.92, U)
    e = 0.93 + 0.012 * noise1(U * 6, period=0, seed=seed + 1)            # leading (outer) edge
    # torn inner boundary: ragged, rises toward the tail so the band thins and tears there
    tb = (0.05 + 0.20 * n01(fbm2(U * 9, np.full_like(U, 1.3), 4, seed=seed + 2), 1.5)
          + 0.30 * (1 - smoothstep(0.0, 0.45, U)))
    spikes = fbm2(U * 26, np.full_like(U, 0.4), 3, seed=seed + 3, kind="ridged") ** 3
    env = n01(fbm2(U * 4, np.full_like(U, 2.7), 2, seed=seed + 6), 1.6)
    tb = tb + 0.10 * env - 0.24 * spikes * (0.4 + env)                                             # ink spikes reaching inward
    d = e - vv                                                           # 0 at the edge, + into the body
    return U, vv, head, e, tb, d


@recipe("strip", axis="u", use="DEMO-SLASH r2 hero crescent surface (Kit.surface on crescent_flat): white leading edge "
        "(<15 %), lilac, saturated violet, deep violet, torn ink inner edge; tail tears into flakes. Coloured.",
        roblox={"class": "SurfaceAppearance", "AlphaMode": "Transparency"})
def rend2_hero_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, vv, head, e, tb, d = _hero_fields(seed, W, H)
    a = smoothstep(tb - 0.015, tb + 0.03, vv) * smoothstep(e + 0.02, e - 0.002, vv)
    # tail breaks into long flakes
    fl = fbm2(U * 5, vv * 16, 4, seed=seed + 4, kind="ridged")
    tail = 1 - smoothstep(0.04, 0.38, U)
    a = a * (1 - tail * smoothstep(0.35, 0.55, fl))
    a = a * smoothstep(0.0, 0.03, U) * smoothstep(1.0, 0.985, U)
    # value bands (cel steps with a soft 1-2 px edge), widths in vv units measured from the edge
    w_hot = 0.025 + 0.075 * head
    streak = fbm2(U * 3, vv * 30, 4, seed=seed + 5, kind="ridged") ** 2
    s1 = smoothstep(w_hot - 0.008, w_hot + 0.008, d)                     # white -> lilac
    s2 = smoothstep(w_hot + 0.10 - 0.01, w_hot + 0.10 + 0.01, d)         # lilac -> violet
    s3 = smoothstep(0.50 - 0.03, 0.50 + 0.03, d + 0.10 * streak)         # violet -> deep
    s4 = smoothstep(0.68 - 0.02, 0.68 + 0.02, d + 0.12 * streak - 0.12 * tail)  # deep -> ink
    rgb = _mix(WHITE, LILAC, s1)
    rgb = _mix(rgb, VIOLET, s2)
    rgb = _mix(rgb, DEEP, s3)
    rgb = _mix(rgb, INK, s4)
    # thin dark streaks inside the violet (texture that reads while the crescent sweeps)
    rgb = _mix(rgb, DEEP, 0.55 * streak * s2 * (1 - s3))
    # the tail is darker (value drops toward the old end of the cut)
    rgb = _mix(rgb, DEEP, 0.5 * tail * (1 - s3) * s1)
    return _finish_rgb(rgb, a, w, h)


@recipe("strip", axis="u", use="DEMO-SLASH r2 emissive mask for rend2_hero_strip (grey: white core 1, lilac .6, violet .3, "
        "deep .05, ink 0).", roblox={"class": "SurfaceAppearance.EmissiveMaskContent"})
def rend2_hero_mask(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, vv, head, e, tb, d = _hero_fields(seed, W, H)
    w_hot = 0.025 + 0.075 * head
    m = 1.0 - 0.4 * smoothstep(w_hot - 0.008, w_hot + 0.008, d)
    m = m - 0.3 * smoothstep(w_hot + 0.09, w_hot + 0.11, d)
    m = m - 0.25 * smoothstep(0.47, 0.53, d)
    m = m - 0.05 * smoothstep(0.66, 0.70, d)
    m = clip01(m) * smoothstep(e + 0.02, e - 0.002, vv)
    return finish(m, np.ones_like(m), w, h)


@recipe("strip", axis="u", use="DEMO-SLASH r2 flat white roughness map for the hero SurfaceAppearance (roughness 1): "
        "without a RoughnessMap the surface mirrors the sky and the ink reads grey.",
        roblox={"class": "SurfaceAppearance.RoughnessMapContent"})
def rend2_rough_white(seed=0, w=16, h=16, ss=1):
    one = np.ones((h, w), np.float32)
    return np.stack([one, one, one, one], -1)


@recipe("strip", axis="u", use="DEMO-SLASH r2 ragged torn band for camera-facing Beams along the cut line (Wrap, scrolls "
        "along the cut). White + alpha, tint per beam.", roblox=beam("Wrap", (0.0, 1.0)))
def rend2_band_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    P = 6                                                                # periodic along U (tiles)
    def edge(sd):
        base = 0.34 + 0.16 * n01(fbm2(U * P, np.full_like(U, 0.3 + sd), 4, px=P, seed=seed + sd), 1.4)
        sp = fbm2(U * 4 * P, np.full_like(U, 2.1 + sd), 3, px=4 * P, seed=seed + 10 + sd, kind="ridged") ** 5
        env = n01(fbm2(U * 2 * P, np.full_like(U, 4.2 + sd), 2, px=2 * P, seed=seed + 40 + sd), 1.8)
        return base + 0.55 * sp * (0.3 + env)
    top, bot = edge(1), edge(2)
    lim = np.where(V > 0, top, bot)
    a = smoothstep(lim + 0.015, lim - 0.015, np.abs(V))
    # long tears inside the band
    tear = n01(fbm2(U * P, V * 10, 4, px=P, seed=seed + 20), 1.7)
    a = a * (1 - 0.95 * smoothstep(0.70, 0.76, tear) * smoothstep(0.08, 0.25, np.abs(V)))
    # torn flakes flying off the edges
    fl = fbm2(U * 3 * P, V * 5, 4, px=3 * P, seed=seed + 30, kind="billow")
    flakes = smoothstep(0.62, 0.68, fl) * smoothstep(lim, lim + 0.06, np.abs(V)) * smoothstep(0.98, 0.85, np.abs(V))
    a = clip01(np.maximum(a, flakes))
    a = a * smoothstep(1.0, 0.94, np.abs(V))
    lum = 0.82 + 0.18 * smoothstep(0.45, 0.0, np.abs(V))
    return finish(lum, a, w, h)


@recipe("flipbook", grid=(4, 4), use="DEMO-SLASH r2 torn shred: a ragged streak along +X that tears into long flakes over "
        "16 frames (thrust / breakup along the cut; VelocityParallel, negative Squash).",
        roblox=pe("Grid4x4", "OneShot", (0.0, 1.0)))
def rend2_shred_4x4(seed=0, size=1024, ss=2):
    from ..flipbook import build_sheet
    from ..core import coords
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        L = 0.70 + 0.22 * (1 - (1 - t) ** 2)                            # grows longer
        xs = np.clip(X / L, -1, 1)
        prof = np.clip(1 - xs * xs, 0, 1) ** 0.55 * np.where(X > 0, 1.0, 0.8 + 0.2 * (1 + xs))
        hw = 0.30 * (1 - 0.55 * t) * prof
        jag = fbm2(X * 7, np.full_like(X, 0.5), 3, seed=seed + 1, kind="ridged") ** 3
        jag2 = fbm2(X * 7, np.full_like(X, 3.5), 3, seed=seed + 2, kind="ridged") ** 3
        lim = hw + 0.14 * np.where(Y > 0, jag, jag2) * prof
        a = smoothstep(lim + 0.01, lim - 0.01, np.abs(Y)) * (np.abs(X) < L)
        n = n01(fbm2(X * 2.2 - t * 0.8, Y * 11, 4, seed=seed + 3), 1.6)
        thr = -0.05 + 1.05 * t ** 1.3
        a = a * smoothstep(thr - 0.04, thr + 0.04, n)
        lum = 0.8 + 0.2 * smoothstep(0.2, 0.0, np.abs(Y))
        from ..core import rgba
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("strip", axis="u", use="DEMO-SLASH r2 rift: a lens-shaped dark sliver with a violet rim and a white hairline at the "
        "lips (Beam, Stretch, FaceCamera; open it with the beam width). Coloured.", roblox=beam("Stretch", (0.0, 0.0)))
def rend2_rift_lens(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    s = np.sin(np.pi * U)
    hw = 0.80 * np.clip(s, 0, 1) ** 0.85 * (1 + 0.10 * noise1(U * 9, seed=seed + 4))
    av = np.abs(V)
    inside = smoothstep(hw + 0.012, hw - 0.012, av)
    rim_w = 0.05 + 0.16 * np.clip(s, 0, 1) ** 0.6
    t_rim = smoothstep(hw - rim_w - 0.02, hw - 0.01, av)                 # 0 deep inside .. 1 at the lip
    rgb = _mix(INK, DEEP, smoothstep(0.45, 1.0, t_rim))
    rgb = _mix(rgb, VIOLET, smoothstep(0.75, 0.92, t_rim))
    rgb = _mix(rgb, LILAC, smoothstep(0.92, 0.98, t_rim))
    lip = np.exp(-((av - hw + 0.008) / 0.022) ** 2) * smoothstep(0.08, 0.35, s)
    rgb = _mix(rgb, WHITE, clip01(lip))
    halo = np.exp(-(np.maximum(av - hw, 0) / 0.07) ** 1.5) * (1 - inside) * 0.65
    rgb = np.where((inside > 0.5)[..., None], rgb, _mix(VIOLET, LILAC, clip01(lip))).astype(np.float32)
    a = clip01(np.maximum(inside * 0.97, halo)) * smoothstep(0.0, 0.03, U) * smoothstep(1.0, 0.97, U)
    return _finish_rgb(rgb, a, w, h)


# ======================================================================================================================
# Round 3 (2026-12-05): the torn contact burst and ink shapes that keep a lit rim on dark ground.
# Every spike carries the three values inside one sprite: white core, saturated violet mid, ink edge, and a thin violet
# rim outside the ink (so the ink reads as a dark shape on light ground and as a lit outline on dark ground).
# ======================================================================================================================
RIM = np.array([0.62, 0.30, 1.0], np.float32)       # rim violet, a touch lighter than VIOLET


def _spike_u(X, Y, ang, L, w, x0, seed, t, barbs=0.6):
    """Normalised distance across one ragged spike: 0 on its centre line, 1 on its edge (inf outside its length).
    The spike starts at x0 (along its own axis, can be negative to overlap the hub) and ends at L."""
    c, s = np.cos(ang), np.sin(ang)
    S = X * c + Y * s
    P = -X * s + Y * c
    sn = (S - x0) / max(L - x0, 1e-4)                                    # 0 at the root .. 1 at the tip
    prof = np.clip(1 - sn, 0, 1) ** 0.7 * smoothstep(-0.04, 0.10, sn)
    side = np.where(P > 0, 0.3, 2.3)
    jag = fbm2(sn * 11, np.full_like(sn, side + seed * 0.37), 3, seed=seed + 1, kind="ridged") ** 2.5
    jag2 = fbm2(sn * 23, np.full_like(sn, side + 5.1 + seed * 0.37), 2, seed=seed + 2, kind="ridged") ** 4
    hw = w * prof * (0.72 + barbs * jag + 0.35 * jag2)
    u = np.abs(P) / np.maximum(hw, 1e-4)
    u = np.where((sn > -0.05) & (sn < 1.0), u, 1e9)
    return u.astype(F), np.clip(sn, 0, 1).astype(F)


def _three_value(u, t, ink_from=0.50, rim_from=0.85):
    """Colour across a spike from u (0 centre .. 1 edge): white core, violet mid, ink edge, violet rim.
    The white core shrinks and the values drop over the life t."""
    core = 0.04 + 0.17 * (1 - t) ** 1.4
    hot = 1 - smoothstep(core - 0.04, core + 0.04, u)
    rgb = _mix(VIOLET, LILAC, smoothstep(core + 0.22, core, u))
    rgb = _mix(rgb, WHITE, hot * (1 - 0.6 * t))
    rgb = _mix(rgb, DEEP, smoothstep(ink_from - 0.10, ink_from - 0.02, u))
    rgb = _mix(rgb, INK, smoothstep(ink_from - 0.03, ink_from + 0.03, u))
    rgb = _mix(rgb, RIM, smoothstep(rim_from - 0.02, rim_from + 0.03, u))
    rgb = _mix(rgb, DEEP, 0.45 * t * (1 - smoothstep(ink_from - 0.1, ink_from, u)))   # values drop as it dies
    return rgb


@recipe("flipbook", grid=(4, 4), use="DEMO-SLASH r3 torn star burst at the contact: ragged three-value spikes (white core, "
        "violet, ink edge, violet rim), most within 25 deg of +X (the cut), a few across; grows in 4 frames, then thins "
        "and tears. Coloured: tint white, LE 0. VelocityParallel along the cut.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.0)))
def rend3_star_4x4(seed=0, size=1024, ss=2):
    from ..core import coords
    res = size // 4 * ss
    r = np.random.default_rng(seed + 101)
    deg = np.deg2rad
    spikes = []   # (angle, length, half width)
    for a in (0, 9, -15, 21, -24):                                       # forward along the cut (longest)
        spikes.append((deg(a + r.uniform(-3, 3)), r.uniform(0.72, 0.92), r.uniform(0.12, 0.16)))
    for a in (180, 171, 193, 204):                                       # back along the cut
        spikes.append((deg(a + r.uniform(-3, 3)), r.uniform(0.60, 0.86), r.uniform(0.11, 0.14)))
    for a in (78, 104, 258, 287):                                        # a few across
        spikes.append((deg(a + r.uniform(-6, 6)), r.uniform(0.28, 0.46), r.uniform(0.08, 0.10)))
    for a in (42, 222, 140):                                             # short diagonals
        spikes.append((deg(a + r.uniform(-6, 6)), r.uniform(0.22, 0.34), r.uniform(0.07, 0.09)))

    def frame(t, rng):
        X, Y = coords(res)
        grow = 0.42 + 0.58 * (1 - (1 - np.clip(t / 0.22, 0, 1)) ** 3) + 0.06 * t
        thin = 1 - 0.55 * t ** 0.9
        U = np.full_like(X, 1e9)
        SN = np.zeros_like(X)
        for i, (ang, L, w) in enumerate(spikes):
            u, sn = _spike_u(X, Y, ang, L * grow, w * thin, -0.06, seed + 7 * i, t, barbs=0.95)
            m = u < U
            U = np.where(m, u, U)
            SN = np.where(m, sn, SN)
        # ragged hub at the contact
        rr, th = np.sqrt(X * X + Y * Y), np.arctan2(Y, X)
        hub_r = (0.10 + 0.03 * fbm2(np.cos(th) * 2, np.sin(th) * 2, 3, seed=seed + 50)) * (1 - 0.5 * t)
        hu = rr / np.maximum(hub_r, 1e-3) * 0.75
        m = hu < U
        U = np.where(m, hu, U)
        SN = np.where(m, 0.0, SN)
        rgb = _three_value(U, t)
        a = smoothstep(1.03, 0.97, U)
        # tears: holes open from the tips inward as the burst dies
        n = n01(fbm2(X * 5.5, Y * 5.5, 4, seed=seed + 60), 1.6)
        thr = -0.2 + 1.25 * t ** 1.6 + 0.45 * (SN - 0.35) * smoothstep(0.05, 0.3, t)
        a = a * smoothstep(thr - 0.05, thr + 0.05, n)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed)


def build_sheet_rgb(frame, size, ss, seed, loop=False):
    from ..flipbook import build_sheet
    return build_sheet(frame, 4, size, ss, seed, loop=loop)


@recipe("flipbook", grid=(4, 4), use="DEMO-SLASH r3 weighty torn spike thrown along the cut: one ragged three-value spike "
        "along +X with side barbs (white core, violet, ink edge, violet rim); lengthens, thins and tears from the tail. "
        "Coloured: tint white, LE 0, VelocityParallel + negative Squash.", roblox=pe("Grid4x4", "OneShot", (0.0, 0.0)))
def rend3_spike_4x4(seed=0, size=1024, ss=2):
    from ..core import coords
    res = size // 4 * ss
    r = np.random.default_rng(seed + 202)
    barbs = [(np.deg2rad(r.choice([-1, 1]) * r.uniform(14, 26)), r.uniform(-0.2, 0.35), r.uniform(0.25, 0.42))
             for _ in range(3)]

    def frame(t, rng):
        X, Y = coords(res)
        grow = 0.80 + 0.20 * (1 - (1 - t) ** 2)
        thin = 1 - 0.5 * t
        u, sn = _spike_u(X, Y, 0.0, 0.90 * grow, 0.17 * thin, -0.86, seed, t, barbs=0.8)
        U, SN = u, sn
        for i, (ang, x0, L) in enumerate(barbs):
            Xb, Yb = X - x0, Y                                           # barb rooted on the main spike at x0
            ub, sb = _spike_u(Xb, Yb, ang, L * grow, 0.06 * thin, -0.03, seed + 11 * i, t)
            m = ub < U
            U = np.where(m, ub, U)
            SN = np.where(m, 0.5 + 0.5 * sb, SN)
        rgb = _three_value(U, t)
        a = smoothstep(1.03, 0.97, U)
        n = n01(fbm2(X * 3.0 - t * 0.6, Y * 9, 4, seed=seed + 3), 1.6)
        thr = -0.1 + 1.15 * t ** 1.2 + 0.35 * (0.5 - SN) * smoothstep(0.1, 0.4, t)  # the tail tears first
        a = a * smoothstep(thr - 0.05, thr + 0.05, n)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed)


@recipe("strip", axis="u", use="DEMO-SLASH r3 ink band with a violet rim (Beam along the cut, Wrap; tint white): torn ink "
        "body, thin violet rim on every edge and flake, so it reads on light and dark ground. Coloured.",
        roblox=beam("Wrap", (0.0, 0.0)))
def rend3_band_ink(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    P = 6

    def edge(sd):
        base = 0.36 + 0.15 * n01(fbm2(U * P, np.full_like(U, 0.3 + sd), 4, px=P, seed=seed + sd), 1.4)
        sp = fbm2(U * 4 * P, np.full_like(U, 2.1 + sd), 3, px=4 * P, seed=seed + 10 + sd, kind="ridged") ** 5
        env = n01(fbm2(U * 2 * P, np.full_like(U, 4.2 + sd), 2, px=2 * P, seed=seed + 40 + sd), 1.8)
        return base + 0.50 * sp * (0.3 + env)

    top, bot = edge(1), edge(2)
    lim = np.where(V > 0, top, bot)
    av = np.abs(V)
    a = smoothstep(lim + 0.012, lim - 0.012, av)
    tear = n01(fbm2(U * P, V * 10, 4, px=P, seed=seed + 20), 1.7)
    tmask = smoothstep(0.72, 0.77, tear) * smoothstep(0.08, 0.25, av)
    a = a * (1 - 0.95 * tmask)
    fl = fbm2(U * 3 * P, V * 5, 4, px=3 * P, seed=seed + 30, kind="billow")
    flakes = smoothstep(0.62, 0.68, fl) * smoothstep(lim, lim + 0.06, av) * smoothstep(0.98, 0.85, av)
    a = clip01(np.maximum(a, flakes)) * smoothstep(1.0, 0.94, av)
    # rim: the outer 0.05 of the band, the edges of the tears and the whole of each (thin) flake
    rim = smoothstep(lim - 0.075, lim - 0.03, av)
    rim = np.maximum(rim, smoothstep(0.55, 0.72, tear) * smoothstep(0.08, 0.25, av) * (1 - tmask))
    rim = np.maximum(rim, (av > lim).astype(F))
    rgb = _mix(INK, DEEP, 0.35 * smoothstep(0.25, 0.0, av))             # a faint deep-violet spine
    rgb = _mix(rgb, RIM, rim)
    return _finish_rgb(rgb, a, w, h)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-SLASH r3 tumbling ink shard with a violet rim that flares lilac "
        "when it faces the camera (debris; Loop, random start). Coloured: tint white, LE 0.",
        roblox=pe("Grid4x4", "Loop", (0.0, 0.0)))
def rend3_shard_rim_4x4(seed=0, size=1024, ss=2):
    from ..core import coords, sd_polygon
    res = size // 4 * ss
    r = np.random.default_rng(seed + 303)
    n = 6
    angs = np.sort(r.uniform(0, 2 * np.pi, n))
    rad = r.uniform(0.35, 0.80, n)
    rad[np.argmax(rad)] = 0.86                                           # one long point
    verts3 = np.stack([np.cos(angs) * rad, np.sin(angs) * rad * 0.62, np.zeros(n)], 1)
    axis = np.array([0.8, 0.45, 0.4])
    axis = axis / np.linalg.norm(axis)

    def rot(v, th):
        k = axis
        return v * np.cos(th) + np.cross(k, v) * np.sin(th) + np.outer(v @ k, k) * (1 - np.cos(th))

    def frame(t, rng):
        X, Y = coords(res)
        th = 2 * np.pi * t
        v = rot(verts3, th)
        nz = abs(rot(np.array([[0.0, 0.0, 1.0]]), th)[0, 2])
        # fake thickness: never fully edge-on
        cz = max(nz, 0.28)
        nrm = rot(np.array([[0.0, 0.0, 1.0]]), th)[0]
        pts = v[:, :2].copy()
        if nz < 0.28:                                                    # widen across the thin direction
            d = nrm[:2] / (np.linalg.norm(nrm[:2]) + 1e-6)
            pts = pts + np.outer(np.sign(pts @ d) * 0.06, d)
        sd = sd_polygon(X, Y, [tuple(p) for p in pts])
        a = smoothstep(0.006, -0.006, sd)
        rim_w = 0.07
        rim = smoothstep(-rim_w, -rim_w + 0.025, sd)
        face = cz ** 3
        rgb = _mix(INK, DEEP, 0.4 * face)
        rimc = _mix(RIM, LILAC, face)
        rgb = _mix(rgb, rimc, rim)
        # a white glint along the rim when it faces the camera
        g = smoothstep(0.85, 1.0, nz) * smoothstep(-0.03, -0.005, sd)
        rgb = _mix(rgb, WHITE, g * smoothstep(0.0, 0.5, Y + X * 0.3))
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed, loop=True)


# ======================================================================================================================
# Round 4 (2026-12-05): the +0.1 s streak spray, the bright follow-through pieces and a torn shock ring with a body.
# ======================================================================================================================


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-SLASH r4 streak spray: 16 STATIC variants (use Loop, FlipFps 1, "
        "random start = one variant per particle) of 1-3 thin tapered streaks along +X with a white hairline core, lilac "
        "and violet sides; heads at +X, tails fade; some dashed. Coloured: tint white (or ink for the dark partner).",
        roblox=pe("Grid4x4", "Loop", (0.0, 0.0)))
def rend4_streak_4x4(seed=0, size=1024, ss=2):
    from ..core import coords
    res = size // 4 * ss
    r = np.random.default_rng(seed + 404)
    variants = []
    for i in range(16):
        # r4 pass 2: 2-5 streaks per sprite (1-3 read as single lines at +0.1 s on film; the spray looked sparse)
        n = [2, 3, 4, 5, 3, 2, 4, 5, 3, 4, 2, 5, 3, 4, 3, 5][i]
        st = []
        for k in range(n):
            head = r.uniform(0.55, 0.94)
            length = r.uniform(0.55, 1.75) if k == 0 else r.uniform(0.2, 1.2)
            st.append(dict(y=r.uniform(-0.34, 0.34) if k else r.uniform(-0.05, 0.05), head=head,
                           tail=max(-0.95, head - length), w=r.uniform(0.036, 0.060) if k == 0 else r.uniform(0.020, 0.040),
                           dash=(r.uniform() < 0.3), ph=r.uniform(0, 6.28), fq=r.uniform(9, 16)))
        variants.append(st)

    def frame(t, rng):
        X, Y = coords(res)
        v = variants[int(round(t * 16)) % 16]
        U = np.full_like(X, 1e9)
        S = np.zeros_like(X)
        for s in v:
            sn = (X - s["tail"]) / max(s["head"] - s["tail"], 1e-3)            # 0 tail .. 1 head
            inside = (sn >= 0) & (sn <= 1)
            prof = np.clip(sn, 0, 1) ** 0.8 * (1 - smoothstep(0.86, 1.0, sn))  # tapered, fattest near the head
            hw = s["w"] * (0.25 + 0.75 * prof)
            u = np.abs(Y - s["y"]) / np.maximum(hw, 1e-4)
            if s["dash"]:                                                      # broken into dashes toward the tail
                gap = 0.5 + 0.5 * np.sin(sn * s["fq"] + s["ph"])
                u = np.where((gap < 0.28) & (sn < 0.75), 1e9, u)
            u = np.where(inside, u, 1e9)
            m = u < U
            U = np.where(m, u, U)
            S = np.where(m, sn, S)
        core = 1 - smoothstep(0.18, 0.34, U)
        rgb = _mix(VIOLET, LILAC, smoothstep(0.85, 0.45, U))
        rgb = _mix(rgb, WHITE, core * smoothstep(0.15, 0.6, S))
        a = smoothstep(1.03, 0.9, U) * smoothstep(0.0, 0.4, S)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed, loop=True)


@recipe("flipbook", grid=(4, 4), loop=True, use="DEMO-SLASH r4 bright follow-through shard: tumbling lilac-white crystal "
        "with a white glint face, violet edge and a thin ink outline (reads on light and dark ground). Loop, random "
        "start. Coloured: tint white, LE 0-0.3.", roblox=pe("Grid4x4", "Loop", (0.0, 0.0)))
def rend4_glow_shard_4x4(seed=0, size=1024, ss=2):
    from ..core import coords, sd_polygon
    res = size // 4 * ss
    r = np.random.default_rng(seed + 505)
    n = 5
    angs = np.sort(r.uniform(0, 2 * np.pi, n))
    rad = r.uniform(0.40, 0.70, n)
    rad[np.argmax(rad)] = 0.84
    verts3 = np.stack([np.cos(angs) * rad, np.sin(angs) * rad * 0.55, np.zeros(n)], 1)
    axis = np.array([0.5, 0.75, 0.42])
    axis = axis / np.linalg.norm(axis)

    def rot(v, th):
        k = axis
        return v * np.cos(th) + np.cross(k, v) * np.sin(th) + np.outer(v @ k, k) * (1 - np.cos(th))

    def frame(t, rng):
        X, Y = coords(res)
        th = 2 * np.pi * t
        v = rot(verts3, th)
        nrm = rot(np.array([[0.0, 0.0, 1.0]]), th)[0]
        nz = abs(nrm[2])
        pts = v[:, :2].copy()
        if nz < 0.3:                                                     # never fully edge-on
            d = nrm[:2] / (np.linalg.norm(nrm[:2]) + 1e-6)
            pts = pts + np.outer(np.sign(pts @ d) * 0.07, d)
        sd = sd_polygon(X, Y, [tuple(p) for p in pts])
        ol = 0.045                                                       # ink outline width (outside the body)
        a = smoothstep(ol + 0.006, ol - 0.006, sd)
        body = smoothstep(0.006, -0.006, sd)
        face = 0.35 + 0.65 * nz ** 2
        # inside: violet edge -> lilac -> white glint face (brighter when it faces the camera)
        depth = clip01(-sd / 0.18)
        rgb = _mix(VIOLET, LILAC, smoothstep(0.0, 0.5, depth))
        rgb = _mix(rgb, WHITE, smoothstep(0.35, 1.0, depth) * face)
        # a sharp facet line across the crystal
        fl = np.abs(X * 0.6 - Y * 0.8 + 0.1 * np.sin(th)) < 0.02
        rgb = _mix(rgb, LILAC, fl * body * 0.6)
        rgb = _mix(INK, rgb, body)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed, loop=True)


@recipe("flipbook", grid=(4, 4), use="DEMO-SLASH r4 torn shock ring with a body: a thick band (white inner lip, lilac, "
        "violet body, ink outer edge with a violet rim) that expands fast, thins and tears into arcs. Coloured: tint "
        "white, LE 0. Lay it in the cut plane (VelocityPerpendicular).", roblox=pe("Grid4x4", "OneShot", (0.0, 0.0)))
def rend4_shock_4x4(seed=0, size=1024, ss=2):
    from ..core import coords
    res = size // 4 * ss

    def frame(t, rng):
        X, Y = coords(res)
        rr = np.sqrt(X * X + Y * Y)
        th = np.arctan2(Y, X)
        grow = 1 - (1 - min(1.0, t / 0.6)) ** 3                          # fast ease-out expansion
        R = 0.30 + 0.58 * grow
        width = 0.20 * (1 - 0.75 * t) + 0.02
        # ragged outer edge, cleaner inner lip
        jag = fbm2(np.cos(th) * 3, np.sin(th) * 3 + t * 0.7, 4, seed=seed + 61, kind="ridged") ** 2.5
        outer = R + width * (0.45 + 0.9 * jag)
        inner = R - width * 0.55
        u = (rr - inner) / np.maximum(outer - inner, 1e-3)               # 0 inner lip .. 1 outer edge
        inside = (u >= 0) & (u <= 1)
        rgb = _mix(WHITE, LILAC, smoothstep(0.02, 0.16, u))
        rgb = _mix(rgb, VIOLET, smoothstep(0.16, 0.40, u))
        rgb = _mix(rgb, DEEP, smoothstep(0.50, 0.64, u))
        rgb = _mix(rgb, INK, smoothstep(0.62, 0.70, u))
        rgb = _mix(rgb, RIM, smoothstep(0.88, 0.94, u))
        rgb = _mix(rgb, DEEP, 0.4 * t)
        a = inside.astype(F) * smoothstep(-0.02, 0.03, u) * smoothstep(1.02, 0.97, u)
        # tears: gaps open around the ring as it thins
        n = n01(fbm2(np.cos(th) * 2.2, np.sin(th) * 2.2, 3, seed=seed + 62), 1.5)
        thr = -0.15 + 1.2 * t ** 1.3
        a = a * smoothstep(thr - 0.04, thr + 0.04, n)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet_rgb(frame, size, ss, seed)
