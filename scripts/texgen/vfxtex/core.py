"""Core helpers for procedural VFX textures.

Conventions
-----------
* All work happens on float32 arrays in [0, 1].
* Normalised coordinates: a Canvas of h x w pixels spans y in [-1, 1] (top = +1)
  and x in [-w/h, w/h] (centre = 0). One pixel = 2/h units (``Canvas.px``).
* Recipes render at a supersampled resolution (usually 2x) and call ``resolve``
  to downsample with premultiplied alpha, then ``bleed`` RGB outward so the
  colour under transparent pixels is never black.
* Output is straight (non-premultiplied) RGBA, "white + alpha": RGB carries the
  greyscale luminance detail, alpha carries the shape.
"""
from __future__ import annotations

import math
import numpy as np
import cv2
from PIL import Image

F = np.float32
TAU = 2.0 * math.pi


# ----------------------------------------------------------------------------
# basic maths
# ----------------------------------------------------------------------------
def clip01(a):
    return np.clip(a, 0.0, 1.0)


def smoothstep(e0, e1, x):
    t = np.clip((np.asarray(x, F) - e0) / (e1 - e0 + 1e-12), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)


def linstep(e0, e1, x):
    return np.clip((np.asarray(x, F) - e0) / (e1 - e0 + 1e-12), 0.0, 1.0)


def lerp(a, b, t):
    return a + (b - a) * t


def ease_out(t, p=3.0):
    t = float(np.clip(t, 0, 1))
    return 1.0 - (1.0 - t) ** p


def ease_in(t, p=2.0):
    t = float(np.clip(t, 0, 1))
    return t ** p


def ease_out_back(t, s=1.4):
    t = float(np.clip(t, 0, 1)) - 1.0
    return t * t * ((s + 1) * t + s) + 1.0


def window(t, a, b):
    """0 before a, ramps to 1 at b (smooth)."""
    return float(smoothstep(a, b, t))


def coords(h, w=None):
    w = w or h
    s = 2.0 / h
    x = (np.arange(w, dtype=F) + 0.5 - w / 2.0) * s
    y = (h / 2.0 - (np.arange(h, dtype=F) + 0.5)) * s
    return np.meshgrid(x, y)


def polar(X, Y):
    r = np.sqrt(X * X + Y * Y)
    th = np.mod(np.arctan2(Y, X), TAU).astype(F)
    return r, th


def rotate(X, Y, ang):
    c, s = math.cos(ang), math.sin(ang)
    return X * c + Y * s, -X * s + Y * c


def angdiff(a, b):
    """Signed smallest difference a-b in (-pi, pi]."""
    return np.mod(a - b + math.pi, TAU) - math.pi


# ----------------------------------------------------------------------------
# periodic gradient noise (Perlin style), 2D and 3D
# ----------------------------------------------------------------------------
_T2, _T3 = {}, {}


def _tables2(seed):
    if seed not in _T2:
        rng = np.random.default_rng(seed * 7919 + 17)
        p = rng.permutation(256).astype(np.int32)
        ang = rng.uniform(0, TAU, 256)
        _T2[seed] = (np.concatenate([p, p]), np.cos(ang).astype(F), np.sin(ang).astype(F))
    return _T2[seed]


def _tables3(seed):
    if seed not in _T3:
        rng = np.random.default_rng(seed * 104729 + 3)
        p = rng.permutation(256).astype(np.int32)
        v = rng.normal(size=(256, 3))
        v /= np.linalg.norm(v, axis=1, keepdims=True)
        v = v.astype(F)
        _T3[seed] = (np.concatenate([p, p]), v[:, 0].copy(), v[:, 1].copy(), v[:, 2].copy())
    return _T3[seed]


def _fade(t):
    return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)


def _wrapi(i, p):
    if p:
        return np.mod(i, int(p)) & 255
    return i & 255


def noise2(x, y, px=0, py=0, seed=0):
    """Gradient noise in about [-1, 1]. px/py: integer lattice periods (0 = none)."""
    perm, gx, gy = _tables2(seed)
    x = np.asarray(x, F)
    y = np.asarray(y, F)
    xf = np.floor(x)
    yf = np.floor(y)
    fx = x - xf
    fy = y - yf
    xi = xf.astype(np.int32)
    yi = yf.astype(np.int32)
    x0, x1 = _wrapi(xi, px), _wrapi(xi + 1, px)
    y0, y1 = _wrapi(yi, py), _wrapi(yi + 1, py)
    px0, px1 = perm[x0], perm[x1]
    h00 = perm[px0 + y0]
    h10 = perm[px1 + y0]
    h01 = perm[px0 + y1]
    h11 = perm[px1 + y1]
    fx1 = fx - 1.0
    fy1 = fy - 1.0
    n00 = gx[h00] * fx + gy[h00] * fy
    n10 = gx[h10] * fx1 + gy[h10] * fy
    n01 = gx[h01] * fx + gy[h01] * fy1
    n11 = gx[h11] * fx1 + gy[h11] * fy1
    u = _fade(fx)
    v = _fade(fy)
    a = n00 + (n10 - n00) * u
    b = n01 + (n11 - n01) * u
    return ((a + (b - a) * v) * 1.41).astype(F)


def noise3(x, y, z, px=0, py=0, pz=0, seed=0):
    perm, gx, gy, gz = _tables3(seed)
    x = np.asarray(x, F)
    y = np.asarray(y, F)
    z = np.broadcast_to(np.asarray(z, F), x.shape)
    xf, yf, zf = np.floor(x), np.floor(y), np.floor(z)
    fx, fy, fz = x - xf, y - yf, z - zf
    xi, yi, zi = xf.astype(np.int32), yf.astype(np.int32), zf.astype(np.int32)
    X = (_wrapi(xi, px), _wrapi(xi + 1, px))
    Y = (_wrapi(yi, py), _wrapi(yi + 1, py))
    Z = (_wrapi(zi, pz), _wrapi(zi + 1, pz))
    D = ((fx, fx - 1.0), (fy, fy - 1.0), (fz, fz - 1.0))
    u, v, w = _fade(fx), _fade(fy), _fade(fz)
    vals = {}
    for a in (0, 1):
        pa = perm[X[a]]
        for b in (0, 1):
            pb = perm[pa + Y[b]]
            for c in (0, 1):
                h = perm[pb + Z[c]]
                vals[(a, b, c)] = gx[h] * D[0][a] + gy[h] * D[1][b] + gz[h] * D[2][c]
    x00 = vals[(0, 0, 0)] + (vals[(1, 0, 0)] - vals[(0, 0, 0)]) * u
    x10 = vals[(0, 1, 0)] + (vals[(1, 1, 0)] - vals[(0, 1, 0)]) * u
    x01 = vals[(0, 0, 1)] + (vals[(1, 0, 1)] - vals[(0, 0, 1)]) * u
    x11 = vals[(0, 1, 1)] + (vals[(1, 1, 1)] - vals[(0, 1, 1)]) * u
    y0 = x00 + (x10 - x00) * v
    y1 = x01 + (x11 - x01) * v
    return ((y0 + (y1 - y0) * w) * 1.35).astype(F)


def _shape_octave(n, kind):
    if kind == "ridged":
        n = 1.0 - np.abs(n)
        return n * n
    if kind == "billow":
        return np.abs(n)
    return n


def fbm2(x, y, octaves=5, px=0, py=0, seed=0, gain=0.5, kind="fbm"):
    """fBm. kind: 'fbm' (~[-1,1]), 'ridged' ([0,1], bright thin ridges), 'billow' ([0,1])."""
    tot = None
    amp, norm, f = 1.0, 0.0, 1
    for o in range(octaves):
        n = _shape_octave(noise2(x * f, y * f, px * f, py * f, seed + o * 131), kind)
        tot = n * amp if tot is None else tot + n * amp
        norm += amp
        amp *= gain
        f *= 2
    return (tot / norm).astype(F)


def fbm3(x, y, z, octaves=5, px=0, py=0, pz=0, seed=0, gain=0.5, kind="fbm"):
    tot = None
    amp, norm, f = 1.0, 0.0, 1
    for o in range(octaves):
        n = _shape_octave(noise3(x * f, y * f, np.asarray(z, F) * f, px * f, py * f, pz * f, seed + o * 131), kind)
        tot = n * amp if tot is None else tot + n * amp
        norm += amp
        amp *= gain
        f *= 2
    return (tot / norm).astype(F)


def n01(n, k=1.0):
    """Map signed noise to [0,1] with fixed contrast (stable across frames)."""
    return clip01(0.5 + 0.5 * n * k)


def warp2(x, y, amount=0.5, freq=1.0, octaves=3, px=0, py=0, seed=0):
    """Domain warp: returns displaced coordinates."""
    wx = fbm2(x * freq, y * freq, octaves, px * freq if px else 0, py * freq if py else 0, seed + 11)
    wy = fbm2(x * freq + 5.2, y * freq + 1.3, octaves, px * freq if px else 0, py * freq if py else 0, seed + 23)
    return x + amount * wx, y + amount * wy


def worley(x, y, nx=0, ny=0, seed=0, jitter=0.9):
    """Cellular noise in cell units. Returns F1, F2, cell id. Periodic if nx/ny > 0."""
    rng = np.random.default_rng(seed * 31 + 5)
    gx_, gy_ = (nx or 64), (ny or 64)
    pts = rng.uniform(0.5 - jitter / 2, 0.5 + jitter / 2, (gy_, gx_, 2)).astype(F)
    x = np.asarray(x, F)
    y = np.asarray(y, F)
    xi = np.floor(x).astype(np.int32)
    yi = np.floor(y).astype(np.int32)
    fx = x - xi
    fy = y - yi
    f1 = np.full(x.shape, 9.0, F)
    f2 = np.full(x.shape, 9.0, F)
    cid = np.zeros(x.shape, np.int32)
    for dy in (-1, 0, 1):
        cy = np.mod(yi + dy, gy_)
        for dx in (-1, 0, 1):
            cx = np.mod(xi + dx, gx_)
            p = pts[cy, cx]
            ddx = dx + p[..., 0] - fx
            ddy = dy + p[..., 1] - fy
            d = np.sqrt(ddx * ddx + ddy * ddy)
            closer = d < f1
            f2 = np.where(closer, f1, np.minimum(f2, d))
            cid = np.where(closer, cy * gx_ + cx, cid)
            f1 = np.where(closer, d, f1)
    return f1, f2, cid


def hash01(i, seed=0):
    """Deterministic pseudo random [0,1) for integer arrays."""
    i = np.asarray(i, np.uint32)
    h = (i * np.uint32(2654435761) + np.uint32(seed * 97 + 12345)) & np.uint32(0xFFFFFFFF)
    h ^= h >> np.uint32(15)
    h = (h * np.uint32(2246822519)) & np.uint32(0xFFFFFFFF)
    h ^= h >> np.uint32(13)
    return (h & np.uint32(0xFFFFFF)).astype(F) / F(16777216.0)


def noise1(s, period=0, seed=0, octaves=3):
    """1D fBm along s (array), period in lattice units."""
    s = np.asarray(s, F)
    return fbm2(s, np.full_like(s, 0.37 + seed * 0.11), octaves, period, 0, seed)


# ----------------------------------------------------------------------------
# signed distance primitives (negative inside)
# ----------------------------------------------------------------------------
def sd_disc(X, Y, r, cx=0.0, cy=0.0):
    return np.sqrt((X - cx) ** 2 + (Y - cy) ** 2) - r


def sd_ring(X, Y, r, w, cx=0.0, cy=0.0):
    return np.abs(np.sqrt((X - cx) ** 2 + (Y - cy) ** 2) - r) - w


def sd_arc(X, Y, r, w, a0, a1, cx=0.0, cy=0.0):
    """Ring between angles a0..a1 (ccw, radians) with round caps."""
    dx, dy = X - cx, Y - cy
    th = np.mod(np.arctan2(dy, dx) - a0, TAU)
    span = np.mod(a1 - a0, TAU) or TAU
    rr = np.sqrt(dx * dx + dy * dy)
    inside = th <= span
    d_ring = np.abs(rr - r) - w
    e0 = np.sqrt((dx - r * math.cos(a0)) ** 2 + (dy - r * math.sin(a0)) ** 2) - w
    e1 = np.sqrt((dx - r * math.cos(a0 + span)) ** 2 + (dy - r * math.sin(a0 + span)) ** 2) - w
    return np.where(inside, d_ring, np.minimum(e0, e1))


def sd_capsule(X, Y, ax, ay, bx, by, r):
    pax, pay = X - ax, Y - ay
    bax, bay = bx - ax, by - ay
    h = np.clip((pax * bax + pay * bay) / (bax * bax + bay * bay + 1e-12), 0, 1)
    return np.sqrt((pax - bax * h) ** 2 + (pay - bay * h) ** 2) - r


def sd_box(X, Y, hx, hy):
    qx, qy = np.abs(X) - hx, np.abs(Y) - hy
    return np.sqrt(np.maximum(qx, 0) ** 2 + np.maximum(qy, 0) ** 2) + np.minimum(np.maximum(qx, qy), 0)


def sd_polygon(X, Y, verts):
    v = np.asarray(verts, F)
    n = len(v)
    d = (X - v[0, 0]) ** 2 + (Y - v[0, 1]) ** 2
    s = np.ones_like(X)
    j = n - 1
    for i in range(n):
        ex, ey = v[j, 0] - v[i, 0], v[j, 1] - v[i, 1]
        wx, wy = X - v[i, 0], Y - v[i, 1]
        h = np.clip((wx * ex + wy * ey) / (ex * ex + ey * ey + 1e-12), 0, 1)
        bx, by = wx - ex * h, wy - ey * h
        d = np.minimum(d, bx * bx + by * by)
        c1 = Y >= v[i, 1]
        c2 = Y < v[j, 1]
        c3 = ex * wy > ey * wx
        flip = (c1 & c2 & c3) | (~c1 & ~c2 & ~c3)
        s = np.where(flip, -s, s)
        j = i
    return s * np.sqrt(d)


def star_verts(n, r_out, r_in, rot=0.0, jitter=0.0, rng=None):
    pts = []
    for k in range(2 * n):
        a = rot + math.pi * k / n + math.pi / 2
        r = r_out if k % 2 == 0 else r_in
        if jitter and rng is not None:
            r *= 1 + rng.uniform(-jitter, jitter)
        pts.append((r * math.cos(a), r * math.sin(a)))
    return pts


def sd_star(X, Y, n, r_out, r_in, rot=0.0):
    return sd_polygon(X, Y, star_verts(n, r_out, r_in, rot))


def sd_teardrop(X, Y, r1, r2, h):
    """IQ uneven capsule: circle r1 at origin, circle r2 at (0,h); r2 small = teardrop tip up."""
    px = np.abs(X)
    py = Y
    b = (r1 - r2) / h
    a = math.sqrt(max(1e-9, 1.0 - b * b))
    k = -b * px + a * py  # dot(p, (-b, a))
    d1 = np.sqrt(px * px + py * py) - r1
    d2 = np.sqrt(px * px + (py - h) ** 2) - r2
    d3 = px * a + py * b - r1
    return np.where(k < 0, d1, np.where(k > a * h, d2, d3))


def sd_lens(X, Y, half_len, half_w):
    """Vesica (pointed lens) along Y: tips at (0, +-half_len), width 2*half_w."""
    # circle radius r centred at (-d, 0) and (d, 0)
    r = (half_len ** 2 + half_w ** 2) / (2 * half_w)
    d = r - half_w
    px, py = np.abs(X), np.abs(Y)
    cond = (py - half_len) * d > px * half_len
    return np.where(cond, np.sqrt(px * px + (py - half_len) ** 2), np.sqrt((px + d) ** 2 + py * py) - r)


def cover(sd, px, soft=0.0):
    """Antialiased coverage of a signed distance (pixel size px, optional extra softness)."""
    w = max(px, soft)
    return clip01(0.5 - sd / w)


# ----------------------------------------------------------------------------
# shaping helpers
# ----------------------------------------------------------------------------
def toon(v, levels=3, soft=0.02, lo=0.0, hi=1.0):
    """Hard-ish banding of v in [0,1] into `levels` flat steps."""
    v = clip01((np.asarray(v, F) - lo) / (hi - lo + 1e-9)) * levels
    k = np.floor(v)
    f = v - k
    step = k + smoothstep(1.0 - soft * levels, 1.0, f)
    return clip01(step / levels)


def erode(alpha, noise01, amount, soft=0.08, bias=0.5):
    """Dissolve by erosion. Thin/low-alpha parts disappear first, noise breaks the edge.
    amount 0 = untouched, 1 = gone."""
    v = alpha * (bias + (1.0 - bias) * noise01)
    t = amount * (1.0 + soft)
    return alpha * smoothstep(t - soft, t, v) if amount > 0 else alpha


def erode_soft(alpha, noise01, amount, bias=0.45):
    """Volumetric dissolve (continuous in `amount`): subtracts a noise-modulated threshold so
    thin / low-noise parts go first while the rest keeps its soft gradation. 1 = gone."""
    if amount <= 0:
        return alpha
    sub = amount * (1.0 + (1.0 - bias) * 1.6 * (1.0 - noise01))
    return clip01((alpha - sub) / (1.0 - 0.6 * amount))


def shade_from_field(field_fn, X, Y, light=(-0.7, 0.7), offset=0.05, gain=3.0):
    """Fake directional lighting of a density field: compares with a sample toward the light."""
    lx, ly = light
    d0 = field_fn(X, Y)
    d1 = field_fn(X + lx * offset, Y + ly * offset)
    return d0, (d0 - d1) * gain


# ----------------------------------------------------------------------------
# blur / glow
# ----------------------------------------------------------------------------
def blur(a, sigma, wrap_x=False, wrap_y=False):
    """Gaussian blur (sigma in pixels). Large sigmas use a downscale shortcut."""
    if sigma <= 0.05:
        return a
    a = np.asarray(a, F)
    pad = int(math.ceil(sigma * 3)) + 2
    if wrap_x or wrap_y:
        a = np.pad(a, ((pad if wrap_y else 0,) * 2, (pad if wrap_x else 0,) * 2), mode="wrap")
    k = 1
    if sigma > 12:
        k = int(sigma // 6)
    if k > 1:
        h, w = a.shape[:2]
        small = cv2.resize(a, (max(1, w // k), max(1, h // k)), interpolation=cv2.INTER_AREA)
        small = cv2.GaussianBlur(small, (0, 0), sigma / k, borderType=cv2.BORDER_REFLECT)
        out = cv2.resize(small, (w, h), interpolation=cv2.INTER_LINEAR)
    else:
        out = cv2.GaussianBlur(a, (0, 0), sigma, borderType=cv2.BORDER_REFLECT)
    if wrap_x or wrap_y:
        ys = slice(pad, -pad) if wrap_y else slice(None)
        xs = slice(pad, -pad) if wrap_x else slice(None)
        out = out[ys, xs]
    return out.astype(F)


def glow(a, sigmas=(2, 8, 24), weights=(0.5, 0.3, 0.2), wrap_x=False, wrap_y=False):
    out = np.zeros_like(a, dtype=F)
    for s, w in zip(sigmas, weights):
        out += blur(a, s, wrap_x, wrap_y) * w
    return out


# ----------------------------------------------------------------------------
# canvas with antialiased analytic strokes
# ----------------------------------------------------------------------------
def _polyline_field(Xs, Ys, pts):
    """Distance to polyline and normalised arc-length parameter of the closest point."""
    seg = np.diff(pts, axis=0)
    L = np.sqrt((seg ** 2).sum(1)) + 1e-9
    cum = np.concatenate([[0.0], np.cumsum(L)])
    total = cum[-1]
    best = np.full(Xs.shape, 1e9, F)
    bs = np.zeros(Xs.shape, F)
    for i in range(len(seg)):
        ax, ay = pts[i]
        bx, by = seg[i]
        t = np.clip(((Xs - ax) * bx + (Ys - ay) * by) / (L[i] * L[i]), 0, 1)
        dx = Xs - (ax + t * bx)
        dy = Ys - (ay + t * by)
        d2 = dx * dx + dy * dy
        m = d2 < best
        best = np.where(m, d2, best)
        bs = np.where(m, (cum[i] + t * L[i]) / total, bs)
    return np.sqrt(best), bs, cum / total


class Canvas:
    """A pixel grid with normalised coordinates and stroke / polygon drawing."""

    def __init__(self, h, w=None, wrap_x=False):
        self.h = int(h)
        self.w = int(w or h)
        self.px = 2.0 / self.h
        self.aspect = self.w / self.h
        self.X, self.Y = coords(self.h, self.w)
        self.wrap_x = wrap_x
        self.period_x = 2.0 * self.aspect

    def zeros(self):
        return np.zeros((self.h, self.w), F)

    def to_pix(self, x, y):
        x = np.asarray(x, F)
        y = np.asarray(y, F)
        return x / self.px + self.w / 2.0 - 0.5, self.h / 2.0 - 0.5 - y / self.px

    def _offsets(self):
        return (-self.period_x, 0.0, self.period_x) if self.wrap_x else (0.0,)

    def stroke(self, target, pts, widths, values=1.0, op="max", feather=0.0):
        """Draw a polyline with per-point half-widths and values (interpolated along length).
        widths in normalised units (half width). Pointed tips: width 0 at an end."""
        pts = np.asarray(pts, F)
        if len(pts) < 2:
            return target
        n = len(pts)
        widths = np.broadcast_to(np.asarray(widths, F), (n,)).astype(F)
        values = np.broadcast_to(np.asarray(values, F), (n,)).astype(F)
        soft = max(self.px, feather)
        for off in self._offsets():
            p = pts.copy()
            p[:, 0] += off
            cx, cy = self.to_pix(p[:, 0], p[:, 1])
            pad = (widths.max() + soft) / self.px + 3
            c0 = int(max(0, math.floor(cx.min() - pad)))
            c1 = int(min(self.w, math.ceil(cx.max() + pad) + 1))
            r0 = int(max(0, math.floor(cy.min() - pad)))
            r1 = int(min(self.h, math.ceil(cy.max() + pad) + 1))
            if c0 >= c1 or r0 >= r1:
                continue
            Xs = self.X[r0:r1, c0:c1]
            Ys = self.Y[r0:r1, c0:c1]
            d, s, knots = _polyline_field(Xs, Ys, p)
            hw = np.interp(s, knots, widths).astype(F)
            val = np.interp(s, knots, values).astype(F)
            cov = clip01((hw - d) / soft + 0.5)
            c = cov * val
            sl = target[r0:r1, c0:c1]
            if op == "max":
                np.maximum(sl, c, out=sl)
            elif op == "add":
                sl += c
            elif op == "sub":
                sl *= (1.0 - cov)
        return target

    def polygon_mask(self, verts, aa=True):
        """Antialiased filled polygon (list of (x, y) normalised) as float mask."""
        m = np.zeros((self.h, self.w), np.uint8)
        offs = self._offsets()
        polys = []
        for off in offs:
            v = np.asarray(verts, F).copy()
            v[:, 0] += off
            cx, cy = self.to_pix(v[:, 0], v[:, 1])
            polys.append(np.stack([np.round((cx + 0.5) * 16), np.round((cy + 0.5) * 16)], 1).astype(np.int32))
        cv2.fillPoly(m, polys, 255, cv2.LINE_AA if aa else cv2.LINE_8, shift=4)
        return m.astype(F) / 255.0


def sub_polyline(pts, s0, s1, n=None):
    """Return the part of a polyline between normalised arc lengths s0..s1 (resampled)."""
    pts = np.asarray(pts, F)
    seg = np.sqrt((np.diff(pts, axis=0) ** 2).sum(1))
    cum = np.concatenate([[0], np.cumsum(seg)])
    cum /= cum[-1]
    n = n or max(4, int(len(pts) * max(0.05, s1 - s0)) + 2)
    ss = np.linspace(s0, s1, n)
    return np.stack([np.interp(ss, cum, pts[:, 0]), np.interp(ss, cum, pts[:, 1])], 1).astype(F)


# ----------------------------------------------------------------------------
# assembling, resolving, bleeding, saving
# ----------------------------------------------------------------------------
def spow(x, p):
    """Safe power for values that may dip slightly below 0 (avoids NaN)."""
    return np.maximum(np.asarray(x, F), 0.0) ** p


def rgba(lum, alpha):
    lum = clip01(np.nan_to_num(np.asarray(lum, F), nan=1.0))
    alpha = np.nan_to_num(np.asarray(alpha, F), nan=0.0)
    if lum.ndim == 2:
        lum = np.repeat(lum[..., None], 3, axis=2)
    a = clip01(np.asarray(alpha, F))
    return np.concatenate([lum, a[..., None]], axis=2).astype(F)


def resolve(img, out_w, out_h):
    """Downsample straight RGBA with premultiplied alpha (clean edges)."""
    img = np.asarray(img, F)
    h, w = img.shape[:2]
    if (w, h) == (out_w, out_h):
        return img
    a = img[..., 3:4]
    pm = np.concatenate([img[..., :3] * a, a], axis=2)
    small = cv2.resize(pm, (out_w, out_h), interpolation=cv2.INTER_AREA)
    a2 = small[..., 3:4]
    rgb = np.where(a2 > 1e-5, small[..., :3] / np.maximum(a2, 1e-5), 0.0)
    return np.concatenate([clip01(rgb), clip01(a2)], axis=2).astype(F)


def bleed(img, thresh=1.0 / 255.0):
    """Fill RGB under (nearly) transparent pixels from the visible shape (push-pull)."""
    img = np.asarray(img, F).copy()
    a = img[..., 3]
    w = (a > thresh).astype(F)
    if w.sum() == 0:
        img[..., :3] = 1.0
        return img
    levels = []
    c = img[..., :3] * w[..., None]
    ww = w.copy()
    while True:
        levels.append((c, ww))
        h, wd = ww.shape
        if h <= 2 or wd <= 2:
            break
        nw, nh = max(1, wd // 2), max(1, h // 2)
        c = cv2.resize(c, (nw, nh), interpolation=cv2.INTER_AREA)
        ww = cv2.resize(ww, (nw, nh), interpolation=cv2.INTER_AREA)
    # coarsest fill
    c, ww = levels[-1]
    mean = (levels[0][0].reshape(-1, 3).sum(0) / max(1e-6, levels[0][1].sum())).astype(F)
    fill = np.where(ww[..., None] > 1e-6, c / np.maximum(ww[..., None], 1e-6), mean)
    for c, ww in reversed(levels[:-1]):
        h, wd = ww.shape
        up = cv2.resize(fill, (wd, h), interpolation=cv2.INTER_LINEAR)
        col = c / np.maximum(ww[..., None], 1e-6)
        k = clip01(ww * 4.0)[..., None]
        fill = col * k + up * (1 - k)
    out = img.copy()
    m = (a <= thresh)[..., None]
    out[..., :3] = np.where(m, fill, img[..., :3])
    return out.astype(F)


def finish(lum, alpha, out_w, out_h, do_bleed=True):
    """lum/alpha at render resolution -> final straight RGBA float."""
    img = resolve(rgba(lum, alpha), out_w, out_h)
    return bleed(img) if do_bleed else img


def to_u8(img):
    return (np.clip(np.asarray(img, F), 0, 1) * 255.0 + 0.5).astype(np.uint8)


def save_png(path, img):
    Image.fromarray(to_u8(img), "RGBA").save(path, optimize=False, compress_level=6)


def load_png(path):
    return np.asarray(Image.open(path).convert("RGBA"), F) / 255.0
