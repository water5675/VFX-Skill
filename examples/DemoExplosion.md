# DEMO-EXPLOSION: Solar Bloom

A large, multi-stage magical explosion (briefs: `briefs/demo2_explosion.md`, revision 2 `briefs/demo2_explosion_rev2.md`,
revision 3 `briefs/demo2_explosion_rev3.md`, revision 4 `briefs/demo2_explosion_rev4.md`, revision 5
`briefs/demo2_explosion_rev5.md`, revision 6 `briefs/demo2_explosion_rev6.md`).
Module: `skill/examples/DemoExplosion.luau` (BUILD 48, round 7 Phase B; briefs `briefs/demo2_explosion_rev7.md`, `briefs/demo2_explosion_phaseB.md`). Scorecard: `skill/evaluation/scorecards/DEMO-EXPLOSION.md`.
Round 6 captures: `d2va_*` .. `d2vi_*` (BUILD 37 `d2va`, BUILD 38 `d2vb`, BUILD 39 `d2vc`, final BUILD 40 `d2vd` ..
`d2vi`; before / after pairs `d2v_pair_*.jpg`, BUILD 36 left, BUILD 40 right).
Captures: round 1 `captures/demos/DEMO-EXPLOSION/d2a_*` .. `d2n_*`; round 2 `d2ra_*` .. `d2rh_*`; round 3 `d2sa_*` ..
`d2sl_*` (BUILD 27: `d2si`, `d2sj`, `d2sk`, `d2sl`); round 4 `d2ta_*` .. `d2tu_*` (final BUILD 33: `d2tn`, `d2to`, `d2tp`
.. `d2tu`); round 5 `d2ua_*` .. `d2ul_*` (final BUILD 36: `d2uf` .. `d2ul`, before / after pairs `d2u_pair_*.jpg`;
`d2ua` BUILD 34, `d2ub` .. `d2ue` BUILD 35, `d2uj` discarded: wrong framing, the two effects overlap); videos in
`captures/demos/_video/d2*.mp4`. Own textures: recipe `skill/scripts/texgen/vfxtex/recipes/demo_explosion.py`, PNGs in
`skill/assets/textures/demo_explosion/`.

> **Round 7 (BUILD 41-43, 2026-12-05): the look was rebuilt on the reference place's textures.** The block
> "Round 7" just below is the current description of the effect. Section 0 (use card) still binds. Sections 1-10
> further down describe BUILD 40 and earlier and are kept as history: their layer table, sheets and gaps no longer
> describe what plays.
>
> **Round 7, part 2 (BUILD 45-46, 2026-12-05): the hit, the bloom and the charge colours changed again.** R7.12 at
> the end of the Round 7 block holds the changed layers, boards, robustness, numbers and gaps of BUILD 46; where it
> differs from R7.5 to R7.11 (BUILD 44), R7.12 is what plays. The Phase B lines (R7.3) are unchanged.
>
> **Round 7, Phase B (BUILD 47-48, 2026-12-05): the effect was judged on film beside the place's explosions and
> revised twice.** R7.13, after R7.12, holds the layers that changed, the revision log, the boards and the gaps of
> BUILD 48; where it differs from R7.12, R7.13 is what plays. Entry point and timing are unchanged.

## Round 7: the rebuild (brief `briefs/demo2_explosion_rev7.md`, Phase A, scratch place, still boards)

### R7.1 Why

Still proof of BUILD 40 at Love's own cameras (scorecard, "Step 1"): a quarter to a fifth of Love's screen share,
hard outlined objects where the references are see-through light, no scale jump at the hit. The close texture pairs
(`d2w_close_pairs_own_vs_place.jpg`) showed the own hero textures as coloured-in drawings beside white, value-rich
place textures. The brief's rule for that case: rebuild the look on the place's textures and numbers, do not polish.

### R7.2 What stayed and what changed

Stayed (the design): the use card (section 0), the honest edge (a warning line on R from the first frame, a shock
front that lands on R and holds, nothing bright on the ground past R), three warning beats at 0.14 / 0.40 / 0.62 with
the dip at 0.92 and the hit at 1.0, the idea that THE SEAL FEEDS THE SUN, the fizzle on a soft cancel, the radius as
a parameter, quality tiers.

Changed (every viewed layer):
- **Textures**: 37 place textures from ten reference effects (`Demo.PLACE_TEXTURES`; each layer carries a `Src`
  attribute, `Demo.sources()` counts them). BUILD 43 and 44 (same layer set): MAINEXP 36 layers, LOVE-SKILL 32, AQUA-AURA 15, ICESHOT 12,
  LQ 11, FIREBALL 8, ARZIE 7, CHARA-SLASH 6, CARNAGE 4, ORB 4, own 5, of 140: no single effect supplies more than
  26 %. The only own texture left is the warning line (`sb_edge_line` / `sb_edge_ink` on `disc_planar`).
- **Colour**: bodies are saturated tints at negative LightEmission (-0.4 .. -2, Brightness 5-9); additive only for
  cores, glints, sparks, strands and the flash. The needle texture with the opaque black background runs at LE 1.
- **Shapes**: the sun emblem became a white-hot hard disc inside a spike corona with flame tongues on its surface;
  the loop cage became a goblet of flowing strands (Beams) with flame licks and sparkles riding the same lines; the
  two fire walls (the "pot") are gone: the hit is a pillar of strands and fire about 3 R tall, a fireball crown that
  rises, a cap that rolls out 1.5-2.2 R up, corona rings that open out at three uneven places, flame tongues in
  three sizes, four secondary pops, embers that rise and fall back inside R, dark smoke, a seal burnt into the floor.
- **Module**: no dependence on `DemoStage` (the stage is used for the default burst point only when it exists);
  `Demo.preload()` goes through `Kit.preload` over both templates; isolation subsets are groups
  (`opts.only = "seal" | "edge" | "sun" | "feed" | "hit" | "ground" | "bloom" | "tail"`, comma list allowed).

### R7.3 Entry point (Phase B lines)

```lua
local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoExplosion)
D.build()                                                   -- once, Edit or Play; idempotent; needs VFXKit + its Meshes folder (disc_planar)
local h = D.play({ cf = CFrame.new(x, groundY, z), radius = 10.5 })   -- the blast at a ground point with a damage radius
-- h:Cancel() before 0.9 s = fizzle; h:Cancel(true) = remove at once; D.reset() = cancel all + clear camera feel
-- opts.feel = false leaves the camera alone (flash, shake, FOV punch are on by default at speed 1)
```

### R7.4 Timing (authored)

| Time (s) | What |
|---|---|
| 0.00 | seal draws in (0.22 s), warning line on R fades in, sun appears 11 studs up (disc radius 1.5), 4 feed strands |
| 0.14 | beat 1: sun steps to 2.5, star, spiky burst, shaft 12.5 studs into the sky, edge flare, seal whip |
| 0.40 | beat 2: sun 3.6, bigger star and burst, flecks thrown out, shaft 22 studs, 3 more strands |
| 0.62 | beat 3: sun 4.8 (corona spikes to 9.7), biggest star, shaft 31.5 studs, 4 more strands, rocks torn off the floor |
| 0.92 | dip: sun, seal and strands collapse; black pinch, flecks rush in, a thin white star; edge line flares white |
| 1.00 | hit: every hit layer on one cue (flash 0.16 s, needles 0.12-0.16 s, ink stamp 0.06 s, shock front lands on R at 1.11 and holds to 1.36) |
| 1.00-1.9 | pillar (strands 0.34 s, body 0.6 s), fireball crown (0.55-0.95 s), cap (from 1.10), corona rings (1.00 / 1.09 / 1.20), pops at 1.14 / 1.20 / 1.27 / 1.41 |
| 1.0-3.6 | embers (life 1.1-2.4 s), smoke (from 1.18, life 1.4-2.6 s), seal burn (2.6 s), scorch (3.0 s), edge ember (1.3-2.5), ash ring (1.35-3.55) |

Bands: needles and flashes under 0.2 s; fire body 0.5-0.95 s; residue 1.1-3.0 s. Total about 4.1 s.

### R7.5 Layer table (BUILD 44: generated from the built BUILD 43 template, the four rows BUILD 44 changed edited by hand; numbered variants collapsed)

Size is the particle half-width in studs (peak of the curve); for beams the foot width; for meshes the radius.

| Group | Layer (variants) | Kind | Texture | Source | Cue (s) | Amount | Life (s) | Peak Size / width | Blend | Tier | Role |
|---|---|---|---|---|---|---|---|---|---|---|---|
| seal | SealOuter | particles | 92606481798283 | ORB | 0.00 | x1 | 0.98 | 10.8 | LE 1, Br 3 | 1 | primary (ground seal) |
| seal | SealOuterInk | particles | 92606481798283 | ORB | 0.00 | x1 | 0.98 | 11 | LE 0, Br 1 | 1 | dark support (seal lines) |
| seal | SealShade | particles | 12402863039 | MAINEXP | 0.00 | x1 | 0.98 | 10.6 | LE 0, Br 1 | 1 | dark support (seal, light floors) |
| seal | SealDraw | particles | 139071870446239 | ICESHOT | 0.05 | rate 6 for 0.80 s | 0.5 | 11.7 | LE 1, Br 4 | 2 | secondary (seal draws in) |
| seal | SealInner | particles | 113974948433764 | ORB | 0.08 | x1 | 0.9 | 7.68 | LE 1, Br 4 | 1 | secondary (seal) |
| seal | SealWhip (x3) | particles | 112951013445634 | LOVE-SKILL | 0.14-0.62 | x1 | 0.3 | 11.4 | LE 1, Br 3 | 1 | accent (beat 1, seal) |
| edge | EdgeWarn | mesh disc_planar + decals | 124812867938282 / 72198402690702 | own | 0.02 | shown 0.98 s | - | 10.5 | decal emissive | 1 | primary (warning edge) |
| edge | EdgeBeat (x4) | mesh disc_planar + decals | 124812867938282 / 72198402690702 | own | 0.14-0.92 | shown 0.24 s | - | 10.5 | decal emissive | 1 | accent (warning rhythm) |
| edge | EdgeFlare (x4) | particles | 133650067075481 | ICESHOT | 0.14-0.92 | x1 | 0.24 | 11.4 | LE 1, Br 3 | 1 | accent (warning rhythm) |
| sun | Corona | particles | 16892247104 | ARZIE | 0.00 | x1 | 0.92 | 14 | LE -1, Br 7 | 1 | primary (sun corona) |
| sun | CoronaGlint | particles | 16892247104 | ARZIE | 0.00 | x1 | 0.92 | 13.2 | LE 1, Br 3 | 2 | accent (corona shimmer) |
| sun | CoronaInk | particles | 16892247104 | ARZIE | 0.00 | x1 | 0.92 | 15 | LE 0, Br 1 | 1 | dark support (corona) |
| sun | SunBody | particles | 86376385416081 | LOVE-SKILL | 0.00 | x1 | 0.92 | 10.6 | LE -0.75, Br 7 | 1 | primary (sun body) |
| sun | SunCore | particles | 86376385416081 | LOVE-SKILL | 0.00 | x1 | 0.92 | 7.59 | LE 1, Br 8 | 1 | primary (white-hot core) |
| sun | SunGlow | particles | 5076152048 | LOVE-SKILL | 0.00 | x1 | 0.92 | 23.5 | LE 1, Br 2 | 1 | secondary (light in the air) |
| sun | SunArcs (x3) | particles | 9732664178 | LOVE-SKILL | 0.03-0.62 | rate 18 for 0.37 s | 0.07-0.12 | 6 | LE 0.4, Br 12 | 2 | accent (needles on the sun) |
| sun | SunFlames (x3) | particles | 13997926164 | CHARA-SLASH | 0.03-0.62 | rate 24 for 0.37 s | 0.22-0.38 | 2.9 | LE -1.5, Br 6 | 2 | secondary (sun surface) |
| sun | ChargeLight | light | - |  | 0.05 | range 16 | - | 16 | - | 2 |  |
| sun | BeatBurst (x3) | particles | 88146287569612 | LOVE-SKILL | 0.14-0.62 | x1 | 0.2 | 13 | LE 0.5, Br 8 | 1 | accent (beat 1) |
| sun | BeatShaft (x3) | beam | 1246346065 | AQUA-AURA | 0.14-0.62 | on for 0.20 s | - | 3.1 | LE 1, Br 3 | 1 | accent (beat 1, shaft into the sky) |
| sun | BeatStar (x3) | particles | 10598374841 | LOVE-SKILL | 0.14-0.62 | x1 | 0.15 | 26 | LE 1, Br 7 | 1 | accent (beat 1) |
| sun | BeatFlecks (x2) | particles | 14379746490 | MAINEXP | 0.40-0.62 | x16 | 0.14-0.22 | 2.2 | LE 1, Br 12 | 1 | accent (beat 2) |
| sun | DipFlecks | particles | 14379746490 | MAINEXP | 0.89 | x18 | 0.07-0.09 | 2.4 | LE 1, Br 12 | 1 | accent (dip) |
| sun | DipStar | particles | 17062452122 | MAINEXP | 0.92 | x1 | 0.08 | 8 | LE 1, Br 12 | 1 | accent (dip) |
| sun | Pinch | particles | 14837899287 | LOVE-SKILL | 0.92 | x1 | 0.08 | 16 | LE 0, Br 0 | 1 | dark support (dip) |
| feed | FeedLicks (x11) | particles | 16867567145 | LQ | 0.03-0.62 | rate 7 for 0.83 s | 0.3-0.36 | 2.2 | LE -1, Br 8 | 1 | secondary (flame torn off the seal) |
| feed | FeedShade (x6) | beam | 12823611043 | FIREBALL | 0.03-0.62 | on for 0.92 s | - | 3.6 | LE 0, Br 1 | 1 | dark support (feed, light floors) |
| feed | FeedSparks (x11) | particles | 17062452122 | MAINEXP | 0.03-0.62 | rate 9 for 0.83 s | 0.24-0.3 | 1.1 | LE 1, Br 12 | 2 | accent (feed sparks) |
| feed | FeedStrand (x11) | beam | 1246346065 | AQUA-AURA | 0.03-0.62 | on for 0.92 s | - | 2.4 | LE 1, Br 2.2 | 1 | primary (the seal feeds the sun) |
| feed | SealDust | particles | 16503748507 | MAINEXP | 0.05 | rate 14 for 0.80 s | 0.6-0.9 | 4.2 | LE 0, Br 1 | 1 | dark support (feed, light floors) |
| feed | LiftRocks (x2) | particles | 12333067034 | LOVE-SKILL | 0.10-0.62 | rate 14 for 0.75 s | 0.5-0.8 | 0.9 | LE 0, Br 1 | 1 | dark support (feed) |
| hit | Burst | particles | 88146287569612 | LOVE-SKILL | 1.00 | x2 | 0.3 | 27 | LE 0.5, Br 6 | 1 | secondary (burst) |
| hit | DarkCrown | particles | 9841261433 | CARNAGE | 1.00 | x2 | 0.7-0.9 | 22 | LE 0, Br 1 | 1 | dark support (fireball) |
| hit | FireB | particles | 16860226897 | MAINEXP | 1.00 | x14 | 0.55-0.85 | 16 | LE -0.4, Br 9 | 1 | primary (fireball); BUILD 44: speed 20-58, drag 5, 12 studs at 0.22 of the life |
| hit | FireBlobs | particles | 16860219678 | FIREBALL | 1.00 | x12 | 0.5-0.85 | 6 | LE -0.5, Br 8 | 1 | secondary (fire thrown up) |
| hit | FireC | particles | 16860307403 | MAINEXP | 1.00 | x8 | 0.6-0.95 | 18 | LE -0.75, Br 8 | 1 | primary (fireball, ragged rings) |
| hit | FireCore | particles | 138231890129613 | ICESHOT | 1.00 | x8 | 0.35-0.5 | 12 | LE 1, Br 5 | 1 | primary (white-hot centre) |
| hit | Flash | particles | 5076152048 | LOVE-SKILL | 1.00 | x3 | 0.16 | 22 | LE 1, Br 6 | 1 | primary (whiteout) |
| hit | FlashStar | particles | 107202748597502 | MAINEXP | 1.00 | x2 | 0.12 | 21 | LE 1, Br 10 | 1 | accent (flash) |
| hit | Flecks | particles | 14379746490 | MAINEXP | 1.00 | x30 | 0.15-0.25 | 2.6 | LE 1, Br 12 | 1 | accent (needles) |
| hit | InkStamp | particles | 88146287569612 | LOVE-SKILL | 1.00 | x1 | 0.06 | 27 | LE 0, Br 0 | 1 | dark support (ink, 3 frames) |
| hit | Needles | particles | 1053548563 | LOVE-SKILL | 1.00 | x28 | 0.12-0.16 | 19 | LE 1, Br 5 | 1 | accent (needles); BUILD 44: 11 -> 19, Squash 4.2 |
| hit | PillarBody | beam | 12823611043 | FIREBALL | 1.00 | on for 0.60 s | - | 13 | LE 0, Br 6 | 1 | primary (pillar body) |
| hit | PillarCore | beam | 1246346065 | AQUA-AURA | 1.00 | on for 0.34 s | - | 8 | LE 1, Br 4 | 1 | primary (pillar, white-hot) |
| hit | PillarFire | particles | 87962185594365 | MAINEXP | 1.00 | x16 | 0.5-0.75 | 8.5 | LE -0.6, Br 8 | 1 | primary (fire up the pillar) |
| hit | Pop | light | - |  | 1.00 | range 20 | - | 20 | - | 1 |  |
| hit | Rocks | particles | 12333067034 | LOVE-SKILL | 1.00 | x14 | 0.9-1.4 | 0.7 | LE 0, Br 1 | 1 | dark support (debris) |
| hit | Shards | particles | 15269497616 | LOVE-SKILL | 1.00 | x48 | 0.3-0.5 | 3.4 | LE -2, Br 6 | 1 | secondary (spray up and out, dies in the air); BUILD 44: cone 30 -> 70 degrees, speed 80-170 |
| hit | Sparks | particles | 14059561458 | LOVE-SKILL | 1.00 | x60 | 0.4-0.9 | 0.9 | LE 1, Br 10 | 2 | accent (single sparks) |
| hit | CapFire | particles | 87962185594365 | MAINEXP | 1.10 | x12 | 0.55-0.85 | 10 | LE -0.5, Br 9 | 1 | primary (cap of the pillar) |
| hit | CapDark | particles | 9841261433 | CARNAGE | 1.16 | x3 | 0.8-1.1 | 14 | LE 0, Br 1 | 1 | dark support (cap) |
| ground | GroundCrescents | particles | 17388445951 | MAINEXP | 1.00 | x3 | 0.4-0.55 | 9.98 | LE 1, Br 4 | 1 | secondary (floor of the area) |
| ground | GroundInk | particles | 14837899287 | LOVE-SKILL | 1.00 | x1 | 0.06 | 11.7 | LE 0, Br 0 | 1 | dark support (ink, 3 frames) |
| ground | GroundSwirl | particles | 12402863039 | MAINEXP | 1.00 | x2 | 0.45 | 10.6 | LE 1, Br 3 | 1 | primary (floor of the area) |
| ground | HotFloor | particles | 129686026550546 | CARNAGE | 1.00 | x1 | 0.8 | 9.98 | LE -0.5, Br 5 | 1 | primary (floor of the area, body) |
| ground | ShockFront | particles | 133650067075481 | ICESHOT | 1.00 | x2 | 0.36 | 11.4 | LE 1, Br 4 | 1 | primary (the edge: lands on R and holds) |
| ground | ShockInk | particles | 133650067075481 | ICESHOT | 1.00 | x1 | 0.36 | 11.2 | LE 0, Br 1 | 1 | dark support (edge) |
| ground | SealBurn | particles | 92606481798283 | ORB | 1.05 | x1 | 2.6 | 10.8 | LE 0.6, Br 3 | 1 | residue (the seal, burnt in) |
| ground | Scorch | particles | 129686026550546 | CARNAGE | 1.10 | x1 | 3 | 9.77 | LE 0, Br 1 | 1 | residue (ground mark) |
| ground | EdgeEmber | particles | 133650067075481 | ICESHOT | 1.30 | x1 | 1.2 | 11.4 | LE 1, Br 2.5 | 1 | residue (the edge cools) |
| bloom | BloomRing (x3) | particles | 16892247104 | ARZIE | 1.00-1.20 | x1 | 0.75 | 17 | LE -1, Br 7 | 1 | primary (corona opens) |
| bloom | BloomRingInk | particles | 16892247104 | ARZIE | 1.00 | x1 | 0.75 | 18 | LE 0, Br 1 | 1 | dark support (corona opens) |
| bloom | SunShards | particles | 16504055084 | ICESHOT | 1.00 | x6 | 0.5-0.8 | 5 | LE -1, Br 7 | 2 | secondary (pieces of the corona) |
| bloom | TonguesBig | particles | 13997926164 | CHARA-SLASH | 1.00 | x9 | 0.45-0.8 | 5.6 | LE -1.5, Br 6 | 1 | primary (flame tongues, big); BUILD 44: speed 30-52, spread 62 |
| bloom | TonguesMid | particles | 13997926164 | CHARA-SLASH | 1.00 | x18 | 0.45-0.8 | 3.3 | LE -1.5, Br 6 | 1 | primary (flame tongues, mid); BUILD 44: speed 40-72, spread 68 |
| bloom | TonguesSmall | particles | 13997926164 | CHARA-SLASH | 1.00 | x32 | 0.45-0.8 | 1.7 | LE -1.5, Br 6 | 2 | primary (flame tongues, small); BUILD 44: speed 45-95, spread 68 |
| bloom | PopFire (x4) | particles | 87962185594365 | MAINEXP | 1.14-1.41 | x3 | 0.38-0.5 | 6.5 | LE -0.6, Br 8 | 1 | secondary (secondary pop) |
| bloom | PopFlash (x4) | particles | 107202748597502 | MAINEXP | 1.14-1.41 | x1 | 0.1 | 9 | LE 1, Br 12 | 1 | accent (secondary pop) |
| bloom | PopSparks (x4) | particles | 14059561458 | LOVE-SKILL | 1.14-1.41 | x9 | 0.25-0.5 | 0.8 | LE 1, Br 10 | 2 | accent (secondary pop) |
| tail | EmberGlints | particles | 17062452122 | MAINEXP | 1.00 | x30 | 1.2-2.6 | 1.5 | LE 1, Br 12 | 2 | accent (fine) |
| tail | Embers | particles | 10198439352 | ICESHOT | 1.00 | x110 | 1.1-2.4 | 2.8 | LE -1.5, Br 7 | 1 | residue (embers rise and fall back inside R) |
| tail | SmokeLit | particles | 96591270925023 | LOVE-SKILL | 1.08 | x6 | 1.2-2 | 8.5 | LE -0.5, Br 4 | 1 | residue (smoke lit from inside) |
| tail | Smoke | particles | 16503748507 | MAINEXP | 1.18 | x11 | 1.4-2.6 | 13 | LE 0, Br 1 | 1 | residue (dark smoke climbs) |
| tail | HeatGlow | particles | 5076152048 | LOVE-SKILL | 1.20 | x1 | 1.3 | 10 | LE 1, Br 2 | 2 | residue (warm light) |
| tail | Motes | particles | 17062454482 | MAINEXP | 1.30 | rate 22 for 1.20 s | 1-1.6 | 1.1 | LE 1, Br 10 | 2 | accent (fine) |
| tail | AshRing | particles | 139071870446239 | ICESHOT | 1.35 | x2 | 2.2 | 11.7 | LE 0, Br 1.5 | 1 | residue (ash settles on the edge) |
| fizzle | Dim | light | - |  | 0.00 | range 13 | - | 13 | - | 2 |  |
| fizzle | FizzleEdge (x2) | mesh disc_planar + decals | 124812867938282 / 72198402690702 | own | 0.00-0.18 | shown 0.12 s | - | 10.5 | decal emissive | 1 | secondary (edge goes dark) |
| fizzle | FizzleInner | particles | 113974948433764 | ORB | 0.00 | x1 | 0.25 | 7.68 | LE 1, Br 3 | 1 | secondary (snuffed) |
| fizzle | FizzleSeal | particles | 92606481798283 | ORB | 0.00 | x1 | 0.9 | 10.8 | LE 0.5, Br 2 | 1 | primary (seal dims) |
| fizzle | GutterCorona | particles | 16892247104 | ARZIE | 0.00 | x1 | 0.55 | 8.5 | LE -1, Br 5 | 1 | primary (sun gutters) |
| fizzle | GutterInk | particles | 16892247104 | ARZIE | 0.00 | x1 | 0.6 | 9 | LE 0, Br 1 | 1 | dark support |
| fizzle | Sputter (x2) | particles | 86376385416081 | LOVE-SKILL | 0.00-0.20 | x1 | 0.1 | 5.5 | LE 1, Br 4 | 1 | accent (core sputters) |
| fizzle | Drips | particles | 16867567145 | LQ | 0.02 | x12 | 0.5-0.8 | 1.6 | LE -1, Br 6 | 1 | secondary (falls to the ground) |
| fizzle | Puff | particles | 16503748507 | MAINEXP | 0.12 | x4 | 0.8-1.1 | 5 | LE 0, Br 1 | 1 | residue |
| fizzle | Spits | particles | 14059561458 | LOVE-SKILL | 0.20 | x12 | 0.3-0.5 | 0.8 | LE 1, Br 8 | 2 | accent |

### R7.6 Measured texture radii (fractions of Size; Edit-mode wall and a radial profile, 2026-12-05)

| Texture | Use | Measured |
|---|---|---|
| 133650067075481 crisp ring | edge flares, shock front, edge ember: Size = R / 0.92 | line peak 0.83, extent 0.69-0.92 (fringe inward) |
| 92606481798283 ornate circle | seal: Size = R / 0.97 | rings 0.69-0.78, points to 0.95 |
| 113974948433764 node circle | inner seal at 0.6 R | circle 0.82, nodes to 0.94 |
| 12402863039 swirl disc | seal shade, ground swirl: Size = R / 0.99 | body 0.78, soft to 0.98 |
| 112951013445634 broken ring | seal whips | 0.64-0.92 |
| 139071870446239 thin swirl ring | seal draw, ash ring: Size = R / 0.9 | 0.52-0.90 |
| 16892247104 spike ring | corona: Size = disc radius / 0.40 | hole 0.37, spikes to 0.81 |
| 86376385416081 hard disc | sun: Size = radius / 0.59 | disc 0.59, halo to 0.80 |

### R7.7 Sheets and boards (all in `captures/demos/DEMO-EXPLOSION/`)

| File | Build | What it shows |
|---|---|---|
| `d2wa_*`, `d2wb_*`, `d2wc_*` | 40 | the "before": wide d65, close d42, side d41, light / dark, 0.25x hit, top, low, close d29 |
| `d2w_proof_b40_vs_love_wide65.jpg`, `_close42.jpg` (+ `_stills.jpg`) | 40 | phase boards and still numbers against Love's sheets |
| `d2w_close_pairs_own_vs_place.jpg` | - | own hero textures over the nearest place textures |
| `d2wd_b41_wide_d65.jpg`, `_close_d42.jpg`, `_side_d41.jpg` | 41 | first full rebuild pass (28 fps; the close pass has a 0.6 s recorder gap over the hit) |
| `d2w_lineup_b41.jpg` (+ `_love`, `_mainexp`, `_carnage`) | 41 | the still line-up board |
| `d2we_b42_wide_d65.jpg` | 42 | look only: the take ran at 10 fps with frozen clocks (PC out of memory), its time labels are wrong |
| `d2w_lineup_b42*.jpg` | 42 | spoiled take, do not read |
| `d2wf_b43_wide_d65.jpg`, `_side_d41.jpg`, `_close_d42.jpg` | 43 | clean takes on the recovered PC (largest recorder gap 0.069 s) |
| `d2w_lineup_b43.jpg` (+ `_love`, `_mainexp`, `_carnage`, `_love_stills`) | 43 | line-up of BUILD 43 |
| `d2wg_b43_top_d45_markers.jpg` | 43 | top sheet with markers (cyan R, magenta 1.2 R); its recording held two film calls, no board is made from it |
| `d2wh_b43_top_d45_marks.jpg`, `d2wh_b43_top_edge_board.jpg` | 43 | honest-edge top pass, everything on, over 0.94-2.4 s |
| `d2wh_b43_wide_d65_light.jpg`, `d2wh_b43_wide_d65_radius_18.jpg` | 43 | light floor; radius 18 |
| `d2wi_b43_top_d45_ground_layers_only.jpg`, `d2wi_b43_top_ground_edge_board.jpg` | 43 | honest edge of the FLOOR layers alone (seal, edge, ground groups) against the markers |
| `d2wi_b43_side_d41_dark.jpg` | 43 | dark backdrop, side |
| `d2wj_b43_radius6_vs_quality1_board.jpg` (+ sheets `d2wj_b43_wide_d65_radius_6.jpg`, `_quality_1.jpg`) | 43 | radius 6 and quality 1 at beat 3, hit, hit + 0.3, tail |
| `d2wj_b43_low_d41.jpg`, `d2wj_b43_low_board.jpg` | 43 | low view (the "pot" check) |
| `d2wk_b43_hit_slow025_board.jpg` (+ sheet `d2wk_b43_close_d42_slow_0_25_hit.jpg`) | 43 | the hit filmed at 0.25x: twelve frames from 0.94 to 1.40 s |
| `d2wk_b43_readers_side_board.jpg` | 43 | side view with a reader inside (0.6 R, green) and outside (1.2 R, blue), both kept in the shot |
| `d2wk_b43_fizzle_board.jpg` | 43 | soft cancel at 0.50 s: the fizzle |
| `d2w_before_after_b40_b43_wide65.jpg`, `d2w_before_after_b41_b43_wide65.jpg` | 40 / 41 / 43 | matched before / after, same camera and times |
| `d2wl_b44_wide_d65.jpg`, `_side_d41_readers.jpg`, `_top_d45_marks.jpg`; `d2wm_b44_close_d42.jpg`, `_wide_d65_light.jpg`, `_low_d41.jpg` | 44 | sheets of BUILD 44 (the `d2wm` sheets were made, not opened) |
| `d2w_before_after_b43_b44_wide65.jpg` | 43 / 44 | matched before / after of the third round |
| `d2wl_b44_readers_side_board.jpg`, `d2wl_b44_top_edge_board.jpg` | 44 | readers from the side; honest-edge top pass, everything on |
| `d2w_lineup_b44.jpg` (+ `_love`, `_mainexp`, `_carnage`) | 44 | **the final line-up** |

Void, do not read: `d2we_*` and `d2w_lineup_b42*` (10 fps, clock labels wrong); `d2wd_b41_close_d42.jpg` over the hit
(0.6 s recorder gap) and `d2wd_b41_side_d41.jpg` at hit + 0.3. Deleted because the board tool had put slate frames into
them: a first `d2wg` top board and `d2w_before_after_b41_b43_side41.jpg`.

Helpers in the same folder: `d2w_proc.ps1` (sheets + dark-take check), `d2w_board.py` (phase_board with the frame
search kept inside the film, see R7.11), `d2w_lineup.ps1` + `d2w_stack.py` (the line-up), `d2w_still.py`
(still_metrics over a board), `d2w_front.ps1` (own Studio window to the front).

### R7.8 Revision log (round 7)

| Build | Evidence | Change |
|---|---|---|
| 41 | proof boards and still numbers of BUILD 40; close texture pairs | full rebuild on place textures (R7.2) |
| 42 | `d2wd_b41_*` sheets and `d2w_lineup_b41.jpg`: the charge is small in frame and its three beats look alike from d65; at hit + 0.3 ours is a narrow column beside Love's spray; needles are thick bars 100 studs long; the seal lines burn out to a white hoop; the fire turns dark orange within 0.4 s | sun raised 8 -> 11 studs and its steps enlarged (disc 1.5 / 2.5 / 3.6 / 4.8), glow 3.0 -> 4.2 per unit, a shaft into the sky on each beat (12.5 / 22 / 31.5 studs), bigger beat stars; needles Size 20-34 -> 9-15 at Squash 3.5; fireball crown wider and brighter for longer (Spread 70 -> 85, gold held to 45 % of life, LE -0.6 -> -0.4), a cap of fire 1.5-2.2 R up, more and bigger embers (70 -> 110, Spread 22 -> 30 at Drag 3.5); seal Brightness 5 -> 3; smoke 0.14 s later |
| 43 | `d2we_b42_wide_d65.jpg` (look only): dark smoke and black rocks cover the fire from about hit + 0.5 | dark crown and smoke more transparent early, smoke 14 -> 11, rocks 22 -> 14 and smaller and lighter |
| 44 | `d2w_lineup_b43.jpg` and its still numbers (hit: 11 % of the cell against Love's 26 %; hit + 0.3: 11 % against 19 %, a 25-stud cluster beside a 45-stud spray); `d2wk_b43_hit_slow025_board.jpg` | the airborne part opens wider: flame tongues about twice as fast and wider (to about 1.6 R in the air), shard spray from a 30 to a 70 degree cone, faster, larger, dying in the air; fireball bodies faster out and bigger sooner; needles 9-15 -> 11-19 and thinner. Floor layers untouched. Result on `d2w_before_after_b43_b44_wide65.jpg`: pieces now reach about 35-40 studs across at hit + 0.15 / + 0.3, the dense cluster is the same size; still numbers 10 -> 13 % and 11 -> 14 % on that board, 11 % and 11 % on the line-up board (different crop): **the gap to Love's mass is not closed** |

### R7.9 Robustness (BUILD 44, scripted in Play on the recovered PC, 2026-12-05 about 04:55)

| Case | After it (enabled emitters / shown meshes / beams on / clones left in the container), FOV offset | Note |
|---|---|---|
| replay x3, 1.4 s apart | 0 / 0 / 0 / 0, +0.0 | |
| 5 overlaps, 0.15 s apart, 4 studs apart | 0 / 0 / 0 / 0, +0.0 | |
| hard cancel at 1.1 s, counted 0.8 s later | 0 / 0 / 0 / 0, +0.0 | |
| soft cancel at 0.5 s | 0 / 0 / 0 / 0, +0.0 | the fizzle clone (`DEMO-EXPLOSION-FIZZLE`) is in the container 0.15 s after the cancel; the look is on `d2wk_b43_fizzle_board.jpg` (BUILD 43, the fizzle is unchanged in 44): the sun shrinks, the seal dims to a thin red line, a broken ember ring and a rust puff, clear by about 1.4 s, no blast |
| soft cancel at 1.05 s | 0 / 0 / 0 / 0, +0.0 | committed, no fizzle, as designed |
| quality 1 | 0 / 0 / 0 / 0, +0.0 | look: `d2wj_b43_radius6_vs_quality1_board.jpg` (BUILD 43): whiteout, needles, ink needles, fire and tail all still read |
| radius 6, radius 18 | 0 / 0 / 0 / 0, +0.0 | looks: the same board (radius 6) and `d2wh_b43_wide_d65_radius_18.jpg` (BUILD 43): same proportions at both sizes |
| `Demo.reset()` at 1.2 s, counted 0.1 s later | 0 / 0 / 0 / 0, +0.0 | |

Output during the run: no error and no warning from the effect or the kit.

An earlier run of the same cases on BUILD 43 while the PC was out of memory reported "no fizzle" for the soft cancel at
0.5 s: `Cancel` measures the elapsed time with `os.clock`, the client had frozen during the wait and the cast was past
the snap by wall time. That is correct behaviour for a frozen client, not a bug of the effect; on the healthy PC the
fizzle plays (both BUILD 43 and BUILD 44).

### R7.10 Numbers

- Expected live particles (`Demo.liveCurve`), BUILD 44: peak 537 at 1.00 s at quality 3, 377 at quality 2, 182 at
  quality 1 (BUILD 43: 511 / 358 / 170).
- `Kit.estimate`, BUILD 44, quality 3: 113 emitters, 22 beams, 5 meshes, 2 lights, 39 textures, 658 burst particles,
  peak 802 (BUILD 43: 632 / 776); quality 1: 86 emitters (28 layers skipped), peak 273.
- Frame time while recording, frame cap on (about 60 fps), window maximised, one 4.85 s pass each
  (frames counted / longest frame):

| Build | Pass | Frames | Longest frame |
|---|---|---|---|
| 43 | top d45 | 325 | 19 ms |
| 43 | wide d65, light floor | 324 | 19 ms |
| 43 | wide d65, radius 18 | 292 | 29 ms |
| 43 | top d45, floor layers only | 324 | 19 ms |
| 43 | side d41, dark | 292 | 19 ms |
| 43 | wide d65, radius 6 | 306 | 19 ms |
| 43 | wide d65, quality 1 | 306 | 22 ms |
| 43 | low d41 | 291 | 19 ms |
| 43 | close d42 at 0.25x (6.15 s) | 375 | 33 ms |
| 43 | side d41 with two readers | 291 | 19 ms |
| 44 | wide d65 | 290 | 37 ms |
| 44 | side d41 with two readers | 306 | 20 ms |
| 44 | top d45 | 291 | 19 ms |
| 44 | close d42 | 323 | 26 ms |
| 44 | wide d65, light floor | 324 | 23 ms |
| 44 | low d41 | 287 | 25 ms |

  No frame over 50 ms in any of these passes; the largest recorder gap of these takes is 0.069 s.
- BUILD 41, not recording, camera at 42 studs: longest frame 26 ms between 0.85 and 1.7 s of the cast.
- **Not measured: BUILD 40 in the same session.** The BUILD 40 module was replaced by the rebuild before a frame-time
  run was made, so "performance against BUILD 40" is open. For the size of the change: BUILD 40's estimate in round 6
  is in section 8 below.

### R7.11 Known gaps (BUILD 44)

1. **Mass against Love, the main gap.** `d2w_lineup_b44.jpg`: at the hit ours is a clean white ball about 22 studs
   wide with thin needles; Love's is a pink-white mass about 45 studs wide with coloured structure inside it
   (`still_metrics`: 11 % of the cell against 26 %). At hit + 0.3 ours is a 25-stud gold cluster with single outlined
   pieces out to 35-40 studs; Love's is a 45-stud spray with dark partners in it (11 % against 19 %, and the tool's
   "NO DARK" flag: 1 % darker-than-backdrop area against 5 %). BUILD 44 widened the pieces, not the dense body.
2. **The hit ball has no inner structure**: for about 0.08 s it is flat white (`d2wk_b43_hit_slow025_board.jpg`,
   1.02-1.07). Its edge is good from 1.10 on (spiky white with a yellow rim).
3. **The whiteout reaches the 1.2 R reader at chest height on the hit frame** (`d2wk_b43_readers_side_board.jpg`,
   `d2wl_b44_readers_side_board.jpg`, 1.03-1.05): the camera-facing flash is about 2.4 R wide in the air for two or
   three frames; by 1.12 the white mass is inside R. The brief frees what is above the floor; round 5 had treated the
   same thing as a fault (R23). A judgement for the lead.
4. **Top view**: the floor layers alone end on R (`d2wi_b43_top_ground_edge_board.jpg`: white front on the cyan
   markers at 1.13-1.33, soft glow to about 1.1 R, seal burn and scorch inside R). With everything on
   (`d2wl_b44_top_edge_board.jpg`) the airborne fire covers the floor line from about 1.1 to 1.6 s and reads about
   1.4 R wide from straight above, single tongues to about 2.2 R. From a top-down camera the edge is honest during
   the warning (0-1.0 s) and again from about 1.7 s, not in between.
5. **The flame tongues read as separate outlined blobs** once they fly far (`d2wl_b44_readers_side_board.jpg` 1.22 /
   1.31, upper left): few, large, far apart. More and smaller pieces, or a second texture, would read as fire.
6. **Light floor**: the charge is still pale on a white floor (`d2wh_b43_wide_d65_light.jpg` 0.15-0.38: white ring on
   white, the feed strands barely show); the hit and the fire read well there. The ink stamp is authored at 0.06 s; no
   sheet caught its frames.
7. **Third warning beat**: its flash is about 13 studs wide (`d2wj_b43_low_board.jpg` 0.64); the hit mass is about
   3x its area in the side views, which is the rule's lower limit, and a first-time viewer could take beat 3 for a
   small hit.
8. LOVE-SKILL supplies 32 of 140 layers and MAINEXP 36 (23 % and 26 %); twelve of the 37 place textures are Love's.
9. Not checked: the flow direction of the two beam strips against the sun in a close shot; a moving caster; a real
   server; `d2wm_*` sheets (BUILD 44 close, light, low) were made and not opened; BUILD 40 frame times.
10. Tool note: `phase_board.py` searches the whole video for the nearest clock value, and the slate after the END mark
    carries clock values of the last pass again, so boards of a recording's LAST pass sometimes show the empty stage.
    `d2w_board.py` in the captures folder restricts the search to the film (longest run of rising clock values).

### R7.12 Phase A, part 2: BUILD 45 and 46 (2026-12-05, batches `d2xa` .. `d2xj`; R7.5 to R7.11 above describe BUILD 44)

**Why.** The lead's reading of `d2w_lineup_b44.jpg`: the hit frame is a flat white ball with rays, the mass is half of
Love's, there is no dark partner at hit + 0.3, far tongues read as outlined blobs, the airborne fire hides the floor
edge from above for half a second, the charge is pale on a white floor. The entry point (R7.3) and the timing (R7.4)
did not change.

**The finding that drove the rebuild of the hit.** A texture wall of the fire flipbooks used for BUILD 44's mass
(87962185594365, 16860226897, 16860307403, 13997926164) shows a shape only a quarter to a third of the cell wide and
empty cells after 6-8 of 16 frames: the fireball was a cluster of small pieces under white glow. The place's
FULL-CELL cloud textures make a body with inner structure at negative LightEmission: CARNAGE's fire-cloud ring
9841261433 (gold fire with dark rims), CARNAGE's mottled burst 129686026550546 (speckle shell and dark ember matter),
LOVE's smoke cloud 96591270925023 (billows). Size 11 of them is a ball about 20 studs wide.

**Layer table, changes against R7.5** (group `hit` unless said; UP = `Orientation = FacingCameraWorldUp`):

| Layer | Change | Texture (source) | Count, life | Size (studs, half-width) | Colour, LE, Brightness | ZOffset |
|---|---|---|---|---|---|---|
| Flash | 0.16 s -> 3 frames, smaller | glow (LOVE) | 2, 0.05 | 20 -> 14 | white, 1, 5 | 6 |
| FlashStar | weaker, shorter | flares8 (MAINEXP) | 1, 0.08 | 16 -> 0 | gold-white, 1, 6 | 5 |
| Burst | now the coloured rim of the body | spiky burst | 2, 0.2 | 9 -> 17 -> 20 | gold -> amber -> orange, -0.75, 6 | 0.2 |
| BodyEmber (new, UP) | rust speckle shell | mottled (CARNAGE) | 2, 0.5-0.65 | 9 -> 12 -> 13 | orange -> rust -> deep rust, -1.5, 5 | 0 |
| BodyCloud (new, UP) | orange fire cloud | cloud (LOVE) | 2, 0.45-0.6 | 7.5 -> 10.5 -> 12 | amber -> orange -> rust, -1, 6 | 1.0 |
| BodyGold (new, UP) | gold fire, inner structure, front layer | fire ring (CARNAGE) | 3, 0.4-0.55 | 7 -> 10 -> 11.5 | gold -> amber -> orange, -0.75, 6 | 1.8 |
| HotCore (new) | white-hot core, a third of the body | hard disc (LOVE) | 1, 0.3 | 3.4 -> 2.6 -> 0.6 | white, 1, 5 | 2.6 |
| FireCore | smaller | fire puffs (ICESHOT) | 3, 0.25-0.35 | 3 -> 4.5 | white -> gold-white, 1, 4 | 2.3 |
| HitInk (new) | dark pieces inside the body | shards (LOVE) | 9, 0.3-0.45 | 4.2 -> 2 | #241008, 0, 1 | 1.6 |
| DarkEmber (new, UP) | dark ember matter round the body | mottled (CARNAGE) | 2, 0.6-0.85 | 9 -> 13 -> 14.5 | deep rust -> soot, 0, 1 | -1 |
| RiseCloud, RiseGold (new, UP) | the bloom climbs: carrier `Rise` at 1.1 R, box 0.5 R x 0.9 R x 0.5 R, speed 16-38, drag 3 | cloud, fire ring | 5 each, 0.5-0.8 | 5 -> 7.5-8.5 -> 9-10 | as BodyCloud / BodyGold | 1.0 / 1.8 |
| RiseFlames (new, UP) | flame tips, behind the clouds | fire puffs | 7, 0.45-0.7 | 4 -> 7.5 -> 8.5 | amber -> orange -> rust -> deep rust, -1.25, 5 | 0.1 |
| BloomSmoke (new, UP) | dark smoke behind the bloom from hit + 0.04 | smoke 8x8 (MAINEXP) | 9, 0.9-1.4 | 6 -> 10.5 -> 13 | #7a3414 -> #3c1a10 -> soot, 0, 1 | -2.5 |
| FireBlobs | 14, in a 32 degree cone up | fire blobs (FIREBALL) | 14, 0.5-0.85 | 2.5 -> 6.5 -> 3 | gold -> amber -> orange, -0.8, 6 | 1.2 |
| CrownFire, CapDark (new, UP) | crown at 2.0 R, hit + 0.1 / + 0.14 | fire ring | 3 / 2 | 3.5 -> 7.5 -> 9 / 5 -> 11.5 | gold .. rust, -0.75, 6 / deep rust -> umber, 0, 1 | 0.8 / -1.5 |
| PillarCore (beam) | thinner, shorter | strands | 0.22 s | width 5 -> 1.5 | white, 1, 4 | 2 |
| Shards | thin spray up (was large pieces in a 70 degree cone) | shards (LOVE) | 56, 0.3-0.55 | 1.9 -> 0.6, squash 1.2 | gold-white -> orange, -1.5, 7 | 1.5 |
| FloorFire (new, `ground`, flat) | the floor burns inside R | fire ring | 2, 0.55-0.7 | 0.5 R -> 0.98 R -> R (body 0.9 of Size) | gold -> amber -> rust, -0.75, 6 | 0.3 |
| ShockInk, ShockFront, EdgeEmber (`ground`) | drawn in front of the fire | crisp ring (ICESHOT) | unchanged | unchanged (line on R) | unchanged | 3.6 R (37.8) |
| BloomRing, BloomRingInk (`bloom`, UP) | smaller, amber to rust, behind the clouds | spike ring (ARZIE) | 1, 0.75 | 6 -> 10 -> 12 | amber -> orange -> rust, -1, 6 | 0.1 |
| BloomRing2, BloomRing3 (`bloom`, UP) | off-centre copies higher up | spike ring | 1 each | 3 -> 8 -> 10 / 2 -> 6 -> 8.5 | | |
| Petals (new, `bloom`) | flame petals that overlap the body, 38 degree cone up | licks (LQ) | 14, 0.4-0.65 | 3.5 -> 8 -> 5 | gold -> amber -> orange -> rust, -1.25, 6 | 1.3 |
| TonguesMid (new, `bloom`) | short tongues at the waist | flames (CHARA-SLASH) | 16, 0.3-0.45 | 2.4 -> 5.5 -> 3 | gold-white .. rust, -1.5, 6 | 1.2 |
| Smoke, SmokeLit (`tail`) | upright cards, narrower cone | unchanged | | | | |
| SunBody, SunCore (`sun`) | body orange -> amber at LE -1 Br 6 (was amber -> gold, -0.75, 7); core 0.5 of the disc (was 0.8), Br 5 | hard disc | | | | |
| SunGlow (`sun`) | weaker (transparency 0.78 / 0.7) | glow | | | | |
| SealOuter, SealInner (`seal`) | orange -> amber -> gold at LE -0.5 Br 5 (was additive gold-white); inner circle gold, Br 3 | ornate / node circle (ORB) | | | | |
| FeedStrand (beams, `feed`) | orange -> amber -> gold, LE 0.35, Br 3 (was additive to gold-white) | strands (AQUA-AURA) | | | | |
| EdgeWarn ink decal (`edge`) | alpha 0.15 -> 0.4 | own | | | | |

Removed: PillarFire, DarkCrown, FireB, FireC, Cap, CapFire, TonguesBig, TonguesSmall, and BUILD 45's Veil (a soft
glow behind the bloom that could not be seen on any still). `scaledTemplate` now multiplies every ZOffset by the
radius factor (`Kit.rescale` leaves ZOffset alone).

Sources (BUILD 46, `Demo.sources()`): AQUA-AURA 15, ARZIE 7, CARNAGE 9, CHARA-SLASH 4, FIREBALL 8, ICESHOT 13,
LOVE-SKILL 36, LQ 12, MAINEXP 33, ORB 4, own 5, total 146: Love 25 %, MAINEXP 23 %. Estimate: 119 emitters, 22
beams, 5 meshes, 2 lights, 37 textures, 629 burst particles.

**Sheets and boards** (all in `captures/demos/DEMO-EXPLOSION/`; before / after boards have BUILD 46 left, BUILD 44 right):

| Board | What it shows |
|---|---|
| `d2x_lineup_b46.jpg`, `d2x_lineup_b46_h108.jpg` (parts `_love`, `_mainexp`, `_carnage`) | final still line-up at 1.03 / 1.33 (the recipe of `d2w_lineup_b44.jpg`) and 0.08 s later |
| `d2x_lineup_b45.jpg`, `d2x_lineup_b45_h108.jpg` | interim line-up of BUILD 45 |
| `d2x_ba_wide_b46.jpg`, `d2x_ba_side_b46.jpg` (readers), `d2x_ba_close_b46.jpg`, `d2x_ba_low_b46.jpg`, `d2x_ba_light_b46.jpg` | matched before / after at d65, d41, d42, low d41, light backdrop |
| `d2x_ba_top_b46.jpg`, `d2x_top_floor_b46.jpg`, `d2x_top_radius_b46.jpg` | top d45 with markers at R and 1.2 R: before / after; all layers against floor groups only; radius 18 and 6 |
| `d2x_ba_hit025_b46.jpg` | the hit at 0.25x from close d42, ten frames, both builds |
| `d2x_dark_light_b46.jpg`, `d2x_radius_b46.jpg`, `d2x_quality_b46.jpg`, `d2x_fizzle_b46.jpg` | dark against light backdrop; radius 6 (d65) and 18 (d100); quality 1 against 3; soft cancel at 0.5 s against a full cast |
| `d2x_pushed_b46.jpg` | filmed after the runtime install (new kit) against the take before it |
| `d2x_ba_wide_b45.jpg`, `d2x_ba_side_b45.jpg`, `d2x_ba_top_b45.jpg` | BUILD 45 interim |

Contact sheets: `d2xa_*` (BUILD 44 baseline, 0.25x), `d2xb_*`, `d2xc_*` (BUILD 45), `d2xd_*` .. `d2xj_*` (BUILD 46).
Helpers in the same folder: `d2x_harness.luau` (film / freeze / perf / nine robustness cases), `d2x_install.luau`,
`d2x_ba.ps1`, `d2x_lineup.ps1`, `d2x_curve.py`, `d2x_proc.ps1`, `d2x_patch.py`.

**Revision log.**
- BUILD 45: hit body and climbing bloom rebuilt on the full-cell clouds (upright cards); whiteout cut to 3 frames;
  far tongues replaced by petals and a thin spray; dark smoke, ember matter and dark pieces added; floor fire added;
  edge rings drawn in front of the fire. First stills: twelve gold flame puffs in front made one flat lemon flame
  (moved behind the clouds, amber to rust), the climb left the d65 frame (box lower, speeds down), the corona ring
  stood out as a flat yellow shape (smaller, amber, behind).
- BUILD 46: flash star and white fire core cut down (the hit frame was still a white splat after the glow died, from
  the star and the puffs, not from the glow); the invisible veil removed; the charge re-tinted for light floors.

**Robustness (BUILD 46, scripted in Play, 2026-12-05 about 05:35).** Enabled emitters / shown meshes / beams on /
clones left, after each case: replay x3 1.4 s apart 0 / 0 / 0 / 0; 5 overlaps 0.15 s and 4 studs apart 0 / 0 / 0 / 0;
hard cancel at 1.1 s 0 / 0 / 0 / 0; soft cancel at 0.5 s 0 / 0 / 0 / 0 with the fizzle clone present 0.15 s after
the cancel; soft cancel at 1.05 s 0 / 0 / 0 / 0, no fizzle clone; quality 1, radius 6, radius 18 each 0 / 0 / 0 / 0;
`Demo.reset()` at 1.2 s with the camera feel on 0 / 0 / 0 / 0; `Kit.activeMeshes()` 0 and camera FOV 60.0 at the end.

**Numbers.** Live particle peak at quality 3 / 2 / 1: 509 / 357 / 177 at 1.00 s (BUILD 44: 537 / 377 / 182). Frame
times, one Play session, 60 fps cap on, wide d65: idle baseline p50 16.6 / p95 17.7 / max 19.5 ms; three plays in a
row p50 16.6 / p95 18.2 / p99 18.9 / max 19.8 ms (775 frames). Longest game frame per filmed pass 18-36 ms, except
one 53 ms frame in `d2xb` "b45 wide d65" (void, filmed again). Still numbers: scorecard.

**Known gaps (BUILD 46).**
1. Size against Love: 10-11 % of the d65 cell at the hit and at hit + 0.3 against 26 % and 19 %; the 18 % target of
   the brief was not reached and cover went down against BUILD 44 (white glow and far tongues were removed). A dense
   body 1.1 R wide would have to be taller than the frame to reach it.
2. No haze round the bloom (Love's tinted area is 12.8 % against 5.7 %); the glow layer tried for it did not show.
3. The three whiteout frames are a white ball with needles; a frame grab at the cue shows that.
4. The edge rings are drawn in front of everything within 38 studs toward the camera: a character standing on the
   ring has the line across the legs for up to 1.5 s. Checked at wide, side, close and top cameras only.
5. From a camera 45 studs straight up the airborne fire still projects to about 1.7 R (it is 30 studs tall and
   upright cards are not edge-on there); the edge reads because it is drawn over the fire.
6. The corona ring shows as a flat yellow outlined shape on one side of the body for about 0.15 s
   (`d2x_ba_low_b46.jpg` + 0.15).
7. Charge on white floors: sun and seal read gold; the beat stars, bursts and shafts are additive white.
8. Beat 3 against the hit was not re-measured. Nothing was judged in motion or beside a reference in one frame.

### R7.13 Phase B: BUILD 47 and 48 (2026-12-05, batches `d2ya` .. `d2y82`, reference place, pair shots on film; brief `briefs/demo2_explosion_phaseB.md`)

**Why.** BUILD 46 had only been judged on stills from separate recordings. Filmed in one shot beside LOVE-SKILL
(radius-matched at R 18, default radius, scale-matched), MAINEXP and CARNAGE, the 0.25x film showed what stills
hid: the three hit frames were one round white ball with needles that stood still, the pillar line did not move,
a flat lemon shape sat on one side from hit + 0.13 to + 0.3 s, there was no low haze and no fine grain, and the
edge ring was drawn over characters. Entry point (R7.3) and timing (R7.4) did not change: hit at 1.0 s, beats at
0.14 / 0.40 / 0.62, whiteout three frames.

**Layer table, changes against R7.12** (group `hit` unless said; sizes are half-widths at R 10.5):

| Layer | Build | Change | Texture (source) | Count, life | Size | Colour, LE, Brightness | ZOffset |
|---|---|---|---|---|---|---|---|
| Flash | 47 | one sprite, gold-white, smaller | glow (LOVE) | 1, 0.05 | 18 -> 12 | white -> gold-white, 1, 5 | 5 |
| FlashSheets (new) | 47 | torn sheets in random planes (`VelocityPerpendicular`, speed 0.01, spread 180): the flash changes shape every frame | sheets 16151520120 (LOVE) | 16, 0.045-0.06 | 14 -> 25 +-6 -> 13 | white, 0.6, 5 | 4.5 |
| FlashLobes (new) | 47 | tinted lobes in the white | sheets (LOVE) | 5, 0.06-0.09 | 4 -> 12 +-3 -> 8 | gold -> amber, -0.5, 6 | 5.6 |
| FlashInk (new) | 47 | dark shards born small and thrown out (`VelocityParallel`, speed 130-250, drag 9) | shards 4x4 (LOVE) | 7, 0.07-0.11 | 1.2 -> 4.4 -> 2.4 | #1a0a05, 0, 1 | 6.5 |
| FlashHalo (new) | 48 | gold to orange rim round the white, sheets in random planes | sheets (LOVE) | 8, 0.05-0.08 | 16 -> 31 +-6 -> 17 | gold -> orange, 1, 3.5 | 4 |
| Needles | 47 | half as many, half the life | as before | 14, 0.06-0.09 | 7 -> 17 | as before | as before |
| Blades (new 47, changed 48) | 48 | blades all round, gone in 0.1 s (BUILD 47: spread 110, life 0.08-0.14, they bunched and stood) | blades 13751934467 (LOVE) | 14, 0.06-0.1, speed 150-260, drag 7, spread 180 | 0 -> 5.2 -> 0 | white -> gold, 1, 5 | 3 |
| PillarCore (beam) | 47 | moves and ends sooner: TextureSpeed 5 -> 9, duration 0.22 -> 0.13 s, width 0.17 -> 0.09 | as before | | | | |
| FireCore | 47 | a little more and larger | fire puffs (ICESHOT) | 5, 0.3-0.45 | 3.2 -> 5.2 | as before | as before |
| HeatVeil (new) | 48 | warm glow that stays in the core for 0.6 to 1.0 s, delay hit + 0.03 | glow (LOVE) | 3, 0.6-1.0, speed 2-6 | 4 -> 8 -> 11 -> 14 | gold -> amber -> rust, 1, 2; transparency 0.45 at best | 3 |
| ShockInk, ShockFront, EdgeEmber | 47 | the honest ring: ZOffset 3.6 R -> 0.6 (ShockInk 0.45). A ZOffset moves the depth test too, so the old value painted the ring over characters | as before | | | | 0.6 |
| Petals (group `bloom`) | 47 | the flat yellow shape: now a small burst of licks on `TongueA` | licks | 7, 0.4-0.6, speed 34-60, spread 42 | 3 -> 7 -> 4.5 | amber -> orange -> rust -> deep rust, -1.25 | 0.5 (was 1.3) |
| Petals2 (new, `bloom`) | 47 | second, smaller burst on `TongueB`, delay hit + 0.1 | licks | 6, 0.35-0.55, speed 40-66, spread 34 | 2.5 -> 6 -> 4 | gold -> amber -> orange -> rust, -1.25 | 0.5 |
| HazeVeil (new, `tail`) | 47 | low haze on carrier `HazeLow` (1.3 R x 2.5 x 1.3 R at 2.2 up), box volume, delay hit + 0.05, CountScale 0.5 | veil 4x4 100250248354578 (LOVE) | 14, 1.5-2.8, speed 3-12, drag 2.4 | 5.4 -> 7.2 -> 8 | amber -> rust -> umber, 0.5, 1.5; transparency 0.45 at best | -1 |
| HazeRoll (new, `tail`) | 47 | haze rolling out along the floor (attachment at 1.6 up, spread 0 x 180), delay hit + 0.02, CountScale 0.5 | cloud (LOVE) | 11, 0.7-1.6, speed 15-23, drag 3.2 | 0 -> 4.6 -> 5.2 -> 5.6 | #e0763a -> #7a3a1e -> soot, 0.1, 1.4 | 0.3 |
| Grain (new, `tail`, Tier 2) | 47 | the fine tier: sun dust thrown out, then climbing slowly and hanging for 1.2 to 2.8 s, CountScale 0.5 | speck 13712002093 (LOVE) | 60, 1.2-2.8, speed 22-60, drag 3.9, accel (0, 6, 0) | 8 -> 2 -> 0 (the texture's dot is a small part of the cell) | gold-white -> gold -> orange, -1, 25 | 2 |

Template facts, BUILD 48: 129 emitters, 22 beams, 2 lights; 156 texture uses (LOVE-SKILL 45, MAINEXP 33, ICESHOT
13, LQ 13, AQUA-AURA 15, CARNAGE 9, FIREBALL 8, ARZIE 7, CHARA-SLASH 4, ORB 4, own 5). Live particles peak 611 at
quality 3 (1.04 s), 196 at quality 1.

**Revision log (Phase B).**

| Build | What | Evidence |
|---|---|---|
| 46 | "before" pair shots: five recordings, tables in the scorecard | `d2ya` .. `d2ye`, `*_pair_*_1x.jpg`, `*_pair_*_slow.jpg`, `*_pm_*_1x.jpg` |
| prototypes | client-side patched clones of the template beside BUILD 46 in one shot: hit pieces (three tries: the first had a black hole in the centre and a flash smaller than beat 3), haze (the first was a 6-stud clump), the ring ZOffset, petals found as the flat yellow shape by isolating layers on a freeze | `d2yp1_hit_crop.jpg`, `d2yp2_p2_ab_hit.jpg`, `d2yp2_p2_ab_tail.jpg`, `d2yp3_p2_edge.jpg`, `d2yp4_p3_ab_hit.jpg` |
| 47 (revision 1) | hit of broken, tinted and dark pieces in three frames; haze and grain; honest ring; petals; hit measured larger than beat 3 | `d2yf` .. `d2yh` pairs, line-up v1 `d2y_lineup_v1_b47_*.jpg` |
| 48 (revision 2) | from the line-up's dark board (hit still a compact ball) and the pair film (blades bunched and still, core went cold at once): FlashHalo, Blades all round, HeatVeil | `d2yq1_r2_proto_close.jpg`, `d2y_b47_b48_close.jpg` |
| 48, final set | pairs, final line-up, boards against BUILD 46, readers' cameras, overlaps, replays, radii, quality 1, robustness, frame times; filmed twice (runtime revision 157, then 158 after the kit was installed again; the boards are revision 158) | `d2y8k` .. `d2y82`, `d2y_lineup_final_b48_*.jpg`, `d2y_b46_b48_*.jpg`, `d2y_b48_*.jpg` |

**Boards of BUILD 48** (all in `captures/demos/DEMO-EXPLOSION/`): line-up `d2y_lineup_final_b48_light.jpg`,
`_dark.jpg`, `_light_crop.jpg`, `_dark_crop.jpg`; against BUILD 46 in one shot `d2y_b46_b48_wide.jpg` (d65),
`d2y_b46_b48_close.jpg` (d42), `d2y_b46_b48_low.jpg`, `d2y_b46_b48_top.jpg` (R markers), each light and dark, 0.25x
row and real-time row; `d2y_b46_b48_beat3_vs_hit.jpg`; `d2y_b46_b48_edge_readers.jpg` (six cameras, BUILD 46 row
above BUILD 48 row); `d2y_b47_b48_close.jpg`; `d2y_b48_overlaps_replays.jpg`; `d2y_b48_radius_quality.jpg`; pairs
`d2y8l_pair_loveR_*.jpg`, `d2y8m_pair_loveD_*.jpg`, `d2y8n_pair_loveS_1x.jpg`, `d2y8o_pair_main_*.jpg`,
`d2y8r_pair_carn_*.jpg` and the `_pm_` pictures.

**Robustness and numbers, BUILD 48 (Play, reference place, runtime revision 158).** The nine cases of R7.12 plus a
second radius-18 case: instance counts back to `0 / 0 / 0 / 0`, `activeMeshes 0`, `VFXKit_Live` empty, camera FOV
60 after each. Frame cap 60 (59.9 fps just before): baseline p95 17.9 ms, max 18.3; four plays p95 18.1, p99 18.7,
max 21.2; at R 18 p99 20.1 to 20.5, max 23.6 (one single frame of 70.6 ms in one run, not repeated). Five casts
0.25 s apart: longest frame 21 ms on the light backdrop, 31 ms on the dark.

**Known gaps (BUILD 48).**
1. From a camera straight above (45 up) the floor edge is hidden from about hit + 0.11 to + 0.6 s: the fire stands
   between that camera and the whole ring, and the upright cards show as horizontal streaks. A tilted top camera
   and every third-person camera read the near half from + 0.11 s. BUILD 46 only showed the ring from straight
   above because it was drawn through the fire.
2. Against LOVE-SKILL: NO HOT CORES stands at the default radius (1.1 % near-white against 5.4 %), DIM counts as
   standing at the matched radius (it flipped off on one take of four), twinkle is 39 to 47 % against 59 to 67 %.
   The mid phase is one dense saturated column; Love is an airy cloud with three sizes of detail and thrown pieces.
3. On a dark backdrop the hit is still close to a round ball; there is no second shape after the hit.
4. The first rendered frame of the hit is still growing and is no wider than beat 3; from the second frame the hit
   is 3.6 times beat 3 in near-white area and 1.55 times in width.
5. Cost with the frame cap off and on a phone: not measured.

**Helpers of this phase** (`captures/demos/DEMO-EXPLOSION/_tools_d2y/`): `d2y_helper.luau` and `d2y_helper2.luau`
(the two client modules, exact copies of `ReplicatedStorage.D2yRefs.Helper` / `Helper2` in the reference place:
pair, before / after, readers' cameras, line-up, prototype layer, freeze), `d2y.py` (boards, width table,
pair_metrics wrapper), `take.ps1`, `pairset.ps1`, `abboard.ps1`, `edge.ps1`, `lineup.ps1`, `final_r158.ps1`.

## 0. Use and context (rev 5; method: `references/use-and-context.md`)

Stated use: a slow, telegraphed area ultimate on a long cooldown (once a fight), cast at a ground point; the 1.0 s
charge is the dodge window; everything inside the damage radius R (`opts.radius`, default 10.5) when the sun bursts is
hit, and a player one step outside is safe. The brief named no game, so these answers are assumptions recorded here
and designed for.

**Rev 5 decision: bring the blast in to the warning.** The sigil was already honest (it sits on R for the whole
charge) and it carries the identity; growing the warning to round 4's blast (~2.5 R) would have halved the whole effect
relative to the area and lost the charge read at 60-120 studs. A ground area leaves height free, so the blast now grows
up instead of out: the dome's foot stands on R while it rises (Scale R x 1.5 R x R), the mass and the sun crown rise,
the bloom fountains upward, the tail rises and settles inside R. Holds for any radius: every carrier, mesh, particle
size and speed, light range and drift scales with `opts.radius / 10.5`, and edge layers keep their density
(`CountScale`), so the edge sits on the marker at 6, 10.5 and 18 (`d2ul_radius_6_vs_18_top.jpg`,
`d2uf_radius_10_5_vs_18_top.jpg`).

**Rev 6 (BUILD 37-40): mass and motion inside the edge, upward.** The room the honest edge leaves is the column above
the seal: the seal now feeds the sun (prominence loops arching from the seal's rim into the sun, more and taller each
beat, and solar rain drawn down into it), the hit gets a tall white core, a one-frame ink stamp of the emblem and a
ground flash that fills the disc and stops on R, the bloom is two torn fire walls on an open cylinder that climb to
1.4 R / 2.1 R and sink back into the floor, with rimmed pieces rising and falling back inside R and four off-axis pops,
and the tail gets a near-black umber partner that rises straight up. Same edge rules as below; walls stand at 0.96 R /
0.78 R so their foot is inside R.

**What counts as the edge** (use-and-context section 4): the hard edge is a crisp gold line on a disc of exactly R
(`EdgeWarn`, own `sb_edge_line`, ink partner `sb_edge_ink`) during the charge, flaring on each beat (`EdgeBeat1-4`),
then on the hit the shock front runs out to R and stops there (ring_expand at a constant Size R / 0.81, life 0.13) and
a flame-tongue band drawn on a disc of radius R (`EdgeFront`, own `sb_edge_flare`) holds for ~0.45 s before fading;
the dome's rim and the scorch also sit on R. **What may pass it:** thin speedline / star spikes (one or two frames),
needles, single sparks and chips, fine dust (`EdgeDust`, gone by ~1.3 R), light on the floor (Pop light 1.5 R), and
the camera flash (`Kit.flash` in `feel`, screen space). Nothing dense: no sprite, smoke, ring or mesh body.

Measured fact behind the sizes: a ParticleEmitter's Size is half the drawn quad, so a sprite's visible radius is Size x
the texture's drawn-radius fraction (measured from the PNGs at alpha > 0.25; list in the module header). Round 4 read
Size as a diameter-like extent; that is why its blast reached ~2.5 R.

| Question | Answer | Design consequence (layer or value) |
|---|---|---|
| The one verb | detonate (after a telegraph) | A ground sigil plus an airborne sun that charges, dips and bursts; no projectile, no travel |
| How often it plays, overlaps | once a fight; two casters can overlap | It may be staged and fill the frame once (whiteout, shake, FOV punch); overlaps stay gold, not white (`d2tr_overlap_x4.jpg`) |
| Who must read it, what each learns | targets inside the radius: "where, and when to leave"; caster: "it landed"; others: "something big there" | The warning is ground + rhythm: SigilOuter at the damage radius for the whole charge, three pulses at 0.14 / 0.40 / 0.62 that grow, a black Pinch and screen dim at 0.92 as the last call; the pay-off (whiteout, dome, crown) is for the caster |
| Camera and distance | caster third person 20-45 studs; targets inside the radius and others 40-120 studs | The read lives in the large tier: sigil, 18-stud photosphere, ring, dome; checked at `close`, `low`, `top`, 60 and 120 (`d2tq_*`, `d2tr_wide_d60.jpg`, `d2to_wide_d120.jpg`) |
| Where it lives | fixed at a world ground point (`opts.cf`) | World-space carriers; nothing follows the caster |
| Gameplay shape, moment the hit counts | radius `Demo.RADIUS` = 10.5 studs (the SigilOuter disc radius), damage on the 1.0 cue | Rev 5: every dense layer ends on R in every phase (edge line, shock front, EdgeFront band, dome rim, scorch); the cue is the first white frame (between the +0.045 and +0.082 cells of `d2uf_radius_top_hit_from_0_95.jpg`, from = 0.95) |
| What else is on screen | other players fighting nearby, HUD; Baseplate lighting; light and dark places | Rev 5: the full-screen white is a camera flash (`Kit.flash`, In 0.015 / Out 0.12, then a 0.1 warm flash) only when `feel` is on; the world whiteout sprite stays inside R (Flash Size 15, hard_glow). The tail rises inside R and is clear at about 3.6 s; dark partners (CoronaBody, HazeRingInk, rust lick outlines, edge ink) for light floors |

Reactions:

| Varies | States or range | What changes in the effect | What stays the same | `play(opts)` input |
|---|---|---|---|---|
| Damage radius | any; filmed 6, 10.5 and 18 | Every part scales around the ground point (carrier and mesh positions and sizes, particle sizes and speeds, attachments, mesh drift and gravity, light range); counts follow per layer (`CountScale`: edge dust x k, bloom fine layers and chips x sqrt k, the core constant) | Timing, palette, the edge on R | `opts.radius` (default `Demo.RADIUS` 10.5) |
| Quality / viewer distance | q1..q3 | q1 keeps sigil, edge line, corona, pulses, whiteout, fireball, dome, crown; drops spikes, rocks, column, swirl, fine layers, motes (`d2uh_wide_q1.jpg` vs `d2uh_wide_q3.jpg`) | The read, the edge and the cue | `opts.quality` |
| Interrupt | cancel at any time | Rev 5: `h:Cancel()` before the snap (< 0.90 s) removes the cast and plays the fizzle ("DEMO-EXPLOSION-FIZZLE", same radius): the sigil dims to orange and spins down, the inner rings snuff in 0.25 s, the edge flickers rust and goes out, the corona gutters 9.5 -> 2.5 with a flickering transparency, sputters, ember drips, a small rust puff rises, a dim light. After the snap `h:Cancel()` lets live particles finish; `h:Cancel(true)` / `D.reset()` remove everything at once (fizzle included) | | handle |

Radius evidence (BUILD 36, `d2uf`): `d2uf_radius_10_5_vs_18_top.jpg`, `d2uf_radius_top_hit_from_0_95.jpg`,
`d2uf_radius_10_5_vs_18_wide.jpg`, `d2uf_radius_wide_hit_from_0_95.jpg` (both radii in one pass, cyan marker rings of
48 neon parts at 10.5 and 18 studs) and `d2ul_radius_6_vs_18_top.jpg` / `_wide_hit_from_0_95`. Hit frame, top view
(frames read at full resolution with the markers of the frame before overlaid, scratch script): the bright body
(luminance > 200) reaches a median 1.04 R on the hit frame and 1.04-1.06 R on the next two, 0.98-1.00 R after (both
radii; radius 6: 0.98 / 1.08 / 1.04 / 1.02 R). Outside R on those frames only thin star spikes (to ~1.7 R for 1-2
frames), a faint warm halo to ~1.15 R, single chips and sparks. In the wide view the gold EdgeFront band covers the
cyan dots. No cell of the full passes shows a dense layer outside R; the closest are the tail's smoke wisps at
2.0-2.4 s (to ~1.2 R, translucent; `d2uf_radius_10_5_vs_18_top.jpg`, `d2ug_top.jpg` 2.025).

Difference table against the nearest reference (LOVE-SKILL), after rev 4:

| Axis | Love | Ours | Different? |
|---|---|---|---|
| Silhouette and motif | heart in a pink cloud mass, round blob bloom with outlined blobs tumbling | sun sigil on the ground + a boiling photosphere of outward flame prominences; at +0.3 a crown of velocity-parallel flare tongues; a dome of flame tongues; a travelling gold floor ring | yes |
| Texture families | Love's cloud, heart, spray, outlined blob sprites | own `sb_sun_crown`, `sb_corona_strip`, `sb_flare_wisp_4x4`, `sb_haze_ring`, `sb_lick_4x4` carry the identity; library textures only in supporting roles | yes |
| Motion types | cloud churn, spray, tumbling debris | radial: prominences pushed outward, streaks and motes pulled inward, collapse to a point, tongues thrown outward, a ring travelling along the floor | yes |
| Colour family and value structure | magenta / pink with purple-black smoke | gold-white -> gold -> amber -> rust -> maroon, rust outlines as dark partners | yes |
| Timing structure | airborne charge with beats, dip, whiteout, mist | same family (charge with three beats, dip, whiteout, tail), asked for by rev 2-4 | no |

Swap test: the sigil is the damage radius and the sun collapses into it, so the look carries this ability's job (a
telegraphed ground blast); moved onto a melee hit, a projectile or a self-buff it would promise an area and a delay
that are not there. It would fit another telegraphed ground ultimate of the same theme, which is the intended family.

## 1. Concept

A sun sigil draws itself on the ground while a second sun charges in the air 6.5 studs above it: a sun-crown corona
appears at once and grows from 3 to 12.5 studs around a white core, gold streaks fall into it from a 30-stud shell, motes and chips lift
off the floor, and three pulses land at 0.14, 0.40 and 0.62 s, each a different event and each stronger than the
last (rev 3): a star flare and lens streak; a needle burst and chips thrown out; a gold ring snapping inward with a
light shaft, a flash, a long streak and debris lifting. The streaks and sparkles stop at 0.62, so the charge thins.
At 0.92 everything collapses into a black pinch and the screen dims. On the 1.0 cue the sun bursts: whiteout, radial
needles and speedlines, a ground shock ring, a 15.5-stud corona dome whose flame tongues stand around it for ~1 s,
spikes, lava rocks, sparks. The sun crown comes back inside the gold fireball and opens out until ~2.15 s while a fine
spray and sparkle mist fill the air. Then the tail travels (rev 3): smoke, low haze, gold specks and twinkling motes
are thrown outward from a ring of six carriers and a flat speckled haze ring expands along the floor to ~70 studs, so
the centre empties and the last thing on screen is a wide, fine gold ring (clear at about 3.6 s, sigil burn last).

Rev 4 (BUILD 33): the charge now has a body, built from the sun itself rather than a cloud: a photosphere of outlined
flame prominences (own `sb_lick_4x4`, pointing outward) boils on a shell that grows each beat (10 -> 14 -> 18 studs)
over an amber heat glow, motes stream in from a 44-stud shell, warm dust lifts from the floor, and in the dip the
prominences fall into the core, the corona collapses as two spinning crowns and needle streaks fall into a small,
tense white core. At +0.3 s a second ring of the same outlined licks is thrown out as a crown of flare tongues past the
fireball. The ground shock ring is a thin expanding ring born on the sigil edge. The whole effect follows the damage
radius (`opts.radius`).

- Motif: the sun. Ground sigil (`magic_circle_sun`) at the start and as a burnt ring at the end; own `sb_sun_crown`
  sprite as the airborne corona (0.05-0.92) and inside the burst (1.0-2.5); own `sb_corona_strip` flame tongues on
  the dome, the slow ring and the column.
- Palette: white-hot #fff6dc and gold-white #ffe7a3 at the core; gold #ffc23d and amber #ff9a1f dominant from 1.0 to
  2.8 s; orange #ff6a1a, ember #e0551c and rust/maroon in the smoke; maroon #4a0b16, deep #22050a and black as thin
  ink partners. Rev 3 removed every pink layer (pink belongs to Love).
- Difference from the primary reference (LOVE-SKILL): hue family (gold vs magenta), motif (sun vs heart), body (toon
  fireball, dome and column vs Love's spray dome), residue (a travelling gold haze ring vs purple mist). The gather now
  shares Love's structure (airborne core, pulses, lens streaks, lifting debris) by request of the brief. Shared
  technique: Love's swirl-ring carriers, dark partners and the dip before the hit.

## 2. Entry point

```lua
-- Edit mode once (idempotent; rebuilds when Demo.BUILD changes). Kit.surface only works in Edit mode.
require(game.ReplicatedStorage.VFXSkill.Demos.DemoExplosion).build()
-- Client, Play mode
local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoExplosion)
D.preload()                                                            -- optional: own textures (see section 10)
local h = D.play({ cf = CFrame.new(x, groundY, z), quality = 3 })   -- cf = ground point under the burst
-- h.duration (4.4 s at speed 1), h:Cancel() lets live particles finish, h:Cancel(true) removes them at once
D.reset()                                                              -- cancel every play, Kit.resetFeel()
D.liveCurve(q)                                                         -- { peak, peakTime, curve }: expected live particles
```
Options: `speed` (0.25 for review), `quality` 1..3, `feel` (default true; runs at speed >= 1, also with `from`),
`only = "core" | "pulses" | "tail" | "dome" | "recolour" | "body" | "bloom" | "partners" | "edge" | "feed" | "hit6" | "bloom6" | "ash"` (isolation subsets,
`Demo.SUBSETS`; `edge` = sigil, edge line and beats, shock front, EdgeFront, dome, scorch: `d2uf_edge_only_wide.jpg`),
`from` (seconds to skip, for slow passes that start just before the snap), `radius` (damage radius in studs, default
`Demo.RADIUS` = 10.5; the whole effect is scaled around the ground point, one cached template per radius; the fizzle
template is scaled the same way). `h:Cancel()` before 0.90 s plays the fizzle (section 0).
Without `cf` it plays at the demo stage's `Marks.Burst`, falling back to the stage origin + (0, 0, -14).

## 3. Layer table

### Rev 6 changes (BUILD 37-40; on top of the rev 5 table below)

Rev 6 goal: win back mass and motion without passing R; height is free. Every new layer is sized so that its reach
from above (carrier or disc + offset + drift + drawn radius) stays <= R.

| Group | Layer | Rev 6 |
|---|---|---|
| Charge | **FeedLoop1-3** (new, R24) | Beams from feet on the seal (0.80 / 0.84 / 0.88 R) arcing up into the sun (`FeedCore` axis down), own `sb_prominence_strip` (saved rotated 256x1024, see section 7 R24b), TextureSpeed 1.6-2.4, Brightness 1.8, ZOffset 1. 4 / 6 / 8 loops per beat, Curve0 7 / 12 / 18 (x 0.85-1.15 per loop: an uneven cage), Width 1.6 / 2.2 / 2.8 at the foot; each beat replaces the last; the beat-3 loops shrink into the sun at the snap |
| | **SolarRain1-3** (new, R24) | own `sb_lick_4x4` drawn DOWN into the sun (24-28 studs/s, life = drop / speed) from a Box carrier 0.42 R wide whose top climbs 13 / 16 / 19.5 studs per beat; Rate 20 / 28 / 36 |
| Hit | **CorePillar** (new, R25) | hard_glow FacingCameraWorldUp at core + 4, Size 9, Squash 1.6 -> 2.2: a white column to ~2 R tall, width inside R, life 0.16 |
| | **InkStamp** (new, R25) | the sun emblem in deep ink (`sb_sun_crown`, LE 0), Size 9.8 -> 10.6 (drawn 9.6 studs < R), life 0.085: one clean dark shape behind the white |
| | **GroundFlash** (new, R25) | disc_planar Scale 0.3 -> 1 R in 0.13 s (with the front), own `sb_ground_flash` (filled disc, hot rim 0.93-0.985, nothing past 0.99), Emissive 14, gone by +0.34 |
| Bloom | Dome / DomeInk | replaced by the walls |
| | **BloomWall, BloomWallTorn** (new, R26 / R26b / R26c) | `ring_band` (open cylinder, foot pivot via UnitPivot + PivotOffset), radius 0.96 R / 0.78 R, height 1.4 R / 2.1 R (x 2 scale), own `sb_bloom_strip` / `sb_bloom_strip_torn` (asymmetric torn tongues of three sizes, holes, slits, rust outline, gold foot) via Kit.surface. Climb 0.6 s outCubic from HIT / 0.62 s outQuint from HIT + 0.2, counter-spinning 34 / -48 deg/s |
| | **BloomWallSink, BloomWallTornSink** (new, R26c) | full-size twins that take over at the top of the climb and sink into the floor under gravity (2h / t^2) in 0.42 / 0.45 s; no part Transparency fade (see section 7) |
| | **PiecesBig / Mid / Small** (new, R26) | outlined licks in three sizes (3.3 / 2.2 / 1.2) thrown up from three off-centre Box discs (0.5 / 0.55 / 0.7 R), 7 / 12 / 16, Accel -34, tumbling: they climb 7-10 studs and fall back inside R |
| | **Pop1-4** (new, R26) | four secondary pops at HIT + 0.20 / 0.33 / 0.47 / 0.62, off-axis (<= 4.5 studs), heights 4-10.5: PopFlash, PopBurst (drawn 3.2 studs), PopLicks |
| Tail | **AshSmoke, AshSmoke2** (new, R27 / R27b) | own `sb_ash_smoke_4x4` (near-black umber puff, rim lit amber -> rust), rising straight up from a Box disc 0.6 R at HIT + 0.3 / + 0.75, Size to 6.5 / 6.8: the dark partner on light floors |
| Subsets | `Demo.SUBSETS` | new `feed`, `hit6`, `bloom6`, `ash`; `edge` and `bloom6` include the sink twins |

Cost (BUILD 40, `Kit.estimate` / `Demo.liveCurve`): q1 405 / 236, q2 1,015 / 653, q3 1,938 / 1,410; emitters 85 / 140 /
146, meshes 17 / 26 / 26 (BUILD 36: liveCurve 231 / 608 / 1,349, q3 estimate 1,846 / 124 emitters / 23 meshes).

### Rev 5 changes (BUILD 34-36; on top of the BUILD 27 table below and the round-4 layers in section 7)

R = `opts.radius` (10.5 by default); sizes are studs at R 10.5 and scale with it.

| Group | Layer | Rev 5 |
|---|---|---|
| Warning | SigilShade, SigilInk | Scale -> R |
| | ShrinkRing, ink twin | Size R / 0.82 at birth (ring on R) -> 0.78 / 0.43 / 0.05: tightens inward from the edge |
| | **EdgeWarn** (new) | disc_planar Scale R, own `sb_edge_line` (gold, Emissive 6) + `sb_edge_ink` (maroon); 0.02 -> 1.0 |
| | **EdgeBeat1-4** (new) | the edge line flares on each beat (0.14 / 0.40 / 0.62) and white on the snap (0.92 -> 1.0) |
| | Corona / CoronaInk / CoronaBody | peaks 11.3 / 11.9 / 11.6 (were larger) |
| | PulseStreak, PulseRing, Burst2, SnapRing (+ ink) | streaks 8 + 4k; rings 7 / 9 / 10.5 x 1.1; Burst2 40-60 studs/s; SnapRing from R inward |
| | Gather / collapse / mote shells, LiftDisc, body shells, licks, GlowStep, DustLift | shells 24 / 16 / 30, LiftDisc 14, bodies 8 / 10 / 11, licks 5-5.8, speeds cut so nothing passes R |
| | ChargeLight | Range 26 -> 14 (BUILD 35) |
| Hit | Flash | Size 20 -> 15, Brightness 10 (BUILD 36) |
| | SunStar, LensStreak, Speedlines (+ ink) | 17; 14; 10 -> 13 (lines to 0.9 x 13 = 11.7) |
| | Needles | 22, life 0.07-0.12, 100-160 studs/s, Drag 12 |
| | ShockRing | `ring_expand_4x4` at a constant Size R / 0.81, life 0.13: the front runs out to R and stops; ShockRingInk removed |
| | **EdgeFront** (new) | disc_planar Scale R, own `sb_edge_flare` (hot line with irregular tongues trailing inward) + ink; HIT -> +1.0, holds ~0.45 s, spins 12 deg/s |
| | Fireball, MassBody, FireBurst, EmberBurst | <= 11.5; MassBody rises (9-15 studs/s up, Spread 18) |
| | SunCrown (+ ink) | rises (Speed 12, Direction Top), <= 11.2 / 11.8 |
| | Dome / DomeInk | Scale (R, 1.5 R, R) from a flat disc: the wall stands on the edge and rises |
| | CrackGlow, Scorch | 0.97 R, R |
| | Spikes, rocks | 4, 3; rock drift 4-8 studs/s (BUILD 35): they rise and land inside R |
| | RockChips, Sparks | chips 14-28 studs/s, sparks 30-60 with Drag 3 (BUILD 35); counts x sqrt k |
| | DustWave | 12-16 studs/s, <= 5 studs: piles against the inside of the edge |
| | **EdgeDust** (new) | 8 carriers at 0.85 R, dust_specks, 3 each, 5-7 studs/s, Drag 3: the only floor layer past the edge, gone by ~1.3 R |
| | Pop light | Range 45 -> 16 = 1.5 R, Peak 3.5 (BUILD 35) |
| Bloom | Swirl ring, flames, SwirlInk | ring 0.5 R, flames smaller and slower |
| | FlareLicks (+ ink), FineSpray, FineSprayHi, MistBox / SparkleMist | 26-40 studs/s, Spread 70; spray 14-30 with Drag 2.5 and a sink; mist box 12 x 14 x 12; counts x sqrt k |
| | SlowRing | removed |
| Tail | TailRing x 6 | carriers at 0.35 R tilted ~75 deg up: smoke, soft smoke and ink rise inside R |
| | **TailDisc** (new carrier, R x 1.5) | HeatHaze (cloud_soft, Rate 9 from HIT + 0.25 for 1.5 s), GoldDrift (18, rising), MoteSparks (36) |
| | Spray / SprayInk, Embers | a fountain (14-24 studs/s, Spread 25, Drag 2); embers 6-12 with an up-draught |
| | HazeRing / HazeRingInk | a settling ash ring just inside the edge: Size R x 1.1 -> R x 1.03 from HIT + 0.35, so the drawn band (0.89 of the sprite) ends at 0.98 R -> 0.92 R |
| | SigilBurn | Scale R (round 4: 12 x 1.12) |
| Fizzle | "DEMO-EXPLOSION-FIZZLE" (new template) | FizzleSigil (+ ink), FizzleInner, FizzleEdge, FizzleEdge2, GutterCorona (+ ink), Sputter1-2, Drips, Spits, Puff, Dim light (Range 13) |
| Feel | `feel()` | at HIT `Kit.flash` Brightness 0.45 / Contrast -0.05 / Saturation -0.15 / tint #fff0d4, In 0.015 / Out 0.12, then the old warm flash at 0.1 |

### BUILD 27 (round 3)

Tier: 1 = always, 2 = quality >= 2, 3 = quality 3. Times are effect seconds; HIT = 1.0, SNAP = 0.92, pulses 0.14 /
0.40 / 0.62. Own textures in bold. Rows marked (rev 3) were added or changed in round 3 (R9-R12, section 7).

| Phase | Layer | Kind / texture | Role | Tier | Start | Life / window | Notes |
|---|---|---|---|---|---|---|---|
| Gather (ground) | SigilOuter / SigilInner | disc_planar, `magic_circle_sun` decal, Emissive 7 / 9 | primary / secondary | 1 | 0 / 0.08 | 0.98 / 0.90 | spin 70 / -220, ease `dxSigilSnap` |
| Gather (ground) | SigilShade, SigilInk | disc_planar, scorch deep (opaque); sigil maroon 4 % larger | dark | 1 / 2 | 0 | 0.98 | outline for light floors |
| Gather (ground) | ShrinkRing / Ink | flat `ring_double` 28 -> 1 | secondary / dark | 1 | 0.12 | 0.84 | |
| Gather (air, y 6.5) | Corona / CoronaInk | **sb_sun_crown** 3 -> 7.5 (0.14) -> 12.5 studs, collapse at the snap; maroon twin 9 % larger, transparency 0.05 | primary / dark | 1 | 0 | 0.92 | LE 0.6, Br 1.6 (R6); onset and ink R8 |
| Gather (air) | Core1-4, CoreDip, CoreHalo | `hard_glow` windows 1.6 / 2.8 / 4.0 / 5.4 studs; pale dip core 0.7-0.92; deep halo | primary / dark | 1 | 0.02 + pulses | short windows | core grows in steps with the pulses |
| Gather (air) | PulseStar1-3, PulseStreak1-3, PulseRing1-3 | star 6-15; horizontal needle 23-40 studs (3rd gold-white, rev 3); **sb_sun_crown** corona size -> 1.45x in 0.18 s | accent / secondary | 1 (ring 2: 2) | 0.14 / 0.40 / 0.62 | 0.2-0.26 | rising strength |
| Gather, pulse 2 (rev 3) | Burst2, Chips2 | `needle` x18 VelocityParallel 90-140 studs/s; debris x14 thrown out | secondary | 1 | 0.40 | 0.18-0.28 / ~0.6 | the second beat's own event |
| Gather, pulse 3 (rev 3) | SnapRing / SnapRingInk, Flash3, Shaft3, Lift3 | `shockwave_ring` 36 -> 17 -> 11 studs snapping inward (gold-white -> gold; maroon twin); `hard_glow` 6 -> 16; vertical needle shaft 24 studs at y 9; debris x22 lifting off the floor | primary / accent | 1 (Lift3: 2) | 0.62 | 0.14-0.22 | the strongest beat, then the dip |
| Gather (air) | LensFlicker | thin needle between pulses | accent | 2 | 0.15 | to 0.62 | |
| Gather | Converge / ConvergeInk | `needle` inward from a 30-stud shell around the core, Br 3.5 | secondary / dark | 1 / 3 | 0.02 | to 0.62 | rate 110 / 30 |
| Gather | ChargeSparkles | `star_flare_4pt` twinkle in a 12-stud volume | accent | 2 | 0.04 | to 0.62 | rate 110 |
| Gather | Motes / LiftChips | `hard_glow` / debris rising from an 18-stud floor disc | accent / dark | 1 / 2 | 0.03 / 0.15 | to 0.62 | |
| Gather | Runes, ChargeLight | `rune_glyphs_4x4`; gold PointLight 26 | accent / light | 3 / 2 | 0.1 / 0.05 | | |
| Snap | Pinch | black `hard_glow` 12 -> 0.4 at the airborne core | dark | 1 | 0.92 | 0.09 | plus dark screen flash (feel) |
| Hit | Flash, SunStar, LensStreak, Speedlines / Ink, Needles, ShockRing / Ink | LensStreak amber and Needles white -> amber (rev 3, were pink); ShockRingInk fades in from 0.3 of its life (R12) | primary / accent | 1-2 | 1.0 | 0.08-0.42 | the peak frame held up next to Love |
| Hit | Fireball, MassBody | `explosion_toon_4x4` white -> gold; gold -> amber -> #e0782c (R7) | primary | 1 | 1.0 | 0.6 / 1.0 | |
| Hit | FireBurst, EmberBurst | `fire_burst_radial_4x4` gold-white -> amber; orange -> rust (rev 3, was PinkBurst) | secondary / accent | 1 / 2 | 1.0 | 0.4-0.5 | |
| Hit (motif) | SunCrown / SunCrownInk | **sb_sun_crown** 6 -> 15 -> 18 -> 22 -> 27 studs, RotSpeed 22, ZOffset 3.3, fades from 0.5 of its life | primary / dark | 1 / 2 | 1.0 | 1.15 (rev 3, was 1.5) | opens out and is gone by ~2.15 s |
| Hit | Dome / DomeInk | dome r 15.5 / 14.8, `Kit.surface` **sb_corona_strip** gold Emissive 7 / maroon Alpha 0.2 | primary / dark | 1 / 1 | 1.0 | 1.05, FadeOut 0.4 (rev 3, was 0.75) | tongues read at 1x from ~1.4 to 2.0 s |
| Hit | CrackGlow, Scorch | disc_planar decals | ground / residue | 1 | 1.0 | 1.4 / 2.6 (rev 3, was 3.4) | |
| Hit | Spike x10 | spike mesh SmoothPlastic #3a0d12, one `light_pillar` decal `Faces = "All"`, `Repeat = {2, 1}` | secondary | 2 | 1.0 | 0.55 | hand-made face copies removed |
| Hit | Rock x8 | rock_a/b Slate, crack decal `Faces = "All"`, drift + gravity 75 | secondary | 2 | 1.0 | 1.35 | |
| Hit | RockChips, Sparks, DustWave, Pop | debris; sparks x60 drag; warm sand dust; PointLight 45 | secondary / accent | 1-2 | 1.0 | | |
| Bloom | Column, ColumnFlames | cone_swirl `Kit.surface` **sb_corona_strip**; flame sprites | secondary | 2 | 1.02 | 1.0 / 0.4 | tongues spiral up |
| Bloom | SwirlFire / SwirlInk | 12 swirl carriers r 9.5: `flame_toon_4x4` / **sb_flare_wisp_4x4** rust -> maroon | secondary / dark | 1-2 / 2 | 1.04 | 0.6 | Love's swirl technique |
| Bloom | FlareLicks / Ink | flames gold-white -> amber -> orange x18 / maroon licks x10 (rev 3, were PinkFlares) | accent / dark | 2 | 1.0 | 0.5-0.8 | |
| Bloom | SlowRing | ring_flat `Kit.surface` **sb_corona_strip** gold, EmissiveTint orange (rev 3, was coral), Emissive 5, Spin 35 | secondary | 2 | 1.06 | 1.3 | |
| Bloom (fine) | FineSpray / FineSprayHi | `hard_glow` dots x220 / x400 (rev 3, was 560), end ember | secondary | 1 / 3 | 1.0 | 0.9-1.8 | |
| Bloom (fine) | SparkleMist | `star_flare_4pt` twinkle x300 (rev 3, was 420), end amber | accent | 3 | 1.04 | 0.8-1.5 | GoldHaze removed (rev 3) |
| Tail (rev 3) | TailRing01-06 carriers | 6 carriers at r 5, y 1.6, each turned so its Front face points outward (`CFrame.lookAt(pos, pos + out)`), emitters `Direction = "Front"` | | | | | replaces the central smoke and the Cylinder/Outward drift (section 7, R10) |
| Tail (rev 3) | Smoke (per carrier) | **sb_flare_wisp_4x4** x2, 18-30 studs/s out, Drag 1.3, 8 -> 14 -> 17 studs, amber -> rust -> maroon | residue | 1 | 1.0 | 1.4-2.1 | |
| Tail (rev 3) | SmokeSoft (odd) / SmokeInk (even carriers) | `smoke_puff_8x8` x1; **sb_flare_wisp_4x4** deep x1 | residue / dark | 2 | 1.0 / 1.1 | 1.7-2.2 / 1.1-1.6 | |
| Tail (rev 3) | HazeRoll (per carrier) | `cloud_soft` x2, 22-34 studs/s out along the floor, gold -> amber | residue (wide) | 1 | 1.1 | 1.6-2.3 | |
| Tail (rev 3) | GoldDrift (per carrier) | `dust_specks` x6, 16-34 studs/s out, rising | residue (fine) | 1 | 1.3 | 1.8-2.6 | |
| Tail (rev 3) | MoteSparks (per carrier) | `star_flare_4pt` twinkle x14, 12-36 studs/s out and up | accent (fine) | 2 | 1.4 | 1.6-2.6 | |
| Tail (rev 3) | HazeRing / HazeRingInk | flat **sb_haze_ring** at y 0.25, 16 -> 40 -> 58 -> 72 studs; rust #6a2a1c twin | residue (wide) / dark | 1 / 2 | 1.12 | 2.1-2.4 | the last thing on screen |
| Tail | SmokeLit | **sb_flare_wisp_4x4** gold -> orange, LE 1, central | residue | 2 | 1.0 | 0.9-1.3 | fire-lit underside |
| Tail | Spray / SprayInk, Embers, Glints, SigilBurn | `dust_specks` (end ember), `ember_dots` x70 life 1.2-2.2, `glint_4x4`, burnt sigil | secondary / residue | 1-3 | 1.0+ | to ~3.4 | |

Feel (speed >= 1): dark screen flash at SNAP, bright flash at HIT, `Kit.shake`, `Kit.fovPunch`; driven by a
`Kit.timeline` relative to `from`.

### Rev 4 changes (BUILD 28-33; the table above is BUILD 27, these rows replace or add to it)

| Phase | Layer | Kind / texture | Role | Tier | Start | Life / window | Notes |
|---|---|---|---|---|---|---|---|
| Charge | Body1-3 (R13, R16, R17) | **sb_lick_4x4** flipbook from PhotoShell1-3 (Sphere surface 10 / 14 / 18 studs), outward, VelocityParallel, speed 4-9, size 6.5 / 8 / 9.5, LE 0, Br 1, white tint | primary (charge body: prominences) | 1 | 0.02 / 0.40 / 0.62 | rate 22 / 30 / 36 to 0.40 / 0.62 / 0.72; life 0.3-0.4 / 0.22-0.28 / 0.14-0.18 | R16 replaced the R13-R15 cloud volume (and its BodyInk partner) |
| Charge | GlowStep1-3 | `soft_glow` locked on the core, 13 -> 16 / 18 -> 22 / 23 -> 28 studs, amber, LE 1, transparency 0.6 -> 0.85 | secondary (heat volume) | 1 | per beat | rate 8, life 0.3 | grows each beat |
| Charge | InMotes | `hard_glow` from MoteShell (44-stud sphere surface), inward 34-42, amber -> gold-white | accent | 1 | 0.02 | rate 90 to 0.97 | fine motes drawn in the whole charge |
| Charge | DustLift | `toon_smoke_4x4` from LiftDisc (18-stud floor cylinder), LE 0.15, sand -> brown | secondary | 1 | 0.05 | rate 24 to 0.70 | ground dust under the charge |
| Charge | CoronaBody | **sb_sun_crown** locked, #e2661a, LE 0, under the corona | dark support (light floor) | 1 | 0 | SNAP | keeps the emblem gold on white |
| Dip | CollapseWisps (R16) | **sb_lick_4x4** from CollapseShell (22 studs), inward 62-72, VelocityParallel, count 18 | primary (dip) | 1 | 0.72 | 0.15-0.17 | was cloud_soft |
| Dip | BodyCollapse (R16) | **sb_sun_crown** locked, 2 sprites 18 -> 1.5 studs, spin 300 | primary (dip) | 1 | 0.72 | 0.16 | the corona collapsing; was cloud_soft |
| Dip | DipStreaks, TenseCore | `needle` inward from a 16-stud shell, rate 70, 0.66-0.99; `hard_glow` white core Br 7, 0.88-1.0 | secondary / primary | 1 | 0.66 / 0.88 | to HIT | the last frames before the hit |
| Hit | ShockRing / ShockRingInk (R13, R14, R18) | `ring_expand_4x4` flipbook (was `shockwave_rough_4x4`, then `shockwave_ring`), 20 -> 50 -> 62 studs, gone by 0.6 of 0.42 s | primary / dark | 1 | 1.0 | 0.42 | thin from the first frame |
| Bloom | OuterLicks (R13, R16) | **sb_lick_4x4** x12 from HitCore, speed 55-115, drag 4, VelocityParallel, 5-6 studs, LE 0 | secondary (bloom silhouette) | 1 | 1.0 | 0.6-0.85 | flare tongues pointing outward past the fireball |
| Hit | Spike1-6, Rock1-5 (R13 cost) | meshes | secondary | 2-3 | 1.0 | | 10 -> 6 spikes, 8 -> 5 rocks |
| Tail | GoldDrift, HazeRing (R13) | LE 0.3, gold -> amber -> rust / orange | residue | 1 | | | were LE 0.5 gold (pale on light) |
| Tail | HazeRingInk (R13) | **sb_haze_ring** #7a2e18, Tier 1 (was 2) | dark support | 1 | 1.12 | 2.2 | the rust partner on every quality |
| Charge | SnapRing (R13) | LE 0.7, gold-white -> amber | secondary | | | | was pale on light |

## 4. Timing (authored / observed)

BUILD 40 (round 6): the spine is unchanged (pulses 0.14 / 0.40 / 0.62, SNAP 0.92, HIT 1.0). New events:

| Event | Authored | Observed | Sheet |
|---|---|---|---|
| Feed loops beat 1 / 2 / 3 (4 / 6 / 8 loops) | 0.03-0.44 / 0.40-0.66 / 0.62-0.95 | cage over the seal grows each beat; beat-3 cage still standing in the dip | `d2vc_iso_feed_close.jpg`; `d2vf_phase_board_wide.jpg` dip 1.614 |
| Solar rain (column top 13 / 16 / 19.5) | 0.05-0.80 | licks falling into the sun from above | `d2vc_iso_feed_close.jpg` |
| Ground flash fills the disc and stops on R | 1.00-1.34 | ends on the markers | `d2vc_radius_top_hit_from_0_95.jpg` |
| CorePillar / InkStamp | 1.00-1.16 / 1.00-1.085 | white column above the core; dark emblem spikes for 2-3 frames at 0.25x | `d2vh_close_slow_0_25x_from_0_95.jpg` +0.062 .. +0.128 |
| Wall 1 climbs / sinks | 1.00-1.60 / 1.60-2.02 | torn walls climbing, then sinking, no milky tube | `d2vd_iso_bloom6_close.jpg` |
| Wall 2 (torn) climbs / sinks | 1.20-1.82 / 1.82-2.27 | taller inner wall, counter-spinning | `d2vd_iso_bloom6_close.jpg`, `d2vi_readers_side_hit_from_0_8_slow_0_25.jpg` |
| Pieces rise and fall back | from 1.08-1.16, life 0.8-1.3 | outlined pieces above the walls, landing inside R | `d2vd_close_1x.jpg`, `d2vh_reader_inside_0_6R_player_cam.jpg` 1.458-1.824 |
| Secondary pops | 1.20 / 1.33 / 1.47 / 1.62 | small bursts inside the walls | `d2vd_close_1x.jpg` |
| Ash smoke (near-black umber) | 1.30-3.40 / 1.75-3.65 | dark puffs rising straight up inside R, last thing on screen | `d2vd_iso_ash_wide_light.jpg`; `d2vf_phase_board_wide.jpg` end 3.716 |
| Clear | ~3.7 | 3.6-4.0 (a faint dark trace at 3.7) | `d2vh_reader_outside_1_2R_player_cam.jpg` 3.653 / 3.986 |

BUILD 36 (round 5): the authored timing is unchanged (pulses 0.14 / 0.40 / 0.62, SNAP 0.92, HIT 1.0, clear ~3.6).
Observed on the side-by-side clock (ours 0.7 s after Love): the phase boards `d2uk_phase_board_wide*.jpg` take every
phase within 0.015 s of the asked time (beat 1 0.90, beat 2 1.17, beat 3 1.40, dip 1.60, hit 1.74, bloom 2.00, tail
2.90, end 3.70). New events: edge beats on the pulses and the snap; EdgeFront from the hit to ~1.45 (fades by 2.0);
tail clear at about 3.6-4.0 in `d2uf_radius_10_5_vs_18_top.jpg` (3.573 a faint trace, 3.971 clear). The first white frame lies
between the +0.045 and +0.082 cells of `d2uf_radius_top_hit_from_0_95.jpg` (from = 0.95, so 0.995-1.03 effect time).

BUILD 27 (round 3, final):

| Event | Authored | Observed | Sheet |
|---|---|---|---|
| Pulse 1: star + lens streak | 0.14 | 0.19-0.26 | `d2sk_close.jpg` 0.192-0.257 |
| Pulse 2: needle burst + chips | 0.40 | 0.48-0.55 | `d2sd_close_iso_pulses.jpg` 0.482 / 0.552 (BUILD 25, same layers) |
| Pulse 3: snap ring + shaft + flash + debris lift | 0.62 | 0.65-0.82 | `d2sd_close_iso_pulses.jpg` 0.649-0.815; `d2sk_close.jpg` 0.789 |
| **Hit: first whiteout frame** | **1.00** | **1.004** (last dark frame 0.991) | `d2sk_close_slow_0_25x_from_0_97.jpg` +0.021 / +0.034 |
| Dome tongues readable at 1x | 1.0-2.05 | 1.4-2.0 | `d2sk_close.jpg` 1.623; `d2sl_close_q1.jpg` 1.631; `d2se_dome_A.jpg` (iso) |
| Central sun crown gone | 2.15 | gone by 2.4 (fading at 2.03) | `d2sk_close.jpg` 2.030 / 2.428 |
| Haze ring wide on the floor (~2x burst radius) | 1.12-3.5 | 2.4-3.3 | `d2sk_top.jpg` 2.419-2.821; `d2si_love_sbs_wide.jpg` 2.813-3.780 |
| Clear | 3.6 | 3.63 (close), 4.26 (wide, faint ring edge) | `d2sk_close.jpg` 3.627; `d2si_love_sbs_wide.jpg` 4.262 |

BUILD 23 (round 2, for comparison):

| Event | Authored | Observed | Sheet |
|---|---|---|---|
| Sigil first visible | 0.00 | 0.04 | `d2rg_close.jpg` 0.037 |
| Corona first visible in the air | 0.00 | 0.037 (about 6 studs); about 8 studs at 0.10 | `d2rg_close.jpg` 0.037 / 0.102, `d2rh_top.jpg` 0.039 / 0.071 (BUILD 22: 0.072, small) |
| Pulse 1 / 2 / 3 lens streaks | 0.14 / 0.40 / 0.62 | streaks 0.17-0.37; pink streak at 0.77 | `d2rg_close.jpg` 0.172-0.371, 0.773 |
| Corona at full size (~12 studs at y 6.5) | 0.66 | 0.64-0.77 | `d2rg_close.jpg` 0.773 |
| Snap: black pinch | 0.92 | 0.924 (pinch first cell), shrinking to 0.998 | `d2rc_close_slow_0_25x_from_0_85.jpg` +0.074 .. +0.148 |
| **Hit: first whiteout frame** | **1.00** | **1.007** (last dark frame 0.998) on BUILD 23; 1.002 (last dark 0.996) on BUILD 22 | `d2rh_close_slow_0_25x_from_0_97.jpg` +0.028 / +0.037; `d2rd_close_slow_0_25x_from_0_97.jpg` +0.026 / +0.032; `d2rc_close_slow_0_25x_from_0_85.jpg` (0.998 dark, 1.031 white) |
| Whiteout holds | | 1.007-1.10 | `d2rh_close_slow_0_25x_from_0_97.jpg` +0.037 .. +0.129 |
| Sun crown readable inside the burst | 1.0 (under the fireball until it opens) | 1.6-2.4 | `d2rg_close.jpg` 1.602 / 2.005; `d2rh_top.jpg` 1.604 / 2.002 |
| Smoke takes over (amber) | 2.0 | 2.4 | `d2rg_close.jpg` 2.403 |
| Tail clear except scorch | 3.4 | 3.2 | `d2rg_close.jpg` 3.236 |
| Clear | 4.4 | 4.47 | `d2rg_close.jpg` 4.472 |

At 0.25x the slow-pass cells are 6-8 ms of effect time apart, so the whiteout lands within one 30 fps game frame of
the cue (2-7 ms late in effect time across two builds).

## 5. Capture setup

- The reference place, demo stage at origin (-700, 0, -700), burst at (-700, 0, -714), Baseplate default lighting.
- Spec: `Demo.capture` (`centre` = burst + (0, 6, 0), radius 16, duration 4.5, frame = stage origin), `isolate =
  { stage, loveCopy }`. Call `D.preload()` on the client first (own textures; section 10).
- Love side by side: in Edit mode clone `workspace.Love.LoveSkill` (anchored) into ReplicatedStorage as `DX_LoveRef`
  (deleted at the end). In Play clone it to burst + 36 x (-0.75, 0, -0.66) + (0, 3.16, 0), set `VFXPreviewKeep`, play
  it with `VFXPreview.play`; our play is delayed 0.7 s so the hits align (ours at 1.7 on the sheet clock). Pass
  `offset` = half the separation, `dist = 75`, `span = 5.4`.
- The slow pin pass: `{ view = "close", slow = 0.25, span = 0.1, from = 0.97, lead = 0.8 }` (make_sheets takes about
  12 consecutive frames after the trigger, so the trigger must sit within ~0.08 effect-s of the cue).
- Rev 3: play the effect once (q3) before starting the recorder. `VFXCapture.film` runs `Kit.preload`, but the first
  play of a session still drew the dome as a flat untextured yellow shell for ~0.45 s (`d2sd_close_iso_dome_from_0_9.jpg`
  0.27-0.51); the same pass after one play is textured from the first frame (`d2se_dome_A.jpg`, `d2se_dome_C.jpg`).
- Phase boards (rev 3): a scratch script reads the side-by-side video sequentially, decodes the on-screen clock and
  puts the left half (ours) next to the right half (Love) at the same sheet time for charge beat 1-3 (0.89 / 1.18 /
  1.40), dip (1.60), hit (1.74), bloom +0.3 (2.00), tail +1.2 (2.90) and end +2.0 (3.70). Our play starts 0.7 s
  after Love's, so these are our 0.19 / 0.48 / 0.70 / 0.90 / 1.04 / 1.30 / 2.20 / 3.00.

## 6. Sheets by phase

BUILD 27 (final, round 3):

| Phase | Best sheets |
|---|---|
| Phase boards (ours left, Love right) | `d2si_phase_board_wide.jpg`, `d2si_phase_board_wide_bg_dark.jpg`, `d2si_phase_board_wide_bg_light.jpg`; before (BUILD 23): `d2sf_phase_board_BEFORE_b23_wide.jpg` |
| Love side by side | `d2si_love_sbs_wide.jpg`, `d2si_love_sbs_wide_bg_dark.jpg`, `d2si_love_sbs_wide_bg_light.jpg`, `d2sj_love_sbs_wide_slow_0_25x.jpg` (full 4 s at 0.25x) |
| Views | `d2sk_close.jpg`, `d2sk_top.jpg`, `d2sk_low.jpg` |
| Hit pin | `d2sk_close_slow_0_25x_from_0_97.jpg` |
| Range | `d2sl_wide_d60.jpg`, `d2sl_wide_d120.jpg` |
| Quality | `d2sl_close_q1.jpg` vs `d2sk_close.jpg` (q3) |
| Overlap | `d2sl_wide_x4_overlap.jpg` |
| Isolation (BUILD 25) | `d2sd_close_iso_pulses.jpg`, `d2sd_close_iso_tail.jpg`, `d2se_dome_A.jpg` / `d2se_dome_C.jpg` (dome alone, textured); BUILD 24: `d2sa_close_iso_recolour.jpg` (every recoloured layer alone: no pink) |

BUILD 23 (round 2):

| Phase | Best sheets |
|---|---|
| Gather | `d2rg_close.jpg` 0.04-0.77; `d2rh_top.jpg` 0.04-0.77; `d2rh_wide_bg_dark.jpg` 0.05-0.78; `d2rc_low.jpg` 0.10-0.80 (21) |
| Snap and hit | `d2rh_close_slow_0_25x_from_0_97.jpg`; `d2rd_close_slow_0_25x_from_0_97.jpg` (22); `d2rc_close_slow_0_25x_from_0_85.jpg` (21) |
| Bloom and motif | `d2rg_close.jpg` 1.60 / 2.00; `d2rh_top.jpg` 1.60 / 2.00; `d2rf_close_q3.jpg` 1.62 / 2.01 (22) |
| Dissipation | `d2rg_close.jpg` 2.4-4.5; `d2rg_wide_bg_light.jpg` 2.03-3.23 |
| Love side by side | `d2rg_love_sbs_wide.jpg`; `d2rg_love_sbs_wide_slow_0_25x.jpg` (to 1.84: the 30 s recorder limit cut it); `d2re_love_sbs_wide_slow_0_25x.jpg`, `d2re_love_sbs_wide_bg_dark.jpg`, `d2re_love_sbs_wide_bg_light.jpg` (22) |
| Backdrops | `d2rg_wide_bg_light.jpg`, `d2rh_wide_bg_dark.jpg` |
| Range | `d2rf_wide_dist_60.jpg`, `d2rf_wide_dist_120.jpg` (22) |
| Quality | `d2rf_close_q1.jpg` vs `d2rf_close_q3.jpg` (22); `d2rh_close_q1.jpg` (23, filmed, not reviewed) |
| Overlap | `d2rf_wide_x4_overlap_0_35.jpg` (22) |
| Surface meshes (stills) | `d2r_still_surface_meshes.jpg`; `d2r_still_surface_before_texture_load.jpg` |

(21) / (22) = filmed on that build. R7 changed only tail and ring colours; R8 changed the gather onset, the corona ink
and added GoldDrift; the hit is identical from 21 on.

## 7. Revision log

Round 1 (R0-R4, BUILD 10, 72 / 100): see the scorecard history; pairs `d2e`->`d2f`, `d2g`->`d2h`, `d2j`->`d2l`,
`d2l`->`d2n`.

| Round | Batch | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|---|
| R5 (BUILD 20) | d2ra | Airborne charge at y 6.5 (sun-crown corona, stepped core, 3 pulses, 30-stud converge shell, sparkles, motes, chips); 3 own textures; SunCrown motif in the burst; gold/amber mass; Kit.surface dome / slow ring / column; decal face copies replaced by `Faces = "All"`; fine layers (FineSpray, SparkleMist, GoldHaze, Glints); wisp smoke | lead's review of round 1: `d2h_love_sbs_wide.jpg` (flat floor charge, generic fire, near-black smoke), estimate 811 | `d2ra_love_sbs_wide.jpg`: a 12-stud gold corona in the air by 0.64, sun crown inside the burst, warm rust tail. New faults: corona blown to white (LE 1, Br 3), PulseRing3 hung as a 34-stud pale ghost crown at 0.83, SunCrown a flat 22-30-stud sticker in front of everything (`d2ra_close.jpg` 0.83, 1.63-2.43) |
| R6 (BUILD 21) | d2rb, d2rc | Corona LE 0.6 / Br 1.6 + opaque maroon twin on Tier 1; pulse rings from the corona's size to 1.45x in 0.18 s; converge Br 3.5 gold; SunCrown 15-21 studs at ZOffset 3.3 (between mass and fireball) | `d2ra_close.jpg`, `d2ra_wide_bg_light.jpg` | `d2rb_close.jpg`: gold corona with a maroon outline on both floors, no ghost crown, crown emerges from the fireball at 1.62-2.02; `d2rb_wide_bg_light.jpg` tail red-brown, not black. Left: smoke still dense red-brown at 2.4, slow ring candy pink |
| R7 (BUILD 22) | d2rd-d2rf | Smoke lighter and more translucent (mid 0.55, ends #6a2228), SmokeSoft lighter (0.68-0.76), MassBody ends amber #e0782c, SlowRing gold with a coral glow | `d2rb_close.jpg` 2.4, `d2rc_top.jpg` 2.405, `d2rc_low.jpg` 2.43 (dense maroon), 1.6-2.0 (pink ring) | `d2rd_close.jpg` 2.406: amber-orange smoke with the spray through it; `d2rd_wide_bg_light.jpg` 2.43: translucent amber-brown, no dark blob; `d2rd_love_sbs_wide.jpg` 2.38: gold ring instead of pink |
| R9 (BUILD 24) | d2sa | Pink removed everywhere (PulseStreak3, LensStreak, Needles, PinkBurst -> EmberBurst, PinkFlares -> FlareLicks, SlowRing tint, FineSpray / SparkleMist / Spray / Embers ends); pulse events (Burst2, Chips2 at P2; SnapRing, Flash3, Shaft3, Lift3 at P3); dome 15.5 studs held 1.05 s, ink on Tier 1; SunCrown 1.15 s opening to 27 studs; scorch 2.6 s; GoldHaze removed; travelling tail on one Cylinder / Surface / Outward carrier; flat **sb_haze_ring** | lead's review of round 2: `d2rg_love_sbs_wide.jpg` 2.34-3.31 (compact ball), 0.11-1.34 (one shape pulsing), `d2rg_close.jpg` 1.2-2.0 (pink), `d2rh_close_slow_0_25x_from_0_97.jpg` (tongues only in slow motion) | `d2sa_close_iso_recolour.jpg`: no pink in any recoloured layer; `d2sa_close_iso_pulses.jpg`: three different beats, but the ring_double snap ring read as a faint pale ghost (0.652); `d2sa_close_iso_tail.jpg` 2.0-2.8: smoke and drift leave to ONE side, not around the circle |
| R10 (BUILD 25) | d2sb, d2sd | Tail moved to 8 outward-turned carriers (Front faces out, `Direction = "Front"`); SnapRing `shockwave_ring` with stronger alpha | `d2sa_close_iso_tail.jpg`; test `d2sb_shape_test_*` (Cylinder / Surface / Outward throws clumps along the emission face, not radially); `d2sa_close_iso_pulses.jpg` 0.652 | `d2sd_close_iso_tail.jpg` 2.43-2.83: smoke left and right, haze ring wide; `d2sd_top.jpg` 2.39-2.75: a symmetric ring around the burst; `d2sd_close_iso_pulses.jpg` 0.751: gold ring readable |
| R11 (BUILD 26) | stress | 8 -> 6 carriers, Smoke 8 -> 17 studs (was 21), SmokeSoft x1, HazeRoll x2, MoteSparks x14 | 20-play stress with layers switched off: the tail ring was the most expensive group (section 8) | `d2sf_love_sbs_wide.jpg` 2.82-3.78: the haze ring still reaches ~2x the burst radius; `d2sf_phase_board_wide.jpg` |
| R12 (BUILD 27) | d2si-d2sl | ShockRingInk fades in from 0.3 of its life | `d2sh_wide_d120.jpg` 1.20, `d2sf_love_sbs_wide.jpg` 1.85, `d2sg_close_slow_0_25x_from_0_97.jpg` +0.082: the dark rim closed round the warm floor glow and read as a flat plate | `d2sk_close_slow_0_25x_from_0_97.jpg` +0.08: no dark ring under the whiteout. Only partly fixed: at 60-120 studs the shock disc still reads as a plate for 2-3 frames (`d2sl_wide_d60.jpg` 1.185, `d2sj_love_sbs_wide_slow_0_25x.jpg` 1.908) |
| R8 (BUILD 23) | d2rg, d2rh | Corona starts at 0 (3 -> 7.5 studs by 0.14), pulses 0.14 / 0.40 / 0.62, converge / sparkles / motes start 0.02-0.04; CoronaInk transparency 0.15 -> 0.05; GoldDrift (low, wide speck residue, Tier 2) | `d2re_love_sbs_wide_slow_0_25x.jpg` 0.33-1.47 (Love fills the air from 0.1, ours from 0.6); `d2rd_wide_bg_light.jpg` 0.16-0.79 (corona washed to white); `d2re_love_sbs_wide_bg_light.jpg` 2.34-3.30 (compact residue) | `d2rg_close.jpg` 0.037-0.10: a 6-8 stud sun in the air at once (BUILD 22: a small disc at 0.07); `d2rg_love_sbs_wide.jpg` 0.881: corona visible next to Love; `d2rg_wide_bg_light.jpg` 0.06-0.79: gold corona with a dark outline on white; GoldDrift adds specks around the base at 2.4-2.8 (`d2rg_close.jpg`), a small change at 75 studs |

Matched before / after pairs (same views, same passes):

| Round | Before | After |
|---|---|---|
| R5 | `d2h_love_sbs_wide.jpg`, `d2j_close.jpg`, `d2l_wide_bg_light.jpg` | `d2ra_love_sbs_wide.jpg`, `d2ra_close.jpg`, `d2ra_wide_bg_light.jpg` |
| R6 | `d2ra_love_sbs_wide.jpg`, `d2ra_close.jpg`, `d2ra_wide_bg_light.jpg` | `d2rb_love_sbs_wide.jpg`, `d2rb_close.jpg`, `d2rb_wide_bg_light.jpg` |
| R7 | `d2rb_love_sbs_wide.jpg`, `d2rb_close.jpg`, `d2rb_wide_bg_light.jpg` | `d2rd_love_sbs_wide.jpg`, `d2rd_close.jpg`, `d2rd_wide_bg_light.jpg` |
| R8 | `d2rd_love_sbs_wide.jpg`, `d2rd_close.jpg`, `d2rd_wide_bg_light.jpg`, `d2re_love_sbs_wide_slow_0_25x.jpg`, `d2rd_close_slow_0_25x_from_0_97.jpg`, `d2rc_top.jpg`, `d2rc_wide_bg_dark.jpg` | `d2rg_love_sbs_wide.jpg`, `d2rg_close.jpg`, `d2rg_wide_bg_light.jpg`, `d2rg_love_sbs_wide_slow_0_25x.jpg`, `d2rh_close_slow_0_25x_from_0_97.jpg`, `d2rh_top.jpg`, `d2rh_wide_bg_dark.jpg` |
| Round 2 -> 3 (BUILD 23 -> 27) | `d2rg_love_sbs_wide.jpg`, `d2rg_close.jpg`, `d2rh_top.jpg`, `d2rg_wide_bg_light.jpg`, `d2rh_wide_bg_dark.jpg`, `d2rh_close_slow_0_25x_from_0_97.jpg`, `d2rh_close_q1.jpg`, `d2rf_wide_dist_120.jpg`, `d2rf_wide_x4_overlap_0_35.jpg`, `d2sf_phase_board_BEFORE_b23_wide.jpg` | `d2si_love_sbs_wide.jpg`, `d2sk_close.jpg`, `d2sk_top.jpg`, `d2si_love_sbs_wide_bg_light.jpg`, `d2si_love_sbs_wide_bg_dark.jpg`, `d2sk_close_slow_0_25x_from_0_97.jpg`, `d2sl_close_q1.jpg`, `d2sl_wide_d120.jpg`, `d2sl_wide_x4_overlap.jpg`, `d2si_phase_board_wide.jpg` |
| R10 / R11 / R12 | `d2sa_close_iso_tail.jpg`, `d2sa_close_iso_pulses.jpg`; `d2sd_*` (BUILD 25); `d2sf_*`, `d2sg_*`, `d2sh_*` (BUILD 26) | `d2sd_close_iso_tail.jpg`, `d2sd_close_iso_pulses.jpg`; `d2sf_*` (BUILD 26); `d2si_*` .. `d2sl_*` (BUILD 27) |
| Round 1 -> 2 (other views) | `d2i_top.jpg`, `d2i_low.jpg`, `d2g_wide_bg_dark.jpg`, `d2j_close_slow_0_25x_from_0_85.jpg`, `d2n_wide_quality_1.jpg`, `d2k_wide_dist_120.jpg`, `d2m_wide_x5_overlap.jpg` | `d2rc_top.jpg`, `d2rc_low.jpg`, `d2rc_wide_bg_dark.jpg`, `d2rc_close_slow_0_25x_from_0_85.jpg` + `d2rd_close_slow_0_25x_from_0_97.jpg`, `d2rf_close_q1.jpg`, `d2rf_wide_dist_120.jpg`, `d2rf_wide_x4_overlap_0_35.jpg` |

### Round 4 (rev 4 brief; BUILD 28-33, batches d2ta-d2tu)

- **R13 (BUILD 28).** Lead's items 1-4 from `d2si_phase_board_*`: a cloud charge body (18 x 12 x 18 volume, three
  beats, GlowStep heat volume, InMotes, DustLift, collapse wisps, dip streaks, tense core), OuterLicks with the new own
  `sb_lick_4x4` (three values plus a rust outline in one sprite), CoronaBody / HazeRingInk Tier 1 / LE 0.3 haze and
  drift for the light floor, ShockRing on `shockwave_ring` from 20 studs, spikes 10 -> 6, rocks 8 -> 5. Prototypes
  d2ta-d2te (cloud LE 0.35-0.45 hid behind the corona and washed white on light, `d2tc_iso_body_close.jpg`).
- **R14 (BUILD 29).** `d2tf_phase_board_wide.jpg`: the LE 0.2 body read as dull brown smoke, a beat-2 sprite hung
  into the dip; `_bg_light`: pale; `_bg_dark` bloom +0.3: the ring still lay as a plate. Body LE 0.35 with a gold ramp,
  shorter beat-2/3 lives, a rust BodyInk partner, ShockRing gone by 0.6 of its life. After: `d2tg_phase_board_*` (dip
  clean, plate gone at +0.3).
- **R15 (BUILD 30).** `d2tg`: body still about half Love's mass: sizes +30 %, BodyInk 0.45. After `d2th_phase_board_wide.jpg`:
  BodyInk showed as a brown smudge above the core in beat 1 and the dip (dirtied the default floor).
- **R16 (BUILD 31), client's note "the vfx shouldnt just be copies".** The lit cloud is Love's idea; the body became
  the sun boiling (outward lick prominences on per-beat shells), the dip collapse became licks falling in and the
  corona collapsing (sun crowns), OuterLicks became velocity-parallel flare tongues; the cloud and BodyInk were
  removed. Also `opts.radius`. After: `d2ti_phase_board_wide.jpg` / `_bg_light` (spiky sun, no brown, light floor
  reads by the rust outlines).
- **R17 (BUILD 32).** `d2ti` beats 1-2: prominences hid inside the corona (sun ~14 studs vs Love ~22): shells 10/14/18,
  licks 6.5/8/9.5. After: `d2tj_phase_board_wide.jpg`, `_bg_light`, `_bg_dark`.
- **R18 (BUILD 33).** `d2tm_wide_d120.jpg` 1.124, `d2tm_wide_q1.jpg` 1.177, `d2tl_radius_10_5_vs_18_top.jpg` 1.114:
  the shock ring still read as a cream plate (shockwave_ring's radial streaks fill its centre). Swapped to the hollow
  `ring_expand_4x4`. Isolation at 120 studs: `d2to_iso_d120_shockring.jpg` 1.10-1.24 (a thin ring), the rest
  without it `d2to_iso_d120_rest.jpg`; after: `d2to_wide_d120.jpg`, `d2tr_wide_q1.jpg` 1.1-1.2.

Matched before / after pairs, round 4 (BUILD 27 sheets on the left):

| What | Before (BUILD 27) | After (BUILD 33) |
|---|---|---|
| Phase boards default / light / dark | `d2si_phase_board_wide.jpg`, `d2si_phase_board_wide_bg_light.jpg`, `d2si_phase_board_wide_bg_dark.jpg` | `d2tp_phase_board_wide.jpg`, `d2tp_phase_board_wide_bg_light.jpg`, `d2tp_phase_board_wide_bg_dark.jpg` |
| Love side by side 1x | `d2si_love_sbs_wide.jpg`, `_bg_light`, `_bg_dark` | `d2tp_love_sbs_wide.jpg`, `_bg_light`, `_bg_dark` |
| Love side by side 0.25x | `d2sj_love_sbs_wide_slow_0_25x.jpg` | `d2tt_love_sbs_wide_slow.jpg`, `d2tt_love_sbs_wide_slow_bg_light.jpg`, `d2tu_love_sbs_wide_slow_bg_dark.jpg` |
| Close / top / low | `d2sk_close.jpg`, `d2sk_top.jpg`, `d2sk_low.jpg` | `d2tq_close.jpg`, `d2tq_top.jpg`, `d2tq_low.jpg` |
| 60 / 120 studs | `d2sl_wide_d60.jpg`, `d2sl_wide_d120.jpg` | `d2tr_wide_d60.jpg`, `d2to_wide_d120.jpg` |
| q1 / overlap | `d2sl_close_q1.jpg`, `d2sl_wide_x4_overlap.jpg` | `d2tr_wide_q1.jpg` vs `d2tr_wide_q3.jpg`, `d2tr_overlap_x4.jpg` |
| Hit pin 0.25x | `d2sk_close_slow_0_25x_from_0_97.jpg` | `d2ts_hit_pin_close_slow.jpg` (from 0.95) |
| Isolation of the new layers | none | `d2ts_iso_body_close.jpg`, `d2ts_iso_bloom_wide.jpg`, `d2ts_iso_partners_wide_bg_light.jpg`, `d2to_iso_d120_shockring.jpg` |
| Radius reaction | none | `d2tn_radius_10_5_vs_18_top.jpg`, `d2tn_radius_10_5_vs_18_wide.jpg` (marker rings) |

### Round 5 (rev 5 brief; BUILD 34-36, batches d2ua-d2ul)

| Round | Batch | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|---|
| R19 (BUILD 34) | d2ua | Bring the blast in to the warning: every dense layer re-sized from the measured rule "visible radius = Size x drawn fraction"; new edge layers (EdgeWarn, EdgeBeat1-4, EdgeFront, EdgeDust) on three own textures; shock front lands on R; dome on R rising 1.5 R; spikes 6 -> 4, rocks 5 -> 3, SlowRing and ShockRingInk removed; `CountScale`; Kit.flash whiteout | the brief and `d2tn_radius_10_5_vs_18_top.jpg` (~2.5 R on the hit frame); a Play-mode still showed Size 20 drawing a 17-stud ring | `d2ua_radius_top_hit_from_0_95.jpg`: the ball edge on the marker; but a floor light wash to ~4 R for ~0.4 s and rocks landing at ~1.6 R (`d2ua_radius_10_5_vs_18_top.jpg` 1.6-2.0) |
| R20 (BUILD 34) | d2ua | Tail rewritten: rising carriers at 0.35 R, TailDisc heat haze / drift / motes, fountain spray, settling ash ring; SigilBurn on R | round 4's tail haze ring to ~2 R (`d2tn_radius_10_5_vs_18_top.jpg` 2.2-2.9) | `d2ua_radius_10_5_vs_18_wide.jpg` 1.99-3.16: the tail rises and settles inside the markers |
| R21 (BUILD 34) | d2ue / d2ui | Fizzle template on a soft cancel before the snap | brief item 7 | `d2ui_interrupt_cancel_at_0_6_slow.jpg`: dims to rust, corona gutters, puff rises, clear by ~1.5 effect s |
| R22 (BUILD 35) | d2ub | Pop light 45 -> 16 (1.5 R), ChargeLight 26 -> 14, Dim 22 -> 13; rock drift 8-14 -> 4-8; chips 18-40 -> 14-28; sparks 35-80 -> 30-60 | `d2ua_*` above | `d2ub_radius_top_hit_from_0_95.jpg`: no floor wash; rocks inside R |
| R23 (BUILD 36) | d2uf-d2ul | Flash 20 -> 15, Brightness 8 -> 10 | `d2ue_readers_side_hit_from_0_8.jpg` +0.264: the Flash sprite's bright tail washed over the 1.2 R reader for 2 frames | `d2ui_readers_side_hit_from_0_8.jpg` +0.266 / +0.299: the white mass stops at the reader; top-view bright reach 1.04 R on the hit frame (was 1.08-1.10 R on `d2ub`) |

Matched before / after pairs, round 5 (BUILD 33 left, BUILD 36 right, one image each: `d2u_pair_<view>.jpg`):

| What | Before (BUILD 33) | After (BUILD 36) | Pair |
|---|---|---|---|
| Marker pass top / wide | `d2tn_radius_10_5_vs_18_top.jpg`, `_wide` | `d2uf_radius_10_5_vs_18_top.jpg`, `_wide` (+ `d2uf_*_hit_from_0_95`) | `d2u_pair_radius_top.jpg`, `d2u_pair_radius_wide.jpg` |
| Love side by side default / light / dark | `d2tp_love_sbs_wide*.jpg` | `d2uk_love_sbs_wide*.jpg` | `d2u_pair_love_sbs_wide*.jpg` |
| Phase boards default / light / dark | `d2tp_phase_board_wide*.jpg` | `d2uk_phase_board_wide*.jpg` | `d2u_pair_phase_board_wide*.jpg` |
| Close / top / low | `d2tq_close.jpg`, `d2tq_top.jpg`, `d2tq_low.jpg` | `d2ug_close.jpg`, `d2ug_top.jpg`, `d2ug_low.jpg` | `d2u_pair_close.jpg`, `_top`, `_low` |
| 60 / 120 studs | `d2tr_wide_d60.jpg`, `d2to_wide_d120.jpg` | `d2ug_wide_d60.jpg`, `d2uh_wide_d120.jpg` | `d2u_pair_wide_d60.jpg`, `_d120` |
| q1 / q3 / overlap | `d2tr_wide_q1.jpg`, `d2tr_wide_q3.jpg`, `d2tr_overlap_x4.jpg` | `d2uh_wide_q1.jpg`, `d2uh_wide_q3.jpg`, `d2uh_overlap_x5.jpg` (5 plays 0.25 s apart) | `d2u_pair_wide_q1.jpg`, `_q3`, `d2u_pair_overlap.jpg` |
| Reader views | none (round-4 gap) | `d2ui_reader_inside_0_6R_player_cam.jpg`, `d2ui_reader_outside_1_2R_player_cam.jpg`, `d2ui_readers_side_hit_from_0_8.jpg` | |
| Interrupt | none | `d2ui_interrupt_cancel_at_0_6_slow.jpg` (0.25x), `d2ui_interrupt_cancel_at_0_6_1x.jpg` | |
| Edge isolation | none | `d2uf_edge_only_wide.jpg` | |
| Radius 6 / 18, hard cancel | none | `d2ul_radius_6_vs_18_top.jpg`, `_wide`, `_wide_hit_from_0_95`, `d2ul_hard_cancel_at_1_6.jpg` | |

Framing note: the round-5 close / top / low / d60 / q1 / q3 / overlap passes used spec radius 14 and centre +5
(automatic distances 26 / 38 / 33 / 41), round 4 radius 16 and centre +6 (about 46 for wide): the after sheets are
~10 % closer. The Love side by side and phase boards use the round-4 spec exactly (frame = stage origin, dist 75).

Phase boards are made by `tools/phase_board.py` through a scratch copy that only searches the pass's own frame range
(the lab tool picked frames from other passes on the light backdrop: `d2tf_phase_board_wide_bg_light.jpg` dip / tail /
end, `d2th` first light board); boards from `d2ti` on are correct.

### Round 6 (rev 6 brief; BUILD 37-40, batches d2va-d2vi)

| Round | Batch | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|---|
| R24 (BUILD 37) | d2va | The seal feeds the sun: FeedLoop1-3 (Beams) and SolarRain1-3 | lead's item 1, `d2uk_phase_board_wide.jpg` beats 1-2 (Love's cloud fills ~3x the air) | `d2va_iso_feed_wide.jpg`: the loops were nearly invisible, thin combs across the beam |
| R24b (BUILD 38) | d2vb | `sb_prominence_strip` saved rotated (256x1024); loops taller (Curve0 5 / 8.5 / 12 -> 7 / 12 / 18) and wider | a Beam draws the image's VERTICAL axis along its length: `d2vb_beam_axis_strip_1024x256.jpg` vs `d2vb_beam_axis_strip_rotated_256x1024.jpg`, `d2vb_feed_loops_before_rotation.jpg` | `d2vc_iso_feed_close.jpg`: a braided cage that grows 4 -> 6 -> 8 with rain pouring into the sun |
| R25 (BUILD 37) | d2va | CorePillar, InkStamp, GroundFlash | lead's item 3 (hit a small white ball from the wide view) | `d2va_iso_hit6_close_slow.jpg`; marker pass `d2vc_radius_top_hit_from_0_95.jpg`: the flash disc ends on the markers |
| R26 (BUILD 37) | d2va | Dome -> two torn fire walls (own strips on the dome mesh), Pieces x 3 sizes, Pop1-4 | lead's item 2, `d2um_close_1x.jpg` +1.62 (a smooth glass bell) | `d2va_iso_bloom6_close.jpg`: still a closed bell (the lower 60 % of the dome's V is its side) |
| R26b (BUILD 38-39) | d2vb / d2vc | Walls on `ring_band` with a foot pivot; strips re-cut with slits and a gold foot. Pieces, rain and ash on Box volumes | `d2va_iso_bloom6_close.jpg`; pieces landing outside R in `d2vb_close_still_wall_1_45.jpg`; `d2vb_shape_box_cyl_vol_cyl_surf.jpg` (a Cylinder volume with Direction Top emits sideways along the floor) | `d2vc_iso_bloom6_close.jpg`: an open torn wall; pieces inside R |
| R26c (BUILD 40) | d2vd | Walls never fade: a full-size twin sinks into the floor under gravity | `d2vc_iso_bloom6_close.jpg`: a SurfaceAppearance at partial part Transparency read as a milky glass tube | `d2vd_iso_bloom6_close.jpg`: climb, then sink, no tube |
| R27 (BUILD 37, b in 39) | d2va / d2vd | AshSmoke / AshSmoke2 (own `sb_ash_smoke_4x4`), Box disc 0.6 R | lead's item 4, `d2uk_phase_board_wide_bg_light.jpg` tail | `d2vd_iso_ash_wide_light.jpg`; `d2v_pair_wide_light.jpg` (dark tail where round 5 was faint) |

Marker passes (feel = false, radius 10.5 and 18, cyan rings of 48 neon dots; frames read with the markers overlaid):
`d2vb` (BUILD 38), `d2vc` (BUILD 39: `d2vc_radius_10_5_vs_18_top.jpg`, `_wide`, `_top_hit_from_0_95`, `_wide_hit_from_0_95`),
`d2vd` (BUILD 40: `d2vd_radius_10_5_vs_18_top.jpg`, `_wide`). Hit frames: bright body median 1.00-1.08 R (one frame
1.34 R median on the 10.5 ring, from one-frame needle spikes); after the hit 1.00-1.02 R; bloom 0.68-1.00 R; thin rust
licks and translucent tail wisps to ~1.1-1.2 R on a few frames. In the top view the walls' top rim projects to ~1.15 R
by perspective (it stands 1.4-2.1 R high); at floor level the wall foot is at 0.96 R.

Matched before / after pairs (BUILD 36 left, BUILD 40 right, one image each, `d2v_pair_<what>.jpg`):

| What | Pair |
|---|---|
| Marker pass top / wide / hit frames | `d2v_pair_radius_top.jpg`, `_radius_wide`, `_radius_top_hit`, `_radius_wide_hit` |
| Phase boards default / light / dark | `d2v_pair_phase_board_wide.jpg`, `_bg_light`, `_bg_dark` |
| Love side by side default / light / dark | `d2v_pair_love_sbs_wide.jpg`, `_bg_light`, `_bg_dark` |
| Close 1x / close 0.25x from 0.95 | `d2v_pair_close_1x.jpg`, `d2v_pair_close_slow.jpg` (round 5: `d2um_hit_pin_close_slow_from_0_95.jpg`) |
| Wide on the light floor | `d2v_pair_wide_light.jpg` |
| 60 / 120 studs, q1 | `d2v_pair_wide_d60.jpg`, `_wide_d120`, `_wide_q1` |
| Overlap x5 (0.25 s apart) | `d2v_pair_overlap.jpg` |
| Readers inside 0.6 R / outside 1.2 R, side 0.25x | `d2v_pair_reader_inside.jpg`, `_reader_outside`, `_readers_side` |
| Interrupt 1x / 0.25x | `d2v_pair_interrupt_1x.jpg`, `_interrupt_slow` |

Scale check against Love (wide, dist 75, ours 0.7 s after Love): default radius `d2vf_love_sbs_wide*.jpg` /
`d2vf_phase_board_wide*.jpg`; radius 18 `d2vg_love_sbs_wide_radius_18.jpg` / `d2vg_phase_board_wide_radius_18.jpg`.
At R 10.5 Love's mass is still clearly larger in every phase (charge, hit, bloom); ours holds the identity, the cage
in the dip and a darker tail. At R 18 ours matches or exceeds Love's mass in the charge, dip, bloom and tail; the hit
pillar is still shorter than Love's beam.

Note on the readers-side pass (`d2vi_readers_side_hit_from_0_8_slow_0_25.jpg`): the two reader dummies I placed were
hidden by the capture's isolation, so the figures in it are the stage's Caster (1.33 R toward the camera) and Target
(centre); it is a low side view of the hit and the walls at 0.25x, not a reader check. The two reader passes are
`d2vh_reader_inside_0_6R_player_cam.jpg` and `d2vh_reader_outside_1_2R_player_cam.jpg`.

## 8. Robustness and performance

BUILD 40 (round 6, final; client, Play mode, recorder off, fixed camera at ~41 studs, same session as the captures;
`GetRealPhysicsFPS` 60, so frame time is vsync-capped near 16.7 ms):

| Test | Result (`VFXKit_Live` instances / enabled emitters / `Kit.activeMeshes()`) |
|---|---|
| Replay (2nd play at +0.5 s) | +1.5 s 674 / 26 / 29; +6 s **0 / 0 / 0** |
| 5 overlaps 0.1 s apart | +1.2 s 1,685 / 58 / 53; +6.2 s **0 / 0 / 0**. Filmed 5 x 0.25 s: `d2vh_overlap_x5.jpg` (gold, walls inside R, dark tail, clear by ~5.2) |
| Soft cancel at 0.5 s (fizzle) | +0.1 s 23 / 0 / 4; +2.6 s **0 / 0 / 0**. Filmed `d2vh_interrupt_cancel_at_0_6_1x.jpg`, `d2vi_interrupt_cancel_at_0_6_slow_0_25.jpg` |
| Fizzle, then `Cancel(true)` on the same handle | no error; +0.5 s **0 / 0 / 0** |
| Hard cancel at 1.05 s with a radius-18 play running, then `D.reset()` | after the cancel 337 / 25 / 14 (the other play); after reset **0 / 0 / 0**; +3 s 0 / 0 / 0 |
| q1 at radius 10.5, 6 and 18 at once | +1.6 s 1,011 / 21 / 20; +6.6 s **0 / 0 / 0** |
| Soft cancel after the hit (feel on) | +0.1 s 337 / 0 / 8 (particles finish); +5.1 s **0 / 0 / 0** |
| `C.stress(play, 20, 0.25, 6)` q3 vs `C.baseline(11)` in the same call, 8 pairs (P95 ms) | 19.94 vs 17.98 (+1.97); 20.79 vs 17.99 (+2.80); 22.03 vs 17.98 (+4.06); 19.81 vs 17.82 (+1.99); 20.97 vs 17.98 (+3.00); 21.55 vs 18.00 (+3.55); 20.96 vs 20.14 (+0.82); 20.83 vs 17.98 (+2.85). **Median +2.8 ms** (spread +0.8 to +4.1; 3 of 8 over +3). Leaked 0, left enabled 0 in every run; one max frame 108 ms (pair 3), others 26-32 ms |
| Same session, BUILD 36 (`RS.DX_B36`, round-5 template) | 2 pairs: +3.63, +6.50 |
| Trios (one baseline, then BUILD 40, then BUILD 36) | base 17.99: B40 +2.58, B36 +2.99; base 19.14: B40 +0.83, B36 +2.12; base 18.03: B40 +2.08, B36 +1.93. B40 minus B36: -0.41, -1.29, +0.15 |
| Console | no errors from the demo, the fizzle or the capture (only the place's unrelated animation / sound permission messages) |

Read: this session ran warmer than round 5's: the round-5 build itself measured +2.0 to +6.5 here (median of 5:
+3.0) against +1.2 in its own session. In the same calls BUILD 40 costs the same as BUILD 36 or slightly less (B40
minus B36 median -0.4 ms over three trios), so round 6 added no measurable cost despite +22 emitters and +3 meshes at
q3; the absolute median here is +2.8 ms (11 B40 pairs incl. the trios: median +2.6). The session was capped at 60 fps.

BUILD 36 (round 5, final; client, Play mode, recorder off, fixed wide camera at 41 studs, one session after the last
install):

| Test | Result |
|---|---|
| `Demo.liveCurve` peak q1 / q2 / q3 | 231 / 608 / 1,349 (round 4: 238 / 656 / 1,721) |
| `Kit.estimate` q1 / q2 / q3 | peak 379 / 946 / 1,846; emitters 70 / 118 / 124; meshes 14 / 23 / 23; decals 15 / 58 / 58 (round 4 q3: 2,206 / 132 / 22 / 74) |
| `C.stress(spawn, 20, 0.25, 6)` q3 against `baseline(11)` in the same call, 8 pairs (P95 ms) | 17.72 vs 17.96 (-0.24; this run's average was 8.6 ms, the window lost the vsync cap for part of it); 18.26 vs 18.02 (+0.23); 18.63 vs 18.11 (+0.53); 18.14 vs 17.88 (+0.26); 21.45 vs 17.97 (+3.47); 21.35 vs 18.05 (+3.31); 19.79 vs 18.01 (+1.78); 21.18 vs 18.31 (+2.88). **Median +1.2 ms** (all 8; +1.8 without the first), spread -0.2 to +3.5; 2 of 8 over +3. Max frame 24-33 ms. Leaked 0, enabled emitters left 0 in every run; peak 12,774 instances (incl. the reference library) |
| Replay (2nd play at +0.5 s) | after 5.5 s: `VFXKit_Live` 0 instances / 0 enabled / 0 active meshes |
| 5 overlaps 0.1 s apart | at +1.2 s 1,300 / 80 / 62; 5 s later 0 / 0 / 0. Filmed 5 x 0.25 s: `d2uh_overlap_x5.jpg` (gold, inside R, clear by ~4.8) |
| Soft cancel at 0.5 s (fizzle) | +0.1 s: 23 instances (the fizzle), 0 enabled; +2.6 s: 0 / 0 / 0 |
| Fizzle, then `Cancel(true)` on the same handle | +0.3 s: 0 / 0 / 0, no error |
| Hard cancel at 1.05 s with a radius-18 play running, then `D.reset()` | after the cancel 260 / 25 / 14 (the other play); after reset 0 / 0 / 0; 3 s later 0 / 0 / 0. Filmed: `d2ul_hard_cancel_at_1_6.jpg` (both gone in the next cell) |
| Soft cancel after the hit | no fizzle (by design), particles finish |
| Radius 6 and 18 at q1 | after 6.3 s: 0 / 0 / 0; filmed at q3 `d2ul_radius_6_vs_18_*` |
| Console | no errors from the demo or the fizzle (only the place's unrelated asset-permission messages for animations and sounds) |

Read: the frame time on this PC is vsync-capped near 16.7 ms and moves between calls; the round-5 deltas are smaller
than round 4's (+4.7 median of 4) and the median is under the +3 ms target, but two of eight runs were +3.3 / +3.5,
so "met" holds only for the median. Removed for cost: 2 spikes, 2 rocks (meshes, ~2.7 ms of round 4's cost), SlowRing,
ShockRingInk; fine layers count x sqrt k. Not isolated per layer this round.

BUILD 33 (round 4, final; client, Play mode, recorder off, all in one session after the last install; BUILD 27 is an
in-session copy of the round-3 template, `RS.DX_B27`, deleted afterwards):

| Test | Result |
|---|---|
| `Demo.liveCurve` peak q1 / q2 / q3 | 238 at 1.00 s / 656 at 1.60 s / 1,721 at 1.60 s (BUILD 27 in the same session: q3 1,709 at 1.62 s) |
| `Kit.estimate` q1 / q2 / q3 | peak 393 / 987 / 2,206; emitters 81 / 126 / 132; meshes 8 / 22 / 22; decals 7 / 74 / 74 |
| `C.stress(spawn, 20, 0.25, 6)` q3 against `baseline` in the same call (P95 ms) | 32.7 vs 25.7 (+7.0); 21.9 vs 17.7 (+4.2); 22.3 vs 20.1 (+2.2); 23.5 vs 18.2 (+5.3); one more run without its own baseline 23.7. Median **+4.7 ms**. Leaked 0, enabled emitters left 0 in every run |
| BUILD 27 q3, same calls | 26.7 vs 25.7 (+1.0); 21.2 vs 17.7 (+3.5); 28.0 vs 20.1 (+7.9): median +3.5. B33 minus B27 in the same call: +6.0, +0.7, -5.7 (noise larger than the difference) |
| q2 / q1 (single runs) | P95 22.4 / 23.3 (the session's baselines were 17.7-25.7, so these are not separable from q3 here) |
| Which layers cost most (q3, Tier 9 on a client clone, one call: baseline 18.2) | full 23.5 (+5.3); all 22 meshes off 20.8 (+2.6, so meshes ~2.7 ms); the 14 rev-4 layers off (Body1-3, GlowStep1-3, InMotes, DustLift, CollapseWisps, BodyCollapse, DipStreaks, TenseCore, OuterLicks, CoronaBody) 22.3 (+4.1, so rev 4 ~1.2 ms) |
| Replay mid-way (2nd play at +0.5 s) | after 5.5 s: `VFXKit_Live` 0 instances, 0 enabled emitters |
| 5 overlaps 0.1 s apart | at +1.2 s 1,375 instances / 98 enabled emitters in 5 clones; after 5 s: 0 / 0 |
| Hard cancel at 1.05 s with a second play (radius 18) running, then `D.reset()` | after the cancel 275 instances (the other play); after `D.reset()` 0 / 0; 3 s later 0 / 0 |
| Radius 6 at q1 after the reset | after 5.5 s: 0 / 0 (new cached radius template, no error) |
| Console | no errors from the demo (only the place's unrelated animation and sound permission messages) |

Read: frame time on this PC moves by up to ~8 ms between calls with the same baseline (another Studio runs on the same
machine), so only the in-call differences mean anything. BUILD 33 costs about the same as BUILD 27 (within noise) and
about +4-5 ms P95 at q3 for 20 overlapping plays; the brief's +3 ms target is **not met**. The rev-4 look costs about
1.2 ms of that; the meshes (the kit's per-frame mesh writes) about 2.7 ms.

BUILD 27 (client, Play mode, recorder off, after the last change):

| Test | Result |
|---|---|
| `Kit.liveCurve` peak q1 / q2 / q3 | 224 at 1.40 s / 648 at 1.62 s / 1,709 at 1.62 s (BUILD 23: 199 / 589 / 1,913) |
| `Kit.estimate` q1 / q2 / q3 | peak 332 / 894 / 2,073; emitters 66 / 112 / 118; meshes 29 (q3), decals 116 |
| `C.stress(spawn, 20, 0.25, 6)` q3, three runs | P95 22.05 / 21.93 / 22.00 ms (avg 18.04 / 17.87 / 17.92) vs `baseline(5)` P95 18.03 (avg 16.66): **+3.9 to +4.0 ms**. Leaked 0, enabled emitters left 0 |
| Same, q2 / q1 | P95 20.84 (+2.8) / 18.03 (+0.0) |
| Same build in the session before (BUILD 26, same layers except R12) | q3 P95 21.14 / 20.73 vs baseline 17.95 (+2.8 to +3.2) |
| Which layer costs most (q3, layers switched off by setting Tier 9 on a clone) | all 29 meshes off: -1.8 ms (P95 20.23); the travelling tail ring + haze ring off (32 emitters): -1.1 ms (20.94); the R9 pulse events off: no saving (within noise). In an earlier, loaded session (BUILD 25, 8 carriers; every number ~+10 ms higher, baseline unchanged) the 8-carrier ring was the largest group (-8 ms) and no single layer inside it dominated; that led to R11 |
| Replay mid-way (2nd `D.play` at +1.2 s), `D.reset()`, soft cancel at 1.1 s, hard cancel at 0.5 s | after 6 s: workspace instances 8,354 -> 8,354, enabled emitters 926 -> 926 (the reference library), `VFXKit_Live` empty, `Kit.activeMeshes()` 0, no errors |
| 4 overlapping plays 0.35 s apart (filmed) | `d2sl_wide_x4_overlap.jpg`: stack stays gold and amber, wide ring, clear by 4.4 s |
| Quality 1 vs 3 (filmed) | `d2sl_close_q1.jpg`: sigil, corona, pulses, whiteout, fireball, dome, crown, haze ring, smoke survive; spikes, rocks, column, swirl, fine layers and motes drop |
| Low view | `d2sk_low.jpg`: no floor cut line on fireball, dome or smoke |

Frame-time numbers moved by up to ~10 ms between sessions on this machine with the same baseline (another Studio
works on the same PC), so read them as relative costs inside one session.

BUILD 23 (round 2):

| Test | Result |
|---|---|
| Live particles at the peak (`Demo.liveCurve`, time-resolved from the template's cue data) | q1 199 at 1.00 s; q2 589 at 1.62 s; q3 1,913 at 1.62 s (round 1: about 811 upper bound) |
| `Kit.estimate` q1 / q2 / q3 (upper bound: every burst at once) | peak 288 / 793 / 2,219; burst 198 / 460 / 1,720; emitters 41 / 77 / 84; meshes 7 / 29 / 29; decals 7 / 116 / 116 (round 1: 205); textures 17 / 22 / 25 |
| Replay while playing (2nd play at +0.5 s) | after 6 s: `VFXKit_Live` empty, 0 enabled emitters, `Kit.activeMeshes()` 0 |
| 5 overlapping plays 0.2 s apart | after 6.5 s: empty, 0 enabled, 0 meshes |
| Soft cancel at 1.3 s | 0 enabled emitters at +0.1 s (263 live instances, 25 meshes fading); all 0 at +4.6 s. BUILD 22 timing: clone returned at +4.41 s (= handle duration 4.40) |
| Soft cancel at 0.3 s (BUILD 22) | clone returned at +4.50 s |
| Hard cancel at 1.3 s / during the charge, then a soft cancel on the same handle | live empty at +0 s, meshes 0 at +0.2 s, no error |
| `D.reset()` with 3 live plays (q3, q1, 0.25x) | empty, 0 enabled, 0 meshes at +0.1 s |
| `VFXCapture.stress(play, 20, 0.25, 6)` q3 (BUILD 23, vsync-capped) | frame ms avg 18.34 / P50 17.23 / P95 24.32 / max 30.67 vs `baseline(5)` before / after avg 16.66 / 16.67, P95 18.09 / 17.98, max 19.37 / 18.56; leaked 0, left enabled 0; peak 13,141 instances incl. the library; memory 2422 -> 2431 MB |
| Same at quality 1 (BUILD 23) | avg 16.75 / P50 16.70 / P95 18.34 / max 27.17 vs baseline P95 17.98 / 18.07; leaked 0, left enabled 0 |
| BUILD 22 runs for comparison | capped q3: P95 22.80 vs 18.16. Uncapped (window lost the vsync cap), paired baselines P95 5.9-6.4: q1 P95 7.76, q3 P95 10.92 |
| 4 overlapping plays 0.35 s apart (filmed, BUILD 22) | stack stays gold and amber, clears by 4.7 s (`d2rf_wide_x4_overlap_0_35.jpg`) |
| Quality 1 vs 3 (filmed, BUILD 22) | `d2rf_close_q1.jpg`: sigil, corona, pulses, whiteout, fireball, sun crown, smoke, scorch survive; spikes, rocks, column, swirl, fine layers drop |
| Low view (ground clipping, BUILD 21) | `d2rc_low.jpg`: no floor cut line on the fireball, smoke or crown |

Measuring live particles: Roblox has no particle-count API (`Stats:GetMemoryUsageMbForTag(GraphicsParticles)` did not
move between idle and the peak, 25.1-25.3 MB), so `Demo.liveCurve` integrates the template: a burst counts
round(EmitCount x tierScale), a window counts Rate x tierScale per second, lifetimes are uniform in [Min, Max]. It
matches the engine's own emission rules but is a model, not a counter. The stress counts include the reference library.

## 9. Dependencies

`VFXKit` (emitter, mesh, decal, surface, light, attachment, carrier, spawn, timeline, flash, shake, fovPunch,
resetFeel, estimate, ease), `VFXAssets` (library textures in section 3; meshes disc_planar, dome, spike, cone_swirl,
ring_flat, rock_a, rock_b), `DemoStage`. Own textures (`Demo.TEXTURES`):

| Name | Asset id | Use |
|---|---|---|
| `sb_sun_crown` | rbxassetid://104324165090829 | ring + flame tongues + rays: Corona, PulseRing, SunCrown (+ ink twins) |
| `sb_flare_wisp_4x4` | rbxassetid://97978789548137 | translucent rim-lit wisp flipbook: Smoke, SmokeLit, SmokeInk, SwirlInk |
| `sb_corona_strip` | rbxassetid://118148152896137 | flame tongues rising from a hot base line at the image bottom (U tiles): Dome, DomeInk, SlowRing, Column surfaces |
| `sb_haze_ring` (rev 3) | rbxassetid://100927528766547 | broken, speckled ring band (inner edge soft, outer edge sharper, radial combing, worley specks): HazeRing, HazeRingInk lying flat on the floor |
| `sb_lick_4x4` (rev 4) | rbxassetid://78141084806377 | outlined flame lick flipbook (three tongues one way, gold-white core, gold / amber body, rust outline, amber rim, tears with age), coloured (tint white, LE 0): Body1-3, CollapseWisps, OuterLicks |

| `sb_edge_line` (rev 5) | rbxassetid://124812867938282 | crisp line at r 0.965-0.99 of the image + 24 short inward ticks, nothing past 0.995: EdgeWarn, EdgeBeat1-4 on disc_planar Scale R |
| `sb_edge_ink` (rev 5) | rbxassetid://72198402690702 | ragged dark band 0.945-0.995: ink partner of the edge (light floors) |
| `sb_edge_flare` (rev 5) | rbxassetid://118166599277799 | hot line 0.95-0.985 with irregular flame tongues trailing inward, faint wash, specks, nothing past 0.99: EdgeFront |

| `sb_prominence_strip` (rev 6) | rbxassetid://88581158220555 | braided hot strands + peeling wisps, saved rotated 256x1024 (a Beam draws the image's vertical axis along its length): FeedLoop1-3. First cut 88386071915646 (1024x256, superseded) |
| `sb_ground_flash` (rev 6) | rbxassetid://88617402909687 | filled disc + hot rim 0.93-0.985, nothing past 0.99: GroundFlash |
| `sb_bloom_strip` (rev 6) | rbxassetid://109045126152022 | asymmetric torn fire wall (tongues of three sizes, holes, slits, rust outline, gold foot), U around, V foot -> top: BloomWall(+Sink). First cut 101116185824780 |
| `sb_bloom_strip_torn` (rev 6) | rbxassetid://94281655998638 | the same wall opened further: BloomWallTorn(+Sink). First cut 124623422285090 |
| `sb_ash_smoke_4x4` (rev 6) | rbxassetid://85536066906638 | near-black umber puff flipbook with a rim lit from below (amber young, rust later): AshSmoke, AshSmoke2 |

Rebuild them with `python -m vfxtex.recipes.demo_explosion` from `skill/scripts/texgen` (seed 21); one texture:
`python -m vfxtex.recipes.demo_explosion sb_haze_ring`. Meshes used: disc_planar, dome, spike, cone_swirl, ring_flat,
rock_a, rock_b.

## 10. Known gaps (BUILD 40)

- Default radius: Love's mass is still clearly larger in every phase at R 10.5 (`d2vf_phase_board_wide.jpg`,
  `d2vf_love_sbs_wide.jpg`): our charge cage and rain add motion over the seal but the beats are only modestly larger
  each step; Love's hit is a giant pillar plus a white wall, ours a white burst with a shorter pillar; Love's bloom
  is wider and more chaotic. At R 18 ours matches or exceeds Love's mass (`d2vg_phase_board_wide_radius_18.jpg`).
  Much of the gap is the honest edge: Love's charge cloud alone is ~2 R of ours.
- Light floor: the charge is pale (the loops wash out against the light floor) and the hit cell is white; the ink stamp
  is too brief to show on the board (`d2vf_phase_board_wide_bg_light.jpg`). At 2.9 s the orange sparks dominate; the
  dark ash takes over at the end.
- The bright gold foot of the walls reads a little "pot-like" in the close view (`d2vd_iso_bloom6_close.jpg`).
- First play after a texture change: SurfaceAppearance maps are not loaded and the walls draw a white, untextured
  shell (`d2vb` top view). `D.preload()` plus one off-screen play fixed it for capture; a game should preload the
  wall textures before the first cast. Not verified in a live server.
- Edge: hit-frame bright body median 1.00-1.08 R; one frame with one-frame needle spikes at 1.34 R median on the
  10.5 ring; translucent tail wisps (HeatHaze still on a Cylinder volume) and thin rust licks to ~1.1-1.2 R on a few
  frames. Top-view perspective adds ~15 % to the walls' top rim.
- Cost in this session: median +2.8 ms P95 for 20 overlapping q3 plays (the round-5 build measured +3.0 here), so the
  brief's "about +1.2 ms" is not reproduced in absolute terms; the round-6 additions cost nothing measurable against
  BUILD 36 in the same calls.
- Not verified: clean-place install; a moving caster; other players' view of the flash in a real server; a reader
  pass with dummies at 0.6 R / 1.2 R in a side view (the dummies were hidden by isolation, section 7 note).

## 10a. Known gaps (BUILD 36, round 5; kept for the history)

- Hit frame: the bright body reaches a median 1.04 R (top view, `d2uf` frames with the markers overlaid); thin star
  spikes reach ~1.7 R for 1-2 frames and a faint warm halo ~1.15 R. Top-view perspective makes sprites at height look a
  few percent larger, so part of the 4 % is the camera.
- The camera flash (`Kit.flash`) whites the whole frame for 1-2 frames on every client that runs `feel`; on the light
  backdrop the hit cell is pure white (`d2uk_phase_board_wide_bg_light.jpg` hit). Whether other players should get the
  flash at all is a game decision (the brief says caster camera); the demo plays it wherever `feel` is on.
- Tail smoke wisps reach ~1.2 R at 2.0-2.4 s (translucent, `d2ug_top.jpg` 2.025).
- Love is still better at: charge mass between beats (Love's cloud fills more air at beats 1-2; ours is a compact sun
  inside the sigil, `d2uk_phase_board_wide.jpg` beat 1-2); bloom breakup (Love's outlined blobs tumble apart; ours rises
  as one column, `d2uk_phase_board_wide.jpg` bloom); dark tail on the light floor (Love's purple-black smoke reads
  strongly; ours is translucent amber-brown, `d2uk_phase_board_wide_bg_light.jpg` tail). The first two are partly the
  price of keeping everything inside R.
- At 120 studs the whole effect is small (honest 10.5 R; `d2uh_wide_d120.jpg`): the charge reads as a gold dot with a
  ring; round 4 read bigger because it overreached.
- Cost: median +1.2 ms P95 over 8 in-call pairs, but 2 of 8 at +3.3 / +3.5 ms; not broken down per layer this round.
- Before / after framing: the round-5 single-effect views are ~10 % closer than round 4's (section 7 note).
- Not verified: a 0.25x hit pin pass on the final build (the 1x hit passes from 0.95 were filmed instead); clean-place
  install; a moving caster or target; other players' view of the flash in a real server.

## 10b. Known gaps (BUILD 33, round 4; kept for the history)

- Charge mass: the boiling sun is about 18-22 studs across at beat 3 but still about two thirds of Love's mass at
  beats 1-2, and the prominences merge with the corona flames in isolation (`d2ts_iso_body_close.jpg` 0.2-0.7,
  `d2tp_phase_board_wide.jpg` beats 1-2). Love's cloud stays denser between beats.
- Honest extent on the hit frame: during the charge the sigil sits on the radius marker; on the hit frame the visible
  edge is the whiteout and speedlines (~2.5 R), and SigilBurn sits 10-15 % outside the radius
  (`d2tn_radius_10_5_vs_18_top.jpg` 0.38 / 1.11 / 2.21). Next change: SigilBurn Scale 12 -> 10.5 without the 1.12
  overshoot, and a ShockRing whose visible band is born at exactly 2 R.
- `opts.radius` scales everything uniformly, counts included unchanged: a large radius gets sparser and taller (the
  charge rises with it). The guide's rule "mass and counts follow more slowly than the radius" is not implemented.
- No interrupt fizzle: a cancelled cast ends without its own collapse.
- Quality 3 costs about +4-5 ms P95 for 20 overlapping plays (median of four in-call pairs), over the brief's +3 ms;
  meshes ~2.7 ms, rev-4 layers ~1.2 ms (section 8).
- First play of a session: the dome may draw untextured for ~0.45 s (round 3 finding, unchanged).
- Not verified: clean-place install; the second reader's view (a target standing inside the sigil, `player` camera)
  was not filmed; live particles are modelled, not counted.

## 10c. Known gaps (BUILD 27, round 3; kept for the history)

- Charge mass: each of our pulses is now its own event, but Love's charge is a dense cloud with debris swirling the
  whole time; ours is a sun with events and much empty air between them (`d2si_phase_board_wide.jpg` beat 1-3).
- Light backdrop: our charge reads pale white-gold and the tail as a pale yellow haze, where Love keeps saturated pink
  and a dark purple smoke (`d2si_phase_board_wide_bg_light.jpg` beat 1-3, tail +1.2). Next change: a rust ink partner
  for the haze ring and gold motes with more saturation on Tier 1.
- Bloom +0.3 at 75 studs: Love's mass is wider and busier, with outlined debris; ours is a compact gold fireball
  (`d2si_phase_board_wide.jpg` bloom +0.3).
- The ground shock ring's first frames read as a flat cream plate with a rim from 60-120 studs for 2-3 frames
  (`d2sl_wide_d60.jpg` 1.185, `d2sj_love_sbs_wide_slow_0_25x.jpg` 1.908); R12 only removed its dark ink under the
  whiteout. Next change: start ShockRing at 20 studs with a thinner band (or swap to `shockwave_ring`).
- Quality 3 costs +3.9 to +4.0 ms P95 in 20 overlapping plays in the final session (+2.8 to +3.2 the session before);
  the brief's target was under +3. Meshes are the biggest single cost (section 8).
- First play of a session: the dome's SurfaceAppearance drew untextured for ~0.45 s although `VFXCapture.film` had run
  `Kit.preload` (section 5). Games should play the effect once off-screen (or keep a pooled clone warm).
- Not verified: clean-place install; live particles are modelled, not counted; no same-session stress run of
  BUILD 23, so the BUILD 23 -> 27 cost difference is not measured directly.
