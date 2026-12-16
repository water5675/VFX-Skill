# Beams and trails: reference construction and rules

Answers BRIEF section 4 "Beams and trails". Numbers marked **census** come from the census of the reference dumps (lab
scripts `tools/census_vfx.py` and `tools/census_beams.py`): 395 Beams and 31 Trails across the 18 reference roots. Per-node
rows: `layers/<KEY>.md` (Beams and Trails tables). Evidence paths are relative to the package root. Tags: **A** authored,
**O** observed, **I** inferred.

## 1. Where beams and trails appear

| Root / key | Beams | Trails | Role |
|---|---|---|---|
| GALACTIC-AURA | 160 | 4 | beams on the body; the most beams of any root (`layers/GALACTIC-AURA.md`) |
| LQ (Lowerish auras: ATOMIC, AETHER, KURAMA, SUSANOOARMS, SAFE ...) | 115 | 0 | arcs, ribbons, arms |
| AQUA-AURA | 80 | 0 | water skin over the body |
| R6-AURA | 32 | 0 | steam columns |
| VOIDSTORM | 6 | 0 | curved storm bands |
| ORB | 2 | 0 | ray and energy wall |
| Trail Pack TRAIL-1..9 | 0 | 26 | the trail itself plus particle riders |
| FIREBALL | 0 | 1 | smoke wake |

None in CHARA (the slash, `modelchara-analysis.md`), LOVE-SKILL, MAINEXP, ICE-BARRAGE, ARZIE-PURPLE / -BLUE, CARNAGE, JOYBOY, KING-AURA. The
melee and blast references use no beams and no trails at all (A): their motion is sprites.

## 1a. Which way the texture lies (measured)

A Beam and a Trail draw the image's **X axis across the width** and its **Y axis along the length** (O, lead rig
2026-12-05: one lightning image on a particle, on two Beams and on a Trail,
`evidence/tests/AXIS/axis_particle_beam_trail_top.jpg`).

| | Image top (v = 0) | Image bottom (v = 1) | Image left to right |
|---|---|---|---|
| Beam | at Attachment0 | at Attachment1 | across the width |
| Trail | at the head (the two attachments, the newest part) | at the tail (the oldest part) | from Attachment0 to Attachment1 |

- `TextureSpeed` moves the image along the length, so a strip has to flow and tile along **Y** to work on a Beam or a Trail.
- A strip that flows along X draws sideways: streaks turn into a comb across the width and a lightning bolt into a short
  zig-zag band (`evidence/tests/AXIS/axis_x_files_left_v_twins_right_top.jpg`, left column against right column).
  Nothing errors and the beam still glows, so only a close look shows it. Our first five demo rounds shipped that way
  (`lessons-learned.md` L58).
- The library keeps both orientations. `<name>` flows along X: use it on mesh surfaces and decals that scroll along U
  (`Kit.surface`, `Kit.decal` with `Scroll = { x, 0 }`). `<name>_v` is the same picture transposed (256 x 1024): use it on
  Beams and Trails. `Kit.beam` and `Kit.trail` warn once in Studio when they are given the X file.
- A tapered image (`trail_tapered_toon_v`) has its round head at the top. On a Trail the head follows the weapon. On a
  Beam the head sits at Attachment0; swap the attachments to turn it round.
- A one-sided image (`flame_strip_v`: flames stand on the image's right edge) picks its side from the attachment order
  and from which face you look at; if the flames point the wrong way, swap the attachments.
- Your own strip: author it 256 x 1024 flowing down the image, or author it wide and transpose it in the recipe (the
  `STRIPS_V` list in `scripts/texgen/build_library.py` does this for the library).
- **A beam as an upright sheet** (a curtain, a wall of light; Ninefold nf8, 2026-12-09, measured with solid
  red / green test beams): with `FaceCamera` off the width runs along the attachments' **Y axis**, whatever their X
  points at; `CurveSize0` / `CurveSize1` bend the beam along each attachment's **X axis**. With Y pointing up, the
  image's left edge (x = 0) drew at the **top**; to put an edge painted at x = 0 (a hem) at the bottom, point the
  attachments' Y down (`CFrame.fromMatrix(p, xDir, Vector3.new(0, -1, 0))`). A sheet seen edge-on vanishes: put both
  attachments on one carrier that turns to face the camera each frame, smoothed, and let the curves give it depth.

## 2. Beam census

| Property | Distribution | Reading |
|---|---|---|
| Enabled | 395 / 395 | beams are loop layers; on/off is the parent's job |
| Curvature | curved 17 %; max |curve| p 3 / 3.58 / 5 / 5 / 7 | most beams are straight strips across attachments |
| Segments | 10 on 370; 50 on 10; 100 on 7; 150 on 4; 40 and 110 on 2 each | raise only on curved beams (VOIDSTORM 110-150, KURAMA 100) |
| TextureMode | Stretch 98 %, Wrap 6 (all VOIDSTORM), Static 2 | one copy across the beam is the norm |
| TextureLength | 0.1 / 0.2 / 1 / 1 / 1 | small values on Wrap tile the texture densely |
| TextureSpeed | mostly default 1; |speed| 0.25 / 0.8 / 1 / 1 / 1; 13 negative | slow scroll; negative reverses flow |
| Width (max of Width0, Width1) | 0.05 / 0.2 / 1.3 / 4 / 6.22 studs; tapered 28 % | thin edges and wide sheets, tapers on arcs |
| FaceCamera | 44 % | camera-facing for ribbons in air; off for skins and walls laid on a surface |
| LightEmission | >= 1 on 82 %, 0 on 18 %, none negative | beams are always additive or plain, never ink. `Beam.LightEmission` and `Trail.LightEmission` clamp to 0..1 (measured: set to -1 they read back 0, set to 2 they read back 1; a ParticleEmitter keeps -1.5), so a column or ribbon that must hold its hue on a pale floor uses LE 0 with a low Brightness (1.5 to 3) and gets its body from a negative-LE particle layer inside it |
| Brightness | 1 / 4 / 5 / 7 / 20 | |
| ZOffset nonzero | 42 % | |
| Transparency | faded at both ends 83 % | hides the hard beam ends |
| Attachment distance | 2 / 2.23 / 5 / 6.95 / 11.15 studs (146 resolved pairs) | short spans; long shapes are chains |

## 3. Reference beam constructions

| Construction | Settings (A) | Key | Evidence |
|---|---|---|---|
| Curved storm band | textures 101987908821349 / 121243243146587; Width 21.5 -> 30.5; Curve0 3.58, Curve1 -3.58 (S-bend); 110-150 segments; Wrap, TextureLength 600; TextureSpeed 0.1-0.15; not FaceCamera; LE 1, Br 1-2; transparency 0:1 0.15:0 0.9:0 0.91:1 | VOIDSTORM | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`, `r14_side_bg_dark_steady.jpg` |
| Ray | 125680257066785; Br 100; Width 1.16 -> 5.78; TextureLength 0.2; speed 0.1; FaceCamera | ORB `Beam` | `evidence/ref/ORB/s08_layer_beams_only.jpg` |
| Energy wall | 1078637959; Br 10; Width 0 -> 5.78 (spike taper); speed 0.4 | ORB `EnergyWall` | same sheet |
| Steam column | 107728113301604; Width 1.14; TextureLength 0.25 / 0.1; speed 0.25 / 0.1 (two speeds); Br 20; #5555ff | R6-AURA | `evidence/ref/R6-AURA/b13_close_steady.jpg` |
| Water skin | ripple 18824145778, Width 3.4 torso / 1.5 limbs, speed 0.5, not FaceCamera; greyscaled 1246346065 Width 5.5, speed 1, Br 0.1; edges 16892512753 Width 0.05, FaceCamera, Br 5 (40 edges = a wireframe outline) | AQUA-AURA | `evidence/ref/AQUA-AURA/b14_close_steady.jpg` |
| Curved arcs | 18925205019; Curve0 -5, Curve1 1; Width 1.33 -> 3.98 and 2.07 -> 6.22; TextureLength 0.625; speed 0.8; LE 1, Br 5; #8741ff | LQ-ATOMIC Beam17-30 | `evidence/ref/LQ-ATOMIC/b28_close_steady.jpg` |
| Fast thin ribbons | 1803393098; Width 0.6 -> 0.5; FaceCamera; speed 3-9; #ffcf6e | LQ-AETHER Beam5-8 | `evidence/ref/LQ-AETHER/b29_close_steady.jpg` |
| Tapered tails | 18952237905 (thin wiggly line pair); 100 segments; curves such as 2.87 / -3.69; Width 3.3-6.1 -> 0; FaceCamera | LQ-KURAMA (6 beams) | `evidence/ref/LQ-KURAMA/b30_wide_steady.jpg` |
| Arms | 137185023437881 Static; curve +-2.4; 40 segments; Width 12; speed +-3 | LQ-SUSANOOARMS | `evidence/ref/LQ-SUSANOOARMS/b25_wide_steady.jpg` |

Rules drawn from these (I):

1. **Two scroll speeds = depth.** R6-AURA steam (0.25 and 0.1) and AQUA-AURA water (0.5 and 1) layer the same idea twice at
   different speeds; one speed reads as a conveyor belt.
2. **Taper to zero** (Width1 0) for anything that should end in a point: ORB wall, KURAMA tails.
3. **Fade both ends** in Transparency (83 % of beams). The beam cap is a hard straight edge otherwise.
4. **Curves need segments**: at 10 segments a curve of 3-5 shows corners; VOIDSTORM uses 110-150, KURAMA 100.
5. **Skin, don't fill**: beams laid flat on body faces (not FaceCamera) give an exact, cheap silhouette with zero particles
   (AQUA-AURA, R6-AURA). Hairline FaceCamera beams on edges (Width 0.05) outline it.
6. **Very high Brightness only on thin rays** (ORB Br 100 on a 0.2 TextureLength ray); wide sheets stay at Br 1-5.
7. **Taper an ink band by width, not by transparency** (slash demo, round 3). Two beams whose width runs to zero keep the
   ink dense to the tip; a transparency fade turns the tip into haze. Shown in
   `captures/demos/DEMO-SLASH/d1sg_close_slow_cue2.jpg`. Confirmed on film in that demo only; rule 3 above is the
   reference census for light beams.
8. **Dark beams: near-opaque with a rim.** A thin, half-transparent dark beam over a bright sky reads as pale blue-grey
   haze, not ink (`d1sb_iso_BandInk_slow_cue2_0_25x.jpg`, same folder). A near-opaque ink band with a violet rim fixed it
   (`d1sg_close_slow_cue2.jpg`). Confirmed on film.

## 4. Lightning, energy ribbons, overlapping layers

- **Lightning** in the references is mostly particles, not beams: VOIDSTORM lightning is a 10 fps looping flipbook with
  random start (`evidence/ref/VOIDSTORM/r13_close_steady.jpg`); the one beam lightning-like element is LQ-KURAMA's wiggly
  line pair on curved beams. Rule: use a flipbook sprite for strikes that live under 0.3 s; use a beam with
  `lightning_strip`, high TextureSpeed and per-frame re-randomised CurveSize only for a sustained arc between two fixed
  points (proposal, untested).
- **Energy ribbons**: curved, tapered, FaceCamera beams with a slow scroll (LQ-ATOMIC, LQ-AETHER). Animate the attachment
  positions or curves, not only the texture, or the ribbon looks painted on (I; the references hold attachments still and
  rely on scroll).
- **Overlap**: VOIDSTORM stacks 6 bands at the same place with two textures; R6-AURA and AQUA-AURA stack two textures per face. Give
  each overlapping layer a different speed, width or curve sign so they never align.
- **Stacked FaceCamera beams keep their order on one straight run and lose it on a path with corners** (outline
  behind body behind core; measured 2026-12-05, 1.1.0 pass 2a, `final_verify.rbxlx`, Play; untextured beams, dark
  outline 2.0 wide, orange body 1.2, white core 0.4, in front of a green wall; widths below are studs of core or body
  covered, read on a line across the beam). Pass 1 wrote, from the trial's account alone, that the order of beams is
  not controllable at all; the measurement narrows that.
  - **One pair of points** (`evidence/tests/KIT11/beam_order_single_stack.jpg`): the three beams drew outline, body,
    core in that order from 60, 16 and 6 studs, from both sides and off axis, with no change from frame to frame,
    and also when they were created in the reverse order. `LightEmission` 1 on body and core over the dark outline:
    the same. So a straight outlined beam is safe. `ZOffset` steps of 0.1 kept the order and moved the layers by
    0.01 studs or less; steps of 0.5 kept the order but slid the layers about 0.1 studs sideways off axis (the body's
    two bands read 0.51 and 0.30 and the outline's 0.43 and 0.28, against 0.39 to 0.43 for all four without
    `ZOffset`), which the trial saw as layers moving against each other.
    Layers on own attachments 0.1 and 0.2 studs nearer one side are right from that side and wrong from the other
    (only the outline shows): not a fix.
  - **Three segments that share their joint attachments** (`evidence/tests/KIT11/beam_order_stepped_path.jpg`): this
    is the trial's bolt, and it fails. Straight on from 16 studs it is in order. From 6 studs with the camera 3 studs
    to one side the nearer segment's body covers 0.48 studs of the farther segment's core at the joint. From 8 studs
    oblique the nearer segment's outline (0.88) and body (0.87) lie over the core: "the outline came in front", as
    the trial reported. Looking steeply along the bolt from 9 studs, 1.63 studs of core are under body. In one of two
    films of the same build one segment drew its own body over its own core for its whole length at 60 studs, so the
    order inside a stack is not fixed either once several beams share points.
  - **What did not repair the stepped path:** creating all outlines first, then bodies, then cores (same failures);
    `ZOffset` 0 / 0.1 / 0.2 (oblique unchanged: outline 0.88, body 0.89 over the core); body and core at
    `LightEmission` 1 (clean from 6 and 16 studs, still outline 0.40 and body 0.67 over the core when oblique); the
    same with the outline at `ZOffset` -0.3 (0.30 and 0.53) or -1 (no long dark run, body 0.15 to 0.35 oblique and
    1.11 steep, outline 0.12 at one joint); `LightEmission` 0 with `ZOffset` -1 / 0 / 1 (worse: body over core along
    whole segments).
  - **Rule.** Each beam is drawn as a whole, nearer beams over farther ones, so at a corner the nearer segment's
    outline and body go over the farther segment's core whatever the layering inside a segment. Stack beams only
    on one run between two points. A path with corners gets one layer per segment (a single beam has nothing to
    sort against itself; `trail_soft_v` on the same points gave one soft body, last row of the first sheet), a mesh
    ribbon with a decal (`references/mesh-vfx.md`), or sprites, where `ZOffset` is the measured tool
    (`references/particle-systems.md`, "ZOffset"). How the place draws lightning without any of this:
    `categories/lightning.md`, "What the trial showed".
  - **An outline painted into the strip, measured (1.1.0 pass 2c, `final_verify.rbxlx`, Play, 2026-12-05; strips
    `ink_bolt_a/b/c`, `ink_bolt_tip`, `ink_seg`; 15 views at 60, 16 and 6 studs straight on, 8 studs oblique and
    steep along the bolt, place and dark backdrop).** One inked strip on one beam holds its outline on both sides in
    every view (fill 0.59 to 0.64 of the stroke, outline 0.14 to 0.19 on each side, design 0.62 / 0.19): there is
    one draw per stretch, so nothing can change order. Beside the stacked beams:
    `evidence/tests/KIT11/ink_strip_vs_stacked_beams.jpg`; all views: `evidence/tests/KIT11/ink_strip_stepped_path.jpg`.
    **A corner between two such beams still leaves a mark**: with open strip ends a see-through notch on the outside
    of the joint (about 0.45 studs open and 0.66 deep on a 1.38-stud stroke at a 36-degree corner), with fill caps a
    round corner without an outline and a dark tick inside (83-degree corner). No mark when the corners are painted
    inside one strip (`ink_bolt_*`, one beam from end to end) or when strips are chained in a straight line. Needs
    `LightEmission = 0` (additive removes the ink) and `TextureSpeed = 0` (a raw Beam's default is 1 and the strip
    scrolls). Recipe: `categories/lightning.md`, "Flat, inked bolt".
  - **Built on this rule (pass 2b):** the sixth demo's bolt is one strip per stroke with the white core and its
    gold falloff painted in (`bolt_a` to `bolt_d`, 256 x 1024, straight from point to point, so there is no corner
    to sort at), plus a dark and a soft partner that may land in any order. Recipe, numbers and what it did not
    reach: `categories/lightning.md`, "Drawn strike from a host to a point".
  - **A textured beam before its texture is loaded is a solid quad in its `Color`** (measured, pass 2b: 0.18 s on
    first use without `Kit.preload`, `evidence/tests/KIT11/beam_strip_first_use_cold.jpg`; a sprite in the same state
    is not drawn). Short, wide, bright beams show it as a slab; preload before the first cue.

### Two beam constructions from the aura rebuild (measured, `examples/DemoAura.luau`)
- **A beam lying flat on a limb face** (`Vein`): both attachments on the part, built with `CFrame.fromMatrix(pos, X,
  Y, Z)` so that X runs up the limb and Z is the face normal, one at the bottom edge and one at the top, a few
  hundredths of a stud off the surface. `FaceCamera` stays off (the default): the strip then lies in the face like
  paint and scrolls along the limb.
- **A half-circle ribbon from one beam** (`Crescent`): two attachments a diameter apart (at -r and +r), the first
  with its X axis pointing to the side the arc should bulge to and the second with its X axis pointing the opposite
  way, `CurveSize0 = CurveSize1 = 4/3 r` (kit keys `Curve0`, `Curve1`), `Segments = 24`, `FaceCamera = true`. Spin
  the carrier to make it orbit; a glint emitter on the head attachment gives it a leading point.

### Bands round a body, and two-tone strips (measured)
- **A ring round a body sorts in pieces.** A ring mesh sorts as one object, wholly in front of or behind what it
  circles. Build each band from three Beam arcs (a curved wall, its width along the ring's axis): the near arcs draw
  in front of the body and the far ones behind it.
- **A particle's `ZOffset` can lift it over beam walls.** A crown and a glow at `ZOffset` 40 drew over arcs about 25
  studs nearer the camera; at about 3 they lost their base behind them.
- **Bake both tones into the strip.** A light top given only by the Beam's `Color` matched a pale sky and vanished,
  and the dark core filmed as a twisted rope. Paint the dark body and its light top into the strip and keep `Color`
  near white. One broad body per strip: thin streaks with gaps between them filmed as dark wire lines, and edges torn
  into many small bumps read as comb teeth.
- **`Segments = 1` samples `Transparency` only at the two ends.** A fade along the beam needs more segments.
- **A flat band seen from a low camera gets its height on screen only from its tilt.** From a few studs up, bands
  tilted 0.1-0.25 rad were hairlines; 0.45-0.65 rad read as bands. Tilting drops the near side by r sin(tilt), so
  raise the band to keep that side on the floor.

## 5. Trail census

| Property | Distribution | Reading |
|---|---|---|
| Enabled | 31 / 31 | trails are always on; they draw only while the attachments move |
| Lifetime | 1 s on 26; 0.5 s on 3 (FIREBALL); 0.55 s on 2 | long tails for showcase loops |
| WidthScale | tapered 1 -> 0.562 at 0.792 -> 0 on TRAIL-1..4, 7..9; 1 -> 0 on TRAIL-6 and FIREBALL; only TRAIL-5 rises from 0 | 94 % start full width at the head |
| TextureMode | Stretch 100 % | one texture copy along the trail |
| FaceCamera | 29 % (TRAIL-6, FIREBALL) | |
| LightEmission | 0 on 74 %, >= 1 on 26 % | |
| Brightness | 5 / 10 / 20 / 20 / 20 | trails are bright |
| MinLength / MaxLength | about 0.1 / 0 (unlimited) | |

Trail rows (A, `layers/TRAIL-*.md`):

| Key | Trails | Notes | Evidence |
|---|---|---|---|
| TRAIL-1 | 18919601682 x2, Br 15, #4184ff and #ff55ff | pre-coloured texture tinted twice; riders at LE -5 Br 15 | `evidence/ref/TRAIL-1/b20_close_steady.jpg` |
| TRAIL-2 | 18227878318, 18227822694, 18568378162 x3, Br 20, #ff2f2f | five stacked textures, one colour | `evidence/ref/TRAIL-2/b20_close_steady.jpg` |
| TRAIL-3 | 18919601682 x2, Br 20, gradient #ff0000 > #ffb300 @0.39 > #2142ff @0.79 > #aa55ff | rainbow along the length | `evidence/ref/TRAIL-3/b21_close_steady.jpg` |
| TRAIL-5 | 18734793824 #ffffff + 18734775448 #000000, Br 10; WidthScale 0 -> 1 at 0.10-0.15 -> 0.562 -> 0 | white trail with a black twin: the dark partner rule on trails; the only crescent profile | `evidence/ref/TRAIL-5/b22_close_steady.jpg` |
| TRAIL-6 | 4 trails #ee37ff, LE 1, Br 10, FaceCamera; l1 -> l2, r1 -> r2 (no texture), l2 -> r2 (TextureLength 5) | several attachment pairs on one mover make a ribbon plus two edge lines | `evidence/ref/TRAIL-6/b22_close_steady.jpg` |
| TRAIL-7 | 18921149454 x2, #ff1100 and #ff4800 | two close hues for a hot core | `evidence/ref/TRAIL-7/b23_close_steady.jpg` |
| TRAIL-8 | 18919601682, #182fff + #ff0000 | pure primaries keep their hue at Br 20 | `evidence/ref/TRAIL-8/b23_close_steady.jpg` |
| TRAIL-9 | three textures, #d631ff / #761b8d, Br 20; riders Fire1/2 #ffffff > #cb77ff @0.22 > #3d047f; Specs Br 15 | light and dark of one hue stacked | `evidence/ref/TRAIL-9/b24_top_steady.jpg` |
| FIREBALL | `BeamSmoke beam 3`: 12823611043, LE 0, Br 5, life 0.5, WidthScale 1 -> 0, transparency 0:0 0.703:1, FaceCamera, #ff9a41 | smoke wake that dies in 70 % of its life | `evidence/ref/FIREBALL/s12_moving_-Z_40_studs_s_side.jpg` |

Driver (A, `dumps/scripts/`): each Trail Pack demo moves its carrier on a circle with Heartbeat, angle += 3 x dt at
radius 15 studs (45 studs/s). With Lifetime 1 s a trail spans about 45 studs, close to half the circle (I). Faster
movers need shorter lifetimes for the same length: length = speed x Lifetime.

Rules (I):
1. **Stack 2-5 trails on one attachment pair** with different textures or hues (TRAIL-2, TRAIL-9); one trail reads flat.
2. **Add a dark twin** for bright backgrounds (TRAIL-5 black trail under white).
3. **Taper to 0 at the tail**; a held width at 0.792 (0.562) keeps the body readable before the taper.
4. **Ride the trail with particles** (sparks, flares, smoke on the same attachment): every Trail Pack demo does it.
5. **Width comes from the attachment pair's separation**; set it by placing Attachment0 and Attachment1, then shape with
   WidthScale.
6. **Trails draw only while moving**: on a stationary carrier nothing shows (TRAIL-* are always enabled and rely on the
   driver for motion).

## 6. Weapon trails

- No reference has a weapon trail. The ModelChara sword (CHARA-RIG) carries no Trail; the slash is drawn by sprites at the
  cut (`modelchara-analysis.md`). Reach for other weapon types: not established (only one weapon in the pack).
- Proposal from the trail rules: two attachments on the blade (hilt-side and tip, so width = blade length covered), a
  TRAIL-5 style white + black pair, Lifetime 0.1-0.2 s for a fast swing (length = tip speed x Lifetime), WidthScale
  0 -> 1 at 0.1 -> 0 for a crescent profile, enabled only during the swing window. Untested; settle by filming the
  katana prop (`assets/meshes/_sheets/katana_01.jpg`) with and without the trail at 0.25x and at 1x against
  `evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x.jpg`.

## 7. Kit usage (`scripts/VFXKit.luau`)

`Kit.beam(parent, a0, a1, spec)` keys: `Texture`, `TextureMode` (default Wrap), `TextureLength`, `TextureSpeed` (default 0),
`Width` or `Width0` / `Width1`, `Curve0`, `Curve1`, `Segments` (default 10), `Color`, `Transparency`, `LE`, `LI`,
`Brightness`, `FaceCamera`, `ZOffset`, `Enabled`, `Delay`, `Duration`, `WidthIn`, `WidthOut`, `Tier`, `Loop`.
Note the kit defaults differ from the reference norm (Stretch 98 %, speed 1): set `TextureMode` and `TextureSpeed`
explicitly.

`Kit.trail(parent, a0, a1, spec)` keys: `Texture`, `TextureMode` (default Stretch), `TextureLength`, `Life` (default 0.4),
`MinLength` (0.05), `MaxLength`, `Width` (WidthScale), `Color`, `Transparency`, `LE`, `LI`, `Brightness`, `FaceCamera`,
`Enabled`, `Loop`.

Tested (mirrors `testing/KitSelfTest.luau`; checks for window, hard cancel "beam restored", pass in Play):

```lua
Kit.beam(root, a0, a1, { Name = "Pillar", Texture = A.T.energy_strip_v, Width = 1.5, Delay = 0.05, Duration = 0.4,
	WidthIn = 0.05, WidthOut = 0.15, LE = 1, TextureSpeed = 2 })
```

A cue beam (with `Duration`) is enabled for its window and its width eases in over `WidthIn` and out over `WidthOut`;
`Kit.retime` divides `TextureSpeed` and scales the window; `Kit.rescale` scales widths, curves and TextureLength;
trail `Lifetime` is scaled by `Kit.retime`. Film: `evidence/tests/KIT-SELFTEST/k01_wide.jpg`.

Untested sketch (keys exist): a weapon trail pair.

```lua
local function bladeTrail(name, color, ws)
	return Kit.trail(blade, hiltAtt, tipAtt, { Name = name, Texture = A.T.trail_tapered_toon_v, Life = 0.15,
		Width = ws, Color = color, LE = 0, Brightness = 10, Enabled = false })
end
local glow = bladeTrail("Glow", "#ffffff", { { 0, 0 }, { 0.12, 1 }, { 0.8, 0.56 }, { 1, 0 } })
local ink = bladeTrail("Ink", "#000000", { { 0, 0 }, { 0.1, 1 }, { 0.8, 0.56 }, { 1, 0 } })
-- enable both for the swing window from an animation marker (scripting-and-runtime.md)
```

Not established: beam and trail cost per segment or per second of lifetime on mobile (measure with `VFXCapture.stress` on
a phone client); whether `TextureLength` matters under Trail Stretch (per Roblox documentation it does not; TRAIL-6 sets
5 anyway).

Related: `particle-systems.md`, `texture-design.md`, `mesh-vfx.md`, `scripting-and-runtime.md`, `performance.md`,
`../categories/slashes.md`.
