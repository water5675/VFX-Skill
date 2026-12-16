"""Contact sheets per logged segment of a capture video (slate-synchronised).

python make_sheets.py <video.mp4> <log.txt> <outRoot> [--batch NAME] [--cols 4] [--cellw 392] [--clock auto|on|off]
                      [--dense-at T | --dense-at "LABEL=T,LABEL=T"]

log lines:  KEY|label|kind|t|dur|slow|dist     (t relative to the slate end)
For every segment writes
   <outRoot>/<KEY>/<batch>_<label>.jpg        time-sampled sheet (24 cells)
   <outRoot>/<KEY>/<batch>_<label>_peak.jpg   2x2 large cells around the busiest frames (bursts)
   <outRoot>/<KEY>/<batch>_<label>_dense.jpg  only with --dense-at: the same pass, consecutive frames around time T
and replaces this batch's rows in <outRoot>/index.jsonl.  A compact h264 copy of the video is kept in
<outRoot>/_video/<batch>.mp4.

--dense-at (burst passes only; every other file stays exactly as without it): the standard burst sheet has 12
consecutive frames at the trigger and then cells spread evenly, so a hit that comes late (after a one-second charge)
falls between two spread cells.  --dense-at 1.03 writes one more sheet per burst pass, <batch>_<label>_dense.jpg, with
the 12 consecutive frames around effect time 1.03 s (5 frames before it, the first frame at or after it, 6 after;
their labels are yellow), the frame before the trigger, and the remaining cells spread evenly before and after the
window.  T counts as the cell labels count (effect seconds since the trigger, slow motion already taken out).
"LABEL=T,LABEL=T" gives the time per pass (LABEL = the pass label of the log, upper or lower case); a bare number
beside them is the time for every other burst pass.  The index row of such a pass gets denseSheet and denseAt.  A
pass that ends before T, or that is shorter than 24 frames (its standard sheet already holds every frame), gets no
dense sheet and the tool says so.

Two things this tool is careful about (both were real bugs in the first version):
- Frames are only ever read SEQUENTIALLY.  The Studio recorder drops frames under load, so its videos have a variable
  frame rate, and OpenCV's seek-by-frame-index (CAP_PROP_POS_FRAMES) then lands on the wrong frame (it converts the
  index to a time with the average frame rate).  A sheet cut that way shows the wrong moments.
- Frame times come from the on-screen clock that VFXPreview draws (bottom-left corner) when it is present, else
  from the recorder's pts file.
"""
import argparse
import json
import os
import re
import shutil
import subprocess
import sys

import cv2
import numpy as np

ap = argparse.ArgumentParser()
ap.add_argument("video")
ap.add_argument("log")
ap.add_argument("out")
ap.add_argument("--batch", default=None)
ap.add_argument("--cols", type=int, default=4)
ap.add_argument("--cellw", type=int, default=392)
ap.add_argument("--novideo", action="store_true")
ap.add_argument("--clock", default="auto", choices=["auto", "on", "off"],
                help="frame times from the on-screen clock (auto = when it is there)")
ap.add_argument("--dense-at", default=None, metavar="T or LABEL=T,...",
                help="burst passes: one more sheet (<label>_dense.jpg) with the 12 consecutive frames around this "
                     "effect time (seconds, as the cell labels count); LABEL=T sets it for one pass")
ap.add_argument("--cues", default=None, metavar="T,T,... or LABEL=T+T+...,...",
                help="burst passes: one more sheet (<label>_cues.jpg), one row per cue time (effect seconds, as the "
                     "cell labels count): the frame before the cue, the first frame at it, the busiest frame of the "
                     "0.3 s after it, and the frame 0.35 s after it.  For an effect with several hits, where the "
                     "one peak sheet shows only the largest.  LABEL=T+T sets the cues of one pass")
a = ap.parse_args()

# --cues: times for every burst pass and / or times per pass label
cues_all, cues_by = [], {}
if a.cues:
    for item in a.cues.split(","):
        item = item.strip()
        if not item:
            continue
        name, eq, val = item.rpartition("=")
        try:
            vals = [float(v) for v in val.split("+") if v.strip()]
        except ValueError:
            sys.exit(f"--cues: '{item}' is not a time in seconds, or LABEL=time+time")
        if eq:
            cues_by.setdefault(name.strip().lower(), []).extend(vals)
        else:
            cues_all.extend(vals)


def cue_times(label):
    key = label.strip().lower()
    safe_key = re.sub(r"[^\w\-]+", "_", key).strip("_")
    for k, v in cues_by.items():
        if k == key or re.sub(r"[^\w\-]+", "_", k).strip("_") == safe_key:
            return v
    return cues_all

# --dense-at: one time for every burst pass and / or one time per pass label
dense_all, dense_by, dense_seen = None, {}, set()
if a.dense_at:
    for item in a.dense_at.split(","):
        item = item.strip()
        if not item:
            continue
        name, eq, val = item.rpartition("=")
        try:
            tval = float(val)
        except ValueError:
            sys.exit(f"--dense-at: '{item}' is not a time in seconds or LABEL=time")
        if eq:
            dense_by[name.strip().lower()] = tval
        else:
            dense_all = tval


def dense_time(label):
    """(effect time the dense sheet of this pass is centred on or None, True when the pass was named)"""
    key = label.strip().lower()
    safe_key = re.sub(r"[^\w\-]+", "_", key).strip("_")
    for k, v in dense_by.items():
        if k == key or re.sub(r"[^\w\-]+", "_", k).strip("_") == safe_key:
            dense_seen.add(k)
            return v, True
    return dense_all, False

vdir = os.path.dirname(a.video)
pts_all = None  # recorder timestamps; when the recorder's pts.json is not next to the video, the container's are used
man = {}
if os.path.exists(os.path.join(vdir, "manifest.json")) and os.path.exists(os.path.join(vdir, "pts.json")):
    man = json.load(open(os.path.join(vdir, "manifest.json")))
    num, den = man["timing"]["time_base"].split("/")
    tb = float(num) / float(den)
    pts_all = [p["pts"] * tb for p in json.load(open(os.path.join(vdir, "pts.json")))]
batch = a.batch or man.get("recording_id", "rec")[:8]


def decode_clock(fr):
    """Real time since the slate, read from VFXPreview's clock in the bottom-left corner (None if absent)."""
    h, w = fr.shape[:2]
    reg = cv2.cvtColor(fr[int(round(h * 0.98)):h, 0:int(round(w * 0.1))], cv2.COLOR_BGR2GRAY)
    rh, rw = reg.shape
    if rh < 8 or rw < 40:
        return None
    bot = reg[int(rh * 0.62):max(int(rh * 0.88), int(rh * 0.62) + 1), :]
    cells = [float(bot[:, int(rw * (i + 0.25) / 10):int(rw * (i + 0.75) / 10)].mean()) for i in range(10)]
    if not (cells[0] > 170 and cells[1] < 85) or any(85 <= c <= 170 for c in cells[2:]):
        return None
    sec = sum(1 << i for i in range(8) if cells[i + 2] > 128)
    white = reg[int(rh * 0.12):max(int(rh * 0.38), int(rh * 0.12) + 1), :].mean(axis=0) > 128
    n = rw if white.all() else int(np.argmin(white))
    if n < rw and white[n:].mean() > 0.06:
        return None
    return sec + n / rw


# --- pass 1 (sequential): thumbnails, brightness for the slate, clock values
cap = cv2.VideoCapture(a.video)
fps_avg = cap.get(cv2.CAP_PROP_FPS) or 30.0
thumbs, means, clockvals, msec = [], [], [], []
while True:
    ok, fr = cap.read()
    if not ok:
        break
    msec.append(cap.get(cv2.CAP_PROP_POS_MSEC) / 1000.0)
    th = cv2.resize(fr, (160, 90), interpolation=cv2.INTER_AREA)
    thumbs.append(th)
    means.append(float(th.mean()))
    clockvals.append(decode_clock(fr) if a.clock != "off" else None)
cap.release()
nframes = len(thumbs)
if pts_all is None or len(pts_all) < nframes:
    print("recorder pts not available: using the video container's frame times")
    pts_all = msec
pts = pts_all[:nframes]

# --- slate: first run of near-white frames
slate_end, bright_seen = None, False
for i, m in enumerate(means[:900]):
    if m > 232:
        bright_seen = True
    elif bright_seen:
        slate_end = i
        break
if slate_end is None:
    sys.exit("slate not found")
T0 = pts[slate_end]
print(f"slate ends at frame {slate_end} t={T0:.3f}s; video {nframes} frames {pts[-1]:.1f}s, average {fps_avg:.2f} fps")

# --- per-frame time since the slate: the on-screen clock when present, else the recorder's pts
tl = np.array(pts) - T0
clock_used = False
if a.clock != "off":
    vals = clockvals[slate_end:]
    good = [k for k, v in enumerate(vals) if v is not None]
    # the first frames after the slate may still show the previous take's clock: start at the first small value
    k0 = next((k for k in good[:20] if vals[k] < 0.6), None)
    if k0 is not None and len(good) > 0.8 * len(vals):
        ks = [k for k in good if k >= k0]
        rt = np.interp(np.arange(len(vals)), ks, [vals[k] for k in ks])
        for k in range(k0):
            rt[k] = vals[k0] - (k0 - k) / 30.0
        rt = np.maximum.accumulate(rt)
        tl[slate_end:slate_end + len(rt)] = rt
        tl[:slate_end] = (np.array(pts[:slate_end]) - T0) + rt[0]
        clock_used = True
        span_pts = pts[slate_end + len(rt) - 1] - T0
        print(f"clock: read on {len(good)}/{len(vals)} frames; real span {rt[-1]:.2f}s vs recorder {span_pts:.2f}s "
              f"(lag {rt[-1] - span_pts:+.2f}s); largest real gap between frames {float(np.diff(rt).max()):.3f}s")
    elif a.clock == "on":
        sys.exit("clock not found")
    else:
        print("clock: not found, using recorder timestamps")


def fidx(t):
    """first frame at or after t seconds since the slate"""
    return int(np.searchsorted(tl, t, side="left").clip(0, nframes - 1))


def old_seek_error(idx):
    """seconds by which the first version of this tool (seek by frame index) missed this frame"""
    return idx / fps_avg - (pts[idx] - pts[0])


segs = []
for line in open(a.log, encoding="utf-8"):
    line = line.strip().lstrip("﻿")
    if not line or line.startswith("ERRORS") or line.count("|") < 6:
        continue
    key, label, kind, t, dur, slow, dist = line.split("|")[:7]
    segs.append(dict(key=key, label=label, kind=kind, t=float(t), dur=float(dur), slow=float(slow), dist=float(dist)))

# --- plan which frames every sheet needs
N = 24
plans = []
need = set()
for s in segs:
    if s["kind"] == "end":
        continue
    start = s["t"]
    end = start + s["dur"]
    i0, i1 = fidx(start), fidx(end)
    if i1 <= i0:
        continue
    span = i1 - i0
    if s["kind"] == "burst":
        if span <= N:
            idxs = list(range(max(0, i0 - 1), i1 + 1))[:N]
        else:
            head = list(range(max(0, i0 - 1), i0 + 11))
            rest = np.linspace(i0 + 11, i1, N - len(head)).round().astype(int).tolist()
            idxs = head + rest
    elif s["kind"] == "steady":
        a0 = i0 + min(15, span // 4)
        idxs = list(range(a0, a0 + 8)) + np.linspace(a0 + 8, i1, N - 8).round().astype(int).tolist()
    else:
        idxs = np.linspace(i0, i1, 16).round().astype(int).tolist()
    idxs = [min(nframes - 1, x) for x in idxs]
    dense = None  # --dense-at: a second sheet of this pass
    if a.dense_at:
        want, named = dense_time(s["label"])
        if want is not None and s["kind"] != "burst":
            if named:
                print(f"--dense-at: '{s['label']}' is a {s['kind']} pass, not a burst: no dense sheet")
        elif want is not None and span <= N:
            print(f"--dense-at: '{s['label']}' has {span + 1} frames, its standard sheet holds them all: no dense sheet")
        elif want is not None and (want < 0 or start + want / s["slow"] > end):
            print(f"--dense-at: '{s['label']}' covers effect time 0 to {s['dur'] * s['slow']:.2f} s, "
                  f"{want:g} s is outside: no dense sheet")
        elif want is not None:
            c = fidx(start + want / s["slow"])
            w0 = max(i0, c - 5)
            w1 = min(i1, w0 + 11)
            w0 = max(i0, w1 - 11)
            left = N - 1 - (w1 - w0 + 1)          # cells besides the frame before the trigger and the window
            nb, na = w0 - i0, i1 - w1             # frames before and after the window
            kb = min(nb, int(round(left * nb / max(nb + na, 1))))
            if nb > 0 and kb == 0:
                kb = 1
            ka = min(na, left - kb)
            kb = min(nb, left - ka)
            before = np.linspace(i0, w0, kb + 1).round().astype(int).tolist()[:-1] if kb else []
            after = np.linspace(w1, i1, ka + 1).round().astype(int).tolist()[1:] if ka else []
            didxs = [max(0, i0 - 1)] + before + list(range(w0, w1 + 1)) + after
            dense = dict(at=want, w0=w0, w1=w1, idxs=[min(nframes - 1, x) for x in didxs])
            need.update(dense["idxs"])
    pk, peak = None, None
    if s["kind"] == "burst":
        # peak frames: biggest change against the pre-trigger frame
        ref = thumbs[max(0, i0 - 1)]
        scores = [(float(cv2.absdiff(thumbs[x], ref).mean()), x) for x in range(i0, i1 + 1)]
        if scores:
            peak = max(scores)[1]
            step = max(1, span // 8)
            pk = [min(i1, max(i0, peak + k * step)) for k in (-1, 0, 1, 3)]
    cues = None  # --cues: one row of four frames per cue
    if a.cues and s["kind"] == "burst":
        cues = []
        for want in cue_times(s["label"]):
            if want < 0 or start + want / s["slow"] > end:
                print(f"--cues: '{s['label']}' covers effect time 0 to {s['dur'] * s['slow']:.2f} s, "
                      f"{want:g} s is outside: no row")
                continue
            c = min(i1, max(i0, fidx(start + want / s["slow"])))
            before = max(0, c - 1)
            w1 = min(i1, max(c, fidx(start + (want + 0.3) / s["slow"])))
            ref_c = thumbs[before]
            busiest = max((float(cv2.absdiff(thumbs[x], ref_c).mean()), x) for x in range(c, w1 + 1))[1]
            later = min(i1, max(c, fidx(start + (want + 0.35) / s["slow"])))
            cues.append(dict(at=want, idxs=[before, c, busiest, later]))
            need.update(cues[-1]["idxs"])
    plans.append(dict(s=s, start=start, i0=i0, i1=i1, idxs=idxs, pk=pk, peak=peak, dense=dense, cues=cues))
    need.update(idxs)
    if pk:
        need.update(pk)
for k in dense_by:
    if k not in dense_seen:
        print(f"--dense-at: no pass has the label '{k}' (labels in this log: "
              + ", ".join(s["label"] for s in segs if s["kind"] != "end") + ")")

# --- pass 2 (sequential): keep the needed frames, at peak-cell width, jpeg-packed
cache = {}
cap = cv2.VideoCapture(a.video)
big = a.cellw * 2
i = 0
last_needed = max(need) if need else -1
while i <= last_needed:
    ok, fr = cap.read()
    if not ok:
        break
    if i in need:
        h0, w0 = fr.shape[:2]
        small = cv2.resize(fr, (big, int(big * h0 / w0)), interpolation=cv2.INTER_AREA)
        cache[i] = cv2.imencode(".jpg", small, [cv2.IMWRITE_JPEG_QUALITY, 93])[1]
    i += 1
cap.release()


def read(idx):
    buf = cache.get(int(idx))
    return cv2.imdecode(buf, cv2.IMREAD_COLOR) if buf is not None else None


def cell(fr, label, w, colour=(255, 255, 255)):
    h0, w0 = fr.shape[:2]
    if w0 != w:
        fr = cv2.resize(fr, (w, int(w * h0 / w0)), interpolation=cv2.INTER_AREA)
    cv2.rectangle(fr, (0, fr.shape[0] - 18), (118, fr.shape[0]), (0, 0, 0), -1)
    cv2.putText(fr, label, (3, fr.shape[0] - 5), cv2.FONT_HERSHEY_SIMPLEX, 0.42, colour, 1, cv2.LINE_AA)
    return fr


def sheet(frames, labels, cols, w, title, marked=None):
    """marked: positions in the list whose label is drawn yellow (the window of a --dense-at sheet)"""
    if marked:
        cells = [cell(f, l, w, (0, 230, 255) if k in marked else (255, 255, 255))
                 for k, (f, l) in enumerate(zip(frames, labels)) if f is not None]
    else:
        cells = [cell(f, l, w) for f, l in zip(frames, labels) if f is not None]
    if not cells:
        return None
    ch, cw = cells[0].shape[:2]
    rows = (len(cells) + cols - 1) // cols
    img = np.zeros((rows * ch + 22, cols * cw, 3), np.uint8)
    cv2.putText(img, title, (5, 15), cv2.FONT_HERSHEY_SIMPLEX, 0.48, (255, 255, 255), 1, cv2.LINE_AA)
    for k, c in enumerate(cells):
        r, q = divmod(k, cols)
        img[22 + r * ch:22 + (r + 1) * ch, q * cw:(q + 1) * cw] = c
    return img


os.makedirs(a.out, exist_ok=True)
index_path = os.path.join(a.out, "index.jsonl")
rows_out = []
worst_old = 0.0
for p in plans:
    s, start, idxs = p["s"], p["start"], p["idxs"]
    frames = [read(x) for x in idxs]
    labels = [f"{(tl[x] - start) * s['slow']:+.3f}s" for x in idxs]
    safe = re.sub(r"[^\w\-]+", "_", s["label"]).strip("_")
    kdir = os.path.join(a.out, s["key"])
    os.makedirs(kdir, exist_ok=True)
    title = (f"{s['key']} | {s['label']} | {s['kind']} | dur {s['dur']:.2f}s real, slow x{s['slow']:g} | cam dist {s['dist']:.0f}"
             f" | labels = effect time ({'screen clock' if clock_used else 'recorder clock'})")
    img = sheet(frames, labels, a.cols, a.cellw, title)
    p1 = os.path.join(kdir, f"{batch}_{safe}.jpg")
    cv2.imwrite(p1, img, [cv2.IMWRITE_JPEG_QUALITY, 80])
    old_err = max(abs(old_seek_error(x)) for x in idxs)
    worst_old = max(worst_old, old_err)
    row = dict(s, batch=batch, sheet=os.path.relpath(p1, a.out).replace("\\", "/"), frames=len(frames),
               video=f"_video/{batch}.mp4", videoStart=round(float(pts[p["i0"]]), 3),
               clock="screen" if clock_used else "recorder", oldSeekError=round(float(old_err), 3))
    if p["pk"]:
        pframes = [read(x) for x in p["pk"]]
        plabels = [f"{(tl[x] - start) * s['slow']:+.3f}s" for x in p["pk"]]
        img2 = sheet(pframes, plabels, 2, a.cellw * 2, title + " | PEAK")
        p2 = os.path.join(kdir, f"{batch}_{safe}_peak.jpg")
        cv2.imwrite(p2, img2, [cv2.IMWRITE_JPEG_QUALITY, 82])
        row["peakSheet"] = os.path.relpath(p2, a.out).replace("\\", "/")
        row["peakTime"] = round(float((tl[p["peak"]] - start) * s["slow"]), 3)
    dn = p.get("dense")
    if dn:
        dframes = [read(x) for x in dn["idxs"]]
        dlabels = [f"{(tl[x] - start) * s['slow']:+.3f}s" for x in dn["idxs"]]
        marked = {k for k, x in enumerate(dn["idxs"]) if k > 0 and dn["w0"] <= x <= dn["w1"]}
        img3 = sheet(dframes, dlabels, a.cols, a.cellw, title + f" | DENSE AT {dn['at']:+.3f}s", marked)
        p3 = os.path.join(kdir, f"{batch}_{safe}_dense.jpg")
        cv2.imwrite(p3, img3, [cv2.IMWRITE_JPEG_QUALITY, 80])
        row["denseSheet"] = os.path.relpath(p3, a.out).replace("\\", "/")
        row["denseAt"] = dn["at"]
    cu = p.get("cues")
    if cu:
        cframes, clabels, cmarked = [], [], set()
        for c in cu:
            for k, x in enumerate(c["idxs"]):
                if k == 2:
                    cmarked.add(len(cframes))
                cframes.append(read(x))
                clabels.append(f"{(tl[x] - start) * s['slow']:+.3f}s")
        img4 = sheet(cframes, clabels, 4, a.cellw, title + " | CUES " + ", ".join(f"{c['at']:g}" for c in cu)
                     + " | per row: before, at the cue, busiest of +0.3 s (yellow), +0.35 s", cmarked)
        p4 = os.path.join(kdir, f"{batch}_{safe}_cues.jpg")
        cv2.imwrite(p4, img4, [cv2.IMWRITE_JPEG_QUALITY, 82])
        row["cueSheet"] = os.path.relpath(p4, a.out).replace("\\", "/")
        row["cues"] = [c["at"] for c in cu]
        row["cuePeaks"] = [round(float((tl[c["idxs"][2]] - start) * s["slow"]), 3) for c in cu]
        print(f"{s['key']:22s} {s['label']:28s} cues -> {os.path.basename(p4)}  busiest at "
              + ", ".join(f"{v:+.3f}" for v in row["cuePeaks"]))
    rows_out.append(row)
    print(f"{s['key']:22s} {s['label']:28s} frames {p['i0']}-{p['i1']} -> {os.path.basename(p1)}"
          + (f" peak@{row.get('peakTime')}" if "peakTime" in row else "")
          + (f" dense {(tl[dn['w0']] - start) * s['slow']:+.3f}..{(tl[dn['w1']] - start) * s['slow']:+.3f}s"
             f" -> {os.path.basename(p3)}" if dn else "")
          + (f"  [old seek error {old_err:.2f}s]" if old_err > 0.05 else ""))

# replace this batch's rows in the index
old_rows = []
if os.path.exists(index_path):
    for line in open(index_path, encoding="utf-8"):
        line = line.strip()
        if line:
            r = json.loads(line)
            if r.get("batch") != batch:
                old_rows.append(r)
with open(index_path, "w", encoding="utf-8") as f:
    for r in old_rows + rows_out:
        f.write(json.dumps(r) + "\n")
print(f"worst old-seek error in this batch: {worst_old:.2f}s" + ("  (sheets made by the first tool version were wrong)" if worst_old > 0.05 else ""))

if not a.novideo:
    vout = os.path.join(a.out, "_video")
    os.makedirs(vout, exist_ok=True)
    dst = os.path.join(vout, batch + ".mp4")
    try:
        # -map 0:v:0: some recordings carry a cover picture as a second video stream; without the map ffmpeg can
        # pick that one and write a one-frame video (orb round 2).
        subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", a.video, "-map", "0:v:0", "-vf", "scale=1280:-2", "-c:v", "libx264",
                        "-crf", "24", "-preset", "veryfast", "-an", "-fps_mode", "passthrough", dst], check=True)
    except Exception as e:  # noqa
        shutil.copy(a.video, dst)
    json.dump(dict(batch=batch, slateEnd=T0, source=a.video, segments=segs, clock="screen" if clock_used else "recorder"),
              open(os.path.join(vout, batch + ".json"), "w"), indent=1)
    print("video ->", dst, f"{os.path.getsize(dst) / 1e6:.1f} MB")
