"""Phase board: the same phases of two effects next to each other, one row per phase (ours | reference).

Use it for the comparison step of the workflow: a contact sheet shows one effect over time, a phase board shows
whether the reference is still better at the charge, the hit, +0.1 s, the tail, the end.

Two ways to feed it:

1. One recording with both effects in frame (reference to the camera's right, hits aligned):
     python phase_board.py --out board.jpg --a-video rec.mp4 --a-log log.txt --a-label "wide sbs" \
         --phases "charge=0.9,dip=1.6,hit=1.74,bloom=2.0,tail=2.9,end=3.7"
   Side A is the left half of every frame, side B the right half.

2. Two recordings (or two passes of one recording), each with its own phase times:
     python phase_board.py --out board.jpg --a-video ours.mp4 --a-log ours.txt --a-label "study 11 light" \
         --phases "contact=0.415,+0.1=0.515,+0.4=0.815" \
         --b-video ref.mp4 --b-log ref.txt --b-label "L5 all layers 1x light" \
         --b-phases "contact=0.220,+0.1=0.320,+0.4=0.620"
   Both sides use the full frame unless --a-crop / --b-crop say otherwise.  Use --b-shift S instead of --b-phases
   when the reference runs the same phases S seconds later.

3. A side taken from a finished contact sheet instead of a video (the shipped reference sheets under evidence/ref/
   have no video in the package): name the sheet, its grid and the cells, counted from 1 in reading order:
     python phase_board.py --out board.jpg --a-video ours.mp4 --a-log ours.txt --a-label "close" \
         --phases "contact=0.415,+0.1=0.515,+0.4=0.815" \
         --b-sheet evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x_light.jpg --b-grid 4x4 --b-cells "6,7,9"
   --a-sheet / --a-grid / --a-cells work the same way.  The cell keeps its own time label.

Times are the labels printed on the contact sheets (effect time of that pass: seconds after the pass mark, already
multiplied by the pass's slow factor).  The log is the text VFXCapture.film returned (KEY|label|kind|t|dur|slow|dist).
Frames are read sequentially and matched by the on-screen clock that VFXPreview draws, like make_sheets.py does,
because the recorder's videos have a variable frame rate.  The compact copy under <out>/_video/ works as input.
Needs: Python 3 with opencv-python and numpy.
"""
import argparse
import sys

import cv2
import numpy as np


def decode_clock(fr):
    """Seconds on the screen clock in the bottom-left corner, or None when the frame has no readable clock."""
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


def parse_phases(text):
    out = []
    for part in text.split(","):
        part = part.strip()
        if not part:
            continue
        name, _, t = part.rpartition("=")
        if not name:
            sys.exit(f"phase '{part}' needs the form name=seconds")
        out.append((name.strip(), float(t)))
    if not out:
        sys.exit("no phases given")
    return out


def find_pass(log_path, label):
    """(start on the screen clock, slow factor) of the pass with this label."""
    found = None
    labels = []
    for line in open(log_path, encoding="utf-8"):
        p = line.strip().lstrip("﻿").split("|")
        if len(p) >= 7:
            labels.append(p[1])
            if p[1] == label:
                found = (float(p[3]), float(p[5]) if float(p[5]) > 0 else 1.0)
    if found is None:
        sys.exit(f"pass '{label}' is not in {log_path}; passes there: {', '.join(labels) or 'none'}")
    return found


def grab(video, wants):
    """For each wanted clock time the nearest frame: list of (frame, clock) or (None, None).

    The search stays inside the film: the longest run of frames whose screen clock rises.  The slate that follows
    the END mark carries a clock too and runs through values of the last pass again, so a search over the whole
    video sometimes returned the empty stage for the last pass of a recording (seen 2026-12-05).
    """
    cap = cv2.VideoCapture(video)
    if not cap.isOpened():
        sys.exit(f"cannot open video: {video}")
    seen = 0
    run_best, run_len, prev = [(9e9, None, None)] * len(wants), 0, None
    film_best, film_len = None, 0
    while True:
        ok, fr = cap.read()
        if not ok:
            break
        c = decode_clock(fr)
        if c is None:
            continue
        seen += 1
        if prev is not None and c < prev - 0.2:  # the clock fell back: a new run starts
            if run_len > film_len:
                film_best, film_len = run_best, run_len
            run_best, run_len = [(9e9, None, None)] * len(wants), 0
        prev = c
        run_len += 1
        for k, w in enumerate(wants):
            d = abs(c - w)
            if d < run_best[k][0]:
                run_best[k] = (d, fr.copy(), c)
    cap.release()
    if seen == 0:
        sys.exit(f"no frame of {video} has a readable screen clock (film with VFXCapture.film / VFXPreview)")
    if run_len > film_len:
        film_best = run_best
    return [(b[1], b[2]) for b in film_best]


def sheet_cells(path, grid, cells):
    """Cells cut from a contact sheet made by make_sheets.py (22 px title bar, then cols x rows equal cells)."""
    img = cv2.imread(path)
    if img is None:
        sys.exit(f"cannot read sheet: {path}")
    try:
        cols, rows = (int(x) for x in grid.lower().split("x"))
    except ValueError:
        sys.exit('--grid needs the form COLSxROWS, for example 4x6')
    h, w = img.shape[:2]
    cw, ch = w / cols, (h - 22) / rows
    out = []
    for k in cells:
        if not 1 <= k <= cols * rows:
            sys.exit(f"cell {k} is outside the {cols}x{rows} grid of {path}")
        r, q = divmod(k - 1, cols)
        out.append(img[int(22 + r * ch):int(22 + (r + 1) * ch), int(q * cw):int((q + 1) * cw)].copy())
    return out


def crop(fr, side, y0, y1):
    h, w = fr.shape[:2]
    fr = fr[int(h * y0):int(h * y1)]
    if side == "left":
        return fr[:, 0:w // 2]
    if side == "right":
        return fr[:, w // 2:w]
    return fr


def text_bar(width, text, height=24, scale=0.5):
    bar = np.zeros((height, width, 3), np.uint8)
    cv2.putText(bar, text, (6, height - 7), cv2.FONT_HERSHEY_SIMPLEX, scale, (255, 255, 255), 1, cv2.LINE_AA)
    return bar


def main():
    ap = argparse.ArgumentParser(description="Phase board: the same phases of two effects, one row per phase.")
    ap.add_argument("--out", required=True)
    ap.add_argument("--title", default="")
    ap.add_argument("--phases", required=True, help='side A phases, "name=seconds,name=seconds" (sheet label times)')
    ap.add_argument("--a-video", default=None)
    ap.add_argument("--a-log", default=None)
    ap.add_argument("--a-label", default=None)
    ap.add_argument("--a-sheet", default=None, help="take side A from a contact sheet instead of a video")
    ap.add_argument("--a-grid", default="4x6", help="COLSxROWS of that sheet")
    ap.add_argument("--a-cells", default=None, help='cells of that sheet, counted from 1 in reading order: "8,11,17"')
    ap.add_argument("--a-name", default="ours")
    ap.add_argument("--a-crop", choices=["left", "right", "full"], default=None)
    ap.add_argument("--b-video", default=None)
    ap.add_argument("--b-log", default=None)
    ap.add_argument("--b-label", default=None)
    ap.add_argument("--b-name", default="reference")
    ap.add_argument("--b-crop", choices=["left", "right", "full"], default=None)
    ap.add_argument("--b-sheet", default=None, help="take side B from a contact sheet instead of a video")
    ap.add_argument("--b-grid", default="4x6", help="COLSxROWS of that sheet")
    ap.add_argument("--b-cells", default=None)
    ap.add_argument("--b-phases", default=None, help="side B phase times when they differ (same count and order)")
    ap.add_argument("--b-shift", type=float, default=0.0, help="seconds added to the side A times for side B")
    ap.add_argument("--ycrop", default="0,0.97", help='vertical band kept, "top,bottom" as fractions (default cuts the clock)')
    ap.add_argument("--cellw", type=int, default=560)
    ap.add_argument("--cols", type=int, default=2, help="columns of rows (2 keeps a long board compact)")
    ap.add_argument("--max-miss", type=float, default=0.06, help="warn when the nearest frame is further off (seconds)")
    a = ap.parse_args()

    if not a.a_sheet and not (a.a_video and a.a_log and a.a_label):
        sys.exit("side A needs --a-video, --a-log and --a-label, or --a-sheet with --a-cells")
    shared = a.b_video is None and a.b_sheet is None
    if shared and a.a_sheet:
        sys.exit("side B needs its own source (--b-video ... or --b-sheet ...) when side A is a sheet")
    b_video = a.b_video or a.a_video
    b_log = a.b_log or a.a_log
    b_label = a.b_label or a.a_label
    a_crop = a.a_crop or ("left" if shared else "full")
    b_crop = a.b_crop or ("right" if shared else "full")
    y0, y1 = (float(x) for x in a.ycrop.split(","))

    pa = parse_phases(a.phases)
    pb = parse_phases(a.b_phases) if a.b_phases else [(n, t + a.b_shift) for n, t in pa]
    if len(pb) != len(pa):
        sys.exit("--b-phases must list as many phases as --phases")

    def side(sheet, grid, cells, video, log, label, phases, crop_side, tag):
        """list of (image or None, found time or None, asked time or None) per phase"""
        if sheet:
            if not cells:
                sys.exit(f"--{tag}-sheet needs --{tag}-cells")
            idx = [int(x) for x in cells.split(",") if x.strip()]
            if len(idx) != len(phases):
                sys.exit(f"--{tag}-cells must list one cell per phase ({len(phases)})")
            return [(im, None, None) for im in sheet_cells(sheet, grid, idx)]
        start, slow = find_pass(log, label)
        got = grab(video, [start + t / slow for _, t in phases])
        return [((crop(fr, crop_side, y0, y1) if fr is not None else None),
                 ((c - start) * slow if c is not None else None), t) for (fr, c), (_, t) in zip(got, phases)]

    fa = side(a.a_sheet, a.a_grid, a.a_cells, a.a_video, a.a_log, a.a_label, pa, a_crop, "a")
    fb = side(a.b_sheet, a.b_grid, a.b_cells, b_video, b_log, b_label, pb, b_crop, "b")

    def told(name, got, asked):
        return f"{name} (sheet cell)" if got is None else f"{name} t={got:.3f}s (asked {asked:.3f})"

    rows, report = [], []
    for (name, _), (la, ga, ta), (lb, gb, tb) in zip(pa, fa, fb):
        if la is None or lb is None:
            report.append(f"{name}: no frame")
            continue
        la = cv2.resize(la, (a.cellw, int(a.cellw * la.shape[0] / la.shape[1])), interpolation=cv2.INTER_AREA)
        lb = cv2.resize(lb, (a.cellw, int(a.cellw * lb.shape[0] / lb.shape[1])), interpolation=cv2.INTER_AREA)
        hh = max(la.shape[0], lb.shape[0])
        pad = lambda im: np.vstack([im, np.zeros((hh - im.shape[0], im.shape[1], 3), np.uint8)]) if im.shape[0] < hh else im
        row = np.hstack([pad(la), np.zeros((hh, 6, 3), np.uint8), pad(lb)])
        miss = max(abs(ga - ta) if ga is not None else 0.0, abs(gb - tb) if gb is not None else 0.0)
        warn = " !" if miss > a.max_miss else ""
        line = f"{name}   {told(a.a_name, ga, ta)}   |   {told(a.b_name, gb, tb)}{warn}"
        rows.append(np.vstack([text_bar(row.shape[1], line), row]))
        report.append(line)
    if not rows:
        sys.exit("no phase produced a frame")

    cols = max(1, min(a.cols, len(rows)))
    per = (len(rows) + cols - 1) // cols
    columns = []
    for c in range(cols):
        chunk = rows[c * per:(c + 1) * per]
        if chunk:
            columns.append(np.vstack(chunk))
    tall = max(c.shape[0] for c in columns)
    columns = [np.vstack([c, np.zeros((tall - c.shape[0], c.shape[1], 3), np.uint8)]) if c.shape[0] < tall else c for c in columns]
    body = columns[0]
    for c in columns[1:]:
        body = np.hstack([body, np.zeros((tall, 10, 3), np.uint8), c])
    title = a.title or f"{a.a_name} (left) vs {a.b_name} (right)"
    board = np.vstack([text_bar(body.shape[1], title, 26, 0.55), body])
    cv2.imwrite(a.out, board, [cv2.IMWRITE_JPEG_QUALITY, 90])
    print("wrote", a.out)
    for line in report:
        print("  " + line)
    if any(line.endswith("!") for line in report):
        print("  ! = the nearest frame is more than %.2f s from the asked time (dropped frames or a time outside the pass)" % a.max_miss)


if __name__ == "__main__":
    main()
