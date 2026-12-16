r"""Still metrics: a stand-in for pair_metrics.py when ours and the reference are NOT in one recording.

Use it on the cells of a still pair board (testing/phase_board.py) or on two frames grabbed from two recordings at
the same framing and distance.  It measures only what a single picture can show; it knows nothing about motion and
has no bare frame, so the backdrop is inside every number.  Scores that rest on these numbers stay provisional
(rubric rule 5a): the real check is a pair shot in one recording and pair_metrics.py.

    python still_metrics.py --pair "contact|ours.jpg@0,0,0.5,1|ref.jpg@0.5,0,1,1" [--pair ...] \
        [--ours-name "ours"] [--ref-name "CHARA-SLASH2"] [--out board.jpg] [--normalise]

Each --pair is  label|picture@x0,y0,x1,y1|picture@x0,y0,x1,y1  (ours first, then the reference).  The rectangle is
in fractions of that picture and may be left out (whole picture).  Give both cells the same framing: the subject at
the same size, the same share of sky and floor.  Crop the cell's caption out, and crop out stage props that are not
the effect (target discs, markers): everything that differs from the backdrop counts as subject.  A label that
starts with "flash:" marks a cell that is a designed white flash of two or three frames: WHITE-OUT is then printed
as a note, not as a flag.  A subject only a few pixels wide in the 320-pixel copy cannot be measured: crop both cells
tighter by the same amount.

What the numbers mean (all on a copy 320 pixels wide).  With no bare frame the tool guesses the backdrop as the
middle colour of each pixel row (sky and floor run across a stage shot) and counts only what differs from it: the
"subject" = the effect plus the figures and their shadows.  A backdrop that is not uniform along its rows (a wall,
props) breaks the guess: then crop tighter or do not use the tool.
  cover      share of the cell that is subject
  white_hot  share of the cell that is subject and near white (every channel above 0.90)
  colour     share of the cell that is subject, bright and strongly coloured (HSV S above 0.5 and V above 0.5): a
             body that is still a colour
  tint       as colour with S above 0.2: pale palettes (ice blue, lilac) show here and not in colour
  ink        share of the cell that is subject and near black (V below 0.15): cut-out shapes, deep shadow, or a
             caption left in the cell.  Dark partners over a lit floor are NOT that dark: read darker for them
  lighter    share of the cell that is subject and at least 0.12 brighter than the row's backdrop
  darker     share of the cell that is subject and at least 0.12 darker than the row's backdrop: dark partners,
             smoke, navy and ink layers, and also figures and their shadows
  contrast   mean local contrast at a 3-pixel scale inside the subject, percent: needles and sparks raise it, soft
             masses lower it, and hard cut-out edges raise it too, so read it next to the picture
  hue        middle hue of the coloured subject pixels, degrees (0 red, 120 green, 240 blue, 300 magenta)

Flags compare ours with the reference cell of the same pair; they point at the picture, they do not replace it.

--normalise (without it nothing changes): for a subject that is smaller than the reference by its use.  At the same
framing such a subject flags SMALL and PALE OR SMALL whatever its colour does, because every share is a share of the
cell.  With the switch each subject is cut to its own bounding box first: the box around its main body (grown from
the densest spot of the pixels that differ from the row's backdrop by more than 0.20, through everything that hangs
together with it, plus a tenth of the box as margin).  Both boxes are brought to the same number of pixels (the
larger one is scaled down to the smaller one, at most 64,000 pixels, so the 3-pixel contrast means the same on
both), and every row is a share of that box.  The size goes into a row of its own, box = share of the cell that the
subject's box takes, and into a "size" note.  The flags change with it: PALE OR SMALL becomes PALE (the size is out
of the number) and SMALL becomes SPARSE (the subject fills less of its own box: thin shapes or loose parts where
the reference is a mass).  The board shows the two boxes as they were measured: look at them first.  A prop or a
figure that touches the effect is inside the box; loose sparks far from the body and a faint halo wider than the
margin are outside.  A box of fewer than 1,600 pixels gets a "few pixels" note: those numbers are rough.
"""
import argparse
import colorsys
import json
import sys
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw

AW = 320
LUMA = np.array([0.2126, 0.7152, 0.0722], dtype=np.float32)


def load(spec):
    path, _, rect = spec.partition("@")
    im = Image.open(path).convert("RGB")
    if rect:
        r = [float(x) for x in rect.split(",")]
        if len(r) != 4 or not (0 <= r[0] < r[2] <= 1 and 0 <= r[1] < r[3] <= 1):
            raise SystemExit(f"bad rectangle: {spec}")
        w, h = im.size
        im = im.crop((int(round(r[0] * w)), int(round(r[1] * h)), int(round(r[2] * w)), int(round(r[3] * h))))
    return im


def box(a, r):
    k = 2 * r + 1
    p = np.pad(a, [(r, r), (r, r)], mode="edge")
    c = np.cumsum(np.cumsum(p, axis=0), axis=1)
    c = np.pad(c, [(1, 0), (1, 0)])
    h, w = a.shape
    return (c[k:k + h, k:k + w] - c[0:h, k:k + w] - c[k:k + h, 0:w] + c[0:h, 0:w]) / (k * k)


def measure(im):
    ah = max(2, int(round(AW * im.height / im.width)))
    a = np.asarray(im.resize((AW, ah), Image.LANCZOS), dtype=np.float32) / 255.0
    # backdrop guess: the middle colour of each row (sky and floor run across the picture on a stage shot).
    # Whatever differs from it is "subject": the effect, the figures and their shadows.
    back = np.median(a, axis=1, keepdims=True)
    return rows_of(a, back)


def rows_of(a, back):
    """The rows for picture a (h, w, 3) against the backdrop colour of each of its pixel rows (h, 1, 3)."""
    v = a.max(axis=-1)
    mn = a.min(axis=-1)
    s = np.where(v > 1e-4, (v - mn) / np.maximum(v, 1e-4), 0.0)
    y = a @ LUMA
    subj = np.abs(a - back).max(axis=-1) > 0.10
    col = (s > 0.5) & (v > 0.5) & subj
    tint = (s > 0.2) & (v > 0.5) & subj
    dy = y - (back @ LUMA)
    fine = np.abs(y - box(y, 3))
    res = {
        "cover": float(subj.mean()),
        "white_hot": float(((mn > 0.90) & subj).mean()),
        "colour": float(col.mean()),
        "tint": float(tint.mean()),
        "ink": float(((v < 0.15) & subj).mean()),
        "lighter": float(((dy > 0.12) & subj).mean()),
        "darker": float(((dy < -0.12) & subj).mean()),
        "contrast": float(fine[subj].mean() * 100) if subj.any() else 0.0,
        "hue": None,
    }
    hue_px = col if col.sum() >= 20 else tint
    if hue_px.sum() >= 20:
        px = a[hue_px]
        hues = np.array([colorsys.rgb_to_hsv(*p)[0] for p in px[:: max(1, len(px) // 4000)]]) * 2 * np.pi
        res["hue"] = float(np.degrees(np.arctan2(np.sin(hues).mean(), np.cos(hues).mean())) % 360)
    return res


NORM_AREA = AW * 200  # --normalise: a subject's own box is measured on at most this many pixels


def own_box(d, margin=0.10):
    """Box x0, y0, x1, y1 (pixels, end not included) around the main body of the subject.  d: how far each pixel is
    from its row's backdrop.  The body is grown from the densest spot of the strong pixels (d above 0.20; the
    subject threshold 0.10 also catches floor texture and sheen) through everything that hangs together with it
    (strong pixels closer than about a twentieth of the picture's width); floor sheen, a second figure or loose
    sparks further away stay outside.  A tenth of the box is added as margin for the soft edge.  None when there
    is next to no subject."""
    strong = d > 0.20
    if int(strong.sum()) < 12:
        strong = d > 0.10
    if int(strong.sum()) < 12:
        return None
    dens = box(strong.astype(np.float32), max(3, d.shape[1] // 40))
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
    h, w = d.shape
    return max(0, x0 - m), max(0, y0 - m), min(w, x1 + 1 + m), min(h, y1 + 1 + m)


def find_box(im):
    """--normalise, step 1: the cell at the usual 320-pixel width, its backdrop rows and the subject's own box."""
    ah = max(2, int(round(AW * im.height / im.width)))
    a = np.asarray(im.resize((AW, ah), Image.LANCZOS), dtype=np.float32) / 255.0
    back = np.median(a, axis=1, keepdims=True)
    d = np.abs(a - back).max(axis=-1)
    box = own_box(d)
    found = box is not None
    if not found:
        box = (0, 0, AW, ah)
    sx, sy = im.width / AW, im.height / ah
    src = (int(round(box[0] * sx)), int(round(box[1] * sy)), max(int(round(box[2] * sx)), int(round(box[0] * sx)) + 2),
           max(int(round(box[3] * sy)), int(round(box[1] * sy)) + 2))
    return {"box": box, "found": found, "back": back, "shape": (ah, AW), "src": src,
            "src_area": (src[2] - src[0]) * (src[3] - src[1]),
            "weak": found and int((d > 0.20).sum()) < 12, "share": float((d > 0.10).mean())}


def measure_box(im, fb, area):
    """--normalise, step 2: the rows inside the subject's own box, the box scaled to `area` pixels (never enlarged)."""
    x0, y0, x1, y1 = fb["box"]
    crop = im.crop(fb["src"])
    k = min(1.0, (area / max(fb["src_area"], 1)) ** 0.5)
    w2, h2 = max(4, int(round(crop.width * k))), max(4, int(round(crop.height * k)))
    a = np.asarray(crop.resize((w2, h2), Image.LANCZOS), dtype=np.float32) / 255.0
    rows_back = fb["back"][y0:y1, 0, :]
    yy = (np.arange(h2) + 0.5) / h2 * (y1 - y0) - 0.5
    back = np.stack([np.interp(yy, np.arange(y1 - y0), rows_back[:, c]) for c in range(3)], axis=-1)
    res = rows_of(a, back[:, None, :].astype(np.float32))
    ah, aw = fb["shape"]
    res["box"] = float((x1 - x0) * (y1 - y0) / (aw * ah))
    return res, crop, (w2, h2)


ROWS = [("cover", "{:.0%}"), ("white_hot", "{:.1%}"), ("colour", "{:.1%}"), ("tint", "{:.1%}"), ("ink", "{:.1%}"),
        ("lighter", "{:.0%}"), ("darker", "{:.0%}"), ("contrast", "{:.2f}"), ("hue", "{:.0f}")]
ROWS_NORM = ROWS + [("box", "{:.1%}")]  # --normalise: the size, apart from the look


def fmt(v, f):
    return "n/a" if v is None else f.format(v)


def flags(o, r, flash=False, own=False):
    """Returns (flags, notes).  Notes are printed but are not flags.  own: the numbers are shares of each subject's
    own box (--normalise), so size is not in them."""
    out, notes = [], []
    if o["white_hot"] > 0.005 and o["white_hot"] > 3 * r["white_hot"] + 0.002:
        msg = f"near-white area {o['white_hot']:.1%} against {r['white_hot']:.1%}"
        if flash:
            notes.append(f"flash cell: {msg}; white is expected here, check in the slow sheet that it lasts 2-3 frames.")
        else:
            out.append(f"WHITE-OUT: {msg}.")
    if o["ink"] > 0.01 and o["ink"] > 2 * r["ink"] + 0.005:
        out.append(f"INK SHAPES: near-black area {o['ink']:.1%} against {r['ink']:.1%} (cut-outs, or a caption left in the cell: look).")
    if r["colour"] > 0.01 and o["colour"] < 0.5 * r["colour"]:
        if o["tint"] >= 0.5 * r["tint"]:
            notes.append(f"paler palette: strong colour {o['colour']:.1%} against {r['colour']:.1%}, but pale colour "
                         f"{o['tint']:.1%} against {r['tint']:.1%}: a palette difference, not a wash-out by itself.")
        elif own:
            out.append(f"PALE: bright coloured area {o['colour']:.1%} of its own box against {r['colour']:.1%} "
                       f"(pale colour {o['tint']:.1%} against {r['tint']:.1%}); the size is not in this number.")
        else:
            out.append(f"PALE OR SMALL: bright coloured area {o['colour']:.1%} against {r['colour']:.1%} "
                       f"(pale colour {o['tint']:.1%} against {r['tint']:.1%}).")
    if r["darker"] > 0.02 and o["darker"] < 0.4 * r["darker"]:
        out.append(f"NO DARK: darker-than-backdrop area {o['darker']:.0%} against {r['darker']:.0%} "
                   f"(the reference grounds its light with dark partners, smoke or debris: look).")
    if own:
        if r["cover"] > 0.02 and o["cover"] < 0.5 * r["cover"]:
            out.append(f"SPARSE: the subject fills {o['cover']:.0%} of its own box against {r['cover']:.0%} "
                       f"(thin shapes or loose parts where the reference is a mass: look).")
    elif r["cover"] > 0.02 and o["cover"] < 0.5 * r["cover"]:
        out.append(f"SMALL: the subject fills {o['cover']:.0%} of the cell against {r['cover']:.0%} (same framing?).")
    if r["contrast"] > 0 and o["contrast"] < 0.6 * r["contrast"]:
        out.append(f"SOFT: local contrast {o['contrast']:.2f} against {r['contrast']:.2f} (a mass where the reference has needles?).")
    if r["contrast"] > 0 and o["contrast"] > 1.6 * r["contrast"]:
        out.append(f"BUSY OR HARD: local contrast {o['contrast']:.2f} against {r['contrast']:.2f} (hard edges, or more fine detail: look).")
    return out, notes


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--pair", action="append", required=True)
    ap.add_argument("--ours-name", default="ours")
    ap.add_argument("--ref-name", default="reference")
    ap.add_argument("--out")
    ap.add_argument("--normalise", action="store_true",
                    help="cut each subject to its own bounding box and measure both at the same pixel count: "
                         "tells pale from small when ours is smaller by its use")
    a = ap.parse_args()

    rows = []
    for spec in a.pair:
        parts = spec.split("|")
        if len(parts) != 3:
            raise SystemExit(f"a pair is label|ours|reference, got: {spec}")
        label, so, sr = parts
        io_, ir = load(so), load(sr)
        if a.normalise:
            fo, fr_ = find_box(io_), find_box(ir)
            area = min(fo["src_area"], fr_["src_area"], NORM_AREA)
            (mo, co, po), (mr, cr, pr) = measure_box(io_, fo, area), measure_box(ir, fr_, area)
            fl, notes = flags(mo, mr, flash=label.lower().startswith("flash:"), own=True)
            notes.insert(0, f"size: the box of ours takes {mo['box']:.1%} of its cell, the reference's {mr['box']:.1%} "
                            f"({mo['box'] / max(mr['box'], 1e-9):.2f} times the area): a size finding, write the "
                            f"physical sizes beside it. Both measured on {po[0]}x{po[1]} and {pr[0]}x{pr[1]} pixels.")
            for who, f_ in (("ours", fo), ("the reference", fr_)):
                if not f_["found"]:
                    notes.append(f"no subject found in the cell of {who}: the whole cell was measured.")
                if f_["weak"]:
                    notes.append(f"weak subject in the cell of {who}: nothing differs from the backdrop by more than "
                                 f"0.20, the box sits on the faint part. Look at it on the board.")
                if f_["share"] > 0.5:
                    notes.append(f"the subject of {who} fills {f_['share']:.0%} of its cell: the backdrop guess can "
                                 f"take the subject for the backdrop there and the box can sit on a patch of it. "
                                 f"Look at the box; --normalise is for a subject with backdrop around it.")
            if area < 1600:
                notes.append(f"few pixels: the smaller box holds {area} pixels of its picture; these numbers are "
                             f"rough. Cut the cell from a larger frame or film closer.")
            rows.append({"label": label, "ours": mo, "ref": mr, "flags": fl, "notes": notes, "images": (co, cr),
                         "boxes": {"ours": [fo["box"][0] / fo["shape"][1], fo["box"][1] / fo["shape"][0],
                                            fo["box"][2] / fo["shape"][1], fo["box"][3] / fo["shape"][0]],
                                   "ref": [fr_["box"][0] / fr_["shape"][1], fr_["box"][1] / fr_["shape"][0],
                                           fr_["box"][2] / fr_["shape"][1], fr_["box"][3] / fr_["shape"][0]]},
                         "box_px": {"ours": list(po), "ref": list(pr)}})
            continue
        mo, mr = measure(io_), measure(ir)
        fl, notes = flags(mo, mr, flash=label.lower().startswith("flash:"))
        rows.append({"label": label, "ours": mo, "ref": mr, "flags": fl, "notes": notes, "images": (io_, ir)})

    if a.normalise:
        print("still metrics, NORMALISED (each subject in its own box, both at the same pixel count; two recordings, "
              "no bare frame: provisional, backdrop guessed per row)")
    else:
        print("still metrics (two recordings, no bare frame: provisional, backdrop guessed per row)")
    table = ROWS_NORM if a.normalise else ROWS
    for row in rows:
        print(f"[{row['label']}]  {'':10s} {a.ours_name[:16]:>16s} {a.ref_name[:16]:>16s}")
        for k, f in table:
            print(f"  {k:10s} {fmt(row['ours'][k], f):>16s} {fmt(row['ref'][k], f):>16s}")
        for n in row["flags"]:
            print("  ! " + n)
        for n in row["notes"]:
            print("  note: " + n)
        if not row["flags"]:
            print("  (no flag)")

    if a.out:
        th, text_w, pad = 200, 300, 8
        tiles = []
        for row in rows:
            tiles.append([im.resize((max(1, int(im.width * th / im.height)), th), Image.LANCZOS) for im in row["images"]])
        tw = max(im.width for r in tiles for im in r)
        row_h = max(th, 18 * len(table)) + 24 + 18 * 2
        W = pad * 4 + tw * 2 + text_w
        H = 40 + row_h * len(rows)
        board = Image.new("RGB", (W, H), (16, 16, 18))
        dr = ImageDraw.Draw(board)
        dr.text((pad, 6), f"still metrics | left {a.ours_name} | right {a.ref_name} | two recordings, provisional"
                + (" | NORMALISED: each subject in its own box, same pixel count" if a.normalise else ""), fill=(235, 235, 235))
        for i, row in enumerate(rows):
            y0 = 30 + i * row_h
            dr.text((pad, y0), row["label"], fill=(255, 255, 255))
            for ci, im in enumerate(tiles[i]):
                board.paste(im, (pad + ci * (tw + pad), y0 + 16))
            x = pad * 3 + tw * 2
            for li, (k, f) in enumerate(table):
                dr.text((x, y0 + 16 + li * 18), f"{k:10s} {fmt(row['ours'][k], f):>8s} {fmt(row['ref'][k], f):>8s}", fill=(215, 215, 215))
            yy = y0 + 16 + th + 2
            for n in (row["flags"] or ["no flag"])[:2]:
                dr.text((pad, yy), ("! " if row["flags"] else "") + n, fill=(255, 190, 90) if row["flags"] else (140, 220, 140))
                yy += 18
        out = Path(a.out)
        out.parent.mkdir(parents=True, exist_ok=True)
        board.save(out, quality=90)
        doc = {
            "names": {"ours": a.ours_name, "ref": a.ref_name},
            "pairs": [{"label": r["label"], "ours": r["ours"], "ref": r["ref"], "flags": r["flags"],
                       "notes": r["notes"]} for r in rows],
        }
        if a.normalise:
            doc["normalise"] = True
            for d, r in zip(doc["pairs"], rows):
                d["boxes"], d["box_px"] = r["boxes"], r["box_px"]
        out.with_suffix(".json").write_text(json.dumps(doc, indent=1), encoding="utf-8")
        print("board:", out)


if __name__ == "__main__":
    sys.exit(main())
