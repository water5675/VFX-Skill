# Reference texture catalogue (557 textures, 255 listed)

A catalogue of the textures used by the professional VFX pack we audited, so you can pick a proven texture technique (shape, flipbook layout, typical emission / size / lifetime) without opening the reference place. Machine-readable twin: `assets/reference_textures.json` (all 557 entries, every field below plus per-texture key lists).

## Caveats (read first)

- **These textures are the first choice for every layer a viewer looks at** (`SKILL.md` step 8, `references/texture-design.md` section 0). They are what the reference effects are made of; an effect built from code-made hero textures looked like a prop beside them (lessons L60, L63). Start each layer from a reference layer that uses the texture: the real numbers are in `references/layers/<KEY>.md` (one file per reference effect, every layer with its texture id, flipbook, rate, lifetime, size, speed, Brightness, LightEmission, ZOffset).
- They are **third-party assets observed in the supplied pack**. The client allowed reuse. **551 of the 555 ids loaded in a fresh local place with no published id** on 2026-12-05 (Decal instances through `ContentProvider:PreloadAsync`); the four that failed are marked below and must not be used: 14687560696, 15576935481, 17387207972, 117427578305415. They can still be moderated or made private later, so a game that ships should keep a list of the ids it uses and re-check them, and may re-upload its own replacements. The package's own library in `assets/textures/` is for neutral helpers (soft glows, plain rings, noise) and for shapes the catalogue lacks.
- **Use them on particles, beams, trails and decals.** Three catalogue ids used as a `SurfaceAppearance` ColorMap (18824145778, 107728113301604, 16892471050) left an opaque untextured mesh; the cause is not verified (lesson L64). For a `Kit.surface` use the package's own maps, or test the id on the mesh first.
- **Check the centring before giving a texture `Rotation` or `RotSpeed`.** 7922645282 (a bright disc) sits off-centre in its image and scattered stray glow balls when it rotated. Read a ring's or disc's radius as a fraction of the sprite off the sheet before sizing layers to each other.
- Whenever you use one, write the id and the words **reference pack texture** in the layer table of the effect.
- **Looking at a texture:** the wall cells (`evidence/textures/wall_*.jpg`, 24 per page) are small; they are good for finding a shape, not for judging it. To judge one, put it on a Decal or a single still particle in Studio beside its neighbours and take a close capture, or open its hero sheet where one exists (the *hero* note in the label column).
- `did not load, do not use` = one of the 4 ids that still returned Failure in the recheck of 2026-12-05 (`ContentProvider:PreloadAsync` given Decal instances, in a published place owned by a different account than the textures' creators). An earlier run had reported 91 failures because it passed plain id strings, which report Failure even for images that load; 87 of those 91 returned Success in the recheck and are listed as loadable.
- Numbers are computed from `dumps/static/*.json` over every use of the id (ParticleEmitter, Beam, Trail, Decal, Texture, MeshPart/SpecialMesh texture slots). `n/r` = not recorded (property absent for that class, e.g. Lifetime on a Beam).
- Visual labels are my reading of the Studio-rendered wall sheets, one pass, no pixel analysis. Cells that were black, empty or too small are marked `not readable on the wall`; for a subset a second, larger rendering exists on the hero sheets (`captures/textures/hero/`), and that reading is shown separately as *hero* in the label column, never merged into the wall label. Some wall cells render blank even though the texture is used heavily (all of wall page 14, most of 15 and 16): blank on the wall is a rendering gap, not proof the texture is empty.
- 2 of the 557 keys are Roblox engine built-ins (`rbxasset://textures/face.png`, `rbxasset://textures/particles/sparkles_main.dds`), not pack assets.
- **A catalogue row describes the picture, not how it reads at your size.** Before a texture carries a layer, lay it
  out at the size and LightEmission you will use (a texture wall, or one particle alone, close): several fire
  flipbooks hold a shape only a quarter to a third of the cell wide and are empty after 6 to 8 of 16 frames
  (87962185594365, 16860226897, 16860307403, 13997926164), and the "swirl" flipbooks 73249515680342 and
  104922764134050 are thin arcs that become specks at 2 to 3 studs (demo findings, `categories/explosions.md`
  round-7 list, `categories/projectiles.md` Phase B list).
- Our own library (names in `assets/textures/manifest.json`, contact sheets `assets/textures/_sheets/sheet_*.jpg`, 01 to 08) is the fallback, not the default; the 'nearest own' names below are suggestions by role, not measured equivalents.
- Community texture packs (the client's download, 2026-12-07: 1,935 sprites, flipbooks and beam strips, 20 of them uploaded): `references/texture-packs.md`, contact sheets in `assets/texture_packs/community_2026-12/_sheets`.

<!-- opaque-textures:start (generated by tools/mark_opaque_textures.py; edit the tool, not this block) -->
## Textures without transparency (additive only)

These 18 catalogue textures have an opaque dark background. Evidence `wall`: on the texture wall their grey
tile is as dark at its edge as the black one. Evidence `file`: the fetched image file has no alpha channel.
Draw them with LightEmission 1 only. At a lower LightEmission the background is drawn and every particle is a
black square (found on 8133845150 in the aura rebuild). The place agrees: every use of every one of them has LightEmission 1.
On a Decal or a SurfaceAppearance they need a transparency source of their own. The
catalogue field is `opaque_background` (`"dark"`, `"light"` or `false`) in
`../assets/reference_textures.json`. Only 146 image files could be fetched, so for the rest the wall is the
only test: check a texture close before a hero use (a picture with real dark content out to all four edges
would be listed too, and a letterboxed one could be missed).

| id | wall cell | evidence | uses | LightEmission in the place (min / med / max) | used by |
|---|---|---|---:|---|---|
| 107728113301604 | wall 01 r3 c6 | wall | 32 | 1.00 / 1.00 / 1.00 | R6-AURA |
| 10741166746 | wall 04 r2 c2 | wall | 6 | 1.00 / 1.00 / 1.00 | LQ-SAFE |
| 110811012355416 | wall 04 r2 c6 | wall | 6 | 1.00 / 1.00 / 1.00 | LQ-AETHER |
| 8214517543 | wall 06 r4 c1 | wall | 6 | 1.00 / 1.00 / 1.00 | LQ-SAFE |
| 12713358087 | wall 08 r3 c1 | wall | 4 | 1.00 / 1.00 / 1.00 | ORB, R6-AURA |
| 95508558639642 | wall 09 r3 c1 | wall | 4 | 1.00 / 1.00 / 1.00 | ARZIE-BLUE, ARZIE-PURPLE |
| 14833562946 | wall 10 r3 c2 | wall | 3 | 1.00 / 1.00 / 1.00 | LQ-FLAMECROWN |
| 135687642050733 | wall 12 r3 c3 | wall | 2 | 1.00 / 1.00 / 1.00 | MONARCH-DAGGER, MONARCH-FLAMES |
| 136624058127139 | wall 12 r3 c6 | file | 2 | 1.00 / 1.00 / 1.00 | GALACTIC-AURA |
| 1053548563 | wall 16 r2 c4 | file | 1 | 1.00 / 1.00 / 1.00 | LOVE-SKILL |
| 133073163609304 | wall 18 r4 c4 | wall | 1 | 1.00 / 1.00 / 1.00 | LQ-FLAMECROWN |
| 138909764951768 | wall 19 r3 c2 | wall | 1 | 1.00 / 1.00 / 1.00 | LOVE-SKILL |
| 13938110511 | wall 19 r3 c4 | wall | 1 | 1.00 / 1.00 / 1.00 | LOVE-SKILL |
| 15056626828 | wall 20 r1 c3 | wall | 1 | 1.00 / 1.00 / 1.00 | LQ-WATERBUBBLETRIO |
| 15501860320 | wall 20 r2 c2 | wall | 1 | 1.00 / 1.00 / 1.00 | MAINEXP |
| 18836944836 | wall 22 r2 c1 | wall | 1 | 1.00 / 1.00 / 1.00 | MAINEXP |
| 8133845150 | wall 23 r1 c2 | wall | 1 | 1.00 / 1.00 / 1.00 | LQ-SAIYAN |
| 92467723442550 | wall 23 r4 c2 | wall | 1 | 1.00 / 1.00 / 1.00 | ORB |

Opaque or edge-to-edge light plates (1): 121618485324424.
<!-- opaque-textures:end -->
## How to read the tables

| Column | Meaning |
|---|---|
| id | Roblox texture asset id (`rbxassetid://<id>`) |
| uses | total uses in the pack (`analysis/textures.json`) |
| cls | classes that use it: PE ParticleEmitter, Bm Beam, Tr Trail, Dc Decal, Tx Texture, MP MeshPart texture, SM SpecialMesh |
| flip (fps) | flipbook layout(s) seen on emitters; `@n` = FlipbookFramerate value(s) most seen; `none` = single image |
| roots | pack roots that use it (up to 3, `+N` more); inventory keys (`analysis/inventory`) are in the JSON |
| LE min / med / max | LightEmission over all uses; `NEG(n)` = n uses are negative = dark ink |
| peak size | emitter Size peak keypoint min-max (median); `beam w` = Beam width |
| life | emitter Lifetime, lowest min to highest max, seconds; `trail` = Trail Lifetime |
| orient | Orientation modes: FC FacingCamera, VPar VelocityParallel, VPerp VelocityPerpendicular, FCWU FacingCameraWorldUp |
| colours | most common first-keypoint colours (hex), most common first |
| wall | `evidence/textures/wall_*.jpg` (the two-digit wall number, 01 to 24), row r, column c (1-based; 4 rows x 6 columns) |
| status | load status |
| visual label (wall sheet) | shape role from the fixed vocabulary, then a short note |

Rank order = uses descending (ties by id). Rank 150 lies inside a group of textures with 5 uses, so the cut inside that group follows id order.

## Pick list by role

For each role: the most used **loadable** reference textures labelled with that role on the wall sheets (status `loads`, among the 255 listed textures), with typical values from the dumps, and the nearest texture in our own library. Evidence sheet for every id: see the table rows below (wall page, row, column).

### soft glow

Nearest own: `soft_glow`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 16879789169 | 14 | none | 0 / 1 / 1 | 5.81-92.51 (med 7.26) | 0.1-1 | round soft blob |
| 6673021984 | 11 | none | 0 / 1 / 1 | 1.5-39.46 (med 1.5) | 0.05-1.63 | wide soft glow |
| 124005197513236 | 8 | none | 0.6 | 1.5-1.83 (med 1.67) | 0.4-1 | small off-centre soft dot |
| 15394194008 | 7 | none | 0 | 0.78-1.16 (med 0.78) | 0.4-1.2 | small soft dot |
| 14045123768 | 6 | none | 0 | 21.04 | 0.14-0.27 | large soft glow |
| 134295741902620 | 4 | none | -3 / -2.5 / -2 NEG(4) | 1.31-1.44 (med 1.37) | 0.53-0.72 | small soft dot |

### hard glow / core

Nearest own: `hard_glow, orb_core`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 12386378844 | 12 | none | 1 | 1.04-1.5 (med 1.27) | 0.4-1 | small bright dot with soft halo |
| 7922645282 | 12 | none | 1 | 0.61 | 0.58-1.75 | bright disc with soft edge |
| 8030760338 | 8 | none | 1 | 0.11 | 1 | small bright dot |
| 11448304274 | 6 | none | 1 | 2.1 | 0.14-0.56 | bright soft disc, reported off-centre (see the note in the full table) |
| 16171528032 | 6 | none | 1 | 1.04 | 0.46-0.99 | small bright dot, off-centre |
| 13387960381 | 5 | none | -5 / -5 / 0 NEG(4) | 3.42-16.25 (med 9.12) | 0.71-1.78 | hard-edged white disc |

### ring

Nearest own: `ring_double, gyro_ring, frost_ring, ground_aura_ring`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 139071870446239 | 18 | none | 1 | 9.13-12.93 (med 12.93) | 0.47-1 | thin swirling ring |
| 17323225068 | 16 | 4x4 @0.9732,1 | -0.5 / 1 / 1 NEG(4) | 5.24-26.31 (med 15.66) | 0.23-0.5 | 4x4 small broken dotted rings |
| 14850595833 | 12 | none | 0 | 10.26-15.7 (med 12.98) | 0.57-1.28 | broken thin ring arcs |
| 15269685466 | 12 | none | 1 | 21.28-23.64 (med 22.46) | 0.07-0.36 | thin broken ring |
| 73249515680342 | 12 | 4x4 @1.0283,1.575 | 0 | 28.61-38.08 (med 33.34) | 0.49-1.64 | 4x4 small swirling ring frames |
| 13463779259 | 10 | none | 0.7 / 1 / 1 | 4.91-7.99 (med 6.35) | 0.1-0.4 | beaded ring with four spikes |

### shockwave ring

Nearest own: `shockwave_ring, shockwave_rough_4x4, ring_expand_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 133650067075481 | 6 | none | 1 | 26.72 | 0.1-0.21 | crisp ring with ragged outer fringe |
| 88437270828540 | 6 | none | 0 | 21.03 | 0.06-0.12 | soft ring with radial fringe |

### slash crescent

Nearest own: `slash_arc, slash_crescent_bold_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 12104767407 | 11 | none | -5 / 1 / 1 NEG(5) | 9.65-27 (med 9.65) | 0.4-0.51 | large crescent streak |
| 122460061985642 | 8 | none | -5 / 0 / 0 NEG(2) | 20-32.28 (med 22.15) | 0.51-1.33 | thin crescent ring arc |
| 7394759196 | 6 | none | 0.6 | 21.25 | 0.4-0.85 | thin crescent ring |
| 12713358087 | 4 | none | 1 | 4.12-6.5 (med 5.33) | 0.5-2 | thin crescent arc |
| 112778012978199 | 3 | none | 1 | 4.21-8.35 (med 5.25) | 0.5-0.8 | crescent ring arc |
| 120150903567427 | 1 | none | 0.2 | 35 | 0.5-1 | pair of thin crescent arcs |

### slash flipbook

Nearest own: `slash_sweep_4x4, slash_toon_4x4, slash_smear_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 91804963265247 | 16 | 4x4 @1 | 0 | 0.3-0.51 (med 0.3) | 0.25-0.75 | 4x4 small diagonal swooshes |
| 104922764134050 | 12 | 4x4 @1.1426,1.75 | 0 | 23.64-34.61 (med 29.13) | 0.45-1.48 | 4x4 crescent frames shrinking |
| 13743483729 | 8 | 4x4 @24.4832 | -3 / 0 / 1 NEG(1) | 0.75-1.12 (med 1.12) | 0.31-1.02 | 4x4 white swoosh frames |
| 14005903992 | 6 | 4x4 @1.3883 | 1 | 9.97 | 0.14-0.8 | 4x4 curved swoosh frames |
| 14148906175 | 6 | 4x4 @1.7616 | 0 | 9.12 | 0.57-0.65 | 4x4 soft comma-curve swooshes |
| 16846986401 | 6 | 4x4 @1 | 1 | 1 | 0.5 | 4x4 curled swoosh frames |

### speedline / streak

Nearest own: `speedline_strip, speedline_4x4, speedlines_linear_4x4, needle`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 106048361727685 | 42 | none | 0 / 0 / 1 | 0.19-0.37 (med 0.28); beam w 0.2 | 1-2 | thin pointed spindle with a bright core |
| 12363816474 | 6 | none | -0.5 NEG(6) | 0.94 | 0.31 | thin vertical spindle glow |
| 1315202524 | 6 | none | -0.25 NEG(6) | 3.28 | 0.43 | thin vertical streak |
| 15268229875 | 6 | none | 1 | 10.68 | 0.35-0.88 | soft vertical teardrop glow |
| 16879840263 | 6 | none | 0 | 11.04 | 0.58-0.88 | thin vertical spindle |
| 14128173698 | 3 | none | 1 | 4.27-9.9 (med 8.48) | 3-5 | soft narrow cone / teardrop spike |

### spark / dot cluster

Nearest own: `sparks_sheet_4x4, ember_dots, dust_specks`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 14066311352 | 61 | 4x4/8x8 @1,15 | 0 / 0 / 1 | 1.43-39.46 (med 1.43) | 0.2-1.63 | 8x8 grid of tiny ticks/dots |
| 18450596124 | 34 | none | 1.11 | 0.59-2.8 (med 1.29) | 0.55-1.45 | a few tiny dots |
| 87160246794036 | 34 | none | 0.11 | 1.18-2.8 (med 1.99) | 0.7-1.85 | sparse dots |
| 17334135713 | 14 | none | 1 | 0.97-3.61 (med 1.04) | 0.37-1.5 | single tiny dot, off-centre |
| 131290109763904 | 12 | 8x8 @21.0971 | 1 | 10.68-25 (med 17.84) | 0.35-0.88 | 8x8 tiny sparks |
| 10198439352 | 6 | 4x4 @54.8867 | 1 | 70.16 | 0.06-0.12 | 4x4 small star sparks |

### smoke puff

Nearest own: `cloud_soft, smoke_puff_8x8`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 8187308218 | 34 | none | -0.7 / -0.5 / -0.5 NEG(34) | 1.66-4.42 (med 2.9) | 0.51-1.35 | single white cloud puff |
| 1525327413 | 10 | none | -3 NEG(10) | 2.64-7.54 (med 2.69) | 2.04 | textured smoke puff |
| 7451746284 | 7 | none | 1 | 0.9-10 (med 0.9) | 0.4-3 | bright swirled smoke / cloud puff |
| 7673945506 | 7 | none | 1 | beam w 1.5-6 | n/r | grey smoke puff |
| 11808623574 | 6 | none | 1 | 11.94 | 0.58-0.88 | faint dark smoke puff |
| 96092264894202 | 6 | none | 0 | 4.14 | 1.24-2.98 | textured smoke puff |

### smoke flipbook

Nearest own: `smoke_puff_8x8, toon_smoke_4x4, frost_mist_4x4, void_smoke_8x8`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 14006773822 | 34 | 4x4 @1.6535,0.6231 | -0.25 NEG(34) | 3.15-7.48 (med 5.32) | 0.7-1.85 | 4x4 small soft blobs |
| 16511790647 | 34 | 8x8 @1.6535,0.6231 | 1.11 | 1.18-2.8 (med 1.99) | 0.76-2.03 | 8x8 small soft blobs |
| 89816655384560 | 34 | 4x4 @1.6535,0.6231 | -0.7 NEG(34) | 2.33-5.53 (med 3.93) | 0.66-1.74 | 4x4 faint wisps |
| 126302640718706 | 30 | 4x4 @30 | 0 / 0.5 / 1 | 0.5-0.7 (med 0.6) | 0.2-0.4 | 4x4 faint dark swirls |
| 13013256540 | 30 | 4x4 @1 | -25 / 0 / 1 NEG(12) | 1.68-8.68 (med 2.81) | 0.1-1 | 4x4 white wispy puffs |
| 11534281007 | 19 | 4x4 @1 | 0 | 0.81-2.25 (med 0.81) | 0.4-1.35 | 4x4 comma-shaped white blots |

### flame flipbook

Nearest own: `flame_8x8, flame_toon_4x4, aura_flame_wisp_4x4, fire_burst_radial_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 16867567145 | 30 | 4x4 @1 | -1 NEG(30) | 0.77-1.54 (med 0.77) | 0.2-1 | 4x4 white jagged splash / flame frames |
| 13997926164 | 22 | 4x4 @1 | -1.75 / -1.75 / -0.5 NEG(22) | 3.78-5.84 (med 4.98) | 0.2-0.55 | 4x4 jagged flame sprites |
| 93312079157280 | 8 | 4x4 @1 | -1 NEG(8) | 1.2-1.44 (med 1.32) | 0.1-0.15 | 4x4 white jagged peaks |
| 118422915306523 | 6 | 4x4 @21.0971 | 1 | 10.68 | 0.35-0.88 | 4x4 small upward flame wisps |
| 16867447521 | 6 | 4x4 @4.681 | 0 | 7.63 | 0.26-0.43 | 4x4 small flame blobs |
| 8285438061 | 6 | none | 3 | 0.5 | 0.35 | single large flame silhouette |

### explosion flipbook

Nearest own: `explosion_toon_4x4, explosion_smoke_toon_4x4, fire_burst_radial_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 138231890129613 | 6 | 4x4 @0.5515 | 0 | 6.71 | 1.79-3.35 | 4x4 white fire-puff blobs |
| 4787159578 | 6 | none | 1 | 0.38 | 0.35 | large splash / dust burst |
| 16867356453 | 3 | 4x4 @0.4685 | 0 / 0.1 / 0.1 | 8.41-12.74 (med 10.19) | 0.94-3.05 | 4x4 white puff / fire blobs |

### lightning / arc

Nearest own: `lightning_4x4, lightning_strip, energy_arc_4x4, arc_ring_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 125283151882051 | 8 | none | 0 | beam w 1 | n/r | twisting white ribbon strip |
| 18952237905 | 6 | none | 0 | beam w 3.28-6.14 | n/r | thin wiggly vertical line pair |
| 13622252312 | 1 | 8x8 @0.6 | 1 | 14.33 | 0.05-0.4 | 8x8 thin wiggly arc / squiggle frames |

### shard / debris

Nearest own: `shards_4x4, debris_chunks_4x4, rock_chunks_2x2, ice_shard`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 16010698693 | 15 | 4x4 @1 | -1 / 0 / 0 NEG(1) | 2.82-4.78 (med 2.82) | 0.25-0.75 | 4x4 small triangular shards |
| 10741166746 | 6 | none | 1 | 0.62 | 0.35 | spiky shard starburst |
| 127136593142768 | 6 | none | -1 NEG(6) | 11.61 | 0.08 | jagged shard burst |
| 12043778355 | 2 | none | 0.5 / 0.75 / 1 | 14.15-16.58 (med 15.37) | 0.1-0.3 | radial thin shard streaks |
| 12333067034 | 2 | 2x2 @1.5365,4.55 | 0 | 0.79-0.89 (med 0.84) | 0.08-2.96 | 2x2 grey-tan rock chunks |
| 82473136093916 | 1 | 4x4 @0.2333 | 0.5 | 26.59 | 0.43 | 4x4 thin jagged shard flecks |

### star / flare

Nearest own: `star_flare_4pt, star_flare_6pt, glint_4x4, impact_flash_toon_4x4, heal_plus_glint`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 16892247104 | 8 | none | 0 / 0.5 / 1 | 14.15 | 0.12-0.6 | spiky starburst ring |
| 13903581452 | 6 | none | 0 | 4.4-12.1 (med 4.4) | 0.05-0.43 | four-point star sparkle |
| 15615341722 | 6 | none | 1 | 1.36 | 0.58-1.75 | four-point lens flare with long rays |
| 16504055084 | 6 | 2x2 @0.9732 | 1 | 19.52 | 0.13 | 2x2 spiky snowflake-star frames |
| 17391818367 | 6 | none | 0 | 0.98 | 0.25-1 | four-point flare with long rays |
| 7216852934 | 6 | none | 1 | 1 | 0.5 | small spiky burst core |

### rune / glyph / circle

Nearest own: `magic_circle_arcane / _tech / _sun, rune_glyphs_4x4`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 137684712495086 | 6 | none | -4 NEG(6) | 1.01-2.46 (med 1.57) | 1 | roman-numeral clock-face ring |
| 75751709312199 | 6 | none | 1 | 10 | 1.17 | blue rune circle with glyph ring |
| 115761594211230 | 4 | none | 0 | 1.22 | 0.6-0.8 | glowing orange square glyph |
| 113974948433764 | 3 | none | 1 | 1.17-4.05 (med 3.01) | 1 | thin circle with eight diamond markers |
| 92606481798283 | 3 | none | 1 | 2.93-4.56 (med 4.33) | 1 | ornate circle with diamond ornaments |

### petal / leaf / feather

Nearest own: `leaf_petal, feather`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 18815719751 | 1 | 2x2 @1 | -0.5 NEG(1) | 2.22 | 0.2-0.3 | 2x2 soft leaf / blade shapes |

### water / droplet

Nearest own: `droplet, bubble, water_splash_4x4`

No loadable reference texture with this label among the listed ones (none labelled, or all labelled ones failed preload).

### noise / cloud

Nearest own: `cloud_soft, dust_specks`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 105900768863906 | 34 | none | -0.9 NEG(34) | 2.59-6.14 (med 4.37) | 0.73-1.95 | glitter / dust speckle cloud |
| 619393574 | 34 | none | -0.8 NEG(34) | 2.07-4.91 (med 3.49) | 0.73-1.95 | photographic cumulus cloud |
| 18925205019 | 16 | none | 1 | beam w 3.98-6.22 | n/r | large smoke swirls |
| 5319761683 | 10 | none | 1 | beam w 4 | n/r | grey mirrored noise |
| 101987908821349 | 3 | none | 1 | beam w 29.1-30.53 | n/r | vertical glint / sparkle noise tile |

### beam strip

Nearest own: `energy_strip, plasma_strip, caustic_strip, holy_ray_strip, flame_strip, lightning_strip`

| id | uses | flip (fps) | LE min / med / max | peak size | life (s) | note |
|---|---|---|---|---|---|---|
| 16892471050 | 40 | none | 1 | beam w 0.05 | n/r | tall ragged-edged vertical band |
| 16892512753 | 40 | none | 1 | beam w 0.05 | n/r | soft vertical band |
| 18824145778 | 40 | none | 1 | beam w 1.3-3.4 | n/r | vertical water-caustic net |
| 107728113301604 | 32 | none | 1 | beam w 1.14 | n/r | wide tile of vertical wavy streaks |
| 16892453445 | 22 | none | 1 | beam w 1-2.2 | trail 0.5 | vertical flame / smoke strip |
| 113721094979137 | 20 | none | 1 | beam w 5-8 | n/r | two thin jagged vertical lines |

### trail strip

Nearest own: `trail_soft, trail_streaked, trail_flame, trail_tapered_toon, ice_trail_strip`

No loadable reference texture with this label among the listed ones (none labelled, or all labelled ones failed preload).

### gradient

Nearest own: `no plain gradient texture (soft_glow or light_pillar are the closest)`

No loadable reference texture with this label among the listed ones (none labelled, or all labelled ones failed preload).

## Table A: top 150 by uses

| id | uses | cls | flip (fps) | roots | LE min / med / max | peak size | life (s) | orient | colours | wall | status | visual label (wall sheet) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 14066311352 | 61 | PE | 4x4/8x8 @1,15 | Auras, Carnage, Lowerish_quality_vfx | 0 / 0 / 1 | 1.43-39.46 (med 1.43) | 0.2-1.63 | FC x30, VPar x28, VPerp x3 | #FF2F2F #F45CFF #EF9494 | wall_01 r1c1 | loads (verified 2026-12-05) | spark / dot cluster: 8x8 grid of tiny ticks/dots |
| 106048361727685 | 42 | Bm,PE | none | AquaticOpenSource, GlacticOpenSource | 0 / 0 / 1 | 0.19-0.37 (med 0.28); beam w 0.2 | 1-2 | VPar | #F56AFF #1E83FF #DB4BFF | wall_01 r1c2 | loads (verified 2026-12-05) | speedline / streak: thin pointed spindle with a bright core |
| 16892471050 | 40 | Bm | none | GlacticOpenSource | 1 | beam w 0.05 | n/r | n/r | #F56AFF | wall_01 r1c3 | loads (verified 2026-12-05) | beam strip: tall ragged-edged vertical band |
| 16892512753 | 40 | Bm | none | AquaticOpenSource | 1 | beam w 0.05 | n/r | n/r | #075EFF | wall_01 r1c4 | loads (verified 2026-12-05) | beam strip: soft vertical band |
| 18824145778 | 40 | Bm | none | AquaticOpenSource, GlacticOpenSource | 1 | beam w 1.3-3.4 | n/r | n/r | #075EFF #A850FF | wall_01 r1c5 | loads (verified 2026-12-05) | beam strip: vertical water-caustic net |
| 105900768863906 | 34 | PE | none | Love, VoidStorm | -0.9 NEG(34) | 2.59-6.14 (med 4.37) | 0.73-1.95 | VPar | #642551 #2B1E35 | wall_01 r1c6 | loads (verified 2026-12-05) | noise / cloud: glitter / dust speckle cloud |
| 13390196434 | 34 | PE | 4x4 @26.5368,10 | Love, VoidStorm | 0.5 | 1.4-4.46 (med 2.93) | 0.6-1.6 | VPar | #31230F #000000 | wall_01 r2c1 | loads (verified 2026-12-05) | other: 4x4 flipbook of short wavy squiggles |
| 14006773822 | 34 | PE | 4x4 @1.6535,0.6231 | Love, VoidStorm | -0.25 NEG(34) | 3.15-7.48 (med 5.32) | 0.7-1.85 | VPar | #31230F #000000 | wall_01 r2c2 | loads (verified 2026-12-05) | smoke flipbook: 4x4 small soft blobs |
| 16511790647 | 34 | PE | 8x8 @1.6535,0.6231 | Love, VoidStorm | 1.11 | 1.18-2.8 (med 1.99) | 0.76-2.03 | VPar | #31230F #000000 | wall_01 r2c3 | loads (verified 2026-12-05) | smoke flipbook: 8x8 small soft blobs |
| 18450596124 | 34 | PE | none | Love, VoidStorm | 1.11 | 0.59-2.8 (med 1.29) | 0.55-1.45 | VPar | #31230F #000000 | wall_01 r2c4 | loads (verified 2026-12-05) | spark / dot cluster: a few tiny dots |
| 619393574 | 34 | PE | none | Love, VoidStorm | -0.8 NEG(34) | 2.07-4.91 (med 3.49) | 0.73-1.95 | VPar | #31230F #000000 | wall_01 r2c5 | loads (verified 2026-12-05) | noise / cloud: photographic cumulus cloud |
| 8187308218 | 34 | PE | none | Love, VoidStorm | -0.7 / -0.5 / -0.5 NEG(34) | 1.66-4.42 (med 2.9) | 0.51-1.35 | VPar | #642551 #2B1E35 | wall_01 r2c6 | loads (verified 2026-12-05) | smoke puff: single white cloud puff |
| 87160246794036 | 34 | PE | none | Love, VoidStorm | 0.11 | 1.18-2.8 (med 1.99) | 0.7-1.85 | VPar | #31230F #000000 | wall_01 r3c1 | loads (verified 2026-12-05) | spark / dot cluster: sparse dots |
| 87834277333031 | 34 | PE | none | Love, VoidStorm | 2 | 2.71-6.42 (med 4.57) | 0.7-1.85 | VPar | #31230F #000000 | wall_01 r3c2 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, very faint sparse dots) |
| 87970239798298 | 34 | PE | none | Love, VoidStorm | 1.11 | 3.63-8.6 (med 6.11) | 0.7-1.85 | VPar | #31230F #000000 | wall_01 r3c3 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, very faint sparse dots) |
| 89816655384560 | 34 | PE | 4x4 @1.6535,0.6231 | Love, VoidStorm | -0.7 NEG(34) | 2.33-5.53 (med 3.93) | 0.66-1.74 | VPar | #5F2564 #231E35 | wall_01 r3c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 faint wisps |
| 9732664178 | 34 | PE | 4x4 @1.6535,0.6231 | Love, VoidStorm | 0.32 | 1.54-6.7 (med 3.23) | 0.7-1.85 | VPar | #31230F #000000 | wall_01 r3c5 | loads (verified 2026-12-05) | other: 4x4 thin curly wisps |
| 107728113301604 | 32 | Bm | none | R6 | 1 | beam w 1.14 | n/r | n/r | #5555FF | wall_01 r3c6 | loads (verified 2026-12-05) | beam strip: wide tile of vertical wavy streaks |
| 71361577926659 | 32 | PE | 4x4 @1 | Lowerish_quality_vfx | 1 | 0.27-1.1 (med 0.27) | 0.3-1.3 | FC | #FF2F2F #FF61DA | wall_01 r4c1 | loads (verified 2026-12-05) | other: 4x4 heart flipbook, outline hearts pink |
| 126302640718706 | 30 | PE | 4x4 @30 | Lowerish_quality_vfx | 0 / 0.5 / 1 | 0.5-0.7 (med 0.6) | 0.2-0.4 | FC | #000000 #FFFFFF | wall_01 r4c2 | loads (verified 2026-12-05) | smoke flipbook: 4x4 faint dark swirls |
| 13013256540 | 30 | PE | 4x4 @1 | KING, Lowerish_quality_vfx | -25 / 0 / 1 NEG(12) | 1.68-8.68 (med 2.81) | 0.1-1 | FC x23, VPar x7 | #FFC69E #000000 #FFC490 | wall_01 r4c3 | loads (verified 2026-12-05) | smoke flipbook: 4x4 white wispy puffs |
| 16503694665 | 30 | PE | 8x8 @30 | Lowerish_quality_vfx | -2 / -0.5 / 1 NEG(15) | 0.7 | 0.5-0.6 | FC | #FF20FF #000000 | wall_01 r4c4 | loads (verified 2026-12-05) | not readable on the wall |
| 16867567145 | 30 | PE | 4x4 @1 | Lowerish_quality_vfx | -1 NEG(30) | 0.77-1.54 (med 0.77) | 0.2-1 | VPar | #FF2F2F #F45CFF | wall_01 r4c5 | loads (verified 2026-12-05) | flame flipbook: 4x4 white jagged splash / flame frames |
| 10249842540 | 28 | PE | none | Lowerish_quality_vfx | 0 | 0.88 | 0.4-0.6 | FC | #FFF7F8 | wall_01 r4c6 | loads (verified 2026-12-05) | other: solid green silhouette (tint mask) |
| 13997926164 | 22 | PE | 4x4 @1 | ModelChara | -1.75 / -1.75 / -0.5 NEG(22) | 3.78-5.84 (med 4.98) | 0.2-0.55 | VPar | #FF4949 #822525 #671D1D | wall_02 r1c1 | loads (verified 2026-12-05) | flame flipbook: 4x4 jagged flame sprites |
| 16892453445 | 22 | Bm,Tr | none | GlacticOpenSource | 1 | beam w 1-2.2 | trail 0.5 | n/r | #E357FF #F781FF | wall_02 r1c2 | loads (verified 2026-12-05) | beam strip: vertical flame / smoke strip |
| 113721094979137 | 20 | Bm | none | GlacticOpenSource | 1 | beam w 5-8 | n/r | n/r | #A850FF | wall_02 r1c3 | loads (verified 2026-12-05) | beam strip: two thin jagged vertical lines |
| 12251461261 | 20 | Bm | none | GlacticOpenSource | 1 | beam w 5-10 | n/r | n/r | #BA6CFF | wall_02 r1c4 | loads (verified 2026-12-05) | beam strip: soft vertical smoke streak |
| 1246346065 | 20 | Bm | none | AquaticOpenSource | 1 | beam w 2.4-5.5 | n/r | n/r | #075EFF | wall_02 r1c5 | loads (verified 2026-12-05) | beam strip: bright braided vertical strands |
| 11534281007 | 19 | PE | 4x4 @1 | Lowerish_quality_vfx | 0 | 0.81-2.25 (med 0.81) | 0.4-1.35 | FC | #000000 | wall_02 r1c6 | loads (verified 2026-12-05) | smoke flipbook: 4x4 comma-shaped white blots |
| 139071870446239 | 18 | PE | none | Model | 1 | 9.13-12.93 (med 12.93) | 0.47-1 | VPerp | #1F1F1F | wall_02 r2c1 | loads (verified 2026-12-05) | ring: thin swirling ring |
| 14687560696 | 18 | PE | 4x4 @5.9437,6.051 | Lowerish_quality_vfx, Model | -1 / -1 / 1 NEG(11) | 3.25-30.18 (med 8.63) | 0.14-4 | VPerp | #719CFF #7F0000 #FF7D27 | wall_02 r2c2 | did not load, do not use | not readable on the wall |
| 11799607237 | 16 | PE | 8x8 @1 | KING, MainExplosion, blue_arzie +1 | 0 / 0.2 / 0.7 | 2.34-17.42 (med 5) | 0.4-2.4 | FC x15, VPar x1 | #FFC490 #FFFFFF #3D44FF | wall_02 r2c3 | loads (verified 2026-12-05) | smoke flipbook: 8x8 small puffs |
| 138209242993782 | 16 | PE | 4x4 @1 | Lowerish_quality_vfx | -14 / 0 / 0 NEG(2) | 0.6-1.01 (med 0.6) | 0.25-0.75 | FC | #1121FF #1D46FF | wall_02 r2c4 | loads (verified 2026-12-05) | other: 4x4 splash / blot flipbook |
| 17323225068 | 16 | PE | 4x4 @0.9732,1 | Model, ModelChara | -0.5 / 1 / 1 NEG(4) | 5.24-26.31 (med 15.66) | 0.23-0.5 | VPerp x12, VPar x4 | #3271FF #FF3030 | wall_02 r2c5 | loads (verified 2026-12-05) | ring: 4x4 small broken dotted rings |
| 18925205019 | 16 | Bm | none | Lowerish_quality_vfx | 1 | beam w 3.98-6.22 | n/r | n/r | #8741FF | wall_02 r2c6 | loads (verified 2026-12-05) | noise / cloud: large smoke swirls |
| 8089467613 | 16 | Bm | none | Lowerish_quality_vfx | 1 | beam w 3.98-6.22 | n/r | n/r | #8741FF | wall_02 r3c1 | loads (verified 2026-12-05) | beam strip: thin outlined looping vertical lines |
| 91804963265247 | 16 | PE | 4x4 @1 | Lowerish_quality_vfx | 0 | 0.3-0.51 (med 0.3) | 0.25-0.75 | FC | #792BFF | wall_02 r3c2 | loads (verified 2026-12-05) | slash flipbook: 4x4 small diagonal swooshes |
| 16010698693 | 15 | PE | 4x4 @1 | Lowerish_quality_vfx | -1 / 0 / 0 NEG(1) | 2.82-4.78 (med 2.82) | 0.25-0.75 | FC | #1736FF | wall_02 r3c3 | loads (verified 2026-12-05) | shard / debris: 4x4 small triangular shards |
| 16879789169 | 14 | PE | none | Fireball, Lowerish_quality_vfx | 0 / 1 / 1 | 5.81-92.51 (med 7.26) | 0.1-1 | FC x11, VPerp x3 | #FF743D #FF6A2F #7D3CFF | wall_02 r3c4 | loads (verified 2026-12-05) | soft glow: round soft blob |
| 17334135713 | 14 | PE | none | Auras, Model | 1 | 0.97-3.61 (med 1.04) | 0.37-1.5 | FC x12, VPar x2 | #364862 #6D9AFF #FF1F40 | wall_02 r3c5 | loads (verified 2026-12-05) | spark / dot cluster: single tiny dot, off-centre |
| 104922764134050 | 12 | PE | 4x4 @1.1426,1.75 | Model | 0 | 23.64-34.61 (med 29.13) | 0.45-1.48 | VPerp | #719CFF | wall_02 r3c6 | loads (verified 2026-12-05) | slash flipbook: 4x4 crescent frames shrinking |
| 12386378844 | 12 | PE | none | JoyboyUser, Model | 1 | 1.04-1.5 (med 1.27) | 0.4-1 | FC | #FFFFFF #6D9AFF | wall_02 r4c1 | loads (verified 2026-12-05) | hard glow / core: small bright dot with soft halo |
| 131290109763904 | 12 | PE | 8x8 @21.0971 | Model | 1 | 10.68-25 (med 17.84) | 0.35-0.88 | VPar | #1F2730 #252F59 | wall_02 r4c2 | loads (verified 2026-12-05) | spark / dot cluster: 8x8 tiny sparks |
| 14850595833 | 12 | PE | none | Model | 0 | 10.26-15.7 (med 12.98) | 0.57-1.28 | VPerp | #B0D1FF | wall_02 r4c3 | loads (verified 2026-12-05) | ring: broken thin ring arcs |
| 15269685466 | 12 | PE | none | Model | 1 | 21.28-23.64 (med 22.46) | 0.07-0.36 | VPerp | #719CFF | wall_02 r4c4 | loads (verified 2026-12-05) | ring: thin broken ring |
| 73249515680342 | 12 | PE | 4x4 @1.0283,1.575 | Model | 0 | 28.61-38.08 (med 33.34) | 0.49-1.64 | VPerp | #719CFF | wall_02 r4c5 | loads (verified 2026-12-05) | ring: 4x4 small swirling ring frames |
| 7922645282 | 12 | PE | none | Model | 1 | 0.61 | 0.58-1.75 | VPar | #364862 | wall_02 r4c6 | loads (verified 2026-12-05) | hard glow / core: bright disc with soft edge |
| 12104767407 | 11 | PE | none | Carnage, Model | -5 / 1 / 1 NEG(5) | 9.65-27 (med 9.65) | 0.4-0.51 | VPerp | #1F1F1F #000000 | wall_03 r1c1 | loads (verified 2026-12-05) | slash crescent: large crescent streak |
| 14727016281 | 11 | PE | 8x8 @1 | KING, blue_arzie, pruple_arzie | 0 | 2.34-12 (med 2.34) | 0.4-1.5 | FC x6, VPar x5 | #FFB070 #3D44FF #0A102B | wall_03 r1c2 | loads (verified 2026-12-05) | smoke flipbook: 8x8 faint tiny specks |
| 6673021984 | 11 | PE | none | Auras, Carnage, JoyboyUser | 0 / 1 / 1 | 1.5-39.46 (med 1.5) | 0.05-1.63 | FC x6, VPerp x5 | #FFFFFF #E63E3E #EF9494 | wall_03 r1c3 | loads (verified 2026-12-05) | soft glow: wide soft glow |
| 13463779259 | 10 | PE | none | ModelChara | 0.7 / 1 / 1 | 4.91-7.99 (med 6.35) | 0.1-0.4 | VPerp x6, VPar x4 | #FFFFFF | wall_03 r1c4 | loads (verified 2026-12-05) | ring: beaded ring with four spikes |
| 1525327413 | 10 | PE | none | Carnage | -3 NEG(10) | 2.64-7.54 (med 2.69) | 2.04 | FC | #E65151 | wall_03 r1c5 | loads (verified 2026-12-05) | smoke puff: textured smoke puff |
| 16503813045 | 10 | PE | 8x8 @29.3799,0.9793 | Carnage | -15 / 1 / 1 NEG(2) | 2-20 (med 2) | 1.02 | FC | #E65C5C #E66767 | wall_03 r1c6 | loads (verified 2026-12-05) | smoke flipbook: 8x8 small puffs |
| 5319761683 | 10 | Bm | none | Lowerish_quality_vfx | 1 | beam w 4 | n/r | n/r | #FF19FB | wall_03 r2c1 | loads (verified 2026-12-05) | noise / cloud: grey mirrored noise |
| 93738574134166 | 10 | PE | 4x4 @1.44 | ModelChara | -2 / -0.75 / -0.5 NEG(10) | 5.62-12.98 (med 9.06) | 0.12-0.2 | VPar | #FF4949 #220A0A #FF5A4E | wall_03 r2c2 | loads (verified 2026-12-05) | other: 4x4 small vertical flick shapes |
| 11866455263 | 8 | PE | 4x4/2x2 @15,0.9793 | Auras, Carnage | -3 / 0.5 / 0.5 NEG(2) | 11.7-39.46 (med 22.79) | 0.51-1.23 | VPerp x6, FC x2 | #EF9494 #798EEB #E60000 | wall_03 r2c3 | loads (verified 2026-12-05) | ring: rough rings of dots in flipbook |
| 122460061985642 | 8 | PE | none | Auras, Carnage | -5 / 0 / 0 NEG(2) | 20-32.28 (med 22.15) | 0.51-1.33 | VPerp | #E64242 #EF9494 #798EEB | wall_03 r2c4 | loads (verified 2026-12-05) | slash crescent: thin crescent ring arc |
| 124005197513236 | 8 | PE | none | blue_arzie, pruple_arzie | 0.6 | 1.5-1.83 (med 1.67) | 0.4-1 | VPar | #3D44FF #3E45FF #0A102B | wall_03 r2c5 | loads (verified 2026-12-05) | soft glow: small off-centre soft dot |
| 125283151882051 | 8 | Bm | none | Lowerish_quality_vfx | 0 | beam w 1 | n/r | n/r | #FF7E22 | wall_03 r2c6 | loads (verified 2026-12-05) | lightning / arc: twisting white ribbon strip |
| 136724319117686 | 8 | PE | none | Lowerish_quality_vfx | 0 | 0.65-1.4 (med 0.96) | 1 | VPerp | #62FFBE | wall_03 r3c1 | loads (verified 2026-12-05) | other: white capsule bar with dark cap |
| 13743483729 | 8 | PE | 4x4 @24.4832 | Carnage | -3 / 0 / 1 NEG(1) | 0.75-1.12 (med 1.12) | 0.31-1.02 | VPar | #E64C4C #E64F4F | wall_03 r3c2 | loads (verified 2026-12-05) | slash flipbook: 4x4 white swoosh frames |
| 13778319879 | 8 | PE | 4x4 @29.3799,0.9793 | Carnage | -5 / -2.5 / 1 NEG(4) | 50.62-70 (med 56.67) | 0.71 | FCWU x6, VPar x2 | #E63030 | wall_03 r3c3 | loads (verified 2026-12-05) | other: 4x4 white blots and splats |
| 15828867903 | 8 | PE | 4x4 @1 | Lowerish_quality_vfx | -1 / -0.5 / 0 NEG(4) | 7.54-18.01 (med 11.68) | 1-2 | VPar | #000000 #8E72FF #52FFCB | wall_03 r3c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 faint dust puffs |
| 16892247104 | 8 | PE | none | blue_arzie, pruple_arzie | 0 / 0.5 / 1 | 14.15 | 0.12-0.6 | VPerp | #FFFFFF #3D44FF #0A102B | wall_03 r3c5 | loads (verified 2026-12-05) | star / flare: spiky starburst ring |
| 8030760338 | 8 | PE | none | R6 | 1 | 0.11 | 1 | FCWU | #AF46FF | wall_03 r3c6 | loads (verified 2026-12-05) | hard glow / core: small bright dot |
| 81379213185698 | 8 | PE | 8x8 @43.2 | R6 | 1 | 1.64 | 0.5 | FC | #AF46FF | wall_03 r4c1 | loads (verified 2026-12-05) | not readable on the wall |
| 93312079157280 | 8 | PE | 4x4 @1 | Lowerish_quality_vfx | -1 NEG(8) | 1.2-1.44 (med 1.32) | 0.1-0.15 | FCWU | #FF2222 #000000 | wall_03 r4c2 | loads (verified 2026-12-05) | flame flipbook: 4x4 white jagged peaks |
| 15333825012 | 7 | PE | 4x4 @1 | Lowerish_quality_vfx | -3 / -3 / 0 NEG(6) | 2.1-5.79 (med 2.1) | 0.1-0.5 | FC | #FFC69E #7B39FF #683AFF | wall_03 r4c3 | loads (verified 2026-12-05) | smoke flipbook: 4x4 faint dark wisps |
| 15394194008 | 7 | PE | none | KING | 0 | 0.78-1.16 (med 0.78) | 0.4-1.2 | VPar | #FFC490 | wall_03 r4c4 | loads (verified 2026-12-05) | soft glow: small soft dot |
| 1849531275 | 7 | Bm | none | Lowerish_quality_vfx | 1 | beam w 1.5-6 | n/r | n/r | #FF55FF | wall_03 r4c5 | loads (verified 2026-12-05) | beam strip: thin vertical streak |
| 18919601682 | 7 | Tr | none | Trail_Pack | 0 | n/r | trail 1 | n/r | #FF0000 #4184FF #FF55FF | wall_03 r4c6 | loads (verified 2026-12-05) | beam strip: multi-colour (pink/blue) spiky strip |
| 6045867277 | 7 | Bm | none | Lowerish_quality_vfx | 1 | beam w 2.5-5 | n/r | n/r | #00AA00 | wall_04 r1c1 | loads (verified 2026-12-05) | beam strip: vertical smoke-wisp tile |
| 7451746284 | 7 | PE | none | Lowerish_quality_vfx | 1 | 0.9-10 (med 0.9) | 0.4-3 | FC | #3BFF05 #55FF00 | wall_04 r1c2 | loads (verified 2026-12-05) | smoke puff: bright swirled smoke / cloud puff |
| 7673945506 | 7 | Bm | none | Lowerish_quality_vfx | 1 | beam w 1.5-6 | n/r | n/r | #55AAFF | wall_04 r1c3 | loads (verified 2026-12-05) | smoke puff: grey smoke puff |
| 85206115924515 | 7 | PE | 8x8 @1 | KING | 0 / 0 / 1 | 2.81-24.09 (med 2.81) | 0.1-1 | FC x6, FCWU x1 | #FFC490 #FFB46A | wall_04 r1c4 | loads (verified 2026-12-05) | not readable on the wall |
| 96084176893980 | 7 | PE | none | Orb, R6 | 1 | 0.18-1 (med 0.18) | 1-2 | FC x6, VPerp x1 | #AF46FF | wall_04 r1c5 | loads (verified 2026-12-05) | other: white square frame outline (HUD-like) |
| 10198439352 | 6 | PE | 4x4 @54.8867 | Model | 1 | 70.16 | 0.06-0.12 | VPerp | #32495F | wall_04 r1c6 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 small star sparks |
| 104334902927330 | 6 | PE | 4x4 @21.0971 | Model | 1 | 10.68 | 0.35-0.88 | VPar | #171A2A | wall_04 r2c1 | loads (verified 2026-12-05) | other: 4x4 white splash blots |
| 10741166746 | 6 | PE | none | Lowerish_quality_vfx | 1 | 0.62 | 0.35 | FC | #FFFFFF | wall_04 r2c2 | loads (verified 2026-12-05) | shard / debris: spiky shard starburst |
| 108744013363855 | 6 | PE | 4x4 @30 | ModelChara | 0 | 6.65-7.54 (med 7.54) | 0.65-0.71 | VPar | #FFFFFF #3F1212 | wall_04 r2c3 | loads (verified 2026-12-05) | smoke flipbook: 4x4 small puffy rings |
| 109920824813240 | 6 | PE | 4x4 @0.9732 | Model | 1 | 26.31 | 0.5 | VPerp | #3271FF | wall_04 r2c4 | loads (verified 2026-12-05) | other: 4x4 orb with crescent rim frames |
| 11037067793 | 6 | PE | none | Model | 1 | 25.61 | 0.15-0.74 | VPerp | #3271FF | wall_04 r2c5 | loads (verified 2026-12-05) | ring: thin soft ring arc |
| 110811012355416 | 6 | Bm | none | Lowerish_quality_vfx | 1 | beam w 6.64-8.71 | n/r | n/r | #8731FF | wall_04 r2c6 | loads (verified 2026-12-05) | other: grid with corner brackets (HUD-like) |
| 11448304274 | 6 | PE | none | Model | 1 | 2.1 | 0.14-0.56 | VPar | #719CFF | wall_04 r3c1 | loads (verified 2026-12-05) | hard glow / core: bright soft disc. Reported by the demo 5 builder: the dot is drawn about half a width off the centre of its square, so a particle sits beside its emitter (seen as stray blobs in `captures/demos/DEMO-PROJECTILE/d5rb_*`, `d5rc_*`); not re-measured on the texture itself. Centre-critical layers: use 12386378844 or another core |
| 117696782406615 | 6 | PE | 4x4 @0.9732 | Model | 1 | 18.89 | 0.5 | FC | #3271FF | wall_04 r3c2 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 sparse small spark shapes |
| 11808623574 | 6 | PE | none | Model | 1 | 11.94 | 0.58-0.88 | VPar | #32495F | wall_04 r3c3 | loads (verified 2026-12-05) | smoke puff: faint dark smoke puff |
| 11827778171 | 6 | PE | 4x4 @0,30 | ModelChara | 0 | 3.79-4.13 (med 3.85) | 0.6-0.85 | FC x4, VPar x2 | #FFFFFF #3F1212 | wall_04 r3c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 thick white puff blots |
| 118422915306523 | 6 | PE | 4x4 @21.0971 | Model | 1 | 10.68 | 0.35-0.88 | VPar | #252F59 | wall_04 r3c5 | loads (verified 2026-12-05) | flame flipbook: 4x4 small upward flame wisps |
| 119057920510209 | 6 | PE | 4x4 @0.9732 | Model | 1 | 18.71 | 0.28 | FC | #3271FF | wall_04 r3c6 | loads (verified 2026-12-05) | ring: 4x4 thin ring frames |
| 120113319582099 | 6 | PE | 8x8 @1 | JoyboyUser | 1 | 1 | 0.5 | FC | #FFFFFF | wall_04 r4c1 | loads (verified 2026-12-05) | smoke flipbook: 8x8 small puff frames |
| 12363816474 | 6 | PE | none | Carnage | -0.5 NEG(6) | 0.94 | 0.31 | VPar | #E68181 | wall_04 r4c2 | loads (verified 2026-12-05) | speedline / streak: thin vertical spindle glow |
| 12386363554 | 6 | PE | none | JoyboyUser | 1 | 0.5 | 1 | FC | #FFFFFF | wall_04 r4c3 | loads (verified 2026-12-05) | spark / dot cluster: scattered small dots |
| 12402897209 | 6 | PE | none | Model | 1 | 12.1 | 0.47-0.82 | VPerp | #111111 | wall_04 r4c4 | loads (verified 2026-12-05) | ring: soft ring with radial fringe |
| 124284659328694 | 6 | PE | 4x4 @15,14.6899 | Auras, Carnage | 1 | 13.13-39.46 (med 20.02) | 1.4-1.63 | VPerp | #EF9494 #798EEB #E63E3E | wall_04 r4c5 | loads (verified 2026-12-05) | not readable on the wall |
| 125523015121474 | 6 | PE | none | Model | 1 | 5.94 | 0.29-0.58 | VPar | #3E5865 | wall_04 r4c6 | loads (verified 2026-12-05) | not readable on the wall |
| 127136593142768 | 6 | PE | none | Model | -1 NEG(6) | 11.61 | 0.08 | VPerp | #719CFF | wall_05 r1c1 | loads (verified 2026-12-05) | shard / debris: jagged shard burst |
| 1315202524 | 6 | PE | none | ModelChara | -0.25 NEG(6) | 3.28 | 0.43 | VPar | #FF4242 #FF3030 | wall_05 r1c2 | loads (verified 2026-12-05) | speedline / streak: thin vertical streak |
| 133411381307965 | 6 | PE | none | JoyboyUser | 1 | 0.5 | 1 | FC | #FFFFFF | wall_05 r1c3 | loads (verified 2026-12-05) | not readable on the wall |
| 133650067075481 | 6 | PE | none | Model | 1 | 26.72 | 0.1-0.21 | VPerp | #719CFF | wall_05 r1c4 | loads (verified 2026-12-05) | shockwave ring: crisp ring with ragged outer fringe |
| 133891493735697 | 6 | PE | 4x4 @0.9732 | Model | 1 | 16.27 | 0.28 | FC | #3271FF | wall_05 r1c5 | loads (verified 2026-12-05) | ring: 4x4 broken ring frames |
| 134022882058457 | 6 | PE | 4x4 @3.3339 | Model | 1 | 7.09 | 0.26-0.53 | VPar | #719CFF | wall_05 r1c6 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 small burst sparks |
| 135579750139927 | 6 | PE | 4x4 @1 | KING | 0 | 1.42 | 0.4-1.2 | VPar | #FFC490 | wall_05 r2c1 | loads (verified 2026-12-05) | smoke flipbook: 4x4 grey wisps |
| 136379031693924 | 6 | PE | none | Model | 1 | 9.13 | 1 | VPerp | #1F1F1F | wall_05 r2c2 | loads (verified 2026-12-05) | ring: thin soft swirling ring |
| 13734357071 | 6 | PE | 4x4 @1 | JoyboyUser | 1 | 1 | 0.5 | FC | #FFFFFF | wall_05 r2c3 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 tiny burst sparks |
| 137684712495086 | 6 | PE | none | Lowerish_quality_vfx | -4 NEG(6) | 1.01-2.46 (med 1.57) | 1 | VPerp | #FF9345 #FF2327 | wall_05 r2c4 | loads (verified 2026-12-05) | rune / glyph / circle: roman-numeral clock-face ring |
| 138231890129613 | 6 | PE | 4x4 @0.5515 | Model | 0 | 6.71 | 1.79-3.35 | FC | #B0D1FF | wall_05 r2c5 | loads (verified 2026-12-05) | explosion flipbook: 4x4 white fire-puff blobs |
| 13903581452 | 6 | PE | none | ModelChara | 0 | 4.4-12.1 (med 4.4) | 0.05-0.43 | VPar | #FF4949 #320E0E | wall_05 r2c6 | loads (verified 2026-12-05) | star / flare: four-point star sparkle |
| 139155895206805 | 6 | PE | none | Lowerish_quality_vfx | -4 NEG(6) | 1.77-4.32 (med 2.76) | 1-3 | VPerp | #000000 | wall_05 r3c1 | loads (verified 2026-12-05) | other: single thin flame tongue |
| 14005903992 | 6 | PE | 4x4 @1.3883 | Model | 1 | 9.97 | 0.14-0.8 | VPar | #719CFF | wall_05 r3c2 | loads (verified 2026-12-05) | slash flipbook: 4x4 curved swoosh frames |
| 14045123768 | 6 | PE | none | Model | 0 | 21.04 | 0.14-0.27 | FC | #719CFF | wall_05 r3c3 | loads (verified 2026-12-05) | soft glow: large soft glow |
| 14148906175 | 6 | PE | 4x4 @1.7616 | Model | 0 | 9.12 | 0.57-0.65 | FC | #B0D1FF | wall_05 r3c4 | loads (verified 2026-12-05) | slash flipbook: 4x4 soft comma-curve swooshes |
| 14550142746 | 6 | PE | 4x4 @1 | JoyboyUser | 1 | 1 | 0.5 | FC | #FFFFFF | wall_05 r3c5 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 small bursts |
| 15239406796 | 6 | PE | 4x4 @7.0465 | Model | 0 | 24.55 | 1.11 | VPerp | #B0D1FF | wall_05 r3c6 | loads (verified 2026-12-05) | ring: 4x4 dotted ring frames |
| 15254061120 | 6 | PE | none | Model | 1 | 11.26 | 0.57-0.91 | VPerp | #B0D1FF | wall_05 r4c1 | loads (verified 2026-12-05) | ring: thin broken ring arcs |
| 15260260827 | 6 | PE | none | Model | 1 | 3.61 | 1.5 | FC | #425776 | wall_05 r4c2 | loads (verified 2026-12-05) | spark / dot cluster: single tiny dot |
| 15268229875 | 6 | PE | none | Model | 1 | 10.68 | 0.35-0.88 | VPar | #32495F | wall_05 r4c3 | loads (verified 2026-12-05) | speedline / streak: soft vertical teardrop glow |
| 15304302923 | 6 | PE | 4x4 @4.7641 | Model | -1 NEG(6) | 13.22 | 0.27-0.41 | VPerp | #719CFF | wall_05 r4c4 | loads (verified 2026-12-05) | ring: 4x4 dotted ring frames |
| 15394198783 | 6 | PE | none | Model | 1 | 6.03 | 0.29-0.58 | FC | #344860 | wall_05 r4c5 | loads (verified 2026-12-05) | not readable on the wall |
| 15615341722 | 6 | PE | none | Model | 1 | 1.36 | 0.58-1.75 | VPar | #32495F | wall_05 r4c6 | loads (verified 2026-12-05) | star / flare: four-point lens flare with long rays |
| 16171528032 | 6 | PE | none | Model | 1 | 1.04 | 0.46-0.99 | FC | #6D9AFF | wall_06 r1c1 | loads (verified 2026-12-05) | hard glow / core: small bright dot, off-centre |
| 16504055084 | 6 | PE | 2x2 @0.9732 | Model | 1 | 19.52 | 0.13 | VPerp | #3271FF | wall_06 r1c2 | loads (verified 2026-12-05) | star / flare: 2x2 spiky snowflake-star frames |
| 16846986401 | 6 | PE | 4x4 @1 | JoyboyUser | 1 | 1 | 0.5 | FC | #FFFFFF | wall_06 r1c3 | loads (verified 2026-12-05) | slash flipbook: 4x4 curled swoosh frames |
| 16867387523 | 6 | PE | 4x4 @4.681 | Model | 0 | 7.63 | 0.26-0.43 | FC | #B0D1FF | wall_06 r1c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 white puff / splash blots |
| 16867447521 | 6 | PE | 4x4 @4.681 | Model | 0 | 7.63 | 0.26-0.43 | FC | #B0D1FF | wall_06 r1c5 | loads (verified 2026-12-05) | flame flipbook: 4x4 small flame blobs |
| 16867490141 | 6 | PE | 4x4 @21.0971 | Model | 1 | 10.68 | 0.35-0.88 | VPar | #1F2730 | wall_06 r1c6 | loads (verified 2026-12-05) | smoke flipbook: 4x4 faint puffs |
| 16879840263 | 6 | PE | none | Model | 0 | 11.04 | 0.58-0.88 | VPar | #252F59 | wall_06 r2c1 | loads (verified 2026-12-05) | speedline / streak: thin vertical spindle |
| 17391818367 | 6 | PE | none | JoyboyUser | 0 | 0.98 | 0.25-1 | FC | #FFFFFF | wall_06 r2c2 | loads (verified 2026-12-05) | star / flare: four-point flare with long rays |
| 17409991165 | 6 | PE | none | Model | 1 | 27.29 | 0.37-0.46 | VPerp | #719CFF | wall_06 r2c3 | loads (verified 2026-12-05) | ring: thin broken ring |
| 17865388433 | 6 | PE | 4x4 @2.3509 | Model | 1 | 20.31 | 0.22-1.05 | FC | #719CFF | wall_06 r2c4 | loads (verified 2026-12-05) | not readable on the wall |
| 18568378162 | 6 | Tr | none | Trail_Pack | 0 | n/r | trail 1 | n/r | #FF2F2F #761B8D | wall_06 r2c5 | loads (verified 2026-12-05) | other: ragged white vertical blob silhouette |
| 18952237905 | 6 | Bm | none | Lowerish_quality_vfx | 0 | beam w 3.28-6.14 | n/r | n/r | #4F14FF | wall_06 r2c6 | loads (verified 2026-12-05) | lightning / arc: thin wiggly vertical line pair |
| 4787159578 | 6 | PE | none | Lowerish_quality_vfx | 1 | 0.38 | 0.35 | FC | #FFFFFF | wall_06 r3c1 | loads (verified 2026-12-05) | explosion flipbook: large splash / dust burst |
| 6091474388 | 6 | Bm | none | Lowerish_quality_vfx | 1 | beam w 1.5-2 | n/r | n/r | #FFFFFF | wall_06 r3c2 | loads (verified 2026-12-05) | beam strip: vertical scratchy streak tile |
| 7216852934 | 6 | PE | none | Lowerish_quality_vfx | 1 | 1 | 0.5 | FC | #FFFFFF | wall_06 r3c3 | loads (verified 2026-12-05) | star / flare: small spiky burst core |
| 7394759196 | 6 | PE | none | Model | 0.6 | 21.25 | 0.4-0.85 | VPerp | #B0D1FF | wall_06 r3c4 | loads (verified 2026-12-05) | slash crescent: thin crescent ring |
| 75751709312199 | 6 | PE | none | Model | 1 | 10 | 1.17 | VPerp | #252F59 | wall_06 r3c5 | loads (verified 2026-12-05) | rune / glyph / circle: blue rune circle with glyph ring |
| 76951334461630 | 6 | PE | 8x8 @1 | Lowerish_quality_vfx | 0 | 3.62-13.27 (med 5.44) | 1-2 | VPerp | #FFBF66 #92BCFF #83EEEF | wall_06 r3c6 | loads (verified 2026-12-05) | not readable on the wall |
| 8214517543 | 6 | PE | none | Lowerish_quality_vfx | 1 | 0.5 | 0.5 | FC | #FFAAFF | wall_06 r4c1 | loads (verified 2026-12-05) | star / flare: soft radial starburst |
| 8285438061 | 6 | PE | none | Lowerish_quality_vfx | 3 | 0.5 | 0.35 | VPar | #FFFFFF | wall_06 r4c2 | loads (verified 2026-12-05) | flame flipbook: single large flame silhouette |
| 88437270828540 | 6 | PE | none | Model | 0 | 21.03 | 0.06-0.12 | VPerp | #719CFF | wall_06 r4c3 | loads (verified 2026-12-05) | shockwave ring: soft ring with radial fringe |
| 88936670919318 | 6 | PE | none | JoyboyUser | 1 | 0.35 | 1 | FC | #FFFFFF | wall_06 r4c4 | loads (verified 2026-12-05) | ring: soft donut glow |
| 9163249315 | 6 | PE | none | Model | 0.6 | 12.99 | 0.4-0.85 | VPerp | #B0D1FF | wall_06 r4c5 | loads (verified 2026-12-05) | not readable on the wall |
| 92158933214414 | 6 | PE | 4x4 @2.5318 | Model | -0.5 NEG(6) | 17.6 | 0.51-0.77 | VPerp | #719CFF | wall_06 r4c6 | loads (verified 2026-12-05) | ring: 4x4 small swirl ring frames |
| 92176991886542 | 6 | PE | 4x4 @4.4374 | Model | -1 NEG(6) | 7.09 | 0.2-0.4 | FC | #719CFF | wall_07 r1c1 | loads (verified 2026-12-05) | slash flipbook: 4x4 curled swoosh frames |
| 96092264894202 | 6 | PE | none | Model | 0 | 4.14 | 1.24-2.98 | FC | #B0D1FF | wall_07 r1c2 | loads (verified 2026-12-05) | smoke puff: textured smoke puff |
| 9841245292 | 6 | PE | none | JoyboyUser | 1 | 0.5 | 1 | FC | #FFFFFF | wall_07 r1c3 | loads (verified 2026-12-05) | smoke puff: faint wispy smoke |
| rbxasset://textures/face.png | 6 | Dc | none | Auras, Carnage, JoyboyUser +2 | n/r | n/r | n/r | n/r | #FFFFFF | wall_07 r1c4 | engine built-in (not a pack asset) | other: Roblox built-in smiley face (engine asset, not VFX) |
| 110017652984281 | 5 | PE | 4x4 @15,14.6899 | Auras, Carnage, Love +1 | 0.5 | 1.67-39.46 (med 20.02) | 0.3-1.33 | VPerp | #EF9494 #798EEB #E63E3E | wall_07 r1c5 | loads (verified 2026-12-05) | ring: 4x4 small dotted ring frames |
| 110491563550813 | 5 | PE | 8x8 @1 | AquaticOpenSource | 1 | 0.93 | 2 | FC | #1E83FF | wall_07 r1c6 | loads (verified 2026-12-05) | smoke flipbook: 8x8 small plasma blobs |

## Table B: textures of the priority effects (ModelChara, Love, VoidStorm, Orb, Fireball) that are not in the top 150

105 textures, ordered by uses. Roots column shows every root; check `priority_roots` in the JSON for which priority effect uses it.

| id | uses | cls | flip (fps) | roots | LE min / med / max | peak size | life (s) | orient | colours | wall | status | visual label (wall sheet) |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 12758468376 | 5 | PE | 4x4 @1,1.0987 | Love, Lowerish_quality_vfx | 0 / 1 / 1 | 1-10 (med 2.12) | 1.82-2 | FC | #AA0000 #FFAAFF #FFFFFF | wall_07 r2c4 | loads (verified 2026-12-05) | other: 4x4 heart flipbook, white |
| 13387960381 | 5 | PE | none | Carnage, Love | -5 / -5 / 0 NEG(4) | 3.42-16.25 (med 9.12) | 0.71-1.78 | FC x2, FCWU x2, VPar x1 | #E63030 #C91AA5 | wall_07 r2c6 | loads (verified 2026-12-05) | hard glow / core: hard-edged white disc |
| 7216852031 | 5 | PE | none | Carnage, Orb, R6 | -10 / -4 / 0 NEG(3) | 7.36-27 (med 9.02) | 0.51-1.01 | FC x4, VPerp x1 | #AF46FF #E65757 | wall_07 r4c2 | loads (verified 2026-12-05) | smoke puff: textured dark smoke puff |
| 115761594211230 | 4 | PE | none | ModelChara | 0 | 1.22 | 0.6-0.8 | FC | #FFFFFF | wall_08 r1c4 | loads (verified 2026-12-05) | rune / glyph / circle: glowing orange square glyph |
| 11858203067 | 4 | PE | 4x4 @0.6596 | Love | -3 / -1.4 / 0.2 NEG(2) | 5.45-16.02 (med 13.46) | 0.52-0.91 | VPar x2, FC x2 | #FF41D2 #C91AA5 | wall_08 r1c5 | loads (verified 2026-12-05) | smoke flipbook: 4x4 textured white puff blots |
| 12713358087 | 4 | PE | none | Orb, R6 | 1 | 4.12-6.5 (med 5.33) | 0.5-2 | VPerp | #767AAD #AF46FF | wall_08 r3c1 | loads (verified 2026-12-05) | slash crescent: thin crescent arc |
| 134295741902620 | 4 | PE | none | ModelChara | -3 / -2.5 / -2 NEG(4) | 1.31-1.44 (med 1.37) | 0.53-0.72 | FC | #FF5A4E #FF3D3D | wall_08 r3c3 | loads (verified 2026-12-05) | soft glow: small soft dot |
| 14919880888 | 4 | PE | 4x4 @1,0.6596 | Love, Lowerish_quality_vfx | 1 | 4.63-24.22 (med 4.63) | 0.5-1 | FC | #C91AA5 #709DFF #FF578C | wall_08 r3c6 | loads (verified 2026-12-05) | smoke flipbook: 4x4 dark soft puffs |
| 16877853821 | 4 | PE | 4x4 @1 | Orb, R6 | 1 | 0.77-3.99 (med 3.43) | 1 | FC x2, VPerp x2 | #AF46FF | wall_09 r1c2 | loads (verified 2026-12-05) | ring: 4x4 faint arc-segment rings |
| 8733226116 | 4 | PE | 4x4 @0 | ModelChara | -0.75 NEG(4) | 0.66-0.73 (med 0.7) | 0.55-1.1 | FC | #FF3D3D | wall_09 r2c6 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 white pixel-like splatter frames |
| 98046010009179 | 4 | PE | none | Love, VoidStorm | 1 | 35.32-59.86 (med 47.59) | 0.29-0.5 | FC | #FF8DE4 #AE4997 #DB9CFF | wall_09 r3c2 | loads (verified 2026-12-05) | soft glow: round soft glow |
| 101987908821349 | 3 | Bm | none | VoidStorm | 1 | beam w 29.1-30.53 | n/r | n/r | #3D2751 | wall_09 r3c4 | loads (verified 2026-12-05) | noise / cloud: vertical glint / sparkle noise tile |
| 112778012978199 | 3 | PE | none | Orb, R6 | 1 | 4.21-8.35 (med 5.25) | 0.5-0.8 | VPerp | #AF46FF | wall_09 r4c2 | loads (verified 2026-12-05) | slash crescent: crescent ring arc |
| 113974948433764 | 3 | PE | none | Orb, R6 | 1 | 1.17-4.05 (med 3.01) | 1 | FC x2, VPerp x1 | #5555FF | wall_09 r4c4 | loads (verified 2026-12-05) | rune / glyph / circle: thin circle with eight diamond markers |
| 121243243146587 | 3 | Bm | none | VoidStorm | 1 | beam w 29.1-30.53 | n/r | n/r | #301F40 #3D2751 | wall_10 r1c2 | loads (verified 2026-12-05) | beam strip: thin S-curve strands in a vertical strip |
| 14128173698 | 3 | PE | none | Orb, R6 | 1 | 4.27-9.9 (med 8.48) | 3-5 | FC x2, VPerp x1 | #AF46FF | wall_10 r2c6 | loads (verified 2026-12-05) | speedline / streak: soft narrow cone / teardrop spike |
| 14837899287 | 3 | PE | none | Love | 0 / 0 / 1 | 19.73-29.98 (med 19.73) | 0.1-2.22 | VPerp | #000000 #E8E8E8 | wall_10 r3c3 | loads (verified 2026-12-05) | star / flare: soft radial-blur starburst ring |
| 15996217352 | 3 | PE | none | Love | -1 NEG(3) | 1.18-2.6 (med 2.48) | 0.15-2.2 | VPar x2, FC x1 | #C91AA5 #FF42E4 | wall_10 r4c1 | loads (verified 2026-12-05) | hard glow / core: small bright dot with halo |
| 16860307403 | 3 | PE | 4x4 @1 | Fireball, MainExplosion | 0 / 0.2 / 0.2 | 14.38-25.35 (med 23.57) | 0.3-1 | VPar | #FF7834 #FF4E22 | wall_10 r4c2 | loads (verified 2026-12-05) | smoke flipbook: 4x4 ragged ring / ellipse blobs |
| 16867356453 | 3 | PE | 4x4 @0.4685 | Love | 0 / 0.1 / 0.1 | 8.41-12.74 (med 10.19) | 0.94-3.05 | FC x2, VPerp x1 | #808080 | wall_10 r4c4 | loads (verified 2026-12-05) | explosion flipbook: 4x4 white puff / fire blobs |
| 3052949762 | 3 | PE | none | Orb, R6 | 1 | 3.25-9.16 (med 7.12) | 0.75 | FC x2, VPerp x1 | #5555FF | wall_11 r1c4 | loads (verified 2026-12-05) | star / flare: horizontal lens-flare streak |
| 71933679055307 | 3 | PE | 4x4 @1 | Orb, R6 | 1 | 7.72-9.33 (med 8.07) | 1 | FC x2, VPerp x1 | #AF46FF | wall_11 r1c5 | loads (verified 2026-12-05) | ring: 4x4 small green-tinted dotted rings |
| 92606481798283 | 3 | PE | none | Orb, R6 | 1 | 2.93-4.56 (med 4.33) | 1 | FC x2, VPerp x1 | #AF46FF | wall_11 r2c1 | loads (verified 2026-12-05) | rune / glyph / circle: ornate circle with diamond ornaments |
| 100670651164967 | 2 | PE | none | ModelChara | -2 NEG(2) | 1.98 | 0.43 | VPar | #FF3D3D | wall_11 r2c5 | loads (verified 2026-12-05) | hard glow / core: small bright dot |
| 10598374841 | 2 | PE | none | Love | 0 / 0.5 / 1 | 21.59-37.84 (med 29.72) | 0.1-0.3 | FC | #FF35EB | wall_11 r2c6 | loads (verified 2026-12-05) | star / flare: four-point star sparkle |
| 108130357346045 | 2 | PE | 4x4 @1.1 | Orb, R6 | 1 | 1.16-1.83 (med 1.49) | 0.58 | FC x1, VPerp x1 | #7575FF | wall_11 r3c3 | loads (verified 2026-12-05) | other: 4x4 hollow square outline frames |
| 114820334212721 | 2 | PE | 4x4 @1 | ModelChara | 0 | 8.87 | 0.68-0.75 | VPar | #FF4040 | wall_11 r3c6 | loads (verified 2026-12-05) | not readable on the wall (hero: shard / debris, 4x4 tiny spiky vertical shards) |
| 11858773923 | 2 | PE | 4x4 @0 | ModelChara | 0 | 3.18 | 0.75 | FC | #FFFFFF | wall_12 r1c1 | loads (verified 2026-12-05) | smoke flipbook: 4x4 swirled white smoke curls |
| 12043778355 | 2 | PE | none | Love | 0.5 / 0.75 / 1 | 14.15-16.58 (med 15.37) | 0.1-0.3 | VPerp | #FF35EB #000000 | wall_12 r1c3 | loads (verified 2026-12-05) | shard / debris: radial thin shard streaks |
| 12333067034 | 2 | PE | 2x2 @1.5365,4.55 | Love | 0 | 0.79-0.89 (med 0.84) | 0.08-2.96 | VPar | #565656 #444444 | wall_12 r2c1 | loads (verified 2026-12-05) | shard / debris: 2x2 grey-tan rock chunks |
| 12738486019 | 2 | PE | none | Love, Trail_Pack | 1 | 2.59-47.05 (med 24.82) | 0.31-1.25 | VPerp x1, FC x1 | #808080 #10FF18 | wall_12 r2c3 | loads (verified 2026-12-05) | ring: thin broken ring |
| 13712002536 | 2 | PE | 4x4 @20 | Orb, R6 | 1 | 6.19-9.63 (med 7.91) | 0.5-0.7 | VPerp | #AF46FF | wall_12 r4c2 | loads (verified 2026-12-05) | ring: 4x4 small dotted rings |
| 137767644647791 | 2 | PE | 2x2 @1 | ModelChara | -1.5 NEG(2) | 5.66 | 0.07 | VPar | #FF4949 | wall_12 r4c5 | loads (verified 2026-12-05) | star / flare: 2x2 snowflake-star frames |
| 14059561458 | 2 | PE | none | Love | 0 / 0.5 / 1 | 1.42 | 0.15-0.25 | VPar | #FF35EB #000000 | wall_13 r2c2 | loads (verified 2026-12-05) | not readable on the wall (hero: hard glow / core, kite-shaped bright core with soft halo) |
| 15269497616 | 2 | PE | 4x4 @0.6596 | Love | -5 NEG(2) | 1.91-3.82 (med 2.87) | 0.61-0.91 | FC | #FF96EF | wall_13 r3c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 sparse white splash blots |
| 15423959208 | 2 | PE | 4x4 @0.3377,1 | Love | -0.5 / 0.25 / 1 NEG(1) | 9.87-10.69 (med 10.28) | 0.25-2.52 | FC | #7B2F74 #FF35EB | wall_13 r3c5 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, 4x4 faint speck bursts) |
| 16090738601 | 2 | PE | 4x4 @4.847 | Love | 0.4 / 0.7 / 1 | 7.68-8.38 (med 8.03) | 0.01-0.12 | VPar | #C91AA5 | wall_13 r4c3 | loads (verified 2026-12-05) | smoke flipbook: 4x4 white jagged blots |
| 16151520120 | 2 | PE | none | Love | 0 / 0.25 / 0.5 | 29.38-30.14 (med 29.76) | 0.04-0.14 | VPerp | #FF59EF #FF35EB | wall_13 r4c4 | loads (verified 2026-12-05) | star / flare: bright starburst flare with rays |
| 16860219678 | 2 | PE | 4x4 @1 | Fireball | 0 / 0.1 / 0.2 | 20 | 0.5-1 | VPar | #FF7834 #FF843D | wall_14 r1c6 | loads (verified 2026-12-05) | not readable on the wall (hero: flame flipbook, 4x4 glowing cartoon fire blobs) |
| 18539291909 | 2 | PE | none | Orb, R6 | 1 | 4.34-6.75 (med 5.54) | 1 | FC | #AF46FF | wall_14 r4c3 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, faint speckle scatter) |
| 448862775 | 2 | PE | none | Orb, R6 | -1 NEG(2) | 5.35-6.19 (med 5.77) | 3 | FC x1, VPerp x1 | #AF46FF | wall_15 r1c5 | loads (verified 2026-12-05) | not readable on the wall (hero: soft glow, large soft glow) |
| 528256032 | 2 | PE | none | Orb, R6 | -1.5 NEG(2) | 8.63-9.72 (med 9.18) | 2 | FC | #AF46FF | wall_15 r1c6 | loads (verified 2026-12-05) | not readable on the wall (hero: noise / cloud, large soft cloud disc) |
| 71632384972173 | 2 | PE | 4x4 @1 | ModelChara | -5 NEG(2) | 7.26 | 0.15 | VPerp | #FF4343 | wall_15 r2c3 | loads (verified 2026-12-05) | not readable on the wall (hero: slash flipbook, thin crescent arc flipbook 4x4) |
| 71983600649078 | 2 | PE | 4x4 @0.4719 | ModelChara | -0.25 NEG(2) | 5.64 | 0.38-0.65 | VPar | #FF4949 | wall_15 r2c4 | loads (verified 2026-12-05) | not readable on the wall (hero: shard / debris, 4x4 jagged horn / splash shards) |
| 74960425684733 | 2 | PE | 4x4 @1 | Orb, R6 | 1 | 3.75-4.34 (med 4.04) | 2 | FC x1, VPerp x1 | #B4A1FF | wall_15 r3c1 | loads (verified 2026-12-05) | other: 4x4 faint thin crossing-line marks |
| 8073306083 | 2 | PE | 8x8 @0.3377,1 | Love | 0 / 0.5 / 1 | 12.84-22.25 (med 17.55) | 0.5-2.52 | FC | #000000 #FF35EB | wall_15 r3c3 | loads (verified 2026-12-05) | not readable on the wall (hero: smoke flipbook, 8x8 faint small smoke blobs) |
| 93891556849698 | 2 | PE | none | ModelChara | 1 | 5.05 | 0.4 | VPar | #FFFFFF | wall_15 r4c4 | loads (verified 2026-12-05) | not readable on the wall (hero: shockwave ring, wobbly thin ring) |
| 100250248354578 | 1 | PE | 4x4 @0.3377 | Love | 0.5 | 13.91 | 1.48-2.96 | FC | #47134B | wall_16 r1c1 | loads (verified 2026-12-05) | smoke flipbook: 4x4 grey smoke blobs |
| 101535472799928 | 1 | PE | 4x4 @0.4685 | Love | 0.35 | 15.86 | 0.21-0.64 | VPerp | #808080 | wall_16 r1c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 white curled wisps |
| 104627983213336 | 1 | PE | 8x8 @0.3377 | Love | 0.25 | 9.41 | 1.48-3.26 | FC | #7B7B7B | wall_16 r2c1 | loads (verified 2026-12-05) | not readable on the wall (hero: smoke flipbook, 8x8 grey puffs) |
| 10477188774 | 1 | PE | none | Love | -0.5 NEG(1) | 2.22 | 0.2-0.3 | FC | #45003E | wall_16 r2c2 | loads (verified 2026-12-05) | hard glow / core: small soft bright dot, off-centre |
| 1053548563 | 1 | PE | none | Love | 1 | 76.49 | 0.15 | VPerp | #F5AFE6 | wall_16 r2c4 | loads (verified 2026-12-05) | not readable on the wall (hero: speedline / streak, narrow tapered cone) |
| 105661977030808 | 1 | PE | 4x4 @0.6596 | Love | 0 | 44.87 | 0.52-0.91 | FC | #C91AA5 | wall_16 r2c5 | loads (verified 2026-12-05) | not readable on the wall (hero: smoke flipbook, 4x4 white puff blobs) |
| 10585738016 | 1 | PE | none | Love | 0 | 0.79 | 0.08-1 | VPar | #262626 | wall_16 r2c6 | loads (verified 2026-12-05) | not readable on the wall (hero: gradient, soft-edged white square) |
| 1078637959 | 1 | Bm | none | Orb | 1 | beam w 5.78 | n/r | n/r | #5555FF | wall_16 r3c3 | loads (verified 2026-12-05) | not readable on the wall (hero: other, fading line grid (HUD-like)) |
| 112951013445634 | 1 | PE | none | Love | 1 | 62.51 | 0.08-0.2 | VPerp | #808080 | wall_16 r4c2 | loads (verified 2026-12-05) | not readable on the wall (hero: shockwave ring, thick broken ring segments) |
| 113119385993909 | 1 | PE | none | Love | 0.55 | 6.51 | 1.07-2.56 | FC | #666666 | wall_16 r4c3 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, faint fleck scatter) |
| 113742813325973 | 1 | PE | none | Love | 0.1 | 8.82 | 0.32-1.6 | FC | #808080 | wall_16 r4c4 | loads (verified 2026-12-05) | not readable on the wall (hero: smoke puff, large soft smoke puff) |
| 116686317011720 | 1 | PE | 4x4 @0.4685 | Love | 0.55 | 5.92 | 1.07-2.67 | FCWU | #808080 | wall_17 r1c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 grey puff blobs |
| 117237341935346 | 1 | PE | 4x4 @1.0987 | Love | 0 | 10 | 1.82 | FC | #FFAAFF | wall_17 r1c6 | loads (verified 2026-12-05) | other: 4x4 heart flipbook (hearts crack and fade) |
| 120150903567427 | 1 | PE | none | Fireball | 0.2 | 35 | 0.5-1 | VPerp | #FF7834 | wall_17 r3c3 | loads (verified 2026-12-05) | slash crescent: pair of thin crescent arcs |
| 12105193694 | 1 | PE | none | Fireball | 0 | 35 | 1 | FC | #FFFFFF | wall_17 r3c4 | loads (verified 2026-12-05) | ring: rainbow-edged ring |
| 122857091629900 | 1 | PE | none | Love | 0 | 24.91 | 1.49-2.13 | VPerp | #808080 | wall_17 r4c3 | loads (verified 2026-12-05) | slash crescent: thin crescent arc pair |
| 124535207786292 | 1 | PE | none | Love | 1 | 25.59 | 0.61-1.67 | FC | #C91AA5 | wall_18 r1c3 | loads (verified 2026-12-05) | star / flare: lens flare with ghost dots |
| 124545365425280 | 1 | PE | 4x4 @141.5253 | Love | -0.5 NEG(1) | 12.97 | 0.48-0.89 | FC | #FD7AFF | wall_18 r1c4 | loads (verified 2026-12-05) | smoke flipbook: 4x4 curled wisps |
| 125680257066785 | 1 | Bm | none | Orb | 1 | beam w 5.78 | n/r | n/r | #5555FF | wall_18 r1c6 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, scattered tiny dots) |
| 126992743918388 | 1 | PE | none | Love | 1 | 47.05 | 0.18-0.59 | VPerp | #808080 | wall_18 r2c1 | loads (verified 2026-12-05) | slash crescent: single thick crescent arc |
| 12823611043 | 1 | Tr | none | Fireball | 0 | n/r | trail 0.5 | n/r | #FF9A41 | wall_18 r3c2 | loads (verified 2026-12-05) | beam strip: braided wispy smoke strands in a strip |
| 131918057982275 | 1 | PE | 4x4 @0.2333 | Love | 0.5 | 24.93 | 0.86 | FC | #FF21E3 | wall_18 r4c2 | loads (verified 2026-12-05) | ring: 4x4 star-to-ring frames |
| 13305806509 | 1 | PE | none | Love | 1 | 29.34 | 0.3 | FC | #45003E | wall_18 r4c3 | loads (verified 2026-12-05) | soft glow: large soft glow |
| 13386858482 | 1 | PE | none | Love | -1 NEG(1) | 2.85 | 0.28-0.5 | VPar | #C91AA5 | wall_18 r4c5 | loads (verified 2026-12-05) | other: hard-edged white rhombus |
| 134456608740107 | 1 | PE | none | Love | 0 | 11.52 | 0.52-0.91 | FC | #C91AA5 | wall_18 r4c6 | loads (verified 2026-12-05) | spark / dot cluster: scattered tiny specks |
| 13622252312 | 1 | PE | 8x8 @0.6 | Love | 1 | 14.33 | 0.05-0.4 | VPar | #FF35EB | wall_19 r1c3 | loads (verified 2026-12-05) | lightning / arc: 8x8 thin wiggly arc / squiggle frames |
| 13712002093 | 1 | PE | none | Love | -1 NEG(1) | 12.39 | 1.34-3.84 | FC | #C91AA5 | wall_19 r1c6 | loads (verified 2026-12-05) | spark / dot cluster: single tiny dot |
| 13717823765 | 1 | PE | 4x4 @0.4685 | Love | 0.55 | 10.58 | 1.49-2.77 | VPerp | #343434 | wall_19 r2c1 | loads (verified 2026-12-05) | smoke flipbook: 4x4 white puff blots |
| 13751934467 | 1 | PE | none | Love | 1 | 8.83 | 0.08-0.17 | VPar | #C91AA5 | wall_19 r2c2 | loads (verified 2026-12-05) | speedline / streak: horizontal jagged arrow-spike streak |
| 138330501124805 | 1 | PE | none | Love | 0.12 | 24.99 | 0.09-0.51 | VPerp | #808080 | wall_19 r2c4 | loads (verified 2026-12-05) | slash crescent: thin crescent arc |
| 138604161517178 | 1 | PE | 4x4 @0.6596 | Love | 0 | 16.02 | 0.52-0.91 | FC | #C91AA5 | wall_19 r2c6 | loads (verified 2026-12-05) | smoke flipbook: 4x4 swirled puff frames |
| 138909764951768 | 1 | PE | none | Love | 1 | 2.86 | 0.17-0.52 | VPar | #F9CEF0 | wall_19 r3c2 | loads (verified 2026-12-05) | spark / dot cluster: a few soft white spots |
| 13938110511 | 1 | PE | none | Love | 1 | 21.12 | 0.08-0.14 | VPar | #C91AA5 | wall_19 r3c4 | loads (verified 2026-12-05) | star / flare: glowing ring with four spiky flares |
| 14635196973 | 1 | PE | 8x8 @1 | Fireball | 0 | 16 | 0.5 | FC | #A13300 | wall_19 r4c5 | loads (verified 2026-12-05) | flame flipbook: 8x8 rows of low jagged flame teeth |
| 14817549232 | 1 | PE | 4x4 @52.7645 | Love | 0 | 11.14 | 0.4-1.21 | VPar | #FF94F9 | wall_19 r4c6 | loads (verified 2026-12-05) | smoke flipbook: 4x4 sparse thin horizontal wisps |
| 14881109059 | 1 | PE | none | Love | 0.1 | 26.05 | 0.44-2.22 | VPerp | #FAFAFA | wall_20 r1c1 | loads (verified 2026-12-05) | slash crescent: thin faint crescent |
| 15094930910 | 1 | PE | none | Love | 0.1 | 22.14 | 0.74-2.52 | VPerp | #FAFAFA | wall_20 r1c4 | loads (verified 2026-12-05) | ring: thin glassy ring |
| 15500385775 | 1 | PE | 2x2 @2.1997 | Love | -4 NEG(1) | 38.66 | 0.02-0.07 | VPar | #C91AA5 | wall_20 r2c1 | loads (verified 2026-12-05) | star / flare: 2x2 cross-shaped glints |
| 15958832214 | 1 | PE | 8x8 @0.6 | Love | 1 | 14.33 | 0.05-0.4 | VPar | #FF35EB | wall_20 r3c6 | loads (verified 2026-12-05) | other: 8x8 thin faint arc marks, low contrast |
| 16358073113 | 1 | PE | 8x8 @1 | Love | 1 | 12.84 | 0.5-0.85 | FC | #FF35EB | wall_20 r4c4 | loads (verified 2026-12-05) | not readable on the wall (hero: smoke flipbook, 8x8 faint wisps) |
| 16695676119 | 1 | PE | 4x4 @52.7645 | Love | 0 | 8.03 | 0.28-1.4 | VPar | #FF94F9 | wall_21 r1c3 | loads (verified 2026-12-05) | other: 4x4 ragged curl frames, low contrast |
| 18450033579 | 1 | PE | 4x4 @1.9895 | Love | 0.5 | 44.55 | 0.13 | VPar | #C91AA5 | wall_22 r1c4 | loads (verified 2026-12-05) | spark / dot cluster: 4x4 small sparkle / wing-shaped glints |
| 18815614994 | 1 | PE | 4x4 @1 | Love | -0.5 NEG(1) | 19.56 | 0.3 | VPar | #45003E | wall_22 r1c5 | loads (verified 2026-12-05) | smoke flipbook: 4x4 jagged white cloud blots |
| 18815719751 | 1 | PE | 2x2 @1 | Love | -0.5 NEG(1) | 2.22 | 0.2-0.3 | FC | #45003E | wall_22 r1c6 | loads (verified 2026-12-05) | petal / leaf / feather: 2x2 soft leaf / blade shapes |
| 5076152048 | 1 | PE | none | Love | 0 | 29.41 | 0.2 | VPar | #FF59EF | wall_22 r2c4 | loads (verified 2026-12-05) | soft glow: soft round glow |
| 6631155345 | 1 | PE | none | Fireball | 0 | 12 | 0.5 | FC | #FF5429 | wall_22 r2c5 | loads (verified 2026-12-05) | hard glow / core: hard-edged white disc |
| 71607928819027 | 1 | PE | none | Love | 1 | 25.59 | 0.61-1.67 | FC | #C91AA5 | wall_22 r3c3 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, tiny rainbow-tinted flecks) |
| 75538116305951 | 1 | PE | 8x8 @5.5193 | Love | -5 NEG(1) | 9.08 | 1.09-2.61 | FC | #AF6CAD | wall_22 r4c4 | loads (verified 2026-12-05) | spark / dot cluster: 8x8 tiny sparkle frames |
| 7994629137 | 1 | PE | none | Love | 1 | 72.72 | 0.15 | VPar | #F5AFE6 | wall_22 r4c5 | loads (verified 2026-12-05) | speedline / streak: thin horizontal streak |
| 82473136093916 | 1 | PE | 4x4 @0.2333 | Love | 0.5 | 26.59 | 0.43 | VPar | #FF21E3 | wall_23 r1c3 | loads (verified 2026-12-05) | shard / debris: 4x4 thin jagged shard flecks |
| 86376385416081 | 1 | PE | none | Love | 0 | 4.45 | 0.19-0.6 | FC | #FF72F1 | wall_23 r2c2 | loads (verified 2026-12-05) | hard glow / core: hard disc with soft halo |
| 88095928882463 | 1 | PE | 8x8 @52.7645 | Love | 0 | 35.21 | 0.67 | FC | #FF84FF | wall_23 r2c6 | loads (verified 2026-12-05) | not readable on the wall (hero: ring, 8x8 wobbly ring outlines) |
| 88146287569612 | 1 | PE | none | Love | 0.5 | 42.59 | 0.34 | VPerp | #FF21E3 | wall_23 r3c1 | loads (verified 2026-12-05) | star / flare: spiky white starburst |
| 89763422289713 | 1 | PE | none | Love | -5 NEG(1) | 9.08 | 1.09-2.61 | FC | #AF6CAD | wall_23 r3c2 | loads (verified 2026-12-05) | spark / dot cluster: a few scattered dots |
| 92467723442550 | 1 | PE | none | Orb | 1 | 3.5 | 2 | FC | #AF46FF | wall_23 r4c2 | loads (verified 2026-12-05) | not readable on the wall (hero: spark / dot cluster, scattered tiny dots) |
| 93070404761491 | 1 | PE | 4x4 @2.4075 | Love | 0 | 2.64 | 0.79-1.03 | VPar | #FF76D9 | wall_23 r4c3 | loads (verified 2026-12-05) | speedline / streak: horizontal dash streaks |
| 96591270925023 | 1 | PE | none | Love | 0.1 | 9.95 | 0.53-1.6 | FC | #808080 | wall_24 r1c2 | loads (verified 2026-12-05) | smoke puff: textured smoke cloud |
| rbxasset://textures/particles/sparkles_main.dds | 1 | PE | none | Love | 0 | 4.75 | 0 | FC | #808080 | wall_24 r1c5 | engine built-in (not a pack asset) | star / flare: eight-point glow star (Roblox built-in) |

## Tallies

- Listed: 255 (top 150: 150, priority extras: 105).
- Top 150: labelled with a shape role 137, not readable on the wall 13, did not load 1.
- Priority extras: not readable on the wall 24, did not load 0.
- Of the 37 wall-unreadable listed textures, 26 have a secondary hero-sheet reading (shown in the label column).
