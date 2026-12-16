# Artistic direction

How the audited references build hierarchy, shape, colour, motion, space and restraint, and how to turn that into rules
with numbers. Tags: **A** authored (instance data), **O** observed (a sheet), **I** inferred, **E** estimated from a
sheet by eye (verify on your own captures). Evidence paths are package-relative (`evidence/ref/<KEY>/...`); per-key
details live in `references/effects/<KEY>.md` and `references/studies/*.md`.

Sheets used most in this file:

| Sheet | Shows |
|---|---|
| `evidence/ref/CHARA-COMBO/s04_L1_flipbook_only_slow_0_25x.jpg` | the slash's primary shape alone: black wedge, black smear with red core |
| `evidence/ref/CHARA-COMBO/s04_L5_all_layers_slow_0_25x.jpg` | the same hit with all 48 layers, 0.25x |
| `evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x_light.jpg` | the slash on a white floor at 1x |
| `evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg` | both hits on the moving rig |
| `evidence/ref/LOVE-SKILL/r05_wide.jpg`, `r07_wide_bg_dark.jpg` | the whole multi-stage burst at 65 studs, sky and dark |
| `evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg` | the impact frame by frame |
| `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` | the swirl ring alone, from above |
| `evidence/ref/ORB/s09_all_layers.jpg`, `s09_all_without_dark_halo.jpg` | the orb with and without its dark body |
| `evidence/ref/ORB/s10_gameplay_distance_120.jpg` | the orb at 120 studs |
| `evidence/ref/VOIDSTORM/r13_wide_steady.jpg` | a persistent effect whose darkness is the shape |
| `evidence/ref/ICESHOT-1/r09_close_peak.jpg` | angular cold impact with navy rims |
| `evidence/ref/R6-AURA/b13_wide_steady.jpg`, `evidence/ref/GALACTIC-AURA/b15_wide_steady.jpg`, `evidence/ref/KING-AURA/b14_wide_steady.jpg` | best and weakest auras at the same distance |
| `evidence/ref/BLEND/blend_sky.jpg` | LightEmission x Brightness chart on a sky-blue card |

---

## 1. Visual hierarchy

**What the references do**
- CHARA-SLASH1: primary = one dark-bodied red band along the cut (the `Slash` flipbook at LE -5 plus `SpeedLine`
  streaks, A); secondary = the `Downward Impact` tear that breaks the band into dark-red flakes; accents = a 0.05 s
  white star and four-point glints that hold the cut line after the band dies; residue = pixel smoke, dots, squares
  (O: `s04_L1` shows the shape alone, `s04_L5` the full stack; `references/studies/chara_study.md`).
- LOVE-SKILL impact: primary = the whiteout, about 30-35 studs across (E), for about 0.1 s; then the pink mass with
  black-rimmed blobs; tertiary = petals, rocks, specks; atmosphere = black-purple smoke to +2.6 s (O: `s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`).
- ORB: at range only the dark halo and white core survive; the sigil ring and arcs are secondary detail that drops out
  by 60 studs; the beam funnel is invisible at every gameplay distance (O: `s10_gameplay_distance_120.jpg`,
  `references/studies/orb_study.md` section 3).
- Weakest case, KING-AURA: 56 layers, LightEmission 0 everywhere, no dark; body layers 0.8-2.8 studs hidden by the
  wings; only the spear column reads (O: `b14_wide_steady.jpg`).

**How to apply**
1. Write the hierarchy in the layer table before building: exactly **one primary** per phase, 2-4 secondary, accents,
   residue, dark support.
2. At each phase's peak the primary owns the largest continuous area **and** one end of the value range (the darkest
   or the brightest region). Nothing else may share its top value for longer than 0.1 s: CHARA's white star lives
   0.05 s, its spiked impact 0.07 s (A).
3. Accents are either small (glints, specks) or brief (<= 0.1 s if large).
4. Residue and atmosphere sit 2-4 value steps away from the primary and live longest (CHARA residue 0.44-1.1 s,
   LOVE tail 1-3.84 s, A).
5. Check: an isolation sheet of the primary alone (CHARA `s04_L1` method) must already carry the read statement.

## 2. Shape language

| Shape | Meaning in the references | Evidence |
|---|---|---|
| Sharp, angular | speed, cutting, cold | CHARA flame-spike breakup flipbook (`Downward Impact`), LOVE needles at 273-535 studs/s (A); ICESHOT frost ring, crystal stars, starburst on every fast layer (A, `ice_arzie_study.md` rule 1; O `evidence/ref/ICESHOT-1/r09_close_peak.jpg` +0.006) |
| Round, soft | concentrated energy, mass, lingering | ORB dark blob halo and round core (O `s09_all_layers.jpg`); FIREBALL pale disc body; ICE mist and glints kept round |
| Curved | motion, sweep, circulation | CHARA crescent; ORB orbiting crescent arcs (the only group whose shape changes every frame); MAINEXP grey crescents swirling in smoke; LOVE ring swirl (O `s03_ring_only_top.jpg`) |
| Irregular | destruction, instability | LOVE black-rimmed blobs and torn smoke (O `s02b...` +0.25 to +0.75); MAINEXP blob that hollows into a jagged ring |
| Motif | identity | LOVE heart flipbook that breaks apart; GALACTIC black-hole core |

**How to apply**
1. Fast layers (life < 0.3 s, speed > 40 studs/s) use angular or streak textures; slow layers (life > 0.8 s) use
   soft or round ones. Do not mix them up: a round puff on a fast layer reads as a blob, an angular shard drifting for
   2 s reads as debris, not energy.
2. Repeat one motif at three scales (section 5): CHARA repeats the horizontal stroke in the band, the streaks and the
   thin glint line.
3. Let the texture change shape over its life instead of adding a layer: MAINEXP's single flipbook turns a fireball into
   a ring; the CHARA crescent flipbook goes wedge -> smear -> stepped remnant (O `s04_L1` +0.100 / +0.155 / +0.196).
4. One hero motif per effect, legible in one frame at gameplay distance (LOVE heart sprite reaches 10 studs, A).

## 3. Colour theory

**Measured palettes** (hex from layer tables, hue in degrees computed from the hex):

| Key | Dominant family | Hue span | Darkest | Brightest | Accent |
|---|---|---|---|---|---|
| CHARA-SLASH1 | red #ff4343 -> #671d1d | about 0 deg, value only | #000000, #120505 | additive pink-white core, white ring | orange glyph squares (hue about 30), tiny |
| LOVE-SKILL | magenta-violet #ff35eb, #df5dd3, #a620ff, #c91aa5 | about 276-320 deg | #000000 ShockwaveB, black smoke | white core over #f5afe6 | brown-black ring keys #31230f (warm dark) |
| ICESHOT-1 | blue #719cff, #3271ff, #b0d1ff, #252f59 | about 214-228 deg | navy rims from LE -1 layers | white from Brightness 15-50 only | none |
| FIREBALL | orange #ff9a41 | narrow | none authored | pale core | rainbow ring as a cool fringe under the ball (O) |
| TRAIL-9 | white -> #cb77ff -> #3d047f | about 268-276 deg | #3d047f | white head | none |

Findings:
- **One hue family, many values.** Every strong reference stays inside a hue span of about 45 degrees or less and builds
  depth with value and saturation: CHARA has 7 value steps (black, near-black, dark red, mid red, bright red, additive
  pink-white, white ring; `chara_study.md`).
- **White comes from Brightness, not from colour keys.** ICESHOT has no white key; Brightness 15-50 clips the additive
  cores to white (A/O).
- **Dark share.** LOVE: 103 of 292 layers negative LE (35 %); VOIDSTORM: 85 of 206 (41 %) (A). In VOIDSTORM the
  darkness becomes the shape (O `r13_wide_steady.jpg`).
- **LightEmission x Brightness** (O `evidence/ref/BLEND/blend_sky.jpg`): LE -5 to -1 gives a built-in dark rim with a saturated core
  that holds on a bright sky; LE >= 0.5 is additive and washes to pale pink or white on bright backgrounds; high
  Brightness pushes the core toward yellow-white.
- **Pure primaries keep their hue under high Brightness** (#ff0000 in TRAIL-8); mixed hues wash to white (TRAIL-2, -4, -6).
- **Backdrop dependence.** LOVE's tail reads on the sky, but on black its rocks and black smoke vanish (O `r05_wide.jpg`
  vs `r07_wide_bg_dark.jpg`); the ORB is backdrop-proof because a negative-LE halo frames an additive core (O
  `s09_all_layers.jpg` vs `s09_all_without_dark_halo.jpg`: without the halo the centre is a flat white disc).
- **Warm/cool pairs are rare** in the audited set: only the FIREBALL cool fringe and CHARA's orange squares cross
  temperature, both as small accents. Using a second temperature as a large layer is not established by the references.

**Hue against strength** (measured 2026-12-05, 1.1.0; boards `evidence/tests/KIT11/hue_strength_dark.jpg`, `_place.jpg`,
`_light.jpg`, every cell in `evidence/tests/KIT11/hue_strength.md`; conditions and limits in
`evidence/tests/KIT11/README.md`). A glowing decal (`Kit.decal` `Emissive`) and an opaque Neon part do not keep the
hue you author. The core drifts to the nearest of yellow (60 deg), cyan (180) and magenta (300) and loses saturation.
Hue of the core in degrees, dark backdrop, Baseplate lighting:

| Authored hue | Emissive 1 | 2 | 4 | 6 | 10 | 18 | Neon part | Reads as, when pushed |
|---|---|---|---|---|---|---|---|---|
| red `#ff2a2a` (0) | 0 | 0 | 0 | 0 | 1 | 1 | 0 | red, paler |
| orange `#ff7a1e` (25) | 21 | 29 | 48 | 53 | 57 | 59 | 58 | gold, then lemon |
| gold `#ffc234` (42) | 46 | 52 | 59 | 60 | 60 | 60 | 61 | lemon |
| green `#3cff5a` (129) | 128 | 131 | 145 | 151 | 159 | 167 | 157 | mint |
| cyan `#2ee6ff` (187) | 184 | 182 | 180 | 180 | 180 | 180 | 180 | cyan, paler |
| blue `#2e6bff` (222) | 226 | 219 | 201 | 193 | 187 | 183 | 187 | azure, then cyan |
| violet `#9a3cff` (269) | 271 | 279 | 294 | 298 | 300 | 301 | 300 | magenta |
| magenta `#ff3cc8` (317) | 312 | 308 | 302 | 300 | 300 | 300 | 301 | purple-magenta |

- Up to Emissive 2 every hue stays within 10 degrees. At Emissive 4 orange, gold, green, blue, violet and magenta are
  15 to 25 degrees off. A Neon part lands where Emissive 10 lands.
- Core saturation, dark backdrop: 0.93 to 0.97 at Emissive 1, 0.74 to 0.92 at 4, 0.35 to 0.81 at 18.
- On the template's sunlit grey floor the drift starts one step earlier (gold reads 54 at Emissive 1) and the core
  washes out: saturation 0.51 to 0.66 at Emissive 1, 0.37 to 0.54 at 4. On a light backdrop 0.42 to 0.52 at 1 and
  0.31 to 0.45 at 2. A Neon part keeps 0.62 to 0.84 on both.
- The trial met the gold case under Future lighting: `#ffc234` read lemon-white "from Emissive 6 upward" and Neon
  bloomed lemon (`evidence/trial/s1a_study_player_d16.jpg`). Its fix read gold in the same pass
  (`evidence/trial/s2a_study_player_d16.jpg`; the trial's log reports the same for both backdrops): bodies `#ffb41e` at strength 1.6 and under, glowing decals `#ffa300`
  at Emissive 2.5 to 5, Neon parts `#d98200`, a pale `#fff3c2` core for 0.05 s at most. That is the pattern: author
  the hue further from the yellow / cyan / magenta it drifts to, and darker for Neon. Only the gold column of that
  fix was filmed; for another hue read your own cell on a board.
- Not measured: other textures than a soft disc, mobile.

**Sprites against strength** (measured 2026-12-05, 1.1.0 pass 2a; boards `evidence/tests/KIT11/hue_strength_sprites_dark.jpg`,
`_place.jpg`, `_light.jpg`, every cell in `evidence/tests/KIT11/hue_strength.md`, "Sprites (pass 2a)"). One
`soft_glow` sprite, `Size` 1.9 (3.8 studs wide), `Transparency` 0, 6 studs above the floor, seen from above at 62
studs; each board shows one sprite and a stack of three on one point, as a burst layer overlaps itself. Hue in
degrees / saturation of the core, dark backdrop:

| Authored hue | LE 1, Brightness 1 | LE 1, 3 | LE 1, 8 | LE 1, B 1, three stacked | LE 0, Brightness 1 | LE 0, 3 | LE 0, 8 | LE 0, B 3, three stacked |
|---|---|---|---|---|---|---|---|---|
| red `#ff2a2a` (0) | 0 / 0.84 | 0 / 0.67 | 0 / 0.31 | 0 / 0.28 | 0 / 0.92 | 0 / 0.79 | 1 / 0.42 | 1 / 0.65 |
| orange `#ff7a1e` (25) | 31 / 0.88 | 47 / 0.78 | 59 / 0.48 | 59 / 0.44 | 28 / 0.95 | 44 / 0.88 | 58 / 0.61 | 53 / 0.80 |
| gold `#ffc234` (42) | 49 / 0.79 | 57 / 0.58 | 60 / 0.21 | 61 / 0.20 | 48 / 0.87 | 56 / 0.70 | 60 / 0.30 | 59 / 0.53 |
| green `#3cff5a` (129) | 133 / 0.76 | 144 / 0.54 | 160 / 0.16 | 162 / 0.14 | 131 / 0.84 | 142 / 0.63 | 160 / 0.22 | 151 / 0.45 |
| cyan `#2ee6ff` (187) | 184 / 0.83 | 181 / 0.66 | 180 / 0.28 | 180 / 0.25 | 184 / 0.90 | 181 / 0.75 | 180 / 0.37 | 180 / 0.60 |
| blue `#2e6bff` (222) | 217 / 0.84 | 202 / 0.66 | 185 / 0.29 | 183 / 0.25 | 219 / 0.90 | 204 / 0.75 | 186 / 0.37 | 194 / 0.60 |
| violet `#9a3cff` (269) | 276 / 0.77 | 289 / 0.55 | 300 / 0.17 | 300 / 0.15 | 274 / 0.83 | 289 / 0.63 | 299 / 0.22 | 296 / 0.45 |
| magenta `#ff3cc8` (317) | 310 / 0.78 | 304 / 0.56 | 300 / 0.19 | 300 / 0.14 | 311 / 0.84 | 305 / 0.64 | 300 / 0.22 | 301 / 0.44 |

- **One sprite keeps its hue at `Brightness` 1** (within 7 degrees, both LightEmission values). At 3 orange, gold,
  green, blue and violet are 15 to 22 degrees off, the same drift a decal shows at Emissive 4. At 8 every hue sits on
  its pole with saturation 0.16 to 0.48; at 15 the core is white (0.06 to 0.32).
- **Additive sprites add up.** Three `LightEmission` 1 sprites at `Brightness` 1 on one point read like one sprite at
  8 (saturation 0.14 to 0.44, hues on the poles); three at 3 are white (0.02 to 0.19). The strength that counts for an
  additive layer is `Brightness` x the number of particles that overlap at the core, not `Brightness`.
- **`LightEmission` 0 sprites do not add up.** Three at `Brightness` 1 read as one (saturation 0.81 to 0.96, hue
  within 10 degrees, value 0.86 against 0.80). Three at 3 drift like a decal at Emissive 6 (0.44 to 0.80).
- **On a lit floor an additive sprite has no hue to lose.** Sunlit grey floor: one LE 1 sprite at `Brightness` 1 has
  saturation 0.24 to 0.38, three stacked 0.01 to 0.05. Light backdrop: 0.00 to 0.01 in every LE 1 cell. `LightEmission`
  0 keeps it: 0.75 to 0.88 on the floor and 0.60 to 0.74 on the light backdrop at `Brightness` 1 (three stacked 0.80
  to 0.95 on both), 0.53 to 0.78 and 0.31 to 0.53 at 3. The colour of an effect on a bright ground is carried by its
  LE 0 layers, as the dark-partner rule below says for its shape.
- Pass 1 called the sprite columns of its board "not usable" because they came out dim. Cause, measured: a
  camera-facing sprite fades where an opaque surface lies behind it closer than about one `Size`, and those sprites
  sat 0.38 studs over the floor (`references/particle-systems.md`, "A sprite near a surface fades"). The board above
  keeps them 6 studs up.
- **A texture that carries its own glow adds up to a band** (sixth demo, rounds 2 and 3). An arc flipbook with a soft
  glow in every frame, emitted at `Brightness` 5 to 7 along a floor band, summed to a solid white band on the
  daylight floor; at 1.3 the arcs read as arcs (`evidence/demos/DEMO-ULTIMATE/d6c07_urge.jpg`). A ring texture with a
  glow skirt (reference 16877946118) fills a floor band solid at `Emissive` 2 and above, so it cannot be a hairline
  at any strength; a line that must stay thin needs a texture with no glow in it (`hairline_ring`,
  `references/texture-design.md` section 5, "Storm rings"). Film floor-level additive layers on the place's backdrop
  first.
- **A grey-shaded flipbook takes a deep tint at high `Brightness`, not a pale one.** MAINEXP's fireball book tinted
  pale at `Brightness` 3.2 turned olive (`evidence/demos/DEMO-ULTIMATE/d6d01_f1_heart.jpg`); the reference drives it deep
  orange at 13 to 15, so its bright cells clip to white and its creases stay coloured. The same recipe keeps a drawn
  body in front of a white glow counted as white-hot (`testing/visual-review.md` section 1b, (e)).
- **Light behind a soft body is not seen.** A drawn heart behind its white glow and a belly light behind a cloud deck
  both showed nothing on film; in front of them, with dark puffs of the same cloud in front of the light, both read
  (`evidence/demos/DEMO-ULTIMATE/d6d13_f6_belly.jpg`). Put the lit piece in front by `ZOffset` and shape it with dark
  pieces in front of it.

**How to apply**
1. Palette = one dominant hue family (span <= about 45 deg) + neutrals (black, white, greys) + at most one accent hue
   covering a small part of the frame.
2. Plan a value ladder of 5-7 steps from black to white; give each layer one step in the layer table.
3. **Dark-partner rule.** Every bright layer that defines a shape gets a partner with the same texture (or silhouette),
   same timing, same size or slightly larger, sitting just behind it: LE -5 to -0.25, or a #000000 / near-black colour at
   Brightness 0-1, ZOffset a little lower. Examples: ARZIE 17 bright layers each with a near-black Brightness-1 twin;
   ICESHOT starburst at LE -1, Br 50 under the white flash; ORB `Dark` LE -1 to -10 behind the core; GALACTIC
   #000000 black hole. Aim for at least 30 % of layers negative-LE or black on bursts (LOVE 35 %).
4. Put white only on the primary at its peak and on brief accents; no white colour keys on bodies.
5. On LE 0 layers with high Brightness use pure primaries; otherwise keep Brightness 1-3.
6. Check light **and** dark backdrops every round; the dark partner carries the light one, the additive core carries
   the dark one.
7. Recolour a finished effect (variants only, never as the design) by rotating hue at equal saturation and value,
   leaving neutrals alone, then rebalancing Brightness by luminance (`ice_arzie_study.md` rules 5-6; `Kit.retint` with
   `Kit.hueShift`).
8. Before the palette is fixed, look the kit hue up in the two tables above. A body that must keep its hue stays at
   Emissive 2 or under as a decal, and as a sprite layer at `Brightness` 1 with `LightEmission` 0, or with
   `LightEmission` 1 only where no more than one or two particles overlap. Count the overlap first: an additive burst
   of twenty sprites at `Brightness` 1 is white at its centre whatever its colour. Anything stronger is authored off
   the hue it drifts to, and a Neon part darker. Then film one board of your own palette on the game's floor: the
   tables are one lighting and one texture.

## 4. Motion and energy

| Quality | Mechanism | Reference numbers (A unless noted) |
|---|---|---|
| Speed | stretch along velocity | CHARA `SpeedLine`: VelocityParallel, Squash 0.475 -> 2.11, life 0.115-0.2 s, frame-wide streaks (O `evidence/ref/CHARA-COMBO/s04_L2_speedlines_slow_0_25x.jpg`) |
| Speed | radial needles | LOVE `impat`: 273-535 studs/s, life 0.01-0.17 s |
| Force, deceleration | high speed + drag | CHARA thrust 43-65 studs/s, drag 3 (about 12 studs of travel, computed); MAINEXP flicks 90-180, drag 8; ICE sparks 93-125, drag 8.7 |
| Weight | gravity on debris | LOVE Rocks1/2 gravity -91.4, fall within about 1 s (O); petals -33 |
| Hang, aftermath | drag on residue | CHARA specks drag 6, pixel smoke 1.5-9.2, slight upward acceleration; residue to 0.7-0.95 s after the cue (O) |
| Pressure | withdrawal before release | LOVE charge windows close 0.3-0.4 s before the hit (`evidence/ref/LOVE-SKILL/s02b_impact_in_context_wide_1x.jpg`, `love_study.md`) |
| Release | one cue frame | LOVE: 62 burst layers on one frame, order from lifetimes and size curves |
| Circulation | tangent carriers | LOVE ring: 17 carriers yawed along the ring tangent, speed about -9.3 (O `s03_ring_only_top.jpg`) |
| Instability | random flicker | VOIDSTORM lightning at random points every 0.1-0.3 s (O); MAINEXP size curves that dip to 0 and return; ICE `Starts` 18-key flicker |
| Momentum | carrier motion x lifetime | FIREBALL tail = unlocked layers left behind; visible tail about speed x 0.15-0.3 s (O `s11_moving_-Z_100_studs_s_side.jpg`) |

**How to apply**
1. Name 2-3 motion verbs in the direction card (cut, burst, drag, swirl, crackle, sink) and map each to a mechanism in
   this table.
2. Hero layers never move linearly: fast start, slow end (high speed + drag, or ease-out size curves); see
   `references/animation-and-timing.md` for curves.
3. Every effect needs at least two motion types (LOVE uses five: swirl, radial needles, upward rocks, falling petals,
   hanging smoke).
4. The movement must state the ability without sound: direction from VelocityParallel streaks along one line, mass from
   gravity on debris, pressure from a dip before release.

## 5. Spatial composition

**What the references do**
- **Place at the action's reach, in its plane.** CHARA carriers sit 4.4-4.76 studs in front of the root at the blade's
  reach (within about 1 stud of the tip crossing); the crescent lies nearly flat in the cut plane (VelocityPerpendicular,
  tilt 8.5 deg); every directional layer shares one cut line, so it reads as one stroke from the front and a flat
  crescent from above, and the body stays clear (A, `chara_study.md`; O `s01_wide_slow_0_25x.jpg`).
- **Volume, not one plane.** LOVE is a dome 15-20 studs high; VOIDSTORM a pancake 8-10 studs thick that gets height from
  6 arching beams (E, `voidstorm_vs_love.md`).
- **Depth order by ZOffset.** ORB back to front: hlow -0.02, Dark -0.002/-0.001, ring 0, sigil +0.001/+0.002, debris
  +0.008, lines 0.3, Glare 1, sparkles 2, arcs 8.01 (A). Auras: ambient volume -2/-3, haze -1, focal core +1 to +1.1,
  forced front arc +5, ground stack stepped 0.001 (A, `auras_cross_study.md`).
- **Ground layer under persistent bodies.** Every aura has a flat stack at y -2.7 to -3 (VelocityPerpendicular, speed
  0.0001-0.02); body layers FacingCamera with the same textures (A).
- **Three scales of detail.** LOVE: 19-stud charge, 70-80 stud hit sprites, 45-60 stud spray, plus sub-2-stud chips
  and specks. FIREBALL: body about 25 studs, flame mass 38-40, spike tips 50-60. ORB: dark body 8-10 studs, ring about
  7, sparkles a fraction of a stud (A/E).
- **Frame share** (E, from sheets): CHARA at 11 studs: the band crosses the whole frame width at its peak (`s05_L5_all_layers_1x_light.jpg`
  +0.204). LOVE at 65 studs: the hit peak covers roughly 40 % of the frame width, the charge mass 15-20 % (`r05_wide.jpg`
  +1.794 vs +0.396). ORB at 13 studs: about 35 % (`s09_all_layers.jpg`); at 120 studs about 16 px of a 392-px cell, about
  4 % (`s10_gameplay_distance_120.jpg`). R6-AURA at 22 studs: about 15 % (`b13_wide_steady.jpg`).

**How to apply**
1. Anchor every directional layer to the action: carriers at the reach or contact point, aligned to one line or plane
   (use `VFXAnim.partCFrameAt` to find where the weapon tip is at the cue).
2. Give each effect a foreground element, a centre and a background or ground element; check the `side` and `top`
   views, not only the front.
3. Three scales: large (silhouette, about 1x the effect size), medium (about 0.3-0.6x: streaks, arcs, flares), small
   (under 0.1x: specks, sparks, chips). Every scale needs at least one layer; small ones never carry the read.
4. Set ZOffset deliberately: dark bodies slightly negative, core 0 to +1, front arcs +2 to +8; tiny steps (0.001) only
   to sort coplanar layers.
5. Frame-share targets at the designed gameplay distance (E, starting points): big bursts 25-45 % of the frame width at
   their peak; persistent bodies 10-20 %; at 120 studs a white centre inside a dark ring must still separate from sky
   and floor.
6. Do not make it read by size alone: double-check that a 0.7x scale version still reads (prohibited shortcut "impressive
   only because it is huge").

## 6. Visual restraint

**What the references do**
- CHARA-SLASH1: 48 layers, **77 particles** per hit (A); every layer group adds something visible in the ladder
  (`s04_L1` .. `s04_L5`).
- Auras hold 400-900 live particles whatever their layer count (A, `auras_cross_study.md`).
- More is not better: KING (56 layers) reads worst; the MONARCH pair buries a 5-stud character under 17-19 stud arcs;
  the ORB's grid beam funnel never shows at gameplay distance (O).
- Sparkle sits in thin, very bright dust sheets (Brightness 95-128) over dark bodies, not in big bright sprites
  (`voidstorm_vs_love.md` rule 4).

**How to apply**
1. Build in groups and film a ladder (primary only, + secondary, + accents, + residue). A group that changes nothing in
   the 1x gameplay-distance sheet is cut or moved to `Tier = 3`.
2. Every layer row states its reason; "looks richer" is not a reason.
3. Particle counts: match the reference's order of magnitude for the category (slash about 77 per hit; burst budgets in
   `references/performance.md`), and spend extra only on the primary.
4. Sparkle: small, few, very bright, over dark. Never a cloud of mid-bright dots over the primary.
5. Busiest-frame check: in the peak sheet, the primary silhouette must still be traceable (`testing/visual-review.md`).

---

## 7. Establishing an original direction (not a recolour)

**What a recolour looks like (do not do this):** ARZIE-BLUE is ARZIE-PURPLE with 28 colours rotated by exactly -30 deg
of hue and Brightness 7 -> 12; textures, curves, speeds, counts and timing are identical (A, `ice_arzie_study.md`).
It is a variant, not a new effect.

**What a legitimate derivation looks like:** VOIDSTORM reuses the LOVE ring kit but changes the job: persistent instead
of staged, ring scaled 1.92x and laid flat, lifetimes x2.66 and flipbook rate / 2.65, dark keys at low Brightness so
the darkness becomes the shape, beams added for height (A, `voidstorm_vs_love.md`). Borrow construction, change the
read.

**Start from the use, not from a reference.** Fill the use card first (`references/use-and-context.md` section 2):
the verb, how often it plays, who reads it, the camera, where it lives, the gameplay shape, the reactions. A direction
built from those answers differs from every reference without trying; a direction built by looking at a reference and
changing things stays that reference's design. The difference table below is the check afterwards, not the method.

**Method (step 3 of the workflow), written as a direction card:**
0. **Use line.** One sentence from the use card: what the ability does, for whom, how often, seen from where.
   Every later line of the card must serve it.
1. **Theme metaphor.** What the energy is made of and how it behaves (ink that splashes, glass that shatters, magma that
   cools, a swarm). One sentence. Test it against the library before you keep it: can it be drawn as **light**
   (additive glow, flame, strands, rings, sparks) with the place's textures? A metaphor that only works as solid
   things (a crown of leaves, feathers, armour plates) produces an object, not an effect: keep its idea (growth,
   spirit, life) and find its form as light.
2. **Shape language.** Pick from section 2 by the metaphor and the gameplay verb; name the motif (one shape that recurs
   at three scales).
3. **Palette.** Dominant hue family, value ladder (5-7 steps), dark partner colour, one accent; check the BLEND chart
   for the LE / Brightness pairs you need.
4. **Motion verbs.** 2-3 from section 4 with their mechanisms.
5. **Timing structure.** Which phases exist and their lengths (`references/animation-and-timing.md`).
6. **Difference table** against the nearest reference (the one you would be accused of copying):

| Axis | Nearest reference | Ours | Different? |
|---|---|---|---|
| Composition (which tiers, where on the figure or in the space, what leads) | | | |
| Motion types and paths | | | |
| Timing structure (phases, cue pattern, periods) | | | |
| Reactions (what it does with charge, hit or miss, state, movement) | | | |
| Colour script (hue family, where the white and the dark sit) | | | |

At least **3 of 5** axes must differ. **What must not differ is the rendering language:** made of light, three
scales of detail, constant motion, textures of the library's quality, value range from near-black grounding to
white-hot cores. Construction rules (dark partners, one cue frame, lifetime ordering, ZOffset ladder, ground layer)
are shared knowledge and stay. An earlier version of this table had "texture families" as an axis and a rule that
hero layers use only our own textures; the aura built under it differed on 5 of 5 axes and was rejected by the client
as "HORRIBLE, nothing like the auras in the studio place" (`references/lessons-learned.md`, L60).

7. **Materials.** Hero layers use textures from the reference place's catalogue (`references/reference-textures.md`)
   and start from reference layer numbers (`references/layers/<KEY>.md`), no more than about a third of the layers
   from any single reference effect. Our own library supplies neutral helpers. A code-made texture is the exception,
   for a shape the catalogue lacks, and has to hold up in a close pair sheet. Record every id in the layer table.
