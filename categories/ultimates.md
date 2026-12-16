# Ultimate abilities

**Start from (1.2.0):** `../craft/recipes/ultimate.md` (clock, staging, pacing), `../craft/recipes/explosion.md` (the hit) and `../craft/cinematics.md`. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "ultimate ability with several stages", "big finisher move for a boss or hero", "screen-filling special attack", "domain / field ultimate", "a 5-second super move that ends in a huge blast", "ultimate with a name callout at the end".

An ultimate is a composition: it borrows every stage from another category file and adds staging, escalation, budget and readability rules across the whole sequence. Load this file first, then one file per stage.

**The reference library has no complete ultimate** (no camera work, no caster animation tied to the effect). The closest evidence is LOVE-SKILL, a 5.5 s three-phase skill; ICE-BARRAGE (a six-shot volley), ARZIE (a burst that ends on a callout sprite) and CARNAGE (an arena-scale persistent field) supply the other stage types. The sequencing rules below are measured on Love; the camera and multi-stage hand-overs beyond Love are proposals.

## What the player must read
- **Gameplay need:** (1) a warning long enough to react, (2) the danger area, (3) one unmistakable climax frame, (4) a clear end so the fight resumes. Spectacle serves those four, not the reverse.
- **Camera distance:** the caster's camera (10-25 studs, often moved by the ultimate) and every other player's camera (30-80 studs, uncontrolled). Both must read the warning and the area.
- **The one thing:** escalation. Each stage is larger or more intense than the one before, with a breath between them, ending in the single largest frame of the whole ability.

## Reference evidence
| Key | What it shows for ultimates | Evidence |
|---|---|---|
| LOVE-SKILL | three phases with their own texture families (swirl clouds + heart / flash + needles / smoke + petals + rocks); charge 0-1.35 s, dip 0.3-0.4 s, 64-layer hit at 1.7 s, clear at 4.6 s; scale 19 -> 70-80 -> 45-60 studs; 292 layers, ~3,400 particles alive at the charge peak, 822 burst | `evidence/ref/LOVE-SKILL/r05_wide.jpg`, `r06_wide_slow.jpg`, `r06_side.jpg`, `s02b_impact_in_context_wide_1x.jpg`, `s03_charge_ring_centre_VFX2_wide.jpg`, `s07_impact_all_bands.jpg` |
| ICE-BARRAGE | a volley stage: six copies of one shot at 0, 0.3, 0.6, 1.2, 1.6, 1.8 s, impacts at two depths, armed sigils as the idle state; ~1,100 particles in flight at the densest moment | `evidence/ref/ICE-BARRAGE/r08_wide.jpg`, `r08_side.jpg`, `r15_wide_bg_dark.jpg` |
| ARZIE-PURPLE | an ending callout: one sprite rising from the blast (life 1.3, speed 25, drag 8, size 0 -> 4.95, squash collapse) that outlives everything by ~0.5 s; too small to read wide (5 studs) | `evidence/ref/ARZIE-PURPLE/r02_close_slow.jpg`, `r02_wide.jpg` |
| CARNAGE | a field stage: arena floor rings to 39.5-45 studs, fog curtains, orbiting sources, bursts on co-prime timers (5 s / 8 s); ~3,364 steady particles (heavy), the figure lost in the noise | `evidence/ref/CARNAGE/b17_wide_steady.jpg`, `b18_close_steady.jpg` |
| JOYBOY | a power-up opening on the caster's body (1 s window) | `evidence/ref/JOYBOY/b03_wide.jpg` |

Studies: `../references/studies/love_study.md`, `../references/studies/voidstorm_vs_love.md`, `../references/studies/ice_arzie_study.md`.

## Construction principles
1. **Write the stage list before any layer.** For each stage: purpose (warn, show area, climax, end), category file, start/end time, size, texture families. Love: 3 phases, each with its own families; no family carries across all three except the hue.
2. **Escalate scale and value, stage by stage.** Love: 19-stud charge -> 70-80 stud hit sprites -> 45-60 stud spray. The climax frame is the largest and brightest of the ability; nothing before it may match it.
3. **Breathe before the climax.** Love's windows close 0.3-0.4 s before the hit. Every major stage change gets a short thinning; continuous intensity flattens the ability.
4. **One cue per stage, banded lifetimes inside it.** Love fires 64 layers on one frame; order inside comes from lifetimes (< 0.2 s, 0.5-0.9 s, 1-3.8 s). Stages are separated by cues, layers inside a stage are not.
5. **Each stage hands over under cover.** The next stage's first frame hides the previous stage's last particles (Love: the whiteout covers the thinned charge). Never end one stage completely and then start the next from nothing.
6. **Motif.** One identity shape that appears in the charge and breaks apart in the climax (Love's heart). It is what players remember and how they recognise the ultimate next time.
7. **Budget across the timeline, not per stage.** Love peaks at ~3,400 alive during the charge (I), not at the hit. Sum overlapping stages. CARNAGE (~3,364 steady) shows what that costs over time: the figure disappears.
8. **Readable from outside.** Love is tuned for a bright scene and loses its tail on black; an ultimate must pass sky, floor and dark-map checks because it plays everywhere.
9. **A clear end.** Love is fully clear 2.9 s after the hit. End on one element (ARZIE callout, a fading ring) and then nothing; never a slow 10 s haze.

## Zone-sized stages: scale the density, not only the size (1.1.0)
A stage that fills a zone of 20 studs radius or more (a storm over an arena, a domain, a charged floor) is not a
small effect with a bigger `Size`. The blind trial's ultimate (package 1.0.0, 2026-12-05) kept its timeline to the
frame and was fair to play, and scored 58: its zone-sized phases were one or two thin layers each
(`lab:trial/TRIAL_RESULT.md` A3 and A4; sheets `evidence/trial/h1_wide_d62.jpg`, `evidence/trial/h1_player_d16.jpg`).

**The measured rule** (`../references/studies/voidstorm_vs_love.md`, authored data of both effects). VOIDSTORM is
LOVE-SKILL's ring made 1.92 times larger (radius 9.1 -> 17.5 studs). What it kept:

| Kept | Number |
|---|---|
| Carriers round the zone | 17, the same layout |
| Emitters per carrier | the same 12-emitter kit (cloud bodies at five negative LightEmission values, flipbook lightning, dust sheets): 206 emitters always on, plus 6 beams |
| Particles alive | about 3,370, against about 3,000 in LOVE's charge |
| How the population was held when the tempo changed | lifetime x 2.66 (0.70 -> 1.85 s), flipbook rate / 2.65, `Rate` / 2.2 to 4: rate times life stays |
| Dark share | 85 of 206 layers negative-LE (41 %): the darkness is the shape |
| Height | none from particles: 6 beams arching across the interior and a centre glow (size to 60). From the side it is a pancake 8 to 10 studs thick |

So: **when the zone grows, add carriers and keep the kit per carrier; when a stage slows down, multiply lifetime and
divide rate by the same factor; count rate x lifetime before and after.** A single emitter with a large `Size` and
a low `Rate` is the opposite, and it is what reads as "a ring of puffs seen from below".

What the trial's two zone-sized phases looked like beside the references (the lead's reading, not a measurement):

- **Canopy.** Ours: one flat layer of dark puffs at the top of the zone, about three quarters of the zone's width,
  with small arcs; not lit from inside; out of the player's frame most of the time. VOIDSTORM: one dense layered body
  35 studs wide with a lit interior (`evidence/trial/REF_phase_VOIDSTORM_canopy.jpg`).
- **Finisher.** Ours: about ten white bars with outlines round the zone, a flat disc, chips: "one size of detail".
  LOVE-SKILL's hit: white core, flares, needles, debris and smoke in several sizes on one frame
  (`evidence/trial/REF_phase_LOVE-SKILL_wide.jpg`, `evidence/trial/h4_player_slow_from_4_20.jpg`).

Checks that follow are in "Quality checks" below and in `../testing/visual-review.md` section 5b. The canopy and
the finisher that the revision of the sixth demo built are the next section.

## Storm cell, zone finisher, charged ground (tested, not at reference level; written from build 6 in pass 2b, brought to the final build 8 in pass 2c)
Source: the sixth demo, "Tempest Verdict", a storm over a zone of radius 20 studs with its cloud at 30 studs
(functions `canopy`, `bolt`, stages `LOCKED`, `VERDICT`, `VHEART`, `VHEARTIN`, `GROUND` in `examples/DemoUltimate.luau`,
build 8; build 6 as it was: `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r6_frozen.luau`). Page with every board and
the before / after pairs: `examples/DemoUltimate.md`; scorecard `evaluation/scorecards/DEMO-ULTIMATE.md`. Numbers are
the module's unless marked. **Result:** the lead's review went 70 (build 6) -> 74 (build 7) -> **76 (build 8, the
last round); target 90 not reached** (the trial's ultimate: 58). The cell against VOIDSTORM raised no pair flag in any
round. The finisher against LOVE-SKILL lost no hot cores and hard edges in build 7; **no sparkle in the hit window
counts as standing on build 8**, and against MAINEXP it stands by a hair. Not the odd one out on any line-up row since
build 7. The tables below are build 6's recipe; what builds 7 and 8 changed follows them ("What builds 7 and 8
changed"), and the closing check table gives each build's state.

**The storm cell is a body built from sectors, lit from inside.**

| Part | Where | What it carries (per second, at full strength) |
|---|---|---|
| 6 sector carriers | 17 x 3 x 17 parts on a circle of radius 12 at the cloud's height, each turned so its Front is the tangent | Body: cumulus sprite (ref pack `619393574`), Rate 6.5, life 1.9 to 2.5 s, Size 5.5 -> 8.5 -> 10, speed 2.2 to 3.6 along Front (the cell turns), LE -0.8, Brightness 5. Puff: cloud sprite (`8187308218`), Rate 4, life 1.5 to 2.1 s, Size 4.5 -> 8.5, LE -0.7 |
| Heart | 18 x 2 x 18 at the centre, 1 stud higher | Rate 9, Size 6 -> 10.5, the two darkest slates, ZOffset -1: closes the middle |
| Inner light | 26 x 2 x 26 inside the cloud | glow (`5076152048`) Rate 11, life 0.14 to 0.34 s, Size 9 -> 15 -> 11, LE 1, ZOffset 1; arcs (4x4 loop `13390196434`, 10 fps) Rate 22, life 0.25 to 0.5 s, Size 10, Brightness 9, ZOffset 3.5; forks (4x4 random `12800312727`) Rate 6, life 0.12 to 0.24 s, Size 14, ZOffset 4 |
| Rim (full strength only) | a Disc of 2.1 x the zone radius | highlights Rate 10 at LE -0.25, wisps Rate 12 |
| Skirt and eave | 7.5 and 1 studs under the cloud, Disc, Surface, Inward | hanging cloud Rate 26; rain spindles Rate 120, life 0.55 to 0.68 s, acceleration -125 (`VelocityParallel`), 12 gold ones |
| Belly light | one `PointLight` under the cell | Range 30, peak 0.55 |

- **Dark is the body, light sits in front of it by `ZOffset`.** Cloud layers at LE -0.7 to -0.8; the glow at
  ZOffset 1, arcs at 3.5 and forks at 4 read as light inside the cloud, not on it.
- **Two strengths from one function:** the gathering stage runs every rate at 0.45 without the rim; the locked
  stage at 1 with it. Rates scale, lifetimes stay.
- **Against VOIDSTORM** (builder's `pair_metrics`, steady 1.2 s, ours / reference): cover 43 % / 21 %, motion
  2.08 / 1.42, twinkle 25.3 % / 8.4 %, contrast 3.47 / 2.13, no flag
  (`evidence/demos/DEMO-ULTIMATE/d6b13_pm_pair_void_steady.jpg`, `evidence/demos/DEMO-ULTIMATE/d6b13_pair_void.jpg`). The contrast number is
  the highest of the pair: the cell is harder-edged than the reference's.

**The finisher is a trunk and side bolts at uneven places and delays.** A ring of equal bolts on one cue read as
"bars round the zone" in the trial.

- Trunk: one bolt (`lightning.md`, "Drawn strike") of width 16 and 0.3 s from 3 studs above the cloud to the
  centre, a white core beam on it for 0.07 s (width 5.5, LE 1, Brightness 3), three branches (widths 4 to 5,
  delays 0.01, 0.05, 0.09 s).
- 12 side bolts, each `{ x, z, width, delay }`: radius 7.6 to 18 studs, widths 5 to 8, delays 0 to 0.12 s, no two
  alike, 0.22 s long, their tops at half the foot's offset (they lean out from the cell). Dark partner on every
  second one. Tiers: six at tier 1, four at tier 2, two at tier 3.
- Five after-strikes inside radius 12 at +0.34, +0.58, +0.86, +1.2 and +1.6 s, widths shrinking 4.6 -> 2.8: the
  aftermath keeps a beat.
- Centre: white glow (two particles, life 0.08 to 0.11 s, Size 9 -> 15), flare Size 21 -> 2 in 0.14 s, a soft glow
  Size 6 -> 20 -> 24 over 0.4 s, 48 streaks (speed 60 to 118, drag 8), a dust wave of 30, glints (below).
- Light: Range 38, peak 3, In 0.015, Hold 0.05, Out 0.28, and a second one above (Range 50, peak 1.2, Out 0.7).
- The cell breaks in the same cue: 22 + 34 burst puffs, then three thinning windows of the body (rates 16, 9, 4
  over 0.7, 0.7, 0.6 s) so the cloud leaves in steps, not at once.

**The floor shows the exact edge.** A decal on `disc_planar` draws its outer line at a fraction of the mesh radius;
scale the mesh by `r / fraction` and the line sits on the zone's edge. The builder's fractions (measured on the
textures, `references/texture-design.md`): `court_ring` **0.90**, kit `shockwave_ring` band **0.82**, the reference
ring `16877946118` **0.65**, `lichtenberg_a` / `lichtenberg_b` arms to **0.94**. The finisher's shock band grows
0.3 -> 1 of that scale in 0.22 s (`outQuint`) and stops on radius 20 exactly.

**Charged ground afterwards** (radius 12, a loop): a shade disc (Alpha 0.66), a band at 0.82, two floor figures
turning against each other (`lichtenberg_b` Spin 9, `lichtenberg_a` at 0.92 of the radius Spin -14), the toothed
ring Spin 12, a light of range 1.6 x radius. Two counter-turning figures read as crawling charge; one turning
figure reads as a spinning sticker.

**What builds 7 and 8 changed** (rounds 2 and 3; boards in `evidence/demos/DEMO-ULTIMATE/`, every one against the
previous build in the same recording):

- **The storm in the player's frame (build 7).** A cell at 30 studs is above a player's frame at the zone. A low
  belly deck at y 23.5 (dark cumulus), forks hanging from it, nine rain veils (fog-strip beams from y 24 to 25 down to
  y 9.5 to 11.9) and veil rain put the storm into the top of the frame from the caster's camera and at the zone,
  with nothing below y 9.5 before the finisher; all of it breaks on the finisher's cue (`d6c07_storm_player.jpg`,
  `d6c08_storm_caster.jpg`; before: `d6b13_player_hit.jpg`). The veils are still faint from the caster's frame.
- **The belly's light (build 8).** Flat lit patches on the deck read cut-out in daylight. What worked: soft glows
  graded by radius (pale middle, gold ring, amber rim) drawn **just in front of** the deck, with dark puffs of the same
  cloud in front of them; every strike lights the belly above it twice. Light placed behind the deck did not show at
  all (`d6d13_f6_belly.jpg`).
- **The finisher's heart (builds 7 and 8).** In layers, white core, pale gold, amber, cooling over 0.22 to 0.45 s,
  with rays and a lens ring behind it, a cluster glow behind the bolts and a light pool on the floor (white-hot of the
  hit window 3.5 -> 8.3 %, `d6c18_duo.jpg`). Build 8 put a drawn body in front of the white: MAINEXP's fireball and
  curl books driven with MAINEXP's recipe (deep orange tint at `Brightness` 13 and 11, so bright cells clip to white
  and the creases stay orange), an edge and streaks leaving it. **It reads at 34 studs on dark and not at 60 studs or
  in daylight**, where the heart stays a mottled white mass (`d6d11_f1_heart_zoom.jpg`, `d6d15_lineup_scale.jpg`). A
  pale tint at low `Brightness` turned the book olive (`d6d01_f1_heart.jpg`); the body behind the glow showed nothing.
- **The first 0.25 s as many brief shapes (build 8).** A held heart is one picture for a quarter second where the
  references show many short events. Staggered by one to three frames round the heart: a foot pop per side bolt (side
  bolts re-timed 0 to 0.22 s), three gold spike bursts at 0 / 0.07 / 0.14 s (LOVE-SKILL's numbers), six circles of
  popping jagged stars over the zone's outer half and against the cloud, five far-ray bursts, 16 drawn debris shapes.
  Every frame of a 60 fps strip now differs (`d6d12_f2_strip_a.jpg`); twinkle of the window rose from 4.4 to 6.0 % to
  13 to 14 %, and the flag is still counted as standing (`lightning.md`, checks).
- **Distance-aware heart (build 8).** From inside the zone the big soft layers whited the frame out (build 7: white
  0 to +0.13 s, `d6c17_inside.jpg`). They left the finisher's template for two of their own: `VHEART` for a camera
  outside, `VHEARTIN` for a local camera nearer than 17 studs to the heart (about 0.6 of the size, shorter, more
  transparent, behind the characters, no halos, far rays, star bursts or cluster glow), picked once per client on the
  finisher's frame. Characters read on the hit frame, the floor from +0.10 to +0.17 s depending on the lens; outside
  cameras keep the full heart (`d6d05_f3_inside.jpg`, `d6d13_f3_rim.jpg`). A camera that crosses the line during the
  heart keeps its choice; a second client was not filmed.
- **Hit and miss on the finisher's frame (build 8).** Per-target layers inside a white heart are swallowed by it
  (build 7, `d6c14_react.jpg`). A `Highlight` draws through particles: per confirmed target a dark slate figure with a
  pale outline for 0.085 s, then gold fading to +0.33 s, outline gold to slate to +0.56 s, a struck-through bolt on the
  character in ink then gold to +0.45 s; nothing for a miss; destroyed with the cast (`d6d13_f4_react.jpg`). The count
  rules of `../references/mesh-vfx.md` section 9 apply (one per hit character per client).
- **The last-warning band (builds 7 and 8).** A reference ring texture that carries its own glow (16877946118) fills
  a floor band at `Emissive` 2 and above, and an arc flipbook with a glow in every frame summed to a white band at
  `Brightness` 5 to 7 (`d6c07_urge.jpg`; 1.3 reads as arcs). The clock line is now the own `hairline_ring` (no glow)
  at full strength, with a toothed wave, crawling arcs and inward sparks at 6 / 10 / 16 per second
  (`d6d07_f5_urge_zoom.jpg`). The zone's standing ring under it, a gameplay tell, is still a wide yellow band.

**Cost** (`Kit.estimate` per stage, the builder's tables; beams / emitters / peak particles; build 8 where it
changed, build 6 in brackets):

| Stage | Quality 3 | Quality 2 | Quality 1 |
|---|---|---|---|
| Gathering cell | 8 / 16 / 119 | 8 / 16 / 83 | 8 / 12 / 43 |
| Locked cell | 17 / 31 / 502 (8 / 24 / 415) | 17 / 31 / 352 (8 / 24 / 291) | 13 / 19 / 157 (8 / 14 / 134) |
| Lock-on | 0 / 4 / 116 | 0 / 4 / 82 | 0 / 3 / 32 |
| Mark | 1 / 6 / 30 | 1 / 6 / 22 | 1 / 4 / 12 |
| Strike | 8 / 12 / 56 (8 / 8 / 52) | 8 / 12 / 42 (8 / 8 / 38) | 7 / 6 / 16 (7 / 5 / 15) |
| Urge | 0 / 14 / 104 (0 / 8 / 49) | 0 / 14 / 73 (0 / 8 / 34) | 0 / 7 / 16 (0 / 3 / 4) |
| Finisher | 83 / 145 / 1084 (101 / 63 / 624) | 76 / 135 / 756 (81 / 57 / 427) | 42 / 53 / 315 (41 / 26 / 193) |
| Heart, outside / inside (build 8) | 14 / 18 / 60, 0 / 8 / 15 | 12 / 18 / 45, 0 / 8 / 12 | 2 / 12 / 20, 0 / 8 / 10 |
| Charged ground (arcs) | 0 / 11 / 133 (0 / 6 / 31) | 0 / 10 / 89 (0 / 5 / 18) | 0 / 6 / 43 (0 / 2 / 4) |

Build 6: 19 templates, 163 emitters, 145 beams, 46 mesh elements, 12 lights; build 7: 224 / 150 / 50 / 17; build 8:
21 templates, totals not counted. The finisher's beams are bolts of five or six beams each that live 0.4 s or less.
Print this table for your own effect with `Kit.estimateTable` (`../references/performance.md`). Quality sheets:
`evidence/demos/DEMO-ULTIMATE/d6b05_cur_q3.jpg`, `evidence/demos/DEMO-ULTIMATE/d6b05_cur_q2.jpg`,
`evidence/demos/DEMO-ULTIMATE/d6b05_cur_q1.jpg` (build 6), `evidence/demos/DEMO-ULTIMATE/d6c17_quality.jpg` (build 7:
quality 1 keeps heart, bolts, ring and after-strikes, with a thin storm before the hit and almost no sparkle).

**Checks, and each build's state** (the lead's reviews of the line-ups and pairs; `lab:trial/TRIAL_RESULT.md` C1, C2, C2b):

| Check | How to look | Build 6 | Build 7 | Build 8 (final) |
|---|---|---|---|---|
| A hot heart of the reference's size | pair at the hit, white-hot share against the reference's | 2.8 % against 13.8 %, flag | 8.3 % against 16.8 %, no flag | 11.2 % against 14.8 %, no flag |
| A heart with something inside it | close and line-up frames at the hit, light and dark | soft white | soft white mass | drawn body at 34 studs on dark; a white mass at 60 studs and in daylight |
| Soft light round hard shapes | pair contrast; the `HARD EDGES` flag | 3.43 against 2.43, flag | 2.82 against 2.30, no flag | 2.54 against 2.56 |
| Sparkle a camera at 60 studs sees; many brief shapes in the first 0.25 s | pair twinkle over several passes; a 60 fps strip of the window (film at 0.5x) | 6.5 % against 41.1 %, flag | 5.1 % against 31.0 %, flag; one held picture | 14.0 % against 15.3 to 43.0 %, counted as standing; every strip frame differs |
| Residue after +0.35 s | line-up frames at +0.35 and +0.9 s on light and dark | one of the two thinnest (`evidence/demos/DEMO-ULTIMATE/d6b14_lineup_light.jpg`) | holds the frame (`evidence/demos/DEMO-ULTIMATE/d6c19_lineup_dark_scaled.jpg`) | holds the frame better than MAINEXP and ARZIE-PURPLE in daylight (`evidence/demos/DEMO-ULTIMATE/d6d14_lineup_light.jpg`) |
| The storm in the player's frame | player-camera sheet of the steady stage | sky where the cell should be (`evidence/demos/DEMO-ULTIMATE/d6b13_player_hit.jpg`) | belly deck in frame, veils faint from the caster | as build 7, belly light graded |
| A tell band that is energy, not a fill | player frame of the zone edge before the finisher | a flat yellow fill | paler, teeth and arcs, still a broad glow from -0.5 to -0.15 s (`evidence/demos/DEMO-ULTIMATE/d6c21_urge.jpg`) | a hairline clock line; the standing ring under it still a wide band |
| From inside the zone | a camera inside the zone, the finisher at 1x | not filmed | white for about 0.1 s, floor from +0.25 s | characters on the hit frame, floor from +0.10 to +0.17 s |
| Hit and miss | the same view with and without a hit list | not filmed in both states | runs, cannot be told apart | told apart to +0.45 s |
| Score (lead) | | 70 | 74 | **76; target 90 not reached** |

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 6673021984 | soft glow: wide soft glow (wall 03 r1 c3) | PE | none | 1 | 0.5 | 1.5 | FC VPerp | CARNAGE, JOYBOY |
| 110017652984281 | ring: 4x4 small dotted ring frames (wall 07 r1 c5) | PE | 4x4 OneShot | 0.50 | 3.1 | 20.0 | VPerp | CARNAGE, LOVE-SKILL |
| 13387960381 | hard glow / core: hard-edged white disc (wall 07 r2 c6) | PE | none | -5 NEG(4) | 5 | 9.1 | FC FCWU | CARNAGE, LOVE-SKILL |
| 14066311352 | spark / dot cluster: 8x8 grid of tiny ticks/dots (wall 01 r1 c1) | PE | 4x4, 8x8 OneShot | 0 | 15 | 1.4 | FC VPar | CARNAGE |
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | LOVE-SKILL |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | LOVE-SKILL |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | LOVE-SKILL |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | LOVE-SKILL |
| 87970239798298 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c3) | PE | none | 1.11 | 124.2 | 6.1 | VPar | LOVE-SKILL |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
Stages and where to build them:
| Stage | Purpose | Build from | Key numbers (source) | Tier |
|---|---|---|---|---|
| Activation | the caster commits; telegraph starts | `transformations.md` (build beat) or a pose + `charge-ups.md` seed | JOYBOY 1 s window; first spark 0.05-0.08 s (Love) | 1 |
| Warning / charge | show where and when | `charge-ups.md` | 1.3-1.8 s; ring ~19 studs; windows close 0.3-0.4 s before the climax (Love) | 1 |
| Area marker | the exact danger zone | `ground-impacts.md` ring (mesh `ring_flat` for exact radius) | ring snaps to full size <= 0.1 s on its cue | 1 |
| Middle stage (option) | escalation: volley, beam, field | `multi-hit-combat.md` + `projectiles.md`; `beams.md`; `environmental.md` | volley stagger 0.3, 0.3, 0.6, 0.4, 0.2 s; at most 2 shots overlapping (ICE-BARRAGE) | 2 |
| Climax | the one biggest frame | `explosions.md` | whiteout 0.05-0.1 s, >= 30 studs; sprites 70-80; 64 layers on one cue (Love) | 1 |
| Tail | settle, show the aftermath | `explosions.md` residue band | clear 2.5-3 s after the climax | 1 |
| Callout (option) | name or brand the move | one sprite or `Kit.mesh` | ARZIE: life 1.3, rises 25 studs/s with drag 8, collapses with squash; make it larger than 5 studs to read wide (proposal). Never text on models where the game forbids it | 3 |
| Camera / feel | sell the climax | `cinematic-sequences.md` (`Kit.shake`, `Kit.fovPunch`, `Kit.flash`, `Kit.hitStop`) | no reference: proposal | 2 |

## Timing
Love (measured) and a five-stage proposal built on it:
| Stage | Love | Proposal for a 5-stage ultimate | Source |
|---|---|---|---|
| Activation | (none) | 0-0.5 s pose + seed | proposal |
| Charge | 0-1.35 s | 0.3-1.8 s | `r05_wide` |
| Dip | 1.35-1.7 s | 1.8-2.1 s | `s02b_impact_in_context_wide_1x` |
| Middle stage | (none) | 2.1-3.0 s volley (6 shots, last at +0.9) | ICE-BARRAGE stagger |
| Second dip | (none) | 3.0-3.3 s | Love dip rule |
| Climax | 1.7 s cue, white +0.05-0.10 | 3.3 s cue | `s02b` slow |
| Tail | to 4.6 s (clear +2.9) | to ~6.0 s | `r05_wide` |

Love's total: 4.6 s visible, 5.54 s authored. A five-stage ultimate lands at about 6 s; beyond ~6 s the warning-to-climax time usually exceeds the gameplay window (proposal).

## Worked authoring decision
- **Request:** "Complex multi-stage ultimate: the caster charges a void core, fires a volley of six dark bolts at the target area, then the area collapses in a final blast."
- **Gameplay need:** 2+ s of warning for the target area, a readable area marker, a climax frame for the damage tick, end by ~6 s.
- **Technique:** stage list -> Charge (`charge-ups.md` tangent-carrier ring at the caster, 1.5 s) -> Area marker (`ring_flat` mesh at the target radius, cue at 1.0 s so players see it during the charge) -> Volley (one `projectile-impacts.md`/`projectiles.md` shot template, 6 placements, ICE-BARRAGE stagger) -> Climax (`explosions.md` impact group at the target, dark-energy look from `dark-energy.md`) -> Tail and a fading floor ring.
- **Anchor / space:** caster-side stages on a root at the caster (charge, muzzles); target-side stages on a root at the target point (marker, impacts, climax); both world-space so the caster can move after release.
- **Cue timing:** one `Kit.timeline` holds every stage cue (absolute times above); each stage is a pooled template played with `Kit.spawn`; the climax cue triggers `Kit.shake` and `Kit.fovPunch` (proposal values in `cinematic-sequences.md`).
- **What the player reads at 50 studs:** a dark swirl at the caster for 1.5 s, a violet ring appearing on the floor around them, six bolts landing in that ring one by one, a pause, one huge violet-white flash filling the ring, dark smoke clearing within 3 s.
- **Inputs a future artist changes:** stage list (drop the volley for a shorter ult), charge length (warning time), marker radius (gameplay), volley stagger (rhythm), climax scale, tail length, motif sprite, global hue (`Kit.retint` per stage template), quality (`opts.quality` per spawn; Tier 3 layers drop first).
- **When another technique fits better:** a single-target finisher on a combo -> `multi-hit-combat.md` finisher; a field that lasts 10+ s -> `environmental.md` (CARNAGE) with bursts on co-prime timers; a pure transformation -> `transformations.md`.

## Adaptations
- **Tested (reference):** three-phase staging with a dip (Love); a barrage from one shot (ICE-BARRAGE); a callout ending (ARZIE).
- **Tested (kit, KitSelfTest):** `Kit.spawn` pooling with 5 overlapping instances, hard cancel cleanup, `Kit.loop` stop and fade, `Kit.fovPunch` and `Kit.flash` returning to rest. Also in KitSelfTest: `Kit.hitStop` (slows particles, holds mesh elements, restores), `Kit.shake` on a fixed camera (bounded, returns exactly), `Kit.resetFeel`. `Kit.timeline` is not in KitSelfTest; it drives `templates/runtime/SequenceEffect.luau`, whose stages fired in order at 0.00 / 0.90 / 0.96 / 2.10 / 3.80 s in a Play test, with cancel during the sustain stage and a slow-motion run.
- **Proposed, untested:** five-stage sequencing with a second dip; area marker shown during the charge; camera work; budget of the summed stages.
- **No direct example:** an ultimate with caster animation and camera tied to the effect. The nearest evidenced technique for animation sync is CHARA-COMBO (cues on the fastest blade frames, `slashes.md`); the part that still needs testing is the whole sequence on a moving camera.

## Build sketch with VFXKit
Sketch, not yet run in Studio. Each `*Template` is a finished root from its category file.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)

-- prewarm everything so no stage clones on its cue frame
Kit.prewarm(chargeTemplate, 1); Kit.prewarm(markerTemplate, 1); Kit.prewarm(shotTemplate, 6); Kit.prewarm(climaxTemplate, 1)

local live = {}
local function spawn(t, cf) local h = Kit.spawn(t, cf); table.insert(live, h); return h end
local ult = Kit.timeline()
	:at(0.0, function() spawn(chargeTemplate, caster.CFrame) end)          -- windows end at 1.5 s
	:at(1.0, function() spawn(markerTemplate, target) end)                 -- ring_flat mesh at the gameplay radius
for i, d in ipairs({ 0, 0.3, 0.6, 1.0, 1.3, 1.5 }) do                    -- volley, irregular stagger
	ult:at(1.8 + d, function() spawn(shotTemplate, target * CFrame.new(math.cos(i) * 8, 0, math.sin(i) * 8)) end)
end
ult:at(3.3, function()                                                     -- climax: one cue for the whole group
	spawn(climaxTemplate, target)
	Kit.shake(0.8, 0.4); Kit.fovPunch(-6, 0.04, 0.35)
end)
local h = ult:play()

local function cancelUlt()                                                 -- interrupt: stop queued stages and live ones
	h:Cancel()
	for _, s in ipairs(live) do s:Cancel(false) end                        -- false = let particles finish
end
for _, t in ipairs({ chargeTemplate, shotTemplate, climaxTemplate }) do
	print(t.Name, Kit.estimate(t).peakParticles)                         -- sum the stages that overlap
end
```
The stage times, shake and FOV values are proposals; the volley stagger follows ICE-BARRAGE's pattern, compressed.

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Every stage at full intensity | no escalation; the climax looks like more of the same and the ability feels long |
| No dip before the climax | players cannot time a dodge; the hit has no impact |
| Stages end, then the next starts from nothing | dead frames between stages; the sequence feels stitched together |
| Area marker only at the climax | damage arrives with no readable zone |
| Particle budget per stage only | frame drops during overlaps (charge + volley + marker) |
| Tail of 5+ s | the arena stays blocked; the next round of play cannot start |
| Climax at the caster's camera only (cut-in, screen effects) | other players see a much weaker or confusing version |
| Clones made on the cue frame | a hitch on the climax frame; use `Kit.prewarm` |
| No cancel path | a stunned caster keeps firing the remaining stages |
| Stage cues on `Kit.timeline` while the caster's animation can be hit-stopped | stages drift away from the caster's poses; cues tied to the body use `Kit.syncToTrack` |
| No Tier marks on stage layers | quality 1 drops nothing and the busiest overlap stays at full cost |
| A zone-sized stage built as one big emitter (blind trial) | a thin ring of puffs, from the player's camera almost nothing; use carriers round the zone with a kit per carrier and count the population ("Zone-sized stages") |
| A finisher in one size of detail (blind trial) | reads as a placeholder (bars and a disc); LOVE's hit has a core, flares and needles, debris and smoke on the same frame |
| Hero bolts or bars from Parts under a `Highlight` (blind trial) | flat signs, at range only outlines; rubric criterion 5 stays capped at 6 (`lightning.md`, "What the trial showed") |

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| Stage list written; each stage maps to a category file and has its own texture families | Artistic direction |
| Each stage larger or more intense than the previous; climax frame is the global maximum | Shape and silhouette, Timing and impact |
| Dip of 0.3-0.4 s before the climax visible in a capture | Timing and impact |
| Area marker readable from an outside camera at 50-80 studs before the climax | Shape and silhouette |
| No dead frame at any stage hand-over (0.25x capture of each boundary) | Timing and impact, Motion |
| Clear within ~3 s of the climax; `workspace.VFXKit_Live` empty | Technical quality and optimisation |
| Summed live particles at the busiest overlap within budget; quality 1 still reads | Technical quality and optimisation |
| Reads on sky, grey floor and dark map | Colour and lighting |
| Replay while playing and cancel mid-stage both clean up | Technical quality and optimisation |
| **Each phase holds next to its reference at the zone's real size** (1.1.0): one phase board per phase, ours filmed at the zone's real radius from the spectator distance, against the reference of that phase; ours is not the simpler picture in any row | Layering and depth, Texture and mesh quality |
| Zone-sized body (1.1.0): carriers and emitters per carrier counted and written beside VOIDSTORM's 17 x 12; rate x lifetime of the body stated; the body is seen from the player's camera, not only from above | Layering and depth, Shape and silhouette |
| Finisher (1.1.0; inferred from LOVE's hit, not a measured threshold): at least three sizes of detail on the climax frame (a core, mid shapes, fine debris or sparks), named in the layer table with their sizes | Layering and depth, Timing and impact |
| The marker pass was filmed before the review recordings (`../testing/capture-workflow.md` section 3) | Technical quality and optimisation |

## Combines with
| File | Hand-over |
|---|---|
| `charge-ups.md` | stage 1-2; windows close 0.3-0.4 s before the next big cue |
| `transformations.md` | an opening form change; the cover frame can be the activation |
| `multi-hit-combat.md`, `projectiles.md`, `projectile-impacts.md` | a volley middle stage |
| `beams.md` | a channelled middle or climax stage |
| `explosions.md`, `ground-impacts.md` | the climax and area marker |
| `environmental.md`, `vortexes.md` | a field or domain that stays during the stages |
| `cinematic-sequences.md` | camera, hit-stop, screen flash; caster's view vs everyone else's |
| `combining-categories.md` | general rules for joining categories; this file is the ultimate-specific version |
