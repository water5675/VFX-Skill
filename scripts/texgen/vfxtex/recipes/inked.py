"""Inked set (1.1.0 pass 2c): flat, outlined bolt strips for Beams and a tick-dial ring for a floor hero layer.

The bolt strips break the "white + alpha" convention on purpose: the fill is white (a Beam's Color tints it) and the
outline is near-black ink painted into the same texture.  A Beam multiplies the whole texture by its Color, so the ink
stays dark under any tint, but only while the beam is alpha-blended (LightEmission 0): an additive beam adds the ink
as nothing and the outline is gone.

Strip geometry (the four bolt strips, 256 x 1024, image Y along the beam, top = Attachment0):
  fill    14.0 % of the strip width (HF = half of it)
  outline  4.4 % of the strip width on each side, constant (a distance band round the fill)
so at Beam Width 6 the fill is 0.84 studs and the outline 0.26 studs.  Drawn for a beam four times as long as it is
wide (Stretch, TextureLength 1); on another aspect the outline of the slanted runs gets thinner or thicker.
The straight segment strip (ink_seg) has the same outline-to-fill ratio and fills its strip (fill 56 %, outline
17.5 % on each side).
"""
from __future__ import annotations

import math
import numpy as np

from ..core import F, TAU, Canvas, cover, sd_polygon, sd_capsule, sd_box, polar, finish
from . import recipe, beam

HF = 0.035      # fill half-width in canvas units (the strip is 0.5 units wide)
OL = 0.022      # outline thickness in canvas units
INK = 0.06      # luminance of the outline (near-black, neutral: a tint cannot colour it)

# Centre lines as (u, v): u across the strip in [-1, 1], v down the strip in [0, 1].  Long slanted runs joined by
# short sideways jogs (a stepped bolt).  Every line enters at the top centre and leaves at the bottom centre,
# vertical, so strips chain end to end and tile under TextureMode Wrap.
SHAPES = {
    "a": [(0, -0.08), (0, 0.03), (-0.56, 0.285), (0.20, 0.315), (-0.24, 0.60), (0.58, 0.63), (0, 0.97), (0, 1.08)],
    "b": [(0, -0.08), (0, 0.03), (0.50, 0.215), (-0.22, 0.245), (0.30, 0.47), (-0.42, 0.50), (0.14, 0.725),
          (-0.58, 0.755), (0, 0.97), (0, 1.08)],
    "c": [(0, -0.08), (0, 0.03), (-0.34, 0.15), (0.56, 0.185), (0.06, 0.53), (0.50, 0.56), (-0.20, 0.80),
          (0.34, 0.83), (0, 0.97), (0, 1.08)],
    "tip": [(0, -0.08), (0, 0.03), (0.52, 0.25), (-0.26, 0.28), (0.22, 0.56), (-0.50, 0.59), (0, 0.985)],
}


def _to_xy(uv):
    return np.array([(0.25 * u, 1.0 - 2.0 * v) for u, v in uv], np.float64)


def _mitre_polygon(pts, widths, limit=3.0):
    """Outline polygon of a polyline stroke with mitre joins (per-point half-widths; 0 = a point)."""
    n = len(pts)
    left, right = [], []
    for i in range(n):
        p = pts[i]
        d0 = pts[i] - pts[i - 1] if i > 0 else pts[1] - pts[0]
        d1 = pts[i + 1] - pts[i] if i < n - 1 else pts[i] - pts[i - 1]
        d0 = d0 / (np.hypot(*d0) + 1e-12)
        d1 = d1 / (np.hypot(*d1) + 1e-12)
        n0 = np.array([-d0[1], d0[0]])
        n1 = np.array([-d1[1], d1[0]])
        m = n0 + n1
        m = m / (np.hypot(*m) + 1e-12)
        k = 1.0 / max(1e-6, float(m @ n0))
        w = widths[i] * min(k, limit)
        if widths[i] <= 0:
            left.append(p)
            continue
        left.append(p + m * w)
        right.append(p - m * w)
    return np.array(left + right[::-1], F)


def _inked(sd, cv):
    fill = cover(sd, cv.px)
    alpha = cover(sd - OL, cv.px)
    lum = INK + (1.0 - INK) * fill
    return lum, alpha


def _bolt(shape, size, ss):
    w, h = size
    cv = Canvas(h * ss, w * ss)
    pts = _to_xy(SHAPES[shape])
    widths = np.full(len(pts), HF)
    if shape == "tip":
        widths[-1] = 0.0
    sd = sd_polygon(cv.X, cv.Y, _mitre_polygon(pts, widths))
    lum, alpha = _inked(sd, cv)
    return finish(lum, alpha, w, h)


_USE = ("For Beams: a flat, inked bolt (image Y runs along the beam; top = Attachment0). A stepped stroke, %s, from the "
        "top centre to the bottom centre: white fill 14 %% of the strip width (the Beam's Color tints it), near-black "
        "outline 4.4 %% on each side painted in. LightEmission 0 (an additive beam loses the outline), FaceCamera, "
        "TextureMode Stretch, TextureLength 1, Width = length / 4. %s")


@recipe("strip", axis="v", size=(256, 1024),
        use=_USE % ("long slanted runs joined by short sideways jogs (ink_bolt_a 2 jogs, ink_bolt_b 3, ink_bolt_c 3 "
                    "uneven)", "Open ends: strips chain in a straight line and tile under Wrap. Swap two or three of "
                    "the shapes inside 0.2 s (categories/lightning.md, 'Flat, inked bolt')."),
        roblox=beam("Stretch", light=(0.0, 0.0), extra={"TextureLength": 1, "FaceCamera": True,
                                                        "note": "image Y runs along the length; Width = length / 4"}),
        tint=(1.0, 0.77, 0.16))
def ink_bolt(seed=0, size=(256, 1024), ss=2, shape="a"):
    return _bolt(shape, size, ss)


@recipe("strip", axis=None, size=(256, 1024),
        use=_USE % ("2 jogs", "The foot is a closed, inked point 0.985 down the strip (the last piece of a chain, a "
                    "short single bolt, a branch); the top is open."),
        roblox=beam("Stretch", light=(0.0, 0.0), extra={"TextureLength": 1, "FaceCamera": True,
                                                        "note": "image Y runs along the length; Width = length / 4"}),
        tint=(1.0, 0.77, 0.16))
def ink_bolt_tip(seed=0, size=(256, 1024), ss=2):
    return _bolt("tip", size, ss)


# The straight segment fills its strip: a polyline's segments are short against their stroke (the blind trial's rods:
# 0.9 wide, a few studs long), so the stroke takes 91 % of the width, with the bolt strips' outline-to-fill ratio.
SEG_HF = 0.140     # fill half-width (fill = 56 % of the strip width)
SEG_OL = 0.0877    # outline (17.5 % of the strip width on each side)


@recipe("strip", axis=None, size=(256, 1024),
        use="For Beams: one straight segment of an inked polyline with corners (image Y along the beam). The stroke "
            "fills the strip: white fill 56 % of the strip width with a round, un-inked cap at each end, near-black "
            "outline 17.5 % on each side along the straight part only. The cap centres sit 7.2 % of the length inside "
            "each end: make every beam 1.168 times its segment (0.084 of the segment added at each end) and the caps "
            "of two segments share the joint. Caps are round when the beam is four times as long as wide (3 to 5 "
            "reads round). LightEmission 0, FaceCamera, TextureMode Stretch, TextureLength 1. What a corner still "
            "shows: categories/lightning.md, 'Flat, inked bolt'.",
        roblox=beam("Stretch", light=(0.0, 0.0), extra={"TextureLength": 1, "FaceCamera": True,
                                                        "note": "image Y runs along the length; Width = length / 4"}),
        tint=(1.0, 0.77, 0.16))
def ink_seg(seed=0, size=(256, 1024), ss=2):
    w, h = size
    cv = Canvas(h * ss, w * ss)
    HF, OL = SEG_HF, SEG_OL
    yc = 1.0 - HF - 0.004
    fill = cover(sd_capsule(cv.X, cv.Y, 0.0, -yc, 0.0, yc, HF), cv.px)
    box = cover(sd_box(cv.X, cv.Y, HF + OL, yc), cv.px)
    alpha = np.maximum(fill, box)
    lum = INK + (1.0 - INK) * fill
    return finish(lum, alpha, w, h)


# ----------------------------------------------------------------------------------------------------------------
# tick dial
# ----------------------------------------------------------------------------------------------------------------
DIAL = dict(outer=0.900, outer_hw=0.007, inner=0.740, inner_hw=0.004,
            minor=(60, 0.845, 0.0055), mid=(12, 0.810, 0.0085), quarter=(4, 0.765, 0.018, 0.007))


def _ticks(r, th, n, r_in, r_out, w_out, w_in=None):
    """Radial bars at n even angles, from r_in to r_out; half-width w_out at the rim, w_in at the inner end."""
    step = TAU / n
    dth = th - np.round(th / step) * step
    xr = r * np.cos(dth)
    xt = np.abs(r * np.sin(dth))
    w_in = w_out if w_in is None else w_in
    k = np.clip((xr - r_in) / (r_out - r_in), 0.0, 1.0)
    w = w_in + (w_out - w_in) * k
    return np.maximum(xt - w, np.abs(xr - 0.5 * (r_in + r_out)) - 0.5 * (r_out - r_in))


@recipe("single",
        use="Floor decal for a hero layer: a tick dial. Crisp outer line centred on 0.90 of the half-width (scale the "
            "mesh by radius / 0.90 and the line is the edge; nothing is drawn outside 0.907), 60 ticks pointing "
            "inward (every 6 degrees, to 0.845), every fifth longer (to 0.81), the four quarters longest and "
            "tapered (to 0.765), thin inner line at 0.74. White with alpha, no glyphs: tint it. Turn a second copy "
            "against it to count a fuse down.",
        roblox={"class": "Decal on disc_planar / flat ParticleEmitter", "LightEmission": [0, 1],
                "note": "Kit.decal on a disc_planar mesh, Scale = radius / 0.90"},
        tint=(1.0, 0.77, 0.16))
def tick_dial(seed=0, size=1024, ss=2):
    cv = Canvas(size * ss)
    r, th = polar(cv.X, cv.Y)
    D = DIAL
    sd = np.abs(r - D["outer"]) - D["outer_hw"]
    sd = np.minimum(sd, np.abs(r - D["inner"]) - D["inner_hw"])
    rim = D["outer"]
    n, r_in, w = D["minor"]
    sd = np.minimum(sd, _ticks(r, th, n, r_in, rim, w))
    n, r_in, w = D["mid"]
    sd = np.minimum(sd, _ticks(r, th, n, r_in, rim, w))
    n, r_in, w, w_in = D["quarter"]
    sd = np.minimum(sd, _ticks(r, th, n, r_in, rim, w, w_in))
    alpha = cover(sd, cv.px)
    return finish(np.ones_like(alpha), alpha, size, size)
