r"""Before / after board: two or three builds of one effect as rows, the same camera and the same moments as columns.

It is the "pick" board of a revision: every row is one build, every column one time after the cue, so a change
between builds is seen cell against cell and nothing else differs.  Several cameras (close, player distance, light,
dark) go into one board as blocks.  The time stands over each column, the build label at each row.

Worked command (PowerShell; one recording that holds one pass per build and camera, labels "r6 hit close18 slow",
"r12 hit close18 slow" ...; the slash demo's pick board was rebuilt this way, evidence/tests/KIT9/k9c_pick_*.jpg):

    python before_after_board.py --out pick_hit.jpg --title "Cut 2, hit, 0.25x: rev 6 / rev 12 / rev 13" `
        --video out\_video\pk1.mp4 --log out\logs\pk1.txt --cues pk1_cues.txt `
        --times "0.02,0.06,0.10,0.14,0.20,0.28,0.36" `
        --camera "close 18|pass={key} hit close18 slow|crop=0,0.05,0.5,0.80" `
        --camera "player 30|pass={key} hit player30 slow|crop=0.5,0.05,1,0.80" `
        --build "rev 6 (approved)|key=r6" --build "rev 12|key=r12" --build "rev 13|key=r13"

Builds filmed in two recordings: give each build its own video=, log= and cues= in its --build entry.
From contact sheets instead (the videos are gone; sheets a1_burst_close_light.jpg and b1_burst_close_light.jpg):

    python before_after_board.py --out ba.jpg --title "burst: patch 7 / patch 8" --cells "2,4,6,8,12,14" --grid 4x6 `
        --camera "close, light|sheet@old=out\KEY\a1_burst_close_light.jpg|sheet@new=out\KEY\b1_burst_close_light.jpg" `
        --build "before (patch 7)|key=old" --build "after (patch 8)|key=new"

Inputs
  --build "NAME|field=value|..."    one row per block; two or three builds, oldest first
  --camera "NAME|field=value|..."   one block of rows; leave it out for a single camera
  --times "s,s,s"                   the columns: effect seconds after the cue (the contact-sheet label minus the cue)
  --cells "n,n,n" [--grid 4x6]      the columns when the rows are contact sheets: cells counted from 1 in reading order
  --video --log --pass --cues --cue --crop   the same field for every row that does not set its own
The fields are those of lineup_board.py (video, log, pass, cue, cuereal, cues, crop, dist, sheet, grid, cells,
stills, note, key).  {key} in a value is the build's key, {camera} the camera's key; field@KEY=value sets a field
for one partner only (in a --camera entry KEY is a build's key, in a --build entry a camera's key).
Output: the board (--out), and on the console one line per cell with the time that was found.

It refuses mismatched rows.  Inside one block every row must have: the same pass label once the build's key is
taken out of it, the same camera distance and slow factor in the log, the same crop, the same frame size; for
sheets the same grid, cells, crop, sheet size and file name after the batch id (<batch>_<label>.jpg).  If one of
these differs the tool names it and writes nothing.  --allow-mismatch "reason" writes the board anyway and prints
the difference and your reason on it in orange.

Limits
- Frames are found by the on-screen clock (phase_board.py's reader, through lineup_board.py).  A cell further than
  --max-miss video frames (default 1.5) from its time is marked "!": do not read a change off that cell.
- A column is one moment only to one video frame (0.03 s real; 0.008 s of effect time at 0.25x).  A difference of
  one cell between two rows is not a timing change; count frames in a 0.25x pass for that.
- Sheet rows: the tool cannot read the time of a sheet cell.  The cell keeps its printed label; check that the
  labels of a column agree (dropped frames shift them) before you compare.  Without a crop the label stays in.
- The checks compare what the log and the pictures say.  They cannot see a camera that was moved by hand under the
  same label, another light, or another frame cap: film the builds in one Play session (capture-workflow.md, 8).
Needs: Python 3 with opencv-python, numpy and Pillow; lineup_board.py and phase_board.py in the same folder.
"""
import argparse
import os
import sys

sys.dont_write_bytecode = True  # no __pycache__ beside the shipped tools
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lineup_board as lb  # noqa: E402  (entries, cells by the screen clock, drawing)


def signature(cells, build):
    """What must be equal across the rows of a block: {name: value}."""
    real = [c for c in cells if c.kind not in ("none",)]
    if not real:
        return {"source": "nothing"}
    c = real[0]
    if c.kind in ("frame", "noclock", "noframe"):
        label = c.info.get("label", "")
        sig = {"source": "video",
               "pass label": label.replace(build.key, "{key}") if build.key else label,
               "camera distance": c.info.get("dist"),
               "slow factor": c.info.get("slow"),
               "crop": tuple(round(v, 4) for v in c.info["crop"])}
        sizes = {x.size for x in real if x.size}
        if sizes:
            sig["frame size"] = sorted(sizes)[0] if len(sizes) == 1 else tuple(sorted(sizes))
        return sig
    if c.kind == "sheet":
        stem = os.path.splitext(os.path.basename(c.info["sheet"]))[0]
        return {"source": "sheet", "sheet label": stem.partition("_")[2] or stem, "grid": c.info["grid"],
                "cells": tuple(x.info["cell"] for x in real), "sheet size": c.size,
                "crop": tuple(round(v, 4) for v in c.info["crop"]) if c.info.get("crop") else None}
    return {"source": "stills", "picture size": tuple(sorted({x.size for x in real})),
            "crop": tuple(round(v, 4) for v in c.info["crop"]) if c.info.get("crop") else None}


def main():
    ap = argparse.ArgumentParser(description="Before / after board: builds as rows, the same camera and times as columns.")
    ap.add_argument("--out", required=True)
    ap.add_argument("--title", default="")
    ap.add_argument("--build", action="append", default=[], metavar='"NAME|field=value|..."', help="one row per block; repeat (2 or 3)")
    ap.add_argument("--camera", action="append", default=[], metavar='"NAME|field=value|..."',
                    help="one block of rows (a camera, a backdrop); repeat, or leave out for one block")
    ap.add_argument("--times", default=None, help='columns: "s,s,s" effect seconds after the cue')
    ap.add_argument("--cells", default=None, help='columns for sheet rows: "n,n,n" cells counted from 1')
    ap.add_argument("--grid", default=None, help="COLSxROWS of the sheets (default 4x6)")
    ap.add_argument("--video", default=None, help="the recording, for every row without its own")
    ap.add_argument("--log", default=None, help="its log text file")
    ap.add_argument("--pass", dest="pass_", default=None, help="pass label; {key} = the build's key, {camera} = the camera's key")
    ap.add_argument("--cue", default=None, help="cue in effect seconds after the trigger (the sheet label)")
    ap.add_argument("--cues", default=None, help='text file with lines "pass label=real seconds from the pass mark to the cue"')
    ap.add_argument("--crop", default=None, help="x0,y0,x1,y1 as fractions of the frame (default %s for video rows)" % lb.DEFAULT_CROP)
    ap.add_argument("--allow-mismatch", default=None, metavar="REASON",
                    help="write the board although the rows of a block do not match; the reason is printed on it")
    ap.add_argument("--note", action="append", default=[], help="one more line under the board; repeat")
    ap.add_argument("--cellw", type=int, default=300)
    ap.add_argument("--max-miss", type=float, default=1.5, help="mark a cell whose frame is further from its time (video frames)")
    ap.add_argument("--fps", type=float, default=30.0, help="frame rate of the video, for --max-miss")
    a = ap.parse_args()

    if len(a.build) < 2:
        sys.exit("give two or three --build entries (the rows)")
    builds = [lb.Entry(s, "build") for s in a.build]
    cams = [lb.Entry(s, "camera") for s in a.camera]
    if not cams:
        one = lb.Entry("-", "camera")
        one.name, one.key = "", ""
        cams = [one]
    times = [float(x) for x in a.times.split(",") if x.strip()] if a.times else None
    ncol = len(times) if times else len(lb.parse_list(a.cells or ""))
    if not times and not a.cells:
        sys.exit("give the columns: --times for recordings, --cells for contact sheets")
    if times and a.cells and len(lb.parse_list(a.cells)) != len(times):
        sys.exit("--times and --cells must list the same number of columns")
    general = {"video": a.video, "log": a.log, "pass": a.pass_, "cue": a.cue, "cues": a.cues, "crop": a.crop,
               "cells": a.cells, "grid": a.grid}

    jobs, grid = {}, {}
    for ci, cam in enumerate(cams):
        for bi, b in enumerate(builds):
            who = b.name + (f" / {cam.name}" if cam.name else "")
            grid[ci, bi] = lb.resolve(b, cam, general, times or [0.0] * ncol, who, a.max_miss, a.fps, jobs)
            for c in grid[ci, bi]:
                if c.kind == "sheet":  # the cell number stands over the column already
                    c.note = c.note.partition(", ")[2]
    lb.fetch(jobs)

    # --- the rows of a block must match
    problems, blocks = [], []
    for ci, cam in enumerate(cams):
        sigs = [signature(grid[ci, bi], b) for bi, b in enumerate(builds)]
        for name in sorted({k for s in sigs for k in s}):
            vals = [s.get(name) for s in sigs]
            if any(v != vals[0] for v in vals[1:]):
                problems.append(f'camera "{cam.name or "(one camera)"}": {name} differs: '
                                + "; ".join(f"{b.name} = {v}" for b, v in zip(builds, vals)))
        s = sigs[0]
        if s["source"] == "video":
            dist = lb.fmt_dist(s.get("camera distance"))
            crop = ",".join(f"{v:g}" for v in s["crop"])
            blocks.append("   ".join(x for x in (cam.name, f'pass "{s["pass label"]}"', dist, f'{s["slow factor"]:g}x', f"crop {crop}") if x))
        elif s["source"] == "sheet":
            blocks.append("   ".join(x for x in (cam.name, f'sheets "{s["sheet label"]}"', f'grid {s["grid"]}') if x))
        else:
            blocks.append(cam.name)
    if problems:
        print("MISMATCHED INPUTS: the rows of a block must show the same camera, crop and moments.")
        for p in problems:
            print("  " + p)
        if a.allow_mismatch is None:
            print('Nothing was written. Fix the inputs, or pass --allow-mismatch "why the comparison is still fair" '
                  "(the difference and the reason are then printed on the board).")
            sys.exit(2)
        print(f"  allowed: {a.allow_mismatch}")

    rows, every = [], []
    sheet_mode = not times
    for ci, cam in enumerate(cams):
        block_cells = [c for bi in range(len(builds)) for c in grid[ci, bi]]
        ch = lb.cell_height(block_cells, a.cellw)
        for bi, b in enumerate(builds):
            rows.append({"block": blocks[ci] if bi == 0 and blocks[ci] else None, "cap": [(b.name, lb.OURS)],
                         "cells": grid[ci, bi], "h": ch})
        every += block_cells
    print("before / after:", a.out)
    warn = lb.report(every, a.max_miss)
    if sheet_mode:
        heads = [(f"cell {c}", lb.TEXT) for c in lb.parse_list(a.cells)]
        how = ("Columns are sheet cells; each keeps its own time label (not checked by the tool: compare the labels of a column). "
               "Rows of a block were checked for the same sheet label (file name after the batch id), grid, cells, crop and sheet size.")
    else:
        heads = [(f"{t:+.3f} s", lb.TEXT) for t in times]
        how = ("Over each column: effect seconds after the cue. In each cell: the time found (frames matched by the screen clock); "
               "good to one video frame. Rows of a block were checked for the same pass label, camera distance, slow factor, crop "
               "and frame size.")
    foot = [(n, lb.TEXT, 13) for n in a.note]
    foot.append((how, lb.GREY, 13))
    if problems:
        foot += [("MISMATCHED INPUTS (allowed: %s)" % a.allow_mismatch, lb.WARN, 15)] + [(p, lb.WARN, 13) for p in problems]
    foot += [(w, lb.WARN, 14) for w in warn]
    size = lb.render(a.out, a.title, heads, rows, foot, a.cellw, left_w=150, with_dist=False, with_asked=False)
    print("wrote", a.out, size)
    if not any(c.img is not None for c in every):
        sys.exit("no cell has a picture")


if __name__ == "__main__":
    main()
