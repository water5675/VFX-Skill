"""Shockwave rings, expanding rings, double rings and ground crack decals."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, fbm2, noise1, n01, worley, erode, blur, finish,
                    rgba, ease_out, cover)
from ..flipbook import build_sheet
from . import recipe, pe


def ring_layer(cv, r, th, R, thick, seed, breaks=-1.0, wob=0.012, trail=1.0, streaks=0.5, crisp_out=True, side=0.0,
               side_ang=2.3):
    """Thin ring with a crisp outer edge, soft inward trail, uneven thickness and optional gaps.
    side > 0 makes one side of the ring heavier (crescent-lit look)."""
    u = th / TAU
    n1 = noise1(u * 8, period=8, seed=seed)
    Re = R * (1 + wob * n1)
    tk = thick * (0.2 + 1.4 * n01(noise1(u * 5, period=5, seed=seed + 1), 1.8))
    if side > 0:
        tk = tk * ((1 - side) + side * (0.5 + 0.5 * np.cos(th - side_ang)) ** 1.5 * 1.6)
    depth = Re - r
    outer = cover(-depth, cv.px) if crisp_out else smoothstep(tk * 0.4, -tk * 0.2, -depth)
    tr = np.exp(-np.clip(depth, 0, None) / (tk * trail))
    rim = np.exp(-(np.clip(depth, 0, None) / (tk * 0.22)) ** 2)
    st = fbm2(u * 10, r * 55, 3, px=10, seed=seed + 7, kind="ridged")
    a = outer * tr * (1 - streaks + streaks * (0.35 + 0.65 * st))
    a = np.maximum(a, outer * rim)
    if breaks > -1:
        g = n01(fbm2(u * 6, 0.5 + r * 0.8, 3, px=6, seed=seed + 2), 1.7)
        a = a * smoothstep(breaks, breaks + 0.12, g)
    lum = 0.6 + 0.4 * rim
    return a, lum


@recipe("single", use="Static thick shockwave ring (scale it up with Size over lifetime): crisp outer edge, radial streak "
        "texture eating the inner edge, one heavier side, bright rim band.",
        roblox=pe(light=(0.6, 1.0), extra={"Orientation": "VelocityPerpendicular for ground rings", "Size": "0 -> 12+ studs",
                                           "Transparency": "0 -> 1 late in life"}),
        tint=(0.85, 0.92, 1.0))
def shockwave_ring(seed=0, size=1024, ss=2):
    from .hero_kit import rough_ring
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    R = 0.82
    a, lum = rough_ring(cv, r, th, R, 0.15 * R, seed, heavy=0.75, heavy_ang=2.4, wob=0.008)
    return finish(lum, a, size, size)


@recipe("flipbook", grid=(4, 4), use="One-shot expanding shock ring that thins and breaks into arcs.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.3-0.5"}), tint=(0.85, 0.92, 1.0))
def ring_expand_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        r, th = polar(cv.X, cv.Y)
        R = 0.15 + 0.68 * ease_out(t, 2.3)
        tk = 0.13 * (1 - t) ** 1.3 + 0.012
        br = -1.0 if t < 0.25 else -0.15 + 1.05 * float(smoothstep(0.25, 1.0, t))
        a, lum = ring_layer(cv, r, th, R, tk, seed, breaks=br, wob=0.02)
        if t < 0.4:
            fill = 0.3 * (1 - t / 0.4) * smoothstep(R, 0.0, r)
            a = np.maximum(a, fill)
        a = np.maximum(a, 0.25 * blur(a, res * 0.012))
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("single", use="Two concentric broken rings: aura bases, target markers, layered shockwaves.",
        roblox=pe(light=(0.6, 1.0)), tint=(0.7, 0.85, 1.0))
def ring_double(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    a1, l1 = ring_layer(cv, r, th, 0.82, 0.016, seed, breaks=0.22, trail=0.8, streaks=0.3, side=0.5, side_ang=0.6)
    a2, l2 = ring_layer(cv, r, th, 0.6, 0.06, seed + 3, breaks=0.32, trail=0.8, streaks=0.6, side=0.7, side_ang=3.6)
    a = np.maximum(a1, a2 * 0.9)
    lum = np.where(a1 > a2, l1, l2)
    a = np.maximum(a, 0.22 * blur(a, size * ss * 0.012))
    return finish(lum, a, size, size)


def _fracture(rng, p0, ang, n_seg, seg_len, kink):
    """Straight-segment crack: each segment turns by a sharp, mostly alternating kink."""
    pts = [np.asarray(p0, F)]
    a = ang
    sgn = rng.choice([-1, 1])
    for _ in range(n_seg):
        a = ang + sgn * rng.uniform(*kink)
        sgn = -sgn if rng.random() < 0.8 else sgn
        L = rng.uniform(*seg_len)
        pts.append(pts[-1] + L * np.array([math.cos(a), math.sin(a)], F))
    return np.array(pts, F)


@recipe("single", use="Ground impact decal: angular fracture cracks radiating from the hit, sharp-angled branches and a few "
        "closed plates near the centre (flat ParticleEmitter or Decal; dark or glowing Color).",
        roblox={"class": "Decal / flat ParticleEmitter", "note": "Orientation VelocityPerpendicular, Speed 0, Color dark or glowing",
                "LightEmission": [0, 0.6]}, tint=(1.0, 0.55, 0.2))
def ground_crack_decal(seed=0, size=1024, ss=2, cracks=8):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    lines = cv.zeros()
    base = rng.uniform(0, TAU)
    angs = base + (np.arange(cracks) + rng.uniform(-0.28, 0.28, cracks)) / cracks * TAU
    mains = []
    for a in angs:
        L_target = rng.uniform(0.8, 0.98)
        n_seg = int(rng.integers(3, 5))
        p = _fracture(rng, (0.0, 0.0), a, n_seg, (L_target / n_seg * 0.8, L_target / n_seg * 1.2), (0.15, 0.45))
        rr = np.hypot(p[:, 0], p[:, 1])
        if rr.max() > 0.88:
            p = p * (0.88 / rr.max())
        w = np.linspace(0.016, 0.0, len(p)) + 0.0025
        w[-1] = 0.0
        cv.stroke(lines, p, w)
        mains.append((p, w, a))
        # sharp-angled branches from the kinks
        for j in range(1, len(p) - 1):
            if rng.random() < 0.45:
                d = p[j + 1] - p[j]
                da = math.atan2(d[1], d[0]) + rng.choice([-1, 1]) * rng.uniform(math.radians(45), math.radians(80))
                bp = _fracture(rng, p[j], da, int(rng.integers(1, 3)), (0.06, 0.13), (0.05, 0.35))
                br = np.hypot(bp[:, 0], bp[:, 1])
                if br.max() > 0.88:
                    continue
                bw = np.linspace(w[j] * 0.65, 0.0, len(bp))
                cv.stroke(lines, bp, bw)
    # closed plates: straight links between neighbouring cracks near the centre
    def at_radius(p, rad):
        rr = np.hypot(p[:, 0], p[:, 1])
        for j in range(len(p) - 1):
            if rr[j] <= rad <= rr[j + 1]:
                f = (rad - rr[j]) / max(1e-6, rr[j + 1] - rr[j])
                return p[j] + (p[j + 1] - p[j]) * f
        return None
    for ring_r, prob in ((rng.uniform(0.15, 0.2), 1.0), (rng.uniform(0.3, 0.38), 0.6), (rng.uniform(0.5, 0.58), 0.25)):
        for i in range(cracks):
            if rng.random() > prob:
                continue
            pa = at_radius(mains[i][0], ring_r * rng.uniform(0.9, 1.1))
            pb = at_radius(mains[(i + 1) % cracks][0], ring_r * rng.uniform(0.9, 1.1))
            if pa is None or pb is None:
                continue
            mid = (pa + pb) / 2 * rng.uniform(1.02, 1.12)
            seg = np.array([pa, mid, pb], F)
            cv.stroke(lines, seg, np.array([0.008, 0.006, 0.008], F) * (1.25 - ring_r))
    alpha = clip01(lines)
    alpha = np.maximum(alpha, 0.14 * blur(alpha, size * ss * 0.005))
    lum = 0.82 + 0.18 * alpha
    return finish(lum, alpha, size, size)

