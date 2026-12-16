r"""Pair boxes: proposes the two rectangles pair_metrics.py needs, and draws them for you to check.

pair_metrics.py measures ours and the reference inside two rectangles of one pair recording.  A wrong rectangle
makes every number wrong (a box that cuts the reference in half, a box with the neighbour's light in it).  This
tool looks at the same frames pair_metrics.py will read, finds what differs from the bare frame over the window,
splits that into the left and the right subject, and puts a box with a margin around each.

    python pair_boxes.py --video out\_video\pr1.mp4 --t0 5.70 --dur 0.5 --base 8.55 --out pr1_boxes_check.jpg

(tested on a slash and a projectile pair recording of the demos, evidence/tests/KIT9/k9c_pairboxes_*.jpg)

Inputs (the first four exactly as you will give them to pair_metrics.py)
  --video        the pair recording (both subjects in one shot)
  --t0 --dur     start and length of the window, seconds of the video
  --base         time of the bare frame: same camera, both rigs, effects off   [--base-video when it is another file]
  --out          the check picture (required: the picture is the point)
  --ours left|right   which subject is ours (default left)
  --split X      where the one ends and the other begins, fraction of the frame width (default: the widest empty
                 gap between the two; give it when the effects touch)
  --band T,B     rows that count, fractions of the frame height (default 0.05,0.97: the pass label line at the top
                 and the clock strip at the bottom change between passes and are not the effect)
  --margin M     room around each effect, as a share of its larger side (default 0.10)
  --frames N     a pixel belongs to the effect when it differs from the bare frame (by more than 0.06, the
                 threshold of pair_metrics.py) in at least N frames of the window (default 3 = 0.1 s; in a 0.5 s
                 window that is the 15 % pair_metrics.py uses for width and height)
Output
  - the check picture: the bare frame, the frame of the window that differs most, and the map of what changed,
    each with the split line and the boxes (yellow = ours, cyan = reference; thick = the same-size pair, thin =
    each subject's own tight box);
  - on the console the two argument lines for pair_metrics.py: --ours / --ref as same-size rectangles (the plain
    run), and the tight boxes for a second run with --normalise given.

This is a proposal, never the last word.  OPEN THE CHECK PICTURE.  Each box must hold its whole effect (flame top,
floor ring, light pool) and nothing of its neighbour; then run pair_metrics.py and look at the boxes on its own
board again.

Limits
- It sees pixel differences, not effects.  A rig that moves (a flinch, a swing), a shadow, a floor that the effect
  lights up and a prop that was not in the bare frame all count as "changed"; a faint glow under the threshold and
  a part that shows in one or two frames only do not.  The green outline in the change map shows what was counted.
- The boxes belong to the window you gave.  For several windows of one pass (the hit, the tail) run it once over
  the whole span and use those boxes for every window you compare.
- A bare frame from another camera or another backdrop makes the whole frame "changed": the tool says so and stops.
- Two effects that touch or overlap have no gap: the tool splits at the thinnest column and says so; give --split
  or move the reference further to the side and film again.
- The same-size boxes are as large as the larger effect needs.  When that does not fit beside the neighbour or in
  the frame the box is cut there, the two sizes differ, and the tool says so: use --normalise in pair_metrics.py.
- A window in which next to nothing happens (wrong --t0) gives no box.
Needs: Python 3 with numpy and Pillow, ffmpeg and ffprobe on the path; pair_metrics.py in the same folder.
"""
import argparse
import os
import sys

import numpy as np
from PIL import Image, ImageDraw

sys.dont_write_bytecode = True  # no __pycache__ beside the shipped tools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pair_metrics as pm  # noqa: E402  (the same frame reader and thresholds the numbers come from)

YELLOW, CYAN, WHITE, ORANGE = (255, 255, 0), (0, 255, 255), (255, 255, 255), (255, 150, 60)


def runs(flags):
    """[(start, end)] of the True runs of a 1-D boolean array, end exclusive."""
    out, start = [], None
    for i, f in enumerate(flags):
        if f and start is None:
            start = i
        elif not f and start is not None:
            out.append((start, i))
            start = None
    if start is not None:
        out.append((start, len(flags)))
    return out


def find_split(mask):
    """(column where the left subject ends and the right begins, True when a clean gap was found) or (None, False)."""
    col = mask.sum(axis=0).astype(np.float64)
    if col.sum() == 0:
        return None, False
    used = np.nonzero(col > 0)[0]
    lo, hi = int(used[0]), int(used[-1])
    empty = col <= 0.02 * col.max()
    gaps = [(a, b) for a, b in runs(empty) if a > lo and b <= hi]
    w = mask.shape[1]
    if gaps:
        a, b = max(gaps, key=lambda g: g[1] - g[0])
        left, right = col[:a].sum(), col[b:].sum()
        if b - a >= max(2, int(0.01 * w)) and min(left, right) >= 0.03 * col.sum():
            return (a + b) // 2, True
    # no gap: the thinnest column between the two halves of the mass
    cum = np.cumsum(col) / col.sum()
    a, b = int(np.searchsorted(cum, 0.25)), int(np.searchsorted(cum, 0.75))
    if b <= a + 2:
        return None, False
    smooth = np.convolve(col, np.ones(9) / 9, mode="same")
    return a + int(np.argmin(smooth[a:b + 1])), False


def bbox(mask):
    ys, xs = np.nonzero(mask)
    if ys.size == 0:
        return None
    return [int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1]


def main():
    ap = argparse.ArgumentParser(description="Proposes the --ours / --ref rectangles for pair_metrics.py and draws them to check.")
    ap.add_argument("--video", required=True)
    ap.add_argument("--t0", type=float, required=True)
    ap.add_argument("--dur", type=float, required=True)
    ap.add_argument("--base", type=float, required=True, help="time of the bare frame (same camera, effects off)")
    ap.add_argument("--base-video")
    ap.add_argument("--out", required=True, help="the check picture")
    ap.add_argument("--ours", choices=["left", "right"], default="left", help="which subject is ours")
    ap.add_argument("--split", type=float, default=None, help="where one subject ends and the other begins, fraction of the width")
    ap.add_argument("--band", default="0.05,0.97", help='rows that count, "top,bottom" as fractions')
    ap.add_argument("--margin", type=float, default=0.10)
    ap.add_argument("--frames", type=int, default=3, help="a pixel counts when it differs from the bare frame in at least this many frames")
    ap.add_argument("--fps", type=float, default=30.0)
    ap.add_argument("--ours-name", default="ours")
    ap.add_argument("--ref-name", default="reference")
    a = ap.parse_args()

    w, h = pm.probe(a.video)
    aw = pm.AW
    ah = int(round(aw * h / w / 2)) * 2
    fr = pm.read_frames(a.video, a.t0, a.dur, a.fps, aw, ah)
    bv = a.base_video or a.video
    bw, bh = pm.probe(bv)
    if abs(bw / bh - w / h) > 0.01:
        sys.exit("the bare-frame video has a different shape")
    base = pm.read_frames(bv, a.base, 0.12, a.fps, aw, ah)[0]
    try:
        top, bottom = (float(x) for x in a.band.split(","))
    except ValueError:
        sys.exit('--band needs the form "top,bottom", for example 0.05,0.97')
    r0, r1 = int(round(top * ah)), int(round(bottom * ah))

    d = np.abs(fr - base[None]).max(axis=-1)                 # (n, h, w): how far each pixel is from the bare frame
    share = (d > 0.06).mean(axis=0)                           # in which share of the frames it differs
    raw = (d > 0.06).sum(axis=0) >= min(a.frames, fr.shape[0])
    raw[:r0] = False
    raw[r1:] = False
    whole = float(raw[r0:r1].mean())
    # single pixels and thin noise lines out: a pixel stays when a third of its 5x5 neighbourhood changed too
    mask = raw & (pm.box(raw.astype(np.float32), 2) >= 0.33)
    notes = []
    print(f"pair boxes | {os.path.basename(a.video)} | window {a.t0:.2f}-{a.t0 + a.dur:.2f} s ({fr.shape[0]} frames) | bare frame {a.base:.2f} s")
    if whole > 0.60:
        sys.exit(f"{whole:.0%} of the frame differs from the bare frame: it is not the same camera or backdrop "
                 "(wrong --base?). No boxes.")
    if int(mask.sum()) < 30:
        sys.exit("next to nothing differs from the bare frame in this window (wrong --t0, or the bare frame has the effects on). No boxes.")
    if float(mask.mean()) < 0.02:
        notes.append(f"Only {float(mask.mean()):.1%} of the frame changes in this window. If the effects are larger than that, "
                     "--t0 misses them and these boxes hold a moving rig or a shadow: look at the middle picture.")

    if a.split is not None:
        split, clean = int(round(a.split * aw)), True
    else:
        split, clean = find_split(mask)
        if split is None:
            sys.exit("only one subject changes in this window: no second mass to box. Check --t0 / --dur, or give --split.")
        if not clean:
            notes.append("NO GAP between the two effects: they touch or overlap, the split is the thinnest column. "
                         "Check it; give --split, or film with the reference further to the side.")
    sides = {"left": (0, split), "right": (split, aw)}
    who = {"ours": a.ours, "ref": "right" if a.ours == "left" else "left"}
    names = {"ours": a.ours_name, "ref": a.ref_name}
    tight = {}
    for key in ("ours", "ref"):
        x0, x1 = sides[who[key]]
        part = np.zeros_like(mask)
        part[:, x0:x1] = mask[:, x0:x1]
        b = bbox(part)
        if b is None:
            sys.exit(f"nothing changes on the {who[key]} side ({names[key]}): check --ours / --split and the window.")
        tight[key] = b
        if b[0] <= 1 or b[2] >= aw - 1 or b[1] <= r0 + 1 or b[3] >= r1 - 1:
            notes.append(f"{names[key]}: the effect runs to the edge of the frame (or of --band). No box can hold all of it: "
                         "film wider, or box the contact region and say so.")
        if (who[key] == "left" and b[2] >= split - 1) or (who[key] == "right" and b[0] <= split + 1):
            if clean and a.split is None:
                pass
            else:
                notes.append(f"{names[key]}: the effect reaches the split line; part of it may be in the neighbour's box.")

    # tight box + margin per subject, then one size for both (the larger), kept on its own side and in the frame
    grown = {}
    for key, b in tight.items():
        m = a.margin * max(b[2] - b[0], b[3] - b[1])
        grown[key] = [b[0] - m, b[1] - m, b[2] + m, b[3] + m]
    want_w = max(g[2] - g[0] for g in grown.values())
    want_h = max(g[3] - g[1] for g in grown.values())
    bw_ = min(want_w, split, aw - split)                      # both boxes get this size: what fits on the narrower side
    bh_ = min(want_h, r1 - r0)
    if bw_ < want_w - 0.5 or bh_ < want_h - 0.5:
        notes.append(f"The same-size boxes are smaller than the larger effect needs with its margin "
                     f"({bw_ / aw:.0%} x {bh_ / ah:.0%} of the frame instead of {want_w / aw:.0%} x {want_h / ah:.0%}): "
                     "the neighbour or the frame edge is too near. Film with more room, or use the tight boxes with --normalise given.")
    same = {}
    for key, g in grown.items():
        lim0, lim1 = sides[who[key]]
        cx, cy = (g[0] + g[2]) / 2, (g[1] + g[3]) / 2
        x0 = min(max(cx - bw_ / 2, lim0), lim1 - bw_)         # slide to stay on its own side
        y0 = min(max(cy - bh_ / 2, r0), r1 - bh_)             # and inside the rows that count
        same[key] = [x0, y0, x0 + bw_, y0 + bh_]
        t = tight[key]
        if t[0] < x0 - 0.5 or t[2] > x0 + bw_ + 0.5 or t[1] < y0 - 0.5 or t[3] > y0 + bh_ + 0.5:
            notes.append(f"{names[key]}: the same-size box does not hold the whole effect.")
        elif min(t[0] - x0, x0 + bw_ - t[2], t[1] - y0, y0 + bh_ - t[3]) < 2:
            notes.append(f"{names[key]}: the effect touches an edge of its same-size box (no margin there): pair_metrics.py "
                         "will print CHECK THE BOX.")
    for key in ("ours", "ref"):  # a tight box for --normalise given: the effect plus a small rim
        t = tight[key]
        lim0, lim1 = sides[who[key]]
        m = max(2.0, 0.03 * max(t[2] - t[0], t[3] - t[1]))
        tight[key] = [max(lim0, t[0] - m), max(0, t[1] - m), min(lim1, t[2] + m), min(ah, t[3] + m)]

    def frac(b):
        return f"{b[0] / aw:.3f},{b[1] / ah:.3f},{b[2] / aw:.3f},{b[3] / ah:.3f}"

    for key in ("ours", "ref"):
        t = tight[key]
        print(f"  {names[key]:<16s} ({who[key]:5s}) effect found at x {t[0] / aw:.3f}..{t[2] / aw:.3f}, y {t[1] / ah:.3f}..{t[3] / ah:.3f}"
              f"  = {(t[2] - t[0]) / aw:.0%} x {(t[3] - t[1]) / ah:.0%} of the frame")
    print(f"  split at x = {split / aw:.3f}" + ("" if clean else "  (NO GAP)") + f"; rows {top:g}..{bottom:g} counted; "
          f"{float(mask.mean()):.1%} of the frame changed")
    print("same-size rectangles (the plain run of pair_metrics.py):")
    print(f"  --ours {frac(same['ours'])} --ref {frac(same['ref'])}")
    print("tight box per subject (a second run, sizes apart):")
    print(f"  --ours {frac(tight['ours'])} --ref {frac(tight['ref'])} --normalise given")
    for n in notes:
        print("  ! " + n)

    # ---- the check picture
    S = 1.5
    pw, ph = int(aw * S), int(ah * S)
    peak = int(np.argmax(d[:, r0:r1].mean(axis=(1, 2))))
    heat = pm.heat(share, 1.0)
    edge = mask & ~(np.roll(mask, 1, 0) & np.roll(mask, -1, 0) & np.roll(mask, 1, 1) & np.roll(mask, -1, 1))
    heat[edge] = (90, 255, 90)
    panels = [("bare frame (the boxes must hold nothing but backdrop and rigs here)", (base.clip(0, 1) * 255).astype(np.uint8)),
              (f"frame of the window that differs most (t = {a.t0 + peak / a.fps:.2f} s): is each whole effect inside its box?",
               (fr[peak].clip(0, 1) * 255).astype(np.uint8)),
              ("what changed over the window (bright = in most frames; green line = counted as effect)", heat)]
    probe = ImageDraw.Draw(Image.new("RGB", (8, 8)))
    note_lines = []
    for n in notes:  # wrap to the picture's width
        cur = "!"
        for word in n.split(" "):
            if probe.textlength(cur + " " + word) > pw - 10:
                note_lines.append(cur)
                cur = "  " + word
            else:
                cur += " " + word
        note_lines.append(cur)
    head, gap, foot = 64, 24, 18 * (len(note_lines) + 4) + 10
    board = Image.new("RGB", (pw + 20, head + len(panels) * (ph + gap) + foot), (16, 16, 18))
    dr = ImageDraw.Draw(board)
    dr.text((10, 6), f"pair boxes | {os.path.basename(a.video)} | window {a.t0:.2f}-{a.t0 + a.dur:.2f} s | bare frame {a.base:.2f} s"
            "   A PROPOSAL: CHECK IT", fill=WHITE)
    dr.text((10, 24), f"yellow = {names['ours']} ({who['ours']}), cyan = {names['ref']} ({who['ref']}); thick = same-size pair for "
            "pair_metrics.py, thin = tight box per subject; white line = split", fill=(190, 190, 190))
    dr.text((10, 42), f"--ours {frac(same['ours'])} --ref {frac(same['ref'])}", fill=WHITE)
    y = head
    for text, arr in panels:
        dr.text((10, y + 2), text, fill=(170, 170, 170))
        y += gap - 6
        im = Image.fromarray(arr).resize((pw, ph), Image.LANCZOS)
        board.paste(im, (10, y))
        dr.line([(10 + split * S, y), (10 + split * S, y + ph)], fill=WHITE, width=1)
        dr.line([(10, y + r0 * S), (10 + pw, y + r0 * S)], fill=(120, 120, 120), width=1)
        dr.line([(10, y + r1 * S), (10 + pw, y + r1 * S)], fill=(120, 120, 120), width=1)
        for key, colour in (("ours", YELLOW), ("ref", CYAN)):
            b = same[key]
            dr.rectangle([10 + b[0] * S, y + b[1] * S, 10 + b[2] * S - 1, y + b[3] * S - 1], outline=colour, width=3)
            t = tight[key]
            dr.rectangle([10 + t[0] * S, y + t[1] * S, 10 + t[2] * S - 1, y + t[3] * S - 1], outline=colour, width=1)
        y += ph + 6
    y += 4
    dr.text((10, y), f"same-size: --ours {frac(same['ours'])} --ref {frac(same['ref'])}", fill=WHITE)
    dr.text((10, y + 18), f"tight:     --ours {frac(tight['ours'])} --ref {frac(tight['ref'])} --normalise given", fill=WHITE)
    yy = y + 36
    for line in note_lines:
        dr.text((10, yy), line, fill=ORANGE)
        yy += 18
    dr.text((10, yy), "Each box must hold its whole effect and nothing of its neighbour. Pixel differences only: a moving rig or "
            "shadow counts, a faint glow may not.", fill=(140, 220, 140))
    os.makedirs(os.path.dirname(os.path.abspath(a.out)), exist_ok=True)
    board.save(a.out, quality=90)
    print(f"check picture: {a.out}")
    print("OPEN IT before you use the boxes: each box must hold its whole effect and nothing of its neighbour. "
          "This is a proposal from pixel differences, not a measurement.")


if __name__ == "__main__":
    sys.exit(main())
