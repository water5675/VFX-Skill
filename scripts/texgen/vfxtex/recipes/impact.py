"""Impact bursts, spike rings, star flares, needles, glows and glints."""
from __future__ import annotations

import math
import numpy as np

from ..core import (F, TAU, Canvas, clip01, smoothstep, polar, rotate, angdiff, fbm2, noise1, noise2, n01,
                    erode, blur, finish, rgba, ease_out, ease_in, cover, sd_lens, sd_disc)
from ..flipbook import build_sheet
from . import recipe, pe


def _spike_field(r, th, px, specs):
    """specs: list of (phi, r0, r1, half_width, brightness, dash_threshold, idx). Returns alpha, core."""
    a = np.zeros_like(r)
    core = np.zeros_like(r)
    for phi, r0, r1, w, b, dthr, idx in specs:
        if r1 - r0 < 0.008 or w <= 0:
            continue
        dphi = angdiff(th, phi)
        front = np.abs(dphi) < 1.2
        perp = r * np.abs(np.sin(dphi))
        along = r * np.cos(dphi)
        s = (along - r0) / (r1 - r0)
        valid = front & (s >= 0) & (s <= 1)
        sc = np.clip(s, 0, 1)
        hw = w * (1 - sc) ** 1.15 * (0.4 + 0.6 * smoothstep(0.0, 0.18, sc)) + 1e-5
        cov = clip01((hw - perp) / px + 0.5) * valid
        if dthr > -1:
            dash = smoothstep(dthr, dthr + 0.12, noise1(sc * 5.0 + idx * 3.7, seed=idx))
            cov = cov * dash
        np.maximum(a, cov * b, out=a)
        np.maximum(core, cov * np.exp(-(perp / (hw * 0.45)) ** 2), out=core)
    return a, core


@recipe("flipbook", grid=(4, 4), use="One-shot hit burst: thin radial spikes shoot out, detach and break apart.",
        roblox=pe("Grid4x4", "OneShot", (0.7, 1.0), {"Lifetime": "0.2-0.35", "Size": "3-8 studs"}), tint=(1.0, 0.85, 0.5))
def impact_burst_4x4(seed=0, size=1024, ss=2, n=18):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        r, th = polar(cv.X, cv.Y)
        specs = []
        base = rng.uniform(0, TAU)
        for i in range(n):
            phi = base + TAU * i / n + rng.uniform(-0.12, 0.12)
            L = rng.uniform(0.5, 0.88) if i % 3 else rng.uniform(0.75, 0.88)
            w = rng.uniform(0.022, 0.05) * (1.3 if i % 4 == 0 else 1.0)
            delay = rng.uniform(0, 0.08)
            tt = float(np.clip((t - delay) / (1 - delay), 0, 1))
            r1 = 0.12 + (L - 0.12) * ease_out(tt / 0.3, 3)
            r0 = 0.06 + L * 0.9 * ease_in((tt - 0.1) / 0.9, 1.5)
            dthr = -1.0 if tt < 0.35 else -0.5 + 1.3 * float(smoothstep(0.35, 1.0, tt))
            specs.append((phi, r0, r1, w * (1 - 0.55 * tt), rng.uniform(0.75, 1.0), dthr, i + seed * 31))
        a, core = _spike_field(r, th, cv.px, specs)
        # central flash, star-edged
        if t < 0.34:
            k = 1 - t / 0.34
            edge = 0.3 * k ** 0.6 * (1 + 0.35 * noise1(th / TAU * 9, period=9, seed=seed + 4))
            fl = clip01((edge - r) / (cv.px * 3) + 0.5) * k ** 0.5
            a = np.maximum(a, fl)
            core = np.maximum(core, fl * smoothstep(edge, 0, r))
        g = blur(a, res * 0.012)
        alpha = np.maximum(a, g * 0.35)
        lum = 0.6 + 0.4 * core
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed)


@recipe("flipbook", grid=(4, 4), use="One-shot expanding ring of triangular spikes (toon ground slam, crown burst).",
        roblox=pe("Grid4x4", "OneShot", (0.4, 1.0), {"Orientation": "FacingCamera or flat via VelocityPerpendicular"}),
        tint=(1.0, 0.9, 0.55))
def spike_ring_4x4(seed=0, size=1024, ss=2, n=20):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        r, th = polar(cv.X, cv.Y)
        R = 0.2 + 0.5 * ease_out(t, 2.6)
        tips = np.zeros_like(r)
        base = rng.uniform(0, TAU)
        for i in range(n):
            phi = base + TAU * i / n + rng.uniform(-0.1, 0.1)
            aw = (math.pi / n) * rng.uniform(0.55, 0.95)
            h = rng.uniform(0.45, 1.0) * 0.27 * (1 - 0.6 * t)
            f = clip01(1 - np.abs(angdiff(th, phi)) / aw)
            np.maximum(tips, h * f ** 1.15, out=tips)
        wob = 0.012 * noise1(th / TAU * 7, period=7, seed=seed + 2)
        outer = R + wob + tips
        band = 0.07 * (1 - 0.72 * t) + 0.01
        inner = R + wob - band
        alpha = cover(r - outer, cv.px) * cover(inner - r, cv.px)
        lum = np.where(r > R + wob + 0.01, 1.0, 0.72).astype(F)
        if t > 0.3:
            nz = n01(fbm2(th / TAU * 12, r * 6, 3, px=12, seed=seed + 5), 1.7)
            alpha = erode(alpha, nz * 0.7 + 0.3 * clip01((outer - r) / 0.2), float(smoothstep(0.3, 1.0, t)) * 0.95, soft=0.02)
        fill = 0.3 * (1 - ease_out(t / 0.35)) * smoothstep(R, R * 0.2, r) if t < 0.35 else 0.0
        alpha = np.maximum(alpha, fill)
        return rgba(lum, alpha)

    return build_sheet(frame, 4, size, ss, seed + 3)


def flare(X, Y, rays, core_r=0.035, core_gain=1.0, halo=0.18):
    """rays: list of (angle, length, half_width, gain). Returns intensity."""
    r, th = polar(X, Y)
    I = np.zeros_like(r)
    for ang, L, w0, g in rays:
        d = angdiff(th, ang)
        along = r * np.cos(d)
        perp = r * np.abs(np.sin(d))
        s = np.clip(along / L, 0, 1)
        ok = (along > 0) & (along < L)
        hw = w0 * (1 - s) ** 1.5 + 1e-4
        I = np.maximum(I, ok * g * np.exp(-(perp / hw) ** 2) * (1 - s) ** 1.25)
    core = np.exp(-(r / core_r) ** 2) + 0.45 * np.exp(-(r / (core_r * 3)) ** 2)
    hal = halo * np.exp(-(r / 0.33) ** 2) * smoothstep(0.95, 0.55, r)
    return clip01(I + core_gain * core + hal)


@recipe("single", use="Star flare / lens sparkle; 4pt for glints, 6pt for magic stars.",
        roblox=pe(light=(1.0, 1.0), extra={"Size": "1-6 studs", "Rotation": "0 or slow RotSpeed"}), tint=(1.0, 0.95, 0.8))
def star_flare(seed=0, size=1024, ss=2, points=4):
    rng = np.random.default_rng(seed)
    cv = Canvas(size * ss)
    rays = []
    rot = rng.uniform(-0.06, 0.06)
    for k in range(points):
        ang = rot + TAU * k / points + (math.pi / 2 if points == 4 else 0)
        if points == 4:
            L = (0.93 if k % 2 == 1 else 0.68) * rng.uniform(0.94, 1.0)
        else:
            L = (0.9 if k % 2 == 0 else 0.62) * rng.uniform(0.92, 1.0)
        rays.append((ang, L, 0.016 * rng.uniform(0.9, 1.1), 1.0))
    sub = 4 if points == 4 else 6
    for k in range(sub):
        ang = rot + TAU * k / sub + math.pi / sub + (math.pi / 2 if points == 4 else 0)
        rays.append((ang, 0.3 * rng.uniform(0.7, 1.1), 0.007, 0.5))
    I = flare(cv.X, cv.Y, rays)
    lum = 0.72 + 0.28 * clip01(I * 1.6)
    return finish(lum, I, size, size)


@recipe("single", use="Thin bright lens needle: stab/thrust flashes, sparkle streaks, stretched speed glints.",
        roblox=pe(light=(1.0, 1.0)), tint=(0.8, 0.95, 1.0))
def needle(seed=0, size=512, ss=2):
    cv = Canvas(size * ss)
    X, Y = cv.X, cv.Y
    L, w = 0.92, 0.05
    sd = sd_lens(X, Y, L, w)
    body = cover(sd, cv.px)
    hw = w * clip01(1 - np.abs(Y) / L) ** 1.3 + 1e-4
    core = np.exp(-(X / (hw * 0.35)) ** 2) * clip01(1 - np.abs(Y) / L)
    halo = 0.22 * np.exp(-(X / 0.09) ** 2 - (Y / 0.55) ** 2) * smoothstep(0.97, 0.8, np.abs(Y))
    alpha = np.maximum(body * (0.55 + 0.45 * core), halo)
    lum = np.where(body > 0.01, 0.78 + 0.22 * core, 0.9)
    return finish(lum, alpha, size, size)


@recipe("single", use="Smooth radial glow: auras, light blobs, bloom cards.", roblox=pe(light=(1.0, 1.0)),
        tint=(1.0, 0.8, 0.45))
def soft_glow(seed=0, size=512, ss=2):
    cv = Canvas(size * ss)
    r = np.sqrt(cv.X ** 2 + cv.Y ** 2)
    a = 0.7 * np.exp(-(r / 0.32) ** 2) + 0.3 * np.exp(-(r / 0.62) ** 2)
    a = a * smoothstep(0.97, 0.7, r)
    return finish(np.ones_like(a), a, size, size)


@recipe("single", use="Hot-core glow: muzzle/impact flash core, orb centres, energy balls.", roblox=pe(light=(1.0, 1.0)),
        tint=(1.0, 0.7, 0.3))
def hard_glow(seed=0, size=512, ss=2):
    cv = Canvas(size * ss)
    r = np.sqrt(cv.X ** 2 + cv.Y ** 2)
    core = cover(r - 0.2, cv.px, soft=0.035)
    halo = 0.62 * np.exp(-((r - 0.18).clip(0) / 0.13) ** 1.3) + 0.2 * np.exp(-(r / 0.5) ** 2)
    a = np.maximum(core, halo) * smoothstep(0.97, 0.72, r)
    lum = 0.8 + 0.2 * core
    return finish(lum, a, size, size)


@recipe("flipbook", grid=(4, 4), use="One-shot sparkle pop: 4-point glint grows, twists, shrinks away.",
        roblox=pe("Grid4x4", "OneShot", (1.0, 1.0), {"Lifetime": "0.3-0.6"}), tint=(1.0, 0.95, 0.7))
def glint_4x4(seed=0, size=1024, ss=2):
    res = size // 4 * ss

    def frame(t, rng):
        cv = Canvas(res)
        k = 0.3 + 0.7 * ease_out(t / 0.22, 2) if t < 0.22 else 1.0 - 0.9 * ease_in((t - 0.22) / 0.78, 1.3)
        rot = 0.45 * t + rng.uniform(-0.1, 0.1)
        rays = []
        for j in range(4):
            L = (0.85 if j % 2 == 0 else 0.62) * k
            rays.append((rot + TAU * j / 4 + math.pi / 2, max(L, 0.02), 0.035 * k ** 0.5, 1.0))
        dk = float(smoothstep(0.08, 0.3, t)) * float(smoothstep(0.85, 0.45, t))
        for j in range(4):
            rays.append((rot + TAU * j / 4 + math.pi / 4, 0.3 * k, 0.012, 0.55 * dk))
        I = flare(cv.X, cv.Y, rays, core_r=0.06 * k + 0.01, core_gain=min(1.0, 0.4 + k), halo=0.25 * k)
        return rgba(0.75 + 0.25 * clip01(I * 1.5), I)

    return build_sheet(frame, 4, size, ss, seed)
