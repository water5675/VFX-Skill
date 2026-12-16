"""Slash arcs, sweeps, toon slashes and speed lines."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, rotate, fbm2, noise1, n01, erode,
                    blur, finish, rgba, ease_out, ease_in)
from ..flipbook import build_sheet
from . import recipe, pe, beam


def _taper(sl, head=0.68, b=0.85):
    a = head * b / (1.0 - head)
    sl = np.clip(sl, 0.0, 1.0)
    peak = (head ** a) * ((1 - head) ** b)
    return (sl ** a) * ((1 - sl) ** b) / peak


def _arc_params(rng, R=0.72, width=0.26):
    return dict(R=R * rng.uniform(0.97, 1.03), cx=rng.uniform(-0.04, 0.04), cy=-0.12 + rng.uniform(-0.03, 0.03),
                a0=math.radians(-28 + rng.uniform(-6, 6)), span=math.radians(212 + rng.uniform(-10, 10)),
                width=width * rng.uniform(0.92, 1.08), squash=0.7 + rng.uniform(-0.04, 0.04),
                rot=rng.uniform(-0.12, 0.12), head=0.66 + rng.uniform(-0.04, 0.04))


def crescent(cv, P, s_lo=0.0, s_hi=1.0, erosion=0.0, thin=1.0, toon=False, seed=0, cut=True):
    """Crescent swoosh. Returns (lum, alpha) at canvas resolution."""
    X, Y = rotate(cv.X - P["cx"], cv.Y - P["cy"], P["rot"])
    Y = Y / P["squash"]
    r, th = polar(X, Y)
    s = np.mod(th - P["a0"], TAU) / P["span"]
    valid = s <= 1.0
    span = max(1e-4, s_hi - s_lo)
    sl = (s - s_lo) / span
    inwin = valid & (sl >= 0) & (sl <= 1)
    prof = np.where(inwin, _taper(sl, P["head"]), 0.0).astype(F)
    sc = np.where(valid, s, 0.0).astype(F)
    nR = noise1(sc * 3.0, seed=seed)
    nW = noise1(sc * 5.0, seed=seed + 1)
    Re = P["R"] * (1.0 + 0.022 * nR)
    W = P["width"] * thin * prof * (1.0 + 0.28 * nW) + 1e-5
    depth = Re - r
    d = depth / W
    px = cv.px / P["squash"]
    outer = clip01(depth / px + 0.5) * inwin
    rid = fbm2(sc * 4.0, r * 46.0, 3, seed=seed + 5, kind="ridged")
    rid2 = fbm2(sc * 9.0, r * 90.0, 2, seed=seed + 9, kind="ridged")
    if not toon:
        streak = smoothstep(0.2, 0.8, 0.65 * rid + 0.35 * rid2)
        # streaks reach further in than the body: ragged, filamented inner edge
        inner = clip01(1.0 - d / (0.62 + 0.55 * streak)) ** 0.8
        mixk = smoothstep(0.05, 0.45, d)
        alpha = outer * inner * (1.0 - mixk + mixk * (0.2 + 0.8 * streak))
        lum = 0.52 + 0.48 * np.exp(-np.clip(d, 0, 50) * 4.0) + 0.2 * streak * mixk
        # thin echo filaments inside the main body
        for k, (off, a, b, wd) in enumerate(((1.22, 0.2, 0.92, 0.0045), (1.5, 0.38, 0.86, 0.003))):
            pe_ = np.where(valid, _taper((sl - a) / (b - a), 0.7), 0.0) * ((sl > a) & (sl < b))
            rr = Re - P["width"] * thin * prof * off
            line = clip01((wd * (0.3 + 0.7 * pe_) - np.abs(r - rr)) / px + 0.5) * pe_
            alpha = np.maximum(alpha, line * (0.75 - 0.2 * k))
            lum = np.maximum(lum, line * 0.9)
        noise_mix = 0.55 * n01(fbm2(sc * 7.0, r * 14.0, 3, seed=seed + 13), 1.6) + 0.45 * clip01(sl)
        alpha = erode(alpha, noise_mix, erosion, soft=0.12)
    else:
        body = outer * clip01((W - depth) / px + 0.5)
        lum = np.where(d < 0.36, 1.0, 0.74).astype(F)
        if cut:
            g_prof = np.where(inwin, _taper((sl - 0.1) / 0.78, 0.6), 0.0) * ((sl > 0.1) & (sl < 0.88))
            gap_half = 0.055 * g_prof
            gap = clip01((gap_half - np.abs(d - 0.36)) * W / px + 0.5) * (g_prof > 0.02)
            body = body * (1.0 - gap)
        # inner sliver
        s_prof = np.where(valid, _taper((sl - 0.3) / 0.62, 0.7), 0.0) * ((sl > 0.3) & (sl < 0.92))
        rr = Re - P["width"] * thin * prof * 1.3
        sw = P["width"] * thin * 0.16 * s_prof
        sliver = clip01((sw - np.abs(r - rr + sw)) / px + 0.5) * (s_prof > 0.01)
        alpha = np.maximum(body, sliver)
        lum = np.where(sliver > body, 0.86, lum)
        noise_mix = 0.5 * n01(fbm2(sc * 6.0, r * 10.0, 2, seed=seed + 13), 1.8) + 0.5 * clip01(sl)
        alpha = erode(alpha, noise_mix, erosion, soft=0.015)
    return lum.astype(F), alpha.astype(F)


def _with_glow(cv, lum, alpha, amount=0.3, sigma_frac=0.012):
    g = blur(alpha, sigma_frac * cv.h)
    a2 = np.maximum(alpha, g * amount)
    lum2 = np.where(alpha > 0.02, lum, 0.85)
    return lum2, a2


@recipe("single", use="Single crescent slash swoosh; sword swings, claw arcs.",
        roblox=pe(light=(0.6, 1.0), extra={"Size": "4-8 studs", "Lifetime": "0.15-0.3", "Rotation": "random or aligned to swing"}),
        tint=(0.75, 0.9, 1.0))
def slash_arc(seed=0, size=1024, ss=2):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    P = _arc_params(rng, R=0.8, width=0.3)
    P["cy"] = -0.2
    lum, a = crescent(cv, P, seed=seed)
    lum, a = _with_glow(cv, lum, a)
    return finish(lum, a, size, size)


@recipe("flipbook", grid=(4, 4), use="One-shot slash: wipes in along the arc, holds, erodes from the tail.",
        roblox=pe("Grid4x4", "OneShot", (0.6, 1.0), {"Lifetime": "0.25-0.35", "FlipbookFramerate": "auto (OneShot fits lifetime)"}),
        tint=(0.75, 0.9, 1.0))
def slash_sweep_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        P = _arc_params(rng, R=0.76, width=0.36)
        s_hi = 0.4 + 0.6 * ease_out(t / 0.3, 2.5)
        s_lo = 0.72 * ease_in((t - 0.4) / 0.6, 1.5) if t > 0.4 else 0.0
        thin = (1.0 + 0.15 * (1 - ease_out(t / 0.25))) * (1.0 - 0.4 * smoothstep(0.35, 1.0, t))
        er = 0.8 * float(smoothstep(0.4, 1.0, t)) ** 1.5
        lum, a = crescent(cv, P, s_lo, s_hi, er, thin, seed=seed)
        lum = lum * (1.0 - 0.3 * float(smoothstep(0.5, 1.0, t)))
        lum, a = _with_glow(cv, lum, a, 0.22 * (1 - 0.6 * t))
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(4, 4), use="Anime toon slash: hard edges, inner cut line, breaks into hard chunks.",
        roblox=pe("Grid4x4", "OneShot", (0.3, 1.0), {"Lifetime": "0.25-0.35"}), tint=(1.0, 0.95, 0.7))
def slash_toon_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        P = _arc_params(rng, width=0.28)
        P["head"] = 0.72
        s_hi = 0.35 + 0.65 * ease_out(t / 0.22, 3)
        s_lo = 0.85 * ease_in((t - 0.35) / 0.65, 1.4) if t > 0.35 else 0.0
        thin = 1.08 * (1.0 - 0.5 * smoothstep(0.3, 1.0, t))
        er = 0.88 * float(smoothstep(0.36, 1.0, t)) ** 1.3
        lum, a = crescent(cv, P, s_lo, s_hi, er, thin, toon=True, seed=seed)
        return rgba(lum, a)

    return build_sheet(frame, 4, size, ss, seed + 1)


@recipe("strip", axis="u", use="Tileable speed lines for Beams/Trails (dash scroll), wind rush, dash streaks.",
        roblox=beam("Wrap", (0.5, 1.0), {"TextureSpeed": "1-4", "TextureLength": "4-10"}), tint=(1.0, 1.0, 1.0))
def speedline_strip(seed=0, w=1024, h=256, ss=2, n=48):
    rng = np.random.default_rng(seed)
    W, H = w * ss, h * ss
    U = ((np.arange(W, dtype=F) + 0.5) / W)[None, :]
    V = (1.0 - (np.arange(H, dtype=F) + 0.5) / H * 2.0)[:, None]
    pxv = 2.0 / H
    alpha = np.zeros((H, W), F)
    lum = np.full((H, W), 0.85, F)
    for i in range(n):
        y = float(np.clip(rng.normal(0, 0.48), -0.86, 0.86))
        th = rng.uniform(0.5, 2.4) * pxv * (1.4 if rng.random() < 0.15 else 1.0)
        k = int(rng.integers(2, 7))
        nn = noise1(U[0] * k, period=k, seed=seed * 50 + i, octaves=2)
        thr = rng.uniform(-0.05, 0.35)
        dash = smoothstep(thr, thr + 0.3, nn)[None, :]
        th_eff = th * (0.25 + 0.75 * dash)
        prof = clip01((th_eff - np.abs(V - y)) / pxv + 0.5)
        b = rng.uniform(0.4, 1.0) * (1.0 - 0.45 * abs(y))
        line = prof * dash * b
        np.maximum(alpha, line, out=alpha)
        lum = np.where(line > 0.5 * b, np.maximum(lum, 0.9 + 0.1 * b), lum)
    haze = 0.07 * np.exp(-(V / 0.45) ** 2) * (0.6 + 0.4 * n01(noise1(U[0] * 3, 3, seed + 3)))[None, :]
    alpha = np.maximum(alpha, np.broadcast_to(haze, alpha.shape))
    return finish(lum, alpha, w, h)


@recipe("flipbook", grid=(4, 4), use="One-shot zip lines: horizontal streaks stretch in and collapse to the right.",
        roblox=pe("Grid4x4", "OneShot", (0.5, 1.0), {"Lifetime": "0.2-0.4", "Orientation": "VelocityParallel or FacingCamera"}),
        tint=(1.0, 1.0, 1.0))
def speedline_4x4(seed=0, size=1024, ss=2, n=15):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        X, Y = cv.X, cv.Y
        alpha = cv.zeros()
        for i in range(n):
            y = float(np.clip(rng.normal(0, 0.3), -0.75, 0.75))
            a = rng.uniform(-0.85, 0.25)
            delay = rng.uniform(0.0, 0.18)
            hw = rng.uniform(0.006, 0.02) * (1.6 if i == 0 else 1.0)
            b = rng.uniform(0.55, 1.0)
            tt = np.clip((t - delay) / (1.0 - delay), 0, 1)
            end = 0.86
            head = a + 0.15 + (end - a - 0.15) * ease_out(min(1.0, tt * 1.7), 2.2)
            tail = a + (end - a) * ease_in(tt, 1.6)
            if head - tail < 0.01:
                continue
            s = (X - tail) / (head - tail)
            ins = (s > 0) & (s < 1)
            sp = np.clip(s, 0, 1)
            prof = (sp ** 0.7) * ((1 - sp) ** 0.3) / 0.62
            hwe = hw * prof * (1.0 - 0.5 * tt)
            cov = clip01((hwe - np.abs(Y - y)) / cv.px + 0.5) * ins
            np.maximum(alpha, cov * b * (0.4 + 0.6 * sp), out=alpha)
        lum = 0.8 + 0.2 * alpha
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed + 2)
