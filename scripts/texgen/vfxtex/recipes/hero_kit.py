"""Shared helpers for the bold "hero" recipes (cel bands, hard dissolves, auto-fit to the cell).

Not a recipe module by itself (no @recipe here); hero_slash / hero_blast / hero_elem import it.
"""
from __future__ import annotations

import math
import numpy as np

from ..core import F, TAU, clip01, coords, smoothstep, fbm2, noise1, n01, worley, hash01

FILL = 0.84  # half-extent of a peak frame in normalised cell units (cell = [-1, 1]); 84 % of the cell


def hard(sd, px, k=1.0):
    """Hard antialiased coverage of a signed distance (negative inside), ~1 px ramp."""
    return clip01(0.5 - np.asarray(sd, F) / (px * k))


def bands(depth, edges, vals, px):
    """Flat cel bands. `depth` grows inward (world units); each edge switches to the next value."""
    out = np.full(np.shape(depth), vals[0], F)
    for e, v in zip(edges, vals[1:]):
        k = clip01((depth - e) / px + 0.5)
        out = out + (v - out) * k
    return out


def taper(x, head=0.6, pb=1.0):
    """0 at x=0 and x=1, 1 at x=head (pointed both ends); pb < 1 = blunter, > 1 = sharper tips."""
    x = np.clip(np.asarray(x, F), 0.0, 1.0)
    a = head * pb / max(1e-6, (1.0 - head))
    peak = (head ** a) * ((1 - head) ** pb)
    return (x ** a) * ((1 - x) ** pb) / peak


def fit(mask_fn, target=FILL, span=2.2, res=360):
    """Find (k, uc, vc) so that the shape mask_fn(u, v) (local units) is centred and its larger
    half-extent equals `target` in cell units: u = X / k + uc, v = Y / k + vc."""
    U, V = coords(res)
    U = U * span
    V = V * span
    m = np.asarray(mask_fn(U, V)) > 0.5
    ys, xs = np.nonzero(m)
    if len(xs) == 0:
        return 1.0, 0.0, 0.0
    u0, u1 = U[0, xs.min()], U[0, xs.max()]
    v0, v1 = V[ys.max(), 0], V[ys.min(), 0]
    half = max(u1 - u0, v1 - v0) / 2 + span * 2.0 / res
    return target / half, (u0 + u1) / 2, (v0 + v1) / 2


def keep_above(field, thr, soft=0.012):
    """Hard threshold mask (dissolve): 1 where field > thr."""
    return clip01((np.asarray(field, F) - thr) / soft + 0.5)


def blob_field(x, y, blobs):
    """max over circles of (1 - d / r): > 0 inside the union, crisp scalloped silhouette."""
    f = np.full(np.shape(x), -9.0, F)
    for bx, by, br in blobs:
        d = np.sqrt((x - bx) ** 2 + (y - by) ** 2)
        f = np.maximum(f, 1.0 - d / br)
    return f


def blob_sd(x, y, blobs):
    """Signed distance to a union of circles (negative inside)."""
    f = np.full(np.shape(x), 9.0, F)
    for bx, by, br in blobs:
        f = np.minimum(f, np.sqrt((x - bx) ** 2 + (y - by) ** 2) - br)
    return f


def cell_holes(x, y, freq, amount, seed, jitter=0.85, var=0.9):
    """Worley holes that open as `amount` grows (0 = none). Returns signed distance of the holes
    in cell units (negative inside a hole) for hard edges."""
    f1, _, cid = worley(x * freq + 31.0, y * freq + 17.0, seed=seed, jitter=jitter)
    size = amount * (1.0 - var * 0.5 + var * hash01(cid, seed))
    return (f1 - size) / freq


def polar_streak_noise(th, r, k_th=40, k_r=1.5, seed=0):
    """Noise that varies fast around the circle and slowly with radius: radial streaks."""
    u = th / TAU
    return n01(fbm2(u * k_th, r * k_r, 3, px=k_th, seed=seed), 1.6)


def spike_field(th, seed, n=50, w=(0.015, 0.06), L=(0.3, 1.0)):
    """Max of n triangular spikes around the circle (pointed fingers): value in [0, 1]."""
    rng = np.random.default_rng(seed * 13 + 1)
    out = np.zeros_like(th, dtype=F)
    for _ in range(n):
        a = rng.uniform(0, TAU)
        ww = rng.uniform(*w)
        ll = rng.uniform(*L)
        d = np.abs(np.mod(th - a + math.pi, TAU) - math.pi)
        np.maximum(out, ll * clip01(1.0 - d / ww), out=out)
    return out


def rough_ring(cv, r, th, R, tk, seed, breaks=-1.0, wob=0.012, heavy=0.0, heavy_ang=2.4, streak_k=36):
    """Thick ring: crisp outer edge at R, inner edge eaten by radial-streak noise (depth 0.4-1.2 tk),
    bright outer rim band + mid body with streak lines. breaks > -1 cuts it into arcs that taper to
    points. heavy > 0 thickens one side. Returns (alpha, lum)."""
    u = th / TAU
    Ro = R * (1.0 + wob * noise1(u * 9, period=9, seed=seed))
    tkt = tk * np.ones_like(r)
    if heavy > 0:
        tkt = tkt * ((1 - heavy) + heavy * 1.7 * (0.5 + 0.5 * np.cos(th - heavy_ang)) ** 1.3)
    if breaks > -1:
        G = n01(noise1(u * 5, period=5, seed=seed + 2), 1.8)
        tkt = tkt * clip01((G - breaks) / 0.22)
    E = spike_field(th, seed + 4, n=54)
    Ri = Ro - tkt * (0.5 + 0.22 * n01(noise1(u * 12, period=12, seed=seed + 5), 1.6) + 0.85 * E)
    alpha = hard(r - Ro, cv.px) * hard(Ri - r, cv.px) * (tkt > 1e-4)
    depth = Ro - r
    lum = bands(depth, [0.26 * tkt + 0.004], [1.0, 0.72], cv.px)
    E2 = polar_streak_noise(th, r, streak_k * 2, 3.0, seed + 9)
    lum = np.where((E2 > 0.74) & (depth > 0.3 * tkt), 0.9, lum)
    return alpha.astype(F), lum.astype(F)


def star_poly(rng, n, r_out, r_in, jit_len=0.25, jit_ang=0.35, rot=0.0):
    """Irregular star: n spikes of uneven length and spacing. Returns (verts, tip_angles)."""
    base = np.sort((np.arange(n) + rng.uniform(-jit_ang, jit_ang, n)) / n * TAU) + rot
    verts, tips = [], []
    for i in range(n):
        a = base[i]
        b = base[(i + 1) % n] + (TAU if i == n - 1 else 0.0)
        L = r_out * (1 + rng.uniform(-jit_len, jit_len * 0.4))
        verts.append((L * math.cos(a), L * math.sin(a)))
        tips.append(a)
        m = 0.5 * (a + b) + rng.uniform(-0.12, 0.12) * (b - a)
        ri = r_in * rng.uniform(0.8, 1.2)
        verts.append((ri * math.cos(m), ri * math.sin(m)))
    return np.array(verts, F), tips


def xform_pts(pts, ang=0.0, off=(0.0, 0.0), scale=1.0, pivot=(0.0, 0.0)):
    p = np.asarray(pts, F) - np.asarray(pivot, F)
    c, s = math.cos(ang), math.sin(ang)
    p = np.stack([p[:, 0] * c - p[:, 1] * s, p[:, 0] * s + p[:, 1] * c], 1) * scale
    return p + np.asarray(pivot, F) + np.asarray(off, F)


def light_shade(nx, ny, levels=(0.45, 0.72, 1.0), light=(-0.7, 0.7)):
    """Quantise a facet normal direction to a flat tone (upper-left light)."""
    d = (nx * light[0] + ny * light[1]) / (math.hypot(nx, ny) + 1e-6)
    if d > 0.35:
        return levels[2]
    if d > -0.3:
        return levels[1]
    return levels[0]
