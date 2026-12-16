"""Textures for the DEMO-EXPLOSION demo ("Solar Bloom", revision 2).

  sb_sun_crown       single 1024: the sun motif. A bright ring with a thin inner ring, 12 wavy flame tongues alternating
                     with 12 straight rays, a dotted outer circle and a soft corona glow. Camera-facing particle: the
                     airborne charge corona (grows 4 -> 12 studs) and the emblem kept readable inside the burst.
                     White + alpha; tint gold, additive (LE 1); a maroon copy at LE 0 behind it is its dark partner.
  sb_flare_wisp_4x4  flipbook 4x4 one-shot: a solar smoke wisp. Frame 0 is a compact hot tongue, then a billowing puff
                     whose rim is bright and whose interior is darker (lum 0.4), then it tears into wisps and erodes.
                     Tint amber -> rust -> maroon over life, LE 0.1-0.3, Transparency 0.35+: translucent rim-lit smoke.
  sb_corona_strip    strip 1024x256 (U tiles): flame tongues rising from a hot base line (image bottom, V = -1) toward
                     the top. 10 tongues per repeat. For Kit.surface on the dome (U around, V rim -> pole) and on
                     ring_flat (U around, V inner -> outer).
  sb_haze_ring       single 1024 (revision 3): a soft broken haze ring seen from above with a sharp leading edge, a
                     long thinning inner trail, radial combed wisps and fine specks. Flat ground particle that keeps
                     expanding along the floor (the travelling tail, 1.2-3.6 s).

Build (from skill/scripts/texgen):  python -m vfxtex.recipes.demo_explosion
Writes skill/assets/textures/demo_explosion/<name>.png and _preview.jpg. Not part of the 81-texture library manifest:
the uploaded ids live in examples/DemoExplosion.luau.
"""
from __future__ import annotations

import math
import os

import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, fbm2, fbm3, n01, blur, finish, rgba, ease_out,
                    noise1, angdiff, worley, hash01)
from ..flipbook import build_sheet
from . import recipe, pe, beam
from .fire import strip_uv
from .smoke import make_blobs, puff_density, self_shadow, erode_density


# --------------------------------------------------------------------------------------------------
# sun crown (motif)
# --------------------------------------------------------------------------------------------------
@recipe("single", use="DEMO-EXPLOSION sun emblem: ring, inner ring, 12 flame tongues + 12 rays, dotted circle, corona glow.",
        roblox=pe(light=(1.0, 1.0), extra={"Rotation": "slow spin", "Size": "4-26"}), tint=(1.0, 0.78, 0.3))
def sb_sun_crown(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    px = cv.px
    lines = cv.zeros()
    # main ring and thin inner ring
    lines = np.maximum(lines, clip01(0.5 - (np.abs(r - 0.47) - 0.026) / px))
    lines = np.maximum(lines, 0.85 * clip01(0.5 - (np.abs(r - 0.355) - 0.009) / px))
    # 12 wavy flame tongues (long) alternating with 12 straight rays (short)
    n = 12
    for i in range(n):
        a = i / n * TAU + 0.13
        # tongue: S-curved tapered stroke from r 0.52 to 0.9
        pts, wid = [], []
        for k in range(14):
            s = k / 13
            rr = 0.515 + 0.39 * s
            bend = 0.11 * math.sin(s * math.pi * 1.6) * (0.4 + s)
            aa = a + bend / max(rr, 0.1) * 0.9
            pts.append((rr * math.cos(aa), rr * math.sin(aa)))
            wid.append(0.032 * (1 - s) ** 0.8 + 0.002)
        cv.stroke(lines, np.array(pts, F), np.array(wid, F), 1.0)
        # straight ray between two tongues
        b = a + math.pi / n
        p0 = (0.515 * math.cos(b), 0.515 * math.sin(b))
        p1 = (0.72 * math.cos(b), 0.72 * math.sin(b))
        cv.stroke(lines, np.array([p0, p1], F), np.array([0.022, 0.003], F), 0.95)
    # dotted outer circle (24 dots)
    for i in range(24):
        a = (i + 0.5) / 24 * TAU + 0.13
        cx, cy = 0.8 * math.cos(a), 0.8 * math.sin(a)
        if i % 2 == 0:
            continue
        d = np.sqrt((X - cx) ** 2 + (Y - cy) ** 2)
        lines = np.maximum(lines, 0.9 * clip01(0.5 - (d - 0.014) / px))
    # soft corona behind the lines and a faint sun disc inside the ring
    corona = 0.32 * np.exp(-((r - 0.47) / 0.13) ** 2) + 0.18 * np.exp(-(r / 0.3) ** 2)
    grain = n01(fbm2(th / TAU * 24, r * 4, 3, px=24, seed=seed + 3), 1.4)
    corona = corona * (0.7 + 0.6 * grain)
    a = clip01(np.maximum(lines, corona)) * smoothstep(0.98, 0.93, r)
    lum = clip01(0.72 + 0.28 * lines)
    return finish(lum, a, size, size)


# --------------------------------------------------------------------------------------------------
# solar smoke wisp (flipbook)
# --------------------------------------------------------------------------------------------------
@recipe("flipbook", grid=(4, 4), use="DEMO-EXPLOSION translucent rim-lit smoke wisp: hot tongue -> billow with bright rim "
        "and darker core -> torn wisps that erode.",
        roblox=pe("Grid4x4", "OneShot", (0.1, 0.3), {"Lifetime": "1.2-2.4", "Transparency": ">= 0.35"}),
        tint=(1.0, 0.6, 0.25))
def sb_flare_wisp_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        blobs = make_blobs(rng, 8, (0.2, 0.16), (0.26, 0.38))
        s = 0.95 + 0.4 * ease_out(t, 2.0)
        rise = 0.06 * t
        # curl: rotate the domain a little more with age so the puff turns into a curling wisp
        ang = 0.5 * t
        cx, sx = math.cos(ang), math.sin(ang)
        Xr, Yr = X * cx - Y * sx, X * sx + Y * cx
        d = puff_density(Xr, Yr, blobs, s, rise, t * 1.3, seed, warp=0.25 + 0.35 * t, billow=0.8, freq=2.4)
        r = np.sqrt(X * X + (Y - rise) ** 2)
        th = np.arctan2(Y - rise, X)
        # torn fibres at the edge, stronger with age (the "broken up" read)
        fib = fbm2(th / TAU * 9 + 0.8 * fbm2(X * 1.7, Y * 1.7, 2, seed=seed + 5), r * 2.2 - t, 3, px=9,
                   seed=seed + 6, kind="ridged")
        edge = smoothstep(0.5, 0.0, d)
        d = d + edge * ((0.35 + 0.4 * t) * fib - 0.25)
        # erosion: holes open from mid-life
        en = n01(fbm3(X * 3.4 / s, (Y - rise) * 3.4 / s, t * 1.4 + 3, 4, seed=seed + 9), 1.9)
        d = erode_density(d, en, 0.85 * float(smoothstep(0.25, 1.0, t)) ** 1.8)
        d = d * smoothstep(0.93, 0.8, r)
        alpha = smoothstep(0.0, 0.28, d) * (0.92 - 0.15 * t)
        # lighting: rim bright (low density band), interior darker, lit from below-centre (the fire under it)
        T = self_shadow(d, res, steps=4, k=0.45)
        rim = smoothstep(0.38, 0.05, d)
        # billow creases: darker folds inside the body give it volume
        crease = fbm3(Xr * 4.0 / s, (Yr - rise) * 4.0 / s, t + 11, 3, seed=seed + 12, kind="ridged")
        under = smoothstep(0.3, -0.6, Y - rise) * smoothstep(0.75, 0.0, r)
        hot = 0.45 * (1.0 - t) ** 2   # young frames are hot all over
        lum = 0.3 + 0.62 * rim + 0.22 * T - 0.18 * crease * (1 - rim) + 0.18 * under + hot
        return rgba(clip01(lum), alpha)

    return build_sheet(frame, 4, size, ss, seed)


# --------------------------------------------------------------------------------------------------
# corona strip (dome / ring surface)
# --------------------------------------------------------------------------------------------------
@recipe("strip", axis="u", use="DEMO-EXPLOSION corona: flame tongues rising from a hot base line (image bottom). "
        "Kit.surface on dome (V rim -> pole) and ring_flat (V inner -> outer).",
        roblox=beam("Wrap", (1.0, 1.0), {"SurfaceAppearance.Emissive": "4-10"}), tint=(1.0, 0.7, 0.25))
def sb_corona_strip(seed=0, w=1024, h=256, ss=2, tongues=10):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    v = (V + 1.0) * 0.5                    # 0 at the bottom (base), 1 at the top
    # tongue height varies along U (periodic): 10 tongues with noisy heights
    k = tongues
    # domain warp along U grows with height: tongues lean and curl instead of standing as a saw edge
    warp = 0.06 * fbm2(U * k * 1.5, v * 2.5, 3, px=int(k * 1.5), seed=seed + 7) * (0.2 + 1.6 * v)
    Uw = U + warp
    ph = Uw * k
    lobe = 0.5 + 0.5 * np.cos((ph - np.floor(ph) - 0.5) * TAU)            # 1 at the tongue centre
    ph2 = Uw * (k * 2 + 3)
    lobe2 = 0.5 + 0.5 * np.cos((ph2 - np.floor(ph2) - 0.5) * TAU)
    hvar = n01(noise1(U * k, period=k, seed=seed + 1, octaves=2), 2.2)
    height = 0.18 + 0.62 * lobe ** 2.2 * (0.35 + 0.65 * hvar) + 0.14 * lobe2 ** 3
    # turbulent edge: flames flicker and tear
    turb = fbm2(U * k * 3, v * 4.0, 4, px=k * 3, seed=seed + 2)
    flame = smoothstep(height + 0.05, height - 0.1, v + 0.16 * turb * (0.3 + v))
    streak = fbm2(U * k * 3, v * 1.2, 3, px=k * 3, seed=seed + 3, kind="ridged") ** 2
    base = np.exp(-((v - 0.06) / 0.05) ** 2)
    body = flame * (0.55 + 0.45 * streak) * smoothstep(0.0, 0.05, v)
    a = clip01(np.maximum(body, base)) * smoothstep(1.0, 0.92, v)
    lum = clip01(0.55 + 0.45 * np.maximum(base, smoothstep(0.6, 0.0, v / np.maximum(height, 0.05))))
    return finish(lum, a, w, h)


# --------------------------------------------------------------------------------------------------
# haze ring (revision 3): the travelling tail
# --------------------------------------------------------------------------------------------------
@recipe("single", use="DEMO-EXPLOSION tail: a soft, broken haze ring seen from above. Sharper leading (outer) edge, a long "
        "thinning inner trail, radial combed wisps and fine specks inside the band, empty centre. Flat ground particle "
        "(VelocityPerpendicular) that keeps expanding along the floor while it fades.",
        roblox=pe(light=(0.3, 0.6), extra={"Orientation": "VelocityPerpendicular", "Size": "18 -> 70 studs over 2 s"}),
        tint=(1.0, 0.72, 0.32))
def sb_haze_ring(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    u = th / TAU
    r0 = 0.70
    # asymmetric band: the outer (leading) edge falls off fast, the inner side trails back toward the centre
    inner = np.exp(-((r - r0) / 0.24) ** 2)
    outer = np.exp(-((r - r0) / 0.075) ** 2)
    band = np.where(r < r0, inner, outer)
    # the leading edge wobbles: the ring is not a circle
    wob = 0.035 * fbm2(u * 7, 0.0 * r + 3.1, 3, px=7, seed=seed + 1)
    band = np.where(r < r0 + wob, np.exp(-((r - r0 - wob) / 0.24) ** 2), np.exp(-((r - r0 - wob) / 0.075) ** 2))
    # radial combing: wisps stretched along the travel direction (outward)
    comb = n01(fbm2(u * 46, r * 1.6, 4, px=46, seed=seed + 2, kind="ridged"), 1.3)
    # large gaps: the haze is broken into 5-7 drifting banks, never a closed neon ring
    banks = smoothstep(0.32, 0.62, n01(fbm2(u * 6, r * 1.2, 3, px=6, seed=seed + 3), 1.6))
    haze = band * (0.35 + 0.65 * comb) * (0.25 + 0.75 * banks)
    # fine specks inside the band (two sizes), denser on the leading edge
    specks = cv.zeros()
    for k, (cells, rad, gain) in enumerate(((34, 0.16, 1.0), (60, 0.13, 0.85))):
        f1, _, cid = worley(X * cells / 2 + 64, Y * cells / 2 + 64, cells + 128, cells + 128, seed=seed + 10 + k)
        gate = hash01(cid, seed=seed + 20 + k) < 0.55
        dot = smoothstep(rad, rad * 0.35, f1) * gate
        specks = np.maximum(specks, gain * dot)
    specks = specks * smoothstep(0.0, 0.25, np.where(r < r0, inner, np.exp(-((r - r0) / 0.12) ** 2)))
    a = clip01(np.maximum(0.8 * haze, specks)) * smoothstep(0.98, 0.9, r) * smoothstep(0.12, 0.3, r)
    lum = clip01(0.6 + 0.25 * comb * band + 0.4 * specks)
    return finish(lum, a, size, size)


# --------------------------------------------------------------------------------------------------
# outlined flame lick (revision 4): the ragged second ring thrown past the fireball at the bloom
# --------------------------------------------------------------------------------------------------
# Three values inside one sprite (the slash builder's round-3 finding): a white-gold core, a gold / amber body, a rust
# outline band and a thin amber rim outside it, so the lick reads as an outlined shape on the sky, on a light floor
# (rust edge) and on black (amber rim).  Coloured texture: tint white, LE 0, Brightness 1.
GOLDW = np.array([1.0, 0.96, 0.82], np.float32)
GOLD = np.array([1.0, 0.76, 0.24], np.float32)
AMBER = np.array([1.0, 0.50, 0.10], np.float32)
RUST = np.array([0.42, 0.11, 0.05], np.float32)
RIMC = np.array([0.95, 0.42, 0.10], np.float32)


def _mixc(c0, c1, t):
    t = np.asarray(t, np.float32)[..., None]
    return c0 * (1 - t) + c1 * t


@recipe("flipbook", grid=(4, 4), use="DEMO-EXPLOSION r4 outlined flame lick thrown past the fireball: a torn blob with three "
        "tongues, white-gold core, gold/amber body, rust outline, thin amber rim; core shrinks, body cools and tears over life. "
        "Coloured: tint white, LE 0, Brightness 1.", roblox=pe("Grid4x4", "OneShot", (0.0, 0.0)))
def sb_lick_4x4(seed=0, size=1024, ss=2):
    from ..core import coords, resolve, bleed
    res = size // 4 * ss
    rng0 = np.random.default_rng(seed + 303)
    # three tongues reaching roughly one way (up in the image), different lengths, one short one to the side
    tongues = [(math.pi / 2 + rng0.uniform(-0.25, 0.25), 0.50, 0.30),
               (math.pi / 2 + 0.75 + rng0.uniform(-0.15, 0.15), 0.38, 0.26),
               (math.pi / 2 - 0.85 + rng0.uniform(-0.15, 0.15), 0.32, 0.24),
               (-math.pi / 2 + rng0.uniform(-0.4, 0.4), 0.10, 0.5)]

    def frame(t, rng):
        X, Y = coords(res)
        grow = 0.70 + 0.30 * (1 - (1 - min(1.0, t / 0.3)) ** 3)
        # organic warp (stronger with age: the lick curls and tears)
        wx = fbm2(X * 2.2 + 3.1, Y * 2.2 - t * 0.8, 3, seed=seed + 1)
        wy = fbm2(X * 2.2 - 7.3, Y * 2.2 + t * 0.8, 3, seed=seed + 2)
        Xw = X + (0.07 + 0.08 * t) * wx
        Yw = Y + (0.07 + 0.08 * t) * wy + 0.05 * t
        r = np.sqrt(Xw * Xw + Yw * Yw)
        th = np.arctan2(Yw, Xw)
        R = np.full_like(r, 0.40)
        for a, L, w in tongues:
            d = np.abs(angdiff(th, a))
            R = R + L * np.exp(-(d / w) ** 2)
        R = R * grow * (1 + 0.10 * fbm2(np.cos(th) * 3 + seed, np.sin(th) * 3, 3, seed=seed + 4))
        R = np.minimum(R, 0.93)
        u = r / np.maximum(R, 1e-3)                       # 0 centre .. 1 edge
        core = 0.30 * (1 - t) ** 1.3 + 0.04
        rgb = _mixc(GOLD, GOLDW, 1 - smoothstep(core, core + 0.16, u))
        rgb = _mixc(rgb, AMBER, smoothstep(0.45, 0.70, u) * (0.6 + 0.4 * t))
        rgb = _mixc(rgb, AMBER, 0.35 * t * (1 - smoothstep(0.6, 0.7, u)))       # the body cools with age
        ink0 = 0.74 - 0.06 * t
        rgb = _mixc(rgb, RUST, smoothstep(ink0 - 0.04, ink0 + 0.02, u))
        rgb = _mixc(rgb, RIMC, smoothstep(0.92, 0.96, u))
        a = smoothstep(1.02, 0.97, u)
        # tears: holes open from the edge inward with age
        n = n01(fbm2(X * 5.0, Y * 5.0 - t, 4, seed=seed + 9), 1.6)
        thr = -0.30 + 1.25 * t ** 2.0 + 0.35 * u * smoothstep(0.35, 0.65, t)
        a = a * smoothstep(thr - 0.05, thr + 0.05, n)
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet(frame, 4, size, ss, seed)


# --------------------------------------------------------------------------------------------------
# revision 5: the honest edge.  Square ring drawings for Kit.decal on disc_planar (a decal is a flat projection through
# the top face, clipped by the disc, so r = 1 in the image IS the mesh's Scale = the damage radius).  Nothing is drawn
# past r 0.995: the drawn edge ends exactly on the radius for every opts.radius.
# --------------------------------------------------------------------------------------------------
@recipe("single", use="DEMO-EXPLOSION r5 warning edge: one crisp line at r 0.965-0.99 with a short inner glow; nothing "
        "outside r 0.995. Decal on disc_planar (Scale = damage radius); tint gold, Emissive 8-14.",
        roblox=pe(light=(1.0, 1.0)), tint=(1.0, 0.78, 0.3))
def sb_edge_line(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    px = cv.px
    line = clip01(0.5 - (np.abs(r - 0.977) - 0.012) / px)
    # 24 short ticks pointing inward (a sun-dial edge, the sigil's language), every one ends on the line
    u = th / TAU * 24
    tick = np.exp(-((u - np.round(u)) / 0.05) ** 2) * smoothstep(0.90, 0.95, r) * (r < 0.97)
    glow = 0.45 * np.exp(-((r - 0.965) / 0.035) ** 2) * (r < 0.977)
    a = clip01(np.maximum(np.maximum(line, 0.85 * tick), glow)) * (r < 0.995)
    lum = clip01(0.75 + 0.25 * line)
    return finish(lum, a, size, size)


@recipe("single", use="DEMO-EXPLOSION r5 dark outline of the edge (r 0.95-0.995, ragged inside): tint maroon, LE 0, no "
        "emissive; keeps the edge readable on a light floor.", roblox=pe(light=(0.0, 0.0)), tint=(0.3, 0.05, 0.05))
def sb_edge_ink(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    px = cv.px
    rag = 0.012 * fbm2(th / TAU * 40, r * 0.0 + 1.7, 3, px=40, seed=seed + 31)
    band = smoothstep(0.945 + rag - px, 0.952 + rag + px, r) * clip01((0.995 - r) / px + 0.5)
    a = clip01(band)
    lum = np.full_like(r, 1.0)
    return finish(lum, a, size, size)


@recipe("single", use="DEMO-EXPLOSION r5 hit edge: the shock front landing on the radius. A hot line at r 0.95-0.985, "
        "flame tongues trailing INWARD (the fire behind a front that has stopped) to r ~0.76, fine specks in the band; "
        "nothing outside r 0.99. Decal on disc_planar (Scale = damage radius), tint gold-white, Emissive 10-14.",
        roblox=pe(light=(1.0, 1.0)), tint=(1.0, 0.85, 0.5))
def sb_edge_flare(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    r, th = polar(X, Y)
    px = cv.px
    u = th / TAU
    hot = clip01(0.5 - (np.abs(r - 0.968) - 0.016) / px)
    # tongues: 56 around, noisy lengths, leaning a little (the ring spins slowly), turbulent edges
    k = 34
    warp = 0.35 * fbm2(u * k * 0.6, r * 3.0, 3, px=int(k * 0.6), seed=seed + 41)
    ph = (u * k + warp * (1.0 - r) * 6.0)
    lobe = 0.5 + 0.5 * np.cos((ph - np.floor(ph) - 0.5) * TAU)
    ph2 = (u * 89 + 0.7 * warp)
    lobe2 = 0.5 + 0.5 * np.cos((ph2 - np.floor(ph2) - 0.5) * TAU)
    hvar = n01(noise1(u * k, period=k, seed=seed + 42, octaves=3), 2.6)
    # few long tongues, many short ones, irregular (a regular saw edge reads as teeth)
    length = 0.025 + 0.20 * lobe ** 3.5 * hvar ** 1.5 + 0.06 * lobe2 ** 4 * (1 - hvar)
    depth = (0.95 - r)                                     # 0 at the hot line, grows inward
    turb = fbm2(u * k * 2.5, r * 9.0, 4, px=int(k * 2.5), seed=seed + 43)
    flame = smoothstep(length + 0.02, length - 0.03, depth + 0.035 * turb) * (r < 0.955)
    streak = fbm2(u * k * 3, r * 2.0, 3, px=k * 3, seed=seed + 44, kind="ridged") ** 1.5
    body = flame * (0.55 + 0.45 * streak)
    # a faint warm wash behind the tongues (the floor lit by the front) so the band reads as one shape at range
    wash = 0.14 * smoothstep(0.80, 0.95, r) * (r < 0.97)
    specks = cv.zeros()
    f1, _, cid = worley(X * 40 + 64, Y * 40 + 64, 208, 208, seed=seed + 45)
    gate = hash01(cid, seed=seed + 46) < 0.35
    specks = smoothstep(0.14, 0.05, f1) * gate * smoothstep(0.78, 0.86, r) * (r < 0.95)
    a = clip01(np.maximum(np.maximum(hot, body), np.maximum(wash, 0.9 * specks))) * (r < 0.99)
    lum = clip01(0.55 + 0.45 * np.maximum(hot, smoothstep(0.12, 0.0, depth)) + 0.2 * specks)
    return finish(lum, a, size, size)


# --------------------------------------------------------------------------------------------------
# revision 6: mass and motion inside the edge
# --------------------------------------------------------------------------------------------------
def _edge_band(m, res_px, width_px):
    """Inner outline band of a mask m (0..1): 1 within ~width_px of any edge (outer edge AND hole edges)."""
    from ..core import blur
    b = blur(m.astype(F), max(1.0, width_px * 0.6))
    return clip01(m * (1.0 - smoothstep(0.52, 0.86, b)))


def _rgba_img(rgb, a, out_w, out_h):
    from ..core import resolve, bleed
    img = np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)
    return bleed(resolve(img, out_w, out_h))


@recipe("strip", axis="u", use="DEMO-EXPLOSION r6 prominence loop: two braided hot strands with flame wisps peeling off "
        "both edges and trailing back along U, white-gold core, gold/amber body, rust outline, thin amber rim. Coloured: "
        "Beam LE 0, tint white. U runs along the beam (tiles), alpha 0 on the top and bottom rows.",
        roblox=beam("Wrap", (0.0, 0.3), {"TextureSpeed": "1-2.5", "TextureLength": "4-6", "FaceCamera": True}))
def sb_prominence_strip(seed=0, w=1024, h=256, ss=2):
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    U, V = np.array(U), np.array(V)
    TWO = TAU
    # two strands braiding round each other, 3 crossings per tile; their wobble is noisy but periodic in U
    wob = 0.05 * fbm2(U * 6, V * 0.0 + 1.3, 3, px=6, seed=seed + 61)
    c1 = 0.22 * np.sin(TWO * 3 * U) + wob
    c2 = -0.22 * np.sin(TWO * 3 * U + 0.4) - wob
    wdt = 0.15 + 0.05 * n01(noise1(U * 9, period=9, seed=seed + 62, octaves=2), 1.6)
    d = np.minimum(np.abs(V - c1), np.abs(V - c2))
    # envelope: flame wisps peeling off the edges, leaning back along U (the matter flows toward +U)
    k = 7
    turb = fbm2(U * k * 3 + V * 1.5, V * 3.0, 4, px=k * 3, seed=seed + 63)
    ph = U * k + 0.6 * np.abs(V)                                   # leaning tongues
    lobe = 0.5 + 0.5 * np.cos((ph - np.floor(ph) - 0.5) * TWO)
    hvar = np.where(V > 0, n01(noise1(U * k, period=k, seed=seed + 71, octaves=2), 2.0),
                    n01(noise1(U * k, period=k, seed=seed + 64, octaves=2), 2.0))     # each side its own tongues
    reach = wdt + 0.06 + 0.34 * lobe ** 3 * hvar
    un = (d + 0.07 * turb) / reach                                  # 0 at a strand centre .. 1 at the edge
    m = smoothstep(1.03, 0.97, un) * smoothstep(0.98, 0.86, np.abs(V))
    # tears: small holes in the outer half of the envelope
    hole = n01(fbm2(U * 40, V * 7, 3, px=40, seed=seed + 65), 1.7)
    m = m * (1 - smoothstep(0.55, 0.62, hole) * smoothstep(0.45, 0.75, un))
    core = 1 - smoothstep(0.10, 0.30, d / wdt)
    rgb = _mixc(GOLD, GOLDW, core)
    rgb = _mixc(rgb, AMBER, smoothstep(0.35, 0.65, un) * (1 - core))
    band = _edge_band(m, W, 7 * ss)
    rgb = _mixc(rgb, RUST, band)
    rgb = _mixc(rgb, RIMC, _edge_band(m, W, 2.0 * ss) * 0.55)          # thin amber rim outside the rust band
    # r6b: a Roblox Beam draws the image's VERTICAL axis along its length (Play test 2026-12-04, three coloured beams:
    # a 1024x256 strip with Wrap TextureLength 20 showed the strands ACROSS the beam, d2vb notes).  Saved rotated:
    # 256 wide x 1024 tall, strands running down the image.
    img = _rgba_img(rgb, m, w, h)
    return np.ascontiguousarray(np.rot90(img, 1))


def _bloom_wall(seed, w, h, ss, torn):
    """Fire wall for the dome's surface (U around, one repeat = the whole circle, so the envelope is asymmetric; V rim
    (image bottom) -> pole (image top)).  torn 0..1: how far the wall has opened (holes, broken tongues, pieces)."""
    W, H = w * ss, h * ss
    U, V = strip_uv(W, H)
    U, V = np.array(U), np.array(V)
    v = (V + 1.0) * 0.5
    TWO = TAU
    # asymmetric height: one side of the bloom climbs higher than the other (a slow cosine + a second lobe)
    env = 0.26 + 0.10 * (0.5 + 0.5 * np.cos(TWO * (U - 0.18))) + 0.05 * (0.5 + 0.5 * np.cos(TWO * 2 * (U - 0.61)))
    hgt = np.array(env)
    # three sizes of tongue, irregular heights (a regular saw edge reads as teeth)
    for n, amp, sharp, sd in ((5, 0.30, 3.0, 71), (11, 0.15, 2.5, 72), (23, 0.07, 2.0, 73)):
        wu = U + 0.02 * fbm2(U * n * 2, v * 2, 2, px=n * 2, seed=seed + sd)
        ph = wu * n
        lobe = 0.5 + 0.5 * np.cos((ph - np.floor(ph) - 0.5) * TWO)
        hv = n01(noise1(U * n, period=n, seed=seed + sd + 10, octaves=2), 2.2)
        hgt = hgt + amp * lobe ** sharp * (0.25 + 0.75 * hv) * (1 + 0.35 * torn)
    # tongues lean and curl (warp grows with height)
    turb = fbm2(U * 30, v * 5.0, 4, px=30, seed=seed + 74)
    f = hgt - v - 0.05 * turb * (0.3 + 2 * v)                       # > 0 inside the wall
    m = smoothstep(-0.006, 0.006, f)
    # tears: holes open in the upper body, more when torn
    hole = n01(fbm2(U * 26, v * 6.5, 4, px=26, seed=seed + 75 + int(torn * 10)), 1.6)
    hthr = 0.70 - 0.22 * torn
    hz = smoothstep(0.10, 0.30, v) * smoothstep(-0.02, 0.10, f)     # no holes in the base, few at the very tip
    m = m * (1 - smoothstep(hthr, hthr + 0.04, hole) * hz)
    # r6b: tall slits through the lower body (a solid lower sheet read as a glass cylinder, d2va_iso_bloom6_close +0.8)
    slit = n01(fbm2(U * 38, v * 1.4, 3, px=38, seed=seed + 78), 1.6)
    sthr = 0.74 - 0.08 * torn
    m = m * (1 - smoothstep(sthr, sthr + 0.04, slit) * smoothstep(0.05, 0.14, v) * smoothstep(-0.01, 0.06, f))
    # rimmed pieces torn off above the tongues (two sizes), more when torn
    pieces = np.zeros_like(m)
    rng = np.random.default_rng(seed + 76)
    npieces = int(10 + 18 * torn)
    for i in range(npieces):
        pu = rng.uniform(0, 1)
        iu = min(W - 1, int(pu * W))
        top = float(hgt[0, iu]) if hgt.ndim == 2 else float(hgt[iu])
        pv = top + rng.uniform(0.03, 0.16 + 0.1 * torn)
        rr = rng.uniform(0.012, 0.03) * (1.6 if i % 4 == 0 else 1.0)
        du = np.abs(((U - pu + 0.5) % 1.0) - 0.5) * 4.0               # strip is 4:1, so U distances x4 ~ V units
        dv = (v - pv) * 1.0
        blobn = 0.25 * fbm2(U * 60, v * 15, 2, px=60, seed=seed + 80 + i)
        pd = np.sqrt((du / 1.3) ** 2 + dv ** 2) / rr + blobn
        pieces = np.maximum(pieces, smoothstep(1.05, 0.95, pd))
    m = np.maximum(m, pieces * smoothstep(0.98, 0.9, v))
    m = m * smoothstep(1.0, 0.93, v)
    # colours: hot base line on the floor, white-gold low, gold, amber toward the tongue tips, rust outline on every edge
    rel = clip01(v / np.maximum(hgt, 0.05))
    # r6b: gold from the foot up (white-gold only in a thin line), amber from mid height: the wall reads as fire, not glass
    rgb = _mixc(GOLDW, GOLD, smoothstep(0.0, 0.12, rel))
    rgb = _mixc(rgb, AMBER, smoothstep(0.35, 0.85, rel) * (0.75 + 0.25 * torn))
    streak = fbm2(U * 60, v * 2.0, 3, px=60, seed=seed + 77, kind="ridged") ** 2
    rgb = rgb * (0.88 + 0.12 * streak)[..., None]
    band = _edge_band(m, W, 5 * ss)
    rgb = _mixc(rgb, RUST, band * smoothstep(0.03, 0.10, v))
    base = np.exp(-((v - 0.02) / 0.018) ** 2)
    rgb = _mixc(rgb, GOLDW, clip01(0.7 * base))
    return _rgba_img(rgb, m, w, h)


@recipe("strip", axis="u", use="DEMO-EXPLOSION r6 bloom wall (Kit.surface on ring_band: U around, one repeat = the whole "
        "circle; V foot (image bottom) -> top): an asymmetric fire wall with tall slits through the lower body, with three sizes of tongue, torn holes, rimmed "
        "pieces above the tongues, rust outline on every edge, transparent above ~0.75. Coloured: tint white.",
        roblox=beam("Wrap", (0.0, 0.0), {"SurfaceAppearance.Emissive": "2-5"}))
def sb_bloom_strip(seed=0, w=2048, h=512, ss=1):
    return _bloom_wall(seed, w, h, ss, 0.3)


@recipe("strip", axis="u", use="DEMO-EXPLOSION r6 bloom wall, torn state (same layout as sb_bloom_strip, more holes, "
        "taller broken tongues, more pieces): the second, inner wall that climbs after the first opens.",
        roblox=beam("Wrap", (0.0, 0.0), {"SurfaceAppearance.Emissive": "2-5"}))
def sb_bloom_strip_torn(seed=0, w=2048, h=512, ss=1):
    return _bloom_wall(seed + 5, w, h, ss, 0.85)


@recipe("single", use="DEMO-EXPLOSION r6 ground flash: a filled disc with radial streaks and a hot rim at r 0.93-0.985, "
        "nothing past r 0.99. Decal on disc_planar (Scale = damage radius): the floor of the area lit on the hit frame.",
        roblox=pe(light=(1.0, 1.0)), tint=(1.0, 0.95, 0.8))
def sb_ground_flash(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    px = cv.px
    u = th / TAU
    streak = n01(fbm2(u * 64, r * 1.5, 4, px=64, seed=seed + 91, kind="ridged"), 1.4)
    fill = (0.55 + 0.3 * streak) * (0.75 + 0.25 * smoothstep(0.9, 0.0, r))
    rim = clip01(0.5 - (np.abs(r - 0.958) - 0.026) / px)
    a = clip01(np.maximum(fill * smoothstep(0.985, 0.93, r), rim)) * (r < 0.99)
    lum = clip01(0.85 + 0.15 * np.maximum(rim, smoothstep(0.5, 0.0, r)))
    return finish(lum, a, size, size)


UMBER = np.array([0.13, 0.075, 0.05], np.float32)
UMBER_D = np.array([0.075, 0.045, 0.035], np.float32)
EMBERRIM = np.array([1.0, 0.52, 0.16], np.float32)
DULLRIM = np.array([0.52, 0.27, 0.14], np.float32)


@recipe("flipbook", grid=(4, 4), use="DEMO-EXPLOSION r6 dark tail smoke: a near-black umber puff with a rim lit from "
        "below (hot amber in young frames, dull rust-brown later), creased body, torn edges that erode. Coloured: tint "
        "white, LE 0, Brightness 1. The tail's dark partner on light floors.",
        roblox=pe("Grid4x4", "OneShot", (0.0, 0.0), {"Lifetime": "1.2-2", "Transparency": "0.1-0.3"}))
def sb_ash_smoke_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        blobs = make_blobs(rng, 7, (0.18, 0.14), (0.24, 0.36))
        s = 0.92 + 0.38 * ease_out(t, 2.0)
        rise = 0.05 * t
        d = puff_density(X, Y, blobs, s, rise, t * 1.2, seed + 3, warp=0.2 + 0.3 * t, billow=0.8, freq=2.3)
        r = np.sqrt(X * X + (Y - rise) ** 2)
        d = d * smoothstep(0.94, 0.8, r)
        en = n01(fbm3(X * 3.1 / s, (Y - rise) * 3.1 / s, t * 1.3 + 5, 4, seed=seed + 19), 1.9)
        d = erode_density(d, en, 0.8 * float(smoothstep(0.3, 1.0, t)) ** 1.7)
        a = smoothstep(0.0, 0.22, d) * (0.96 - 0.12 * t)
        crease = fbm3(X * 4.2 / s, (Y - rise) * 4.2 / s, t + 21, 3, seed=seed + 22, kind="ridged")
        rgb = _mixc(UMBER, UMBER_D, clip01(0.4 * crease + 0.5 * t))
        # rim: the low-density band (outline of the puff) plus the underside, lit by the fire below
        rim = smoothstep(0.36, 0.04, d) * (a > 0.02)
        # image Y is +1 at the top (Canvas): the underside is Y < rise
        under = smoothstep(0.1, -0.7, Y - rise)
        rc = _mixc(EMBERRIM, DULLRIM, smoothstep(0.1, 0.7, t))
        rgb = _mixc(rgb, rc, clip01(1.2 * rim * (0.55 + 0.45 * under)) * (1.0 - 0.4 * t))
        return np.concatenate([np.clip(rgb, 0, 1), clip01(a)[..., None]], axis=2).astype(F)

    return build_sheet(frame, 4, size, ss, seed)


NAMES = ["sb_sun_crown", "sb_flare_wisp_4x4", "sb_corona_strip", "sb_haze_ring", "sb_lick_4x4",
         "sb_edge_line", "sb_edge_ink", "sb_edge_flare",
         "sb_prominence_strip", "sb_bloom_strip", "sb_bloom_strip_torn", "sb_ground_flash", "sb_ash_smoke_4x4"]
TINTS = {"sb_sun_crown": (1.0, 0.78, 0.3), "sb_flare_wisp_4x4": (1.0, 0.55, 0.22), "sb_corona_strip": (1.0, 0.7, 0.25),
         "sb_haze_ring": (1.0, 0.72, 0.32), "sb_lick_4x4": (1.0, 1.0, 1.0), "sb_edge_line": (1.0, 0.78, 0.3),
         "sb_edge_ink": (0.3, 0.05, 0.05), "sb_edge_flare": (1.0, 0.85, 0.5),
         "sb_prominence_strip": (1.0, 1.0, 1.0), "sb_bloom_strip": (1.0, 1.0, 1.0), "sb_bloom_strip_torn": (1.0, 1.0, 1.0),
         "sb_ground_flash": (1.0, 0.95, 0.8), "sb_ash_smoke_4x4": (1.0, 1.0, 1.0)}


def main():
    from PIL import Image
    from ..core import save_png, to_u8
    here = os.path.dirname(os.path.abspath(__file__))
    out = os.path.normpath(os.path.join(here, "..", "..", "..", "..", "assets", "textures", "demo_explosion"))
    os.makedirs(out, exist_ok=True)
    rows = []
    import sys
    only = [a for a in sys.argv[1:] if a in NAMES]   # python -m vfxtex.recipes.demo_explosion sb_haze_ring
    for n in (only or NAMES):
        img = globals()[n](seed=21)
        save_png(os.path.join(out, n + ".png"), img)
        rgb, a = img[..., :3], img[..., 3:4]
        tint = np.array(TINTS[n], F)
        on_black = rgb * tint * a
        sky = np.zeros_like(rgb)
        sky[..., 0], sky[..., 1], sky[..., 2] = 0.55, 0.75, 0.95
        on_sky = sky * (1 - a) + rgb * tint * a
        grey = np.full_like(rgb, 0.5)
        on_grey = grey * (1 - a) + rgb * tint * a
        row = np.concatenate([on_black, on_grey, on_sky], axis=1)
        # rows to a common width
        from cv2 import resize, INTER_AREA
        hh = int(row.shape[0] * 1536 / row.shape[1])
        rows.append(resize(row, (1536, hh), interpolation=INTER_AREA))
        print(n, img.shape, "alpha mean %.3f" % float(a.mean()))
    sheet = np.concatenate(rows, axis=0)
    Image.fromarray(to_u8(sheet)).convert("RGB").save(os.path.join(out, "_preview.jpg" if not only else "_preview_" + "_".join(only) + ".jpg"), quality=90)
    print("wrote", out)


if __name__ == "__main__":
    main()
