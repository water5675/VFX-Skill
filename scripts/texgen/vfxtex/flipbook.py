"""Flipbook sheets: NxN frames, left to right, top to bottom.

A frame function has the signature ``f(t, rng) -> RGBA float array`` (straight alpha,
square, rendered at cell_size * ss). ``t`` runs 0..1: for one-shot sheets frame 0 has
t=0 and the last frame t=1; for looping sheets t = i/N so frame N would equal frame 0.
``rng`` is a fresh ``np.random.default_rng(seed)`` for every frame, so random structure
drawn from it (positions, angles...) stays the same across frames and the shape evolves
continuously. A recipe that wants a new random draw per frame (lightning) can derive it
from t.
"""
from __future__ import annotations

import numpy as np

from .core import F, resolve, bleed, smoothstep


def margin_window(n, margin=0.04, ramp=0.025):
    """1 inside, 0 within `margin` of the border, smooth ramp in between."""
    i = (np.arange(n, dtype=F) + 0.5) / n
    e = np.minimum(i, 1.0 - i)
    w = smoothstep(margin, margin + ramp, e)
    return np.outer(w, w).astype(F)


def build_sheet(frame_fn, grid=4, size=1024, ss=2, seed=0, loop=False, margin=0.04, stats=None):
    cols, rows = (grid, grid) if isinstance(grid, int) else grid
    cw, ch = size // cols, size // rows
    n = cols * rows
    sheet = np.zeros((ch * rows, cw * cols, 4), F)
    win = None
    clipped = []
    for i in range(n):
        t = i / n if loop else i / max(1, n - 1)
        fr = np.asarray(frame_fn(t, np.random.default_rng(seed)), F)
        if win is None or win.shape[0] != fr.shape[0]:
            win = margin_window(fr.shape[0], margin)
        a = fr[..., 3]
        a2 = a * win
        clipped.append((float((a - a2).sum()), float(a.sum())))
        fr = fr.copy()
        fr[..., 3] = a2
        lo = bleed(resolve(fr, cw, ch))
        r, c = divmod(i, cols)
        sheet[r * ch:(r + 1) * ch, c * cw:(c + 1) * cw] = lo
    peak = max(c[1] for c in clipped) + 1e-6
    LAST_STATS["clipped_by_margin_max"] = round(max(c[0] / (c[1] + 1e-6) for c in clipped if c[1] > 0.05 * peak), 4)
    if stats is not None:
        stats.update(LAST_STATS)
    return sheet


LAST_STATS: dict = {}


def split_sheet(img, grid):
    cols, rows = (grid, grid) if isinstance(grid, int) else grid
    h, w = img.shape[:2]
    ch, cw = h // rows, w // cols
    return [img[r * ch:(r + 1) * ch, c * cw:(c + 1) * cw] for r in range(rows) for c in range(cols)]


def parse_grid(s):
    if s in (None, "", "-"):
        return None
    a, b = s.lower().split("x")
    return int(a), int(b)
