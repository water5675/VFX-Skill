"""Compose preview tiles (rendered by make_meshes.py --render) into contact sheets.

System Python (Pillow):
  python sheets.py --tiles <TILES_DIR> [--meshes ..\\..\\assets\\meshes]
Writes <meshes>/_sheets/meshes_01.jpg, meshes_02.jpg, ... and katana_01.jpg.
"""
import argparse
import json
import os
from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
DEFAULT_MESHES = os.path.normpath(os.path.join(HERE, "..", "..", "assets", "meshes"))
BG = (26, 27, 31)
FG = (230, 230, 235)
DIM = (150, 152, 160)


def font(size):
    for f in ("segoeui.ttf", "arial.ttf", "DejaVuSans.ttf"):
        try:
            return ImageFont.truetype(f, size)
        except OSError:
            pass
    return ImageFont.load_default()


def legend(tiles, width):
    img = Image.new("RGB", (width, 120), BG)
    d = ImageDraw.Draw(img)
    p = os.path.join(tiles, "_uvflow.png")
    if os.path.exists(p):
        sw = Image.open(p).convert("RGB").resize((100, 100))
        img.paste(sw, (10, 10))
    f = font(16)
    d.text((125, 12), "UV flow texture: hue red -> yellow -> green -> blue -> magenta = U 0 -> 1 (white chevrons point +U)", fill=FG, font=f)
    d.text((125, 38), "brightness dark -> bright = V 0 -> 1;  grid lines every 1/8 U and 1/4 V", fill=FG, font=f)
    d.text((125, 64), "Left tile: 3/4 view from front-right-above (Blender +X, -Y, +Z).  Right tile: top view (looking down -Z, +Y up).", fill=DIM, font=f)
    d.text((125, 88), "Blender +Z becomes Roblox +Y after import; Blender +Y becomes Roblox -Z.", fill=DIM, font=f)
    return img


def mesh_sheets(names, man, tiles, out_dir, per_sheet=9, cols=3, tile=300):
    cell_w, cell_h, head = tile * 2 + 20, tile + 40, 36
    paths = []
    for s in range(0, len(names), per_sheet):
        chunk = names[s:s + per_sheet]
        rows = (len(chunk) + cols - 1) // cols
        W = cols * cell_w + 20
        leg = legend(tiles, W)
        H = rows * cell_h + 20 + leg.height
        sheet = Image.new("RGB", (W, H), BG)
        d = ImageDraw.Draw(sheet)
        f, fs = font(19), font(14)
        for i, n in enumerate(chunk):
            x, y = 10 + (i % cols) * cell_w, 10 + (i // cols) * cell_h
            e = man["meshes"].get(n, {})
            d.text((x + 6, y + 2), n, fill=FG, font=f)
            sz = e.get("bbox_blender", {}).get("size", [])
            d.text((x + 260, y + 6), f"{e.get('tris', '?')} tris  {e.get('shading', '')[:6]}  size {sz}", fill=DIM, font=fs)
            for j, v in enumerate(("34", "top")):
                p = os.path.join(tiles, f"{n}_{v}.png")
                if os.path.exists(p):
                    sheet.paste(Image.open(p).convert("RGB").resize((tile, tile)), (x + j * (tile + 10), y + head - 8))
        sheet.paste(leg, (0, H - leg.height))
        path = os.path.join(out_dir, f"meshes_{s // per_sheet + 1:02d}.jpg")
        sheet.save(path, quality=90)
        paths.append(path)
    return paths


def views_sheets(names, man, tiles, out_dir, per_sheet=4, tile=300):
    """Four views per mesh (3/4, top, side, front) for the meshes the generator flags with views4."""
    views = [("34", "3/4 (from +X, -Y, +Z)"), ("top", "top (down -Z, +Y up)"),
             ("side", "side (camera on +X, +Y = front to the right)"), ("front", "front (camera on +Y, looking back)")]
    paths = []
    for s in range(0, len(names), per_sheet):
        chunk = names[s:s + per_sheet]
        W = len(views) * (tile + 10) + 10
        row_h = tile + 62
        leg = legend(tiles, W)
        H = len(chunk) * row_h + 10 + leg.height
        sheet = Image.new("RGB", (W, H), BG)
        d = ImageDraw.Draw(sheet)
        f, fs = font(19), font(14)
        for i, n in enumerate(chunk):
            y = 10 + i * row_h
            e = man["meshes"].get(n, {})
            sz = e.get("bbox_blender", {}).get("size", [])
            d.text((16, y), n, fill=FG, font=f)
            d.text((270, y + 4), f"{e.get('tris', '?')} tris  {e.get('shading', '')}  size {sz}", fill=DIM, font=fs)
            for j, (v, label) in enumerate(views):
                x = 10 + j * (tile + 10)
                p = os.path.join(tiles, f"{n}_{v}.png")
                if os.path.exists(p):
                    sheet.paste(Image.open(p).convert("RGB").resize((tile, tile)), (x, y + 28))
                d.text((x + 4, y + 30 + tile), label, fill=DIM, font=fs)
        sheet.paste(leg, (0, H - leg.height))
        path = os.path.join(out_dir, f"meshes_views_{s // per_sheet + 1:02d}.jpg")
        sheet.save(path, quality=90)
        paths.append(path)
    return paths


def katana_sheet(man, tiles, out_dir):
    e = man["meshes"].get("katana")
    if not e:
        return None
    parts = [("side (from +X, spine up, edge down)", "side"), ("spine view (from +Y)", "spine"), ("3/4 view", "34")]
    imgs = [(t, Image.open(os.path.join(tiles, f"katana_{v}.png")).convert("RGB")) for t, v in parts]
    far = Image.open(os.path.join(tiles, "katana_far.png")).convert("RGB")
    W = max(i.width for _, i in imgs) + 20
    H = sum(i.height + 40 for _, i in imgs) + far.height * 3 + 90
    sheet = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(sheet)
    f = font(20)
    y = 10
    d.text((10, y), f"katana  {e['tris']} tris  size {e['bbox_blender']['size']}  (vertex colours)", fill=FG, font=f)
    y += 32
    for t, im in imgs:
        d.text((10, y), t, fill=DIM, font=font(16))
        sheet.paste(im, (10, y + 22))
        y += im.height + 40
    d.text((10, y), "far read: 190 px wide render (as seen from ~30 units), shown 1:1 and 3x nearest", fill=DIM, font=font(16))
    sheet.paste(far, (10, y + 26))
    sheet.paste(far.resize((far.width * 3, far.height * 3), Image.NEAREST), (240, y + 26))
    path = os.path.join(out_dir, "katana_01.jpg")
    sheet.save(path, quality=90)
    return path


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--tiles", required=True)
    ap.add_argument("--meshes", default=DEFAULT_MESHES)
    a = ap.parse_args()
    man = json.load(open(os.path.join(a.meshes, "manifest.json"), encoding="utf-8"))
    out = os.path.join(a.meshes, "_sheets")
    os.makedirs(out, exist_ok=True)
    names = [n for n in man.get("order", man["meshes"]) if n in man["meshes"] and man["meshes"][n].get("kind") == "vfx"]
    four = [n for n in names if man["meshes"][n].get("views4")]
    kat = katana_sheet(man, a.tiles, out) if os.path.exists(os.path.join(a.tiles, "katana_side.png")) else None
    for p in mesh_sheets(names, man, a.tiles, out) + views_sheets(four, man, a.tiles, out) + [kat]:
        if p:
            print("[sheets]", p)


if __name__ == "__main__":
    main()
