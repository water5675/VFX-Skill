# Recipe: explosion (DEMO-EXPLOSION "Solar Bloom", telegraphed ground ultimate, BUILD 48)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** lead's score 76 on film, not the odd one out in the line-up (between MAINEXP and LOVE-SKILL). The client has not judged it on its own. Below the slash and orb level.

**What the demo still lacks (do not treat it as the ceiling):**
- The hit's outline is still near-round on black; LOVE-SKILL's is torn and lop-sided with a pillar.
- At +0.3 s it is one dense saturated column where LOVE-SKILL is an airy cloud with three sizes of detail and pieces thrown 30-40 studs.
- Twinkle 39-47 % against LOVE-SKILL's 59-67 %; no second shape after the hit (MAINEXP's ring of fire).
- The white phase is 3 frames against LOVE-SKILL's ~8 (a decision); the first rendered hit frame is no wider than beat 3.

Source of truth: `examples/DemoExplosion.luau` (BUILD 48, line numbers below are from that file). History from
`examples/DemoExplosion.md` (R7.1-R7.13, sections 0 and 7) and `evaluation/scorecards/DEMO-EXPLOSION.md`
(Phase B 76/100, lead review 07:17). Final boards: `lab:captures/demos/DEMO-EXPLOSION/d2y_lineup_final_b48_{light,dark}_crop.jpg`,
`d2y_b46_b48_close.jpg`, `d2y_b46_b48_edge_readers.jpg`.

Status: the lead's pre-freeze explosion. Beside the place's references on film it is "not the odd one out" (between
MAINEXP and LOVE-SKILL). The client has not judged it one by one. It is NOT at the level of the slash/orb yet; section 6
lists what is still open. Copy what is marked as carrying the look, and read the open gaps before treating the card
as the ceiling.

---

## 1. What it is and why it reads high-end

A telegraphed ground ultimate: a seal on the floor with a crisp warning line on the damage radius R (10.5), a sun
11 studs up that grows on three beats (0.14 / 0.40 / 0.62 s), a dip at 0.92, the hit at 1.0, a fire bloom that climbs
to about 3 R, and a tail of embers, smoke, haze and grain, clear at about 3.6-4.1 s. The decisions that make it read
high-end:

1. **Every viewed layer is a value-rich reference texture tinted by the emitter, not an own drawing.** 37 place textures
   from ten effects; the only own texture is the gameplay line. Own "coloured-in" hero textures (baked palette, hard
   outline, narrow value range) were the main reason round 6 scored 56 beside Love at Love's cameras.
2. **Bodies are saturated tints at NEGATIVE LightEmission (-0.5 .. -1.5, Brightness 5-7); only small cores, glints,
   sparks, needles and the 3-frame flash are additive (LE 1).** That keeps gold/amber from washing to white and makes
   the white-hot core read as a core.
3. **The hit body is three FULL-CELL cloud textures stacked in depth around a small white-hot disc**: gold fire-cloud ring
   in front (ZOffset 1.8), orange smoke cloud in the middle (1.0), rust mottled shell behind (0), soot mottled matter
   further behind (-1), umber shards inside (1.6), white disc on top (2.6). Born at about 70 % of size, grow in 0.12 of
   life. Fire flipbooks are a quarter-cell wide and empty after 6-8 of 16 frames: they make a cluster, not a body.
4. **The whiteout is three frames (0.045-0.06 s) and changes shape every frame**: 16 torn "sheets" in random planes
   (`VelocityPerpendicular`, Speed 0.01, Spread 180), 5 tinted lobes in front, 7 dark shards thrown across it, 14 blades
   all round, an additive gold halo behind. One round glow sprite for 0.16 s read as "a flat white ball".
5. **Every layer has a dark partner** (LE 0, Brightness 0-1, maroon / deep rust / umber / soot / black) one ZOffset step
   behind or a few percent larger: seal ink, corona ink, feed shade beams, ink stamp, dark ember, bloom smoke, cap dark,
   shock ink. That is what makes it read on a white floor and gives value structure on black.
6. **Mass goes UP, not out.** The floor stays honest (bright floor layers end on R); the airborne mass is on upright
   cards (`FacingCameraWorldUp`) about 1.1 R wide and 3 R tall, climbing from a box carrier with drag 3.
7. **Three time bands.** Needles and flashes < 0.2 s, fire body 0.4-0.85 s, residue 1.1-2.8 s; plus a hanging fine
   tier (Grain 60 specks, Brightness 25, 1.2-2.8 s) and low haze. Nothing important lives the same time as anything else.
8. **The charge escalates by steps with overshoot, and the hit is measurably bigger than the last beat** (3.6x the
   near-white area, 1.55x the width of beat 3).

---

## 2. Final layer stack (exact, BUILD 48)

Conventions (kit `Kit.emitter`, `VFXKit.luau` 198-267): Size = particle HALF-width in studs; curves are
`{t, value, envelope}` keypoints, linear between keys; `Life {a,b}` = random range; LE = LightEmission (negative allowed),
LI = 0 everywhere (kit default), Br = Brightness. `Count` = burst at `Delay`; `Rate`+`Duration` = a window. `Tier 2`
layers are dropped at quality 1. Orientation default FacingCamera; `UP` = FacingCameraWorldUp; `FLAT` =
`VelocityPerpendicular, Speed 0.01, Direction Top, Locked` (lies on the floor, line 168).

Constants (75-80): HIT 1.0, SNAP 0.92, CORE_Y 9, SUN_Y 11, PULSES 0.14 / 0.40 / 0.62, R 10.5.

Texture ids (module table `X`, 91-133; `rbxassetid://` + id):

| Key | Id | From | What it is |
|---|---|---|---|
| glow | 5076152048 | LOVE | soft round glow |
| needle | 1053548563 | LOVE | thin needle on OPAQUE BLACK: LE 1 only |
| spikyBurst | 88146287569612 | LOVE | crisp spiky starburst |
| blackBurst | 14837899287 | LOVE | soft radial starburst ring |
| shards | 15269497616 | LOVE | 4x4 shard / splash shapes |
| rocks | 12333067034 | LOVE | 2x2 painted rocks |
| brokenRing | 112951013445634 | LOVE | thick broken swirl ring (0.64-0.92 of Size) |
| star4 | 10598374841 | LOVE | crisp four-point star |
| kite | 14059561458 | LOVE | kite spark |
| hardDisc | 86376385416081 | LOVE | hard disc 0.59 of Size, halo to 0.80 |
| arcs | 9732664178 | LOVE | 4x4 thin curly wisps |
| cloud | 96591270925023 | LOVE | full-cell textured smoke cloud |
| sheets | 16151520120 | LOVE | soft radial burst with spikes (Love's `Impact`) |
| blades | 13751934467 | LOVE | jagged tapered blade streak |
| veil | 100250248354578 | LOVE | 4x4 smoke puffs, a third of the cell |
| speck | 13712002093 | LOVE | one tiny dot in a big sprite (grain) |
| flares8 | 107202748597502 | MAINEXP | asymmetric spiky starburst |
| fireA | 87962185594365 | MAINEXP | 4x4 fireball frames (quarter-cell: pieces only) |
| flecks | 14379746490 | MAINEXP | 4x4 flecks |
| star12 | 17062452122 | MAINEXP | thin four-point sparkle |
| star30 | 17062454482 | MAINEXP | soft X glint |
| smoke | 16503748507 | MAINEXP | 8x8 smoke puffs |
| swirlDisc | 12402863039 | MAINEXP | thick swirling blur disc (body 0.78, soft to 0.98) |
| crescent | 17388445951 | MAINEXP | thin crescent ring arc |
| fireRing | 9841261433 | CARNAGE | full-cell ragged fire-cloud ring, gold with dark rims |
| mottled | 129686026550546 | CARNAGE | full-cell mottled burst, speckle shell |
| fireBlobs | 16860219678 | FIREBALL | 4x4 glowing fire blobs |
| wisps | 12823611043 | FIREBALL | braided wispy strands (beam strip) |
| crispRing | 133650067075481 | ICESHOT | crisp ring, line at 0.83, extent 0.69-0.92 |
| thinSwirl | 139071870446239 | ICESHOT | thin swirl ring 0.52-0.90 |
| firePuffs | 138231890129613 | ICESHOT | 4x4 white fire puffs |
| starSparks | 10198439352 | ICESHOT | 4x4 small star sparks |
| spikeStars | 16504055084 | ICESHOT | 2x2 spiky star frames |
| spikeRing | 16892247104 | ARZIE | ring of spikes outward (hole 0.37, spikes to 0.81) |
| sealOrnate | 92606481798283 | ORB | ornate circle, rings 0.69-0.78, points 0.95 |
| sealNodes | 113974948433764 | ORB | thin circle 0.82 + eight nodes 0.94 |
| flames | 13997926164 | CHARA-SLASH | 4x4 jagged flames (empty after 6 of 16 frames) |
| licks | 16867567145 | LQ | 4x4 splash / flame frames (half-cell) |
| strands | 1246346065 | AQUA-AURA | bright braided vertical strands (beam strip) |
| own edgeLine | 124812867938282 | own | crisp line r 0.965-0.99 + 24 ticks (decal on `disc_planar`) |
| own edgeInk | 72198402690702 | own | dark band r 0.95-0.995 |

Palette `C` (137-140): white #fff6dc, goldWhite #ffe7a3, gold #ffc23d, amber #ff9a1f, orange #ff6a14, rust #b8481e,
deepRust #7a2408, umber #3a150a, soot #1c100c, maroon #4a0b16, black #000000.

Sizing rule used everywhere: `Size = wanted visible radius / texture's drawn fraction` (measured, R7.6). Example: the
crisp ring's extent is 0.92 of Size, so `sf = R / 0.92` puts the ring exactly on R (577).

### 2a. Anticipation / build (0.00-0.92): the seal, the edge, the sun, the feed

Seal (attachment `Seal` at y 0.25; `draw(s)` = `{0, 0.55 s} {0.22, s} {0.9, s} {1, 0.4}`, line 227: draws in over
0.22 of life, shrinks to 0.4 at the end):

| Layer | Lines | Tex | Kind / count / life | Size | Transparency | Colour | LE / Br | Motion | Z | Tier |
|---|---|---|---|---|---|---|---|---|---|---|
| SealShade | 228-230 | swirlDisc | FLAT, x1, 0.98 | draw(R/0.99) | 1 -> 0.2 @0.2 .. 0.2 @0.9 -> 0.6 | umber | 0 / 1 | RotSpeed 90, rot 0-360 | 0 | 1 |
| SealOuterInk | 231-233 | sealOrnate | FLAT, x1, 0.98 | draw(R/0.97 x 1.012) | 1 -> 0 @0.12 | maroon | 0 / 1 | RotSpeed 50 | 0.1 | 1 |
| SealOuter | 234-236 | sealOrnate | FLAT, x1, 0.98 | draw(R/0.97) | 1 -> 0 @0.12 | orange -> amber @0.6 -> gold | -0.5 / 5 | RotSpeed 50 | 0.2 | 1 |
| SealInner | 237-239 | sealNodes | FLAT, x1, 0.9, delay 0.08 | draw(0.6 R/0.82) | 1 -> 0 @0.12 | gold | 1 / 3 | RotSpeed -130 (counter-turn) | 0.3 | 1 |
| SealDraw | 241-244 | thinSwirl | FLAT, rate 6, 0.05-0.85, life 0.5 | R/0.9 -> 0.3 R (rings pulled IN) | 1 -> 0.35 -> 0.5 -> 1 | amber -> goldWhite | 1 / 4 | RotSpeed 300 | 0.25 | 2 |
| SealWhip1-3 | 245-251 | brokenRing | FLAT, x1 at each beat, 0.3 | s = (0.55+0.15 i) R/0.92: 0.5 s -> s @0.3 | 0.2 -> 0.35 -> 1 | goldWhite -> amber | 1 / 2+i | RotSpeed 400+250 i | 0.35 | 1 |

Warning edge (gameplay line; 256-272):
- `EdgeWarn`: `Kit.mesh(fx, "disc_planar", Scale = R, y 0.16, Delay 0.02, Duration 0.98, FadeIn 0.2)` + decals
  `Ink` (edgeInk, maroon, Alpha 0.4, ZIndex 1) and `Line` (edgeLine, gold, Emissive 6, EmissiveTint amber, ZIndex 2).
- `EdgeBeat1-4` at 0.14 / 0.40 / 0.62 / 0.92: same mesh at y 0.18, Duration 0.24 (last: 0.08), FadeIn 0.02,
  FadeOut 0.18 (last 0.01); Line goldWhite (last white), Emissive 8 + 3 i, tint gold, ZIndex 3.
- `EdgeFlare1-4`: crispRing FLAT, Size R/0.92, life 0.24 (last 0.08 held at 0 transparency), transparency
  0.1 -> 0.3 @0.3 -> 1, gold (last white), LE 1, Br 2 + i, Z 0.3, CountScale 0.

Sun (attachment `Sun` at y 11; all `Locked`, one particle, Life = SNAP 0.92; sizes via `sunSteps(k)` 206-211):
`sunSteps(k)` = `0 -> 1.5k @0.03 | hold to beat | +0.02: 3.0k (overshoot) | +0.06: 2.5k | ... 4.3k -> 3.6k | 5.6k -> 4.8k |
hold @0.93 | 0.3 @1` (k in studs of DISC RADIUS; the collapse 0.93 -> 1 takes 64 ms).
`kd = 1/0.59` (disc radius -> Size), `kc = 1/0.40` (corona hole just inside the disc), line 278.

| Layer | Lines | Tex | Size | Transparency | Colour | LE / Br | Rot | Z | Tier |
|---|---|---|---|---|---|---|---|---|---|
| SunGlow | 279-281 | glow | sunSteps(4.2, snap 2) | 1 -> 0.78 @0.08 -> 0.7 @0.9 -> 0.9 | amber | 1 / 2 | - | 0.5 | 1 |
| CoronaInk | 282-284 | spikeRing | sunSteps(kc x 1.07) | 1 -> 0.1 @0.06 -> 0.1 -> 0.7 | deepRust | 0 / 1 | RotSpeed 40 | 1.0 | 1 |
| Corona | 285-287 | spikeRing | sunSteps(kc) (spikes reach 9.7 studs at beat 3) | 1 -> 0 @0.06 -> 0 -> 0.5 | orange -> amber -> gold | -1 / 7 | 40 | 1.2 | 1 |
| CoronaGlint | 288-290 | spikeRing | sunSteps(kc x 0.94) | 1 -> 0.45 -> 0.35 -> 1 | goldWhite | 1 / 3 | -70 (other way: shimmer) | 1.4 | 2 |
| SunBody | 291-293 | hardDisc | sunSteps(kd x 1.12) | 1 -> 0 @0.05 | orange -> amber | -1 / 6 | - | 1.6 | 1 |
| SunCore | 294-296 | hardDisc | sunSteps(kd x 0.5) (core = half the disc) | 1 -> 0 @0.05 | goldWhite -> white | 1 / 5 | - | 1.8 | 1 |

Sun surface, three windows growing per beat (298-308), shell carrier `SunShell i` sized `w[3] x 2` (2.2 / 3.2 / 4.3
radius), windows 0.03-0.40 / 0.40-0.62 / 0.62-0.88:
- `SunFlames i`: flames 4x4, Sphere Surface Outward, VelocityParallel, Speed 5-11, Life 0.22-0.38,
  Size `{0,0.8} {0.4, 1.4+0.5i, env 0.5} {1,0.5}`, gold -> orange @0.4 -> rust, LE -1.5, Br 6, Rate 24 / 38 / 56,
  Z 1.3, Tier 2 for window 1 only.
- `SunArcs i`: arcs 4x4 Random, Sphere Surface, Locked, Life 0.07-0.12, Size 2+i -> 3+i, goldWhite, LE 0.4, Br 12,
  Rate 18 / 26 / 34, Z 2, Tier 2.

Beats (310-336), at each pulse i (k = i/3):
- `BeatStar i`: star4, Locked, life 0.13 + 0.02 i, Size `{0,4} {0.2, 10+16k} {1,0}` (15.3 / 20.7 / 26), rot -8..8,
  goldWhite, LE 1, Br 7, Z 2.4.
- `BeatBurst i`: spikyBurst, life 0.2, Size `{0,2} {0.3, 6+5k} {1, 7+6k}`, transparency 0 -> 0.2 @0.4 -> 1,
  goldWhite -> amber, LE 0.5, Br 8, Z 2.2.
- `BeatFlecks i` (beats 2, 3): flecks 4x4 Random, Count 8 i (16 / 24), life 0.14-0.22, Speed 45-85, Drag 7,
  Spread 180, VelocityParallel, Size 2.2 -> 0.6, Squash 1.5, goldWhite -> amber, LE 1, Br 12, Z 2.
- `BeatShaft i` (Beam, sun -> `ShaftTop i` at SUN_Y + 3 + 9.5 i: 12.5 / 22 / 31.5 studs): strands, Wrap,
  TextureLength 10, TextureSpeed 5, Segments 2, Width0 2.2 + 0.9 i, Width1 0.5, FaceCamera, transparency
  0.2 -> 0.3 @0.6 -> 1, white -> gold, LE 1, Br 3, Z 1.5, Duration 0.2, WidthIn 0.03, WidthOut 0.15.
- `ChargeLight` (325): PointLight gold, Range 16, Peak 2.4, Delay 0.05, In 0.6, Hold 0.2, Out 0.1, Tier 2.

The seal feeds the sun (343-382). Sink attachment at (0, SUN_Y - 1.2, 0) with X = up (the curve hangs under the sun).
Three sets: 4 feet at 0.03, 3 more at 0.40, 4 more at 0.62 (`SETS`, 345). Foot angle
`(j - 1 + 0.35 sin(2.4 n)) / feet x 2 pi + phase`, radius `R (0.45 + 0.4 ((37 n) % 11) / 10)`: deliberately uneven.
Each foot leans (`up + 0.5 up x out + 0.3 out`). All end at SNAP + 0.03.
- `FeedStrand si` (every foot): Beam strands, Wrap, TextureLength 6, TextureSpeed 2.6, Segments 14,
  Width0 `1.5 + 0.5 si + 0.4 (n % 3)`, Width1 0.8, Curve0 `4 + 1.2 si`, Curve1 3, FaceCamera, transparency
  0.7 -> 0.2 @0.2 -> 0.1 @0.85 -> 0.5, orange -> amber @0.6 -> gold, LE 0.35, Br 3, Z 0.6, WidthIn 0.08, WidthOut 0.07.
- `FeedShade si` (odd feet): Beam wisps, TextureLength 7, TextureSpeed 1.6, Width0 1.5x the strand, Width1 1.1,
  same curves, transparency 0.5 -> 0.15 -> 0.1 -> 0.4, deepRust -> rust, LE 0, Br 1, Z 0.2.
- `FeedLicks si`: licks 4x4 on an `aim` attachment pointed at the sun, VelocityParallel, Speed `dist/0.42 .. dist/0.34`
  (arrives in ~0.34-0.42 s), Spread 4, Life 0.3-0.36, Size `{0,0.7} {0.4, 2.2, 0.5} {1, 0.9}`, gold -> orange,
  LE -1, Br 8, Rate 7, until 0.86, Z 0.8.
- `FeedSparks si`: star12, Speed `dist/0.34 .. dist/0.26`, Spread 7, Life 0.24-0.3, Size `{0,0.4} {0.3,1.1,0.3} {1,0.3}`,
  goldWhite, LE 1, Br 12, Rate 9, Z 1, Tier 2.
- Floor dark partners on carrier `SealFloor` (R 1.4 x 0.3 x R 1.4 at y 0.4), all CountScale 0.5:
  `LiftRocks` rocks 2x2 Random, Box Volume, Speed 5-12, Accel (0, 6, 0), Size 0.7 -> 0.5, #5a3a2a, Rate 14 from 0.1 for
  0.75 s; `LiftRocks3` x18 at 0.62, Speed 16-30, Accel (0, -30, 0), #4a2c20; `SealDust` smoke 8x8, Speed 3-7,
  Accel (0, 5, 0), Size 1.8 -> 4.2, transparency 1 -> 0.4 -> 1, deepRust -> umber, LE 0, Rate 14, Z -0.5.

Dip (400-408), at SNAP 0.92:
- `Pinch`: blackBurst, Locked, life 0.08, Size 16 -> 3, transparency 0.4 -> 0, black, LE 0, Br 0, Z 1.9.
- `DipStar`: star12, life 0.08, Size 8 -> 1.5, white, LE 1, Br 12, Z 2.5.
- `DipFlecks`: carrier sphere 22 studs, Surface, INWARD, VelocityParallel, x18 at 0.89, life 0.07-0.09,
  Speed 110-130, Size 0.8 -> 2.4, Squash 1.5, goldWhite, LE 1, Br 12, Z 2.
- Screen: `Kit.flash` dim (section 3).

### 2b. Peak (1.00-1.15): the hit (attachment `HitCore` at y 9, `HitGround` at y 0.3; all at Delay 1.0 unless said)

Band 1, the three-frame whiteout (434-479):

| Layer | Lines | Tex | Count / life | Size | Orientation / motion | Colour | LE / Br | Z | Role |
|---|---|---|---|---|---|---|---|---|---|
| Flash | 434-435 | glow | 1 / 0.05 | 18 -> 12 | facing | white -> goldWhite | 1 / 5 | 5 | small soft core |
| FlashSheets | 436-438 | sheets | 16 / 0.045-0.06 | `{0,14} {0.4, 25, env 6} {1,13}` | VelocityPerpendicular, Speed 0.01, Spread 180 (random planes), rot 0-360 | white -> goldWhite | 0.6 / 5 | 4.5 | torn white: new shape every frame |
| FlashLobes | 439-441 | sheets | 5 / 0.06-0.09 | `{0,4} {0.5, 12, 3} {1,8}` | same | gold -> amber | -0.5 / 6 | 5.6 (in front) | tint inside the white |
| FlashStar | 442-443 | flares8 | 1 / 0.08 | 16 -> 0 | facing | goldWhite | 1 / 6 | 5 | asymmetric star |
| FlashInk | 445-447 | shards 4x4 Random | 7 / 0.07-0.11 | `{0,1.2} {0.35, 4.4, 1} {1, 2.4}` | VelocityParallel, Speed 130-250, Drag 9, Spread 180 | #1a0a05 | 0 / 1 | 6.5 (in front) | dark shards across the white, born small (no hole on frame 1) |
| Blades | 451-453 | blades | 14 / 0.06-0.1 | `{0,0} {0.38, 5.2, 1} {1,0}` | VelocityParallel, Speed 150-260, Drag 7, Spread 180 | white -> gold | 1 / 5 | 3 | blades all round, gone in 0.1 s |
| FlashHalo | 457-459 | sheets | 8 / 0.05-0.08 | `{0,16} {0.5, 31, 6} {1,17}` | random planes | gold -> orange | 1 / 3.5 | 4 (behind white) | additive gold rim: the shape on black |
| Needles | 467-469 | needle | 14 / 0.06-0.09 | 7 -> 17, Squash 4.2 | facing, rot 0-360 | goldWhite, transp 0 -> 0.3 -> 1 | 1 / 5 | 4 | rays |
| Burst | 471-473 | spikyBurst | 2 / 0.2 | `{0,9} {0.35,17} {1,20}`, RotSpeed 40 | facing | gold -> amber -> orange | -0.75 / 6 | 0.2 | coloured spiky rim of the body |
| InkStamp | 475-476 | spikyBurst | 1 / 0.06 | 27 | facing | black | 0 / 0 | -1 | ink silhouette behind the flash, 3 frames |
| Flecks | 477-479 | flecks 4x4 Random | 30 / 0.15-0.25 | 2.6 -> 1, Squash 1.5 | VelocityParallel, Speed 90-180, Drag 8, Spread 180 | white -> gold | 1 / 12 | 2 | fine needles |
| HeatVeil | 464-466 | glow | 3 / 0.6-1.0, delay +0.03 | `{0,4} {0.1,8} {0.3,11} {1,14}` | Speed 2-6, Spread 30 | gold -> amber @0.4 -> rust; transp 1 -> 0.6 -> 0.45 @0.2 -> 0.6 -> 0.9 -> 1 | 1 / 2 | 3 (in front) | soft warm light so the body is not hard-edged |

Pillar (482-492): `PillarFoot` y 0.5 -> `PillarTop` y 3.2 R (33.6).
- `PillarCore` Beam strands, Wrap, TextureLength 16, TextureSpeed 9, Segments 4, Width0 5, Width1 1.5, FaceCamera,
  transparency 0.3 -> 0 @0.15 -> 0.15 @0.7 -> 1, white -> goldWhite, LE 1, Br 4, Z 2, Duration 0.13, WidthIn 0.03,
  WidthOut 0.09.
- `PillarBody` Beam wisps, TextureLength 20, TextureSpeed 3.5, Width0 13, Width1 5, transparency 0.2 -> 0 -> 0.2 -> 1,
  amber -> orange -> rust, LE -1, Br 6, Z 1, Duration 0.6, WidthIn 0.04, WidthOut 0.45.

The hit body (502-528), the core of the look. All UP cards except the core layers:

| Layer | Lines | Tex | Count / life | Size (born -> 0.12 -> end) | Motion | Transparency | Colour | LE / Br | Z |
|---|---|---|---|---|---|---|---|---|---|
| BodyEmber | 502-505 | mottled | 2 / 0.5-0.65 | 9 -> 12 -> 13 | Speed 0-3, Spread 180, RotSpeed -30..30 | 0 -> 0.1 @0.5 -> 1 | orange -> rust @0.4 -> deepRust | -1.5 / 5 | 0 |
| BodyCloud | 506-509 | cloud | 2 / 0.45-0.6 | 7.5 -> 10.5 -> 12 | Speed 0-4, RotSpeed -40..40 | same | amber -> orange @0.4 -> rust | -1 / 6 | 1.0 |
| BodyGold | 510-513 | fireRing | 3 / 0.4-0.55 | 7 -> 10 -> 11.5 | Speed 0-4, RotSpeed -50..50 | same | gold -> amber @0.5 -> orange | -0.75 / 6 | 1.8 |
| HotCore | 515-516 | hardDisc | 1 / 0.3 | 3.4 -> 2.6 @0.5 -> 0.6 (disc 4 studs: a third of the body) | facing | 0 | white -> goldWhite | 1 / 5 | 2.6 |
| FireCore | 518-520 | firePuffs 4x4 | 5 / 0.3-0.45 | 3.2 -> 5.2 (env 0.8) | Speed 3-9, Spread 180 | 0 -> 0.2 -> 1 | white -> goldWhite | 1 / 4 | 2.3 |
| HitInk | 523-525 | shards 4x4 Random | 9 / 0.3-0.45 | 4.2 (env 0.8) -> 2 | VelocityParallel, Speed 25-70, Drag 6, Spread 180 | 0.1 -> 0.2 @0.7 -> 1 | #241008 | 0 / 1 | 1.6 |
| DarkEmber | 526-528 | mottled | 2 / 0.6-0.85 | 9 -> 13 @0.3 -> 14.5 | Speed 2-8, Spread 60 | 0.3 -> 0.15 @0.4 -> 1 | deepRust -> soot | 0 / 1 | -1 |

The climb (536-569). Carrier `Rise` at y 1.1 R, size 0.5 R x 0.9 R x 0.5 R, Box Volume, Direction Top, UP cards:
- `RiseCloud` cloud x5, life 0.55-0.8, Speed 16-36, Drag 3, Spread 6, Size `{0,5.5} {0.25,8.5} {1,10}`, transparency
  0 -> 0.1 @0.55 -> 1, amber -> orange -> rust, LE -1, Br 6, Z 1.0.
- `RiseGold` fireRing x5, life 0.5-0.75, Speed 16-38, Size `{0,5} {0.25,7.5} {1,9}`, gold -> amber @0.45 -> orange,
  LE -0.75, Br 6, Z 1.8 (front).
- `RiseFlames` firePuffs 4x4 x7, life 0.45-0.7, Speed 20-44, Spread 9, Size `{0,4} {0.3,7.5,1} {1,8.5}`,
  amber -> orange -> rust -> deepRust, LE -1.25, Br 5, Z 0.1 (BEHIND the clouds: only tips show).
- `BloomSmoke` smoke 8x8 x9, delay +0.04, life 0.9-1.4, Speed 20-46, Spread 14, Size `{0,6} {0.3,10.5} {1,13}`,
  transparency 0.5 -> 0.1 @0.15 -> 0.25 @0.6 -> 1, #7a3414 -> #3c1a10 -> soot, LE 0, Br 1, Z -2.5 (never in front).
- `FireBlobs` (on HitCore) fireBlobs 4x4 x14, life 0.5-0.85, Speed 30-70, Spread 32, Drag 4, VelocityParallel,
  Size `{0,2.5} {0.4,6.5,1.5} {1,3}`, gold -> amber -> orange, LE -0.8, Br 6, Z 1.2.
- Carrier `Cap` at y 2.0 R, 0.7 R x 3 x 0.7 R: `CrownFire` fireRing x3 at +0.1, life 0.5-0.75, Speed 8-18, Spread 25,
  Drag 2, Size `{0,3.5} {0.4,7.5} {1,9}`, gold -> amber -> orange -> rust, LE -0.75, Br 6, Z 0.8; `CapDark` fireRing x2
  at +0.14, life 0.8-1.1, Speed 4-10, Size 5 -> 11.5, transparency 0.5 -> 0.2 -> 0.35 -> 1, deepRust -> umber, LE 0, Z -1.5.

Floor (honest edge; 576-609). `sf = R/0.92`, `EDGE_Z = 0.6` (NOT larger: see section 6, BUILD 47):

| Layer | Lines | Tex | Count / life | Size | Transparency | Colour | LE / Br | Z |
|---|---|---|---|---|---|---|---|---|
| ShockInk | 586-588 | crispRing FLAT | 1 / 0.36 | 0.3 sf -> 0.985 sf @0.3 (lands on R at 1.11) | 0 -> 0.1 @0.6 -> 1 | maroon | 0 / 1 | 0.45 |
| ShockFront | 589-591 | crispRing FLAT | 2 / 0.36 | 0.3 sf -> sf @0.3, holds | 0 -> 0 @0.6 -> 1 | white -> goldWhite -> gold | 1 / 4 | 0.6 |
| GroundInk | 592-593 | blackBurst FLAT | 1 / 0.06 | R/0.9 | 0 | black | 0 / 0 | 0.2 |
| GroundSwirl | 594-596 | swirlDisc FLAT | 2 / 0.45 | 3 -> R/0.99 @0.3, RotSpeed 240 | 0.1 -> 0.3 -> 1 | goldWhite -> amber | 1 / 3 | 0.4 |
| GroundCrescents | 597-599 | crescent FLAT | 3 / 0.4-0.55 | 3 -> 0.92 R -> 0.95 R, RotSpeed 50-240 | 0 -> 0.2 -> 1 | white -> gold | 1 / 4 | 0.45 |
| FloorFire | 602-605 | fireRing FLAT | 2 / 0.55-0.7 | 0.5 R -> 0.98 R @0.2 -> R | 0 -> 0.15 -> 1 | gold -> amber -> rust | -0.75 / 6 | 0.3 |
| HotFloor | 606-609 | mottled FLAT | 1 / 0.8 | 0.5 R -> 0.95 R @0.15 | 0 -> 0.15 @0.3 -> 1 | gold -> orange @0.3 -> deepRust | -0.5 / 5 | 0.15 |

Spray and debris (629-640):
- `Shards` shards 4x4 Random x56, life 0.3-0.55, Speed 70-160, Spread 45 (cone UP), Drag 6, Accel (0,-25,0),
  VelocityParallel, Size 1.9 (env 0.5) -> 0.6, Squash 1.2, goldWhite -> gold -> orange, LE -1.5, Br 7, Z 1.5.
- `Sparks` kite x60, life 0.4-0.9, Speed 45-135, Spread 180, Drag 7, Accel (0,-20,0), Size 0.9 -> 0.2,
  goldWhite -> amber, LE 1, Br 10, Z 2, Tier 2.
- `Rocks` rocks 2x2 Random x14, life 0.9-1.4, Speed 22-48, Spread 20, Drag 2, Accel (0,-60,0), RotSpeed +-300,
  Size 0.7 -> 0.55, #5a3626, LE 0, Z 1.
- `Pop` PointLight amber, Range 20, Peak 4, In 0.02, Hold 0.08, Out 0.6.

### 2c. Release (1.00-1.9): the bloom (attachment `BloomCore` y 10; 643-710)

- Corona torn loose, three unequal copies at three places (no symmetric pair), UP cards, Speed 9-18, Drag 1.5:
  `BloomRingInk` spikeRing 6.4 -> 10.4 @0.25 -> 12.4, life 0.75, deepRust, LE 0, Z -0.5;
  `BloomRing` 6 -> 10 -> 12, amber -> orange @0.3 -> rust, LE -1, Br 6, RotSpeed 70, Z 0.1;
  `BloomRing2` at (2.2, 16, -1.4), +0.09, life 0.6, Speed 16, 3 -> 8 -> 10, white -> gold, LE 1, Br 3, RotSpeed -110, Z 1.2;
  `BloomRing3` at (-3, 22, 1.8), +0.2, life 0.55, Speed 18, 2 -> 6 -> 8.5, gold -> orange, LE -1, Br 7, RotSpeed 150, Z 1.
- `SunShards` spikeStars 2x2 x6, life 0.5-0.8, Speed 12-30, Spread 35, Size `{0,2} {0.3,5,1.5} {1,0}`, LE -1, Br 7, Tier 2.
- Petals on tilted attachments `TongueA` (y 13, tilt 10 / -8 deg) and `TongueB` (y 9, tilt -8 / 12 deg):
  `Petals` licks 4x4 x7, life 0.4-0.6, Speed 34-60, Spread 42, Drag 5, VelocityParallel, Size `{0,3} {0.3,7,1.5} {1,4.5}`,
  amber -> orange -> rust -> deepRust, LE -1.25, Br 6, Z 0.5; `Petals2` x6 at +0.1, Speed 40-66, Spread 34,
  Size 2.5 -> 6 -> 4, gold -> amber -> orange -> rust; `TonguesMid` flames x16, life 0.3-0.45, Speed 30-60, Spread 62,
  Size 2.4 -> 5.5 -> 3, goldWhite -> gold -> orange -> rust, LE -1.5, Br 6, Z 1.2, Tier 2.
- Four secondary pops at uneven places and times (`POPS` 697: (3.5, 11, -2) +0.14 x1.0; (-4.5, 15, 1.5) +0.27 x0.8;
  (1.5, 20, 3) +0.41 x0.65; (-2, 5, -4) +0.2 x0.7): `PopFlash` flares8 9s -> 0 in 0.1 s, LE 1, Br 12;
  `PopFire` fireA x3, 1.5 s -> 6.5 s, goldWhite -> amber -> rust, LE -0.6, Br 8; `PopSparks` kite x9, Tier 2.

### 2d. Residue (1.0-3.6+): tail (712-768)

| Layer | Lines | Tex | Count / life | Motion | Size | Colour | LE / Br | Z | CountScale / Tier |
|---|---|---|---|---|---|---|---|---|---|
| Embers | 719-722 | starSparks 4x4 Random | 110 / 1.1-2.4 | Speed 22-60, Spread 30, Drag 3.5, Accel (0,-33,0): up, hang, fall back inside R | `{0,1.4} {0.2,2.8,0.9} {1,0.7}` | goldWhite -> gold @0.2 -> orange @0.6 -> rust | -1.5 / 7 | 1 | 0.5 / 1 |
| EmberGlints | 723-725 | star12 | 30 / 1.2-2.6 | Speed 18-50, Spread 24, Drag 3, Accel (0,-26,0) | `twinkle(1.5)` | goldWhite | 1 / 12 | 1.5 | 0.5 / 2 |
| Smoke | 728-731 | smoke 8x8, UP | 11 / 1.4-2.6, +0.18 | Speed 30-80, Spread 18, Drag 5, Accel (0,3,0) | `{0,3} {0.3,7.5,1} {1,11,1.5}` | #8a3c16 -> #4a2014 -> soot; transp 0.75 -> 0.3 -> 0.4 -> 1 | 0 / 1 | -1 | - / 1 |
| SmokeLit | 732-735 | cloud, UP | 6 / 1.2-2.0, +0.08 | Speed 20-46, Spread 20, Drag 4 | 3.5 -> 8.5 | amber -> rust -> umber | -0.5 / 4 | -0.5 | - / 1 |
| Motes | 737-740 | star30 on `TailFloor` box | rate 22, 1.3-2.5, life 1.0-1.6 | Speed 3-9 | `twinkle(1.1)` | goldWhite -> amber | 1 / 10 | 1 | 0.5 / 2 |
| AshRing | 741-744 | thinSwirl FLAT | 2 / 2.2, +0.35 | RotSpeed 25 | 0.6 R/0.9 -> 0.95 R/0.9 -> R/0.9 | rust -> umber | 0 / 1.5 | 0.3 | 0 / 1 |
| HazeVeil | 751-755 | veil 4x4 on `HazeLow` (1.3 R x 2.5 x 1.3 R at y 2.2) | 14 / 1.5-2.8, +0.05 | Speed 3-12, Drag 2.4, Spread 40 | 5.4 -> 7.2 -> 8 | amber -> rust -> umber; transp 1 -> 0.45 @0.12 -> 0.6 -> 1 | 0.5 / 1.5 | -1 | 0.5 / 1 |
| HazeRoll | 756-760 | cloud, Direction Front, Spread {0,180} (along the floor) | 11 / 0.7-1.6, +0.02 | Speed 15-23, Drag 3.2 (stops on R) | `{0,0} {0.21,4.6} {0.6,5.2} {1,5.6}` | #e0763a -> #7a3a1e -> soot | 0.1 / 1.4 | 0.3 | 0.5 / 1 |
| Grain | 761-763 | speck | 60 / 1.2-2.8 | Speed 22-60, Drag 3.9, Spread 42, Accel (0,6,0) (climbs, hangs) | 8 -> 2 -> 0 (dot is a small part of the cell) | goldWhite -> gold -> orange | -1 / 25 | 2 | 0.5 / 2 |
| HeatGlow | 764-767 | glow, Locked, y 2 | 1 / 1.3, +0.2 | - | 10 -> 7 | amber -> rust; transp 0.55 -> 0.7 -> 1 | 1 / 2 | 0 | - / 2 |
| Scorch | 613-614 | mottled FLAT | 1 / 3.0, +0.1 | - | 0.93 R | soot; transp 1 -> 0.3 -> 0.45 -> 1 | 0 / 1 | 0.05 | - |
| SealBurn | 615-617 | sealOrnate FLAT | 1 / 2.6, +0.05 | RotSpeed 6 | R/0.97 | gold -> orange @0.25 -> deepRust | 0.6 / 3 | 0.25 | - |
| EdgeEmber | 618-620 | crispRing FLAT | 1 / 1.2, +0.3 | - | sf | gold -> orange -> rust | 1 / 2.5 | 0.6 | 0 |

`twinkle(s)` (196-198) = `0, s, 0.25s, 0.9s, 0.2s, 0.75s, 0.15s, 0` at t = 0 / 0.1 / 0.2 / 0.35 / 0.5 / 0.68 / 0.85 / 1:
size flicker as the sparkle, not transparency.

### 2e. Fizzle (separate template, soft Cancel before 0.90 s; 772-811)
Seal dims (sealOrnate, orange -> deepRust, LE 0.5, Br 2, 0.9 s), inner circle snuffs to 0.2 R in 0.25 s, edge flickers
gold (0.12 s) then rust (from 0.18, 0.45 s), corona gutters 8.5 -> 7 -> 2.2 with a flickering transparency
(`0, 0.55, 0.1, 0.6, 0.25, 0.7, 1`), two core sputters (0 and 0.2 s), 12 drips falling (Accel -30), 12 spits, a rust
puff, a dim light (Range 13). Clear by about 1.4 s.

---

## 3. Timing and motion curves

Cue table (seconds from the trigger, speed 1):

| t | Event |
|---|---|
| 0.00 | seal draws in (0.22 s), sun appears at disc radius 1.5 within 0.03 of its life (28 ms), SunGlow |
| 0.02 | warning line fades in over 0.2 s |
| 0.03 | feed set 1 (4 strands, licks, sparks), sun surface window 1 |
| 0.05 | SealDraw rings (rate 6), SealDust, ChargeLight ramps 0.6 s |
| 0.08 / 0.10 | SealInner / LiftRocks |
| 0.14 | beat 1: sun 1.5 -> 3.0 (18 ms) -> 2.5 (55 ms); star 15 studs, burst, shaft 12.5 studs, edge beat + flare, seal whip |
| 0.40 | beat 2: sun -> 4.3 -> 3.6; star 21, 16 flecks, shaft 22, feed set 2 (+3), surface window 2 |
| 0.62 | beat 3: sun -> 5.6 -> 4.8 (corona to 9.7 studs); star 26, 24 flecks, shaft 31.5, feed set 3 (+4), 18 rocks torn off |
| 0.86-0.88 | feed licks/sparks and sun flames stop: the charge thins before the dip |
| 0.89 | 18 flecks rush INTO the sun (110-130 studs/s, 0.07-0.09 s) |
| 0.92 | dip: sun + seal collapse to 0.3 in 64 ms, black pinch 16 -> 3, thin white star, edge line flares WHITE and holds, screen dims |
| 0.95 | feed beams end |
| 1.00 | hit: every hit layer on ONE cue (order from lifetimes only), camera flash, shake, FOV punch |
| 1.00-1.06 | whiteout: sheets 0.045-0.06, flash 0.05, halo 0.05-0.08, ink stamp 0.06 |
| 1.06-1.10 | needles, blades, lobes, flash star end (0.06-0.1) |
| 1.11 | shock front lands on R, holds to ~1.22, gone 1.36 |
| 1.13 | PillarCore ends (0.13 s) |
| 1.02-1.05 | HazeRoll, HeatVeil, BloomSmoke, SealBurn, HazeVeil start |
| 1.08-1.20 | SmokeLit, BloomRing2 (1.09), CrownFire + Scorch + Petals2 (1.10), CapDark (1.14), Smoke (1.18), BloomRing3 + HeatGlow (1.20) |
| 1.14 / 1.20 / 1.27 / 1.41 | secondary pops |
| 1.4-1.85 | hit body (0.4-0.65) and climb (0.5-0.8) die out; PillarBody ends 1.6 |
| 1.30-2.5 | edge ember, motes |
| to ~3.6 | embers fall back (1.1-2.4), smoke (to 3.8 worst case), grain hangs (to 3.8), scorch (to 4.1) |

Bands: < 0.2 s (flash, needles, blades, ink); 0.4-0.85 s (body, climb, petals); 1.1-2.8 s (embers, smoke, haze, grain).

Motion curves (all linear between keypoints; the shapes are made by where the keys sit):
- Sun steps: hold -> 18 ms overshoot to 1.17-1.2x -> 37 ms settle -> hold (206-211). A beat is a SNAP, not a tween.
- Big bodies: born at ~70 % of final size, reach ~90 % at 0.12 of life, creep the last 10 % (fast-out, slow-in look).
  Transparency 0 -> 0.1 at half life -> 1 at the end: full read for half the life, then a linear fade.
- Climbers: Speed 16-44 with Drag 3: fast launch that decays exponentially (ease-out) - the bloom "rolls" to its top.
- Thrown pieces: Speed 130-260 with Drag 7-9 and life <= 0.1 s: they travel almost all their distance in 2-3 frames.
- Shock front: 0.3 sf -> sf in 0.3 of 0.36 s (108 ms) then holds: a run that STOPS on the radius.
- Embers: Speed 22-60, Drag 3.5, gravity -33: up, hang, fall back. Grain: Drag 3.9 with +6 lift: thrown, then climbs.
- Beam strips flow: TextureSpeed 2.6 (feed), 5 (shaft), 9 (pillar core): faster = more energy; a still strip reads
  as a static line (BUILD 47 finding).

Camera feel (`feel`, 883-899; only when `opts.feel ~= false` and speed >= 1):
- Dip 0.92: `Kit.flash{ Brightness -0.18, Contrast 0.25, Saturation -0.4, Tint #ffd6c0, In 0.03, Out 0.06 }`.
- Hit 1.0: `Kit.flash{ Brightness 0.45, Contrast -0.05, Saturation -0.15, Tint #fff0d4, In 0.015, Out 0.12 }`, then at
  +0.14 `Kit.flash{ Brightness 0.1, Contrast 0.15, Saturation 0.15, Tint #ffe2b0, In 0.02, Out 0.3 }` (warm after-glow).
- `Kit.shake(0.9, 0.6, 24, 0.012)`: 0.9 studs, 0.6 s, 24 Hz noise, roll 0.012 rad/stud, decay (1 - t)^2.
- `Kit.fovPunch(6, 0.04, 0.45)`: +6 degrees out in 0.04 s, back in 0.45 s, Quad Out.
- No time-freeze hit-stop. The "stop" before the hit is the dip: 80 ms of collapse, black pinch and a dimmed,
  desaturated screen, then the white. The contrast dark -> white IS the impact.
- **The flash numbers belong to `Kit.flash` and this lighting.** `Kit.flash` tweens one ColorCorrectionEffect. It
  does not touch Bloom or exposure. The demo was filmed under the stage's `Lighting.Bloom` (Intensity 1, Size 24,
  Threshold 2).
  - Hollow Purple BUILD 8 fed the same numbers to its own flash. That flash also raised Bloom (Intensity +1.6,
    Threshold -0.9, Size +16 per unit) and exposure (+0.25), with an exponential tail.
  - Its first take, at amount 1.0 with a 0.45 s tail, plus the scaled white FireCore (section 5), stayed white for 6
    frames.
  - At 0.45 with a 0.12 s tail, an after-glow of 0.12 at +0.14, and a cooler core, it showed 1 white frame and 1 torn
    violet-white frame.
  - Under other lighting, or with a flash that drives Bloom, count the white frames on film.

---

## 4. Colour script

Family: white-hot -> gold -> amber -> orange -> rust -> umber -> soot, with maroon/black ink. No pink (Love's hue was
removed everywhere in round 3: own effect, own colour family).

| Phase | Highlight (additive, LE 1) | Mid (body, negative LE) | Shadow (LE 0, Br 0-1) |
|---|---|---|---|
| Charge | SunCore goldWhite -> white (half the disc), SealInner gold, CoronaGlint goldWhite, beat stars goldWhite Br 7, flecks/sparks Br 12 | Corona orange -> amber -> gold LE -1 Br 7; SunBody orange -> amber LE -1 Br 6; SealOuter orange -> amber -> gold LE -0.5 Br 5; feed strands orange -> gold LE 0.35 Br 3; feed licks gold -> orange LE -1 Br 8 | CoronaInk deepRust; SealOuterInk maroon; SealShade umber (transp 0.2); FeedShade deepRust -> rust; SealDust deepRust -> umber; rocks #5a3a2a |
| Dip | DipStar white Br 12, DipFlecks goldWhite, edge line white | (sun collapsing) | Pinch black; screen Brightness -0.18, Saturation -0.4 |
| Hit (3 frames) | sheets white -> goldWhite LE 0.6; flash, needles, blades white/goldWhite; halo gold -> orange LE 1 Br 3.5 | lobes gold -> amber LE -0.5 IN FRONT of the white; Burst rim gold -> amber -> orange LE -0.75 | FlashInk #1a0a05 in front; InkStamp black behind; GroundInk black |
| Body (+0.05..+0.6) | HotCore white (a third of the body), FireCore white -> goldWhite, HeatVeil gold -> rust at transp >= 0.45 | BodyGold gold -> orange LE -0.75 (front), BodyCloud amber -> rust LE -1, BodyEmber orange -> deepRust LE -1.5, Rise layers, CrownFire | HitInk #241008, DarkEmber deepRust -> soot, BloomSmoke #7a3414 -> soot (behind), CapDark deepRust -> umber |
| Floor | ShockFront white -> goldWhite -> gold, GroundSwirl, Crescents | FloorFire gold -> rust LE -0.75, HotFloor gold -> deepRust LE -0.5 | ShockInk maroon, Scorch soot |
| Tail | EmberGlints, Motes, Grain (LE -1 but Br 25), HeatGlow amber | Embers goldWhite -> rust LE -1.5, SmokeLit amber -> umber LE -0.5, HazeVeil LE 0.5 amber -> umber, SealBurn gold -> deepRust | Smoke #8a3c16 -> soot, AshRing rust -> umber, HazeRoll #e0763a -> soot |

What keeps it from flat or washed out:
- Each layer's colour ramp ends 2-3 steps darker than it starts (gold -> rust, amber -> deepRust): the fade is a cool-down,
  not a fade to transparent of the same colour.
- White exists only as small things or for three frames. The body is coloured from frame 4.
- Each body is a stack of three hues at three depths (gold front, orange middle, rust behind), each on a different
  texture, rotating at a different RotSpeed: the "inner structure" the line-up asked for.
- Dark partners sit behind (ZOffset lower) or are a few percent bigger, at transparency 0.1-0.3: an outline, not a blot.
  Dark layers IN FRONT are only thin, fast pieces (FlashInk, HitInk).
- Additive layers on black need a coloured rim: FlashHalo (additive gold) exists because negative-LE lobes and ink do
  not read on a black backdrop.
- Light floors: the charge was pale until the seal and sun bodies moved to negative LE in orange/amber and got umber /
  maroon partners (BUILD 46).
- Brightness follows sprite area (kit header 213-215): additive ~15 up to Size 6, ~10 at 6-12, ~5 at 12-25, ~3 above.
  The module obeys it: flecks/sparks Br 10-12 at Size 1-3, flash/sheets Br 5 at 12-25, halo Br 3.5 at 31.

Re-colouring into a hue whose dark is near black (violet, blue, green). Measured on Hollow Purple BUILD 8, violet,
K 3.4:
- **The dark stop comes late.** The body ramps here reach rust at 0.4 of life and deepRust at the end. That works
  because deepRust is still a warm mid value. In violet the same timing made the body "a dark ball". Put the dark step
  in the last 30-40 % of the life, after the fade has begun (BUILD 8: lilac -> violet @0.6 -> deep).
- **The back layer does not stick out.** BodyEmber (back) is the largest body layer here (9 -> 12 -> 13 against
  BodyCloud's 7.5 -> 10.5 -> 12). That left a dark rim when the back hue was near black. BUILD 8 cut the back layer to
  8.5 -> 11 -> 12.2, against the mid layer's 7.5 -> 10.5 -> 12. Its contracting wave has no back layer at all.
- **Embers end on the hue's mid value when they fall against a sky.** Rust at the end of the Embers ramp is fine.
  Violet's dark at the end read as "dark confetti" on the sky, so BUILD 8 ends lilac -> violet at LE -1.

---

## 5. Scale and context rules

Use card (record section 0): a slow, telegraphed area ultimate, once a fight, cast at a ground point; the 1.0 s charge is
the dodge window; everything inside R is hit, one step outside is safe. Caster camera 20-45 studs third person,
others 40-120 studs. The read lives in the large tier (seal, edge line, sun, body); fine tiers are for the caster.

Edge honesty (lead decisions, 05:02 and 07:17):
- On the floor every bright layer ends on R (ring textures sized by their measured drawn fraction).
- In the air the flash may cross R for 2-3 frames; from hit + 0.1 s no dense body wider than about 1.1 R; thin needles,
  sparks, shards may fly further; new mass goes UP (height) and into density inside R.
- Ring ZOffset stays near the floor (0.6): the depth test hides the ring only where fire really stands in front.
- Known limit: from a camera straight above the ring is hidden from about +0.11 to +0.6 s (upright cards project as
  streaks). Fine for third-person games; a top-down game needs a different solution.

Radius (`scaledTemplate`, 916-946): k = radius / 10.5.
- `Kit.rescale(t, k)` scales particle sizes and speeds, attachments, beams, mesh Scale, lights; carrier parts are
  scaled and re-placed; ZOffset is multiplied by k by the module (the kit leaves it alone).
- Counts: `CountScale` exponent per layer, count x k^exp: 0 = constant (edge rings EdgeFlare, ShockFront, ShockInk,
  EdgeEmber, AshRing); 0.5 = x sqrt k (area layers: LiftRocks, SealDust, Embers, EmberGlints, Motes, HazeVeil,
  HazeRoll, Grain); unset = constant (all big bodies). (The comment at line 191 says "1 = with the radius (edge
  layers)"; the code gives edge layers 0.)
- Timing, palette and the edge on R do not change with radius. Filmed at 6 / 10.5 / 18: same proportions.

Scaling the look 5x or 20x (cinematic). The module is only proven at k 0.57-1.71; beyond that, from the rules above:
- Keep the big bodies' COUNTS and scale their Size (k): a body is 2-3 full-cell sprites at any size; more copies make
  it busier, not bigger.
- Fine tiers (Sparks, Flecks, Grain, Embers, Shards, Blades) must NOT just grow by k: a spark of half-width 4.5 at k 5
  reads as a blob. Grow their count by about k^0.5 to k and their size by about k^0.5, and keep Squash. The record
  names this rule as not implemented: "mass and counts follow more slowly than the radius" (record line 1217).
- Additive Brightness must drop as sprites grow (table in section 4): a Size-12 Flash at Br 5 becomes Size 60 at k 5,
  where the rule says about Br 3. Negative-LE bodies hold their Brightness.
- **White cores become a whiteout when scaled.** HotCore and FireCore stay white for their whole 0.3-0.45 s life,
  which is a core at Size 3-5 inside a 12-stud body.
  - Hollow Purple BUILD 8 (K = 36 / 10.5 = 3.4) scaled FireCore to 11-18 studs at Br 4. The hit stayed white for 6
    frames.
  - The fix: FireCore Size 2.2 K -> 3.6 K, Br 2.5, colour white -> hot @0.3 -> the hue's light tint (measured).
  - Rule: at K above about 2, cool every white core to a tint by 0.3 of its life, and count the white frames on film
    (section 3, the flash note).
- **This recipe ends outward.** For a finish that pulls in (a collapse or an erasure), see `craft/cinematics.md`
  section 4.1.
- Durations: for a cinematic use `opts.speed < 1` sparingly; `feel` is off below speed 1 (line 957), so a slowed
  cinematic needs its own camera work. The three-frame flash at speed 0.5 is six frames: re-check it.
- Distances: the use card read-checks at 60 and 120 studs; at 120 the large tier (seal + edge + sun + body) carries it,
  the fine tier is invisible. A 20x effect is seen from hundreds of studs: the fine tier is decoration for close shots.

Quality (`Kit.tierScale = { 0.45, 0.7, 1 }`, VFXKit line 57): every burst count and rate x 0.45 / 0.7 / 1 (min 1);
q1 also drops Tier 2 layers (SealDraw, CoronaGlint, SunFlames1, SunArcs, ChargeLight, FeedSparks, Sparks, SunShards,
TonguesMid, PopSparks, EmberGlints, Motes, Grain, HeatGlow). Live particle peak 611 (q3, 1.04 s) / 196 (q1).
Template: 129 emitters, 22 beams, 2 lights, 156 texture uses. Silhouette, charge and hit survive q1.

---

## 6. Revision history distilled (what raised quality, what failed)

Score path: round 1 BUILD 10 72; BUILD 22 83; BUILD 23 85; BUILD 27 88; BUILD 33 88; BUILD 36 89; BUILD 40 90 (own
sheets) -> re-scored 56 beside Love at Love's cameras; BUILD 44 66 (stills); BUILD 46 68; BUILD 48 76 (film, line-up gate
passed).

| Build | Problem (evidence) | Change | Lesson |
|---|---|---|---|
| 20 (R5) | flat floor charge, generic fire, near-black smoke | airborne sun at 6.5 studs, three beats, converge streaks | the charge must live in the air and grow in steps |
| 20 | corona blown to white at LE 1 Br 3; a pulse ring hung as a pale "ghost crown"; SunCrown a flat sticker in front of everything | 21: corona LE 0.6 Br 1.6 + opaque maroon twin; rings short; crown placed between mass and fireball in Z | big tinted shapes are never additive; every shape needs its place in Z |
| 22 | smoke dense red-brown, ring candy pink | smoke translucent amber-brown; gold ring | smoke is translucent and warm, not a dark blob |
| 24 (R9) | pink everywhere (Love's hue) | all pink removed; each beat a different event | own colour family; beats must differ, not repeat bigger |
| 25 | tail smoke left to ONE side (Cylinder Surface Outward throws clumps along a face) | outward-turned carriers | test a new emitter Shape with a 5-particle burst; use Box/Disc |
| 27 / 33 | shock ring read as a cream plate (radial streaks fill the centre of `shockwave_ring`) | hollow ring texture | a ring texture must be hollow, or it is a plate |
| 28-30 | cloud body at LE 0.2 = dull brown smoke; at LE 0.35-0.45 washed white on light floors and hid behind the corona; a brown smudge partner | body re-made | a lit cloud at near-zero LE goes muddy; at positive LE it washes out |
| 31 (R16) | client's note: "the vfx shouldnt just be copies" | the borrowed cloud became the sun boiling (outward prominences), own crowns | copy the reference's quality and technique, not its idea |
| 33 -> 36 | rings at ~2 R during the charge, hit ~2.5 R, tail ring rolling to several radii: the area lied | everything dense sized by "visible radius = Size x drawn fraction"; edge line on R; tail rises inside R | Size is the HALF-width; measure each texture's drawn fraction |
| 36 | Flash sprite washed over the 1.2 R reader | Flash 20 -> 15 | check readers just inside and outside R |
| 37-40 | loops nearly invisible "thin combs across the beam" | strip re-saved rotated | a Beam draws the image's Y along its length |
| 37-40 | dome a "smooth glass bell"; SurfaceAppearance at partial Transparency = milky glass tube | torn walls that sink | mesh shells read as glass; avoid |
| 41 (R7) | BUILD 40 at Love's cameras: a quarter of Love's screen share, contrast 6-8 vs 2.4-4.3, own textures "coloured-in drawings" | rebuild on 37 place textures, negative-LE bodies | score only beside the reference at its own camera; own-sheet numbers lied by 34 points |
| 42 | charge small, beats alike from 65 studs; needles "thick bars 100 studs long"; seal burns to a white hoop; fire dark orange within 0.4 s | sun 8 -> 11 studs, steps enlarged, shafts into the sky per beat; needles Size 9-15 at Squash 3.5; gold held longer | the count of beats must read at distance and from the side |
| 43 | dark smoke and black rocks covered the fire from +0.5 | smoke more transparent early, 14 -> 11; rocks 22 -> 14, lighter | dark partners behind and thin, never a lid |
| 44 | hit 11 % of the cell vs Love 26 %; far flame tongues = separate outlined blobs | wider pieces | widening pieces does not add mass |
| 45 | fire flipbooks are a quarter of the cell and empty after 6-8 of 16 frames | hit body from full-cell clouds (CARNAGE fireRing / mottled, LOVE cloud) on upright cards; whiteout cut to 3 frames | a body is made of full-cell cloud textures; inspect a texture wall before choosing |
| 45 | twelve gold flame puffs in FRONT made "one flat lemon flame"; the climb left the frame | puffs behind the clouds in amber -> rust; box lower, slower | bright same-colour sprites stacked in front merge into one flat shape |
| 45 | corona ring at Size 13.5 gold = a flat yellow outlined shape | smaller, amber -> rust, behind | |
| 46 | the hit frame was a white splat from the star and the puffs, not the glow; a glow veil behind the bloom could not be seen | star and core cut; veil removed | "a layer nobody can find on a frame is not a layer" |
| 47 | film at 0.25x beside Love: three hit frames = one round white ball, needles standing still, pillar hairline static 0.2 s | 16 torn sheets in random planes, gold lobes, dark shards, needles halved, pillar 0.13 s + TextureSpeed 9 | the flash must change shape every frame; stills hide this |
| 47 | edge rings at ZOffset 3.6 R painted over a character's legs | ZOffset 0.6 | ZOffset moves the depth test: a big ZOffset is a cheat a player sees |
| 47 | "flat yellow shape" at +0.13..+0.3 from a low camera was the Petals (14 same-age gold licks from one point), found by isolating layers on a freeze | two smaller waves, amber, behind (Z 0.5) | before fixing, isolate the layer on a freeze; don't guess |
| 47 | no low haze, no fine grain | HazeVeil, HazeRoll, Grain from Love's numbers x 0.58 | read the reference's own layer numbers, scale by radius |
| 47 | beat 3 could be taken for a small hit | flash enlarged until hit = 3.6x beat 3 white | measure the hit against the last beat |
| 48 | dark backdrop: hit still a white ball (white rims, negative-LE lobes and ink do not read on black) | FlashHalo additive gold rim | check every frame on BOTH backdrops |
| 48 | blades bunched on one side and stood 3 frames (Drag 12, Spread 110) | Drag 7, Spread 180, life 0.06-0.1 | thrown pieces must leave and be gone |
| 48 | DIM / HARD EDGES flags: every body a crisp negative-LE shape | HeatVeil: 3 soft glows IN FRONT (a glow behind could not be seen) | soft light goes in front of the body, at transparency >= 0.45 |

Failed attempts worth knowing: the BUILD 45 Veil (soft glow behind the bloom, invisible at three strengths); the first
prototype hit pieces (a black hole in the centre on frame 1 because the dark shards were born big; and a flash smaller
than beat 3); the first haze (a 6-stud clump); round 4's growing warning ring to 2.5 R; round 3's 70-stud travelling
tail ring (built to win the end of a comparison, dishonest to the use).

Still open in BUILD 48 (lead, 07:17): the hit's outline is still near-round on black (Love's is torn and lop-sided
with a pillar); the mid phase (+0.3) is one dense saturated column where Love is an airy cloud with three sizes of
detail and pieces thrown 30-40 studs; twinkle 39-47 % vs Love 59-67 %; no second shape after the hit (MAINEXP's ring
of fire); the white phase is 3 frames vs Love's ~8 (a decision); the first rendered hit frame is no wider than beat 3.

---

## 7. Anti-patterns seen in this demo's history

| Looked like | Cause | Fix |
|---|---|---|
| "coloured-in drawing", PNG sticker | own texture with baked palette, hard outline, narrow values | white, value-rich reference texture tinted by the emitter |
| flat white ball at the hit | one round glow sprite, long white phase, white puffs | 3 frames of torn sheets in random planes + tinted lobes + dark shards + additive coloured halo; colour from frame 4 |
| still hairline needles / static pillar | long-lived needles, slow beam texture | needles 0.06-0.09 s; beam TextureSpeed 9 and 0.13 s |
| cluster of small pieces instead of a body | quarter-cell fire flipbooks that empty after half their frames | full-cell cloud textures, 2-3 copies, stacked hues in Z |
| one flat lemon flame | many same-colour, same-age bright sprites from one point in front | fewer, two waves, darker, behind the body |
| washed-out corona / body | LE 1 on big tinted shapes | negative LE (-0.5..-1.5), Br 5-7, ink twin behind |
| muddy brown cloud | LE ~0.2 on a lit cloud | negative LE with a gold-to-rust ramp, or don't use a lit cloud |
| a dark lid over the fire | dense dark smoke/rocks early, in front | dark partners behind (Z -1..-2.5), transparent early, fewer |
| a plate on the floor | ring texture with a filled centre | hollow ring sized by its measured line fraction |
| glass bell / milky tube | mesh shell or SurfaceAppearance at partial transparency | particles and beams; torn shapes |
| outlined blobs far out | few large tongues thrown far | thin spray (Squash 1.2, many small) inside, petals overlapping the body |
| ghost crown | a pale ring hanging after its moment | short lives; one event per beat |
| beats that look alike | the same layer bigger each time | each beat adds a NEW kind (shaft, flecks, rocks) and steps the sun with overshoot |
| ring drawn over a character | huge ZOffset to win the draw order | ZOffset near the floor; accept the occlusion |
| a layer nobody can see | glow behind an opaque body | put soft light in front at transparency >= 0.45, or delete |
| symmetric, mechanical | rings and pops at the centre, at even times | three unequal copies at three offsets and times (BloomRing 2/3, POPS) |
| too short a white phase vs reference | decided 3 frames | known trade-off; extend only with shape change every frame |
| a dense column at +0.3 | all mass in one place and size | open gap: add an airy layer with three sizes and thrown mid pieces |

---

## 8. Reusable recipe (Luau skeleton, same kit API as the module)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

Rebuilds the core look: a stepped airborne charge, the dip, a three-frame torn whiteout, the three-hue cloud body with
core and dark partners, the climb, an honest floor ring, and the tail (embers, grain, haze, smoke). Re-colour by the
palette; re-scale with `scaledTemplate`-style rescaling (or change R). Marks: `-- LOOK` = carries the look, keep the
ratio; `-- SAFE` = tune freely.

```lua
local Kit = require(game.ReplicatedStorage.VFXSkill.VFXKit)
local HIT, SNAP, R, CORE_Y, SUN_Y = 1.0, 0.92, 10.5, 9, 11      -- SAFE: R, heights; LOOK: SNAP 80 ms before HIT
local PULSES = { 0.14, 0.40, 0.62 }                              -- SAFE: times; LOOK: three, rising, uneven gaps
local id = function(n) return "rbxassetid://" .. n end
local TX = { glow = id(5076152048), sheets = id(16151520120), blades = id(13751934467), shards = id(15269497616),
	needle = id(1053548563), hardDisc = id(86376385416081), spikeRing = id(16892247104), cloud = id(96591270925023),
	fireRing = id(9841261433), mottled = id(129686026550546), firePuffs = id(138231890129613), crispRing = id(133650067075481),
	starSparks = id(10198439352), speck = id(13712002093), smoke = id(16503748507), veil = id(100250248354578),
	blackBurst = id(14837899287), star4 = id(10598374841) }
-- SAFE to re-hue; LOOK: keep the ladder (white -> hot -> mid -> warm -> dark -> darker -> ink)
local C = { white = "#fff6dc", hot = "#ffe7a3", gold = "#ffc23d", amber = "#ff9a1f", orange = "#ff6a14",
	rust = "#b8481e", deep = "#7a2408", umber = "#3a150a", soot = "#1c100c", ink = "#4a0b16" }
local UP = "FacingCameraWorldUp"
local FLAT = { Orientation = "VelocityPerpendicular", Speed = 0.01, Direction = "Top", Locked = true }
local function E(p, tex, s) s.Texture = tex; return Kit.emitter(p, s) end
local function merge(a, b) local t = table.clone(a); for k, v in pairs(b) do t[k] = v end; return t end
local function steps(k) -- disc radius per beat with overshoot; LOOK: 18 ms snap up to ~1.2x, 37 ms settle
	local b1, b2, b3 = PULSES[1] / SNAP, PULSES[2] / SNAP, PULSES[3] / SNAP
	return { {0,0}, {0.03,1.5*k}, {b1,1.5*k}, {b1+0.02,3.0*k}, {b1+0.06,2.5*k}, {b2,2.5*k}, {b2+0.02,4.3*k},
		{b2+0.06,3.6*k}, {b3,3.6*k}, {b3+0.02,5.6*k}, {b3+0.06,4.8*k}, {0.93,4.8*k}, {1,0.3} }
end

local fx = Kit.root("MY-BLAST", CFrame.identity)
local root = fx.PrimaryPart

-- CHARGE: one locked particle per sun layer, Life = SNAP; body negative LE, core additive, ink twin behind
local sun = Kit.attachment(root, "Sun", CFrame.new(0, SUN_Y, 0))
E(sun, TX.spikeRing, { Name = "CoronaInk", Locked = true, Count = 1, Life = SNAP, Size = steps(2.5 * 1.07), RotSpeed = 40,
	Transparency = { {0,1}, {0.06,0.1}, {0.9,0.1}, {1,0.7} }, Color = C.deep, LE = 0, Brightness = 1, ZOffset = 1.0, Tier = 1 })
E(sun, TX.spikeRing, { Name = "Corona", Locked = true, Count = 1, Life = SNAP, Size = steps(2.5), RotSpeed = 40,          -- LOOK: LE -1
	Transparency = { {0,1}, {0.06,0}, {0.9,0}, {1,0.5} }, Color = { {0,C.orange}, {0.5,C.amber}, {1,C.gold} }, LE = -1, Brightness = 7, ZOffset = 1.2, Tier = 1 })
E(sun, TX.hardDisc, { Name = "SunBody", Locked = true, Count = 1, Life = SNAP, Size = steps(1.12 / 0.59),
	Transparency = { {0,1}, {0.05,0} }, Color = { {0,C.orange}, {1,C.amber} }, LE = -1, Brightness = 6, ZOffset = 1.6, Tier = 1 })
E(sun, TX.hardDisc, { Name = "SunCore", Locked = true, Count = 1, Life = SNAP, Size = steps(0.5 / 0.59),                  -- LOOK: core = half the disc
	Transparency = { {0,1}, {0.05,0} }, Color = { {0,C.hot}, {1,C.white} }, LE = 1, Brightness = 5, ZOffset = 1.8, Tier = 1 })
for i, t0 in ipairs(PULSES) do -- each beat: a star and something NEW (add shafts / flecks / rocks per beat)
	E(sun, TX.star4, { Name = "BeatStar" .. i, Locked = true, Count = 1, Life = 0.13 + 0.02 * i, Size = { {0,4}, {0.2,10+16*i/3}, {1,0} },
		Color = C.hot, LE = 1, Brightness = 7, Delay = t0, ZOffset = 2.4, Tier = 1 })
end
E(sun, TX.blackBurst, { Name = "Pinch", Locked = true, Count = 1, Life = HIT - SNAP, Size = { {0,16}, {1,3} },              -- LOOK: the dip
	Transparency = { {0,0.4}, {1,0} }, Color = "#000000", LE = 0, Brightness = 0, Delay = SNAP, ZOffset = 1.9, Tier = 1 })

-- HIT, BAND 1: three frames that change shape every frame
local c = Kit.attachment(root, "HitCore", CFrame.new(0, CORE_Y, 0))
local function H(tex, s) s.Delay = s.Delay or HIT; return E(c, tex, s) end
H(TX.glow, { Name = "Flash", Count = 1, Life = 0.05, Size = { {0,18}, {1,12} }, Color = { {0,C.white}, {1,C.hot} }, LE = 1, Brightness = 5, ZOffset = 5, Tier = 1 })
H(TX.sheets, { Name = "FlashSheets", Count = 16, Life = { 0.045, 0.06 }, Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, -- LOOK
	Size = { {0,14}, {0.4,25,6}, {1,13} }, Rotation = { 0, 360 }, Color = { {0,C.white}, {1,C.hot} }, LE = 0.6, Brightness = 5, ZOffset = 4.5, Tier = 1 })
H(TX.sheets, { Name = "FlashLobes", Count = 5, Life = { 0.06, 0.09 }, Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180,
	Size = { {0,4}, {0.5,12,3}, {1,8} }, Rotation = { 0, 360 }, Color = { {0,C.gold}, {1,C.amber} }, LE = -0.5, Brightness = 6, ZOffset = 5.6, Tier = 1 })
H(TX.sheets, { Name = "FlashHalo", Count = 8, Life = { 0.05, 0.08 }, Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180,
	Size = { {0,16}, {0.5,31,6}, {1,17} }, Rotation = { 0, 360 }, Color = { {0,C.gold}, {1,C.orange} }, LE = 1, Brightness = 3.5, ZOffset = 4, Tier = 1 })
H(TX.shards, { Name = "FlashInk", Flipbook = "4x4", FlipMode = "Random", Count = 7, Life = { 0.07, 0.11 }, Speed = { 130, 250 }, Drag = 9, Spread = 180,
	Orientation = "VelocityParallel", Size = { {0,1.2}, {0.35,4.4,1}, {1,2.4} }, Color = "#1a0a05", LE = 0, Brightness = 1, ZOffset = 6.5, Tier = 1 }) -- LOOK: born small
H(TX.blades, { Name = "Blades", Count = 14, Life = { 0.06, 0.1 }, Speed = { 150, 260 }, Drag = 7, Spread = 180, Orientation = "VelocityParallel",
	Size = { {0,0}, {0.38,5.2,1}, {1,0} }, Color = { {0,C.white}, {1,C.gold} }, LE = 1, Brightness = 5, ZOffset = 3, Tier = 1 })
H(TX.needle, { Name = "Needles", Count = 14, Life = { 0.06, 0.09 }, Size = { {0,7}, {1,17} }, Squash = 4.2, Rotation = { 0, 360 },
	Transparency = { {0,0}, {0.5,0.3}, {1,1} }, Color = C.hot, LE = 1, Brightness = 5, ZOffset = 4, Tier = 1 })

-- HIT BODY: three full-cell clouds, three hues, three depths, around a small white disc; dark matter behind
local function body(name, tex, n, life, s0, s1, s2, col, le, z)
	H(tex, { Name = name, Orientation = UP, Count = n, Life = life, Speed = { 0, 4 }, Spread = 180, Size = { {0,s0}, {0.12,s1}, {1,s2} },
		Rotation = { 0, 360 }, RotSpeed = { -40, 40 }, Transparency = { {0,0}, {0.5,0.1}, {1,1} }, Color = col, LE = le, Brightness = 6, ZOffset = z, Tier = 1 })
end
body("BodyEmber", TX.mottled, 2, { 0.5, 0.65 }, 9, 12, 13, { {0,C.orange}, {0.4,C.rust}, {1,C.deep} }, -1.5, 0)   -- LOOK: order and LE
body("BodyCloud", TX.cloud, 2, { 0.45, 0.6 }, 7.5, 10.5, 12, { {0,C.amber}, {0.4,C.orange}, {1,C.rust} }, -1, 1.0)
body("BodyGold", TX.fireRing, 3, { 0.4, 0.55 }, 7, 10, 11.5, { {0,C.gold}, {0.5,C.amber}, {1,C.orange} }, -0.75, 1.8)
H(TX.hardDisc, { Name = "HotCore", Count = 1, Life = 0.3, Size = { {0,3.4}, {0.5,2.6}, {1,0.6} }, Color = { {0,C.white}, {1,C.hot} }, LE = 1, Brightness = 5, ZOffset = 2.6, Tier = 1 })
H(TX.shards, { Name = "HitInk", Flipbook = "4x4", FlipMode = "Random", Count = 9, Life = { 0.3, 0.45 }, Speed = { 25, 70 }, Spread = 180, Drag = 6,
	Orientation = "VelocityParallel", Size = { {0,4.2,0.8}, {1,2} }, Transparency = { {0,0.1}, {0.7,0.2}, {1,1} }, Color = "#241008", LE = 0, Brightness = 1, ZOffset = 1.6, Tier = 1 })
H(TX.mottled, { Name = "DarkEmber", Orientation = UP, Count = 2, Life = { 0.6, 0.85 }, Speed = { 2, 8 }, Spread = 60, Size = { {0,9}, {0.3,13}, {1,14.5} },
	Rotation = { 0, 360 }, Transparency = { {0,0.3}, {0.4,0.15}, {1,1} }, Color = { {0,C.deep}, {1,C.soot} }, LE = 0, Brightness = 1, ZOffset = -1, Tier = 1 })
H(TX.glow, { Name = "HeatVeil", Count = 3, Life = { 0.6, 1.0 }, Speed = { 2, 6 }, Spread = 30, Size = { {0,4}, {0.1,8}, {0.3,11}, {1,14} },          -- LOOK: soft light IN FRONT
	Transparency = { {0,1}, {0.07,0.6}, {0.2,0.45}, {0.5,0.6}, {0.8,0.9}, {1,1} }, Color = { {0,C.gold}, {0.4,C.amber}, {1,C.rust} }, LE = 1, Brightness = 2,
	Delay = HIT + 0.03, ZOffset = 3, Tier = 1 })

-- THE CLIMB: same clouds from a box, drag 3 (ease-out); dark smoke behind
local rise = Kit.carrier(fx, "Rise", CFrame.new(0, 1.1 * R, 0), Vector3.new(0.5 * R, 0.9 * R, 0.5 * R))   -- SAFE: box; LOOK: stays ~1.1 R wide
local function H2(tex, s) s.Delay = s.Delay or HIT; return E(rise, tex, s) end
H2(TX.cloud, { Name = "RiseCloud", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP, Count = 5, Life = { 0.55, 0.8 },
	Speed = { 16, 36 }, Drag = 3, Spread = 6, Size = { {0,5.5}, {0.25,8.5}, {1,10} }, Rotation = { 0, 360 }, Transparency = { {0,0}, {0.55,0.1}, {1,1} },
	Color = { {0,C.amber}, {0.4,C.orange}, {1,C.rust} }, LE = -1, Brightness = 6, ZOffset = 1.0, Tier = 1 })
H2(TX.fireRing, { Name = "RiseGold", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP, Count = 5, Life = { 0.5, 0.75 },
	Speed = { 16, 38 }, Drag = 3, Spread = 6, Size = { {0,5}, {0.25,7.5}, {1,9} }, Rotation = { 0, 360 }, Transparency = { {0,0}, {0.55,0.1}, {1,1} },
	Color = { {0,C.gold}, {0.45,C.amber}, {1,C.orange} }, LE = -0.75, Brightness = 6, ZOffset = 1.8, Tier = 1 })
H2(TX.smoke, { Name = "BloomSmoke", Flipbook = "8x8", Shape = "Box", ShapeStyle = "Volume", Direction = "Top", Orientation = UP, Count = 9,
	Life = { 0.9, 1.4 }, Speed = { 20, 46 }, Drag = 3, Spread = 14, Size = { {0,6}, {0.3,10.5}, {1,13} }, Rotation = { 0, 360 },
	Transparency = { {0,0.5}, {0.15,0.1}, {0.6,0.25}, {1,1} }, Color = { {0,"#7a3414"}, {0.3,"#3c1a10"}, {1,C.soot} }, LE = 0, Brightness = 1,
	Delay = HIT + 0.04, ZOffset = -2.5, Tier = 1 })

-- HONEST FLOOR: ring sized by its measured fraction (crispRing extent 0.92), runs out, LANDS on R, holds
local g = Kit.attachment(root, "HitGround", CFrame.new(0, 0.3, 0))
local sf = R / 0.92                                                                                  -- LOOK: measured fraction
E(g, TX.crispRing, merge(FLAT, { Name = "ShockFront", Count = 2, Life = 0.36, Size = { {0,0.3*sf}, {0.3,sf}, {1,sf} }, Rotation = { 0, 360 },
	Transparency = { {0,0}, {0.6,0}, {1,1} }, Color = { {0,C.white}, {0.4,C.hot}, {1,C.gold} }, LE = 1, Brightness = 4, Delay = HIT, ZOffset = 0.6, Tier = 1 })) -- LOOK: Z small

-- TAIL: embers fall back inside R, grain hangs, haze rolls out and stops on R, smoke climbs behind
E(c, TX.starSparks, { Name = "Embers", Flipbook = "4x4", FlipMode = "Random", Count = 110, Life = { 1.1, 2.4 }, Speed = { 22, 60 }, Spread = 30,
	Drag = 3.5, Accel = Vector3.new(0, -33, 0), RotSpeed = { -200, 200 }, Size = { {0,1.4}, {0.2,2.8,0.9}, {1,0.7} },
	Color = { {0,C.hot}, {0.2,C.gold}, {0.6,C.orange}, {1,C.rust} }, LE = -1.5, Brightness = 7, Delay = HIT, ZOffset = 1, Tier = 1 })
E(c, TX.speck, { Name = "Grain", Count = 60, Life = { 1.2, 2.8 }, Speed = { 22, 60 }, Drag = 3.9, Spread = 42, Accel = Vector3.new(0, 6, 0),
	Size = { {0,8}, {0.5,2}, {1,0} }, Color = { {0,C.hot}, {0.5,C.gold}, {1,C.orange} }, LE = -1, Brightness = 25, Delay = HIT, ZOffset = 2, Tier = 2 })
local roll = Kit.attachment(root, "HazeRoll", CFrame.new(0, 1.6, 0))
E(roll, TX.cloud, { Name = "HazeRoll", Count = 11, Life = { 0.7, 1.6 }, Speed = { 15, 23 }, Drag = 3.2, Spread = { 0, 180 }, Direction = "Front",
	Size = { {0,0}, {0.21,4.6}, {0.6,5.2}, {1,5.6} }, Rotation = { 0, 360 }, Transparency = { {0,1}, {0.14,0.4}, {0.4,0.6}, {0.69,0.8}, {1,1} },
	Color = { {0,"#e0763a"}, {0.35,"#7a3a1e"}, {1,C.soot} }, LE = 0.1, Brightness = 1.4, Delay = HIT + 0.02, ZOffset = 0.3, Tier = 1 })
E(c, TX.smoke, { Name = "Smoke", Flipbook = "8x8", Orientation = UP, Count = 11, Life = { 1.4, 2.6 }, Speed = { 30, 80 }, Spread = 18, Drag = 5,
	Accel = Vector3.new(0, 3, 0), Rotation = { 0, 360 }, Size = { {0,3}, {0.3,7.5,1}, {1,11,1.5} }, Transparency = { {0,0.75}, {0.25,0.3}, {0.5,0.4}, {1,1} },
	Color = { {0,"#8a3c16"}, {0.3,"#4a2014"}, {1,C.soot} }, LE = 0, Brightness = 1, Delay = HIT + 0.18, ZOffset = -1, Tier = 1 })

-- PLAY (client): template once, spawn at a ground point, camera feel on the cue
local function play(cf)
	local h = Kit.spawn(fx, cf, { speed = 1, quality = 3 })
	local tl = Kit.timeline()
	tl:at(SNAP, function() Kit.flash({ Brightness = -0.18, Contrast = 0.25, Saturation = -0.4, Tint = "#ffd6c0", In = 0.03, Out = 0.06 }) end)
	tl:at(HIT, function()
		Kit.flash({ Brightness = 0.45, Contrast = -0.05, Saturation = -0.15, Tint = "#fff0d4", In = 0.015, Out = 0.12 })
		task.delay(0.14, function() Kit.flash({ Brightness = 0.1, Contrast = 0.15, Saturation = 0.15, Tint = "#ffe2b0", In = 0.02, Out = 0.3 }) end)
		Kit.shake(0.9, 0.6, 24, 0.012)  -- SAFE: scale magnitude with the radius and the camera distance
		Kit.fovPunch(6, 0.04, 0.45)
	end)
	tl:play()
	return h
end
```

(The full module adds:
the seal, edge line mesh, sun surface flames/arcs, beat shafts/flecks, the feed beams and licks, the dip flecks,
FireCore, Burst rim, InkStamp, pillar beams, crown/cap, petals, off-centre bloom rings, pops, floor fire/swirl/scorch,
spray/sparks/rocks, motes, ash ring, haze veil, heat glow, the fizzle and radius scaling.)

Numbers that carry the look (keep ratios when re-scaling): flash life <= 0.06 s and 16 sheets in random planes; lobes
in FRONT of the white, halo BEHIND; dark shards born at Size 1.2; body hue order gold (front) / orange / rust / soot
(back) on three different full-cell textures; core = a third of the body; body LE -0.75 / -1 / -1.5; body born at 70 %
size; climb Drag 3; smoke ZOffset below every fire layer; ring ZOffset near the floor; Grain Br 25 on a dot texture.
Safe to change: hue (keep the ladder), R, heights, beat times (keep three, rising), counts by +-30 %, rotation speeds.

---

## 9. Self-review questions (answer from a real-time film AND a 0.25x pass, on a dark and a light backdrop, beside a reference cast at a matched size)

1. At 0.25x, do the hit frames change shape on EVERY frame (torn, lop-sided), or is it one round white ball for 2+ frames?
2. Is there colour (gold lobes / a coloured rim) inside the white on the dark backdrop, and a dark piece across it on the light one?
3. Is the white phase gone by about 0.06 s, with a coloured body (not white puffs, not a star) on frame 4?
4. Is the hit at least 3x the last charge beat in near-white area and clearly wider, from its second frame?
5. Does the body have inner structure (three hues at three depths, a white core about a third of its width, dark pieces inside), or is it one flat saturated shape?
6. Does any bright, same-colour group of sprites merge into one flat outlined shape from any camera (low, side, top)? Isolate the layer on a freeze before fixing.
7. Do thrown pieces (needles, blades, shards) leave and disappear within 0.1 s, all round, or do they bunch and stand?
8. Does every beam strip visibly flow, and do needles and pillar lines move instead of standing still?
9. Does each charge beat add something new, readable from 65 studs and from the side, with a snap (overshoot) rather than a tween?
10. Do dark partners show as outlines and depth on a white floor without forming a lid over the fire on a dark one?
11. Is there a mid and a fine tier after the hit (haze at the foot, grain hanging, twinkling glints) so the +0.3 to +1.0 s frames are not one dense column?
12. Does the floor edge sit on R from the readers' own cameras (inside, outside, behind a rig on the ring), and does the ring pass BEHIND a character's legs?
13. Can every layer be found on a frame? Any layer you cannot point to on a board is deleted, not strengthened blindly.
14. At radius 6 and 18 and at quality 1, does the same shape, order and read survive (and are fine pieces still fine, not blobs)?
15. Side by side with the reference in ONE recording at its own camera, is ours the odd one out for quality? If yes, the look is rebuilt, not polished.
