# Community texture packs (community_2026-12)

Three community VFX texture packs that the client downloaded on 2026-12-07: single sprites, flipbook sheets and
beam/trail strips. Their origin and licence are unknown. This page says where they are, what each folder is good
for, how to make them work in Roblox, how to upload them, which 22 are already uploaded, and which files not to ship.

A fourth pack, Luos's noise textures, has a known licence and its own rules: see "Luos noise pack" near the end.
A fifth, Kenney's Particle Pack (80 sprites), is CC0 and ships inside this package: see "Particle pack (Kenney,
CC0)" near the end.

They are an extra source of textures beside the reference catalogue (`references/reference-textures.md`,
`SKILL.md` step 8). They do not replace it. They were added for higher-quality flipbooks and first used in the Black
Flash cutscene, round 11. When a layer uses one, write its id, the words **community pack texture** and its source
path in the layer table.

## Where they live

- `assets/texture_packs/community_2026-12/`
  - `pack1/1_Normal/...`: 942 single sprites in 35 folders.
  - `pack2/2_Flipbooks/...`: 799 flipbook sheets in 30 folders.
  - `pack3/3_BeamsTrails/...`: 194 beam and trail strips in 10 folders.
  - 1,935 images in all (1,920 PNG, 15 JPG), about 459 MB. Images only: the packs' one text file was left out.
    The folder names and file names are the packs' own, typos included.
- `assets/texture_packs/community_2026-12/_sheets/`: one contact sheet per folder that holds images, 79 sheets.
  - Name: `<pack>__<folder path below the pack, with / as _>.jpg`, for example
    `pack2__2_Flipbooks_Fire_p1.jpg`. Folders with more than 120 images are split into `_p1` and `_p2`.
  - Tiles are 150 px, 12 per row, on dark grey. Tile label, first line: index, pixel size, grid guess, `RGB` when
    the file has no alpha, and `runs X` or `runs Y` on strips. Second line: the file name without its date stamp.
  - Next to each sheet, `<sheet>.txt` lists every tile: index, full file name, size, image mode, alpha yes/NO,
    coverage, grid guess, notes (`alt-grid`, `over 1024`, `no alpha`, `runs`). Search these to find a file.
- Many file names start with a date stamp such as `2023-10-03_17-40-40 `. It is part of the file name.
- 15 groups of files are exact copies of each other (16 extra copies), for example `39.png` and `re39.png` in
  pack1 Shockwaves and Rings.

### The grid guess

- Grid tags (`2x2`, `4x4`, `8x8`): the largest n of 8, 4 and 2 whose cell borders are all near-empty on a square
  image, with content in at least two cells. `1` means no 2, 4 or 8 grid fits.
- In pack2, an image that fits no 2, 4 or 8 grid gets a second guess over other layouts. It shows as `~4x3` on the
  sheet and `alt-grid 4x3` in the index.
- It is a guess. Frames that cross their cell borders, or a white background, make it say `1`. Look at the sheet
  before you trust it. The list in "Layouts that are not a Roblox flipbook" below was checked by eye.
- In pack1, a few singles get `2x2` or `4x4`. Some are real sheets (pack1 `Misc/Aura/2.png` holds four aura licks).

## Folder map

`Layout` is counted from the sheet indexes. "without alpha" = RGB on a black (rarely white) background.

| Folder (`pack1/...`) | Images | Sheet (`_sheets/`) | Layout | Good for |
|---|---:|---|---|---|
| 1_Normal/Cracks | 24 | `pack1__1_Normal_Cracks.jpg` | singles; 1 without alpha; 2 over 1024 px | Ground cracks, craters, radial crack stars, cracked earth: decals under slams and landings. |
| 1_Normal/Elements/Fire | 14 | `pack1__1_Normal_Elements_Fire.jpg` | singles; 2 without alpha; 1 over 1024 px | Mixed fire singles: wisps, aura puffs, a coloured toon flame, two flaming rings (Png_1, Png_2). Not one set. |
| 1_Normal/Elements/Fire/Inverted | 5 | `pack1__1_Normal_Elements_Fire_Inverted.jpg` | singles | Dark-filled flame tongues and spikes with a white rim: ink-style dark fire. |
| 1_Normal/Elements/Lightning | 3 | `pack1__1_Normal_Elements_Lightning.jpg` | singles; 1 without alpha | Three single bolts. |
| 1_Normal/Elements/Smoke | 44 | `pack1__1_Normal_Elements_Smoke.jpg` | singles; 3 without alpha | Soft single smoke and dust puffs (smoke_01 to 06, the 800 px clumps 51 to 54), wisps and curls: the best singles for dust. |
| 1_Normal/Elements/Water | 4 | `pack1__1_Normal_Elements_Water.jpg` | singles | Misfiled: a bubble sphere, dirt specks (dirt_03: flying dirt), two fire-noise puffs. |
| 1_Normal/Flares | 38 | `pack1__1_Normal_Flares.jpg` | singles; 2 without alpha; 3 over 1024 px | Star flares and glints with soft cores (the flare 1 to 28 set): hit glints, sparkles, core flashes. |
| 1_Normal/Impact | 69 | `pack1__1_Normal_Impact.jpg` | singles (2 look like a 2x2 or 4x4 sheet); 6 without alpha; 1 over 1024 px | Impact stars, radial bursts, spiky toon blasts (Blast1, 8216160845), a few spiked rings: hit flashes and impact cores. |
| 1_Normal/Misc | 25 | `pack1__1_Normal_Misc.jpg` | singles (1 looks like a 2x2 or 4x4 sheet); 9 without alpha; 4 over 1024 px | Grab bag, mostly not VFX: noise and space tiles, koi, hex pattern, teeth, shuriken, a kanji, a Roblox screenshot. |
| 1_Normal/Misc/Aura | 3 | `pack1__1_Normal_Misc_Aura.jpg` | singles (1 looks like a 2x2 or 4x4 sheet) | Aura licks (2.png holds four on a 2x2): a flickering aura shell. |
| 1_Normal/Misc/Bubbles | 4 | `pack1__1_Normal_Misc_Bubbles.jpg` | singles | Bubble and dark-orb sprites. |
| 1_Normal/Misc/Demon Slayer AHH | 2 | `pack1__1_Normal_Misc_Demon Slayer AHH.jpg` | singles | A furry spiked ring and a snowflake. Named after a show: do not ship. |
| 1_Normal/Misc/Genshin | 8 | `pack1__1_Normal_Misc_Genshin.jpg` | singles; 2 without alpha; 1 over 1024 px | Genshin Impact element emblems and shapes. Do not ship. |
| 1_Normal/Misc/Ground | 10 | `pack1__1_Normal_Misc_Ground.jpg` | singles; 1 without alpha | Ground light cones, light pillars, floor glows, a lined band. |
| 1_Normal/Misc/Halftone | 2 | `pack1__1_Normal_Misc_Halftone.jpg` | singles | Halftone dot discs (comic shading). |
| 1_Normal/Misc/Impact Frames | 2 | `pack1__1_Normal_Misc_Impact Frames.jpg` | singles; 2 without alpha | Wide RGB speed-line bursts: full-screen impact frames. |
| 1_Normal/Misc/Money | 5 | `pack1__1_Normal_Misc_Money.jpg` | singles | Coin piles and a dollar bill. |
| 1_Normal/Misc/Muzzle | 1 | `pack1__1_Normal_Misc_Muzzle.jpg` | singles | One muzzle-flash streak. |
| 1_Normal/Misc/Shields | 4 | `pack1__1_Normal_Misc_Shields.jpg` | singles | Shield icons and outlines. |
| 1_Normal/Misc/Snowflakes | 15 | `pack1__1_Normal_Misc_Snowflakes.jpg` | singles; 1 over 1024 px | Snowflakes and ice stars. |
| 1_Normal/Misc/Space | 8 | `pack1__1_Normal_Misc_Space.jpg` | singles | Nebula puffs, a galaxy, void swirls. |
| 1_Normal/Misc/Splats | 4 | `pack1__1_Normal_Misc_Splats.jpg` | singles | Splatter, blood, dirt and water splats: ground-hit decals. |
| 1_Normal/Misc/Text | 2 | `pack1__1_Normal_Misc_Text.jpg` | singles; 1 over 1024 px | Text ('???%', 'Z'). Not VFX. |
| 1_Normal/Misc/Text/Kanji | 16 | `pack1__1_Normal_Misc_Text_Kanji.jpg` | singles; 2 over 1024 px | Kanji and katakana sound effects (Sekiro skill names, 'dododo'). Do not ship. |
| 1_Normal/Rock | 3 | `pack1__1_Normal_Rock.jpg` | singles | Three rock sprites. |
| 1_Normal/Rocks | 1 | `pack1__1_Normal_Rocks.jpg` | singles | One rock chip. |
| 1_Normal/Shards | 52 | `pack1__1_Normal_Shards.jpg` | singles (1 looks like a 2x2 or 4x4 sheet); 2 without alpha; 3 over 1024 px | Lens-shaped shards, streaks, spikes, speed lines, a muzzle flash: sparks, debris streaks, stab flashes. |
| 1_Normal/Shockwaves and Rings | 165 | `pack1__1_Normal_Shockwaves and Rings_p1.jpg`<br>`pack1__1_Normal_Shockwaves and Rings_p2.jpg` | singles (2 look like a 2x2 or 4x4 sheet); 24 without alpha; 3 over 1024 px | The biggest single set: clean, soft, streaked, spiky, broken and brush rings, ring bursts: shockwaves and air rings. |
| 1_Normal/Sigils | 102 | `pack1__1_Normal_Sigils.jpg` | singles (4 look like a 2x2 or 4x4 sheet); 13 without alpha; 22 over 1024 px | Magic circles, runes, pentagrams, tech HUD rings, crosshairs: ground sigils, summon circles, lock-ons. |
| 1_Normal/Slashes or Crescents IDK | 163 | `pack1__1_Normal_Slashes or Crescents IDK_p1.jpg`<br>`pack1__1_Normal_Slashes or Crescents IDK_p2.jpg` | singles (1 looks like a 2x2 or 4x4 sheet); 2 without alpha; 4 over 1024 px | Crescent slash arcs: clean white, brushed, ink-black, coloured, fire (sun_slash): slash cards. |
| 1_Normal/Specs or Wisps | 33 | `pack1__1_Normal_Specs or Wisps.jpg` | singles; 2 without alpha | Small shapes: specks, wisps, blobs, squares, a hexagon, toon fire blobs. |
| 1_Normal/Specs or Wisps/Dots | 25 | `pack1__1_Normal_Specs or Wisps_Dots.jpg` | singles; 1 without alpha; 1 over 1024 px | Soft dots, glow balls, dot clusters: motes, sparkles, bokeh. |
| 1_Normal/Specs or Wisps/Fire | 17 | `pack1__1_Normal_Specs or Wisps_Fire.jpg` | singles; 1 without alpha | Toon fire specks and embers, some coloured. |
| 1_Normal/Stars | 31 | `pack1__1_Normal_Stars.jpg` | singles (1 looks like a 2x2 or 4x4 sheet); 6 without alpha; 2 over 1024 px | Four-point and star sparkles (thin, soft, toon, ink-edged), one 4x4 star-spec sheet. |
| 1_Normal/Swirls | 38 | `pack1__1_Normal_Swirls.jpg` | singles; 7 without alpha | Spirals, vortices, swirl strokes: portals, charge-up swirls, wind curls. |

| Folder (`pack2/...`) | Images | Sheet (`_sheets/`) | Layout | Good for |
|---|---:|---|---|---|
| 2_Flipbooks/Cracks | 2 | `pack2__2_Flipbooks_Cracks.jpg` | 4x4 2 | Crack-spread flipbooks: ground cracks growing. |
| 2_Flipbooks/Fire | 130 | `pack2__2_Flipbooks_Fire_p1.jpg`<br>`pack2__2_Flipbooks_Fire_p2.jpg` | 4x4 113, 8x8 12, 2x2 1, no 2/4/8 grid 4; 6 without alpha; 6 over 1024 px | The best toon fire set: tall flame columns, tongues, bursts, rising wisps, fire specs, a few orange or red. Arm and body auras, torches, fire hits. |
| 2_Flipbooks/Fire/Inverted | 18 | `pack2__2_Flipbooks_Fire_Inverted.jpg` | 4x4 15, 2x2 2, no 2/4/8 grid 1; 1 without alpha | Dark-filled flames with a white rim and outline-only flames: black-flame and ink auras, dark partners. |
| 2_Flipbooks/Flares | 1 | `pack2__2_Flipbooks_Flares.jpg` | 4x4 1 | One star-flare flipbook. |
| 2_Flipbooks/Ground | 3 | `pack2__2_Flipbooks_Ground.jpg` | 4x4 2, 8x8 1 | Ground bursts: 8x8 dust spray, 4x4 white splash, 4x4 crack ring. |
| 2_Flipbooks/Impact | 60 | `pack2__2_Flipbooks_Impact.jpg` | 4x4 35, 2x2 19, no 2/4/8 grid 6; 4 without alpha; 5 over 1024 px | Star flashes, spiky bursts, ring bursts, ground-spike eruptions (DetailedImpact), debris rays: hits and big impacts. |
| 2_Flipbooks/Lightning | 73 | `pack2__2_Flipbooks_Lightning.jpg` | 4x4 58, 8x8 2, 2x2 12, no 2/4/8 grid 1; 4 without alpha; 3 over 1024 px | Crawling arcs, vertical bolts, ring arcs, zig-zag lines. |
| 2_Flipbooks/Misc | 30 | `pack2__2_Flipbooks_Misc.jpg` | 4x4 24, 8x8 2, 2x2 2, no 2/4/8 grid 2; 2 without alpha; 11 over 1024 px | Mixed: mach rings (mach1, machintoon), aura spikes (OriginalAura2x2), energy blobs, snowflakes, portals; also a photo of a man and character art (do not use). |
| 2_Flipbooks/Misc/Butterflies | 2 | `pack2__2_Flipbooks_Misc_Butterflies.jpg` | 4x4 1, 2x2 1 | Butterfly flipbooks. |
| 2_Flipbooks/Misc/Distortion | 2 | `pack2__2_Flipbooks_Misc_Distortion.jpg` | 4x4 2 | Flash-step speed streaks: dashes and teleports. |
| 2_Flipbooks/Misc/Looks like something Ize would make | 21 | `pack2__2_Flipbooks_Misc_Looks like something Ize would make.jpg` | 4x4 12, 8x8 9; 3 over 1024 px | Orbs, energy balls, ball fx, a blue flame aura (DBZAura); mixed quality, some named after shows. |
| 2_Flipbooks/Misc/Money | 1 | `pack2__2_Flipbooks_Misc_Money.jpg` | 8x8 1 | Flying cash. |
| 2_Flipbooks/Misc/Rays | 3 | `pack2__2_Flipbooks_Misc_Rays.jpg` | 4x4 2, 8x8 1 | Vertical light rays: rising beams and pillars. |
| 2_Flipbooks/Misc/Shapes/Spheres | 4 | `pack2__2_Flipbooks_Misc_Shapes_Spheres.jpg` | 4x4 3, 8x8 1 | Bubble-orb flipbooks and spiky arcs. |
| 2_Flipbooks/Misc/Shapes/Squares | 1 | `pack2__2_Flipbooks_Misc_Shapes_Squares.jpg` | no 2/4/8 grid 1; 1 over 1024 px | A square ripple. |
| 2_Flipbooks/Misc/Shapes/Triangles | 1 | `pack2__2_Flipbooks_Misc_Shapes_Triangles.jpg` | 4x4 1 | A triangle outline flipbook. |
| 2_Flipbooks/Misc/Text | 4 | `pack2__2_Flipbooks_Misc_Text.jpg` | 4x4 2, 8x8 1, 2x2 1; 1 without alpha; 2 over 1024 px | Text flipbooks ('CRITICAL' and others). Not VFX. |
| 2_Flipbooks/Misc/Text/Kanji | 9 | `pack2__2_Flipbooks_Misc_Text_Kanji.jpg` | 4x4 2, 8x8 7; 6 over 1024 px | Kanji flipbooks (Saitama, Sekiro skill names). Do not ship. |
| 2_Flipbooks/Rocks | 5 | `pack2__2_Flipbooks_Rocks.jpg` | 4x4 1, 8x8 2, 2x2 2 | Tumbling rock chips (8x8), 2x2 rock variants. |
| 2_Flipbooks/Shards | 17 | `pack2__2_Flipbooks_Shards.jpg` | 4x4 16, 2x2 1; 3 over 1024 px | Shards, spikes, diamond flashes, ground-spike lines. |
| 2_Flipbooks/Shards/Fire | 9 | `pack2__2_Flipbooks_Shards_Fire.jpg` | 4x4 3, 8x8 6 | Fire-shard bursts and outer shards. |
| 2_Flipbooks/Shockwaves | 95 | `pack2__2_Flipbooks_Shockwaves.jpg` | 4x4 84, 8x8 6, 2x2 2, no 2/4/8 grid 3; 4 without alpha; 14 over 1024 px | Rings thinning, soft rings, rough and breaking rings, spiky ring bursts, a few coloured: shockwaves and air rings. |
| 2_Flipbooks/Sigils | 5 | `pack2__2_Flipbooks_Sigils.jpg` | 4x4 3, 8x8 2; 1 over 1024 px | Animated sigils: dot line, spiral, diamond, flower sigils, a magic circle. |
| 2_Flipbooks/Slashes | 54 | `pack2__2_Flipbooks_Slashes.jpg` | 4x4 45, 8x8 4, 2x2 1, no 2/4/8 grid 4; 3 without alpha; 10 over 1024 px | Crescent slash arcs sweeping and fading, some coloured (red, blue, fire). |
| 2_Flipbooks/Smoke | 135 | `pack2__2_Flipbooks_Smoke_p1.jpg`<br>`pack2__2_Flipbooks_Smoke_p2.jpg` | 4x4 89, 8x8 27, 2x2 11, no 2/4/8 grid 8; 8 without alpha; 9 over 1024 px | The biggest smoke set: toon puffs, soft puffs, ground dust skids, curls, clouds. |
| 2_Flipbooks/Specs | 20 | `pack2__2_Flipbooks_Specs.jpg` | 4x4 10, 8x8 4, 2x2 6; 1 without alpha | Tumbling squares, blobs, soft dots. |
| 2_Flipbooks/Stars | 12 | `pack2__2_Flipbooks_Stars.jpg` | 4x4 9, 8x8 1, 2x2 2; 1 without alpha; 2 over 1024 px | Star twinkles. |
| 2_Flipbooks/Swirls | 8 | `pack2__2_Flipbooks_Swirls.jpg` | 4x4 8 | Vortex, portal, ripple and swirl flipbooks. |
| 2_Flipbooks/Water | 46 | `pack2__2_Flipbooks_Water.jpg` | 4x4 37, 8x8 5, 2x2 2, no 2/4/8 grid 2; 2 without alpha; 5 over 1024 px | Splashes, bubble pops, water balls, drops, ripples. |
| 2_Flipbooks/Wind | 28 | `pack2__2_Flipbooks_Wind.jpg` | 4x4 23, 8x8 5; 5 over 1024 px | Wind gusts, hooks, wisps and curls: air trails, speed wisps. |

| Folder (`pack3/...`) | Images | Sheet (`_sheets/`) | Layout | Good for |
|---|---:|---|---|---|
| 3_BeamsTrails | 113 | `pack3__3_BeamsTrails.jpg` | runs Y 87, runs X 7, runs XY 2, runs ? 17; 16 without alpha; 1 over 1024 px | Mixed strips: smoke, wisps, energy, zig-zags, toon fire walls, drips. |
| 3_BeamsTrails/Elemental/Energy | 8 | `pack3__3_BeamsTrails_Elemental_Energy.jpg` | runs Y 5, runs X 3; 7 without alpha | Energy strips: a blue beam profile, energy trails. |
| 3_BeamsTrails/Elemental/Fire | 26 | `pack3__3_BeamsTrails_Elemental_Fire.jpg` | runs Y 21, runs X 4, runs ? 1; 9 without alpha; 3 over 1024 px | Fire strips: soft fire columns (Beam_81 to 86), toon flame walls (sun_trail), fire bands. |
| 3_BeamsTrails/Elemental/Lightning | 6 | `pack3__3_BeamsTrails_Elemental_Lightning.jpg` | runs X 6; 6 without alpha | Electric strips. All run X: rotate before a Beam or Trail. |
| 3_BeamsTrails/Elemental/Smoke | 6 | `pack3__3_BeamsTrails_Elemental_Smoke.jpg` | runs Y 6; 6 without alpha | Smoke trail strips (Tx_SmokeTrail_01 to 06). |
| 3_BeamsTrails/Elemental/Water | 9 | `pack3__3_BeamsTrails_Elemental_Water.jpg` | runs Y 6, runs X 3; 3 without alpha; 4 over 1024 px | Water streams and toon water trails. |
| 3_BeamsTrails/Elemental/Wind | 13 | `pack3__3_BeamsTrails_Elemental_Wind.jpg` | runs Y 3, runs X 8, runs ? 2; 3 without alpha; 3 over 1024 px | Wind strips and two trail heads; three are Genshin files (do not ship). |
| 3_BeamsTrails/Misc | 5 | `pack3__3_BeamsTrails_Misc.jpg` | runs Y 4, runs X 1 | A chain (runs X), a pixel strip, two cyan energy strips, a smoke trail. |
| 3_BeamsTrails/Misc/Distorted | 6 | `pack3__3_BeamsTrails_Misc_Distorted.jpg` | runs Y 2, runs X 3, runs ? 1; 1 without alpha | Streak and line strips (waterfall lines, shock lines). |
| 3_BeamsTrails/Misc/IDFK | 2 | `pack3__3_BeamsTrails_Misc_IDFK.jpg` | runs Y 1, runs XY 1 | An aura-flame strip and a wind-noise tile. |

## Layouts that are not a Roblox flipbook

All in `pack2/2_Flipbooks/`. Checked by eye on the sheets and on close renders with the grid drawn on.

Cannot be used as a flipbook as they are (re-pack into a square 2x2, 4x4 or 8x8, or skip):

| File | Layout |
|---|---|
| `Fire/2022-11-16_03-42-22 T_e_Plc_P0012_SwordFire000.png` | flames in uneven rows, no regular grid |
| `Impact/2022-10-21_17-13-33 FX_TX_ImpactCross_02_3x2.png` | 3x2, 1536 x 1024 |
| `Impact/2022-10-21_17-13-33 unknown.png` | 3x2, 3072 x 2048 (the same picture, larger) |
| `Smoke/135.png` | 8x2 cloud strip, 8192 x 2048 |
| `Smoke/38.png` | 4 columns x 3 rows |
| `Smoke/61.png` | 3x3 |
| `Water/2023-09-17_08-37-40 WaterSlash8x8.png` | 2048 x 816, not square |
| `Misc/2024-01-12_16-31-52 1c1e6a541ee9d4dc9a20e9f38412b9b1.png` | 3x3, and it is character art, not VFX |

Usable after a fix:

- `Water/downslamwoosh.png`: 8x8, but 1032 x 1024 and no alpha. Crop to 1024 x 1024, then alpha from luminance.
- White background, 4x4 (alpha = 1 - luminance): `Fire/Inverted/2024-01-13_04-05-11 10.png`,
  `Fire/2024-01-13_04-03-56 12246820832.png`, `Fire/2024-01-13_04-03-56 fire3.png`.
- `Impact/152.png`: 4x4 with only 7 frames, and some cells are opaque black.
- `Smoke/53.png`: 8x8 on an opaque dark background.
- `Misc/Shapes/Squares/2024-01-22_02-54-39 Ripple_square.png`: 4x4 (13 frames); the shapes fill their cells.

Frames spill over the cell borders, so slivers of the neighbouring frames show at the edges. Check them close:
`Shockwaves/60.png`, `Shockwaves/71.png`, `Shockwaves/73.png` (8x8); `Slashes/19.png`, `Slashes/35.png`,
`Slashes/43.png`, `Slashes/54.png`, `Impact/2023-06-21_06-05-12 cool.png`, `Impact/61.png`,
`Fire/2024-03-28_01-26-13 Untitled7_20240327205325.png` (4x4). `Lightning/54.png`: layout unclear.

Single pictures in the flipbook folders (fine as plain sprites): `Smoke/122.png`, `Smoke/18.png`, `Smoke/22.png`,
`Smoke/25.png`, `Impact/2023-10-29_15-49-50 idk.png`.

Totals for pack2: 603 sheets guessed 4x4, 99 8x8, 65 2x2, 32 none.

## Roblox rules for using them

### Flipbooks

- A ParticleEmitter flipbook must be a square image laid out as 2x2, 4x4 or 8x8 (`FlipbookLayout` Grid2x2,
  Grid4x4, Grid8x8). Frames run left to right, top to bottom. Any other layout cannot be used as a flipbook.
- Empty cells at the end of a sheet are frames too: they play as blank frames.
- A 2x2 sheet in these packs is often four variants of one shape (rocks, bursts, aura licks), not four steps of one
  motion. Look at the sheet before you pick a `FlipbookMode`.

### Size

- Roblox caps textures at 1024 px. Resize bigger files before upload (148 of these are over 1024: 4096 and 8192
  px sheets are common in pack2). A 4x4 at 1024 has 256 px frames; an 8x8 has 128 px frames.
- Odd sizes (601 or 2025 px, or 420 px on an 8x8) split into cells that are not whole pixels. Resize the upload
  copy to 1024 or 512.

### No transparency (RGB)

- 175 files have no alpha: their background is black (a few are white). Black is then a colour, not see-through.
  They show `RGB` on the sheets and `alpha NO` in the indexes.
- Either make an upload copy with a white colour and alpha = luminance, then tint it with `Color` (the RGB files among
  the 20 uploads below got this), or use the file only at `LightEmission = 1`, where black adds nothing. At a lower LightEmission
  every particle is a black square (`references/reference-textures.md`, "Textures without transparency").
- A dark picture on a white background needs alpha = 1 - luminance instead.
- Coloured files (orange or red fire, blue water) keep their colour: `Color` only multiplies it.

### Beam and trail strips

- A Beam or a Trail draws the image's X axis across its width and its Y axis along its length
  (`references/beams-and-trails.md` section 1a, measured). A strip made to flow along a beam must be tall and flow
  down the image. A strip that runs along X must be turned 90 degrees in the upload copy. Nothing errors if you
  forget: the beam just draws the strip sideways.
- The sheets and indexes mark each strip `runs Y` (ready), `runs X` (turn it), `XY` (tiles both ways) or `?`
  (unclear: look). The marks are guessed from the image's shape and edges. Check the strip on its sheet.
- Most of pack3 runs Y (135 of 194). These run X and need turning (names without date stamp or extension):
  - `3_BeamsTrails/`: `1014212.png`, `10524.png`, `21.png`, `45.png`, `asdasda27.png`, `asdasda3.png`,
    `asdasda7.jpg` (`asdasda12.png` and `asdasda39.png` tile both ways).
  - `Elemental/Energy/`: `T_cmn_trail_03_00_E`, `EnergyTrail1`, `EnergyTrail5`.
  - `Elemental/Fire/`: `e609d92f5ebe885695887b141cf6b8af`, `FlameTrail8`, `Project_20240326075409`,
    `Project_20240326080106`.
  - `Elemental/Lightning/`: all six `TrailElectric` strips.
  - `Elemental/Water/`: `water-stream-blurred`, `waterfall-blobs`, `T_e_Skl_Wa_Slash001C`.
  - `Elemental/Wind/`: `beamdbz`, `UVs_Wind_27`, `UVs_Wind_32`, `UVs_Wind_35`, `UVs_Wind_36`, and the three
    `Eff_Gcg_Wind_*` bands.
  - `Misc/`: `Chain1b`. `Misc/Distorted/`: `T_useful_shock_33_00`, `UVs_Wind_23_Clamp`, `waterfall-lines`.
- Flames that stand on one edge of a strip (`sun_trail`, the fire walls) pick their side from the attachment order:
  swap the attachments if they point the wrong way (`references/beams-and-trails.md`).

## How to upload

1. Make an upload copy in your own work folder. Never change the pack files. The copy is square if it is a
   flipbook, at most 1024 px, RGBA with the alpha fixed as above, and a strip runs along Y.
2. Give it your own neutral name (the 20 below use `cp_<shape>_<grid>`). Several pack file names are jokes, rude,
   or name another game.
3. Put the copy in a directory approved in Studio's Assistant MCP Permissions. Open Cloud refuses files elsewhere.
   The one used so far: `<your approved folder>\_vfx_skill_kit\...` (the 20 below are in
   `_vfx_skill_kit\blackflash\tex_r11`).
4. Upload with the Studio MCP tool `open_cloud_invoke`: `POST /assets/v1/assets`, with
   `request = { assetType = "Image", displayName = "...", description = "...", creationContext = { creator =
   { userId = "<the uploading account's user id>" } } }` and the file as `fileContent`. Open Cloud scopes come
   from the place whose `studio_id` you pass. Read the user id from an existing asset
   (`GET /assets/v1/assets/<id>`, field `creationContext`) and never print it.
5. Poll `GET /assets/v1/operations/<operationId>` until it is done. The result carries the new asset id. Use it as
   `rbxassetid://<id>`.
6. Check that the id loads before you build on it (a Decal through `ContentProvider:PreloadAsync`, as in
   `references/reference-textures.md`). Write the id, the grid and the source path into an ids file, as in
   `lab:tools/blackflash/tex_r11_ids.json`.

## The 22 uploaded textures

Uploaded through Open Cloud for the Black Flash cutscene, round 11 (2026-12-07), all approved. The upload copies
are RGBA and at most 1024 px; the RGB ones got alpha = luminance. Ids: `lab:tools/blackflash/tex_r11_ids.json`.
They belong to the account that uploaded them. Sources are below `assets/texture_packs/community_2026-12/`.

| Name | Id | Grid | Source | For |
|---|---|---|---|---|
| cp_flame_tall_4x4 | `rbxassetid://78260216847989` | 4x4 | `pack2/2_Flipbooks/Fire/25.png` | toon flame column that flickers in place, then thins: arm and body aura licks |
| cp_flame_tongues_4x4 | `rbxassetid://96118047719247` | 4x4 | `pack2/2_Flipbooks/Fire/52.png` | flame that rises, billows and breaks into wisps: aura bursts, fire hits |
| cp_flame_spec_4x4 | `rbxassetid://122917855189277` | 4x4 | `pack2/2_Flipbooks/Fire/2024-03-31_15-25-23 FlameSpec4x4.png` | small soft flame clumps: aura base, embers |
| cp_flame_thin_4x4 | `rbxassetid://109792327278161` | 4x4 | `pack2/2_Flipbooks/Fire/2023-09-13_19-53-11 Untitled114_20230909001004.png` | a flash, then thin flame curls that fade: thin licks |
| cp_flame_wisp_4x4 | `rbxassetid://124612668398983` | 4x4 | `pack2/2_Flipbooks/Fire/fire_00000.png` | thin rising flame wisps |
| cp_ringfb_rough_4x4 | `rbxassetid://140055488613426` | 4x4 | `pack2/2_Flipbooks/Shockwaves/54.png` | rough toon ring that breaks into chunks: shockwaves |
| cp_ringfb_break_4x4 | `rbxassetid://106063124299873` | 4x4 | `pack2/2_Flipbooks/Shockwaves/47.png` | thin double ring that thins and fades: air rings |
| cp_bolt_vert_4x4 | `rbxassetid://114981194758655` | 4x4 | `pack2/2_Flipbooks/Lightning/55.png` | tangled bolt clumps: crackle on a body |
| cp_bolt_shock_4x4 | `rbxassetid://99261861572463` | 4x4 | `pack2/2_Flipbooks/Lightning/2023-10-04_00-23-18 shcok.png` (4096, resized to 1024) | crescent electric arcs, looping |
| cp_bolt_arcs_4x4 | `rbxassetid://127246747294117` | 4x4 | `pack2/2_Flipbooks/Lightning/25.png` | crawling squiggle arcs |
| cp_burst_spiky_4x4 | `rbxassetid://116200011728371` | 4x4 | `pack2/2_Flipbooks/Impact/2022-12-20_02-51-55 T_useful_shock_12_00_E_4x4.png` (RGB, alpha = luminance) | spiky burst that grows to a full disc and shatters: big impacts |
| cp_burst_star_4x4 | `rbxassetid://98992620299787` | 4x4 | `pack2/2_Flipbooks/Impact/2022-12-20_02-51-55 T_useful_shock_11_00_E_4x4.png` (RGB, alpha = luminance) | star flashes, then a shattered ring: hit flashes |
| cp_burst_flick_4x4 | `rbxassetid://111318563324163` | 4x4 | `pack2/2_Flipbooks/Impact/56.png` | solid star, broken outline, specks: small hits |
| cp_wind_hook_4x4 | `rbxassetid://80239407457232` | 4x4 | `pack2/2_Flipbooks/Wind/2023-12-01_08-48-56 Untitled305_20231119112420.png` | comma-shaped gusts: speed wisps |
| cp_wind_curl_4x4 | `rbxassetid://123763145467013` | 4x4 | `pack2/2_Flipbooks/Wind/35.png` | curling wind wisp |
| cp_ring_streak | `rbxassetid://105690134355867` | 1 | `pack1/1_Normal/Shockwaves and Rings/79.png` | soft ring of radial streaks: shockwave, air ring |
| cp_ring_streak_thin | `rbxassetid://87951163494497` | 1 | `pack1/1_Normal/Shockwaves and Rings/dadassfafsaf.png` | thinner streak ring |
| cp_ring_brush | `rbxassetid://127389157410562` | 1 | `pack1/1_Normal/Shockwaves and Rings/2023-11-24_05-30-16 5.png` | brush-stroke ring: ink shockwave |
| cp_ring_spiky | `rbxassetid://128375962497380` | 1 | `pack1/1_Normal/Shockwaves and Rings/17.png` | bright ring with radial spikes: impact ring |
| cp_ring_thorn | `rbxassetid://123115619344693` | 1 | `pack1/1_Normal/Shockwaves and Rings/53 (2).png` | thorny jagged ring |
| cp_burst_sas_2x2 | `rbxassetid://97715166919470` | 2x2 | `pack2/2_Flipbooks/Impact/2022-12-30_04-46-24 sas4.png` (455, resized to 512) | white spiky burst: hit pops (replaces cp_burst_spiky) |
| cp_burst_radial_2x2 | `rbxassetid://102632053057284` | 2x2 | `pack2/2_Flipbooks/Impact/2023-12-26_08-56-01 Imacptt.png` | radial spike burst: the black ink partner behind a white pop (replaces cp_burst_star) |

The two last rows were added in the same round, after the licence check below flagged `T_useful_shock`:
cp_burst_spiky_4x4 and cp_burst_star_4x4 are uploaded but **not used** from Black Flash round 11 take 2 on.

**How Black Flash round 11 used them** (`lab:demos/src/BlackFlash.luau`, search `r11`):
- Arm aura (the client: the scrolling beam skin "just looks like a moving mesh"): the skin beams are gone; on the arm's
  Box surface (outward) a black cp_flame_tall (LightEmission 0, Transparency 0.35 to 0.5, rate 40) behind red
  cp_flame_tongues (LightEmission 1, Brightness 3, rate 80, size peak 1.15), thin hot cp_flame_thin licks,
  cp_bolt_vert red-white bolts and black cp_bolt_arcs, a white-hot cp_flame_spec at the knuckles. Additive red over
  the black flame stays saturated red. A see-through charred base (Transparency 0.4 to 0.55) is kept: at 0.16 to 0.3
  the arm read as a flat black box.
- Sonic-boom air rings behind a launched body: cp_ring_brush (black, it reads on a bright sky), cp_ring_streak
  (white) and cp_ringfb_rough (red) emitted one each per ring with Orientation VelocityPerpendicular, a 0.04 speed
  along the flight and SpreadAngle 0, so each ring stands in the air facing along the flight; cp_wind_curl torn off
  round it. On a camera a few studs from the flight path a ring over ~6 studs across fills the frame as a white
  slash: scale the rings down for the close shots.
- Impact pops: cp_burst_sas (white) over cp_burst_radial (black) and cp_burst_flick (red), life 0.1 to 0.18 s with a
  fade. At 0.16 to 0.2 s four pops two frames apart whited the screen out for five frames.

## Starting picks by job

Not uploaded unless named above. Paths are below `assets/texture_packs/community_2026-12/`.

- **Anime fire aura on an arm:** `pack2/2_Flipbooks/Fire/25.png` and `52.png` (4x4, uploaded as cp_flame_tall
  and cp_flame_tongues); `Fire/flameflip2.png` (4x4, with siblings `flameflip1` and `flameflip3`);
  `Misc/2024-04-20_16-40-11 OriginalAura2x2.png` (2x2, four tall spiky aura shapes);
  `Fire/Inverted/2023-12-27_17-29-53 First_Texture_WhiteOutline_00000.png` (4x4, dark flame with a white rim, a
  dark partner); for a Trail along the arm, `pack3/3_BeamsTrails/Elemental/Fire/2023-08-22_19-01-30 Beam_81.png`
  to `Beam_86.png` (run Y).
- **Air and sonic-boom rings:** `pack2/2_Flipbooks/Shockwaves/14.png` (4x4, thick toon ring thinning to a
  hairline), `Shockwaves/36.png` (4x4, soft glowing ring thinning), `Shockwaves/5.png` (4x4, thin ring breaking
  into dashes), `Shockwaves/47.png` (uploaded); singles `pack1/1_Normal/Shockwaves and Rings/wowthatsblurry.png`,
  `windring1.png` and `79.png` (uploaded), grown by Size over life.
- **Big impact bursts:** `pack2/2_Flipbooks/Impact/2022-12-20_02-51-55 T_useful_shock_12_00_E_4x4.png` (uploaded;
  see the caution list), `Impact/2022-12-30_04-46-24 sas4.png` (2x2 spiky toon bursts),
  `Impact/2024-04-15_20-17-47 DetailedImpact2x2.png` (2x2 upward spike eruption, for ground hits),
  `Impact/2023-12-26_08-56-01 Imacptt.png` (2x2 radial debris streaks),
  `Impact/2023-02-17_17-13-22 Impact38b.png` (2x2 spiked ring flash, RGB); single
  `pack1/1_Normal/Impact/2024-02-28_14-11-52 Blast1.png` (2048: resize).
- **Dust and smoke for a body rolling on the ground:** `pack2/2_Flipbooks/Smoke/63.png` (4x4, low puffs along a
  ground line: a skid), `Smoke/5.png` (4x4, a toon puff kicked sideways; `55.png` is nearly the same),
  `Smoke/37.png` (4x4, brown dirt crescents), `Smoke/131.png` (4x4, soft puff that grows and thins),
  `Smoke/59.png` (4x4, low dust mounds for the landing), `Smoke/7.png` (2x2, four soft clouds); flying dirt
  `pack1/1_Normal/Elements/Water/2023-10-21_14-58-03 dirt_03.png`.

## Luos noise pack (luos_2026-12)

A second, separate pack the client added on 2026-12-10: Luos's free giveaway of tileable noise textures (22 grey
noise gradients `T_Random_xx`, 6 RGB merged noise masks `T_NoiseMask_Merged_0x`, 34 normal maps
`T_NoiseNormal_xx`), all 1024 px and tileable. Unlike the community packs its licence is known (the pack's
`PLZ_Read_Me.txt`): **use in any project, commercial or not, is allowed; editing the images, or selling or giving the
files away, is not, without Luos's written permission.** So:

- The PNGs are **not** part of this package and must never be shipped with it, edited or not. They stay in the
  client's own download (`lab:packs/Luos_FreeGiveAway/`). The ids below are the client's own uploads of the
  unedited files, for the client's effects.
- Anyone else using this package gets the pack from Luos themselves (it is free) and uploads the files they need
  unedited, the way "How to upload" above describes, but with no resizing or alpha edits (that would be editing).
- When a layer uses one, write its id, the words **Luos pack texture** and the file name in the layer table, and
  credit Luos in the handoff.

**How they behave in Roblox** (first used in the chromatic recreation, 2026-12-10, `lab:demos/src/ChromaticOpus.luau`):
- They are plain RGB with no alpha, so they draw as opaque squares unless they are additive: use them with
  LightEmission 1 (black = invisible) on Beams and particles, or as a SurfaceAppearance / Decal texture on a mesh.
  A dark, alpha-blended layer cannot be made from them without editing the file, which the licence forbids.
- `T_Random_62` (vertical streaks) is a good Beam strip for a light column: TextureMode Stretch, TextureLength 1.5,
  TextureSpeed -0.6 to -0.9 scrolls the streaks up the column (the chromatic pillar, white over a dark own strip).
- Grey cloud gradients (`T_Random_47`, `49`, `54`, `59`, `64`) are smoke sheets for a mesh shell or a wide Beam.
  Caustic ones (`T_Random_48`, `53`) suit water. Cell and crack ones (`T_Random_19`, `22`, `44`, `66`) suit
  energy shells and ground cracks on a mesh.
- The merged masks hold one noise per channel. Roblox's particle Detail texture reads RGB only, so they are the
  candidates to test there, not as plain sprites.
- The 34 normal maps are for SurfaceAppearance NormalMap on meshes (rock, crater, ice); they are not uploaded yet.

| Name | Id | Look |
|---|---|---|
| T_Random_00 | `rbxassetid://91767620645101` | fine marbled noise |
| T_Random_04 | `rbxassetid://94676951121910` | soft white bars |
| T_Random_06 | `rbxassetid://90566198285475` | zigzag bands |
| T_Random_19 | `rbxassetid://113707773350225` | soft round cells |
| T_Random_22 | `rbxassetid://126490655530284` | outlined cells |
| T_Random_23 | `rbxassetid://116508170257245` | glowing veins on black |
| T_Random_29 | `rbxassetid://121327140604093` | smeared horizontal streaks |
| T_Random_39 | `rbxassetid://95759331233465` | bubbly foam |
| T_Random_44 | `rbxassetid://131681595109434` | soft cells, light rims |
| T_Random_45 | `rbxassetid://81904347139736` | wispy horizontal smoke |
| T_Random_46 | `rbxassetid://94070790174143` | fine tangled fibres |
| T_Random_47 | `rbxassetid://114171292260703` | dark cloud |
| T_Random_48 | `rbxassetid://76482867236547` | caustic web |
| T_Random_49 | `rbxassetid://115011415737467` | cloud |
| T_Random_50 | `rbxassetid://137985695437441` | bright torn fluid |
| T_Random_53 | `rbxassetid://80344616911233` | large caustics |
| T_Random_54 | `rbxassetid://70729625777792` | soft cloud |
| T_Random_56 | `rbxassetid://104430264347496` | blotchy white puffs on black |
| T_Random_59 | `rbxassetid://133507410105821` | soft cloud |
| T_Random_62 | `rbxassetid://105067869185582` | vertical streaks (Beam column) |
| T_Random_64 | `rbxassetid://137333980049618` | cloud |
| T_Random_66 | `rbxassetid://112005446160648` | white crack web on black |
| T_NoiseMask_Merged_01 | `rbxassetid://125220105611966` | RGB merged noise |
| T_NoiseMask_Merged_02 | `rbxassetid://78567390229094` | RGB merged noise |
| T_NoiseMask_Merged_03 | `rbxassetid://100256628686021` | RGB merged streaks |
| T_NoiseMask_Merged_04 | `rbxassetid://88998656489251` | RGB merged noise |
| T_NoiseMask_Merged_05 | `rbxassetid://126574288492708` | RGB merged noise |
| T_NoiseMask_Merged_06 | `rbxassetid://100655532303038` | RGB merged noise |

All 28 were uploaded unedited on 2026-12-10 and belong to the account that uploaded them. Ids file:
`lab:packs/luos_ids.json`.

## Particle pack (Kenney, CC0)

Another separate pack, added by the client on 2026-12-10: Kenney's **Particle Pack** (released 2018-06-30), 80
white-and-grey sprites at 512 x 512 for particles, light cookies and shaders. Its page,
https://kenney.nl/assets/particle-pack, lists the licence as **Creative Commons CC0** (public domain), checked on
2026-12-10. The download has no licence file, but its 80 file names match the pack's CC0 mirror by Kenney
(github.com/Calinou/kenney-particle-pack, `LICENSE.txt`: CC0 1.0). So:

- The PNGs **may ship** inside this package, edited or not, and may be uploaded, resized and recoloured freely.
  Crediting "Kenney (kenney.nl)" in the handoff is polite, not required.
- When a layer uses one, write its id, the words **Kenney pack texture** and the file name in the layer table.

### Where they live

- `assets/texture_packs/particle_pack_kenney/`: the 80 transparent PNGs with the pack's own names (`circle_01.png`
  to `window_04.png`), and `Rotated/` with 16 of them turned 90 degrees (`*_rotated.png`).
- `assets/texture_packs/particle_pack_kenney/_sheets/`: two contact sheets in the community-pack style (150 px
  tiles, 12 per row, dark grey; label: index, pixel size, grid guess, `RGB` if no alpha, `runs X`/`runs Y` on
  strips), each with a `.txt` index (index, file, size, mode, alpha, coverage, grid, notes):
  - `particle_pack_kenney.jpg` / `.txt`: the 80.
  - `particle_pack_kenney__Rotated.jpg` / `.txt`: the 16 rotated copies.
- Not shipped: the download also holds `PNG (Black background)/` (the same 80 + 16 on opaque black, RGB, for
  additive-only engines) and `Unity samples/particlePack_samples.unitypackage`. Neither is needed in Roblox: the
  transparent set covers both uses (at `LightEmission = 1` it adds like the black ones). They stay in the client's
  download only.

### Folder and shape map

All files are single sprites (grid guess `1` on every tile: no flipbooks), 512 x 512, with alpha. Indexes are on
`particle_pack_kenney.jpg`.

| Files | Sheet index | Look | Good for |
|---|---|---|---|
| `circle_01` to `circle_05` | 0-4 | soft rings, a thick glowing ring (03), a dim ring (04), a soft dot (05) | shockwave and air rings grown by Size; a soft glow dot |
| `dirt_01` to `dirt_03` | 5-7 | clumps of grey dirt and rock specks | flying dirt and gravel on ground hits (tint brown) |
| `fire_01`, `fire_02` | 8-9 | bright broken fire / explosion cores | explosion core flashes, fire bursts |
| `flame_01` to `flame_04` | 10-13 | faint wispy flame smoke | heat wisps, soft fire smoke |
| `flame_05`, `flame_06` | 14-15 | single upright flame tongues (run Y) | candle and torch tongues, aura licks, flame strips |
| `flare_01` | 16 | thin horizontal lens streak with a hot dot | anamorphic flare across a core, glints |
| `light_01` to `light_03` | 17-19 | blurry light-cookie discs with rings | ground light pools, soft halos, orb glows |
| `magic_01`, `magic_02` | 20-21 | dots joined by thin lines (pentagon, ring of nodes) | ritual / summon node patterns on the ground |
| `magic_03` | 22 | ring with four sharp compass points | lock-on, holy sigil, a charge-up marker |
| `magic_04`, `magic_05` | 23-24 | soft four-point cross glows | glints, star cores |
| `muzzle_01` to `muzzle_05` | 25-29 | upright flash cones, spiky to round | gun and cannon flashes, rocket exhaust, flame bursts |
| `scorch_01` to `scorch_03` | 30-32 | white burst with ragged specks | impact cores, explosion flashes; tinted dark: scorch decals |
| `scratch_01` | 33 | three diagonal claw lines | claw swipes, scratch marks |
| `slash_01` to `slash_04` | 34-37 | clean soft crescents and arcs | slash cards, swoosh arcs |
| `smoke_01` to `smoke_08` | 38-45 | soft grey smoke puffs | dust and smoke puffs |
| `smoke_09`, `smoke_10` | 46-47 | smoke donuts with a hole | smoke rings, ground dust rings, landing rings |
| `spark_01` to `spark_04` | 48-51 | clusters of crackling bolts | electric crackle on a body or weapon |
| `spark_05`, `spark_06` | 52-53 | single long bolts (run Y) | lightning Beam strips |
| `spark_07` | 54 | horizontal bolt (runs X) | turn it before a Beam |
| `star_01` to `star_09` | 55-63 | four-point stars, soft dots, X-stars, a burst star | sparkles, glints, hit stars, twinkles |
| `symbol_01`, `symbol_02` | 64-65 | a heart and a small crown-like star with a soft gradient | emotes, pickup pops (UI-like, not VFX) |
| `trace_01` to `trace_07` | 66-72 | thin vertical streaks and wiggles (run Y) | Trail and Beam strips, speed lines, rain streaks |
| `twirl_01` to `twirl_03` | 73-75 | swirling arcs, single and double | swirl and vortex wisps, spin-attack swooshes |
| `window_01` to `window_04` | 76-79 | window-pane light shapes and bars | light cookies (window light on the floor), UI-style shapes |

### Roblox notes

- Every file is palette PNG (mode `P`) with real transparency, grey to white. The upload copies were saved as RGBA.
  Because the art is near white, `Color` tints it fully. Size is 512 everywhere, so no resizing is needed.
- **Strips for Beams and Trails:** a Beam or Trail draws the image's X across its width and Y along its length
  (section "Beam and trail strips" above). The **unrotated** strips run Y and are ready: `trace_01` to `trace_07`,
  `spark_05`, `spark_06`, `flame_05`, `flame_06` and the upright `muzzle_01` to `muzzle_05`.
- The `Rotated/` copies run **X** (turned for engines that stretch along X). Do not use them on a Beam or Trail as
  they are: they draw sideways. `spark_07`, `slash_04` and `window_03` also lie along X.
- Light cookies (`light_*`, `window_*`, `circle_05`) suit a flat ground Decal or a camera-facing particle at
  LightEmission 1. Roblox has no light-cookie slot on a light: fake the pool with the texture.
- These are clean, generic shapes: good for stylised and realistic effects alike, but plain on their own. Layer them
  with the reference catalogue and the own library (`SKILL.md` step 8).

### The 24 uploaded textures

Uploaded through Open Cloud on 2026-12-10 as new Image assets, all moderation-approved, and all loaded
(`ContentProvider:PreloadAsync` on a Decal: Success). Upload copies are RGBA 512 px named `kp_<shape>`. Ids file:
`lab:packs/particle_pack_ids.json`. They belong to the account that uploaded them. Sources are below
`assets/texture_packs/particle_pack_kenney/`.

| Name | Id | Source | For |
|---|---|---|---|
| kp_trace_soft | `rbxassetid://118761798957361` | `trace_06.png` | soft streak strip: Trail, speed-line Beam |
| kp_trace_wisp | `rbxassetid://133318495811113` | `trace_04.png` | wispy streak strip: wind and smoke Trails |
| kp_trace_wiggle | `rbxassetid://80820521461608` | `trace_03.png` | wiggly line strip: energy Trails |
| kp_bolt_strip | `rbxassetid://137533065954257` | `spark_05.png` | single bolt along Y: lightning Beam |
| kp_bolt_strip_frayed | `rbxassetid://125056291414101` | `spark_06.png` | frayed bolt along Y: crackling Beam |
| kp_bolt_crackle | `rbxassetid://134609190306260` | `spark_02.png` | bolt cluster: electric crackle particles |
| kp_muzzle_spiky | `rbxassetid://127297885981996` | `muzzle_01.png` | spiky upright flash: muzzle flash, exhaust |
| kp_muzzle_round | `rbxassetid://122539871283020` | `muzzle_02.png` | round flash cone: blast puff, flame burst |
| kp_flame_tongue | `rbxassetid://91097800158443` | `flame_05.png` | single flame tongue: candle, aura licks |
| kp_flare_streak | `rbxassetid://93862539292552` | `flare_01.png` | thin lens streak: anamorphic flare |
| kp_light_rings | `rbxassetid://104372850348684` | `light_01.png` | ringed light disc: ground light pool, halo |
| kp_light_blob | `rbxassetid://125261770747939` | `light_03.png` | soft light disc: orb glow, pool |
| kp_magic_compass | `rbxassetid://105209799219216` | `magic_03.png` | ring with four points: lock-on, holy marker |
| kp_magic_cross_glow | `rbxassetid://98268818038731` | `magic_05.png` | soft four-point glow: core glint |
| kp_magic_nodes | `rbxassetid://137244678881945` | `magic_01.png` | five dots joined by lines: ritual ground pattern |
| kp_star_soft4 | `rbxassetid://110971062089530` | `star_06.png` | soft four-point star: sparkle |
| kp_star_x_ring | `rbxassetid://124960787366430` | `star_08.png` | X-star with a small ring: hit glint |
| kp_star_burst | `rbxassetid://70943324732464` | `star_09.png` | many-ray burst star: bright hit flash |
| kp_twirl_arc | `rbxassetid://116842464319745` | `twirl_01.png` | single swirl arc: vortex wisp |
| kp_twirl_double | `rbxassetid://133338027004250` | `twirl_02.png` | double swirl arc: spin swoosh |
| kp_smoke_ring | `rbxassetid://136474093318297` | `smoke_10.png` | smoke donut: landing and blast rings |
| kp_dirt_specks | `rbxassetid://101087237845183` | `dirt_03.png` | dirt and gravel clump: ground-hit debris |
| kp_scorch_burst | `rbxassetid://138822600472539` | `scorch_03.png` | ragged white burst: impact core, scorch decal |
| kp_circle_glow_ring | `rbxassetid://104246247476935` | `circle_03.png` | thick glowing ring: shockwave |

## Caution: other people's art

The packs came from a download. Nobody has checked where each picture came from. Some are plainly copies of other
people's art. Do not publish these in a game, and prefer the generic folders (file names below are given without
their date stamp):

- Folders named after a game or show: pack1 `Misc/Genshin`, `Misc/Demon Slayer AHH`.
- Text and kanji folders: pack1 `Misc/Text`, `Misc/Text/Kanji`; pack2 `Misc/Text`, `Misc/Text/Kanji`. They hold
  skill names from a game (Sekiro), a manga sound effect and other text.
- pack2 `Misc/Looks like something Ize would make` is named after a person and holds `DBZAura.png` and
  `spec_bleach_test_00000.png`.
- Files named after a game, show or its characters: `jjkrings.png` (pack1 Shockwaves and Rings),
  `saitama slash maybe.png` (pack1 Misc), `Hinokami.png` and `hino_spec.png` (pack2 Fire),
  `DBZAuraExplode2x2.png` (pack2 Impact), `beamdbz.png` and `Eff_Gcg_Wind_Chongyun_01`, `Eff_Gcg_Wind_Cyno_01`,
  `Eff_Gcg_Wind_Ningyo_04` (pack3 Wind, Genshin Impact files), `SaitamaKanji4x4.png` and
  `SaitamaKanjiShockwave4x4.png` (pack2 Kanji), `Venti_Magic_Circle.png` (pack1 Sigils).
- Pictures of a known character, a real person or someone's character art: pack2 `Misc/WHATSTHEWORD.png`,
  `Misc/man_cheering_flipbook.png`, `Misc/1c1e6a541ee9d4dc9a20e9f38412b9b1.png`; pack1 Misc
  `RobloxScreenShot...png`.
- Stock-site files: names starting `kisspng-` or `pngtree-`.
- Names that look like files taken from a commercial game or asset pack: `T_e_Plc_*`, `T_e_Skl_*`,
  `T_e_Plc_BattleED_*`, `T_useful_shock_*`, `T_cmn_trail_*`, `FX_TX_*` (and its twin `unknown.png` in pack2
  Impact), `Stages_Decal_Swordmark_01_Diffuse.png`, `Eff_Universe_*`, `UVs_Wind_*`, `UVs_Aura_*`,
  `Tx_SmokeTrail_*`. Two of the 20 uploads (cp_burst_spiky_4x4, cp_burst_star_4x4) come from `T_useful_shock`
  files: replace them before a game ships if their origin cannot be cleared.

For everything else the origin and licence are still unknown. A game that ships with these textures should keep a
list of the ids it uses and the source of each, so any of them can be replaced later.
