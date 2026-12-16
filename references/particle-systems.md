# Particle systems: property guide with reference distributions

Answers BRIEF section 4 "Particle systems". Numbers marked **census** come from the census of the reference dumps (lab
script `tools/census_vfx.py`, output `analysis/census_vfx.txt`): every ParticleEmitter in the 18 reference roots, 2,262
emitters (plus 395 beams and 31 trails, see `beams-and-trails.md`). Percentiles are p10 / p25 / p50 / p75 / p90. The census
is weighted by duplicates: ICE-BARRAGE is six identical shots (384 emitters), the arzies are a recoloured pair, many LQ
auras repeat one emitter per body part. Per-layer tables: `layers/<KEY>.md`. Evidence paths are relative to the package
root. Tags: **A** authored, **O** observed, **I** inferred. Kit spec keys refer to `Kit.emitter` in `scripts/VFXKit.luau`.
Short names: CHARA = CHARA-SLASH1 / CHARA-SLASH2 / CHARA-COMBO (same layer set), LOVE = LOVE-SKILL, ICESHOT = ICESHOT-1..6;
every other name is the inventory key (`inventory/<KEY>.json`).

## 1. Property by property

### Texture and composition
- 511 distinct emitter textures; 141 of the 146 textures we could measure are greyscale (census of `analysis/texture_metrics.json`):
  colour comes from `Color`, so one texture serves many palettes. Texture design: `texture-design.md`.
- Composition is by stacking layers that share a texture at different sizes, colours and LightEmission (CHARA-SLASH1:
  11 `Downward Impact` layers on one flipbook; LOVE-SKILL: one 12-texture kit on 17 carriers).
- Kit: `Texture = A.T.<name>` (our library) or a reference id string.

### Flipbooks (`Flipbook`, `FlipMode`, `FlipFps`, `FlipRandomStart`)
- Census: no flipbook 45 %, 4x4 41 %, 8x8 13 %, 2x2 2 %. Of the flipbooks 86 % OneShot, 13 % Loop, PingPong and Random
  almost unused. 4x4 framerate median 1 (the default), p90 26.5; 8x8 p75 21, p90 30. StartRandom: 12 % of 4x4, 30 % of 8x8.
- OneShot plays the sheet once over each particle's lifetime (engine behaviour per Roblox documentation; the median
  framerate of 1 on OneShot sheets is consistent with the rate being unused). So a OneShot flipbook's speed is set by
  `Life`: CHARA `Slash` plays 16 frames in 0.15 s (O, `evidence/ref/CHARA-COMBO/s04_L1_flipbook_only_slow_0_25x.jpg`).
  OneShot lifetimes (census): 0.28 / 0.51 / 0.96 / 1.2 / 2.0 s.
- Loop + `FlipFps` + `FlipRandomStart` for anything that must not pulse in sync: VoidStorm lightning 10 fps loop at random
  start flickers at random points every 0.1-0.3 s (O, `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`); LOVE `impat` 4.85 fps
  loop, random start.
- Variant sheet trick: a 2x2 or 4x4 sheet of variants with `FlipMode = "Loop"`, `FlipFps = 1` and
  `FlipRandomStart = true` gives each short-lived particle one fixed variant (`texture-design.md`; slash builder, round
  4).
- A flipbook can carry a phase change by itself: MAINEXP's fireball sheet turns a blob into a jagged ring with no second
  layer (O, `evidence/ref/MAINEXP/b04_close_steady.jpg`).
- A short drawn sequence, one drawing a frame: `FlipMode = "Loop"`, `FlipFps` at the drawing rate (30) and
  `FlipRandomStart = false` play the cells in order from emission (measured on a 2x2 sheet of three drawings, the
  fourth cell empty). Draw every cell at one scale on one ground line, so the particle itself never moves.

### Color (ColorSequence)
- Value drops over the life on most bright layers: CHARA reds #ff4949 -> #d73e3e at t 0.78 -> #671d1d at 1; rings
  #ffffff -> #000000 (A, `layers/CHARA-SLASH1.md`). The tail of an effect is darker than its hit by construction.
- Love's ring keys run brown-black #31230f -> #f6a5e9: born dark, lit at the end of life (A).
- Census: 12 % of emitters start at a near-black key (max channel <= 0.12); 32 % are dark by negative LE or a black first key.
- Hue rotation rules for variants: `cross-reference-studies.md` section 5. Kit: `Color = "#hex"` or `{{t, "#hex"}, ...}`.

### Transparency curves
- Census: 54 % are born invisible and fade in and out (1 -> low -> 1), 22 % constant, 18 % fade out only.
- Three shapes do most of the work (A):

| Shape | Keys | Used for | Proof |
|---|---|---|---|
| Opaque, then a late cut | 0 until 0.66-0.90 of life, then 1 | fast shapes that must stay solid while moving | CHARA SpeedLine (0.797), Downward Impact (0.702), Shards (0.658), Specs (0.902) |
| Symmetric 1 / 0 / 1 | 1 at 0, 0 at 0.5, 1 at 1 | steady loops and auras: overlapping copies sum to constant opacity | ORB Sigil1 (rate 2, life 1), aura bodies |
| Delayed reveal | 1 until 0.59, 0 at 0.69, 1 at 1 | a layer that appears late in its own life | GALACTIC-AURA AuraPart |

- Avoid constant-rate linear fades on hero shapes: the references keep hero shapes opaque and cut them late (I, from the
  above). Kit: `Transparency = {{0, 0}, {0.8, 0}, {1, 1}}`.

### Size curves
- **`Size` is half the drawn width.** A particle of Size S draws a square quad 2 x S studs wide: measured in Play
  from straight above with a full-square texture next to bars of known width, Size 10 covered exactly the 20-stud
  bar and Size 5 the 10-stud bar, in both FacingCamera and VelocityPerpendicular orientation (O, 2026-12-05,
  `evidence/tests/SIZE/size_quad_vs_bars_top.jpg`). So read Size as a **radius**: a ring texture drawn to the edge of
  its image has a radius of S studs; a texture whose shape stops at 70 % of the half-image has a visible radius of
  0.7 x S. To make a sprite reach a gameplay radius R, set `Size = R / f`, where f is the texture's drawn fraction
  (measure f once from the PNG: the outermost pixel above about 25 % alpha for a normal sprite, lower for a very
  bright additive one, whose faint skirt still reads as white). Every Size number in this package and in the census
  is this half-width; where a note gives "studs across" for something seen in a capture, that is the on-screen
  width, not the Size.
- **A target width and height from `Size` and `Squash`** (camera-facing sprite, measured). For q > 0 the drawn
  height is x (1 + q) and the width / (1 + q); for q < 0 the width is x (1 - q) and the height / (1 - q). For a quad
  W wide and H high: when W >= H, m = sqrt(W / H), `Squash` = 1 - m, `Size` = W / (2m); otherwise m = sqrt(H / W),
  `Squash` = m - 1, `Size` = W m / 2. A drawing that must stand on the ground then has its centre raised by H
  times the fraction of the cell its foot sits below the centre (a foot 0.8 down the cell: 0.3 H).
- Census peak size: 0.7 / 1.42 / 3.7 / 11.7 / 23 studs; 31 % of emitters peak above 8 studs. Curve shape: rise then fall
  38 %, constant 33 %, grows 24 %, shrinks 5 %. Keypoints: median 3, p75 12, p90 18 (many curves are hand-shaped).
- Ease-out growth for shocks (CHARA Impact524 0.69 -> 3.37 at t 0.2 -> 7.99; LOVE `s` 3.2 -> 17.7 at 0.2 -> 44.9), a pop for
  flashes (CHARA Star138 0 -> 12.1 -> 0 in 0.05 s), a twinkle for specks (CHARA Specs 0 -> 0.87 -> 0 -> 1.22 -> 0; MAINEXP
  Specs drop to 0 and return), shrinking flash cores (LOVE Flash 29.4 -> 0 over 0.2 s).
- Envelope (`{t, v, env}`) gives per-particle variety without more layers (CHARA Shards +-0.37, LOVE ShockwaveB +-9.37).
- Kit: `Size = Kit.curve(Kit.ease.outCubic, 8, 6)` samples an ease into 8 keys; `Kit.ease.pop` for flashes.

### Lifetime
- Census: 0.31 / 0.55 / 0.88 / 1.28 / 1.95 s; 46 % between 0.5 and 1 s; 6 % at or below 0.2 s (flashes). Max/min ratio
  median 1, p90 4.3: most layers use a fixed life and get variety from envelopes instead.
- Lifetime is the main timing tool: order inside a one-frame cue comes from lifetimes (CHARA flash 0.05 s, body 0.15-0.2 s,
  residue 0.44-1.1 s; LOVE needles < 0.2 s, body 0.5-0.9 s, residue 1-3.84 s).

### Speed, Acceleration, Drag
- Census speed: 51 % below 0.1 studs/s (static sprites placed by their carrier), 17 % 0.1-5, 10 % 5-20, 8 % 20-60, 14 %
  above 60. 20 % have negative speed (they travel against the emission face: the swirl recipe below).
- Near-zero speed is deliberate: it sets the orientation of VelocityParallel / VelocityPerpendicular sprites without moving
  them (CHARA `Slash` 0.0013, aura ground layers 0.0001-0.02).
- Acceleration: 34 % nonzero, almost all upward (33 % Y > 0: rising smoke and specks, Y 2.7 / 4.8 / 8 / 24 / 24); only 1 %
  falls (32 emitters: rocks and petals, Y -91.4 to -5; LOVE Rocks1 -91.4, petals -33).
- Drag: 40 % of emitters, nonzero values 2.6 / 5 / 5.2 / 9.3 / 15. Travel with drag: distance = v0 / Drag x (1 -
  e^(-Drag x life)) (the model used in the chara study: 65 studs/s, drag 3, life 0.27 s gives about 12 studs).
  High speed + high drag = a fast burst that stops and hangs: the residue look (CHARA Specs speed 15-50, drag 6; pixel
  smoke drag 9.2; LOVE `impat` 273-535 studs/s, drag 12.1).

### SpreadAngle
- Census (max of X, Y): 0 deg 25 %, 1-15 deg 23 %, 16-45 deg 15 %, 46-179 deg 6 %, >= 180 deg 31 %. Either aimed (0-15) or
  omnidirectional (180-360): almost nothing in between.
- Aimed streaks keep a cut line: CHARA SpeedLine spread 0; Downward Impact 0-12.5 (A).

### Orientation
- Census: FacingCamera 38 %, VelocityParallel 36 %, VelocityPerpendicular 24 %, FacingCameraWorldUp 2 %.
- VelocityParallel = streaks along the motion; it is the orientation of 667 of the 845 squashed emitters.
- VelocityPerpendicular = a sprite laid flat across the velocity: crescents in a cut plane, ground rings, shockwave rings
  (CHARA `Slash`, Impact524; LOVE ShockwaveB, `w`; aura ground stacks).
- **Which way the picture points (slash demo, round 5; D).**
  - `VelocityPerpendicular`: the sprite's rotation inside its plane comes from the **world**, not from the
    attachment: image X = world Y x velocity. The first rebuild's crescents lay 90 degrees off the blade arc
    (`captures/demos/DEMO-SLASH/d1uc_v1_top_primary_slow_cue1.jpg`), and a test with seven differently tilted
    attachments drew the crescent the same way round each time (builder's report, no sheet). So a shape with a direction (a crescent, an arrow, a torn ring) cannot have its `Rotation` baked into a
    template that is played at different world angles: set `Rotation` (and `RotSpeed` for a sweep) on the clone at
    every spawn from the cut's world frame (`examples/DemoSlash.luau`, `aimCrescents`; fixed in
    `d1ud_v2_top_primary_slow_cue1.jpg`). A ring or a round burst does not care.
  - `VelocityParallel`: image +X lies along the velocity. A texture drawn upright (streak running top to bottom)
    needs `Rotation = 90` (CHARA's streaks carry 90 / -90 for this reason); `Squash` works in image space: a positive value lengthens the
    picture's own vertical axis. So an upright streak at `Rotation = 90` gets longer along the velocity with a
    positive Squash (CHARA's fan: 0.75 to 1.68), and a horizontal strip left unrotated needs a negative one (slash
    round 2, `categories/slashes.md`). Check one particle alone, close, before tuning a fan.
    **How long a squashed streak is** (measured by the slash builder, batch `d1wg`; one measurement, treat as a
    working law): a Squash of s scales the picture's length by (1 + |s|) and its width by 1 / (1 + |s|), and `Size`
    is the half-width, so the half-length along the velocity is `Size x (1 + |Squash|)`. A streak's far tip ends at
    birth offset + travel + that half-length; travel with Drag d over lifetime t at speed v is
    `v / (d ln 2) x (1 - 2^(-d t))`. Use it whenever a line must end at a gameplay distance
    (`examples/DemoSlash.md` 13.3, the `vReach` helper).

### Rotation and RotSpeed
- Census: 49 % randomise Rotation (48 % over the full circle); 24 % spin (|RotSpeed| 8 / 28 / 86 / 176 / 360 deg/s).
- Fixed rotation aligns a texture with its velocity (CHARA streaks 90 / -90); random rotation hides repetition (smoke,
  specs, rings). Spin speeds far above 360 deg/s appear on specks (CHARA Specs -1000..1000 rotation, MAINEXP Specs +-600).

### LightEmission, LightInfluence, Brightness
- Census LightEmission: <= -2: 8 %, -2..<0: 16 %, 0: 27 %, 0..<1: 10 %, 1: 34 %, > 1: 6 %. Common values 1, 0, -1, 1.11,
  -0.5, 0.5, -3, -5.
- Measured chart (O, `evidence/ref/BLEND/s14_sky_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg`, columns LE
  -5 / -2 / -1 / 0 / 0.5 / 1 / 2, rows Brightness 0.3 / 1 / 5 / 30, on sky): LE -5 at Br 0.3 is a black dot; at Br 30 an
  orange core inside a dark rim. LE >= 0.5 at Br 5-30 washes to white on the bright sky. Negative LE = dark rim + saturated
  core that holds on bright backgrounds. Other backdrops: `s14_dark_card_*`, `s14_grey_card_*`, `s14_white_card_*`.
- LightInfluence: 96 % at 0 (unlit, colour exactly as authored); 3 % at 1 (lit shells: ICESHOT, GALACTIC-AURA MiddleBlackhole).
- Brightness: 1 / 2.5 / 10 / 23 / 60; 10 % above 50. Negative-LE emitters still use Br 2.5 / 5 / 10 / 25 / 50: the
  brightness sets how saturated the core is while LE keeps the rim dark.
- Sparkle sheets go very bright on thin textures (LOVE / VOIDSTORM dust Br 95-128); big sprites stay at Br 2-15.
- Hue under high Brightness: only pure primaries keep their hue (trail finding, TRAIL-8 #ff0000); otherwise it clips to white.
- **Headline rule: a body that must stay a colour is built at negative LightEmission** (slash demo, round 5; D).
  Additive layers that overlap add up to white however saturated each one is; a layer at LightEmission -0.5 to
  -1.75 with a saturated tint and Brightness 4 to 7 stays its colour when five of them stack. This is how the
  references build their bodies (24 % of all emitters in the pack sit below 0; CHARA's fan is at -1.75, its speed
  lines at -0.5). On the slash, moving every body layer from additive to this range took the white-hot share of the
  hit cells from 7.5 / 9.4 / 4.8 / 3.7 % to 1.9 / 0.6 / 2.1 / 2.3 % and made the target visible through the hit by
  +0.06 s (`captures/demos/DEMO-SLASH/d1ue_board_close18_cut2_vs_CHARA2.jpg` to `d1uf_board_close18_cut2_vs_CHARA2.jpg`;
  still boards, CHARA's own cells measure 0.00 %). Keep additive (LightEmission 1) for thin cores, glints, sparks
  and a flash of two or three frames. Read this rule together with the Brightness table below (it is for additive
  layers) and with the three cautions that follow (film each negative layer alone; do not stack more than two or
  three copies; no texture without transparency).
- `Brightness` on light-coloured own textures at `LightEmission = 0` (slash builder, rounds 3 and 4): 1.6 clipped
  lilac to white; 1.1 to 1.15 held it. Values between were not tested, so the threshold is "somewhere above 1.15".
  The round-3 report of clipping above about 1.1 named no sheet and was not isolated. This is about a pale colour
  baked into the texture; it is not a limit for a white catalogue texture tinted with a saturated colour at negative
  LightEmission, which holds its hue at Brightness 4 to 7 (rule above).
- **Caution, negative LightEmission (one case, round 2).** Dark flame sprites given `LightEmission = -5` (the value the
  references use for their dark partners) rendered as opaque magenta paper in the explosion builder's test. The
  references' own -5 layers render dark in the audit captures, so the cause is the combination (texture colour, tint),
  not the value alone, and it was not isolated. Film every negative-LightEmission layer alone on the light backdrop
  before keeping it; `LightEmission = 0` with a dark tint is the safe dark partner.
- `toon_smoke_4x4` at `LightEmission = 0` reads pale blue against a bright sky; `void_smoke_8x8` stays dark violet.
- **Negative LightEmission stacks to black (aura rebuild).** A see-through dark floor disc at negative LightEmission
  turned into an opaque black blot because rate x lifetime kept seven copies alive on the same spot. Keep two or
  three copies alive and set the depth of the colour with `Brightness`, not with more copies.
- **Negative LightEmission in green (aura rebuild).** At -4 a green layer left a dark teal fringe round the flame on
  a blue sky; at about -1.5 it was clean. Additive green also drifts toward aqua on a bright sky: authored at hue
  about 153 it read teal everywhere; moved to 140 to 146 it is emerald on a dark backdrop and still leans mint on a
  bright sky. Author greener than the target and check on both backdrops.
- **A texture without transparency is additive only.** 18 catalogue textures have an opaque dark background
  (`reference-textures.md`, "Textures without transparency"). At `LightEmission = 1` black adds nothing and they look
  right; at anything lower each particle is a black square. The place uses every one of them at 1.
- **A saturated glow over a light grey floor needs a low LightEmission.** An additive (LE 1) green glow in a caster's
  hand filmed as a pale white wisp over the grey floor; at LE about 0.3 it read as a saturated green ball, and a mint
  blade stopped burning white at the same value. The cream-gold row of `craft/anti-patterns.md` is the same cause.
- **An additive layer born on a white frame does not show.** Rays fired on a full-screen white frame vanished into it;
  alpha-blended (LE 0) in the hue, they read against the white and the haze after it.

#### Brightness and sprite area
A reference Brightness belongs to the reference's sprite size. Measured over all 2,262 ParticleEmitters in the pack
(`assets/brightness_vs_size.json`; additive = LightEmission >= 0.5; peak size = highest Size keypoint, which is the
sprite's half-width in studs):

| Peak size (studs) | Emitters | Brightness, all (q25 / median / q75) | Additive only: median (q75) |
|---|---|---|---|
| under 1 | 359 | 1 / 9.7 / 25 | 7.4 (10) |
| 1 to 3 | 655 | 10 / 15 / 25 | 15 (33) |
| 3 to 6 | 364 | 3 / 6 / 17 | 15 (35) |
| 6 to 12 | 332 | 1.3 / 5.5 / 20 | 10 (45) |
| 12 to 25 | 353 | 2.3 / 5 / 15 | 5 (15) |
| 25 and up | 199 | 1 / 3 / 10 | 3 (9) |

- **Rule:** the typical additive Brightness falls by about a third for each doubling of size above 6 studs: about
  15 up to 6 studs, 10 at 6 to 12, 5 at 12 to 25, 3 above. When a layer is two or more bins larger than the reference
  layer it started from, start at that bin's median, not at the reference's number, and raise it while watching a
  frame on the review stage (Bloom threshold 2).
- **Why it matters (Haymaker test, 2026-12-05):** Brightness 4 to 10 copied from slash recipes onto 10 to 24 stud
  release sprites turned the whole release into a white cloud for two revision rounds. The fix was fewer, smaller,
  dimmer sprites and, for a filled shape, LightEmission 0 with Brightness 1.
- The spread is wide on purpose: very bright large sprites exist (LOVE `g`, 24 studs at Brightness 70; LOVE
  `Lightning1`, 18 studs at 50). Those seen were thin line or flash textures with short lives. A split by how much of
  the texture is lit was tried (708 emitters with pixel metrics) and had too few samples per cell to state a rule;
  treat "thin textures take more Brightness than filled ones" as an observation from single layers, not a measured law.
- Overlap multiplies it: Rate x Lifetime sprites of that size sit on top of each other. A large additive layer at a
  high rate needs a lower Brightness than the table, or a Transparency floor above 0.

### ZOffset
- Census: < -1: 5 %, -1..<0: 16 %, 0: 23 %, 0..1: 18 %, 1..3: 11 %, > 3: 27 %; nonzero -1 / -0.5 / 1 / 4 / 9.
- Two uses (A/I): tiny steps (0.001-0.002) sort coplanar layers (ORB sigil stack, MONARCH-FLAMES and MONARCH-DAGGER floor 0.001 steps); large values
  (2-14) push layers toward the camera so they draw over the rig and floor (LOVE VFX2 7-14, ring 8.5-11, impact 0-7.89).
  Dark bodies go behind (ORB halo -0.001 to -0.02, LOVE glows -4, AQUA-PART -2 / -3).
- Side effect (O): a positive ZOffset also beats the depth test, so near a floor those sprites draw below the floor line
  (`evidence/ref/ORB/s10_ground_intersection_low_close.jpg`).
- Reported (slash builder, round 3; no sheet named): large particles near the ground are cut by the floor unless their
  `ZOffset` is raised.
- **A sprite near a surface fades** (measured 2026-12-05, 1.1.0 pass 2a, `final_verify.rbxlx`, Play; table in
  `evidence/tests/KIT11/README.md`, "Sprites near a surface"). A camera-facing sprite is drawn weaker where an opaque
  surface lies behind it, closer than about one `Size` along the view: a grey `hard_glow` sprite seen from straight
  above, `Size` 2, core value 0.67 when free: 0.01 at 0.1 studs over the floor, 0.07 at 0.4, 0.35 at 1, 0.56 at 1.5,
  0.67 from 2 studs up. `Size` 4: 0.15 at 1 stud, 0.35 at 2, 0.54 at 3, 0.68 from 4. So full strength needs a gap of
  one `Size`, and half a `Size` gives about half. It is the view that counts, not the height: a board of red
  sprites 0.38 to 8 studs over the floor (core value 0.98 when free) read 0.18 to 0.99 from above and 0.97 to 0.98
  in every cell from the side, where no surface lies close behind them.
  - A sprite that lies flat (`Orientation = "VelocityPerpendicular"`, as the kit's ground rings are built) does
    **not** fade: 0.66 to 0.68 from 0.1 to 4 studs over the floor.
  - `ZOffset` counts as gap: a camera-facing sprite 0.1 studs over the floor reads 0.04 at `ZOffset` 0, 0.22 at 0.5,
    0.41 at 1, 0.67 at 2 and 4 (`Size` 2). That is the measured form of the two notes above.
  - What to do: a ground glow that must be seen from above is a flat sprite or a decal; a camera-facing layer close
    to a floor or wall gets `ZOffset` of about its `Size`, or sits a `Size` away. A test board of sprites needs the
    same gap, or its cells are dim: pass 1's hue board lost its sprite columns this way (sprites of `Size` 1.9 and
    3.8 at 0.38 studs: core value 0.41 and 0.18 against 0.98 free).

### Shape and emission volume
- Census: Box 77 %, Disc 22 %, Sphere 0.5 %; ShapeStyle Volume 99 %; ShapeInOut Outward 97 %; ShapePartial < 1: 19 %.
  EmissionDirection Top 59 %, Left 21 %, Back 11 %.
- The carrier part's size is the emission volume: CHARA SlashPartThree 6 x 1 x 1 makes a 6-stud line source; SlashPartTwo
  1 x 12 x 1 a 12-stud line; LOVE `DebrisNN` 1.72 x 0.52 x 0.86 with `Disc` on the Left face.
- Kit: `Shape`, `ShapeStyle`, `ShapeInOut`, `ShapePartial`, `Direction` (NormalId name).
- **Cylinder, measured** (1.1.0 pass 2b; sheets `evidence/tests/KIT11/cylinder_emitter_front.jpg` and
  `evidence/tests/KIT11/cylinder_emitter_top.jpg`: 18 cases filmed from the front and from above through a long lens,
  part 8 x 3 x 8; table in `evidence/tests/KIT11/README.md`). **The cylinder's axis lies in the emitting face, not
  along `Direction`:** with `Direction` Top, Bottom or Front the axis is the part's X axis; with Right it is the
  part's Z axis; Back gives X and Left gives Z, like their opposite faces (pass 2c, sheets
  `evidence/tests/KIT11/cylinder_emitter_back_left_front.jpg`, `evidence/tests/KIT11/cylinder_emitter_back_left_top.jpg`). Births fill that lying cylinder (an 8 x 3 rectangle seen from the front, a square from
  above, for Top). `ShapeInOut` Outward sends particles **radially away from that axis**, Inward onto it, InAndOut
  both: with `Direction = "Top"` they leave up, down and toward the part's front and back in a wheel round X, and
  nothing travels along X. `ShapeStyle` Surface births on the curved wall; `ShapePartial` is the ratio of the two
  end radii (0 gives a cone with its full circle at the -X end and its point at +X for Top; for Back the cone is
  the other way round, point at -X; for Left the point is at -Z, the part's front), not a rim.
  - This is the cause of the two earlier cases: the explosion's `Cylinder` / `Surface` / `Outward` "clumps along one
    face" (round 3, `captures/demos/DEMO-EXPLOSION/d2sb_shape_test_*`) and the Haymaker test's shards that went
    sideways with `Direction = "Top"` were the wheel seen from one side.
  - **What it is good for: an expanding ring from one emitter.** Turn the part so its X axis points up
    (`CFrame.Angles(0, 0, math.pi / 2)`, size 3 x 8 x 8: X is the height) with `Shape = "Cylinder"`,
    `ShapeStyle = "Surface"`, `ShapeInOut = "Outward"`: births on a circle, velocities outward in the floor plane
    (cells A6 and B6 of the sheets). A Disc cannot do that (below).
  - **What to use for the other jobs:** particles that must leave along `Direction`: Box, or Disc on that face. A
    ring that rises or falls as a ring (rain from a cloud's rim, a rising halo): Disc with `ShapeStyle = "Surface"`
    and `ShapePartial` for the rim, direction by `ShapeInOut`, speed change by `Accel` (the sixth demo's rain:
    Disc, Surface, Inward, acceleration -125).
- **Disc, measured** (1.1.0; sheets `evidence/tests/KIT11/disc_emitter_top.jpg`, `disc_emitter_threequarter.jpg`,
  `disc_emitter_direction_D.jpg`, `disc_emitter_direction_E.jpg`; table in `evidence/tests/KIT11/README.md`).
  Particles are born in the circle inscribed in the face named by `Direction`, flat on that face; `ShapeStyle` Volume
  and Surface look the same. The rim is `ShapePartial`: 1 fills the disc, 0.5 leaves the outer half, 0 leaves the rim
  only. They leave along the face's normal (`ShapeInOut` Outward away from the part, Inward back through it,
  InAndOut both), never outward from the centre: a rim ring rises as a ring of the same radius, and only `Spread`
  widens it. On a side face of a thin slab the disc is squashed to a line. So a Disc gives a ring or a column, not
  an expanding ring: for that turn the carriers (LOVE's `DebrisNN`: Disc on the Left face of tangent-turned parts,
  `references/studies/voidstorm_vs_love.md`) or grow one sprite. In the same film a Cylinder with `Direction = "Top"`
  spread sideways round the part instead of rising (cells E3, E4: the wheel described above), a Box rose (D6).
- A shape that did work for radial ground streaks (aura rebuild, `Spikes` in `examples/DemoAura.luau`): a thin flat
  carrier on the floor with `Shape = "Sphere"`, `ShapeStyle = "Surface"`, `ShapeInOut = "Outward"` and
  `Orientation = "VelocityParallel"` throws the particles outward along the floor in every direction.

### LockedToPart
- Census: 62 % locked. Lock what defines the body (FIREBALL disc, flame blob, band; ORB every layer; aura bodies), leave
  unlocked what should trail (FIREBALL spill, swooshes, spikes; KING-AURA flame dissolve; GALACTIC-AURA orbit star).
- Locked layers also follow a moving carrier with no lag; at 160 studs/s an unlocked spill with rate 20 beads into puffs
  8 studs apart (O, `evidence/ref/FIREBALL/s13_moving_-Z_160_studs_s_side.jpg`).

### TimeScale and VelocityInheritance
- Census: TimeScale != 1 on 15 % (0.6 on 132, 0.5 on 71, 0.85, 0.8, 0.3, 0.15). It slows a layer's whole simulation (life,
  motion, flipbook) without editing curves (I). Our kit uses TimeScale for slow-motion review (`Kit.play` with `speed < 1`).
- VelocityInheritance != 0 on 2 % only: the references build trails from carrier motion and lifetime instead.
- Attributes `TimeScale_Start/End/Duration` (342 nodes) are editor data with unresolved runtime meaning
  (`scripting-and-runtime.md`).

### Burst counts, continuous versus manual emission
- Census cue classes: authored Enabled (loops) 58 %, bursts 28 %, windows (`EmitDuration > 0`) 13 %.
- Burst EmitCount: 1 / 2 / 5 / 10 / 20; 1 particle 15 %, 2-5 50 %, 6-20 25 %, 21-50 10 %, > 50 one emitter. Big shapes
  are 1-2 particles (CHARA `Slash` 1, LOVE Flash 5); counts above 20 are needles, specks and petals (LOVE `w` 30, `spec`
  44-50, `water` 100).
- Windows: EmitDuration 1 / 1 / 1.3 / 1.3 / 1.3 s at Rate 9-32 (LOVE charge, JOYBOY). Loops: Rate 3 / 5 / 10 / 25 / 50.
- EmitDelay present on 46 %; values cluster on cue groups: 0 (620), 1.7 (64, LOVE impact), 0.3 / 0.6 / 1.2 / 1.6 / 1.8 and
  +0.02 (ICE-BARRAGE shots).
- **A loop's first particle comes 1 / Rate seconds after it starts.** A warning ring at Rate 3 shows a third of a
  second late. Any loop layer that must be there on the first frame (a warning, a zone edge, a floor mark) gets an
  intro one-shot of the same texture on the start frame (template rework, `templates/runtime/SequenceEffect.luau`,
  layer `Mark`).
- **An emitter that is off screen holds no particles** and starts from empty when the camera turns to it: see
  `testing/capture-workflow.md`, section 2. In a game this means a long-lived layer (lifetime 2 to 3 s) pops in for
  a player who turns round; keep the read on layers that rebuild within a few tenths of a second.
- **An additive soft glow cannot fill a body.** Soft-glow textures (16879789169, 12386378844) are a small core in a
  big quad; over stacked dark layers they do not show as a fill at any Brightness. A fill is a smoke or cloud
  texture at negative LightEmission with a high Brightness (orb round 2, `categories/energy-orbs.md`).
- **A phase's particles outlive the phase.** `Rate = 0` or `Enabled = false` stops new births, not the particles
  alive: a long-lived smoke or leaf layer of one phase stood on into the next as a dark tree and huge stray shapes.
  Call `Clear()` on the old phase's emitters on the frame the next phase begins.
- **Drawn animation on ones, from burst slots.** For a look that must read hand-drawn (a new picture every frame,
  nothing moving smoothly), give each kind of drawing a slot: an emitter that is not `LockedToPart`, on its own
  attachment, emitting only by `Emit`, with a life longer than one tick. On every tick of a fixed clock at the
  drawing rate (30 Hz: one drawing per two frames of a 60 fps film), `Clear()` every slot; then for each drawing move
  the slot's attachment, set `Size`, `Rotation`, `Squash`, colour and `Brightness`, and `Emit(1)`. An emitted
  particle stays where it was made, so one slot can lay several sprites in one tick; restore the slot's own colour
  after a drawing that changed it. A clock slower than the drawing rate (a redraw every 0.055 s) held each picture
  for 3-4 film frames, and the drawings read as stills popping in and out.

### Emitter positioning and attachment orientation
- Place carriers at the action point, not at the character: CHARA cut 4.4-4.8 studs in front of the root at blade reach;
  LOVE ring radius 8.9-9.7 at the feet; aura ground stacks at y -2.7 to -3 (A).
- Orientation of the carrier sets the emission axis and, with Velocity* orientations, the sprite plane: CHARA `Slash`
  attachment +Y points down so the crescent lies in the cut plane; LOVE carriers yawed to the ring tangent.

### Layering
- Value layering: every bright layer has a dark partner at the same size and ZOffset (section 2).
- Time layering: one cue, lifetime bands (flash / body / residue).
- Space layering: ZOffset for draw order; ground layer + body layer + volume layer (aura ground stack, LOVE ring + VFX2).

## 2. Recipes (each proven by the keys listed)

| Recipe | Settings | Keys |
|---|---|---|
| **Dark partner** | duplicate a bright layer: same texture, size, motion, ZOffset +0..+0.4; Color #000000, Brightness 0-1, LE 0 to -2 | LOVE ShockwaveB / Shockwave2B / SparksB; ARZIE "darker one" twins (Br 1); CHARA #000000 SpeedLine (LE -2) |
| **Ink body (negative LE)** | LE -5 (or -2..-10), Brightness 2-10, deep colour; same size as the shape it carries | CHARA `Slash` (LE -5, Br 2.75); LOVE `s` blobs and petals (LE -5); ORB Dark (LE -10) |
| **Flat sprite in a plane** | Orientation VelocityPerpendicular, Speed about 0.001, carrier rotated so the emission direction is the plane normal | CHARA `Slash` (0.0013), Impact524; aura ground stacks (0.0001-0.02) |
| **Squash streaks** | Orientation VelocityParallel, Squash rising 0.5 -> 2, size shrinking, life 0.1-0.2 s, transparency 0 until 0.8 | CHARA SpeedLine (Squash 0.475 -> 2.11, size 9 -> 3.5); FIREBALL spikes (1.2 -> 3); census: 667 squashed emitters are VelocityParallel |
| **Ring-of-carriers swirl** | N carriers on a circle, each yawed so its emission face is tangent (same way round), Disc shape on that face, Speed about -9 (negative), shared world acceleration | LOVE 17 DebrisNN (radius 9.1); VOIDSTORM (radius 17.5) |
| **Slower variant** | Lifetime x k, flipbook rate / k, Rate / k (k = 2.66 Love -> VoidStorm); lower acceleration and speed by hand | VOIDSTORM vs LOVE; `Kit.retime(root, k)` |
| **OneShot flipbook hero** | 1 particle, OneShot, life = the time the drawing should take (0.15 s slash, 0.5 s fireball, 1.82 s heart) | CHARA `Slash`; MAINEXP A/B/C; LOVE heart |
| **ZOffset layering** | dark body -0.02..-0.001; coplanar steps 0.001; accents +1..+2; front arcs +5..+8 | ORB (hlow -0.02 ... wavering 8.01); GALACTIC-AURA SpecAroundEffect +5 |
| **Burst** | Enabled false, `Count = n`, `Delay = t` | CHARA (all 48), LOVE impact (62 layers) |
| **Window** | Enabled false, `Duration = d` (Rate used while enabled) | LOVE charge (1.3 s), JOYBOY (1 s) |
| **Loop** | Enabled true / `Loop = true` in the kit, rate x life >= 2 per steady image | auras, ORB, VOIDSTORM |
| **Drag residue** | speed 15-50, drag 6-9, life 0.5-1.1 s, slight upward Accel 2-3, born invisible or tiny | CHARA Specs and pixel smoke; LOVE `spec` |
| **Still image from particles** | rate 2-3, life 1-3 s, transparency 1/0/1, speed ~0, locked | ORB Sigil1, Dark |
| **Opaque then cut** | Transparency 0 until 0.7-0.9 of life, 1 at the end | CHARA SpeedLine, Downward Impact, Shards |
| **Twinkle** | size curve with zeros inside the life, high RotSpeed | CHARA Specs, MAINEXP Specs |
| **Dark smoke without black** | white colour, Brightness 0-0.01, LE 0.6-0.7 | MAINEXP Cut Smoke / Low Res smoke |
| **Locked body + unlocked spill** | body layers LockedToPart; spill, swooshes and spikes unlocked, speed ~0; speed / rate <= 3 studs | FIREBALL |
| **Ground stack** | same textures as the body, VelocityPerpendicular, attachment at the feet, big but faint (transparency floor 0.89-0.94) | R6-AURA Floor vs Torso/aura; KING-AURA ground discs to 29 studs; MONARCH-FLAMES underglow |
| **One-texture spray reading as many** | a texture of many small specks, 8-9 stud sprites | LOVE petals `water` |

Kit form of the first rows (spec keys exist in `Kit.emitter`; these are sketches, not tested as written):

```lua
local Kit = require(ReplicatedStorage.VFXSkill.VFXKit)
local A = require(ReplicatedStorage.VFXSkill.VFXAssets)
-- ink crescent laid in the cut plane (attachment +Y = plane normal pointing away from the camera side you want)
Kit.emitter(cutAtt, { Name = "SlashInk", Texture = A.T.slash_crescent_bold_4x4, Flipbook = "4x4", FlipMode = "OneShot",
	Life = 0.15, Size = 7.5, LE = -5, Brightness = 2.75, ZOffset = 1, Orientation = "VelocityPerpendicular",
	Speed = 0.001, Rotation = -100, Color = { { 0, "#ff4343" }, { 0.78, "#d73e3e" }, { 1, "#671d1d" } }, Count = 1, Role = "primary" })
-- squash streak with its black twin
local streak = { Texture = A.T.speedlines_linear_4x4, Flipbook = "4x4", Life = 0.2, Orientation = "VelocityParallel",
	Speed = 0.01, Direction = "Left", Size = { { 0, 9 }, { 1, 3.5 } }, Squash = { { 0, 0.475 }, { 1, 2.1 } },
	Transparency = { { 0, 0 }, { 0.8, 0 }, { 1, 1 } }, Locked = true, Count = 2 }
Kit.emitter(lineAtt, table.clone(streak)).Name = "Streak"
local twin = table.clone(streak); twin.Color = "#000000"; twin.LE = -2; twin.Brightness = 10; twin.ZOffset = 0.4; twin.Count = 1
Kit.emitter(lineAtt, twin).Name = "StreakInk"
```

## 3. Relationships to reason with

| Relationship | Rule | Source |
|---|---|---|
| Rate x Lifetime | steady population; keep it when changing tempo; >= 2 for a steady image | VOIDSTORM vs LOVE, ORB |
| Speed x Lifetime (with Drag) | travel distance; streak and residue reach | CHARA thrust 12 studs |
| Carrier speed / Rate | spacing of unlocked spawns; keep <= 2-3 studs | FIREBALL beading at 8 studs |
| Size^2 x count | overdraw proxy (`Kit.estimate().screenArea`) | `performance.md` |
| LE x Brightness | rim darkness vs core saturation | BLEND chart |
| Squash x VelocityParallel | stretch along motion; a negative `Squash` keeps a horizontal strip texture lying along the cut (confirmed on film, `captures/demos/DEMO-SLASH/d1rg_close_slow_cue2_0_25x.jpg`); a negative `Squash` also works on a single star particle: it flattens the star so its spikes lie along the cut (confirmed on film, `captures/demos/DEMO-SLASH/d1sd_iso_StarRend_StarRend2_slow_cue2_0_25x.jpg`) | CHARA SpeedLine |
| Lifetime bands x one cue | sequence without delays | CHARA, LOVE |
| Colour value over life x Lifetime | the effect darkens as it ends | CHARA colour ramps |

Not established from the references: per-property cost on mobile (no device test was run), and whether `FlipbookFramerate`
has any effect on OneShot sheets in the current engine (settle with two otherwise identical OneShot emitters at 1 and
30 fps filmed at 0.25x).

Related: `modelchara-analysis.md`, `love-analysis.md`, `cross-reference-studies.md`, `texture-design.md`,
`beams-and-trails.md`, `performance.md`, `artistic-direction.md`.
