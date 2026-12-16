"""Pair metrics: our effect against a reference effect filmed in the same recording.

A self-given score cannot tell "looks professional" from "runs".  This puts numbers on the things a viewer sees at a
glance when two effects stand side by side at the same camera: is it light or an object, does it move, how much of
the frame does it own, is there fine detail, are there white-hot cores.

    python pair_metrics.py --video pair.mp4 --t0 7.9 --dur 1.6 \
        --ours 0.18,0.02,0.49,0.98 --ref 0.49,0.02,0.80,0.98 \
        [--base 12.4 | --base-video bare.mp4 --base 0.5] \
        [--ours-name "ours"] [--ref-name "R6-AURA"] [--fps 30] [--out board.jpg] [--normalise [fit|given]]

Rectangles are x0,y0,x1,y1 as fractions of the frame; give both subjects rectangles of the same size.
--base is the time of a frame at the SAME camera with both effects off (film it in every pair shot).  With a
baseline the tool measures what the effect adds to and takes from the picture; without one it can only measure what
changes over time, and says so.

All numbers come from a 640-pixel-wide copy of the frame, so they compare two subjects in the same shot, not two
different shots.  What they mean:
  cover       share of the rectangle the effect changes (with a baseline) or animates (without)
  lighter     share of the changed pixels that got brighter       (light adds)
  darker      share of the changed pixels that got darker         (an opaque shape covers)
  gain        mean brightness added over the changed pixels, in percent of full white
  white_hot   share of the rectangle that is near white (all channels above 0.90) and was not before
  motion      mean brightness change between consecutive frames inside the effect, percent of full white
  flicker     share of the effect's pixels whose brightness swings by more than 0.05 over the clip (baseline only)
  twinkle     share of the effect's pixels that are, for a moment, much brighter (0.25) than their own usual value:
              sparkles, glints, flashes, fresh flame tongues
  contrast    mean local contrast at a 3-pixel scale inside the effect, percent.  Crisp sparkles AND hard cut-out
              edges both raise it, so it cannot tell them apart: read it with the close sheet, never alone
  height/width  extent of the effect inside the rectangle, as a share of the rectangle

--normalise (without it nothing changes): one box per subject, for a subject that is smaller than the reference by
its use.  With same-size rectangles such a subject flags SMALL, SHORT and often NO HOT CORES whatever it looks like,
because cover and white_hot are shares of the rectangle.  With the switch the rectangles may have any size.  The
tool first prints the usual table for the rectangles as given, then a second one, "own box":
  --normalise        (= fit) inside each rectangle the tool finds the subject's own box: grown from the densest spot
                     of the pixels the effect changes strongly (by more than 0.20 in over 15 % of the frames) through
                     everything that hangs together with it, plus a tenth of the box as margin
  --normalise given  the rectangles you gave are the boxes (draw each tight around its subject yourself)
Each box is cut from the video at its full resolution and both are brought to the same number of pixels (the larger
box is scaled down to the smaller one, at most 160,000 pixels), so motion, twinkle and the 3-pixel contrast mean the
same on both, and every share is a share of the subject's own box.  The size goes into its own row, box = share of
the frame that the subject's box takes, and into a "size" line.  In the own-box table SMALL becomes SPARSE (ours fills
less of its own box) and SHORT and CHECK THE BOX are left out (a box that fits its subject always touches it).  The
picture shows the two boxes as they were measured: look at them first.  A neighbour's light or a prop that touches
the effect is inside the box; loose sparks far from the body and a faint light pool wider than the margin are not.

Limits, measured on the first use (the rejected leaf aura beside R6-AURA): without a baseline the tool still caught
"no hot cores", "small" and, against a flame aura, "still"; it could not see "object, not light", which needs the
bare frame.  Numbers support the eye on a pair board; they do not replace it.
"""
import argparse
import json
import subprocess
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

AW = 640
LUMA = np.array([0.2126, 0.7152, 0.0722], dtype=np.float32)


def probe(video):
    out = subprocess.run(
        ["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries", "stream=width,height", "-of", "csv=p=0", str(video)],
        capture_output=True, text=True, check=True,
    ).stdout.strip()
    w, h = [int(x) for x in out.replace("\n", ",").split(",")[:2]]
    return w, h


def read_frames(video, t0, dur, fps, aw, ah):
    cmd = ["ffmpeg", "-v", "error", "-ss", f"{t0:.3f}", "-t", f"{dur:.3f}", "-i", str(video),
           "-vf", f"fps={fps},scale={aw}:{ah}:flags=area", "-f", "rawvideo", "-pix_fmt", "rgb24", "-"]
    raw = subprocess.run(cmd, capture_output=True, check=True).stdout
    n = len(raw) // (aw * ah * 3)
    if n == 0:
        raise SystemExit(f"no frames read from {video} at {t0} s")
    return np.frombuffer(raw[: n * aw * ah * 3], dtype=np.uint8).reshape(n, ah, aw, 3).astype(np.float32) / 255.0


NORM_AREA = 160000  # --normalise: a subject's own box is measured on at most this many pixels


def read_box(video, t0, dur, fps, vw, vh, rect, area):
    """--normalise: the frames of one box (fractions of the frame), cut at the video's own resolution and scaled
    down to about `area` pixels (never enlarged).  Returns the frames and the box size in video pixels."""
    cx, cy = int(round(rect[0] * vw)), int(round(rect[1] * vh))
    cw = min(max(2, int(round((rect[2] - rect[0]) * vw))), vw - cx)
    ch = min(max(2, int(round((rect[3] - rect[1]) * vh))), vh - cy)
    if area is None:
        return None, (cw, ch)
    k = min(1.0, (area / (cw * ch)) ** 0.5)
    w2, h2 = max(4, int(round(cw * k))), max(4, int(round(ch * k)))
    cmd = ["ffmpeg", "-v", "error", "-ss", f"{t0:.3f}", "-t", f"{dur:.3f}", "-i", str(video),
           "-vf", f"crop={cw}:{ch}:{cx}:{cy},fps={fps},scale={w2}:{h2}:flags=area", "-f", "rawvideo", "-pix_fmt", "rgb24", "-"]
    raw = subprocess.run(cmd, capture_output=True, check=True).stdout
    n = len(raw) // (w2 * h2 * 3)
    if n == 0:
        raise SystemExit(f"no frames read from {video} at {t0} s")
    return np.frombuffer(raw[: n * w2 * h2 * 3], dtype=np.uint8).reshape(n, h2, w2, 3).astype(np.float32) / 255.0, (cw, ch)


def own_box(c, b, margin=0.10):
    """--normalise: the subject's own box inside its rectangle, x0, y0, x1, y1 as fractions of the rectangle, or
    None when next to nothing changes.  c: (n,h,w,3) frames of the rectangle, b: (h,w,3) bare frame or None."""
    if b is not None:
        d = np.abs(c - b[None]).max(axis=-1)
        strong = (d > 0.20).mean(axis=0) > 0.15
        weak = (d > 0.06).mean(axis=0) > 0.15
    else:
        y = c @ LUMA
        swing = y.max(axis=0) - y.min(axis=0)
        strong, weak = swing > 0.20, swing > 0.05
    if int(strong.sum()) < 12:
        strong = weak
    if int(strong.sum()) < 12:
        return None
    h, w = strong.shape
    dens = box(strong.astype(np.float32), max(3, int(round(0.025 * max(h, w)))))
    region = dens >= min(0.05, 0.5 * float(dens.max()))
    cur = np.zeros_like(strong)
    cur[np.unravel_index(int(np.argmax(dens)), dens.shape)] = True
    while True:
        nxt = cur.copy()
        nxt[1:] |= cur[:-1]
        nxt[:-1] |= cur[1:]
        nxt[:, 1:] |= cur[:, :-1]
        nxt[:, :-1] |= cur[:, 1:]
        nxt &= region
        if int(nxt.sum()) == int(cur.sum()):
            break
        cur = nxt
    body = cur & strong
    ys, xs = np.nonzero(body if body.any() else cur)
    x0, x1, y0, y1 = int(xs.min()), int(xs.max()), int(ys.min()), int(ys.max())
    m = max(3, int(round(margin * max(x1 - x0 + 1, y1 - y0 + 1))))
    return max(0, x0 - m) / w, max(0, y0 - m) / h, min(w, x1 + 1 + m) / w, min(h, y1 + 1 + m) / h


def box(a, r):
    """Mean over a (2r+1)^2 window, edges clamped.  a: (..., h, w)."""
    k = 2 * r + 1
    pad = [(0, 0)] * (a.ndim - 2) + [(r, r), (r, r)]
    p = np.pad(a, pad, mode="edge")
    c = np.cumsum(np.cumsum(p, axis=-2), axis=-1)
    c = np.pad(c, [(0, 0)] * (a.ndim - 2) + [(1, 0), (1, 0)])
    h, w = a.shape[-2], a.shape[-1]
    s = c[..., k:k + h, k:k + w] - c[..., 0:h, k:k + w] - c[..., k:k + h, 0:w] + c[..., 0:h, 0:w]
    return s / (k * k)


def crop(frames, rect):
    h, w = frames.shape[-3], frames.shape[-2]
    x0, y0, x1, y1 = rect
    return frames[..., int(round(y0 * h)):int(round(y1 * h)), int(round(x0 * w)):int(round(x1 * w)), :]


def extent(mask2d, axis):
    """Share of the rectangle's rows (axis 1) or columns (axis 0) in which the effect covers more than 3 %."""
    frac = mask2d.mean(axis=axis)
    idx = np.nonzero(frac > 0.03)[0]
    if idx.size == 0:
        return 0.0
    return float((idx[-1] - idx[0] + 1) / frac.size)


def measure(c, b):
    """c: (n,h,w,3) effect frames of one subject; b: (h,w,3) bare frame or None."""
    y = c @ LUMA
    swing = y.max(axis=0) - y.min(axis=0)
    res = {}
    if b is not None:
        yb = b @ LUMA
        d = np.abs(c - b[None]).max(axis=-1)
        changed = d > 0.06
        g = y - yb[None]
        n_changed = max(int(changed.sum()), 1)
        union = changed.mean(axis=0) > 0.15
        res["cover"] = float(changed.mean())
        res["lighter"] = float(((g > 0.03) & changed).sum() / n_changed)
        res["darker"] = float(((g < -0.03) & changed).sum() / n_changed)
        res["gain"] = float(g[changed].mean() * 100) if changed.any() else 0.0
        base_white = b.min(axis=-1) > 0.90
        res["white_hot"] = float(((c.min(axis=-1) > 0.90) & ~base_white[None]).mean())
        gain_map = g.mean(axis=0)
    else:
        union = swing > 0.05
        res["cover"] = float(union.mean())
        res["lighter"] = None
        res["darker"] = None
        res["gain"] = None
        res["white_hot"] = float((c.min(axis=-1) > 0.90).mean())
        gain_map = None
    m = union if union.any() else np.ones_like(union)
    dy = np.abs(np.diff(y, axis=0))
    res["motion"] = float(dy[:, m].mean() * 100) if dy.shape[0] else 0.0
    res["flicker"] = float((swing[m] > 0.05).mean()) if b is not None else None
    res["twinkle"] = float(((y.max(axis=0) - np.median(y, axis=0))[m] > 0.25).mean())
    fine = np.abs(y - box(y, 3))
    res["contrast"] = float(fine[:, m].mean() * 100)
    res["height"] = extent(m, 1)
    res["width"] = extent(m, 0)
    return res, swing, gain_map, c.mean(axis=0)


def heat(a, scale):
    v = np.clip(a * scale, 0, 1)
    return (np.stack([v, v ** 1.6, v ** 3], axis=-1) * 255).astype(np.uint8)


def signed(a, scale):
    """Brighter than the bare frame in warm white, darker in blue."""
    p = np.clip(a * scale, 0, 1)
    n = np.clip(-a * scale, 0, 1)
    return (np.stack([p, p * 0.9 + n * 0.25, p * 0.6 + n], axis=-1).clip(0, 1) * 255).astype(np.uint8)


ROWS = [("cover", "{:.0%}"), ("lighter", "{:.0%}"), ("darker", "{:.0%}"), ("gain", "{:+.1f}"), ("white_hot", "{:.1%}"),
        ("motion", "{:.2f}"), ("flicker", "{:.0%}"), ("twinkle", "{:.1%}"), ("contrast", "{:.2f}"),
        ("height", "{:.0%}"), ("width", "{:.0%}")]
ROWS_NORM = ROWS[:-2] + [("box", "{:.1%}")]  # --normalise: height and width of a fitted box say nothing; box = the size


def fmt(v, f):
    return "n/a" if v is None else f.format(v)


def verdicts(o, r, have_base, own=False):
    """own: the numbers are shares of each subject's own box (--normalise), so size is not in them."""
    out = []
    if have_base and o["darker"] is not None:
        if o["darker"] > 0.25 and o["darker"] > 1.5 * (r["darker"] or 0.0) + 0.05:
            out.append(f"OBJECT, NOT LIGHT: {o['darker']:.0%} of ours darkens the picture (reference {r['darker']:.0%}).")
        if (r["gain"] or 0) > 0 and o["gain"] < 0.6 * r["gain"]:
            out.append(f"DIM: ours adds {o['gain']:+.1f} brightness on average, the reference {r['gain']:+.1f}.")
    if r["white_hot"] > 0.002 and o["white_hot"] < 0.4 * r["white_hot"]:
        out.append(f"NO HOT CORES: near-white area {o['white_hot']:.1%} against {r['white_hot']:.1%}.")
    if r["motion"] > 0 and o["motion"] < 0.6 * r["motion"]:
        out.append(f"STILL: ours changes {o['motion']:.2f} per frame, the reference {r['motion']:.2f}.")
    if r["contrast"] > 0 and o["contrast"] > 1.4 * r["contrast"] and o["white_hot"] < r["white_hot"]:
        out.append(f"HARD EDGES: local contrast {o['contrast']:.2f} against {r['contrast']:.2f} with fewer hot cores: "
                   "cut-out shapes where the reference has soft light (check the close sheet).")
    if r["twinkle"] > 0.01 and o["twinkle"] < 0.5 * r["twinkle"]:
        out.append(f"NO SPARKLE: brief bright events on {o['twinkle']:.1%} of ours, {r['twinkle']:.1%} of the reference.")
    if own:
        if r["cover"] > 0 and o["cover"] < 0.6 * r["cover"]:
            out.append(f"SPARSE: ours fills {o['cover']:.0%} of its own box, the reference {r['cover']:.0%} "
                       "(thin shapes or loose parts where the reference is a mass: look).")
        return out
    if r["cover"] > 0 and o["cover"] < 0.6 * r["cover"]:
        out.append(f"SMALL: ours owns {o['cover']:.0%} of its rectangle, the reference {r['cover']:.0%}.")
    if r["height"] > 0 and o["height"] < 0.75 * r["height"]:
        out.append(f"SHORT: ours spans {o['height']:.0%} of the height, the reference {r['height']:.0%}.")
    # a rectangle that the effect fills from edge to edge is usually a wrong rectangle: too tight, or a neighbour's
    # light is inside it.  Every other number is then wrong too (this cost the aura rebuild several rounds).
    for who, m in (("ours", o), ("the reference", r)):
        if (m.get("width") or 0) >= 0.98 or (m.get("height") or 0) >= 0.98:
            out.append(f"CHECK THE BOX of {who}: the effect touches the rectangle's edges (width {m['width']:.0%}, "
                       f"height {m['height']:.0%}). Look at the boxes drawn on the bare frame in the picture this tool "
                       "wrote; widen the box or move the neighbour, then measure again.")
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--video", required=True)
    ap.add_argument("--t0", type=float, required=True)
    ap.add_argument("--dur", type=float, required=True)
    ap.add_argument("--ours", required=True)
    ap.add_argument("--ref", required=True)
    ap.add_argument("--base", type=float)
    ap.add_argument("--base-video")
    ap.add_argument("--ours-name", default="ours")
    ap.add_argument("--ref-name", default="reference")
    ap.add_argument("--fps", type=float, default=30.0)
    ap.add_argument("--out")
    ap.add_argument("--normalise", nargs="?", const="fit", choices=["fit", "given"], default=None,
                    help="one box per subject, measured at the same pixel count: fit (default) finds each subject's "
                         "own box inside its rectangle, given takes the rectangles as the boxes")
    a = ap.parse_args()

    video = Path(a.video)
    w, h = probe(video)
    ah = int(round(AW * h / w / 2)) * 2
    fr = read_frames(video, a.t0, a.dur, a.fps, AW, ah)
    base = None
    if a.base is not None:
        bv = Path(a.base_video) if a.base_video else video
        bw, bh = probe(bv)
        if abs(bw / bh - w / h) > 0.01:
            raise SystemExit("baseline video has a different shape")
        base = read_frames(bv, a.base, 0.12, a.fps, AW, ah)[0]
    rects = {}
    for key, s in (("ours", a.ours), ("ref", a.ref)):
        r = [float(x) for x in s.split(",")]
        if len(r) != 4 or not (0 <= r[0] < r[2] <= 1 and 0 <= r[1] < r[3] <= 1):
            raise SystemExit(f"bad rectangle for {key}: {s}")
        rects[key] = r
    res, maps = {}, {}
    for key in ("ours", "ref"):
        c = crop(fr, rects[key])
        b = crop(base, rects[key]) if base is not None else None
        res[key], swing, gain_map, mean = measure(c, b)
        maps[key] = (mean, swing, gain_map)
    names = {"ours": a.ours_name, "ref": a.ref_name}
    notes = verdicts(res["ours"], res["ref"], base is not None)

    print(f"{video.name}  t {a.t0:.2f}-{a.t0 + a.dur:.2f} s  {fr.shape[0]} frames  baseline: {'yes' if base is not None else 'NO (time-change measures only)'}")
    print(f"{'':10s} {names['ours'][:16]:>16s} {names['ref'][:16]:>16s}")
    for k, f in ROWS:
        print(f"{k:10s} {fmt(res['ours'][k], f):>16s} {fmt(res['ref'][k], f):>16s}")
    for n in notes:
        print("  ! " + n)
    if not notes:
        print("  (no measure is far below the reference)")

    norm = None
    if a.normalise:
        # one box per subject: find it (fit) or take the rectangle (given), cut it at full resolution, same pixel count
        boxes, found = {}, {}
        for key in ("ours", "ref"):
            r = rects[key]
            f = own_box(crop(fr, r), crop(base, r) if base is not None else None) if a.normalise == "fit" else (0.0, 0.0, 1.0, 1.0)
            found[key] = f is not None
            f = f or (0.0, 0.0, 1.0, 1.0)
            boxes[key] = [r[0] + f[0] * (r[2] - r[0]), r[1] + f[1] * (r[3] - r[1]),
                          r[0] + f[2] * (r[2] - r[0]), r[1] + f[3] * (r[3] - r[1])]
        px = {key: read_box(video, a.t0, a.dur, a.fps, w, h, boxes[key], None)[1] for key in ("ours", "ref")}
        area = min(px["ours"][0] * px["ours"][1], px["ref"][0] * px["ref"][1], NORM_AREA)
        nres, nmaps, npx = {}, {}, {}
        for key in ("ours", "ref"):
            c, _ = read_box(video, a.t0, a.dur, a.fps, w, h, boxes[key], area)
            b = None
            if base is not None:
                b = read_box(bv, a.base, 0.12, a.fps, bw, bh, boxes[key], area)[0][0]
                if b.shape != c.shape[1:]:  # a baseline video of another size: bring it to the box's pixels
                    b = np.asarray(Image.fromarray((b * 255).astype(np.uint8)).resize((c.shape[2], c.shape[1]), Image.LANCZOS),
                                   dtype=np.float32) / 255.0
            nres[key], swing, gain_map, mean = measure(c, b)
            nres[key]["box"] = float((boxes[key][2] - boxes[key][0]) * (boxes[key][3] - boxes[key][1]))
            nmaps[key] = (mean, swing, gain_map)
            npx[key] = [int(c.shape[2]), int(c.shape[1])]
        nnotes = verdicts(nres["ours"], nres["ref"], base is not None, own=True)
        size = (f"size: the box of ours takes {nres['ours']['box']:.1%} of the frame, the reference's {nres['ref']['box']:.1%} "
                f"({nres['ours']['box'] / max(nres['ref']['box'], 1e-9):.2f} times the area): a size finding, write the "
                f"physical sizes beside it. Measured on {npx['ours'][0]}x{npx['ours'][1]} and {npx['ref'][0]}x{npx['ref'][1]} pixels.")
        extra = [f"no subject found in the rectangle of {who}: the whole rectangle was measured."
                 for key, who in (("ours", "ours"), ("ref", "the reference")) if not found[key]]
        if area < 1600:
            extra.append(f"few pixels: the smaller box holds {area} pixels of the video; these numbers are rough. Film closer.")
        print(f"own box ({'found by the tool' if a.normalise == 'fit' else 'the rectangles as given'}; both subjects at the same pixel count)")
        print(f"{'':10s} {names['ours'][:16]:>16s} {names['ref'][:16]:>16s}")
        for k, f in ROWS_NORM:
            print(f"{k:10s} {fmt(nres['ours'][k], f):>16s} {fmt(nres['ref'][k], f):>16s}")
        for n in nnotes:
            print("  ! " + n)
        if not nnotes:
            print("  (no measure is far below the reference)")
        for n in [size] + extra:
            print("  note: " + n)
        norm = {"mode": a.normalise, "boxes": boxes, "box_px": npx, "metrics": nres, "notes": nnotes, "size": size, "extra": extra}
        given_res, given_notes = res, notes
        res, maps, notes = nres, nmaps, nnotes  # the picture shows the own boxes

    if a.out:
        out = Path(a.out)
        tile_h = 300
        cols = 3 if base is not None else 2
        tiles = []
        for key in ("ours", "ref"):
            mean, swing, gain_map = maps[key]
            row = [Image.fromarray((mean.clip(0, 1) * 255).astype(np.uint8)), Image.fromarray(heat(swing, 1.1))]
            if gain_map is not None:
                row.append(Image.fromarray(signed(gain_map, 2.0)))
            tiles.append([im.resize((max(1, int(im.width * tile_h / im.height)), tile_h), Image.LANCZOS) for im in row])
        tw = max(im.width for r in tiles for im in r)
        text_w = 330
        W = tw * cols + text_w + 10 * (cols + 2)
        head = 46
        foot = 22 * max(len(notes), 1) + 16
        H = head + 2 * (tile_h + 26) + foot
        board = Image.new("RGB", (W, H), (16, 16, 18))
        dr = ImageDraw.Draw(board)
        dr.text((10, 6), f"pair metrics | {video.name} | {a.t0:.2f}-{a.t0 + a.dur:.2f} s | baseline {'yes' if base is not None else 'no'}"
                + (f" | OWN BOX ({norm['mode']}), same pixel count" if norm else ""), fill=(235, 235, 235))
        heads = ["mean frame", "change over time (bright = moves)"] + (["added light (warm) / covered (blue)"] if base is not None else [])
        for i, t in enumerate(heads):
            dr.text((10 + i * (tw + 10), 26), t, fill=(170, 170, 170))
        for ri, key in enumerate(("ours", "ref")):
            y0 = head + ri * (tile_h + 26)
            for ci, im in enumerate(tiles[ri]):
                board.paste(im, (10 + ci * (tw + 10), y0))
            x = 10 + cols * (tw + 10) + 6
            dr.text((x, y0), names[key], fill=(255, 255, 255))
            for li, (k, f) in enumerate(ROWS_NORM if norm else ROWS):
                dr.text((x, y0 + 22 + li * 20), f"{k:10s} {fmt(res[key][k], f)}", fill=(215, 215, 215))
        yy = head + 2 * (tile_h + 26) + 4
        for n in (notes or ["no measure is far below the reference"]):
            dr.text((10, yy), ("! " if notes else "") + n, fill=(255, 190, 90) if notes else (140, 220, 140))
            yy += 22
        out.parent.mkdir(parents=True, exist_ok=True)
        board.save(out, quality=90)
        doc = {
            "video": str(video), "t0": a.t0, "dur": a.dur, "frames": int(fr.shape[0]), "baseline": base is not None,
            "rects": rects, "names": names, "metrics": res, "notes": notes,
        }
        if norm:  # metrics and notes stay the numbers for the rectangles as given; the own-box numbers sit beside them
            doc["metrics"], doc["notes"] = given_res, given_notes
            doc["normalise"] = {"mode": norm["mode"], "boxes": norm["boxes"], "box_px": norm["box_px"],
                                "metrics": norm["metrics"], "notes": norm["notes"], "size": norm["size"], "extra": norm["extra"]}
        out.with_suffix(".json").write_text(json.dumps(doc, indent=1), encoding="utf-8")
        print("board:", out)


if __name__ == "__main__":
    sys.exit(main())
