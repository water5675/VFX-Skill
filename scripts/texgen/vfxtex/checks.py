"""Numeric quality checks: cell margins, strip wrap seams, flipbook life curve, loops, bleed."""
from __future__ import annotations

import numpy as np

from .flipbook import split_sheet


def cell_margin_max(img, grid, margin=0.04):
    """Largest alpha found inside the outer `margin` band of any cell (should be 0)."""
    worst = 0.0
    for fr in split_sheet(img, grid):
        h, w = fr.shape[:2]
        b = max(1, int(np.floor(margin * h)))
        a = fr[..., 3]
        band = np.concatenate([a[:b].ravel(), a[-b:].ravel(), a[:, :b].ravel(), a[:, -b:].ravel()])
        worst = max(worst, float(band.max()))
    return worst


def border_max(img, frac=0.01, sides="all"):
    a = img[..., 3]
    h, w = a.shape
    by, bx = max(1, int(h * frac)), max(1, int(w * frac))
    parts = []
    if sides in ("all", "tb"):
        parts += [a[:by].ravel(), a[-by:].ravel()]
    if sides in ("all", "lr"):
        parts += [a[:, :bx].ravel(), a[:, -bx:].ravel()]
    return float(np.concatenate(parts).max())


def wrap_ratio(img, axis="u"):
    """Seam difference across the wrap edge divided by the 95th percentile of all neighbour
    column differences (<= 1.0 = the seam is no stronger than ordinary detail; >> 1 = visible seam)."""
    pm = img[..., :3] * img[..., 3:4]
    pm = np.concatenate([pm, img[..., 3:4]], axis=2)
    if axis == "v":
        pm = pm.transpose(1, 0, 2)
    cols = np.abs(np.diff(pm, axis=1)).mean(axis=(0, 2))
    d_edge = np.abs(pm[:, 0] - pm[:, -1]).mean()
    return float(d_edge / (np.percentile(cols, 95) + 1e-9))


def life_curve(img, grid):
    return [float(f[..., 3].sum()) for f in split_sheet(img, grid)]


def loop_ratio(img, grid):
    fr = [f[..., 3] * 1.0 for f in split_sheet(img, grid)]
    cons = [np.abs(fr[i + 1] - fr[i]).mean() for i in range(len(fr) - 1)]
    wrap = np.abs(fr[0] - fr[-1]).mean()
    return float(wrap / (np.mean(cons) + 1e-9))


def continuity(img, grid):
    """Max consecutive frame difference / median (spikes = jumps)."""
    fr = [f[..., 3] for f in split_sheet(img, grid)]
    cons = np.array([np.abs(fr[i + 1] - fr[i]).mean() for i in range(len(fr) - 1)])
    return float(cons.max() / (np.median(cons) + 1e-9))


def dark_fringe_fraction(img):
    """Fraction of fully transparent pixels whose RGB is (near) black: should be ~0."""
    a = img[..., 3]
    m = a <= 0.0
    if m.sum() == 0:
        return 0.0
    rgb = img[..., :3][m]
    return float((rgb.max(axis=1) < 0.02).mean())
