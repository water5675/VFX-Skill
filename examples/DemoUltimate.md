# DEMO-ULTIMATE: Tempest Verdict (a storm ultimate)

The first version of this effect came from the blind trial of 1.1.0: an agent with only the frozen package 1.0.0 and
no help built it (build r5: its builder's claim 66, the lead's score 58, the odd one out in every phase of the
line-up), and that result is recorded in `lab:trial/TRIAL_RESULT.md` part A with the untouched module
`lab:trial/handoff_original/TempestVerdict.luau`. Everything below is the three revision rounds made afterwards
**with** help (the lead's fault lists, the reference place beside the effect, uploads), so it says nothing about what
the package does alone.

Status: **BUILD 8** (round 3, 2026-12-05, the last round). Module `examples/DemoUltimate.luau` (`KEY = "DEMO-ULTIMATE"`,
`ORDER = 6`, `BUILD = 8`, `LIFECYCLE = 2`; 167,600 bytes, sha256 `f0915f04fc6fd29f...`, the same as the source the
builder installed and as `lab:demos/src/DemoUltimate.luau`), 21 templates `DEMO-ULTIMATE-<STAGE>` in
`ReplicatedStorage.VFXSkill.Effects`. In the runtime asset 78147062732539 since revision 166.
Scorecard: `../evaluation/scorecards/DEMO-ULTIMATE.md`. **Lead's review 76, builder's claim 77, target 90 not reached:
not at reference level.** Builder's record: `lab:demos/records/DemoUltimate.md`.
Boards named on this page without a folder are in `evidence/demos/DEMO-ULTIMATE/` (copies of
`lab:captures/demos/DEMO-ULTIMATE/`, where every other batch, the films and the builder's tools stay).

| Build | When | Builder's claim | Lead's review | Line-up (lead, non-builder) |
|---|---|---|---|---|
| r5 (blind trial) | before 09:50 | 66 | 58 | the odd one out in every phase |
| 6 (round 1) | 09:56 to 11:05 | 74 | 70 | not the odd one out at the hit; one of the two thinnest pictures at +0.35 and +0.9 s |
| 7 (round 2) | 11:08 to 12:10 | 77 | 74 | not the odd one out in any row on either board |
| 8 (round 3, final) | 12:16 to about 13:00 | 77 | **76** | not the odd one out in any row; holds the daylight tail rows better than MAINEXP and ARZIE-PURPLE |

## Entry points, playback and reset

| Call | What it does |
|---|---|
| key **6** in `client/DemoRunner.luau` (R = reset, Q = quality 3 -> 2 -> 1), or `_G.VFXDemo.play("DEMO-ULTIMATE")` | `Fx.play` with the runner's quality. The lead ran it this way in the demo place for build 6 and build 7 (every cue on the clock, nothing left after the cast and after `reset()`); build 8 was cast once in a clean place from revision 166 (`lab:trial/TRIAL_RESULT.md` C1, C2, C2b) |
| `Fx.play(opts) -> cast` | The whole ability with test data on `Workspace.VFXDemoStage`: zone centre `Fx.ZONE_AHEAD` = 36 studs in front of the stage `Caster`, three marks and six dummies at `Fx.TEST`, two covers, all in its own model `Workspace.TempestVerdictProps`. Returns the cast with `duration` (8.2 s / speed) and `Cancel(self, hard)`: before 1.0 s it is the ability's own cancel (ash fizzle, gone within 0.8 s); later, or `hard = true`, the copy is removed at once. No stage and no `opts.centre`: a warning and a dead handle, never an error. **Replay** = call it again; copies may overlap |
| `Fx.demo(opts)` | The same without the handle: `quality`, `speed`, `feel`, `elapsed` (late join), `cancelAt`, `noHits`, `noMarks`, `markLate`, `offset` (a second copy elsewhere), `caster = false` (no gesture), `props = false`, `centre`, `origin`, `heart = "in"` / `"out"` (force the heart template), `onCue` |
| `Fx.reset()` | Removes every copy at once, the props, and the camera feel. The props also go 1.2 s after the last copy ends |
| `Fx.cast(args)`, `cast:mark(i, pos)`, `cast:strike(i, hits, pos?)`, `cast:verdict(hits)`, `cast:cancel()` | The game's calls (module header): the server owns the gameplay, every client plays the cast on one clock anchored to the server's cast time (`elapsed`). A strike lands 0.70 s after its nominal mark time and the Verdict at 4.40 s whatever arrives late: lateness compresses the lead-up, never moves a hit. `mark` ignores an index outside 1..3 or a nil position |
| `Fx.build(force?)`, `Fx.preload()`, `Fx.estimate(q)`, `Fx.active()`, `Fx.gesture()`, `Fx.capture` | Templates (Edit mode or client; rebuilt when `BUILD` differs), `Kit.preload` of every template, `Kit.estimate` per template, live copies, the hand-keyed cast clip, the capture block for `VFXCapture.film` |

**Where to stand.** The Warden is the stage `Caster` facing -Z; the zone (radius 20) covers 16 to 56 studs in front of
her, so she stands outside it with the court and the storm in view. The cameras the effect was judged from: the
Caster's frame (16 back, 5 up, FOV 70), a player at the zone, wide at 62 studs, and inside the zone (a lens 8.8 to
14 studs from the centre). Not checked by the builder: where the demo place spawns the player (assumed: at the
stage, looking down -Z; if elsewhere the zone is still 36 studs along the Caster's facing).

## Use and context

### Use card

| | |
|---|---|
| What it is | The Warden's ultimate: a storm court called over a zone of radius 20, three marked ground strikes, the Verdict over the whole zone, then charged ground of radius 12 |
| Who sees it | The Warden (own view), players inside the zone (16 back / 5 up, FOV 70), bystanders at 40 to 80 studs |
| What it must tell | Where the zone is (edge exactly at r 20), when it locks (1.00 s), where each strike will land (mark 0.70 s before), that the Verdict is coming (urge from 3.20, seal dropping from 4.00), when it lands (4.40), which ground is still live (r 12 until 7.40), when it is safe (nothing left by 8.20) |
| How often | Once per long cooldown: it may use 8 s of screen time and one strong flash |
| Limits kept | No camera takeover; nothing dense or opaque at character height before the Verdict (nothing below y 9.5); no full-screen white in the default frame at the rim or outside; own character and the r 12 edge readable by 4.65 s (build 7: `d6c21_final_player_b.jpg`, `d6c07_player_hit.jpg`); from inside the zone (build 8) characters readable on the hit frame, the floor from +0.10 to +0.17 s depending on the lens; cover up to 5 studs; no text or runes; three quality levels |
| Colours | Gold lightning (white only in the core), slate-blue cloud and smoke, never purple. Gold = live, slate = spent |
| Swap test | The court ring with inward teeth, the Lichtenberg floor figures and the storm cell turning over the zone belong to this ability, and the timing is the Warden's clock: it would not fit another caster unchanged |

### Reactions

| Varies | States or range | What changes | What stays | Input |
|---|---|---|---|---|
| Strike marks | three, each 0.70 s before its strike | a charged patch grows on the floor with a clock fill, sparks crawl inward, a leader thread falls from the cloud; then the drawn strike lands on the mark | the clock | `cast:mark(i, pos)` |
| Hit list | per character: hit / not hit | **build 8:** a confirmed target gets one `Highlight`: a dark slate figure with a pale outline for 0.085 s, then gold fading to +0.33 s, outline gold to slate to +0.56 s (0.7 of that on a strike); a struck-through bolt on the character in ink, then gold to hot, to +0.45 s; slate crackle after the gold. Nothing is made for a target that was not hit (`d6d13_f4_react.jpg`). Build 7: both rows ran but looked the same on the hit frame (`d6c14_react.jpg`) | everything else | `cast:strike(i, hits)`, `cast:verdict(hits)` |
| Camera inside or outside | local camera nearer than `Fx.INSIDE` = 17 studs to the heart, or not | inside: template `VHEARTIN` (about 0.6 of the size, shorter, more transparent, behind the characters, no halos, far rays, star bursts or cluster glow); outside: `VHEART`. Chosen once per client on the Verdict frame | the bolts, the floor, the cloud | `Fx.INSIDE`, `opts.heart` |
| Cancel in the call | before 1.0 s | zone fizzle and hand fizzle, gone within 0.8 s | | `cast:cancel()` |
| Late join, late marks | `elapsed`, a mark that arrives late | the lead-up plays compressed; a join at 5.0 s gets only the charged ground | hit times | `elapsed`, `mark` timing |
| Quality | 1, 2, 3 | quality 1 keeps heart, bolts, ring and after-strikes, with a thin storm before the hit and almost no sparkle; 2 is close to 3 (`d6c17_quality.jpg`, build 7) | the clock and the tells | `quality` |
| Feel | on / off | local shake and screen lift | | `feel` |

### Direction, and what differs from the references
The direction (module header): a storm cell the Warden calls over a court. The cloud is the body (slate, lit from
inside by its own gold arcs), the bolts are drawn light (own strips with a hot core and a gold falloff, a new shape
every few frames), the floor answers with a branching discharge figure, and the Verdict is the sky coming down inside
the ring: a trunk and a dozen bolts leaning into the heart of the cell, never a fence of posts on the edge.

| Axis | Nearest references | Tempest Verdict | Different? |
|---|---|---|---|
| Silhouette and motif | VOIDSTORM: one continuous drawn cloud ring; LOVE-SKILL: a hit that throws many separate drawn shapes out to about twice its core's width; MAINEXP: one drawn fireball | a toothed court ring, Lichtenberg floor figures, a six-sector cell turning over the zone, a trunk with 12 leaning side bolts | yes |
| Texture families | each reference's own sheets | nine own textures (bolt strips, floor figures, court ring, ring halo, hairline ring); cloud, arcs, smoke and sparkle from the place; **the heart's drawn body (build 8) is MAINEXP's fireball and curl books driven with MAINEXP's recipe** | partly |
| Motion | single bursts (LOVE-SKILL, MAINEXP), a steady turning ring (VOIDSTORM) | the cell drifting round, rain, marks crawling inward, three stroke shapes per bolt, a heart that cools white to pale gold to amber, after-strikes, gold rain shed in thinning windows | yes |
| Timing structure | one hit | an 8.2 s clock: call, lock, three marked strikes, urge, seal, Verdict, charged ground, release | yes |

The share of layers taken from one reference was not counted (the builder did not count it; this pass did not either).

## Layers (BUILD 8)

21 templates. The table is the builder's build-7 layout with the round-3 changes written in.

| Stage | When | What it is made of |
|---|---|---|
| CALL | 0 - 1.0, at the Warden's hand | hand glow + dark partner, star, arcs, sparks drawn in from a shell, a jagged thread up to the sky, light |
| CALLEND | 1.0 | a thin drawn bolt into the raised hand, flare, light |
| PENDING | 0 - 1.0, zone | court ring (`court_ring`) drawing in quietly + ink edge, the storm at 45 %, gathering wisps, first arcs, edge sparks |
| LOCK | 1.0 | ring flash, wave, sheet flash in the cloud, forks, a curtain of rain at the rim, sparks, light |
| LOCKED | 1.0 - 4.4 | shade + band + court line turning with a soft halo (`ring_halo`), faint floor figure, the storm cell (six sectors drifting round: body, puffs, highlights, wisps, inner glow, inner arcs, forks, skirt, rim rain, drizzle); for the player's frame a low belly deck at y 23.5 with forks hanging from it, nine rain veils (fog-strip beams down to y 9.5 to 11.9) and veil rain. **Build 8:** the belly light is soft glows graded by radius (pale middle, gold ring, amber rim) just in front of the deck with dark puffs of the same cloud in front of them (`BellyFront`), where build 7 had flat lit patches |
| SEALWAIT / SEAL | 1.0 - 4.4 | the seal ring waiting at y 30, then ring + figure + dark sheet + streak tail falling on the clock from 4.00 |
| MARK | 0.70 s before each strike | shade, band, charged patch growing, ring edge with a clock fill + ink, sparks crawling inward, patch arcs, dark fog, a leader thread from the cloud, light |
| STRIKE | 1.80 / 2.50 / 3.20 | the drawn bolt (`categories/lightning.md`, "Drawn strike") + two branches, hit disc and edge, floor figure gold then slate scorch, foot flare / glow / dark, spikes, dots, wisps, chips, light. **Build 8:** every strike lights the belly above it twice (a pale heart and an amber skirt) |
| URGE | 3.20 - 4.40 | **build 8:** the clock line on the own `hairline_ring` (no glow of its own) at full strength, growing from the centre to meet r 20 on the Verdict frame; the amber trail ring of build 7 is gone. Kept: a toothed court wave that turns and dissolves, arcs crawling round the band, sparks leaping inward in three windows (6 / 10 / 16 per second), sheet flashes and feelers, rim rain, light |
| VERDICT | 4.40 | trunk bolt (white core, wide soft aura, 3 branches), 12 side bolts graded in colour, weight and cooling time at uneven places, each with a foot flare and dots. **Build 8:** side bolts re-timed 0 to 0.22 s, each with a foot pop (a one-shot spiky sheet + a jagged star); three gold spike bursts at 0 / 0.07 / 0.14 s; six circles of popping jagged stars over the court's outer half and against the cloud; five short far-ray bursts (0.02 to 0.20 s); 16 drawn debris shapes (slate and gold). Kept: floor star, shock band to exactly r 20 with a soft halo, gold disc, floor figures, glints at two heights, sparkle, motes, dot field, streaks, sparks, chips, rocks, dust wave, dark smoke; the cloud lit through, torn and thinning in three windows; the belly deck breaking; gold rain shed in three windows (0.14 to 1.84 s); a late sparkle column (0.3 to 1.9 s); five after-strikes into the charged ground (0.34 to 1.6 s) with afterglows |
| VHEART (new in build 8) | 4.40, camera outside | the heart: white core, pale gold, amber, cooling over 0.22 to 0.45 s, rays, lens ring, cluster glow behind the bolts, light pool on the floor; **in front of it** a drawn body: MAINEXP's faceted fireball book (16860226897) and curl book (16860307403) tinted deep orange at `Brightness` 13 / 11, an edge (131918057982275, `Brightness` 10) and streaks leaving it (14817549232) |
| VHEARTIN (new in build 8) | 4.40, camera inside | about 0.6 of `VHEART`'s size, shorter, more transparent, behind the characters; no halos, far rays, star bursts or cluster glow |
| GROUND / GARCS / GEND | 4.40 - 7.40 | charged ground r 12: shade, band, two counter-turning floor figures, court edge with a soft halo, disc glow; arcs crawling over the whole disc, standing forks, embers, motes, risers, pops, lit mist; the end tell from 6.80 |
| RELEASE | 7.40 | court exhale, slate spent figure, motes, smoke |
| CANCEL / CANCELW | on cancel | zone fizzle, hand fizzle |
| HIT / HITV | per confirmed character | star, ring, dots, crawling wisps, light (HITV adds a bolt line); build 8: the `Highlight` sequence and the struck-through bolt above |

Warm-up: eight hairline `Loop` beams (one stud long, `Transparency` 0.97) keep every bolt strip in use inside the
loops that run before a bolt (function `warm`; why: `categories/lightning.md`, "Drawn strike", defect).

Template totals: build 7: 19 templates, 224 emitters, 150 beams, 50 mesh elements, 17 lights (build 6: 163 / 145 / 46 /
12; the trial's r5: 46 / 48 / 86 / 5). Build 8's totals were not counted; its two new templates and six changed ones
are in "Budget" below.

## Timing

Measured with `onCue` at speed 1 on build 6; builds 7 and 8 checked at speed 4 in every state test (13 cues on the
clock each time, the lead's casts of builds 7 and 8 too).

| Cue | Brief | Observed (build 6) |
|---|---|---|
| locked | 1.00 | 1.004 |
| mark 1 / 2 / 3 | 1.10 / 1.80 / 2.50 | 1.101 / 1.804 / 2.503 |
| strike 1 / 2 / 3 | 1.80 / 2.50 / 3.20 | 1.805 / 2.504 / 3.202 |
| urge | 3.20 | 3.201 |
| seal | 4.00 | 4.004 |
| Verdict | 4.40 | 4.403 |
| end tell | 6.80 | 6.801 |
| safe (charged ground ends) | 7.40 | 7.403 |
| done (nothing left) | 8.20 | 8.204, `Fx.active() == 0`, container empty |

Inside the Verdict (build 8): side bolts 0 to 0.22 s, spike bursts 0 / 0.07 / 0.14 s, ray bursts 0.02 to 0.20 s,
the white heart 0.22 to 0.26 s cooling to amber by 0.45 s, gold rain 0.14 to 1.84 s, after-strikes 0.34 / 0.58 / 0.86
/ 1.2 / 1.6 s (widths 4.6 down to 2.8).

**Gesture** (`Fx.gesture()`, hand-keyed `VFXAnim` clip, 5.7 s): anticipation crouch 0.13, snap up with overshoot
0.25, settle 0.38, rooted call to 0.94, dip and punch on the lock 1.04, a small chop on each strike, wind-up 4.3,
release on the Verdict 4.40, follow-through 4.52, settle 4.9, idle 5.7. Hip, knee and ankle bend together so the feet
stay planted; the pose is restored on cancel and reset (joint offset 0.000). No generated or catalogue animation.

## Capture setup

- **Cameras.** Wide at 62 studs (line-ups, every column the same, bare effect); the stage Caster's frame (16 back,
  5 up, FOV 70); a player at the zone; inside the zone (a lens 14 studs from the centre in round 2, 8.8 studs from
  the heart in round 3); a close camera at 34 studs on the heart; **under the cloud** (y 15.5, FOV 112, looking down)
  for the edge against stud markers, because a plan camera above sees only the cloud until the Verdict.
- **Backdrops.** Dark first for anything with additive beams (round 1 found its slab defect only there), then the
  place's daylight; light for line-ups.
- **Matched before / after.** The previous build frozen as a second module with its own template key and props name
  (`DEMO-ULTIMATE-R6`, `DEMO-ULTIMATE-R7`; `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r6_frozen.luau`,
  `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r7_frozen.luau`), played in the
  same recording either side by side (+56 studs X) or as a second pass. Round 3 also froze working states per fault,
  so one Play session filmed several states.
- **Pair shots.** One recording per reference with a bare frame; the previous build as a control pass beside the
  same reference in the same recording (the reference's own numbers move between takes). Boxes as fractions of the
  frame, recovered from round 2's result files into `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r3/pm_run.py`:
  LOVE-SKILL hit window ours 0.25,0.33,0.49,0.72 / reference 0.54,0.33,0.78,0.72; LOVE-SKILL 0 to 0.8 s ours
  0.24,0.15,0.5,0.7 / reference 0.53,0.15,0.79,0.7; MAINEXP ours 0.22,0.3,0.52,0.78 / reference 0.57,0.3,0.87,0.78;
  VOIDSTORM ours 0.23,0.15,0.49,0.7 / reference 0.5,0.15,0.76,0.7.
- **A 60 fps strip** of the hit window is a film at `speed = 0.5` (the capture is 30 fps): `d6d12_f2_strip_a.jpg`.
- **Frame rate.** Round 3's films ran at about 40 frames per second (the PC was in use); its pair numbers rest on
  thinner sampling than round 2's.
- **Frames by cue.** The standard peak sheet picks one moment per pass; this effect has five hits in 8 s, so its
  builder cut frames by cue time (since 1.1.0: `-Cues`, `../testing/capture-workflow.md` section 4).

## Sheets by phase

| Phase | Board | Build | What it shows |
|---|---|---|---|
| Whole cast | `d6d16_fullcast.jpg` | 8 | wide and player camera, 13 moments |
| Whole cast, wide | `d6c21_final_wide_a.jpg`, `d6c21_final_wide_b.jpg` | 7 | the build-7 final films at 62 studs |
| Storm in the player's frame | `d6c08_storm_caster.jpg` (Caster frame), `d6c07_storm_player.jpg` (at the zone), `d6c21_final_player_a.jpg` | 7 | the belly crosses the top of the frame; nothing below y 9.5; the veils faint from the Caster |
| Belly light | `d6d13_f6_belly.jpg` | 7 against 8, daylight | graded glows round the forks and under strikes, no flat patch; subtle from 62 studs |
| Zone edge r 20 | `d6c18_under.jpg` | 7 | the court line meets the inner ends of white stud bars at r 20 |
| Urge | `d6d07_f5_urge.jpg`, `d6d07_f5_urge_zoom.jpg` | 7 against 8 | a crisp pale clock line with ticks; the standing court ring under it is still a wide yellow band |
| Verdict, heart | `d6d11_f1_heart_zoom.jpg` | 8, dark, 34 studs | cells, creases and a gold edge arc from +0.07 s |
| Verdict, first 0.25 s | `d6d12_f2_strip_a.jpg`, `d6d12_f2_strip_b.jpg` | 7 against 8, 0.5x | every frame differs on build 8 |
| Verdict from inside | `d6d05_f3_inside.jpg`, `d6d13_f3_rim.jpg` | 7 against 8 | characters readable on the hit frame; floor from +0.10 to +0.17 s |
| Reactions | `d6d13_f4_react.jpg` | 8 | hit row: dark figures at 0 and +0.03 s, gold at +0.10 s, struck-through to +0.45 s; no-hit row: bare dummies |
| Tail | `d6c06_tail.jpg`, `d6c05_close.jpg` | 7 | gold rain, sparkle, after-strikes, the charged ground |
| Charged ground r 12 | `d6c14_plan.jpg` | 7 (GROUND and GARCS hash the same on build 8) | the ring meets cyan stud bars at r 12 |
| Quality 1 and 2, side | `d6c17_quality.jpg` | 7 | see Reactions |
| 0.25x | `d6c18_slow.jpg` | 7 | |
| First cast of a fresh session, dark | `d6c08_first_cast.jpg` | 7 | no slab on the first bolts, no preload |
| Line-ups | `d6d14_lineup_light.jpg`, `d6d15_lineup_dark.jpg`, `d6d15_lineup_scale.jpg` | 8 | ours, LOVE-SKILL, MAINEXP, ARZIE-PURPLE, VOIDSTORM at hit + 0.03 / 0.12 / 0.35 / 0.9 s, 62 studs, bare effects |

## Revision history

### r5 (the trial) to build 6, round 1

Before: `d6a01_b5_wide.jpg`, `d6a01_b5_player.jpg`. After: `d6b16_final_wide.jpg`, `d6b16_final_player.jpg`. The
hit frame side by side: `d6b_before_after_hit.jpg` (cell 1 = r5: rod Parts under a `Highlight` and a ring of posts;
cell 2 = build 6).

| Step | What changed | Boards |
|---|---|---|
| r0 | Every stage rebuilt on the kept runtime: drawn bolts (camera-facing beams, own strips, three stroke windows, hot first frame), own bolt / floor-figure / court-ring textures, a storm cell in six drifting sectors lit from inside, the Verdict as a trunk and 12 side bolts, charged ground with figures, the hand-keyed gesture, the demo contract | |
| r1 | `Cylinder` emitters threw particles sideways: all replaced by Disc / Surface with radial motion and `Accel`; halo narrower, flash and strokes less bright (the Verdict had washed lemon-white) | |
| r2 | Storm lowered into the player's frame (body centre y 30, skirt y 22.5, rim rain, drizzle); inner arcs, forks and glow larger | `d6a04_pair_love.jpg` |
| r3 | Rain thinner and greyer; Urge fill ring on the court texture | `d6b02_lineup_light.jpg`, `d6b03_lineup_dark.jpg`, `d6b06_slow.jpg`, `d6b05_cur_q1.jpg` / `_q2` / `_q3` |
| r4 | **Found on the dark line-up:** the first bolts of a cast drew as solid white rectangles for 0.04 to 0.06 s (`d6b03_dbg.jpg`; also in daylight, `d6b04_pairs.jpg`). Worked round with the warm-up beams; cause measured later (`categories/lightning.md`, "Drawn strike", defect) | after: `d6b07_dbg.jpg` (Verdict), `d6b08_dbg.jpg` (first strike), `d6b12_pairs.jpg` |
| r5 | From +0.3 s only the charged ground was left: five after-strikes into it | `d6b12_pairs.jpg` |
| r6 | Against the pair flags DIM, NO HOT CORES, HARD EDGES, NO SPARKLE: a soft white heart under the core flare, brighter core glow, more streaks and sparks, two layers of short glints | `d6b13_pm_pair_love_hit.jpg`, `d6b13_pm_pair_main_hit.jpg`, `d6b13_pm_pair_void_steady.jpg`, `d6b13_pair_love.jpg`, `d6b13_pair_void.jpg`, `d6b13_player.jpg`, `d6b14_lineup_light.jpg`, `d6b15_lineup_dark.jpg`, `d6b14_lineup_light_scaled.jpg`, `d6b15_lineup_dark_scaled.jpg` |

Lead's review of build 6: **70** (direction 11, shape 7, motion 10, timing 11, texture 9, layering 7, colour 7,
technical 8). Line-up: at the hit not the odd one out on either backdrop; at +0.35 and +0.9 s one of the two thinnest
pictures, on the light board the thinnest. Still flagged against LOVE-SKILL in the hit window: NO HOT CORES (white-hot
2.8 % against 13.8 %), HARD EDGES (contrast 3.43 against 2.43), NO SPARKLE (twinkle 6.5 % against 41.1 %). The lead's
fault list for round 2: no hot heart and every bolt one colour and weight; hard shapes with no soft light; no sparkle
a camera sees at 60 studs; the picture thins out 0.35 s after the hit; the storm out of the player's frame; the Urge
band a flat fill (`d6b13_player_hit.jpg`).

### Build 6 to build 7, round 2

Every row against build 6 frozen as `DEMO-ULTIMATE-R6`, same camera and frame time.

| Fault (lead) | What changed | Before / after | Result |
|---|---|---|---|
| No white-hot heart; every bolt one colour and weight | heart in layers (white core, pale gold, amber) cooling over 0.22 to 0.45 s, rays and a lens ring behind it; trunk hottest with a wide soft aura; side bolts graded (near the trunk pale, thick, long hot time; outer ones gold to amber, thin, quick): `bolt()` options `color`, `cool`, `coolT`, `bright`, `flash`, `haloW`, `haloT` | before `d6c01_duo_r6.jpg`; after `d6c03_hit.jpg`, `d6c03_close.jpg`, `d6c18_duo.jpg` (dark, build 7 beside build 6) | white-hot of the hit window 3.5 -> 8.3 % (LOVE-SKILL 16.8 % in the same recording); NO HOT CORES gone |
| Hard shapes, no soft light | cluster glow behind the bolts, the belly lit from below, a light pool on the floor, own `ring_halo` under the court line, the shock band and the charged ground's edge | `d6c04_halo.jpg`, `d6c18_under.jpg` | contrast 3.51 -> 2.82 (LOVE-SKILL 2.30); HARD EDGES gone |
| No sparkle at 60 studs | fewer, larger, longer glints (plain four-point star, Size up to 2.7, two heights), the place's 8x8 sparkle sheet, motes and a dot field after the hit, glints on every after-strike, a late sparkle column | `d6c05_close.jpg`, `d6c06_tail.jpg`, `d6c18_slow.jpg` | tail window twinkle 22.4 -> 37.3 % (LOVE-SKILL 15.5 %); **hit window still NO SPARKLE** (5.1 % against 31.0 %). Tried and undone: 29 glints of two to four frames on the hit (no change on the board) |
| Thin 0.35 s after the hit | each after-strike a small strike with an afterglow; the charged ground charged over its whole disc; gold rain shed in three thinning windows; the late sparkle column | `d6c06_tail.jpg`, `d6c19_lineup_dark_scaled.jpg` | cover 0.25 to 1.2 s 32 -> 42 % (LOVE-SKILL 32 %), motion 1.70 -> 2.41 (LOVE-SKILL 2.95) |
| Storm out of the player's frame | a low belly deck at y 23.5, lit patches and forks under it, nine rain veils to y 9.5 to 11.9, veil rain; all of it breaks on the Verdict | before `d6b13_player_hit.jpg`; after `d6c08_storm_caster.jpg`, `d6c07_storm_player.jpg`, `d6c21_final_player_a.jpg` | the belly crosses the top of the frame from the Caster and at the zone; the veils are faint from the Caster |
| Urge band a flat fill | thin clock line + a toothed wave that turns and dissolves, arcs round the band, sparks leaping inward at a rising rate. The first try summed the arc sheet's glow into a white band (brightness 5 to 7; brought down to 1.3) | first try `d6c07_urge.jpg`; final `d6c21_urge.jpg` | **reduced, not removed**: from -0.5 to -0.15 s still a broad yellow glow in the player's view. Cause found: the reference ring texture's own glow |
| Cloud glow outside the cloud's outline | the lit-through glow sized to the body, moved inside it | `d6c03_hit.jpg` | fixed |
| First cast of a fresh session, dark | filmed without the harness preload | `d6c08_first_cast.jpg` | no slab |
| Edges against stud markers | white bars at r 20, cyan at r 12, filmed from under the cloud | `d6c18_under.jpg`, `d6c14_plan.jpg` | both edges on their markers |
| Hit and no hit | filmed | `d6c14_react.jpg` | both run; **cannot be told apart on the hit frame**: the per-target layers are swallowed by the heart |
| Inside the zone (found while filming) | trunk halo narrower and shorter, trunk aura 22 wide and 0.24 s, heart layers and cluster glow more transparent and shorter | before `d6c13_inside.jpg`, after `d6c17_inside.jpg` | own character readable from +0.1 s, floor from about +0.25 s; still mostly white for about 0.1 s |

Lead's review of build 7: **74** (direction 12, shape 7, motion 11, timing 12, texture 10, layering 7, colour 7,
technical 8). Line-up (`d6c19_lineup_dark_scaled.jpg`, `d6c20_lineup_light.jpg`): not the odd one out in any row on
either board. The lead's faults for round 3: the heart is a soft white mass with nothing inside it; the first 0.25 s is
one held picture where the references show many brief events; from inside the zone the frame is white for about
0.1 s; hit and no hit look the same; the Urge band is still a broad yellow glow; the lit belly reads as flat yellow
patches in daylight.

### Build 7 to build 8, round 3 (the last)

Every row against build 7 frozen as `DEMO-ULTIMATE-R7` in the same recording, dark and place backdrop.

| Fault (lead) | What changed | Board (build 7 against build 8) | Result |
|---|---|---|---|
| 1. Heart a soft white blob | a drawn body in front of the white glow: MAINEXP's fireball and curl books with MAINEXP's recipe (deep orange tint, `Brightness` 13 / 11: bright cells clip to white, creases and rim stay orange), an edge, streaks leaving it; size and white kept | `d6d11_f1_heart_zoom.jpg` (final). Tries: `d6d01_f1_heart.jpg` (pale tint at `Brightness` 3.2: olive mud), `d6d08_f1_heart_zoom.jpg` (`Brightness` 20: white almost everywhere); a body behind the glow showed nothing | **partly**: cells, creases and a gold edge at 34 studs on dark from +0.07 s; at 60 studs and in daylight a mottled white mass. White-hot of the hit window 11.2 % (build 7 in the same recording 11.2 %) |
| 2. First 0.25 s one held picture | staggered by one to three frames round the kept heart: foot pops per side bolt (side bolts re-timed 0 to 0.22 s), three spike bursts in gold (0 / 0.07 / 0.14 s, LOVE-SKILL's numbers), six circles of popping jagged stars, five short far-ray bursts, thrown debris | `d6d12_f2_strip_a.jpg`, `d6d12_f2_strip_b.jpg` (60 fps strip at 0.5x). Try: `d6d03_f2_zoom.jpg` (a bat-wing sheet: white cotton blobs and bird shapes, undone) | **improved, flag not safely gone**: every frame of the strip differs; twinkle of the first 0.25 s 4.4 to 6.0 % on build 7, 13 to 14 % now |
| 3. White frame from inside | the big soft heart layers left VERDICT for `VHEART` (outside) and `VHEARTIN` (inside: about 0.6 of the size, shorter, more transparent, behind the characters); the local camera's distance to the heart picks one on the Verdict frame | `d6d05_f3_inside.jpg` (inside, lens 8.8 studs from the heart), `d6d13_f3_rim.jpg` (rim) | **yes for the characters, mostly for the floor**: build 7 white from 0 to +0.13 s; build 8 sky and characters readable on the hit frame, floor from +0.10 to +0.17 s depending on the lens. A side bolt landing on the lens still washes the frame gold at about +0.25 s. Outside cameras: white-hot not lower than the control |
| 4. Hit and no hit the same | one `Highlight` per confirmed target (shows through particles), a struck-through bolt, slate crackle; nothing for a miss; destroyed with the cast | `d6d13_f4_react.jpg` | **yes**: told apart from the hit frame to +0.45 s, also from inside and from the rim |
| 5. Urge band a broad glow | the clock line on the own `hairline_ring` (no glow) at full strength; the amber trail ring dropped | `d6d07_f5_urge.jpg`, `d6d07_f5_urge_zoom.jpg` | **partly**: the clock is a crisp hairline with ticks closing on the edge; the court's standing ring under it (a gameplay tell, kept) is still a wide yellow band |
| 6. Belly as flat patches | graded soft glows just in front of the deck with dark puffs in front; each strike lights the belly twice; the Verdict's belly light graded the same way, three flickers | `d6d13_f6_belly.jpg` (wide, daylight). A try with the light behind the deck was invisible | **yes for the patches**; the grading is subtle from 62 studs |
| 7. Small | debris: 16 drawn shapes in slate and gold instead of chips only | in `d6d12_f2_strip_b.jpg`, `d6d13_f4_react.jpg` | partly: one blob can cross a close lens as a dark blot (`d6d13_f4_react.jpg`, +0.20 s). Not done: quality 1's storm before the hit, the veils from the Caster's frame |

Lead's review of build 8: **76** (direction 12, shape 7, motion 12, timing 13, texture 10, layering 7, colour 7,
technical 8; motion judged from the 60 fps strip, not from film at speed). Against build 7: motion +1 for the staggered
hit window, timing and impact +1 for the inside view and the hit reaction; texture stays at 10 because the heart's
drawn body does not carry to the distance the effect is judged from. Line-up (`d6d14_lineup_light.jpg`,
`d6d15_lineup_scale.jpg`): not the odd one out in any row on either board; in the daylight tail rows it holds the
frame better than MAINEXP and ARZIE-PURPLE. Still better in the references: MAINEXP's fireball is one drawn body at
line-up size where ours is a white mass with bolts and stars over it; LOVE-SKILL throws more separate drawn shapes,
and further; ARZIE-PURPLE's cut-out shapes are harder and more deliberate; VOIDSTORM's cloud has a cleaner
silhouette. **Target 90 not reached; this was the last round.**

## Pair numbers across the builds

Hit window 0 to 0.25 s against LOVE-SKILL, equal boxes below the cloud (ours / reference; builder's
`pair_metrics.py`, one recording per row):

| Build (batch) | white-hot % | contrast | twinkle % | gain | flags |
|---|---|---|---|---|---|
| 6 (`d6b13`) | 2.8 / 13.8 | 3.43 / 2.43 | 6.5 / 41.1 | +12.7 / +20.0 | NO HOT CORES, HARD EDGES, NO SPARKLE |
| 7 (`d6c16`) | 8.3 / 16.8 | 2.82 / 2.30 | 5.1 / 31.0 | +13.9 / +20.8 | NO SPARKLE |
| 7, control in round 3 (`d6d10`) | 11.2 / 13.8 | 2.52 / 2.50 | 6.0 / 23.9 | +16.7 / +20.6 | NO SPARKLE |
| 8 (`d6d10`) | 11.2 / 14.8 | 2.54 / 2.56 | 14.0 / 15.3 | +14.0 / +20.8 | none in this recording; **counted as standing** (below) |

Boards: `d6b13_pm_pair_love_hit.jpg`, `d6c16_pm_pair_love_hit025_low.jpg` (with the build-6 control
`d6c16_pm_pair_love_r6_hit025_low.jpg`), `d6d10_pm_pair_love_hit025_low.jpg` (with the build-7 control
`d6d10_pm_pair_love_r7_hit025_low.jpg`).

**Why NO SPARKLE is counted as standing on build 8.** LOVE-SKILL's own twinkle measured 15.3, 23.9, 42.1 and 43.0 % in
the four passes of round 3 (31.0 % in round 2); ours at 14 % is under half of every one but the lowest. Against MAINEXP
in the hit window it stands by a hair (5.9 against 12.7 %, ratio 0.46; `d6d10_pm_pair_main_hit025_low.jpg`; build 7:
3.4 against 12.5 %, `d6c16_pm_pair_main_hit025_low.jpg`) and is gone
over 0 to 0.8 s (ratio 0.54; build 7 control 0.38). Over 0 to 0.8 s against LOVE-SKILL the gain is where it was (-4.2
against +3.7; DIM in round 2; no flag by the tool's ratio in round 3; nothing in round 3 was aimed at it). Tail 0.25 to
1.2 s: no flag in any round since build 7 (cover 39 / 34 %, twinkle 37.3 / 18.4 % on build 8;
`d6d10_pm_pair_love_tail.jpg`, `d6c16_pm_pair_love_tail.jpg`). Storm against VOIDSTORM, steady: no flag in any round
(build 8: cover 44 / 21 %, twinkle 18.1 / 5.4 %, contrast 3.47 / 2.15; `d6d11_pm_pair_void_steady.jpg`,
`d6c16_pm_pair_void_steady.jpg`, `d6b13_pm_pair_void_steady.jpg`). Round 3's films ran at about 40 fps: the builder
asks for the pairs to be filmed again on a quiet PC, three passes per reference.

**Limits the lead set for round 3, kept:** white-hot of the hit window at least 7.5 % (11.2 %), contrast at most 3.0
(2.54), tail level with the control (cover 39 % / control 39 %, twinkle 37.3 % / 31.8 %).

## Robustness and performance

- State tests at speed 4 after the last look change of each round (builds 6, 7 and 8, the builder's
  `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r2/d6_robust.luau`): plain at quality 3, 2, 1; cancel at 0.6 s; `reset()` at 4.5 s (build 8:
  while the struck `Highlight`s live); late start 0.3 s; marks 0.3 s late; no marks; no hits; join at 5.0 s; odd hit
  lists (`mark(9)`, `mark(0)`, nil positions, junk and nil lists, calls after the Verdict); three replays; two
  overlapping casts; `Cancel()` twice; `Cancel()` at 2.8 s. Every case: 13 cues on the clock (or the expected short
  list), no error. A junk early `strike(1)` is accepted as an event (kept from the trial's module).
- Leak check over each run: workspace descendants 9560 -> 9560, container 0, props removed, `Fx.active() == 0`;
  build 8: `Highlight`s named `TempestStruck` left: 0.
- Frame times (own `RenderStepped` loop, desktop, none over 50 ms): build 7, quiet PC: baseline worst 9.6 ms, one cast
  18.1, two 16.0, five overlapping 17.2. Build 8, PC in use: no cast worst 19.1 ms, one cast 25.5, two 30.2, five
  30.6. The two rounds are not one series (different load on the PC).
- The lead's casts: build 7 in the demo place, peak +1,803 instances, 0 left after the cast and after `reset()`;
  build 8 in a clean place from revision 166, peak +1,927, 0 left, no `Highlight` left.
- Not measured: a phone or a low-end device, the server side (client playback only), a second client (the
  inside / outside heart is a per-client choice and was filmed on one client), a client that never downloaded the
  textures (the blank first frames of a strip).

## Budget (`Kit.estimate`, peak particles / beams / emitters)

| Template | Quality 1 | Quality 2 | Quality 3 | Build |
|---|---|---|---|---|
| VERDICT | 315 / 42 / 53 | 756 / 76 / 135 | 1084 / 83 / 145 | 8 (build 7 at quality 3: 948 / 97 / 108) |
| VHEART | 20 / 2 / 12 | 45 / 12 / 18 | 60 / 14 / 18 | 8 |
| VHEARTIN | 10 / 0 / 8 | 12 / 0 / 8 | 15 / 0 / 8 | 8 |
| LOCKED | 157 / 13 / 19 | 352 / 17 / 31 | 502 / 17 / 31 | 8 |
| STRIKE | 16 / 7 / 6 | 42 / 8 / 12 | 56 / 8 / 12 | 8 |
| URGE | 16 / 0 / 7 | 73 / 0 / 14 | 104 / 0 / 14 | 8 |
| PENDING | 43 / 8 / 12 | 83 / 8 / 16 | 119 / 8 / 16 | 7 (unchanged) |
| LOCK | 32 / 0 / 3 | 82 / 0 / 4 | 116 / 0 / 4 | 7 (unchanged) |
| MARK | 12 / 1 / 4 | 22 / 1 / 6 | 30 / 1 / 6 | 7 (unchanged) |
| SEAL | 13 / 0 / 2 | 31 / 0 / 3 | 44 / 0 / 3 | 7 (unchanged) |
| GARCS | 43 / 0 / 6 | 89 / 0 / 10 | 133 / 0 / 11 | 7 (unchanged) |
| CALL | 11 / 12 / 6 | 19 / 12 / 7 | 26 / 12 / 7 | 7 (unchanged) |

HIT 12 / 17 / 23 particles and HITV 16 / 24 / 34 at quality 1 / 2 / 3 on build 8. The others in the builder's table (CALLEND,
GROUND, GEND, RELEASE, CANCEL, CANCELW) stay under 21 peak particles each at quality 3; SEALWAIT was not in it. VERDICT's 83 beams at quality 3 are bolts of five or six beams each that live 0.4 s or less. The
Verdict at quality 3 costs about 1.7 times build 6's (624 peak particles). Print such a table for your own effect with
`Kit.estimateTable` (`../references/performance.md`).

Template fingerprints of build 8 (`testing/TemplateFingerprint.luau`, the builder's report after revision 165;
13 templates unchanged against build 7): CALL `66c0d7d2d4523f32`, CALLEND `10f6e079ac7367a7`, CANCEL
`613f0117ef9c3ec5`, CANCELW `57c59e11716f7d7b`, GARCS `0e101bd9f97d5263`, GEND `8db9e19426216486`, GROUND
`96ff17982ed61284`, LOCK `34db698243c99c4e`, MARK `0e64d9c049c1cbd0`, PENDING `795bc29c3319a394`, RELEASE
`5ec390d7cf464d53`, SEAL `e1e20539e598443b`, SEALWAIT `9aeab51f28d13e01`; changed: HIT `b83884961554aad2`, HITV
`6a96faec7625b0f8`, LOCKED `65bd38c3ad54b935`, STRIKE `540ce168c18a1312`, URGE `6ac93f415da4ec39`, VERDICT
`4aa082234b0db461`; new: VHEART `a3e9d20dae341839`, VHEARTIN `dd2f67f867d5b6e2`. The 13 hashes of demos 1 to 5 were
unchanged after this demo's pushes (builder, revisions 163 to 165; lead, revision 166). These 21 are not among the
approved fingerprints of `examples/README.md`.

## Dependencies and asset ids

- Runtime: `VFXKit` (written on 1.0.0, runs on 1.1.0, `LIFECYCLE = 2`), `VFXAssets`, `VFXAnim` (the gesture),
  `VFXSkill.Effects`, the stage `VFXDemoStage` (its `Caster` and `Target`; the six dummies are clones of `Target`).
  Kit meshes: `disc_planar` for every floor decal. Kit textures: `shockwave_ring`, `arc_ring_4x4`.
- **Own textures (9; Image assets, moderation Approved; each seen loading in Studio by its builder; in the catalogue
  under these names since 1.1.0):** `bolt_a` 81319443917107, `bolt_b` 127629943202242, `bolt_c` 134141722081413,
  `bolt_d` 71627011598740, `lichtenberg_a` 135624894048909, `lichtenberg_b` 105294623440094, `court_ring`
  76840017848211 (round 1); `ring_halo` 84735602704898 (round 2); `hairline_ring` 109516089251892 (round 3, the
  module's `HAIR`; "Reviewing" at upload, Approved when checked after the push). Uses and drawn fractions:
  `../references/texture-design.md` section 5 ("Storm set", "Storm rings").
- **Reference-pack textures** (from the reference place, as the client allowed; they belong to their makers, see
  `SKILL.md` section 3): round 1: 16877946118 ring, 12363816474 spindle, 12251461261 fog strip, 16892512753 soft band,
  113721094979137 jagged pair, 13751934467 spike, 124005197513236 dot, 12043778355 shards, 16892247104 burst ring,
  8187308218 cloud, 619393574 cumulus, 14006773822 blobs 4x4, 89816655384560 fog 4x4, 13390196434 squiggle arcs 4x4,
  9732664178 wisps 4x4, 13622252312 arcs 8x8, 12800312727 forks 4x4, 13903581452 star, 107202748597502 flare,
  5076152048 glow, 98046010009179 big glow, 16151520120 impact star, 88437270828540 soft ring, 14379746490 streaks 4x4,
  11799607237 smoke 8x8, 100250248354578 smoke 4x4, 12333067034 rocks 2x2, 14850595833 broken ring, 16010698693 chips
  4x4. Round 2: 1053548563 rays, 13938110511 lens ring, 75538116305951 sparkle 8x8, 89763422289713 dots, 13712002093
  dot. Round 3: `FIREB` 16860226897, `FIREC` 16860307403, `SPIKYA` 87962185594365, `STARHOLE` 131918057982275,
  `WSTREAK` 14817549232, `STARBURST` 88146287569612, `JAGSTAR` 15500385775, `BLOBS16` 15269497616 (`JAGBAT`
  16090738601 and `SHARDFLY` 82473136093916 are declared and unused). They loaded in the reference place where every
  board was filmed; a load check per id in a clean place was not made for this demo.
- Measured for reuse: the reference ring 16877946118 carries its own soft glow and fills a floor band solid at
  `Emissive` 2 and above; `arc_ring_4x4`'s ring sits at about 0.60 of the sprite's half-width.

## Known gaps (after round 3)

1. **Target 90 not reached**: lead 76, builder 77. Not at reference level.
2. **The heart at 60 studs and in daylight** is a mottled white mass; its drawn body reads only at 34 studs on dark
   (`d6d11_f1_heart_zoom.jpg`, `d6d15_lineup_scale.jpg`). Not tried: a heart that is mostly the drawn body with the
   white confined to a small core (white-hot has room: 11.2 % against the floor of 7.5 %), or an own drawn flipbook.
3. **NO SPARKLE in the hit window** is counted as standing against LOVE-SKILL and stands by a hair against MAINEXP;
   to be filmed again on a quiet PC, three passes per reference.
4. **The court's standing ring during the Urge** is still a wide yellow band (`d6d07_f5_urge_zoom.jpg`). Thinning it
   changes a gameplay tell: the lead's decision.
5. **Inside the zone**: the floor is readable from +0.10 to +0.17 s depending on the lens; a side bolt on the lens
   washes the frame gold at about +0.25 s. The inside / outside choice is made once per client on the Verdict frame:
   a camera that crosses the line in the next 0.3 s keeps its choice.
6. The gain over 0 to 0.8 s against LOVE-SKILL (DIM in round 2) was not worked on.
7. Quality 1's storm before the hit is thin; the veils are faint from the Caster's frame; one debris shape can cross a
   close lens as a dark blot.
8. Not verified: key 6 in the demo place on build 8, the player's spawn against the zone, phones, a second client,
   the line-up answered by someone other than the lead and the builder, a client that never downloaded the textures.
9. The lab's working place holds frozen builds (`DEMO-ULTIMATE-B5-*`, `-R6-*`, `-R7-*`) on purpose; they are not in the
   runtime asset.
