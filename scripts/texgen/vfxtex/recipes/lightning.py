"""Lightning bolts (random-frame sheets and tileable strips) and electric ring arcs."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, blur, finish, rgba)
from ..flipbook import build_sheet
from . import recipe, pe, beam


def bolt_points(rng, p0, p1, rough=0.2, depth=6, lim=None):
    pts = [np.array(p0, F), np.array(p1, F)]
    d = np.array(p1, F) - np.array(p0, F)
    disp = rough * float(np.hypot(*d))
    for _ in range(depth):
        new = [pts[0]]
        for a, b in zip(pts[:-1], pts[1:]):
            m = (a + b) / 2
            seg = b - a
            n = np.array([-seg[1], seg[0]], F) / (float(np.hypot(*seg)) + 1e-9)
            m = m + n * rng.uniform(-disp, disp)
            new += [m, b]
        pts = new
        disp *= 0.52
    p = np.array(pts, F)
    if lim is not None:
        p[:, 0] = np.clip(p[:, 0], -lim[0], lim[0])
        p[:, 1] = np.clip(p[:, 1], -lim[1], lim[1])
    return p


def draw_bolt(cv, target, rng, p0, p1, w0=0.011, rough=0.2, branches=4, lim=(0.87, 0.87), value=1.0, level=0):
    main = bolt_points(rng, p0, p1, rough, 6 if level == 0 else 5, lim)
    n = len(main)
    w = np.linspace(w0, w0 * 0.45, n) * (0.8 + 0.4 * rng.random(n)).astype(F)
    if level > 0:
        w[-1] = 0.0
    cv.stroke(target, main, w, value)
    d = np.array(p1, F) - np.array(p0, F)
    base_ang = math.atan2(d[1], d[0])
    L = float(np.hypot(*d))
    for _ in range(branches):
        k = int(rng.integers(n // 8, max(n // 8 + 1, int(n * 0.8))))
        ang = base_ang + rng.choice([-1, 1]) * rng.uniform(0.35, 0.9)
        bl = L * rng.uniform(0.15, 0.42) * (0.6 if level else 1.0)
        q0 = main[k]
        q1 = q0 + bl * np.array([math.cos(ang), math.sin(ang)], F)
        q1 = np.clip(q1, -np.array(lim, F), np.array(lim, F))
        if level < 1:
            draw_bolt(cv, target, rng, q0, q1, w[k] * 0.5, rough * 1.1, int(rng.integers(0, 3)), lim, value * 0.85, level + 1)
        else:
            tw = bolt_points(rng, q0, q1, rough * 1.2, 4, lim)
            cv.stroke(target, tw, np.linspace(w[k] * 0.5, 0, len(tw)), value * 0.75)
    return target


def glow_up(core, res, wrap_x=False):
    g1 = blur(core, res * 0.012, wrap_x)
    g2 = blur(core, res * 0.045, wrap_x)
    g1 = g1 / (g1.max() + 1e-6)
    g2 = g2 / (g2.max() + 1e-6)
    a = clip01(core + 0.5 * g1 + 0.28 * g2)
    lum = 0.72 + 0.28 * clip01(core * 1.5 + 0.2 * g1)
    return lum, a


@recipe("flipbook", grid=(4, 4), use="16 different branching bolts (bright core, thin forks). Use Random/Loop for flicker.",
        roblox=pe("Grid4x4", "Random", (1.0, 1.0), {"FlipbookFramerate": "20-30", "Lifetime": "0.1-0.3",
                                                    "Orientation": "FacingCameraWorldUp"}), tint=(0.6, 0.8, 1.0))
def lightning_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 1000 + i * 7 + 1)
        cv = Canvas(res)
        core = cv.zeros()
        x0, x1 = r.uniform(-0.35, 0.35), r.uniform(-0.45, 0.45)
        draw_bolt(cv, core, r, (x0, 0.86), (x1, -0.86), w0=r.uniform(0.009, 0.015), rough=r.uniform(0.16, 0.26),
                  branches=int(r.integers(2, 6)))
        lum, a = glow_up(core, res)
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("strip", axis="u", use="Tileable lightning along the length (Beam between two attachments, chain lightning).",
        roblox=beam("Wrap", (1.0, 1.0), {"TextureSpeed": "0 (swap Texture / offset randomly for flicker)"}),
        tint=(0.6, 0.8, 1.0))
def lightning_strip(seed=0, w=1024, h=256, ss=2):
    rng = np.random.default_rng(seed)
    H, W = h * ss, w * ss
    cv = Canvas(H, W, wrap_x=True)
    core = cv.zeros()
    A = cv.aspect
    y0 = rng.uniform(-0.1, 0.1)
    main = bolt_points(rng, (-A, y0), (A, y0), 0.06, 8, (A * 2, 0.62))
    n = len(main)
    wv = (0.022 * (0.75 + 0.5 * rng.random(n))).astype(F)
    cv.stroke(core, main, wv, 1.0)
    for _ in range(9):
        k = int(rng.integers(0, n - 1))
        ang = rng.choice([-1, 1]) * rng.uniform(0.3, 0.8) + (0 if rng.random() < 0.5 else math.pi)
        L = rng.uniform(0.3, 0.9)
        q0 = main[k]
        q1 = q0 + L * np.array([math.cos(ang), math.sin(ang)], F)
        q1[1] = np.clip(q1[1], -0.8, 0.8)
        br = bolt_points(rng, q0, q1, 0.22, 5, (A * 3, 0.8))
        cv.stroke(core, br, np.linspace(wv[k] * 0.5, 0, len(br)), 0.85)
    lum, a = glow_up(core, H, wrap_x=True)
    a = a * smoothstep(1.0, 0.85, np.abs(cv.Y))
    return finish(lum, a, w, h)


@recipe("flipbook", grid=(4, 4), use="Electric arcs crawling around a ring (random per frame): shields, charge-ups, stuns.",
        roblox=pe("Grid4x4", "Random", (1.0, 1.0), {"FlipbookFramerate": "20-30"}), tint=(0.55, 0.75, 1.0))
def arc_ring_4x4(seed=0, size=1024, ss=2, R=0.62):
    res = size // 4 * ss

    def frame(t, rng):
        i = int(round(t * 15))
        r = np.random.default_rng(seed * 1000 + i * 13 + 5)
        cv = Canvas(res)
        core = cv.zeros()
        for k in range(int(r.integers(3, 6))):
            a0 = r.uniform(0, TAU)
            span = r.uniform(0.7, 2.4)
            pp = bolt_points(r, (a0, R), (a0 + span, R), 0.12, 6)
            pp[:, 1] = R + np.clip((pp[:, 1] - R) * 0.55 / max(0.3, span / 2), -0.17, 0.17)
            xy = np.stack([pp[:, 1] * np.cos(pp[:, 0]), pp[:, 1] * np.sin(pp[:, 0])], 1)
            n = len(xy)
            wv = 0.009 * np.sin(np.linspace(0.15, math.pi - 0.15, n)) ** 0.5 * r.uniform(0.7, 1.2)
            cv.stroke(core, xy, wv, r.uniform(0.75, 1.0))
        lum, a = glow_up(core, res)
        rr, _ = polar(cv.X, cv.Y)
        ring = 0.16 * np.exp(-((rr - R) / 0.035) ** 2)
        a = np.maximum(a, ring)
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)
