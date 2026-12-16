r"""Line-up board: ours in a row with the references, one row per phase, one block of rows per backdrop or distance.

It is the board for the question the review asks before any score (visual-review.md section 1b): "Which one is
the odd one out for quality?"  Columns are the subjects (ours, optionally ours again scale-matched, three or four
references), rows are phases.  A phase is a time relative to each subject's own cue (its contact, its hit), so a
reference with another charge length still shows the same moment; a subject may have no such phase.  Every cell
carries its camera distance and the time that was really found.

Worked command (PowerShell; one recording that holds one pass per subject, labels "lu light ours", "lu light
ice1" ...; the projectile demo's line-up was rebuilt this way, evidence/tests/KIT9/k9c_lineup_projectile_light.jpg):

    python lineup_board.py --out lineup_light.jpg --title "Line-up, light backdrop, every subject alone at 56 studs" `
        --video out\_video\lu1.mp4 --log out\logs\lu1.txt --pass "lu light {key}" --cues lu1_cues.txt `
        --crop 0.22,0.12,0.78,0.84 --phases "flight=-0.30,contact=0.03,+0.1 s=0.10,+0.5 s=0.50" `
        --subject "Glacier Lance (ours)|key=ours|ours" `
        --subject "ours, scale-matched|key=ours3x|ours" `
        --subject "ICESHOT-1|key=ice1|times=x,0.03,0.10,0.50" `
        --subject "FIREBALL|key=fireball|times=-0.45,-0.30,-0.15,-0.02|note=still flying"

Light and dark, close and wide in one board: one --set per block, the set's key inside the pass pattern:

        --pass "lu {set} {key}" `
        --set "light, 18 studs|key=light close18|video=out\_video\lu1.mp4|log=out\logs\lu1.txt|cues=lu1_cues.txt" `
        --set "dark, 18 studs|key=dark close18|video=out\_video\lu2.mp4|log=out\logs\lu2.txt|cues=lu2_cues.txt"

Inputs
  --subject "NAME|field=value|..."   one column.  The word `ours` as a field marks our own columns (yellow name).
  --set "NAME|field=value|..."       one block of rows (a backdrop, a distance).  Leave it out for a single block.
  --phases "name=seconds,..."        the rows of every block: seconds after the subject's cue, negative = before it.
  --video --log --pass --cues --crop --cue   the same fields for every subject that does not set its own.
Fields (a subject's value wins over the set's, the set's over the general option):
  video=    the recording (the compact copy under <OutDir>\_video works)
  log=      the log text of that recording (KEY|label|kind|t|dur|slow|dist), e.g. <OutDir>\logs\<batch>.txt
  pass=     the pass label in that log
  cue=      where the subject's cue is, in effect seconds after the trigger: the time on the contact-sheet label
  cuereal=  the same in real seconds after the pass mark, as a script measures it with os.clock (0.25x: 4 times cue)
  cues=     a text file with lines "pass label=seconds" (real seconds, as cuereal); other lines are skipped
  crop=     x0,y0,x1,y1 as fractions of the frame (default 0,0,1,0.97: the frame without the clock strip)
  dist=     camera distance to print (default: the distance in the log)
  times=    this subject's own phase times, one per phase in order; x = "no such phase"
  note=     a few words printed in every cell of the subject
  sheet= grid= cells=   take the cells from a contact sheet instead (cells counted from 1 in reading order, one per
            phase, x = none; grid as COLSxROWS, default 4x6).  For a reference that has no recording with a clock.
            A crop applies to the cell and can cut its time label off: give such a subject its own crop= or none.
  stills=   one picture per phase instead (comma-separated, x = none)
  key=      short name; {key} in any value stands for the subject's key and {set} for the set's key, so one
            pattern serves all (pass=l3 {set} {key}).  field@KEY=value sets a field for one partner only: in a
            --subject entry KEY is a set's key, in a --set entry a subject's key.
Output: the board (--out), and on the console one line per cell with the asked and the found time.

How a frame is found: by the on-screen clock, with phase_board.py's own reader (imported, not copied).  The clock
time asked for is pass start + cue + phase time / slow.  The compact video has about 30 frames per second, so a
cell can sit one frame (0.03 s real, 0.008 s of effect time at 0.25x) from the time asked for.

Limits
- A cell whose frame is more than --max-miss video frames (default 1.5) from the asked time is marked "!" on the
  board and on the console: dropped frames, or a time outside the film.  Do not judge that cell; film it again.
  A time outside its pass (earlier than 0.25 s before the pass mark, the capture module's default lead, or later
  than the logged length, which holds span and hold) is marked "! outside the pass": the stage may already be
  reset or on the next camera.  Film that pass with a longer span.
- A recording without the screen clock gives no cells ("NO SCREEN CLOCK"): feed that subject as sheet cells or
  stills.  Their times are whatever the sheet label or your note says; the tool cannot check them.
- The tool does not know whether the cameras match.  Film every subject by the same camera rule and say the rule
  in the title.  A looping subject must have been in view 2 to 3 s before its frame (capture-workflow.md, 2).
- Cells are scaled to fit one cell size; crops of another shape get dark bars, never a stretch.
- It does not judge.  Write the answer to the question under the board yourself.
Needs: Python 3 with opencv-python, numpy and Pillow; phase_board.py in the same folder.
"""
import argparse
import os
import sys

import cv2
from PIL import Image, ImageDraw, ImageFont

sys.dont_write_bytecode = True  # no __pycache__ beside the shipped tools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import phase_board as pb  # noqa: E402  (the clock reader and the frame search live there)

FIELDS = ("key", "video", "log", "pass", "cue", "cuereal", "cues", "crop", "dist", "times", "note",
          "sheet", "grid", "cells", "stills")
FLAGS = ("ours",)
DEFAULT_CROP = "0,0,1,0.97"
LEAD = 0.25  # VFXCapture's default wait between aiming the camera and the pass mark, real seconds
QUESTION = "Which one is the odd one out for quality?"

BG = (16, 16, 20)
WHITE = (255, 255, 255)
TEXT = (230, 230, 230)
GREY = (120, 120, 132)
OURS = (255, 220, 120)
REF = (200, 220, 255)
WARN = (255, 150, 60)


# ------------------------------------------------------------------------------------------------- reading inputs
class Entry:
    """One --subject / --set (or --build / --camera) argument: a name, fields and flags."""

    def __init__(self, text, what):
        parts = [p.strip() for p in text.split("|")]
        self.name = parts[0]
        self.fields, self.flags = {}, set()
        if not self.name:
            sys.exit(f'--{what} "{text}": the entry starts with its name')
        for p in parts[1:]:
            if not p:
                continue
            k, eq, v = p.partition("=")
            base = k.partition("@")[0].strip()
            if eq and base in FIELDS:
                self.fields[k.strip()] = v.strip()
            elif not eq and p in FLAGS:
                self.flags.add(p)
            else:
                sys.exit(f'--{what} "{self.name}": unknown field "{p}" (fields: {", ".join(FIELDS)}; flags: {", ".join(FLAGS)})')
        self.key = self.fields.get("key", self.name)


def pick_level(field, col, row, general):
    """(value, level) of a field for one column entry in one row entry, placeholders filled in; level 0 is the
    most specific place it can be set, 4 the general option; (None, 9) when it is set nowhere."""
    for level, (d, k) in enumerate(((col.fields, f"{field}@{row.key}"), (row.fields, f"{field}@{col.key}"),
                                    (col.fields, field), (row.fields, field), (general, field))):
        v = d.get(k)
        if v not in (None, ""):
            return v.replace("{key}", col.key).replace("{set}", row.key).replace("{camera}", row.key), level
    return None, 9


def pick(field, col, row, general):
    return pick_level(field, col, row, general)[0]


def parse_rect(text, what):
    try:
        r = [float(x) for x in text.split(",")]
    except ValueError:
        r = []
    if len(r) != 4 or not (0 <= r[0] < r[2] <= 1 and 0 <= r[1] < r[3] <= 1):
        sys.exit(f"{what}: a rectangle is x0,y0,x1,y1 as fractions of the frame, got '{text}'")
    return r


def parse_list(text):
    """Comma list where x, none or - alone mean "nothing here"."""
    out = []
    for p in text.split(","):
        p = p.strip()
        out.append(None if p.lower() in ("x", "none", "") else p)
    return out


_cue_files = {}


def read_cues(path):
    """Lines "pass label=seconds" of a text file; every other line is skipped."""
    if path not in _cue_files:
        if not os.path.isfile(path):
            sys.exit(f"cue file not found: {path}")
        c = {}
        for line in open(path, encoding="utf-8-sig"):
            line = line.strip()
            name, eq, val = line.rpartition("=")
            if not eq or "|" in line:
                continue
            try:
                c[name.strip()] = float(val)
            except ValueError:
                pass
        _cue_files[path] = c
    return _cue_files[path]


def pass_info(log, label):
    """start on the screen clock, slow factor, length in real seconds and camera distance of one pass."""
    if not os.path.isfile(log):
        sys.exit(f"log not found: {log}")
    start, slow = pb.find_pass(log, label)  # stops with the list of passes when the label is not there
    dur, dist = 0.0, None
    for line in open(log, encoding="utf-8-sig"):
        p = line.strip().split("|")
        if len(p) >= 7 and p[1] == label:
            try:
                dur, dist = float(p[4]), float(p[6])
            except ValueError:
                pass
    return start, slow, dur, dist


# ------------------------------------------------------------------------------------------------------ the cells
class Cell:
    """One picture of the board, or the reason there is none."""

    def __init__(self, kind, text=""):
        self.kind = kind          # frame | sheet | still | none | noclock | noframe
        self.text = text          # what to print in an empty cell
        self.img = None           # PIL image, already cropped
        self.asked = self.found = None   # seconds relative to the cue (effect time)
        self.miss = 0.0           # distance from the asked time in video frames
        self.off = False          # ... and that is more than --max-miss
        self.outside = False      # the asked time is outside the pass as logged
        self.dist = None          # text
        self.note = ""
        self.who = ""             # for the console
        self.size = None          # (w, h) of the uncropped source picture
        self.info = {}            # label, slow, crop ... for the checks of before_after_board.py

    @property
    def bad(self):
        return self.kind in ("noclock", "noframe") or (self.kind == "frame" and self.off)


def cut(bgr, rect):
    h, w = bgr.shape[:2]
    part = bgr[int(round(rect[1] * h)):int(round(rect[3] * h)), int(round(rect[0] * w)):int(round(rect[2] * w))]
    return Image.fromarray(cv2.cvtColor(part, cv2.COLOR_BGR2RGB))


def fmt_dist(v):
    if v is None:
        return None
    try:
        return f"{float(v):g} studs"
    except ValueError:
        return str(v)


def resolve(col, row, general, times, who, max_miss, fps, jobs):
    """The cells of one column entry in one row entry, one per time (None = no such phase).

    Video cells are only planned here (appended to jobs[video]); fetch() fills them in, one read per video."""
    note = pick("note", col, row, general) or ""
    dist = pick("dist", col, row, general)
    crop_text = pick("crop", col, row, general)
    # the source that is set in the most specific place wins (a subject's own sheet= beats the general --video)
    (sheet, l1), (stills, l2), (video, l3) = (pick_level(f, col, row, general) for f in ("sheet", "stills", "video"))
    best = min(l1, l2, l3)
    use_sheet = sheet is not None and l1 == best
    use_stills = stills is not None and l2 == best and not use_sheet
    cells = []
    rect = parse_rect(crop_text, f"{who}: crop") if crop_text else None

    if use_sheet or use_stills:
        if use_sheet:
            if not os.path.isfile(sheet):
                sys.exit(f"{who}: sheet not found: {sheet}")
            grid = pick("grid", col, row, general) or "4x6"
            want = parse_list(pick("cells", col, row, general) or "")
            if len(want) != len(times):
                sys.exit(f"{who}: cells= must list one cell per column or phase ({len(times)}; x = none), got {len(want)}")
            idx = [int(x) for x, t in zip(want, times) if x is not None and t is not None]
            imgs = iter(pb.sheet_cells(sheet, grid, idx))
            size = Image.open(sheet).size
        else:
            want = parse_list(stills)
            if len(want) != len(times):
                sys.exit(f"{who}: stills= must list one picture per column or phase ({len(times)}; x = none), got {len(want)}")
        for k, (w, t) in enumerate(zip(want, times)):
            if w is None or t is None:
                cells.append(Cell("none", "no such phase"))
                continue
            if use_sheet:
                c = Cell("sheet")
                bgr = next(imgs)
                c.note = f"sheet cell {w}"
                c.size = size
                c.info = {"sheet": sheet, "grid": grid.lower(), "cell": int(w)}
            else:
                c = Cell("still")
                bgr = cv2.imread(w)
                if bgr is None:
                    sys.exit(f"{who}: cannot read the still {w}")
                c.note = "still"
                c.size = (bgr.shape[1], bgr.shape[0])
                c.info = {"still": w}
            c.img = cut(bgr, rect) if rect else Image.fromarray(cv2.cvtColor(bgr, cv2.COLOR_BGR2RGB))
            c.info["crop"] = rect
            c.dist = fmt_dist(dist)
            c.note = c.note + (", " + note if note else "")
            c.who = f"{who} #{k + 1}"
            cells.append(c)
        return cells

    log, label = pick("log", col, row, general), pick("pass", col, row, general)
    if not (video and log and label):
        sys.exit(f"{who}: needs video=, log= and pass= (or sheet= with cells=, or stills=)")
    if not os.path.isfile(video):
        sys.exit(f"{who}: video not found: {video}")
    start, slow, dur, log_dist = pass_info(log, label)
    cue, cuereal, cues = pick("cue", col, row, general), pick("cuereal", col, row, general), pick("cues", col, row, general)
    if cue is not None:
        cue_real = float(cue) / slow
    elif cuereal is not None:
        cue_real = float(cuereal)
    elif cues is not None:
        table = read_cues(cues)
        if label not in table:
            sys.exit(f"{who}: the cue file {cues} has no line '{label}=seconds' (it has: {', '.join(sorted(table)) or 'none'})")
        cue_real = table[label]
    else:
        cue_real = 0.0
    rect = rect or parse_rect(DEFAULT_CROP, "crop")
    for k, t in enumerate(times):
        if t is None:
            cells.append(Cell("none", "no such phase"))
            continue
        c = Cell("frame")
        c.asked = t
        c.dist = fmt_dist(dist if dist is not None else log_dist)
        c.note = note
        c.who = f"{who} {t:+.3f} s"
        want = start + cue_real + t / slow
        # the logged length holds the span and the hold; the camera is in place from the lead before the mark
        c.outside = dur > 0 and not (start - LEAD <= want <= start + dur + 0.001)
        c.info = {"label": label, "slow": slow, "dist": log_dist, "crop": rect, "video": video, "cue": cue_real * slow}
        jobs.setdefault(video, []).append((c, want, start + cue_real, slow, rect, max_miss, fps))
        cells.append(c)
    return cells


def fetch(jobs):
    """Fill in the planned video cells: one sequential read per video, frames matched by the screen clock."""
    for video, items in jobs.items():
        try:
            got = pb.grab(video, [w for _, w, *_ in items])
        except SystemExit as e:  # phase_board stops when no frame carries a clock
            print(f"!! NO SCREEN CLOCK: {e.code}")
            print(f"!! {len(items)} cells of {os.path.basename(video)} are empty. Feed that subject as sheet cells (sheet=, cells=) or stills.")
            for c, *_ in items:
                c.kind, c.text = "noclock", "NO SCREEN CLOCK"
            continue
        for (c, want, zero, slow, rect, max_miss, fps), (fr, clock) in zip(items, got):
            if fr is None:
                c.kind, c.text = "noframe", "NO FRAME"
                continue
            c.img = cut(fr, rect)
            c.size = (fr.shape[1], fr.shape[0])
            c.found = (clock - zero) * slow
            c.miss = abs(clock - want) * fps
            c.off = c.miss > max_miss


def report(cells, max_miss):
    """Console lines for every cell, and the loud summary.  Returns the summary lines (also drawn on the board)."""
    off, dead, outside = 0, 0, 0
    unchecked = sum(1 for c in cells if c.kind in ("sheet", "still"))
    for c in cells:
        if c.kind == "frame":
            flag = ""
            if c.off:
                flag = f"   ! {c.miss:.1f} video frames from the asked time"
                off += 1
            if c.outside:
                flag += "   ! outside the pass as logged"
                outside += 1
            print(f"  {c.who:<58s} found {c.found:+.3f} s{flag}")
        elif c.kind in ("noclock", "noframe"):
            print(f"  {c.who:<58s} !! {c.text}")
            dead += 1
    if unchecked:
        print(f"  {unchecked} cell(s) are sheet cells or stills: their times are not checked by the tool")
    lines = []
    if off:
        lines.append(f"!! {off} cell(s) are more than {max_miss:g} video frames from the asked time (marked !): "
                     "dropped frames or a time outside the pass. Do not judge those cells; film them again.")
    if outside:
        lines.append(f"!! {outside} cell(s) were asked at a time outside their pass as logged (marked ! outside the pass): the stage "
                     "may already be reset or on the next camera. Check the cue and the times, or film the pass with a longer span.")
    if dead:
        lines.append(f"!! {dead} cell(s) have no picture (no screen clock or no frame).")
    for line in lines:
        print(line)
    return lines


# ------------------------------------------------------------------------------------------------------- drawing
_fonts = {}


def font(size):
    if size not in _fonts:
        f = None
        for name in ("segoeui.ttf", "arial.ttf", "DejaVuSans.ttf", "/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",
                     "/System/Library/Fonts/Helvetica.ttc"):
            try:
                f = ImageFont.truetype(name, size)
                break
            except OSError:
                continue
        if f is None:
            try:
                f = ImageFont.load_default(size)
            except TypeError:
                f = ImageFont.load_default()
        _fonts[size] = f
    return _fonts[size]


def cell_height(cells, cw):
    """Cell height for a group of cells: from the shape of its first picture."""
    for c in cells:
        if c.img is not None:
            return max(40, int(round(cw * c.img.height / c.img.width)))
    return int(round(cw * 0.5625))


def wrap(dr, text, f, width):
    """Split a line into lines no wider than width (at spaces)."""
    out, cur = [], ""
    for word in text.split(" "):
        trial = (cur + " " + word).strip()
        if cur and dr.textlength(trial, font=f) > width:
            out.append(cur)
            cur = word
        else:
            cur = trial
    return out + [cur] if cur else out


def caption(c, with_dist=True, with_asked=True):
    """(text, colour) of the strip in a cell's top-left corner."""
    bits, colour = [], WHITE
    if c.kind == "frame":
        bits.append(f"{c.found:+.3f} s")
        if c.off:
            bits[-1] += f" ! asked {c.asked:+.3f}, {c.miss:.1f} frames off" if with_asked else f" ! {c.miss:.1f} frames off"
            colour = WARN
        elif c.outside:
            bits[-1] += " ! outside the pass"
            colour = WARN
    if with_dist and c.dist:
        bits.append(c.dist)
    if c.note:
        bits.append(c.note)
    return " | ".join(bits), colour


def render(out, title, heads, rows, foot, cw, left_w=170, with_dist=True, with_asked=True, quality=90):
    """heads: [(text, colour)] over the columns.  rows: [{"block": text or None, "cap": [(text, colour)],
    "cells": [Cell], "h": pixels}].  foot: [(text, colour, font size)]."""
    ncol = max(len(r["cells"]) for r in rows)
    W = left_w + cw * ncol
    probe = ImageDraw.Draw(Image.new("RGB", (8, 8)))
    title_lines = wrap(probe, title, font(19), W - 20) if title else []
    foot_lines = [(line, colour, size) for text, colour, size in foot for line in wrap(probe, text, font(size), W - 20)]
    head_lines = [wrap(probe, t, font(15), cw - 12) for t, _ in heads]
    TH = 10 + 26 * len(title_lines)
    HH = (6 + 20 * max((len(x) for x in head_lines), default=0)) if heads else 0
    H = TH + HH + sum(r["h"] + (24 if r.get("block") else 0) for r in rows) + 8 + sum(s + 9 for _, _, s in foot_lines) + 6
    board = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(board)
    for i, line in enumerate(title_lines):
        d.text((10, 6 + 26 * i), line, fill=WHITE, font=font(19))
    for i, ((_, colour), lines) in enumerate(zip(heads, head_lines)):
        for k, line in enumerate(lines):
            d.text((left_w + i * cw + 6, TH + 2 + 20 * k), line, fill=colour, font=font(15))
    y = TH + HH
    for r in rows:
        if r.get("block"):
            d.text((8, y + 3), r["block"], fill=OURS, font=font(15))
            y += 24
        ch = r["h"]
        yy = y + 8
        for text, colour in r["cap"]:
            for line in wrap(d, text, font(15), left_w - 12):
                d.text((6, yy), line, fill=colour, font=font(15))
                yy += 20
        for i, c in enumerate(r["cells"]):
            x = left_w + i * cw
            if c.img is None:
                d.text((x + 16, y + ch // 2 - 10), c.text, fill=WARN if c.bad else GREY, font=font(15))
            else:
                k = min((cw - 2) / c.img.width, (ch - 2) / c.img.height)
                im = c.img.resize((max(1, int(c.img.width * k)), max(1, int(c.img.height * k))), Image.LANCZOS)
                board.paste(im, (x + (cw - im.width) // 2, y + (ch - im.height) // 2))
            text, colour = caption(c, with_dist, with_asked)
            if text and c.img is not None:
                lines = wrap(d, text, font(13), cw - 12)
                wide = max(d.textlength(line, font=font(13)) for line in lines)
                d.rectangle([x + 1, y + 1, x + 9 + wide, y + 3 + 17 * len(lines)], fill=(0, 0, 0))
                for k2, line in enumerate(lines):
                    d.text((x + 5, y + 1 + 17 * k2), line, fill=colour, font=font(13))
            if c.bad or (c.kind == "frame" and c.outside):
                d.rectangle([x + 1, y + 1, x + cw - 2, y + ch - 2], outline=WARN, width=2)
        y += ch
    y += 8
    for line, colour, size in foot_lines:
        d.text((10, y), line, fill=colour, font=font(size))
        y += size + 9
    os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
    board.save(out, quality=quality)
    return board.size


# ---------------------------------------------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description="Line-up board: columns = subjects, rows = phases relative to each subject's own cue.")
    ap.add_argument("--out", required=True)
    ap.add_argument("--title", default="")
    ap.add_argument("--subject", action="append", default=[], metavar='"NAME|field=value|..."', help="one column; repeat")
    ap.add_argument("--set", action="append", default=[], metavar='"NAME|field=value|..."',
                    help="one block of rows (a backdrop, a distance); repeat, or leave out for one block")
    ap.add_argument("--phases", required=True, help='rows: "name=seconds,name=seconds", seconds after each subject\'s cue')
    ap.add_argument("--video", default=None, help="the recording, for every subject without its own")
    ap.add_argument("--log", default=None, help="its log text file")
    ap.add_argument("--pass", dest="pass_", default=None, help='pass label; {key} = the subject\'s key, {set} = the set\'s key')
    ap.add_argument("--cue", default=None, help="cue in effect seconds after the trigger (the sheet label)")
    ap.add_argument("--cues", default=None, help='text file with lines "pass label=real seconds from the pass mark to the cue"')
    ap.add_argument("--crop", default=None, help="x0,y0,x1,y1 as fractions of the frame (default %s)" % DEFAULT_CROP)
    ap.add_argument("--question", default=QUESTION, help="the line printed under the board")
    ap.add_argument("--note", action="append", default=[], help="one more line under the board (the camera rule, the warm-up); repeat")
    ap.add_argument("--cellw", type=int, default=340)
    ap.add_argument("--max-miss", type=float, default=1.5, help="mark a cell whose frame is further from the asked time (video frames)")
    ap.add_argument("--fps", type=float, default=30.0, help="frame rate of the video, for --max-miss")
    a = ap.parse_args()

    if not a.subject:
        sys.exit("give at least two --subject entries (ours and a reference)")
    subjects = [Entry(s, "subject") for s in a.subject]
    sets = [Entry(s, "set") for s in a.set]
    if not sets:  # one block without a name
        one = Entry("-", "set")
        one.name, one.key = "", ""
        sets = [one]
    phases = pb.parse_phases(a.phases)
    general = {"video": a.video, "log": a.log, "pass": a.pass_, "cue": a.cue, "cues": a.cues, "crop": a.crop}

    jobs, grid = {}, {}
    for si, st in enumerate(sets):
        for ci, sub in enumerate(subjects):
            times = [t for _, t in phases]
            own = pick("times", sub, st, general)
            if own:
                own = parse_list(own)
                if len(own) != len(phases):
                    sys.exit(f'--subject "{sub.name}": times= must list one value per phase ({len(phases)}; x = no such phase)')
                times = [None if x is None else float(x) for x in own]
            who = sub.name + (f" / {st.name}" if st.name else "")
            grid[si, ci] = resolve(sub, st, general, times, who, a.max_miss, a.fps, jobs)
    fetch(jobs)

    rows, every = [], []
    for si, st in enumerate(sets):
        block_cells = [c for ci in range(len(subjects)) for c in grid[si, ci]]
        ch = cell_height(block_cells, a.cellw)
        for pi, (pname, _) in enumerate(phases):
            cap = [(pname, TEXT)] + ([(st.name, GREY)] if st.name else [])
            rows.append({"cap": cap, "cells": [grid[si, ci][pi] for ci in range(len(subjects))], "h": ch})
        every += block_cells
    print("line-up:", a.out)
    warn = report(every, a.max_miss)
    foot = [(a.question, OURS, 17)] if a.question else []
    foot += [(n, TEXT, 13) for n in a.note]
    foot.append(("Cell label: time found, seconds after the subject's own cue (frames matched by the screen clock) | camera distance. "
                 "A time is good to one video frame.", GREY, 13))
    foot += [(w, WARN, 14) for w in warn]
    heads = [(s.name, OURS if "ours" in s.flags else REF) for s in subjects]
    size = render(a.out, a.title, heads, rows, foot, a.cellw)
    print("wrote", a.out, size)
    if not any(c.img is not None for c in every):
        sys.exit("no cell has a picture")


if __name__ == "__main__":
    main()
