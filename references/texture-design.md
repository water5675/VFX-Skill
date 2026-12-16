# Texture design: what the reference textures are, how ours are built, how to ship new ones

Answers BRIEF section 4 "Texture development and usage". The per-id catalogue with roles, typical values and wall
positions is `reference-textures.md` (another agent's file; read it to pick a reference id). This file is about what makes
a texture work and how to make, check and upload our own. Numbers marked **census** come from the census of the reference
dumps (`analysis/textures.json`, 557 ids) and of the 146 textures we could fetch and measure
(`analysis/texture_metrics.json`, lab script `tools/census_textures.py`). Evidence paths are relative to the package root.

## 0. Choose before you make
**The place's textures come first.** They are what makes the reference effects look professional, the client allows
their use, and 551 of the 555 catalogued ids load in a fresh place (measured through Decal instances, placeId 0;
failing: 14687560696, 15576935481, 17387207972, 117427578305415). Order of choice for every layer:

1. A texture from the catalogue (`reference-textures.md`; contact sheets `evidence/textures/wall_*.jpg`; per-id
   layout and usage numbers in `assets/reference_textures.json`), used as `"rbxassetid://<id>"`. Find it by role:
   open the layer documents of the references nearest to your effect (`references/layers/<KEY>.md`) and take what
   they use for that tier.
2. The package library (`assets/textures/_sheets`) for neutral helpers: soft glows, plain rings, the `_v` strips.
3. A new code-made texture (the rest of this file) only for a shape both lack. It has to hold up beside the place's
   textures in a close pair sheet; if it does not, it is not a hero-layer texture.

Before you use a flipbook taken from a reference, look at **every frame** on a dark ground: a sheet can hold frames
that do not belong to your theme (LOVE-SKILL's glint sheet 18450033579 holds crescents and crossed rings; the sixth
demo dropped it for a plain four-point star), and a bat-wing sheet read as white cotton and bird shapes once it
played (`evidence/demos/DEMO-ULTIMATE/d6d03_f2_zoom.jpg`). And check whether a ring or line texture **carries its own
glow** (a soft skirt round the line): such a texture fills a band at high strength and cannot draw a hairline
(`references/artistic-direction.md` section 3; the measured profiles in section 5 below say which do).

The first aura demo used code-made leaf sheets on every hero layer and was rejected on sight (lessons L60). Our
generator makes clean technical shapes (rings, strips, glows) well and painted organic shapes (flame tongues, smoke,
splashes, swirls) clearly worse than the place's flipbooks.

Portability: these ids belong to other creators. They load today; any of them can be moderated or made private
later. A shipped effect that depends on them should be checked with the load test in
`testing/clean-place-and-performance.md` in the target game, and its handoff lists every id.

## 1. Reference textures by the numbers (census)

| Measure | Value |
|---|---|
| Distinct texture ids | 557 (ParticleEmitter 510, Beam 33, Trail 10, Decal 2) |
| Layout on emitters | single image 281, 4x4 205, 8x8 51, 2x2 17 |
| Uses per id | p10 1 / p25 1 / p50 2 / p75 6 / p90 10; 197 used once; 86 shared across roots |
| Measured sample | 146 ids: 1024 square 103, 512 13, 420 13, 256 6; mode LA 101, RGBA 42; 142 carry alpha |
| Colour | 141 of 146 are near-greyscale (visibility-weighted saturation about 0); mean RGB > 0.7 on 118 |
| Coverage (share of pixels with alpha > 0.08) | 0.01 / 0.026 / 0.064 / 0.148 / 0.303 |
| Soft-edge share (visible pixels with 0.08 < alpha < 0.6) | 0.24 / 0.54 / 0.80 / 0.94 / 1.00; hard (< 0.5) 33, very soft (> 0.85) 61 |
| Elongation (second-moment axis ratio) | 1.02 / 1.15 / 1.82 / 3.26 / 7.4; 46 above 3 (streaks, needles, strips) |

What the numbers say (I):

1. **White + alpha.** The shape lives in alpha; value variation in RGB is shading only. Colour comes from `Color` and
   LightEmission, so one texture serves every palette (the arzie pair recolours one kit, `cross-reference-studies.md`).
   Exceptions are rare and deliberate: TRAIL-8's pre-coloured magenta and cyan strip 18919601682
   (`evidence/textures/wall_03.jpg`).
2. **Mostly empty.** Median coverage 6 %: the drawn shape occupies a small part of the square, so sprites can be large
   (median peak size 3.7 studs, p90 23) and still look light. The empty area is not free: the GPU still blends the
   whole quad, so overdraw follows sprite size, not coverage (`performance.md`).
3. **Soft by default, hard for hero shapes.** 61 of 146 are almost entirely soft gradient; the 33 hard-edged ones are
   crescents, rings, shards and toon shapes. A hard edge reads at distance and under motion blur; a soft one blends
   when overlapped.
4. **Elongated textures are a class of their own** (46 with ratio > 3): needles and streaks for VelocityParallel
   sprites, strips for beams and trails.

## 2. Shape classes the BRIEF asks about

For each class: what the references use (id, key or catalogue row), and the role name in our library
(`assets/textures/manifest.json`, sheets `assets/textures/_sheets/sheet_01.jpg` to `sheet_07.jpg`).

| Class | Reference construction | Our library |
|---|---|---|
| Soft alpha edges | round soft blobs (16879789169, 14 uses; 6673021984) under every glow and smoke | `soft_glow`, `cloud_soft` |
| Hard alpha edges | hard white disc 13387960381 used at LE -5 as an ink core; crisp ring 133650067075481 | `hard_glow`, `orb_core`, toon sets |
| Stylized energy streaks | thin pointed spindle 106048361727685 (42 uses, most used streak); LOVE needle pair 1053548563 (LOVE-SKILL `w`); SpeedLine 4x4 93738574134166 (CHARA-SLASH1, `evidence/textures/wall_03.jpg`) | `needle`, `speedline_strip`, `speedline_4x4`, `speedlines_linear_4x4`, `speedlines_radial_4x4` |
| Hand-drawn impact shapes | beaded ring with four spikes 13463779259 (CHARA Impact524, `evidence/textures/wall_03.jpg`); jagged shard burst 127136593142768 | `impact_burst_4x4`, `spike_ring_4x4`, `impact_flash_toon_4x4` |
| Glowing cores | small bright dot with soft halo 12386378844; bright soft disc 11448304274 (reported off-centre: catalogue note) | `orb_core`, `hard_glow`, `star_flare_4pt` |
| Smoke | single puff 8187308218 at LE -0.5 (34 uses); 4x4 soft blobs 14006773822; photographic cloud 619393574 | `smoke_puff_8x8`, `toon_smoke_4x4`, `void_smoke_8x8` |
| Flame | 4x4 jagged flame sprites 13997926164 and 16867567145, both negative LE | `flame_8x8`, `flame_toon_4x4`, `aura_flame_wisp_4x4`, `flame_strip`, `trail_flame` |
| Lightning | 8x8 squiggle frames 13622252312; LQ-KURAMA beam wiggle pair 18952237905; VOIDSTORM 10 fps lightning loop | `lightning_4x4`, `lightning_strip`, `energy_arc_4x4`, `arc_ring_4x4` |
| Sparks | 8x8 tick grid 14066311352 (61 uses, most used texture); sparse dots 18450596124, 87160246794036 | `sparks_sheet_4x4`, `ember_dots`, `dust_specks`, `glint_4x4` |
| Magic symbols | rune circle 75751709312199; clock-face ring 137684712495086 at LE -4 | `magic_circle_arcane`, `magic_circle_tech`, `magic_circle_sun`, `rune_glyphs_4x4` |
| Radial gradients | soft glows above; no plain gradient found among the labelled ids | `soft_glow`, `light_pillar` |
| Directional gradients | soft vertical teardrop 15268229875; soft cone 14128173698 | `aura_streak_rise`, `holy_ray_strip`, `light_pillar` |
| Noise patterns | mirrored grey noise 5319761683 (beam, `evidence/textures/wall_03.jpg`); VOIDSTORM sparkle noise tile 101987908821349 | `caustic_strip`, `plasma_strip`, `dust_specks` |
| Animated sheets | 4x4 41 % and 8x8 13 % of emitters (`particle-systems.md`) | every `_4x4` and `_8x8` name |
| Distortion-like textures | none found; Roblox particles have no refraction | not established (see below) |
| Dissolve patterns | flipbooks that break up over frames (MAINEXP fireball blob to jagged ring, `evidence/ref/MAINEXP/b04_close_steady.jpg`) | built with `erode` / `erode_soft` in texgen |

Not established: a distortion look. No reference fakes heat haze. Test that would settle a fake: a `caustic_strip` or
`plasma_strip` sprite at LE 0, Brightness 0.3, transparency 0.85, filmed over a textured wall at 0.25x against the same
wall without it; judge whether the shimmer reads as distortion or as dirt.

## 3. How texture, particle properties and geometry interact

- **LightEmission and Brightness set how the same alpha reads.** Chart:
  `evidence/ref/BLEND/s14_sky_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg` (sky), with dark, grey and
  white backdrops beside it. LE -5: the soft edge of a texture turns into a dark rim and the dense centre into a saturated
  core. LE >= 0.5 with Brightness 5-30 washes to white on bright skies. A soft texture at negative LE therefore gives a
  built-in dark outline; a hard texture at negative LE gives a flat dark shape with a thin core (BLEND, I).
- **Soft-edge share decides overlap behaviour.** Soft textures stack into smooth volumes (smoke, auras: rate x life >= 2);
  hard textures stack into visible copies (use 1-2 particles: CHARA `Slash` 1 particle).
- **Elongated textures need an orientation**: VelocityParallel with near-zero speed, or a beam. On FacingCamera they read as
  random scratches. **Needle under VelocityParallel at low speed:** the round-1 claim was not reproduced. In one filmed
  take (`captures/demos/DEMO-SLASH/d1sj_needle_VP_speed_0_0_02_0_3_1_5.jpg`) spikes at speed 0, 0.02 and 0.3 lay along
  the emission axis; none stood upright. One take; the fourth emitter (speed 1.5) was partly hidden. The "stands
  upright" statement is withdrawn; the low-speed behaviour is "lies along the emission axis in the one take filmed".
  An earlier builder (slash demo, round 2) had also seen an upright needle fail once.
- **Negative `Squash` keeps a horizontal strip texture lying along the cut** under VelocityParallel. Confirmed on film
  (`captures/demos/DEMO-SLASH/d1rg_close_slow_cue2_0_25x.jpg`).
- **Three values inside one sprite.** A torn star and torn spikes authored with a white core, a saturated mid and an ink
  edge in the texture itself gave the stacked look of the reference's contact frame with few particles (35 and 48 burst
  particles per cut against the reference's 77). Isolation:
  `captures/demos/DEMO-SLASH/d1sd_iso_StarRend_StarRend2_slow_cue2_0_25x.jpg`; board against the reference:
  `d1sg_board_study11_cut1.jpg`. Confirmed on film.
- **One fixed variant per particle (variant sheet).** A 2x2 or 4x4 sheet of variants with `FlipMode = "Loop"`,
  `FlipFps = 1` and `FlipRandomStart = true` works well for streaks: each particle keeps one variant for its short
  life. Builder's report (slash, round 4); visible in the `captures/demos/DEMO-SLASH/d1te_iso_spray_*` sheets.
- **Flipbook speed follows Lifetime** for OneShot sheets (`particle-systems.md`). Draw the sheet so frame 0 is already
  readable and the last frame nearly gone (texgen `t = i/(n-1)`), because a OneShot particle shows the first frame at birth.
- **Transparency multiplies texture alpha.** A texture with coverage 0.03 at transparency 0.5 nearly disappears; thin
  textures get Brightness instead (LOVE and VOIDSTORM dust at Br 95-128).
- **On meshes** there are two carriers (`mesh-vfx.md` section 3). A Decal ignores the mesh UVs: it projects the picture
  flat through one bounding-box face and the mesh cuts it out, so author a square drawing for the mesh's footprint (a
  ring drawing for a disc). A SurfaceAppearance follows the UVs: author a strip with U along the mesh (around the ring,
  along the arc) and V across it, with the head of a cut at one end of U and the fade at the other; it need not tile
  unless the mesh closes on itself (a ring). Emissive needs a mask, which by default is the texture itself.
- **Beams and Trails**: the image's X axis lies across the width and its Y axis along the length (measured,
  `beams-and-trails.md` section 1a, `evidence/tests/AXIS/axis_particle_beam_trail_top.jpg`). A strip for a Beam or a
  Trail is therefore tall (256 x 1024), flows down the image and must be seamless along **V** when it scrolls or
  wraps. TextureMode Stretch maps one copy over the whole length (98 % of reference beams); Wrap and TextureLength tile
  it (VOIDSTORM only). A wide strip that flows along X belongs on a mesh surface, not on a Beam.

## 4. What makes a good VFX texture (rules)

1. White shape + straight alpha; RGB only for internal shading (hot core, darker underside).
2. Bleed RGB under transparent pixels; never leave black there, or filtering draws dark halos.
3. Keep a fully transparent border: singles and strips reach 0 alpha at their edges (except a strip's tiling axis);
   flipbook cells keep a clear margin so neighbouring frames never bleed.
4. Draw the silhouette first: a recognisable shape at 64 px (the size most sprites reach on screen).
5. Use value inside the alpha: a hard outline with a soft inner falloff reads at both LE 1 and LE -5.
6. Break symmetry: rings with gaps and beads, smoke with lobes, crescents with uneven thickness (reference rings are
   broken: 14850595833, 15269685466, 17323225068).
7. For flipbooks, keep random structure fixed across frames (same seed) and animate only time, so frames read as one
   shape changing, not 16 different shapes.
8. Loops must close (frame n = frame 0); one-shots must fade out by the last frame.
9. Size by use: 1024 for flipbooks, 512-1024 for singles, 256 x 1024 for Beam and Trail strips (flow along Y),
   1024 x 256 for mesh-surface strips (flow along U). The reference sample is 71 % 1024.
10. Verify on the carrier: see every new texture close, alone, on the kind of instance it was made for, next to the
    image file, before it goes into an effect (`lessons-learned.md` L58).

## 5. Our library (81 textures, plus 12 length-wise strip twins)

Built by `scripts/texgen/` (Python, no external art). Roles follow the role table in `scripts/texgen/README.md`, extended
here to all 81 names (the README lists the core members per role):

| Role | Members |
|---|---|
| Melee | `slash_arc`, `slash_sweep_4x4`, `slash_toon_4x4`, `slash_crescent_bold_4x4`, `slash_smear_4x4`, `speedline_strip`, `speedline_4x4`, `speedlines_linear_4x4`, `speedlines_radial_4x4` |
| Hit | `impact_burst_4x4`, `spike_ring_4x4`, `impact_flash_toon_4x4`, `star_flare_4pt`, `star_flare_6pt`, `needle`, `glint_4x4`, `soft_glow`, `hard_glow` |
| Shockwave | `shockwave_ring` (has a filled, hazy centre: at 60 studs and more it reads as a plate, not a ring), `shockwave_rough_4x4`, `ring_expand_4x4` (hollow: use it where the ring must read as a ring from far; explosion demo round 4, `captures/demos/DEMO-EXPLOSION/d2to_iso_d120_shockring.jpg`), `ring_double`, `ground_crack_decal`, `scorch_decal` |
| Smoke | `smoke_puff_8x8`, `toon_smoke_4x4`, `cloud_soft`, `dust_specks`, `explosion_smoke_toon_4x4`, `frost_mist_4x4`, `void_smoke_8x8` |
| Fire | `flame_8x8`, `flame_toon_4x4`, `flame_strip`, `fire_burst_radial_4x4`, `explosion_toon_4x4`, `ember_dots`, `aura_flame_wisp_4x4` |
| Energy | `energy_strip`, `plasma_strip`, `caustic_strip`, `lightning_4x4`, `lightning_strip`, `arc_ring_4x4`, `energy_arc_4x4`, `orb_core`, `orb_shell_8x8`, `orb_plasma_8x8`, `light_pillar`, `ray_fan`, `aura_streak_rise`, `gyro_ring` |
| Debris | `sparks_sheet_4x4`, `shards_4x4`, `rock_chunks_2x2`, `debris_chunks_4x4` |
| Magic | `magic_circle_arcane`, `magic_circle_tech`, `magic_circle_sun`, `rune_glyphs_4x4`, `vortex_swirl`, `portal_disc`, `ground_aura_ring`, `holy_ray_strip`, `heal_plus_glint`, `dark_tendril_4x4`, `feather` |
| Elements | `ice_shard`, `ice_crystal_burst_4x4`, `ice_burst_toon_4x4`, `frost_ring`, `water_splash_4x4`, `droplet`, `bubble`, `wind_wisp_4x4`, `leaf_petal` |
| Trails | `trail_soft`, `trail_streaked`, `trail_flame`, `trail_tapered_toon`, `ice_trail_strip` |

Sizes: flipbooks 1024, singles 512 or 1024, strips 1024 x 256; `light_pillar` 512 x 1024, `aura_streak_rise` 256 x 1024.

**Strip twins.** Twelve strips exist twice: `speedline_strip`, `flame_strip`, `energy_strip`, `plasma_strip`,
`caustic_strip`, `lightning_strip`, `holy_ray_strip`, `ice_trail_strip`, `trail_soft`, `trail_streaked`, `trail_flame`,
`trail_tapered_toon`. The plain name flows along X (1024 x 256): mesh surfaces. `<name>_v` is the same picture
transposed (256 x 1024, `A.info.<name>_v.strip == "v"`): Beams and Trails. `Kit.beam` and `Kit.trail` warn in Studio
when given the plain name. Before and after on film: `evidence/tests/AXIS/axis_x_files_left_v_twins_right_top.jpg`.

In code use `A.T.<name>` (`VFXAssets` errors on a typo); `A.info.<name>` gives `grid`, `loops`, `kind`, `strip`, `w`, `h`,
`use`.

**Storm set (7 textures, 1.1.0 pass 2b; the catalogue then held 100 names).** Made for the sixth demo by
`scripts/texgen/build_storm_set.py` (fixed seeds; the files are byte-identical to the uploaded ones), sheet
`assets/textures/_sheets/sheet_storm_set.jpg`. The drawn fractions below were measured on the PNG files
(alpha above 0.5 unless said; radii as a fraction of the half-width, which is what a `disc_planar` mesh scales by).

| Texture | Size | Use | Measured drawn fraction |
|---|---|---|---|
| `bolt_a` | 256 x 1024, flows along Y | one stroke of a drawn ground strike on a `Beam` (`FaceCamera`, Stretch, TextureLength 1): jagged trunk top centre to bottom centre, 2 forks, white core, baked gold falloff. Beam `Color` white | white core 3.9 % of the strip width per row (median), alpha > 0.5: 9.8 %, falloff (alpha > 0.05): 68 %; the stroke wanders over columns 0.31 to 0.85 |
| `bolt_b` | 256 x 1024 | the same, 3 forks | core 4.7 %, alpha > 0.5: 11.3 %, falloff 75 %; columns 0.33 to 0.85 |
| `bolt_c` | 256 x 1024 | the same, 1 fork | core 3.5 %, alpha > 0.5: 8.2 %, falloff 67 %; columns 0.17 to 0.73 |
| `bolt_d` | 256 x 1024 | the same, 2 forks, thinner core | core 3.5 %, alpha > 0.5: 9.8 %, falloff 68 %; columns 0.12 to 0.86 |
| `lichtenberg_a` | 1024 x 1024 | the branching burn of a discharge on a floor (decal on `disc_planar`; 9 arms), white with alpha: tint it | arms reach r 0.92 (faintest pixel 0.93; the builder scaled by the design value 0.94); covers 24 % of the square |
| `lichtenberg_b` | 1024 x 1024 | the same, 7 arms, another seed: turn it against `lichtenberg_a` | arms reach r 0.91 (faintest 0.92); covers 23 % |
| `court_ring` | 1024 x 1024 | a zone's edge as a toothed ring: crisp outer line, inward teeth in a rhythm (96 slots, long every 12th), thin inner line, soft inward glow | outer line centred on r 0.895, its outer edge at r 0.908 (design 0.90); nothing drawn outside it; innermost pixel r 0.77 |

- **A bolt strip's `Width` is the strip, not the stroke.** At `Width = 8.5` the white core is about 0.33 studs wide,
  the solid stroke 0.8, and the gold falloff fills about 6 studs; the stroke sits anywhere in the middle half of the
  strip, so two beams with different strips on the same attachments do not cover each other exactly (that is the
  look: `categories/lightning.md`, "Drawn strike").
- **For an exact edge scale the mesh by radius / fraction**: `court_ring` 0.90; the kit's `shockwave_ring` has its
  crisp outer edge at r 0.823 and its inner haze from r 0.55 (measured the same way; the builder used 0.82).
  The other ring textures: the table "Ring and disc textures, drawn fractions" below.
- **What the set does not cover.** The blind trial asked for two textures. A stepped bolt strip with its outline in
  the texture (a flat, inked bolt): **not covered**; `bolt_*` are light with a falloff, they carry no dark outline
  and their path is jagged, not stepped. A tick-dial ring (clock marks to count a fuse down): **not covered**;
  `court_ring`'s teeth mark an edge, they are not evenly readable ticks and nothing in it sweeps. Both were made
  in pass 2c: the inked set, next.

**Inked set (6 textures, 1.1.0 pass 2c; the catalogue now holds 106 names).** Recipes in
`scripts/texgen/vfxtex/recipes/inked.py`, built by `scripts/texgen/build_inked_set.py` (no random part; the files are
byte-identical to the uploaded ones), sheet `assets/textures/_sheets/sheet_inked_set.jpg`, numbers
`assets/textures/_sheets/inked_set_measured.json` (measured on the PNG files). No glyphs on any of them.

| Texture | Size | Use | Measured drawn fraction |
|---|---|---|---|
| `ink_bolt_a` | 256 x 1024, flows along Y | a flat, inked bolt on one `Beam` from host to foot: a stepped stroke (long slanted runs, 2 short sideways jogs) from the top centre to the bottom centre, white fill, near-black outline painted in. `FaceCamera`, Stretch, `TextureLength = 1`, `TextureSpeed = 0`, `LightEmission = 0`, `Width = length / 4`; the Beam's `Color` tints the fill | fill 14.1 % of the strip width, outline 4.3 % on each side, stroke 22.7 %; the stroke wanders over columns 0.09 to 0.91; covers 26.6 % of the strip; open ends (tiles under Wrap, chains in a straight line) |
| `ink_bolt_b` | 256 x 1024 | the same, 3 jogs | the same widths; columns 0.08 to 0.88; covers 28.1 % |
| `ink_bolt_c` | 256 x 1024 | the same, 3 uneven jogs | the same widths; columns 0.20 to 0.90; covers 27.2 % |
| `ink_bolt_tip` | 256 x 1024 | the same, 2 jogs, ending in a closed, inked point: the last piece of a chain, a short single bolt, a branch | the same widths; columns 0.13 to 0.89; the point is 0.985 down the strip; top open; covers 23.3 % |
| `ink_seg` | 256 x 1024 | one straight segment of an inked polyline: the stroke fills the strip, a round un-inked cap at each end. Each beam 1.168 times its segment (0.084 of the segment added at each end) so the caps of two segments share the joint. What a corner shows: `categories/lightning.md`, "Flat, inked bolt" | fill 56.3 % of the strip width, outline 17.6 % on each side (along the straight part only), stroke 91.4 %; cap centres 7.2 % of the length inside each end |
| `tick_dial` | 1024 x 1024 | a floor decal that reads as a dial: 60 ticks pointing inward (every 6 degrees), every fifth longer, the four quarters longest and tapered, a crisp outer and a thin inner line; white with alpha. Turn a second copy against it to count a fuse down | outer line centred on r 0.900 (0.893 to 0.907), nothing drawn outside r 0.908; ticks to r 0.845, every fifth to 0.810, quarters to 0.765; inner line r 0.740 (0.736 to 0.744); covers 4.1 % |

- **Tint and the outline.** A Beam multiplies the whole texture by its `Color`: the white fill takes the tint, the
  ink (luminance 0.067) stays near-black under any tint, so one strip serves every colour. This holds only while the
  beam is alpha-blended. Measured on film at 30 studs (`evidence/tests/KIT11/ink_strip_tints.jpg`): gold fill
  rgb 220 / 192 / 22 with ink 3 / 2 / 0; at `LightEmission = 1` the ink is added as nothing and **the outline is
  gone** (a pale strip, fill 205 / 217 / 127 over the place floor); at `LightEmission = 0.3` the outline is still
  there, lighter (9 / 27 / 15 over a green wall); `Brightness = 2.5` keeps it (33 / 29 / 6) and blooms the fill. Over
  a dark backdrop the outline cannot be seen in any setting: it separates the bolt from a bright or mid backdrop.
- **On film the strip keeps its drawn widths**: fill 0.59 to 0.64 of the stroke and outline 0.14 to 0.19 on each
  side at 60, 16, 6 and 8 studs straight on and oblique (design 0.62 and 0.19; the low values are the 60-stud
  views; `lab:tools/skill11/raw/s2c_ink_place_ink.json`). At Beam
  `Width = 6` the stroke is 1.36 studs: fill 0.84, outline 0.26 on each side; the texture is then 43 pixels per
  stud, so at 6 studs its edges are soft.
- **`tick_dial` in the place**: on a `disc_planar` with `Scale = 20 / 0.90` the outer line lies at 19.79 to 20.12
  studs from the centre (centre 19.95; red stud marks at 18 to 21, fit residual 0.1 studs). A second copy at 0.80 of
  the size with `Spin = Vector3.new(0, 30, 0)` reads as a turning dial from above, from the centre at eye height and
  from 60 studs outside: `evidence/tests/KIT11/tick_dial_radius20.jpg`.

**Storm rings (2 textures, 1.1.0 pass 2c (final); the catalogue now holds 108 names).** Made by the sixth demo's
builder in rounds 2 and 3 because the catalogue had no soft halo for a ring with a known radius and no ring line
without a glow of its own. Makers copied as `scripts/texgen/ring_halo.py` and `scripts/texgen/hairline_ring.py` (numpy
and Pillow, no random part; not `@recipe` functions, so `build_library.py` does not rebuild them and `manifest.json`
does not list them). Rebuilt in this pass into a scratch folder: both files byte-identical to `assets/textures/` and to
the uploaded files (sha256 `cfab678c0c9621c8...` and `d19eadac75186168...`). Drawn fractions measured on the PNG files
in this pass with the method of the table below (mean of alpha x luminance per radius, edges at 10 % of the peak).

| Texture | Size | Use | Measured drawn fraction |
|---|---|---|---|
| `ring_halo` (84735602704898) | 512 x 512 | soft light under a hard ring line so the line has light round it: a blurred band with no line in it (Gaussian, sigma 0.045 inward and 0.07 outward by its maker). Used under the court line, the finisher's shock band and the charged ground's edge: scale it like the line's mesh, so a line on r 20 gets about 1.1 studs of light inside and 1.75 outside (the maker's figure); on film the light reached about 1.5 studs past r 20 (`evidence/demos/DEMO-ULTIMATE/d6c18_under.jpg`, the builder's reading) | brightest circle 0.80; edges 0.734 to 0.906; alpha above 0.5 from 0.763 to 0.858, above 0.1 from 0.732 to 0.906; outermost pixel 0.928; covers 12.2 % (alpha above 0.5) |
| `hairline_ring` (109516089251892) | 1024 x 1024 | a clock line that stays a thin line at full strength: a crisp line at 0.90, a fainter hairline at 0.865 (drawn at value 150 of 255; measured mean alpha 0.45 at its circle against 0.99 on the main line), 48 inward ticks every 7.5 degrees, every fourth longer; lines only. The sixth demo's Urge clock line grows on it to meet r 20 on the finisher's frame (`evidence/demos/DEMO-ULTIMATE/d6d07_f5_urge_zoom.jpg`) | main line 0.895 to 0.904 (half-maximum), brightest circle 0.90, nothing drawn outside 0.906; the companion at 0.864; long ticks reach 0.850; covers 1.7 % (alpha above 0.5). Edge 0.906: scale by radius / 0.90 to put the line's centre on the radius |

Neither was checked in a place against stud markers by this pass; the builder's under-cloud film shows the court
line (on `court_ring`) on its r 20 markers with `ring_halo` under it.

**Ring and disc textures, drawn fractions (1.1.0 pass 2c).** Measured on the PNG files by
`lab:tools/skill11/ring_fractions.py`: the mean of alpha x luminance round each radius; outer and inner edge = where
that mean falls to 10 % of its peak; radii as a fraction of the half-width. Sheet
`evidence/tests/KIT11/ring_texture_fractions.jpg` (the circles drawn over each texture). For an exact edge scale the
mesh by radius / outer edge.

| Texture | Outer edge | Brightest circle | Inner edge | Outermost pixel | Note |
|---|---|---|---|---|---|
| `shockwave_ring` | 0.820 | 0.814 | 0.688 | 0.823 | crisp outside, ragged inside |
| `ring_double` | 0.824 | 0.596 | 0.547 | 0.833 | two thin lines: the bright one at 0.60, a faint one at 0.82; covers 1 % |
| `frost_ring` | 0.801 | 0.611 | 0.516 | 0.859 | the band is at 0.61; crystals reach 0.80, single tips 0.86 |
| `ground_aura_ring` | 0.742 | 0.646 | 0.426 | 0.796 | a wide bladed band, soft outside |
| `gyro_ring` | 0.789 | 0.779 | 0.734 | 0.830 | a thin line; four marks reach 0.83 |
| `magic_circle_arcane` | 0.945 | - | - | 0.963 | drawn to the centre; outer double line |
| `magic_circle_tech` | 0.941 | - | - | 0.961 | drawn to the centre |
| `magic_circle_sun` | 0.934 | - | - | 0.950 | drawn to the centre |
| `portal_disc` | 0.812 | 0.771 | 0.281 | 0.905 | a filled swirl with a dark eye to 0.28; haze to 0.90 |
| `vortex_swirl` | 0.723 | - | - | 0.877 | spiral arms, no edge line |
| `ring_expand_4x4` | frame 1: 0.156, frame 8: 0.69, frame 14: 0.828 | 0.133 -> 0.820 | 0 -> 0.781 | 0.829 | 14 of 16 cells drawn; the ring grows inside the cell |
| `shockwave_rough_4x4` | frame 1: 0.469, frame 9: 0.844, frame 16: 0.844 | 0.445 -> 0.836 | 0.375 -> 0.828 | 0.845 | grows to frame 9, then thins in place |
| `spike_ring_4x4` | frame 1: 0.375, frame 11: 0.781, frame 14: 0.719 | 0.148 -> 0.680 | 0 -> 0.656 | 0.835 | spikes outside the band; 14 of 16 cells drawn |
| `arc_ring_4x4` | 0.72 to 0.81 by frame | 0.56 to 0.62 | 0.41 to 0.47 | 0.912 | a wandering arc, not an edge: do not promise a radius with it |

A flipbook ring grows inside its cell: a particle that also grows in `Size` multiplies the two.

Known weak spots (judged on the contact sheets; replace or rework before hero use):

| Texture | Weakness | Fix direction |
|---|---|---|
| `slash_crescent_bold_4x4` | teeth along the edge too regular | vary tooth spacing and length per frame with a fixed seed |
| `slash_smear_4x4` | feathery, no solid body | add a hard leading edge; keep the smear behind it |
| `impact_flash_toon_4x4` | straight cuts look mechanical | curve the cut lines, vary widths |
| `frost_mist_4x4` | reads as a blob | add lobes and an eroded edge |
| `aura_streak_rise` | plain teardrop | add internal streaks and a broken tip |
| `scorch_decal` | too soft for a decal | harder outer edge, darker centre |
| `orb_plasma_8x8` | too busy at small size | fewer, larger filaments |
| `energy_arc_4x4` | too thin to read at distance | thicker main stroke, thin branches |

When a reference texture is clearly better for a role, use it and write the id plus "reference pack texture" in the
layer table (rule from `reference-textures.md`).

## 6. Making a new texture (`scripts/texgen/`)

1. Add a recipe in `vfxtex/recipes/`: `name(seed=0, size=..., ss=2, **params)` returning float RGBA. Singles draw on
   `Canvas(size*ss)` and end with `finish(lum, alpha, size, size)`; flipbooks write `frame(t, rng)` and return
   `build_sheet(frame, grid, size, ss, seed, loop=...)` (rng re-seeded per frame so structure persists).
2. Decorate with `@recipe(kind, grid=, axis=, loop=, use=, roblox=pe(...)/beam(...), tint=)`; add a
   `(texture_name, recipe, params, seed)` row to `LIBRARY` in `build_library.py`.
3. Build: `python build_library.py --only <name>` (all: `python build_library.py --jobs 4`; `--no-sheets`, `--out dir`).
4. Look: read the sheet (`_sheets/sheet_NN.jpg` shows each texture on black, mid-grey, tinted additive over a dark scene and
   tinted alpha over sky); `python preview.py <png> --grid 8x8` for a flipbook, `--tile 3` for a strip.
5. Pass the checks stored in the manifest (`vfxtex/checks.py`):

| Check | Pass |
|---|---|
| `cell_margin_max_alpha` | 0 (each cell keeps a 4 % transparent margin, ramping to full by 6.5 %) |
| `energy_cut_by_margin` | below 0.03 |
| `life_curve` | one-shot: readable at frame 0, near 0 at the last frame |
| `continuity_spike` | no single frame jump far above the median step |
| `loop_ratio` | at most 1 for loops (seamless) |
| `wrap_ratio` | at most about 1.2 for strips (seam no worse than normal column changes) |
| `border_max_alpha` / `edge_max_alpha` | 0, except on a strip's tiling axis |
| `dark_fringe_fraction` | 0 |

Building blocks in `vfxtex/core.py`: periodic `fbm2` / `fbm3` (ridged, billow), `worley`, `warp2`, `noise1`, SDFs with
`cover`, `Canvas.stroke` (tapered polylines), `erode` / `erode_soft` (dissolves), `smoke.self_shadow`.

## 7. Upload and verification

1. Upload the PNG through Studio's `upload_image` tool (the lab bridge serves the file). The new id belongs to the account
   that uploaded it: a place owned by another account or group may not be allowed to use it. Record ownership with the id.
2. Regenerate the asset module: `python tools/make_assets_module.py` writes `VFXAssets.luau` and `assets/asset_ids.json`.
   Never type an id by hand and never invent one.
3. Verify in Studio, not from the file: preload with Decal instances (`ContentProvider:PreloadAsync` given instances;
   given plain id strings it reports Failure even for images that load, which produced the false 91-failure list noted
   in `reference-textures.md`); then film the texture on a carrier at the size and LE it will use, on dark and light
   backdrops (`VFXCapture` `backdrop` passes).
4. A texture that fails moderation or loads blank shows as nothing at all: check the asset in the Creator Dashboard before
   blaming the emitter (`troubleshooting.md`).

Related: `reference-textures.md`, `particle-systems.md`, `beams-and-trails.md`, `mesh-vfx.md`, `artistic-direction.md`.
