# Scorecard: DEMO-ULTIMATE (Tempest Verdict)

# Final: BUILD 8 (round 3, 2026-12-05): lead's review 76 / 100, builder's claim 77 / 100

**Target 90: not reached. Not at reference level.** Round 3 was the last revision round.

- Rubric: `evaluation/rubric.md`. The lead's review is the score of record; the builder's claim is kept beside it.
  Neither is rounded up. In all three rounds the builder's claim was above the lead's review (by 4, 3 and 1).
- Module: `examples/DemoUltimate.luau`, `BUILD = 8`; page: `examples/DemoUltimate.md`.
- Sources: the builder's record and scorecard `lab:demos/records/DemoUltimate.md`,
  `lab:demos/records/DEMO-ULTIMATE_scorecard.md`; the lead's reviews `lab:trial/TRIAL_RESULT.md` part C (C1, C2, C2b).
- Boards named without a folder are in `evidence/demos/DEMO-ULTIMATE/` (all batches: `lab:captures/demos/DEMO-ULTIMATE/`).
- Place: the builder's working copy of the reference place, place lighting (Baseplate), quality 3 unless stated.
  Round 3's films ran at about 40 fps with the PC in use.

## Every round's score

| Criterion | Weight | r5 (trial): builder / lead | Build 6: builder / lead | Build 7: builder / lead | **Build 8: builder / lead** |
|---|---:|---|---|---|---|
| 1. Artistic direction and identity | 15 | 11 / 10 | 12 / 11 | 12 / 12 | 12 / **12** |
| 2. Shape language and silhouette | 10 | 8 / 7 | 7 / 7 | 8 / 7 | 7 / **7** |
| 3. Motion and animation | 15 | 9 / 7 | 11 / 10 | 12 / 11 | 12 / **12** |
| 4. Timing and impact | 15 | 11 / 10 | 12 / 11 | 12 / 12 | 13 / **13** |
| 5. Texture and mesh | 15 | 6 / 5 | 10 / 9 | 11 / 10 | 11 / **10** |
| 6. Layering and depth | 10 | 7 / 5 | 7 / 7 | 7 / 7 | 7 / **7** |
| 7. Colour and lighting | 10 | 7 / 6 | 7 / 7 | 7 / 7 | 7 / **7** |
| 8. Technical quality and performance | 10 | 7 / 8 | 8 / 8 | 8 / 8 | 8 / **8** |
| **Total** | 100 | 66 / 58 | 74 / 70 | 77 / 74 | 77 / **76** |

r5 is the blind trial's build (frozen package 1.0.0, no help; `lab:trial/TRIAL_RESULT.md` A4). Builds 6 to 8 are the
revision rounds with help. The lead scored motion from frame sheets in rounds 1 and 2 and from the 60 fps strip in
round 3, not from film at speed.

## Build 8, criterion by criterion

| Criterion | Builder | Lead | Cap applied | Evidence (board) | Observation |
|---|---:|---:|---|---|---|
| 1. Direction | 12 | 12 | none | `d6d16_fullcast.jpg`, `d6d14_lineup_light.jpg` | One theme in every phase (toothed court, floor figures, a storm cell turning over the zone, drawn gold bolts with a white core, slate for everything spent). Not higher: the new debris shapes come from the place's sheet and are small; LOVE-SKILL's thrown shapes are its own and carry its identity |
| 2. Shape | 7 | 7 | use: the court's standing ring under the Urge is still a wide yellow band | `d6d07_f5_urge_zoom.jpg`, `d6d13_f6_belly.jpg`, `d6c18_under.jpg`, `d6c14_plan.jpg` | Edges sit on stud markers at r 20 and r 12 (build 7 boards; GROUND hashes the same on build 8; LOCKED, which draws the r 20 line, changed in round 3 for its belly light and was not filmed on the markers again). The clock line is a hairline now; the band as a whole is not thin, and the heart is a mass at 60 studs |
| 3. Motion | 12 | 12 | none | `d6d12_f2_strip_a.jpg`, `d6d12_f2_strip_b.jpg` | The first 0.25 s is no longer one held picture: every frame of the 60 fps strip differs (foot pops, spike bursts, stars, rays in turn); motion of that window 7.33 against LOVE-SKILL's 7.28 in the final recording (build 7 control 6.37 against 8.20) |
| 4. Timing and impact | 13 | 13 | none (the inside whiteout that held this score at 12 is gone) | `d6d05_f3_inside.jpg`, `d6d13_f3_rim.jpg`, `d6d13_f4_react.jpg`, state tests | Clock unchanged (13 cues in every state test); from inside the court the characters read on the hit frame, the floor from +0.10 to +0.17 s; a hit target is told from a missed one from the hit frame to +0.45 s. Not higher: a bolt on the lens still washes one frame gold |
| 5. Texture and mesh | 11 | **10** | none | `d6d11_f1_heart_zoom.jpg`, `d6d15_lineup_scale.jpg` | The heart has a drawn body (cells, creases, an edge) at 34 studs on dark, and the belly light is graded behind its own puffs. The lead kept 10: the drawn body does not carry to the distance the effect is judged from; at line-up size the heart is still a white mass beside MAINEXP's drawn fireball |
| 6. Layering and depth | 7 | 7 | pair flag NO SPARKLE (hit window), counted as standing: middle band, max 7 | `d6d10_pm_pair_love_hit025_low.jpg`, `d6d10_pm_pair_love_r7_hit025_low.jpg`, `d6d10_pm_pair_main_hit025_low.jpg` | Twinkle of the hit window 2.3 to 3 times build 7's. The builder's figure without the cap: 8 |
| 7. Colour and lighting | 7 | 7 | the gain over 0 to 0.8 s against LOVE-SKILL unchanged (DIM in round 2): max 7 | `d6d14_lineup_light.jpg`, `d6d15_lineup_dark.jpg` | Gold = live, slate = spent in every new layer (struck figures go dark slate, then gold, then slate); white only in the heart and the trunk. Nothing in round 3 was aimed at the gain |
| 8. Technical | 8 | 8 | none | robustness in `examples/DemoUltimate.md` | Leak-free with the new `Highlight`s (0 left after a reset mid-way), 13 cues in every state test, worst frame 30.6 ms with five casts on a busy PC; the Verdict's quality-3 peak rose to 1084 particles and 83 beams (+ `VHEART` 60 and 14), which is why it is not higher; no phone, no second client |
| **Total** | **77** | **76** | | | |

## Rule 5a on build 8: pair flags

Ours against each reference in one recording, with a build-7 control pass beside the same reference in the same
recording (batch `d6d10`, VOIDSTORM `d6d11`):

| Against | Window | Flags on build 8 | Build 7 control | State |
|---|---|---|---|---|
| LOVE-SKILL (primary) | hit 0 - 0.25 s, boxes below the cloud | none in this recording (twinkle 14.0 % against 15.3 %) | NO SPARKLE (6.0 against 23.9 %) | **standing**: the reference measured 23.9, 42.1 and 43.0 % in the other three passes of the round and 31.0 % in round 2 |
| LOVE-SKILL | 0 - 0.8 s, boxes with the cloud | none by ratio (38.8 against 54.5 %, 0.71); gain -4.2 against +3.7 | ratio 0.52, same gain | the gain is the round-2 DIM figure, unchanged; the colour cap stays |
| LOVE-SKILL | tail 0.25 - 1.2 s | none (cover 39 / 34 %, twinkle 37.3 / 18.4 %) | none | gone since build 7 |
| MAINEXP | hit 0 - 0.25 s | NO SPARKLE by a hair (5.9 against 12.7 %, ratio 0.46) | NO SPARKLE (1.6 against 9.4 %) | **standing** |
| MAINEXP | 0 - 0.8 s | none (27.1 against 49.9 %, ratio 0.54) | NO SPARKLE (0.38) | gone in round 3 |
| VOIDSTORM (storm, steady) | 1.2 s | none (cover 44 / 21 %, contrast 3.47 / 2.15) | none | never flagged |

Gone since build 6: NO HOT CORES and HARD EDGES (round 2; the build-6 control in round 2's recording still had both).
Limits the lead set for round 3, kept: white-hot of the hit window 11.2 % (at least 7.5), contrast 2.54 (at most 3.0),
tail level with the control. **Inference, labelled as one:** part of the remaining twinkle gap is the measure's (a held
white heart raises the median under every glint inside it; `testing/visual-review.md` section 1b); the builder counted
the flag as standing anyway, because in the first 0.25 s LOVE-SKILL also shows more separate brief shapes on the
board.

## Line-up answers (the gate caps the total at 70 when ours is the odd one out)

| Build | Boards | Builder's answer | Lead's answer (non-builder) |
|---|---|---|---|
| r5 | the trial's `REF_lineup.jpg` (`evidence/trial/REF_lineup.jpg`) | the odd one out | **the odd one out, in every phase** (gate applied) |
| 6 | `d6b14_lineup_light.jpg`, `d6b15_lineup_dark.jpg`, `d6b14_lineup_light_scaled.jpg`, `d6b15_lineup_dark_scaled.jpg` | not the odd one out; weakest in the tail rows | at the hit (+0.03, +0.12 s) not the odd one out on either backdrop; at +0.35 and +0.9 s one of the two thinnest pictures, on the light board the thinnest |
| 7 | `d6c19_lineup_dark_scaled.jpg`, `d6c20_lineup_light.jpg` | not the odd one out | not the odd one out in any row on either board: a white-hot heart with a gold falloff and graded bolts at the hit; rain, sparkle, an after-strike and the ring hold the tail |
| 8 | `d6d14_lineup_light.jpg`, `d6d15_lineup_dark.jpg`, `d6d15_lineup_scale.jpg` | not the odd one out | not the odd one out in any row on either board; in the daylight tail rows it holds the frame better than MAINEXP and ARZIE-PURPLE |

Where the references are still better on build 8 (the lead's reading of the same boards): MAINEXP's fireball is one
drawn body at line-up size where ours is a white mass with bolts and stars over it; LOVE-SKILL throws more separate
drawn shapes, and further; ARZIE-PURPLE's cut-out shapes are harder and more deliberate; VOIDSTORM's cloud has a
cleaner silhouette. Not answered by anyone who did not build or direct the effect.

## Caps by round

| Build | Caps applied (builder) | Lead |
|---|---|---|
| 6 | pair caps: Texture middle band (HARD EDGES), Colour middle band (NO HOT CORES, HARD EDGES, DIM), Layering middle band (NO SPARKLE); Shape: top band withheld, no marker film; Technical: reactions not all filmed | 70 |
| 7 | Layering middle band (NO SPARKLE, two references), Colour middle band (DIM); Shape: Urge band (use); Timing held at 12 by the inside whiteout; Technical max 8 (hit and no hit not told apart, no phone) | 74 |
| 8 | Layering max 7 (NO SPARKLE counted as standing), Colour max 7 (gain unchanged); Shape: court band (use) | 76 |

## Required checks (build 8)

| Check | Result | Evidence |
|---|---|---|
| Release / impact alignment | pass | 13 cues on the clock in every state test; Verdict on 4.40 |
| Readable silhouette from gameplay views | pass, now also from inside the court | `d6d16_fullcast.jpg`, `d6d05_f3_inside.jpg`, `d6d13_f3_rim.jpg` |
| All assets resolving | pass in the builder's place: 9 own textures Approved and loading (`hairline_ring` checked after the push); reference-pack textures loaded where every board was filmed. A per-id load check in a clean place was not made for this demo | the builder's record, "Assets"; the lead's clean-place cast of build 8 ran without an error (`lab:trial/TRIAL_RESULT.md` C2b) |
| Reliable cleanup | pass | workspace 9560 -> 9560, container 0, props removed, 0 `Highlight`s left |
| Fit to use | pass with notes | Urge: the court band is still wide; inside: floor from +0.10 to +0.17 s |
| The 13 templates of demos 1 to 5 unchanged | pass | built and hashed after revision 165 (builder) and 166 (lead) |
| Dark backdrop before any score for additive beams | pass | every round-3 board was filmed dark and in place light; `d6c08_first_cast.jpg` (first cast of a fresh session, no slab) |
| Pass (90+) | **no** | |

## What a next round would take (from the builder's list and the lead's review; not done)

1. The heart at 60 studs: let the drawn body be the heart and confine the white to a small core, or draw an own
   flipbook.
2. The pair metrics again on a quiet PC, three passes per reference, before believing or dismissing NO SPARKLE.
3. Shapes thrown further out than the court in the first 0.25 s (LOVE-SKILL's reach).
4. The court's standing ring during the Urge (a gameplay tell: needs the lead's word before it is thinned).
5. Quality 1's storm before the hit; the veils from the Caster's frame; the gain over 0 to 0.8 s.
