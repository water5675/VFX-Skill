"""Video board: a reference VIDEO next to our capture, cell by cell at the same effect time.

For a recreation brief ("make this effect from this clip"): the reference is footage, not an effect in the place, so
pair_metrics.py and the line-up cannot be filmed.  This board is the pair shot of a recreation: reference frame |
our frame, same effect time, same crop.  Method and scoring: references/recreating-from-video.md.

    python video_board.py --ref clip.mp4 --ref-t0 0.383 --ours capture.mp4 --ours-t0 4.731 \
        --phases 0.1,0.28,0.45,0.7,1.2,1.9,2.05,2.1,2.17,2.3,2.45,2.6 --out board.jpg \
        [--ref-crop x0,y0,x1,y1] [--ours-crop x0,y0,x1,y1] [--zoom x0,y0,x1,y1] [--slow 0.25] \
        [--pairs 3] [--cellw 420] [--title "R3 view A"] [--diff]

--ref-t0    time in the reference video at which the effect starts (effect time 0).  Find it frame by frame.
--ours-t0   time in OUR video at which the effect was triggered: slateEnd + the segment's t from the batch json
            written by process_capture.ps1.  Do NOT take "videoStart" from index.jsonl: it is where that pass's sheet
            starts and lay 0.5 s before the trigger in the check run (2026-12-05).  Confirm the value on one cell
            whose moment is unmistakable (the release frame) before reading the board.
--phases    effect times in seconds, the same list for both columns.
--ref-crop  the effect window inside the reference video as fractions of its frame (cut letterbox bars, captions
            and overlays).  Default: the whole frame.
--ours-crop the same for our capture.  Default: the largest centred window with the reference window's aspect, so
            a calibrated camera puts a world point at the same place in both cells.
--zoom      a sub-window of both cells (fractions of the cropped cell), for a close look at one area.
--slow      speed our capture was played at (0.25 for a quarter-speed pass); phases stay in effect time.
--diff      add a third cell per pair: where our luminance is lower (blue) or higher (orange) than the reference by
            more than 0.2.  Only meaningful with a calibrated camera and a similar backdrop.

Each cell is labelled with the time it really shows.  The summary line gives the worst time miss; a miss above one
reference frame means a phase is compared against the wrong moment.  Needs ffmpeg / ffprobe on PATH, numpy, Pillow.
"""
import argparse
import io
import subprocess
import sys

import numpy as np
from PIL import Image, ImageDraw

LUMA = np.array([0.2126, 0.7152, 0.0722], dtype=np.float32)


def probe(video):
    out = subprocess.run(
        ["ffprobe", "-v", "error", "-select_streams", "v:0", "-show_entries", "stream=width,height,r_frame_rate,duration",
         "-of", "default=nw=1", str(video)], capture_output=True, text=True, check=True).stdout
    kv = dict(line.split("=", 1) for line in out.strip().splitlines() if "=" in line)
    num, den = (kv.get("r_frame_rate", "30/1").split("/") + ["1"])[:2]
    fps = float(num) / max(float(den), 1.0)
    dur = float(kv["duration"]) if kv.get("duration", "N/A") not in ("N/A", "") else 0.0
    return int(kv["width"]), int(kv["height"]), fps, dur


def grab(video, t):
    """One frame at time t (seconds), decoded exactly (seek, then decode to the frame)."""
    t = max(t, 0.0)
    raw = subprocess.run(["ffmpeg", "-v", "error", "-ss", f"{t:.4f}", "-i", str(video), "-frames:v", "1",
                          "-f", "image2pipe", "-vcodec", "png", "-"], capture_output=True).stdout
    if not raw:
        return None
    return Image.open(io.BytesIO(raw)).convert("RGB")


def rect(text):
    v = [float(x) for x in text.split(",")]
    if len(v) != 4 or not (0 <= v[0] < v[2] <= 1 and 0 <= v[1] < v[3] <= 1):
        raise SystemExit(f"bad rectangle {text!r}: want x0,y0,x1,y1 as fractions, x0<x1, y0<y1")
    return v


def cut(im, r):
    w, h = im.size
    return im.crop((int(round(r[0] * w)), int(round(r[1] * h)), int(round(r[2] * w)), int(round(r[3] * h))))


def centre_to_aspect(im, aspect):
    w, h = im.size
    if w / h > aspect:
        cw = int(round(h * aspect)); x0 = (w - cw) // 2
        return im.crop((x0, 0, x0 + cw, h))
    ch = int(round(w / aspect)); y0 = (h - ch) // 2
    return im.crop((0, y0, w, y0 + ch))


def label(im, text, colour):
    d = ImageDraw.Draw(im)
    d.rectangle((0, 0, min(im.size[0], 7 * len(text) + 8), 15), fill=(0, 0, 0))
    d.text((4, 2), text, fill=colour)


def diff_cell(ref, ours):
    a = np.asarray(ref, dtype=np.float32) / 255.0 @ LUMA
    b = np.asarray(ours, dtype=np.float32) / 255.0 @ LUMA
    g = b - a
    out = np.repeat((0.25 + 0.5 * b)[..., None], 3, axis=2)
    hi, lo = g > 0.2, g < -0.2
    out[hi] = np.array([1.0, 0.55, 0.1]) * np.clip(0.5 + g[hi], 0, 1)[:, None]
    out[lo] = np.array([0.15, 0.45, 1.0]) * np.clip(0.5 - g[lo], 0, 1)[:, None]
    return Image.fromarray((np.clip(out, 0, 1) * 255).astype(np.uint8)), float(hi.mean()), float(lo.mean())


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--ref", required=True)
    ap.add_argument("--ref-t0", type=float, required=True)
    ap.add_argument("--ours", required=True)
    ap.add_argument("--ours-t0", type=float, required=True)
    ap.add_argument("--phases", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--ref-crop", default=None)
    ap.add_argument("--ours-crop", default=None)
    ap.add_argument("--zoom", default=None)
    ap.add_argument("--slow", type=float, default=1.0)
    ap.add_argument("--pairs", type=int, default=3)
    ap.add_argument("--cellw", type=int, default=420)
    ap.add_argument("--title", default="")
    ap.add_argument("--diff", action="store_true")
    a = ap.parse_args()

    phases = [float(x) for x in a.phases.split(",") if x.strip()]
    rw, rh, rfps, rdur = probe(a.ref)
    ow, oh, ofps, odur = probe(a.ours)
    ref_crop = rect(a.ref_crop) if a.ref_crop else [0, 0, 1, 1]
    aspect = (rw * (ref_crop[2] - ref_crop[0])) / (rh * (ref_crop[3] - ref_crop[1]))
    zoom = rect(a.zoom) if a.zoom else None

    def fit(im):
        if zoom:
            im = cut(im, zoom)
        return im.resize((a.cellw, max(1, int(round(a.cellw * im.size[1] / im.size[0])))), Image.LANCZOS)

    pairs, missing, stats = [], [], []
    for t in phases:
        tr = a.ref_t0 + t
        to = a.ours_t0 + t / a.slow
        ref = grab(a.ref, tr)
        ours = grab(a.ours, to)
        if ref is None or ours is None:
            missing.append((t, "reference" if ref is None else "ours"))
            continue
        ref = fit(cut(ref, ref_crop))
        ours = cut(ours, rect(a.ours_crop)) if a.ours_crop else centre_to_aspect(ours, aspect)
        ours = fit(ours)
        if ours.size != ref.size:
            ours = ours.resize(ref.size, Image.LANCZOS)
        cells = [ref.copy(), ours.copy()]
        if a.diff:
            dc, hi, lo = diff_cell(ref, ours)
            label(dc, "ours brighter %.0f%%  darker %.0f%%" % (hi * 100, lo * 100), (255, 255, 255))
            cells.append(dc)
            stats.append((t, hi, lo))
        label(cells[0], "REF t=%.3f (f%d)" % (t, int(round(tr * rfps))), (255, 240, 60))
        label(cells[1], "OURS t=%.3f%s" % (t, "" if a.slow == 1 else " (x%g)" % a.slow), (120, 255, 120))
        w, h = ref.size
        strip = Image.new("RGB", (len(cells) * w + (len(cells) - 1) * 3, h), (255, 255, 255))
        for i, c in enumerate(cells):
            strip.paste(c, (i * (w + 3), 0))
        pairs.append(strip)
    if not pairs:
        raise SystemExit("no frames could be read: check the times against the video lengths "
                         f"(reference {rdur:.2f} s, ours {odur:.2f} s)")
    pw, ph = pairs[0].size
    gap, top = 10, 22
    rows = (len(pairs) + a.pairs - 1) // a.pairs
    sheet = Image.new("RGB", (a.pairs * pw + (a.pairs - 1) * gap, top + rows * (ph + 6)), (0, 0, 0))
    ImageDraw.Draw(sheet).text((6, 5), a.title or "reference | ours: same effect time, same crop", fill=(255, 255, 255))
    for k, im in enumerate(pairs):
        r, c = divmod(k, a.pairs)
        sheet.paste(im, (c * (pw + gap), top + r * (ph + 6)))
    sheet.save(a.out, quality=88)
    # the largest time error a cell can carry is half a frame of the slower clock
    miss_ref = 0.5 / rfps
    miss_ours = 0.5 / ofps * a.slow
    print("wrote %s  %d x %d  %d pairs" % (a.out, sheet.size[0], sheet.size[1], len(pairs)))
    print("reference %dx%d %.2f fps, window aspect %.3f; ours %dx%d %.2f fps" % (rw, rh, rfps, aspect, ow, oh, ofps))
    print("time resolution: reference +-%.3f s, ours +-%.3f s of effect time" % (miss_ref, miss_ours))
    for t, who in missing:
        print("MISSING: no %s frame for phase %.3f" % (who, t))
    if stats:
        print("diff (share of the cell where ours is brighter / darker than the reference by more than 0.2):")
        for t, hi, lo in stats:
            print("  t=%.3f  brighter %5.1f%%  darker %5.1f%%" % (t, hi * 100, lo * 100))
    return 0


if __name__ == "__main__":
    sys.exit(main())
