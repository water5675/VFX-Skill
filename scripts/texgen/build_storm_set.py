"""Build the storm set: the seven textures the sixth demo ("Tempest Verdict") added to the library (1.1.0 pass 2b).

    python build_storm_set.py                    all seven into skill/assets/textures/ + _sheets/sheet_storm_set.jpg
    python build_storm_set.py bolt_a court_ring  some of them
    python build_storm_set.py --out D:\\tmp\\tex

The makers are the demo builder's own (numpy + Pillow only, fixed seeds: the same call always writes the same file;
the files in assets/textures/ are byte-identical to the ones that were uploaded).  They are not `@recipe` functions
of vfxtex: build_library.py does not rebuild them and they are not in its contact sheets.  No text, no letters.

  bolt_a .. bolt_d   256 x 1024  a ground strike as a DRAWING OF LIGHT: jagged trunk from the top centre to the bottom
                     centre, one to three forks, white-hot core, gold in the falloff (colour ramp baked, so the layer can
                     be alpha-blended and keeps its gold on a pale sky).  For a Beam: image Y runs along the beam.
                     Keep the Beam's Color white; a tint multiplies the baked gold.
  lichtenberg_a/b    1024 x 1024 the branching burn a discharge leaves on a floor: arms from the centre to 0.94 of the
                     half-width, white with alpha (tint in the engine).
  court_ring         1024 x 1024 a zone edge as a hero ring: crisp outer line exactly at 0.90 of the half-width,
                     inward teeth in a rhythm, a thin inner line at 0.80, a soft inward glow.  White with alpha.

Measured drawn fractions: references/texture-design.md ("Storm set").
"""
import math
import os
import sys

import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "textures"))


def seg_dist(px, py, ax, ay, bx, by):
    """distance of every pixel to segment a-b, and the parameter t (0 at a, 1 at b)"""
    dx, dy = bx - ax, by - ay
    L2 = dx * dx + dy * dy + 1e-9
    t = np.clip(((px - ax) * dx + (py - ay) * dy) / L2, 0.0, 1.0)
    qx, qy = ax + t * dx, ay + t * dy
    return np.hypot(px - qx, py - qy), t


def polyline_field(W, H, pts, widths, ss=1.0):
    """signed-ish field: for every pixel the smallest (distance - half width at that point); returns (d, w) arrays where
    d = distance to the nearest stroke centre line and w = the stroke half width there"""
    ys, xs = np.mgrid[0:H, 0:W].astype(np.float32)
    best = np.full((H, W), 1e9, np.float32)
    bw = np.zeros((H, W), np.float32)
    for (a, b, wa, wb) in zip(pts[:-1], pts[1:], widths[:-1], widths[1:]):
        # bounding box speed-up
        pad = 140 * ss
        x0, x1 = int(max(0, min(a[0], b[0]) - pad)), int(min(W, max(a[0], b[0]) + pad))
        y0, y1 = int(max(0, min(a[1], b[1]) - pad)), int(min(H, max(a[1], b[1]) + pad))
        if x1 <= x0 or y1 <= y0:
            continue
        d, t = seg_dist(xs[y0:y1, x0:x1], ys[y0:y1, x0:x1], a[0], a[1], b[0], b[1])
        w = wa + (wb - wa) * t
        score = d - w
        sub = best[y0:y1, x0:x1]
        subw = bw[y0:y1, x0:x1]
        m = score < (sub - subw)
        sub[m] = d[m]
        subw[m] = w[m]
    return best, np.maximum(bw, 1e-3)


def jag_path(rng, x0, y0, x1, y1, n, amp, bias=0.0):
    """a jagged polyline from (x0,y0) to (x1,y1): n hard kinks, alternating sides, uneven lengths (no sine wave)"""
    ts = np.sort(rng.uniform(0.06, 0.94, n))
    # push kinks apart so that no two sit on top of each other
    for _ in range(4):
        for i in range(1, n):
            if ts[i] - ts[i - 1] < 0.05:
                ts[i] = min(0.96, ts[i - 1] + 0.05)
    pts = [(x0, y0)]
    side = 1 if rng.random() < 0.5 else -1
    nx, ny = -(y1 - y0), (x1 - x0)
    ln = math.hypot(nx, ny)
    nx, ny = nx / ln, ny / ln
    for i, t in enumerate(ts):
        a = amp * rng.uniform(0.35, 1.0) * side
        if rng.random() < 0.22:
            a *= 0.25  # now and then a nearly straight run
        side = -side if rng.random() < 0.82 else side
        along = rng.uniform(-0.012, 0.012)
        px = x0 + (x1 - x0) * (t + along) + nx * (a + bias * math.sin(t * math.pi))
        py = y0 + (y1 - y0) * (t + along) + ny * (a + bias * math.sin(t * math.pi))
        pts.append((px, py))
    pts.append((x1, y1))
    return pts


def ramp_gold(I):
    """intensity 0..1 -> RGB (float 0..1): deep gold in the far falloff, bright gold, white-hot at the core"""
    stops = [(0.0, (1.00, 0.50, 0.02)), (0.35, (1.00, 0.62, 0.06)), (0.62, (1.00, 0.78, 0.22)), (0.82, (1.00, 0.93, 0.62)), (1.0, (1.00, 0.99, 0.93))]
    out = np.zeros(I.shape + (3,), np.float32)
    for c in range(3):
        xs = [s[0] for s in stops]
        vs = [s[1][c] for s in stops]
        out[..., c] = np.interp(I, xs, vs)
    return out


def make_bolt(name, seed, forks, amp=0.26, kinks=9, core=5.4):
    SS = 3
    W, H = 256 * SS, 1024 * SS
    rng = np.random.default_rng(seed)
    cx = W / 2
    A = amp * W
    strokes = []
    trunk = jag_path(rng, cx, -4 * SS, cx, H + 4 * SS, kinks, A)
    # the trunk: full width, a little thinner in its last fifth
    tw = [core * SS * (1.0 if p[1] < H * 0.78 else 1.0 - 0.3 * (p[1] - H * 0.78) / (H * 0.22)) for p in trunk]
    strokes.append((trunk, tw))
    # forks leave at kinks, run down and outward, and taper to nothing
    idx = list(range(2, len(trunk) - 3))
    rng.shuffle(idx)
    for k in range(forks):
        i = idx[k % len(idx)]
        sx, sy = trunk[i]
        out_side = 1 if sx < cx else -1  # fork to the side with more room
        if rng.random() < 0.3:
            out_side = -out_side
        length = rng.uniform(0.18, 0.34) * H
        ex = float(np.clip(sx + out_side * rng.uniform(0.20, 0.36) * W, 0.15 * W, 0.85 * W))
        ey = min(H * 0.97, sy + length)
        fp = jag_path(rng, sx, sy, ex, ey, int(rng.integers(4, 7)), A * 0.30)
        fw0 = core * SS * rng.uniform(0.5, 0.7)
        fw = [fw0 * (1.0 - j / (len(fp) - 1)) ** 0.8 + 0.25 * SS for j in range(len(fp))]
        strokes.append((fp, fw))
        if rng.random() < 0.6 and len(fp) > 3:  # a twig on the fork
            j = int(rng.integers(1, len(fp) - 2))
            tx, ty = fp[j]
            tp = jag_path(rng, tx, ty, float(np.clip(tx - out_side * 0.08 * W, 0.12 * W, 0.88 * W)), min(H * 0.98, ty + 0.07 * H), 2, A * 0.18)
            strokes.append((tp, [fw0 * 0.45 * (1 - q / (len(tp) - 1)) + 0.2 * SS for q in range(len(tp))]))
    ys, xs = np.mgrid[0:H, 0:W].astype(np.float32)
    I = np.zeros((H, W), np.float32)
    for pts, ws in strokes:
        d, w = polyline_field(W, H, pts, ws, SS)
        corem = np.clip((w - d) / (1.2 * SS) + 0.5, 0, 1)  # anti-aliased hard core
        # two falloffs: a tight hot one (the body) and a wide faint one (the glow); both scale with the stroke width
        e = np.maximum(d - w * 0.6, 0)
        body = np.exp(-(e / (w * 1.7 + 1.5 * SS)) ** 1.25) * 0.78
        glow = np.exp(-(e / (w * 5.2 + 5 * SS)) ** 1.05) * 0.36
        I = np.maximum(I, np.maximum(corem, np.maximum(body, glow)))
    # the left and right edges must be empty (a beam shows a hard cut otherwise)
    edge = np.clip(np.minimum(xs, W - 1 - xs) / (0.10 * W), 0, 1) ** 1.3
    I = I * edge
    rgb = ramp_gold(np.clip(I, 0, 1))
    alpha = np.clip(I, 0, 1) ** 0.85
    img = np.dstack([rgb, alpha[..., None]])
    im = Image.fromarray((np.clip(img, 0, 1) * 255 + 0.5).astype(np.uint8), "RGBA").resize((256, 1024), Image.LANCZOS)
    im.save(os.path.join(OUT, name + ".png"))
    return im


def make_lichtenberg(name, seed, arms=9):
    SS = 2
    S = 1024 * SS
    rng = np.random.default_rng(seed)
    c = S / 2
    R = 0.94 * c
    strokes = []

    def grow(x, y, ang, width, reach, depth):
        """one arm: a jagged walk of total length `reach` on its own heading (a mild pull outward); the width runs to
        nothing at its end; children leave sideways, are shorter and thinner.  Nothing passes R."""
        pts, ws = [(x, y)], [width]
        gone = 0.0
        w0 = width
        while gone < reach:
            step = rng.uniform(0.03, 0.06) * c
            ang_w = ang + rng.uniform(-0.7, 0.7)
            nx, ny = x + math.cos(ang_w) * step, y + math.sin(ang_w) * step
            if math.hypot(nx - c, ny - c) > R:
                break
            radial = math.atan2(ny - c, nx - c)
            diff = (radial - ang + math.pi) % math.tau - math.pi
            ang += diff * 0.18 + rng.uniform(-0.12, 0.12)
            gone += step
            x, y = nx, ny
            width = w0 * max(0.0, 1 - gone / reach) ** 0.7 + 0.25 * SS
            pts.append((x, y))
            ws.append(width)
            if depth < 3 and rng.random() < (0.30, 0.24, 0.16)[depth] and gone < reach * 0.8:
                grow(x, y, ang + rng.choice([-1, 1]) * rng.uniform(0.55, 1.15), width * rng.uniform(0.5, 0.7),
                     (reach - gone) * rng.uniform(0.45, 0.8), depth + 1)
        ws[-1] = 0.15 * SS
        if len(pts) > 1:
            strokes.append((pts, ws))

    base = rng.uniform(0, math.tau)
    for i in range(arms):
        a = base + i / arms * math.tau + rng.uniform(-0.2, 0.2)
        grow(c, c, a, rng.uniform(5.5, 8.0) * SS, R * rng.uniform(0.82, 1.2), 0)
    I = np.zeros((S, S), np.float32)
    for pts, ws in strokes:
        d, w = polyline_field(S, S, pts, ws, SS)
        corem = np.clip((w - d) / (1.0 * SS) + 0.5, 0, 1)
        e = np.maximum(d - w * 0.5, 0)
        glow = np.exp(-(e / (w * 2.4 + 2.0 * SS)) ** 1.1) * 0.42
        I = np.maximum(I, np.maximum(corem, glow))
    ys, xs = np.mgrid[0:S, 0:S].astype(np.float32)
    rr = np.hypot(xs - c, ys - c) / c
    I *= np.clip((0.985 - rr) / 0.04, 0, 1)  # nothing beyond 0.985 of the half-width
    # a hot spot where the discharge entered
    I = np.maximum(I, np.exp(-(rr / 0.05) ** 2) * 0.9)
    a = np.clip(I, 0, 1)
    img = np.dstack([np.ones((S, S, 3), np.float32), a[..., None]])
    im = Image.fromarray((img * 255 + 0.5).astype(np.uint8), "RGBA").resize((1024, 1024), Image.LANCZOS)
    im.save(os.path.join(OUT, name + ".png"))
    return im


def make_court_ring(name, seed=5):
    SS = 2
    S = 1024 * SS
    rng = np.random.default_rng(seed)
    c = S / 2
    ys, xs = np.mgrid[0:S, 0:S].astype(np.float32)
    rr = np.hypot(xs - c, ys - c) / c  # 0 centre .. 1 edge of the image
    th = np.arctan2(ys - c, xs - c)
    px = 1.0 / c  # one supersampled pixel in rr units

    def line(r0, half):
        return np.clip((half - np.abs(rr - r0)) / (1.2 * px) + 0.5, 0, 1)

    EDGE = 0.90
    I = line(EDGE, 0.0075)  # the promise: the outer line
    I = np.maximum(I, line(0.800, 0.0022) * 0.85)  # thin inner line
    # teeth: 96 slots; inward triangles from the outer line, long every 12th, medium every 4th, short otherwise,
    # with a few slots left empty so that it does not read as a gear
    N = 96
    slot = (th + math.pi) / math.tau * N
    k = np.floor(slot).astype(np.int32) % N
    f = slot - np.floor(slot) - 0.5  # -0.5 .. 0.5 across the slot
    lens = np.zeros(N, np.float32)
    for i in range(N):
        if i % 12 == 0:
            lens[i] = 0.085
        elif i % 4 == 0:
            lens[i] = 0.05
        else:
            lens[i] = 0.026 if rng.random() > 0.18 else 0.0
    L = lens[k]
    depth = (EDGE - rr)  # > 0 inside the line
    halfw = np.where(L > 0, 0.34 * (1 - np.clip(depth / np.maximum(L, 1e-6), 0, 1)), 0)  # triangle: wide at the line, a point inward
    tooth = np.clip((halfw - np.abs(f)) * (N * rr * c * math.tau / N / c) / (1.5 * px) + 0.5, 0, 1)
    tooth = np.where((depth > 0) & (depth < L), tooth, 0)
    I = np.maximum(I, tooth)
    # eight nodes on the line: small lozenges
    for i in range(8):
        a = i / 8 * math.tau + math.pi / 8
        nxp, nyp = c + math.cos(a) * EDGE * c, c + math.sin(a) * EDGE * c
        ux, uy = math.cos(a), math.sin(a)
        dr = ((xs - nxp) * ux + (ys - nyp) * uy) / c
        dt = (-(xs - nxp) * uy + (ys - nyp) * ux) / c
        loz = np.clip((1 - (np.abs(dr) / 0.034 + np.abs(dt) / 0.016)) / (2.2 * px / 0.02) + 0.5, 0, 1)
        loz = np.where(dr > 0.0075, 0, loz)  # nothing outside the promise line
        I = np.maximum(I, loz)
    # soft inward glow: light spilling in from the edge
    glow = np.where(rr < EDGE, np.exp(-(np.abs(EDGE - rr) / 0.075) ** 1.2) * 0.34, np.exp(-((rr - EDGE) / 0.006) ** 2) * 0.34)
    I = np.maximum(I, glow)
    I = np.where(rr > EDGE + 0.012, 0, I)
    a = np.clip(I, 0, 1)
    img = np.dstack([np.ones((S, S, 3), np.float32), a[..., None]])
    im = Image.fromarray((img * 255 + 0.5).astype(np.uint8), "RGBA").resize((1024, 1024), Image.LANCZOS)
    im.save(os.path.join(OUT, name + ".png"))
    return im


MAKERS = {
    "bolt_a": lambda: make_bolt("bolt_a", 11, 2),
    "bolt_b": lambda: make_bolt("bolt_b", 23, 3, amp=0.24, kinks=10),
    "bolt_c": lambda: make_bolt("bolt_c", 37, 1, amp=0.28, kinks=8),
    "bolt_d": lambda: make_bolt("bolt_d", 58, 2, amp=0.22, kinks=11, core=4.4),
    "lichtenberg_a": lambda: make_lichtenberg("lichtenberg_a", 4, 9),
    "lichtenberg_b": lambda: make_lichtenberg("lichtenberg_b", 19, 7),
    "court_ring": lambda: make_court_ring("court_ring"),
}

if __name__ == "__main__":
    args = sys.argv[1:]
    if "--out" in args:
        k = args.index("--out")
        OUT = os.path.abspath(args[k + 1])
        del args[k:k + 2]
    os.makedirs(OUT, exist_ok=True)
    names = args or list(MAKERS)
    made = {}
    for n in names:
        made[n] = MAKERS[n]()
        print("made", n, made[n].size)
    # contact sheet on mid grey and on pale sky
    cells = []
    for n, im in made.items():
        for bg in ((70, 74, 84), (150, 190, 235)):
            t = Image.new("RGBA", im.size, bg + (255,))
            t.alpha_composite(im)
            h = 512
            cells.append(t.convert("RGB").resize((int(im.width * h / im.height), h), Image.LANCZOS))
    sheet = Image.new("RGB", (sum(c.width for c in cells) + 4 * len(cells), 512), (10, 10, 12))
    x = 0
    for c in cells:
        sheet.paste(c, (x, 0))
        x += c.width + 4
    os.makedirs(os.path.join(OUT, "_sheets"), exist_ok=True)
    p = os.path.join(OUT, "_sheets", "sheet_storm_set.jpg" if not args else "sheet_storm_" + "_".join(names[:2]) + ".jpg")
    sheet.save(p, quality=90)
    print(p)
