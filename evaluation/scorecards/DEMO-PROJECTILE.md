# Scorecard: DEMO-PROJECTILE (Glacier Lance)

# Round 2, Phase C (2026-12-05 07:11, BUILD 17)

Brief: `briefs/demo5_projectile_phaseC.md`. Four faults, each shown as a matched before / after board against
BUILD 14. Rubric rule 5a as amended on 2026-12-05: **every reading of a board in this section is the builder's
claim, not a verdict.** Sheets: `captures/demos/DEMO-PROJECTILE/`, batch prefix `d5t`; film logs, cue times, frame
lines and `pair_metrics.py` outputs: `captures/demos/DEMO-PROJECTILE/_tools_d5t/raw/`. Place:
`reference_work_a.rbxl`, Play, client. BUILD 14 was kept beside the new build as a second module
(`D5sRefs.DemoProjectileB14`, own template folder), so "before" and "after" hit rows come from one recording.

- **Package revision:** DemoProjectile BUILD 17 (15 = first draft, 16 = head, wake, contact, plume and chunk
  numbers after tuning, 17 = the dark wake is cut at a character hit). No new asset. **Pushed: runtime asset
  78147062732539 revision 160; installed in the place, installed source equals the disk file (103,615
  characters), compile sweep 18 modules 0 failed, one replay after the install: 0 instances and 0 live shots left.**
- **Use card (unchanged, binding):** cooldown 6 s, range 90, 60 studs/s, root 1.2 s inside 7 studs. The module's
  hit test is a swept ray (no width): `Demo.HIT_W = 2` is the torso the ray has to cross, `Demo.HEAD_W = 3` the
  head's dense body (1.5 times that): the rim ring sits on the 1.5-stud radius, the three fins span 2.8 studs.
- **Which kit each take ran on:** `d5ta`-`d5tg` (before views, tuning, draft) on the runtime that was in the place
  when the round began (no install by me before 06:56). `d5th`-`d5tl` (BUILD 16) and `d5tm`-`d5tw` (BUILD 17) on the
  kit of revision 159 (kit patch 9), installed at 06:56, with the demo module refreshed from disk. Revision 160 is
  that kit plus `Testing/TemplateFingerprint` (the installer reported only that module as changed) and BUILD 17.
- **Batches:** `d5ta`/`d5tb` BUILD 14 flight views light / dark (before); `d5tc`, `d5td`, `d5tg`, `d5tl` tuning
  (not evidence); `d5te`/`d5tf` BUILD 14 against the BUILD 15 draft hit views (superseded); `d5th`/`d5ti` BUILD 16
  flight views light / dark (after); `d5tj`/`d5tk` hit views BUILD 14 against 16 (superseded by 17); `d5tm`/`d5tn`
  hit views BUILD 14 against 17, light / dark; `d5to`, `d5tp`, `d5tq` hit pairs, three takes; `d5tr` flight pairs;
  `d5ts` line-up light (VOID, see stall log), `d5tu` line-up light, `d5tv` line-up dark; `d5tw` frame times and
  quality 1. The flight views were not filmed again on BUILD 17: 16 to 17 changed only the character-hit handler
  (frames before contact run the same code); the line-up's flight row is BUILD 17.

## What the "before" views showed (BUILD 14, `d5ta_before_flight_views.jpg`)

Dark floor: findable in all four views (a white dot that grows into a star). Pale floor: from the side at 56
studs a thin pale-blue streak with a white head, faint; from behind the caster a pale dot at the horizon by half
the flight; from the target's third-person camera a pale dot above the rig's head, hard to find at 0.25 and 0.5 of
the flight; from the target's first-person camera nearly invisible at 0.25 (67 studs away), a faint white star at
0.5, a white four-point star on a white floor at 0.75. Cause, on stills: the additive white tip layers cover the
blue body head-on, and additive on a pale floor is white on white.

## The four faults, before and after

| Fault | Board | What changed | Builder's reading (a claim) |
|---|---|---|---|
| 1. The flight is hard to find | `d5t_fault1_flight_light.jpg`, `d5t_fault1_flight_dark.jpg` (four views x 0.25 / 0.5 / 0.75 of the flight), `d5t_fault1_glance.jpg` (single frames, full-resolution crop, target's cameras, pale floor), `d5t_fault1_side56_crop.jpg` | Head: a blue face disc, a crisp shade-blue rim on the 1.5-stud radius and a turning spike corona across the travel line, three swept crystal fins; white tip layers smaller and dimmer. Wake: the dark partner is a hard-edged tapered blade (wide at the head, a point at the tail), the body a saturated deep blue. A soft spot and a frost track on the floor under the tip (never ahead of it). | Pale floor: from the target's cameras a blue ring with a white core at all three fractions (small at 0.25, where the shot is 67 studs away); from the side at 56 a dark-blue blade about two studs thick at the head; from behind the caster a blue arrowhead. Dark floor: still findable; the head is bluer and a little smaller and dimmer than BUILD 14's white star. |
| 2. Contact on a pale floor is white on white | `d5t_fault2_contact.jpg` (56 studs cropped and 19 studs, light and dark, +0 to +0.12 s) | A deep-blue snowflake star and a shade-blue jagged burst, both larger than the white layers and alpha-blended, behind the flash. | Pale floor: a white core inside a dark-blue spiked rim from the contact frame to +0.07 s at both distances. Dark: the flash is kept, slightly bluer. |
| 3. The plume reads grey | `d5t_fault3_plume.jpg` (19 studs, light and dark, +0.3 to +0.9 s) | Plume `#5f8ff5` to `#3d6fe8`, LightEmission 0.4, Brightness 1.6, more opaque. | Blue smoke on the dark backdrop and blue-grey mist on the pale floor; it is dimmer than the grey-white one was on dark. |
| 4. Chunks cross the first-person view | `d5t_fault4_first_person.jpg` (light and dark, +0.03 to +0.3 s) | The burst no longer throws chunks; three root emitters throw them from 2.7 studs left, right and behind, outward. Dark chips go on past the target (the burst's Back) and not in a full sphere. The dark wake blade is cut to 0.2 s at a character hit. | BUILD 14 row: navy chunks in the view from +0.07 to +0.3 s. BUILD 17 row: no chunk and no chip in the view. What is still there: the end of the wake blade as a navy wedge at the bottom middle for the first two or three frames (faint at +0.12 s, gone at +0.2 s), and translucent blue mist above the horizon at +0.2 to +0.3 s, about as much as BUILD 14 shows and bluer. |

Cue under the shot, chosen and why: a spot and a frost track directly under the tip, placed by one ray down per
step (at most 12 studs, floors only). It gives the lane and the distance, which a head-on ring does not, and it
never runs ahead of the shot, so it predicts nothing the head does not show.

## Pair metrics, BUILD 17 (`pair_metrics.py`; ours / reference; Phase B's cameras and boxes)

| Pair, window | Take | cover | darker | white_hot | motion | twinkle | contrast | height | Flags |
|---|---|---|---|---|---|---|---|---|---|
| hit 56 vs ICESHOT-1, 0-0.5 | 14 (Phase B) | 10/26 | 4/2 | 0.4/2.4 | 4.96/6.52 | 31.7/54.3 | 4.35/2.49 | 34/78 | NO HOT CORES, HARD EDGES, SMALL, SHORT |
| | 17, take 1 | 10/24 | 3/6 | 0.4/1.6 | 5.27/6.88 | 27.3/54.4 | 4.11/2.26 | 34/69 | NO HOT CORES, HARD EDGES, SMALL, SHORT |
| | 17, take 2 | 10/25 | 5/5 | 0.4/1.6 | 4.90/6.65 | 29.7/49.2 | 4.26/2.53 | 33/59 | same four |
| | 17, take 3 | 10/27 | 3/4 | 0.4/1.2 | 4.89/6.33 | 27.9/48.0 | 4.29/2.77 | 33/69 | same four |
| same, 0.5-1.5 | 17, takes 1-3 | 9/4 | 1/0 | 0.6/0.0 | 2.11-2.19/0.58-0.67 | 22.4-23.4/6.4-8.5 | 4.05-4.28/1.24-1.35 | 35-40/28-43 | none |
| ours at 19 vs ICESHOT-1 at 56, 0-0.5 (scale-matched) | 17, takes 1-3 | 59-63/24-26 | 9-11/2-6 | 4.6-4.8/1.9-2.5 | 6.00-7.19/4.46-4.88 | 27.1-31.6/20.1-24.8 | 3.36-3.77/1.75-2.03 | 81-94/81-98 | none (the tool's "check the box": ours fills it) |
| same, 0.5-1.5 | 17, takes 1-3 | 51/11-12 | 4-5/0-1 | 8.1-8.3/0.1-0.2 | 3.23-3.76/1.43-1.77 | 38.5-43.1/10.3-23.0 | 3.38-3.58/1.48-1.52 | 83-100/61-89 | none |
| hit 31 vs ARZIE-BLUE, 0-0.5 | 17, takes 1-3 | 18-20/23-26 | 4-5/60-72 | 0.9-1.0/0.0-0.1 | 5.19-5.78/6.53-7.24 | 26.6-30.1/11.3-16.6 | 3.68-4.00/2.40-2.73 | 46-49/69-90 | SHORT in all three |
| same, 0.5-1.5 | 17, takes 1-3 | 17-18/6-7 | 3-6/50-61 | 1.6-1.7/0.0 | 2.60-2.74/1.27-1.33 | 29.6-33.3/0.4-2.2 | 3.66-3.84/1.52-1.60 | 47-54/46-73 | none, none, SHORT (take 3: 52/73; the reference's own height runs 46 to 73 over the three takes) |
| flight 98 vs FIREBALL, 0.1-0.7 | 13 (= 14) | 2/62 | 10/6 | 0.0/0.0 | 3.56/3.44 | 48.3/14.0 | 3.14/1.19 | 12/86 | SMALL, SHORT |
| | 17 (one take) | 1/60 | 51/6 | 0.0/0.0 | 4.61/3.48 | 36.7/13.4 | 4.90/1.25 | 8/89 | **DIM** (gain -2.0 / +9.9), SMALL, SHORT |
| ours at 33 vs FIREBALL at 98, 0.05-0.36 | 13 (= 14) | 8/56 | 7/9 | 0.5/0.0 | 5.61/4.31 | 35.7/1.4 | 2.48/1.39 | 42/83 | SMALL, SHORT |
| | 17 (one take) | 8/55 | 33/5 | 0.3/0.0 | 6.83/4.41 | 30.0/4.2 | 3.38/1.29 | 35/84 | **DIM** (gain +2.2 / +8.1), SMALL, SHORT |
| same, `--normalise` (the tool's own boxes, same pixel count) | 17 | 20/64 | 34/5 | 0.8/0.0 | 7.47/4.40 | 32.3/4.1 | 2.34/0.93 | box 5.9 % / 12.7 % of the frame | **OBJECT, NOT LIGHT, DIM, SPARSE** |
| flight 98, `--normalise` | 17 | 10/60 | 52/6 | 0.1/0.0 | 5.02/3.40 | 39.2/13.2 | 4.02/1.64 | box 1.3 % / 11.1 % | **OBJECT, NOT LIGHT, DIM, SPARSE** |

Full outputs: `evidence/demos/DEMO-PROJECTILE/raw/pm_b17_hits_p1.txt`, `pm_b17_hits_p2.txt`, `pm_b17_hits_p3.txt`, `pm_b17_flight.txt`,
`pm_b17_flight_norm.txt`. Boards: `d5to_b17_hits_board.jpg`, `d5tr_b17_flight_board.jpg`,
`d5tr_pm_f1_flight33v98_fireball_norm.jpg`, `d5tr_pm_f1_flight98_fireball_norm.jpg`.

What the table says:
- **The hit is where Phase B left it.** Same four flags at 56 studs in all three takes; NO HOT CORES no longer
  flips (ours 0.4 % in every take, the reference 1.2-1.6 % here and 0.9-2.4 % in Phase B). Twinkle is 27-30
  against 48-54: no NO SPARKLE flag in any of the three takes, but it sits at about half the reference (Phase B's
  BUILD 11 was flagged at 22.7 / 53.2), so that flag is near.
- **The flight has two NEW flags, and they are the price of fault 1.** On the place's mid-grey floor the wake is a
  dark-blue blade: 33-52 % of our pixels darken the picture (FIREBALL 5-6 %) and the average brightness gain is
  -2 to +2 against +8 to +10. Beside a 22.8-stud additive fireball our flight now measures as an object, not as
  light. On a pale floor only alpha-blended blue holds, so this is by design, but the flags count. Only one flight
  take was filmed; the gain is far from the threshold.
- The scale-matched flight row (`--normalise`) still says SPARSE: 10-20 % of our own box against 60-64 %: a lance
  beside a ball.

## Line-up (final, BUILD 17)

`d5tu_lineup_final_light.jpg`, `d5tv_lineup_final_dark.jpg`: Phase B's cameras (every subject alone, 56 studs from
its own contact point, ours also at 19 studs), rows flight, contact, +0.1 s, +0.5 s; the flight row was filmed on
BUILD 17.

**Builder's reading, a claim (rule 5a): a reviewer answers the question, not me.**
- Flight row, pale floor: at 56 studs ours is now a blue blade with a ring head and a spot on the floor; at 19
  studs a ring with a white core on a tapering blade. It is findable at a glance, and it is still a thin thing
  beside a 22-stud fireball.
- Contact, pale floor, 56 studs: a small white core with blue spikes and the blue tail of the wake; the palest
  subject at contact in Phase B, now it has an edge, and it is still the smallest picture of the row.
- Scale-matched column: unchanged in kind from Phase B (sits with ICESHOT-1 and ICE-BARRAGE at contact and +0.1 s,
  holds the clearest shape at +0.5 s); the plume at +0.5 s on the dark board is blue.
- My answer to "which one is the odd one out for quality": at 56 studs ours and ARZIE-BLUE are the two small
  subjects; I would not pick ours as the one odd one out, and it is not level with ICESHOT-1 or ICE-BARRAGE. If a
  reviewer picks column 1, the 70 cap applies.

## Scores (builder's claim)

Caps (rule 5a): SMALL and SHORT cap Shape at the middle band. The amended rule lets size that comes from the use
stop capping "only when the effect is plainly readable at its use distance": I claim the flight now is, on the
boards of fault 1, but that is the reviewer's call, so the cap stays on in my total. HARD EDGES caps Texture and
Colour, NO HOT CORES caps Colour, and the new DIM / OBJECT, NOT LIGHT flags of the flight also sit on Colour
(already at its cap).

| Criterion | Weight | Phase B | Phase C | Cap | Why |
|---|---:|---:|---:|---|---|
| Artistic direction and visual identity | 15 | 11 | 12 | none | Phase B's condition for 12 was "a head that reads as a designed body at 56 studs": the head now has a front (rim, corona, face), fins and a blade wake, and reads as a blue arrowhead from the side and a ring head-on (`d5t_fault1_glance.jpg`, `d5t_fault1_side56_crop.jpg`). Not 13: beside FIREBALL the flight measures as a dark object, and the head is small on the dark floor. |
| Shape language and silhouette | 10 | 7 | 7 | SMALL, SHORT: max 7 | Front and back read in all four flight views on the pale floor; cap unchanged (see above). |
| Motion and animation quality | 15 | 11 | 11 | none | Hit motion 4.89-5.27 against 6.33-6.88 at 56 studs (74-77 %), scale-matched above the reference; flight motion above FIREBALL's. Unchanged in kind. |
| Timing and impact | 15 | 12 | 12 | none | Unchanged; the blue burst behind the flash does not lengthen it (white layers still 2-3 frames). Camera feel off in every take, not judged. |
| Texture and mesh quality | 15 | 11 | 11 | HARD EDGES: max 11 | The fins use the kit's `crystal_shard`, the blade the kit's tapered toon strip, the rim and corona catalogue rings. Contrast 4.1-4.3 against 2.3-2.8. |
| Layering and spatial depth | 10 | 7 | 7 | none | Floor cue adds a ground layer to the flight. Twinkle at 56 studs 27-30 against 48-54. |
| Colour composition and lighting | 10 | 7 | 7 | HARD EDGES, NO HOT CORES, DIM: max 7 | Pale-floor contact and the plume are fixed; the flight is a dark-blue object on mid and pale floors (new DIM flag). |
| Technical functionality and optimisation | 10 | 8 | 8 | none | Robustness in full, all counts back to 0; five overlapped worst frame 22 ms between two baselines of 19 ms. Heavier than BUILD 14: 302 live instances per shot at the peak (265), 1,560 for five (1,416). Three unexplained long frames in final-build passes (stall log). |

- **Total: 75 / 100** (Phase B 74). Target 90: **not reached.** Pass: no.
- The gate at 70 (line-up) is the reviewer's to apply or not.

## Required checks (Phase C)

| Check | Result | Evidence |
|---|---|---|
| "Before" in the views Phase B did not film, light and dark | done | `d5ta_before_flight_views.jpg`, sheets `d5ta_b14_light_*.jpg`, `d5tb_b14_dark_*.jpg` |
| Matched before / after boards for the four faults | done | `d5t_fault1_*.jpg`, `d5t_fault2_contact.jpg`, `d5t_fault3_plume.jpg`, `d5t_fault4_first_person.jpg` |
| Glance test, target's camera, pale floor, 0.25 / 0.5 / 0.75 | done | `d5t_fault1_glance.jpg` |
| Pair shots as Phase B, three hit takes, scale-matched flight row with `--normalise` | done; flight one take | table above |
| Final line-up light and dark with the flight on the final build | done | `d5tu_lineup_final_light.jpg`, `d5tv_lineup_final_dark.jpg` |
| Robustness in full on the final build | pass: start 0; replay x2 peak 302, end 0; five overlapped peak 1,560, end 0; hard cancel mid-flight 68 to 0 in the same frame; soft cancel empty after 1.30 s, onHit not called; hard cancel inside the tell 11 to 0 next frame; soft cancel inside the tell empty within 0.8 s; rapid 6 x 0.2: six hits, peak 1,722, end 0; modes charged, miss at range (1.50 s), floor, wall, another angle, with the tell, quality 1, quality 2: all end 0 instances, 0 live | `evidence/demos/DEMO-PROJECTILE/raw/d5t_robust_b17.txt` |
| Kit patch 9: `ProjectileEffect.reset` against the demo's own cleanup | reset twice after a shot and after the robustness run: no error, 0 live, 0 instances; client log: 0 errors that are not the reference place's own sound / animation load failures | - |
| Quality 1 on film | pass: head, blade, blue-rimmed flash, crown and rim all there | `d5tw_quality1.jpg` |
| Frame times beside a baseline before and after, same session | baseline worst 19 ms (mean 16.7), five overlapped worst 22 ms (mean 16.7), baseline after worst 19 ms: the two baselines agree | `evidence/demos/DEMO-PROJECTILE/raw/d5tw.txt` |
| Push and install check | revision 160; installed `DemoProjectile` source equals the disk file; sweep 18 modules, 0 failed; templates rebuilt by the installed module: 14 templates, 199 emitters, 8 trails, 193 mesh parts; one replay: peak 302, end 0 | - |
| Prohibited shortcuts | pass: no generated asset, no new asset id, kit and catalogue textures only, no text | - |

## Where the references are still better (Phase C)

1. **Light against object, now in flight too.** FIREBALL is light on any floor; our wake is a dark-blue blade on
   mid and pale floors (DIM, OBJECT NOT LIGHT) and light only on dark ones.
2. **Volume at equal distance** (cover 10 against 24-27, height 33-34 against 59-69), **fine inner line work**
   (contrast 4.1-4.3 against 2.3-2.8), **white at distance** (0.4 % against 1.2-1.6 %), **the linger** (twinkle
   27-30 against 48-54): all as in Phase B, none of them was in this round.
3. **The head on a dark floor** is smaller and dimmer than BUILD 14's star.

## Stall log (Phase C)

23 recordings (`d5ta`-`d5tw`) plus one throwaway per Play session. **Void: `d5ts`** (line-up light): four frames
of 53-71 ms in the "ours at 19" pass at contact +0.4 to +0.6 s; filmed again as `d5tu` (worst 21 ms). **Kept with
a note: `d5tn`**: one 66 ms frame in the dark 56-stud BUILD 17 pass at contact +0.51 s; the board uses that pass
only from +0 to +0.12 s. The first draft take `d5tc` had one 49 ms frame after contact. All three long frames were
in passes of the new build between +0.4 and +0.6 s after a character hit; no BUILD 14 pass had one. An interleaved
count (six shots each, same session, no recording, window +0.15 to +1.0 s after contact) gave worst frames of
21-25 ms for BUILD 14 and 22-34 ms for BUILD 17: slightly worse, no stall. **Not explained.** Every other judged
pass: worst 18-34 ms, 60 fps cap.

## Not verified (Phase C)

Camera feel (off in every take); a second and third flight pair take; the flight views on BUILD 17 itself (filmed
on 16, see "Batches"); the head-on views at quality 1 and 2; the charged shot's new head and fins on film (it ran
in the robustness count only); the floor cue on slopes, steps, gaps and moving floors (flat floor only); the
cause of the three long frames; any take on revision 160 beyond the one replay; the demo place (never run by me);
phones and low-end devices; two real players.

## Lead review of BUILD 17 (round 2, Phase C), 2026-12-05, 07:17

Opened by the lead: `d5t_fault1_flight_light.jpg`, `d5tu_lineup_final_light.jpg`, `d5tv_lineup_final_dark.jpg`,
`d5t_fault4_first_person.jpg`. Read from the builder's tables, not opened: the pair boards, the contact and plume
boards, the quality-1 sheet.

- **Fault 1 (flight) is fixed for the pale floor.** From the side at 56 studs the lance is a dark-blue tapered
  blade instead of a faint streak; from the target's own camera it is a blue ring with a white core at all three
  fractions of the flight (small at 0.25), with a spot on the floor under it. On the dark backdrop at 56 studs it is
  a small blue-white dot with a short streak: findable, smaller and dimmer than BUILD 14's star.
- **Faults 2 to 4:** contact has a blue edge on the pale floor; the plume is blue; no chunk crosses the rooted
  player's first-person view. What remains there: the end of the wake blade as a navy wedge at the bottom centre
  for two or three frames at contact. The lead reads that as the shot arriving, not as a fault.
- **The line-up question, answered by the lead:** in the scale-matched column ours is not the odd one out (the
  cage with its ring at +0.5 s is the strongest ice picture on the dark board). At 56 studs it is the smallest
  picture of its row by its use. **The gate at 70 does not apply. The 75 stands.** Target 90 not reached.
- **Rule 5a and the size cap:** the scale-matched hit pair is clean in all three takes and the flight now reads at
  its use distance on the pale floor, so SMALL and SHORT are size from the use for the **hit**. They stay as caps
  on Shape for the **flight on a dark map** (a dim dot at 56 studs), together with the new DIM beside FIREBALL.
  No row moves.
- **The cost of the fix is real and stated:** beside FIREBALL the flight now flags DIM and OBJECT NOT LIGHT (a
  dark-blue blade darkens a third to half of its pixels on a mid-grey floor). That is the price of a shot that
  can be found on a pale floor; a game with dark maps only would turn the wake back toward light.
- **Not verified, carried into the handoff:** the flight views on BUILD 17 itself (filmed on 16; 17 changed only
  the character-hit handler), a second and third flight pair take, the charged shot on film, the floor cue on
  slopes and gaps, the cause of three long frames (53 to 71 ms) at contact +0.4 to +0.6 s on the new build.
- **Decision:** BUILD 17 is the pre-freeze projectile and goes into the demo place (runtime revision 160).
- Feedback folded in by the lead: `categories/projectiles.md` (Phase C list), `testing/visual-review.md` (what
  the flags cannot know on a pale floor; the target's camera after any wake change).

# Round 2, Phase B (2026-12-05 06:21, BUILD 14)

Rubric: `evaluation/rubric.md`, rule 5a in full. Sheets are under `captures/demos/DEMO-PROJECTILE/`, batch prefix
`d5s`; raw film logs, cue times, frame-time lines and the `pair_metrics.py` outputs are in
`captures/demos/DEMO-PROJECTILE/_tools_d5s/raw/`. Place: `reference_work_a.rbxl` (the local copy of the reference
place), Play, client. Every pair is ours and a clone of the reference in ONE recording, same camera distance,
contact on the same cue, with a bare frame of the same camera.

> **Interim note (05:58), kept.** Line-up v1: `d5sh_lineup_v1_light.jpg`, `d5si_lineup_v1_dark.jpg` (BUILD 11 =
> revision 1; every subject filmed alone by the same camera rule, 56 studs from its own contact point; column 2 is
> ours at 19 studs, the scale-matched view). "Before" pair boards of BUILD 9: `d5sb_before_hits_board.jpg`,
> `d5sc_before_flight_board.jpg`.

- **Package revision:** DemoProjectile BUILD 14 (BUILD 10 = revision 1, BUILD 11 = its tuning, BUILD 12-13 =
  revision 2, BUILD 14 = one defect fix found on the final sheets: the dark chunks). No new asset. The runtime asset
  78147062732539 was NOT pushed in this phase: BUILD 14 is on disk and was installed from disk.
- **Use card (unchanged, binding):** cooldown 6 s, range 90, 60 studs/s, root 1.2 s inside 7 studs.
- **Batches:** `d5sb`/`d5sc` BUILD 9 before (hits, flight); `d5sd`/`d5se` BUILD 10; `d5sf`/`d5sg` BUILD 11;
  `d5sh`/`d5si` line-up v1; `d5sj` BUILD 12 hits; `d5sk`/`d5sl` BUILD 13 hits and flight; `d5sm`/`d5sn` line-up v2
  (BUILD 13); `d5so`-`d5sr` BUILD 13 checks, target views, cadence, load; `d5ss` BUILD 14 hits; `d5st`/`d5su` line-up
  final (BUILD 14); `d5sv` BUILD 14 target views, quality 1, charged. `d5sa` is superseded (the reference's muzzle
  stood inside our box). The flight was not filmed again on BUILD 14: no flight layer changed after BUILD 13.

## Pair metrics, before and after (`pair_metrics.py`; ours / reference)

Hit windows are seconds after contact, flight windows seconds after release. **Every SMALL and SHORT below is "a
7-stud root by use beside 22-25-stud references"** (ICESHOT-1 about 25 studs, FIREBALL 22.8); the scale-matched
rows (ours at about a third of the distance) are there to judge the look apart from size.

| Pair, window | Build | cover | darker | white_hot | motion | twinkle | contrast | height | Flags |
|---|---|---|---|---|---|---|---|---|---|
| hit 56 vs ICESHOT-1, 0-0.5 | 9 before | 9/27 | 0/5 | 0.5/1.8 | 1.53/6.61 | 3.3/52.8 | 3.94/2.55 | 30/62 | NO HOT CORES, STILL, HARD EDGES, NO SPARKLE, SMALL, SHORT |
| | 10 | 10/23 | 6/3 | 0.3/1.1 | 4.68/6.96 | 15.9/60.5 | 4.59/2.91 | 32/56 | NO HOT CORES, HARD EDGES, NO SPARKLE, SMALL, SHORT |
| | 11 | 9/23 | 8/4 | 0.1/0.9 | 5.34/7.29 | 22.7/53.2 | 4.77/2.76 | 32/60 | NO HOT CORES, HARD EDGES, NO SPARKLE, SMALL, SHORT |
| | 12 | 9/24 | 3/2 | 0.3/1.5 | 5.35/7.25 | 31.5/62.2 | 4.35/2.46 | 33/58 | NO HOT CORES, HARD EDGES, SMALL, SHORT |
| | 13 | 9/23 | 4/7 | 0.5/1.2 | 5.60/7.21 | 30.6/58.8 | 4.23/2.50 | 32/67 | HARD EDGES, SMALL, SHORT |
| | 14 final | 10/26 | 4/2 | 0.4/2.4 | 4.96/6.52 | 31.7/54.3 | 4.35/2.49 | 34/78 | NO HOT CORES, HARD EDGES, SMALL, SHORT |
| hit 56 vs ICESHOT-1, 0.5-1.5 | 9 before | | | | | | | 28/51 | SHORT |
| | 14 final | 9/3 | 1/0 | 0.6/0.0 | 2.14/0.54 | 26.4/6.2 | 4.16/1.11 | 39/42 | none |
| ours at 19 vs ICESHOT-1 at 56, 0-0.5 (scale-matched) | 9 before | 46/22 | | | 2.96/4.20 | 3.6/22.0 | 3.77/1.66 | | NO SPARKLE |
| | 11 | | 19/7 | 3.3/2.1 | 7.46/5.27 (B10) | 29.6/24.9 | | | none |
| | 14 final | 58/23 | 10/4 | 5.4/1.9 | 6.83/5.07 | 35.5/27.4 | 3.25/1.91 | 100/79 | none (the tool's "check the box": ours fills it) |
| same, 0.5-1.5 | 9 before | | | 12.8/0.3 | | | | | none |
| | 14 final | 53/11 | 3/1 | 8.4/0.2 | 3.45/1.64 | 41.8/24.3 | 3.25/1.58 | 100/89 | none |
| hit 31 vs ARZIE-BLUE, 0-0.5 | 9 before | | 0/71 | | 1.45/6.40 | 1.2/21.3 | | 46/71 | STILL, NO SPARKLE, SHORT |
| | 11 | | 9/71 (B10) | | 5.28/7.84 (B10) | | | 49/74 | SHORT |
| | 14 final | 18/22 | 4/73 | 1.1/0.0 | 5.47/6.97 | 30.7/18.2 | 3.63/2.68 | 51/71 | SHORT |
| same, 0.5-1.5 | 9 before | | | | | | | | SHORT |
| | 14 final | 18/6 | 2/66 | 1.6/0.0 | 2.46/1.60 | 30.3/0.9 | 3.54/1.79 | 59/57 | none |
| flight 98 vs FIREBALL, 0.1-0.7 | 9 before | 1/58 | 1/7 | 0.1/0.0 | 4.34/3.68 | 54.1/16.2 | 3.14/1.23 | 9/89 | SMALL, SHORT |
| | 11 | 2/61 | 15/8 | 0.0/0.0 | 3.98/3.78 | 53.7/11.9 | 3.26/1.29 | 11/90 | SMALL, SHORT |
| | 13 (= 14) | 2/62 | 10/6 | 0.0/0.0 | 3.56/3.44 | 48.3/14.0 | 3.14/1.19 | 12/86 | SMALL, SHORT |
| ours at 33 vs FIREBALL at 98, 0.05-0.36 | 9 before | 6/54 | 2/5 | 0.8/0.0 | 6.07/4.16 | 48.8/2.7 | 2.42/1.27 | 35/82 | SMALL, SHORT |
| | 11 | 7/54 | 7/8 | 0.4/0.1 | 5.07/5.06 | 33.1/6.2 | 2.31/1.47 | 40/99 | SMALL, SHORT |
| | 13 (= 14) | 8/56 | 7/9 | 0.5/0.0 | 5.61/4.31 | 35.7/1.4 | 2.48/1.39 | 42/83 | SMALL, SHORT |

Empty cells: not copied into this table; the full outputs are `evidence/demos/DEMO-PROJECTILE/raw/pm_before_*.txt`, `pm_b10_*.txt`, `pm_b11_*.txt`,
`pm_b12_hits.txt`, `pm_b13_*.txt`, `pm_b14_hits.txt`.

What the table says:
- **Gone since "before":** STILL (motion at 56 studs 1.53 to about 5, the reference about 7; scale-matched 6.83
  against 5.07) and NO SPARKLE (twinkle at 56 studs 3.3 to about 31, scale-matched 35.5 against 27.4, beside
  ARZIE-BLUE 30.7 against 18.2).
- **Still there at the reference's own distance:** HARD EDGES (contrast 4.35 against 2.49: crystal and a crisp ring
  beside a soft shell), SMALL and SHORT (by use), and NO HOT CORES in two of the last three takes (ours 0.3-0.5 %
  near-white, the reference 1.2-2.4 % from take to take: the flag flips on the reference's own spread, so it counts).
- **Scale-matched hit: no quality flag in any build after 9.** Flight stays SMALL and SHORT even at a third of the
  distance: the head is about 3 studs across against a 22.8-stud ball, so that row is not scale-matched in fact.
- No pass of any take had a frame over 50 ms in the judged window (worst 27 ms, see "Stall log").

Boards: `d5sb_before_hits_board.jpg`, `d5sc_before_flight_board.jpg` (before); `d5sd_b10_hits_board.jpg`,
`d5se_b10_flight_board.jpg`, `d5sd_b10_hits_close.jpg`, `d5se_b10_flight_close.jpg` (revision 1);
`d5sj_b12_hits_close.jpg`, `d5sk_b13_hits_board.jpg`, `d5sl_b13_flight_board.jpg` (revision 2);
`d5ss_b14_hits_board.jpg` (final). Before and after with the same cameras and boxes: `d5sk_before_after_hit56.jpg`,
`d5sk_before_after_hit19.jpg`, `d5sk_before_after_arzie.jpg`, `d5sl_before_after_flight.jpg` (BUILD 9, 11, 13).

## Line-up

- v1 (BUILD 11): `d5sh_lineup_v1_light.jpg`, `d5si_lineup_v1_dark.jpg`. v2 (BUILD 13): `d5sm_lineup_v2_light.jpg`,
  `d5sn_lineup_v2_dark.jpg`. **Final (BUILD 14): `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg`.** Same
  cameras in all three: every subject alone, 56 studs from its own contact point, plus ours at 19 studs; rows flight,
  contact, +0.1 s, +0.5 s. ICESHOT-1, ARZIE-BLUE and ICE-BARRAGE have no flight phase as placed; FIREBALL has no
  impact phase (its cells are marked).
- **v1, my answer: ours was the odd one out.** At 56 studs the smallest and least luminous subject, a small crystal
  crown where the others are volumes of light; in the scale-matched column grey soot at +0.5 s and a flat pale disc
  over the target.
- **Final, my answer: I can no longer name ours as the one odd one out for quality, and it is not level with the two
  best either.**
  - Scale-matched column: at contact and +0.1 s it sits with ICESHOT-1 and ICE-BARRAGE on both backdrops (white core
    with spikes, a turning shell, blue mass, a ring on the floor, sparkle); at +0.5 s it is the only subject that
    still holds a readable shape, which is its job (the root).
  - At 56 studs it is one of the two small subjects, with ARZIE-BLUE. On the dark board ARZIE-BLUE is the weakest
    picture. On the light board ours is the palest at contact (a white flash on a white floor).
  - It is still the different one in kind: solid crystal where the others are light, a thin lance in the flight row
    beside a 22-stud fireball, and its shell has no fine inner line work like ICESHOT-1's.
- **Gate:** by my reading the 70 cap does not apply. This is a self-given reading (rule 5a calls it a claim): a
  reviewer who picks column 1 of `d5st_lineup_final_light.jpg` as the odd one out should take 70 as the total.

## Scores

Caps first (rule 5a): SMALL and SHORT cap Shape at the middle band (shown harmless for the hit on the scale-matched
row, not for the flight); HARD EDGES caps Texture and mesh and Colour at the middle band (the scale-matched row is
not flagged, but its contrast is 1.7 times the reference's too, so it is not shown harmless); NO HOT CORES caps
Colour. STILL and NO SPARKLE are gone, so Motion and Layering carry no cap.

| Criterion | Weight | Score | Cap applied | Our evidence | Reference evidence | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 11 | none; held in the middle band by the flight | `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg`, `d5ss_b14_hits_board.jpg` | ICESHOT-1, ICE-BARRAGE, ARZIE-BLUE, FIREBALL in the same boards | One idea from release to break (pinned in a closing ring of ice), its own design, now made of light and coloured mass as well as crystal. The flying head is a blue comet with a white core at 33 studs and a streak at 98: the thing the eye follows for up to 1.5 s is still the plainest part. 12 needs a head that reads as a designed body at 56 studs. |
| Shape language and silhouette | 10 | 7 | SMALL, SHORT: middle band, max 7 | `d5ss_b14_hits_board.jpg` rows 1-3; `d5sl_b13_flight_board.jpg`; `d5so_c13_range88.jpg`; `d5sv_c14_target_views.jpg` | ICESHOT-1 and FIREBALL in the same frames | Front and back of the shot read; crown open to the caster and tallest behind the target; the rim stays on the 7-stud line; from 88 studs behind the caster the hit is a white flash and then a blue crown. Capped: at equal distance it is a third of the references' height. |
| Motion and animation quality | 15 | 11 | none (STILL gone) | `d5sk_before_after_hit56.jpg`, `d5sk_before_after_hit19.jpg`; motion rows above | ICESHOT-1 same frames | Turning cloud mass and nova shell, ordered eruption with overshoot, rolling ground mist, shackles that close, a plume, a sparkle field. Scale-matched it out-moves the reference (6.83 / 5.07); at 56 studs it reaches 76 % of it (4.96 / 6.52). Torn between 11 and 12, so 11; 12 needs parity at the reference's own distance. |
| Timing and impact | 15 | 12 | none | `d5ss_b14_hits_board.jpg` +0.03 to +1.0; `d5sq_c13_two_casts_6_s_apart.jpg`; cue lines in `evidence/demos/DEMO-PROJECTILE/raw/d5sq.txt` | ICESHOT-1, ARZIE-BLUE same frames | Dip, a 2-3 frame white star, shell and ring by +0.1, eruption, a hold that counts down, cracks whitening, break at +1.2 s. Two casts 6 s apart: 0 live shots and 0 instances left before the second. Camera feel was off in every Phase B take and is not judged. |
| Texture and mesh quality | 15 | 11 | HARD EDGES: middle band, max 11 | `d5ss_b14_hits_board.jpg` row 2; `d5sv_c14_checks.jpg` (charged, close) | ICESHOT-1 same frames | UV-mapped crystal with lit and dark faces; every particle layer uses a catalogue texture chosen by a preview at its real size (the two "swirl" flipbooks are thin arcs and were replaced by cloud books for mass). The reference's shell has fine dark and light line work inside a soft volume; ours is a ball, a ring and cloud shapes. |
| Layering and spatial depth | 10 | 7 | none (NO SPARKLE gone) | `d5ss_b14_hits_board.jpg` +0.1 to +0.5; twinkle rows above | ICESHOT-1, ARZIE-BLUE same frames | Three scales, shade-blue twins under the light layers, mist on the floor and above, a field of glints that leaves the ring. Sparkle is at parity scale-matched (35.5 / 27.4) and at 58 % at 56 studs. Torn between 7 and 8, so 7. |
| Colour composition and lighting | 10 | 7 | HARD EDGES, NO HOT CORES: middle band, max 7 | `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg` | all four references | White core, pale to mid to deep blue falloff, shade blue for grounding; holds on light and dark. At 56 studs the near-white share is a fifth to a half of the reference's, and the plume at +0.5 s reads grey on the dark backdrop. |
| Technical functionality and optimisation | 10 | 8 | none | `evidence/demos/DEMO-PROJECTILE/raw/d5s_robust_b13.txt`; frame lines in `evidence/demos/DEMO-PROJECTILE/raw/d5so.txt`, `d5sr.txt`, `d5sv.txt`; `d5so_c13_checks.jpg` | rubric budget | Replay, 5 overlapped, hard and soft cancel, both cancels inside the tell, rapid 6 x 0.2, six modes: live shots and instances back to 0 every time. Same Play session: idle baseline worst frame 18-19 ms, one shot 19-21 ms, quality 1 19 ms, five overlapped 27 ms (one frame). The root stays heavy: 265 instances per shot at the peak, 1,416 for five. |

- **Total: 74 / 100** (Phase A provisional 71). Target 90: **not reached.**
- **Pass (90+ with all criteria scored):** no.
- **Not verified:** camera feel strength (off in every take); quality 2 (1 and 3 filmed); the flight on BUILD 14 (no
  flight layer changed after BUILD 13); the full 90 studs (88 filmed); the target's first-person view during the
  flight; phones and low-end devices; anything with two real players; the pushed runtime asset.

## Required checks (Phase B)

| Check | Result | Evidence |
|---|---|---|
| Pair in one recording, bare frame, pair metrics | done for hits (56, 19 against 56, 31) and flight (98, 33 against 98) | boards and `evidence/demos/DEMO-PROJECTILE/raw/pm_*.txt` above |
| Line-up, light and dark, subjects in view 2-3 s | done three times with the same cameras | `d5sh`/`d5si`, `d5sm`/`d5sn`, `d5st`/`d5su` |
| Quality 1 filmed | pass: flash, ring, crown and rim all there, fewer glints (BUILD 14: no chunks at quality 1) | `d5so_c13_checks.jpg` cells 1-2 (BUILD 13), `d5sv_c14_checks.jpg` cells 1-2 (BUILD 14) |
| Two casts 6 s apart | pass: second contact 6.00 s after the first; 0 live, 0 instances before it | `d5sq_c13_two_casts_6_s_apart.jpg`, `evidence/demos/DEMO-PROJECTILE/raw/d5sq.txt` |
| Charged hit close up | pass, no stall across the contact (worst frame 19 ms) | `d5sv_c14_checks.jpg` cells 3-6, `d5sv_c14_charged_close.jpg` |
| Range from behind the caster | pass at 88 studs: the lance stays a visible streak, the hit is a flash then a crown | `d5so_c13_range88.jpg` |
| Frame time with a baseline from the same Play session | pass: see Technical | `evidence/demos/DEMO-PROJECTILE/raw/d5so.txt`, `evidence/demos/DEMO-PROJECTILE/raw/d5sr.txt` |
| Rooted target's own view | first person: the flash fills the view for about 0.2 s, two ice chunks cross it at +0.12 s, by +0.7 s the view is clear with shackle crystals at both screen edges and a closing halo; third person from behind: the rig stays visible above the crown | `d5sv_c14_target_views.jpg` (BUILD 13: `d5sp_c13_target_views.jpg`, black lumps in the face, fixed in BUILD 14) |
| Cleanup, repeat, overlap, cancel | pass by counts, BUILD 13 in full and BUILD 14 re-check | `evidence/demos/DEMO-PROJECTILE/raw/d5s_robust_b13.txt` |
| Kept from Phase A | use card, phase order, UV-mapped crystal stakes, rim on the 7-stud marker, three endings (character, surface, miss at 90 studs: 1.50 s) | `evidence/demos/DEMO-PROJECTILE/raw/d5s_robust_b13.txt` mode lines |
| Prohibited shortcuts | pass: no generated asset, no new asset id, catalogue textures only, no text | - |

## Where the references are still better (Phase B)

1. **The flying body.** FIREBALL covers 62 % of its box, ours 2 % at the same distance and 8 % at a third of it. The
   ICESHOT-1 and ICE-BARRAGE balls carry a pattern; our head is a white core in a blue cloud on a tapering wake.
2. **Volume at equal distance.** At 56 studs the burst covers 10 % against 26 % and stands 34 % against 78 %. By use,
   but it is what a viewer sees first in column 1 of the line-up.
3. **Fine inner line work.** ICESHOT-1's shell is a soft volume crossed by thin dark and light arcs. Ours is a ball,
   a ring and cloud shapes: contrast 4.35 against 2.49.
4. **White at distance.** Near-white share 0.4 % against 1.2-2.4 % in the first half second at 56 studs.
5. **The linger.** ICESHOT-1's glints drift across about 40 studs; ours leave the ring by a few studs (twinkle 32
   against 54 at 56 studs).
6. **Residue colour.** Our plume at +0.5 s reads as grey smoke on the dark backdrop.
7. **Light against object.** The hold is solid crystal. It is the design and the root needs a shape that lasts, but
   it is why ours is told apart at a glance.

## What to revise next

- A head with a patterned body of its own (a small UV-mapped crystal core that turns inside the cloud), judged at 56.
- Thin arc layers inside the nova shell in the first 0.15 s (the thin-arc "swirl" books fit that job, at LE 1).
- A bluer plume; a wider glint drift for the linger.
- A lighter root at quality 1 and 2 (fewer mesh parts).
- Film camera feel on and judge its strength.

## Stall log (Phase B)

22 judged recordings (`d5sa`-`d5sv`), 0 void: no pass had a frame over 50 ms (worst 27 ms, five overlapped; all
others 18-23 ms). `d5sa` is superseded for geometry, not for stalls. One idle recording discarded, one throwaway
recording per Play session. The recorder left gaps of up to 0.079 s between recorded frames (reported by
`process_batch.ps1`); the game's own frame log shows no stall at those moments. The frame cap was not constant: some
passes ran at about 200 fps (mean 5 ms) and others at 60, so compare worst frames across passes, not means.

## Lead review of BUILD 14 (round 2, Phase B), 2026-12-05, 06:27

Opened by the lead: `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg` (whole boards). Read from the
builder's tables, not opened: the pair boards and the before / after boards.

- **The line-up question, answered by the lead (who did not build it).** In the scale-matched column ours is not
  the odd one out: at contact and +0.1 s it sits with ICESHOT-1 and ICE-BARRAGE, and at +0.5 s the crystal cage
  with its ring is the clearest picture on the dark board. At 56 studs it is small by its use. **The gate at 70
  does not apply. The 74 stands.**
- **The flight row is the weak one, and it is a use fault, not a taste point.** At 56 studs on the pale floor the
  lance is a faint streak with a small head. A rooting skill shot is dodged by its flight picture; the target sees
  it head-on, where a thin lance is a dot. Phase B never filmed that view. SMALL and SHORT keep their cap for this
  phase (rubric rule 5a, amended today: size that comes from the use stops capping only when the effect is plainly
  readable at its use distance).
- Also visible: contact is white on white on the pale floor; the plume reads grey on the dark board; two chunks
  still cross the rooted player's first-person view at +0.12 s.
- **Decision:** one narrow round, Phase C (`briefs/demo5_projectile_phaseC.md`, batch `d5t`, BUILD from 15, place
  `reference_work_a.rbxl`): the flight (head-on read, side read on a pale floor), the pale-floor contact, the
  residue colour, the first-person chunks. Nothing else changes.
- BUILD 14 was not pushed by its builder; any later push of the runtime carries it (the push packs every demo file
  on disk). The demo place holds BUILD 11 until the lead installs a later one.
- Feedback folded in by the lead: `categories/projectiles.md` (Phase B list), `references/reference-textures.md`
  (look at a texture at the size you use it), `testing/visual-review.md` (the reference's own take-to-take spread;
  the affected player's view; the phase the opponent reacts to), `evaluation/rubric.md` rule 5a (who answers the
  line-up question; size that comes from the use).

# Round 2 (2026-12-05 04:30, BUILD 9, Phase A)

Rubric: `evaluation/rubric.md`. Sheets are under `captures/demos/DEMO-PROJECTILE/`, batch prefix `d5r`.

**Every score in this round is provisional.** Phase A has no pair shot: the comparison boards below are stills from two
recordings (ours in the demo place, the references from the shipped evidence sheets), at the same camera distance per
pair. By rubric rule 5a nothing rests above the middle band (45-75 % of the weight) on their strength, so the visual
criteria are capped at the top of the middle band and the card cannot pass in this phase whatever it looks like.
Phase B (a pair in one recording, `pair_metrics.py`) decides the real numbers.

- **Package revision:** DemoProjectile BUILD 9 (a full rewrite of BUILD 5; rounds: BUILD 6-7 first full look pass,
  BUILD 8 revision 1, BUILD 9 revision 2). Mesh kit v3 (four UV-mapped crystal meshes). Runtime Model 78147062732539.
- **Still line-up boards:** `d5r_lineup_stills_1.jpg` (BUILD 7, made first) and `d5r_lineup_stills_2.jpg` (BUILD 9):
  travel beside FIREBALL (cam dist 133) and ICE-BARRAGE (98), hit beside ICESHOT-1 (56) and ARZIE-BLUE (31), at
  contact, about +0.1 s and about +0.45 s, plus a 3x row of ours alone.
- **Phase boards (`testing/phase_board.py`, reference side from the shipped sheets):**
  `d5r_phase_hit_vs_ICESHOT-1.jpg` (contact, +0.10, +0.50, +1.30; the last of ours is 0.18 s late, flagged by the tool),
  `d5r_phase_travel_vs_ICE-BARRAGE.jpg`, `d5r_phase_travel_vs_FIREBALL.jpg` (launch, mid, late).
- **Before / after of the two revision rounds:** `d5r_before_after_revisions.jpg`. Rows 1, 3 and 4 are matched in
  camera and phase. Row 2 (target's eye) is matched in camera only: the BUILD 7 recording had 0.6 s stalls, so its two
  frames are later in the flight than the BUILD 9 frames. Do not read a size change from row 2.
- **Our batches:** `d5rb`-`d5rc` (BUILD 6), `d5rd`-`d5re` (BUILD 7), `d5rf`-`d5rh` (BUILD 8), `d5ri`-`d5rj` (BUILD 9).
  `d5ra` (dark 3D view) and `d5rk` (59 frames in 30 s) are invalid recordings; nothing is cited from them.
- **Stated use (unchanged, binding):** aimed rooting skill shot. Cooldown 6 s, range 90, 60 studs/s, root 1.2 s inside
  7 studs. The caster sees it from behind at 15-25 studs, the target head-on, others side-on.

| Criterion | Weight | Score (provisional) | Cap applied (rule, value) | Our evidence (sheet, cell time) | Reference evidence | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 11 | rule 5a stills: middle band, max 11 | `d5r_lineup_stills_2.jpg` all rows; `d5ri_hit_close_slow.jpg`; `d5rj_flight_side40.jpg` | ICESHOT-1 `r09_close_peak.jpg`, ARZIE-BLUE `r02_close_peak.jpg`, FIREBALL `s13`, ICE-BARRAGE `r08_side_peak.jpg` | It is light now, not a navy object: a white-hot star head on a blue braided wake, a white angular flash out of a dark frame, then a crown of lit crystal on a ring that counts down. One idea ("pinned in a closing ring of ice") from launch to break. Against the references at their distances it is small (by its 7-stud use) and its travelling body has less mass than FIREBALL's or the ICE-BARRAGE orb. |
| Shape language and silhouette | 10 | 7 | rule 5a: middle band, max 7 | `d5rf_hit_top_ring.jpg` +0.55-0.90 (rim on the 7-stud marker); `d5rj_flight_side100.jpg`; `d5rj_flight_targeteye.jpg`; `d5ri_hit_behind20_full.jpg`; `d5rf_hit_target_third_person.jpg` | ICE-BARRAGE `r08_side_peak.jpg` | Front and back of the shot are clear side-on at 40, 98, 100 and 133 (bright star head, tapering wake). Head-on it is a growing four-point star with a spiked pulse ring, not a dot. The crown is open toward the caster and tallest behind the target; an upright needle of light marks the hit from 67 studs. Weak spot: from the target's own eye height in first person the hold shows only the rim arc and two low shards at the bottom of the frame. |
| Motion and animation quality | 15 | 11 | rule 5a: middle band, max 11 | `d5rj_flight_close_slow.jpg` (0.25x); `d5ri_hit_close_slow.jpg` (0.25x); `d5rf_hit_slow_closeups.jpg` (0.25x close crops, BUILD 8) | ICESHOT-1 `r09_close_peak.jpg` +0.108 | Flight: rolling lance, bow pulse every 0.18 s, hoops left in the world, braided wisps, shed glitter. Hit: stakes erupt centre outward in three steps over 0.12 s with overshoot, swirl shells turn, chips and mist go outward, the noose ring draws in for 1.1 s, cracks whiten from +0.88 s, break at +1.2 s with falling shards. The ICESHOT orb at +0.1 still has more internal motion (a turning mass with dark crescents four times our size). |
| Timing and impact | 15 | 11 | rule 5a: middle band, max 11; cadence not filmed on BUILD 8-9 | `d5rf_hit_slow_closeups.jpg` (dark dip frame, 2 flash frames at 60 fps, ring at the rim by +0.15); `d5rf_hit_top_ring.jpg` (break at contact +1.2); `d5rh_feel_target_third_person.jpg`, `d5rh_feel_behind20.jpg` | ICESHOT-1 `r09_close_peak.jpg` +0.006 | The arc the review asked for is there: dip on the frame before contact, angular white flash for 2-3 frames, shock ring that runs to the rim and stays, ordered eruption, a hold that counts down, a break on the root's last frame. Camera feel (hit-stop 0.06 s, shake 0.32, FOV punch -3) is in the code and ran in two passes, but its strength cannot be judged from stills. |
| Texture and mesh quality | 15 | 11 | rule 5a: middle band, max 11 | `d5rf_hit_slow_closeups.jpg`; `d5r_before_after_revisions.jpg` rows 1 and 3; `d5r_trails_alone_v_vs_notv.jpg` | ICESHOT-1 `r09_close_peak.jpg` | Stakes are UV-mapped faceted crystal with a light and a dark face, a bright edge and an inner glow texture; the cracked twin whitens. Every particle layer a viewer looks at uses a reference-pack texture (ids in `DemoProjectile.md`). Trails: the two reference strips draw along the length; the dark partner uses `trail_soft_v` (soft across the width) where the plain texture draws a hard-edged slab. |
| Layering and spatial depth | 10 | 7 | rule 5a: middle band, max 7 | `d5ri_hit_close_slow.jpg`; `d5rh_dark_hit_close18.jpg`; `d5rf_hit_top_ring.jpg` | ICESHOT-1 `r09_close_peak.jpg`; ARZIE-BLUE `r02_close_peak.jpg` | Three scales in the hit frames (ring and crown, shards and swirl shells, chips and glints), dark partners inside the light (dip, flash spikes, navy swirl, dark chips, floor shade, dark trail, dark needle). ARZIE-BLUE's dark debris and ICESHOT's crescents are still bolder dark accents than ours. |
| Colour composition and lighting | 10 | 7 | rule 5a: middle band, max 7 | `d5rh_dark_hit_close18.jpg`; `d5rh_light_hit_close18.jpg`; `d5rh_dark_flight_side40.jpg`; `d5rj_launch_behind_dark.jpg` | ICE-BARRAGE, ICESHOT-1 | White-hot cores with colour in the falloff (pale to mid to deep blue), navy and ink only as grounding. Holds on black and on white (on white the rim blooms out but the crystals keep it readable). The release no longer tints the caster on the dark backdrop and no ring crosses the caster's head from behind. |
| Technical functionality and optimisation | 10 | 6 | top withheld: no usable frame-time run, quality 1 and cadence not filmed on BUILD 9 | robustness table in `DemoProjectile.md`; `d5re_end_wall.jpg`, `d5re_end_floor.jpg`, `d5re_end_miss.jpg` | rubric budget | Counts: replay x3, 5 overlapped, hard and soft cancel mid-flight, hard cancel inside the tell, rapid 6 x 0.2, five modes: live shots back to 0 every time, the live folder empties by itself about 3.2 s after contact, instance count flat over 9 shots. Lower than round 1 because the frame-time comparison is unusable (the client stalled 0.5-2.4 s every few seconds with nothing playing) and the root is heavy: 61 mesh parts and up to 229 particles. |

- **Provisional subtotal:** 71 / 100 (the same number as round 1 by coincidence of the caps: five criteria sit at the
  top of the middle band and cannot move until Phase B).
- **My own reading, not a score:** with a real pair I would expect high 70s to low 80s, not 90. What holds it under
  90 is listed under "Where the references are still better".
- **Not verified:** frame time under load; camera feel strength; quality 1 look on BUILD 8-9 (it ran without error in
  the stress loop, it was not filmed); the 2-casts-6-s-apart cadence on BUILD 8-9; the charged hit close up (the one
  pass has a 0.6 s stall across the contact); Phase B itself.
- **Pass (90+ with all criteria scored):** no.

## `still_metrics.py` output (provisional; board `d5r_still_metrics_2.jpg`)

Cells of `d5r_lineup_stills_2.jpg`, HUD line and time labels cut out. Ours first, reference second.

| Pair | cover | white_hot | colour | ink | contrast | hue | Flags |
|---|---|---|---|---|---|---|---|
| travel d133 vs FIREBALL | 4 % / 9 % | 0.0 / 0.0 | 0.0 / 2.0 | 0 / 0 | 1.37 / 1.97 | n/a / 42 | PALE OR SMALL, SMALL |
| travel d98 vs ICE-BARRAGE | 5 % / 8 % | 0.0 / 3.1 | 0.0 / 0.0 | 0 / 0 | 2.13 / 2.66 | n/a / n/a | none |
| flash d56 vs ICESHOT-1 | 3 % / 22 % | 0.3 / 6.8 | 0.0 / 0.0 | 0 / 0 | 5.54 / 3.02 | n/a / n/a | SMALL, BUSY OR HARD |
| flash d31 vs ARZIE-BLUE | 9 % / 9 % | 1.0 / 0.2 | 0.1 / 1.1 | 0 / 0 | 6.10 / 5.99 | 218 / 233 | WHITE-OUT, PALE OR SMALL |
| body d56 vs ICESHOT-1 | 4 % / 29 % | 0.1 / 8.3 | 0.1 / 0.4 | 0 / 0 | 7.05 / 3.43 | 213 / 217 | SMALL, BUSY OR HARD |
| body d31 vs ARZIE-BLUE | 11 % / 18 % | 0.8 / 0.0 | 0.7 / 4.5 | 0 / 0.1 | 7.09 / 4.87 | 213 / 233 | WHITE-OUT, PALE OR SMALL |
| linger d56 vs ICESHOT-1 | 3 % / 15 % | 0.0 / 5.1 | 0.2 / 0.0 | 0 / 0 | 6.99 / 2.26 | 215 / n/a | SMALL, BUSY OR HARD |
| linger d31 vs ARZIE-BLUE | 8 % / 12 % | 0.0 / 0.0 | 0.9 / 0.4 | 0 / 0 | 7.91 / 3.65 | 215 / 234 | BUSY OR HARD |

How to read these on ice (for the lead):
- **SMALL is true and is the use.** 7 studs against a 25-stud orb. But the ICESHOT-1 and ICE-BARRAGE cells also hold
  the reference stage's six white dotted discs, and the tool counts them as subject and as white-hot. Most of
  ICESHOT's 6.8 / 8.3 / 5.1 % white_hot and part of its cover at +0.5 s are those discs, not the effect.
- **`colour` is close to blind on ice.** It wants HSV S above 0.5; our palette (and ICESHOT's) is pale blue by design
  (#b0d1ff has S 0.31), so both sides read 0.0-0.9 % and "PALE OR SMALL" fires against orange fire and against
  ARZIE's saturated violet. That flag says "different palette", not "washed out".
- **`ink` misses navy.** Every cell reads 0.0 % although ours has navy and ink partners and ICESHOT has dark crescents:
  V below 0.15 only catches near black, and dark partners over a lit floor are not that dark.
- **WHITE-OUT against ARZIE-BLUE** compares a contact flash that is meant to be white for 2-3 frames with an effect
  that has no white phase at that time. Harmless here.
- **BUSY OR HARD is a fair pointer.** Our subject is hard-edged crystal; the references are soft energy masses. It is
  the design (the stakes are the hero), but it is also why ours looks more like objects in the linger row.
- **The backdrop guess held** on both stages (uniform rows). Our head at 133 studs is a few pixels of white and
  vanishes in the 320-pixel copy, so travel white_hot reads 0.0 where the picture shows a white head.

## Required checks (round 2)

| Check | Result | Evidence |
|---|---|---|
| Default demo shot flies 45+ studs and is filmed as its own phase | pass: 47.5 studs, 0.79 s; side at 40 and 100, behind the caster at 20, target's eye | `d5rj_flight_side40.jpg`, `d5rj_flight_side100.jpg`, `d5rg_flight_behind20.jpg`, `d5rj_flight_targeteye.jpg` |
| Contact on the exact frame, dip before it | pass (dip spawned from a look-ahead ray one frame early; burst and root in the hit callback) | `d5rf_hit_slow_closeups.jpg` cells 1-2 |
| Shock lands on the 7-stud rim and the rim stays | pass | `d5rf_hit_top_ring.jpg` +0.37 to +1.26 (marker ring) |
| Hold counts down, break when the root ends | pass: cracks from +0.88 s, noose ring draws in, break at contact +1.2 s | `d5rf_hit_top_ring.jpg`; `d5rf_hit_slow_closeups.jpg` cells 13-16 |
| Every Beam / Trail filmed alone; `_v` twin where the kit texture is used | pass: core and wisp are reference strips, dark partner uses `trail_soft_v`; the non-`_v` texture filmed for contrast | `d5r_trails_alone_v_vs_notv.jpg`, `d5re_trail_*.jpg` |
| Three endings | pass (BUILD 7 footage; those templates did not change after) | `d5re_end_wall.jpg`, `d5re_end_floor.jpg`, `d5re_end_miss.jpg` |
| Charge wake kept | pass, blades made smaller in BUILD 9 (BUILD 8 footage) | `d5rh_charged_flight_side40.jpg` |
| Readable on light and dark backdrops | pass | `d5rh_dark_hit_close18.jpg`, `d5rh_light_hit_close18.jpg`, `d5rh_dark_flight_side40.jpg` |
| Cleanup, repeat, overlap, cancel | pass by counts (not filmed) | `DemoProjectile.md` robustness table |
| Quality 1, cadence | not verified on BUILD 8-9 | recording `d5rk` invalid |
| Reference-language rule | partly verified: additive light with dark grounding only, and a reference-pack texture on every particle layer (seen in the sheets and the layer table). The share of layers per reference was not counted layer by layer; by texture id 18 of the 29 reference ids in use come from the ICESHOT pack (it is the ice pack), with own sizes, timings and motion | layer table in `DemoProjectile.md` |
| Prohibited shortcuts | pass: no generated texture, mesh or animation; meshes by the Blender kit procedure; no text | - |

## Fit to use (round 2)

- **Caster, behind at 15-25:** the shot leaves as a star and shrinks along its own wake; the hit 47 studs away is a
  flash, an upright needle of light and then the crown, tallest stakes behind the target (`d5ri_hit_behind20_full.jpg`,
  `d5r_before_after_revisions.jpg` row 4). At the full 90-stud range this was not filmed.
- **Target, head-on:** a growing star with a pulsing spike ring for 0.8 s, then the flash; the burst leaves the view
  in about 0.2 s (`d5rj_flight_targeteye.jpg`). In third person the root reads fully
  (`d5rf_hit_target_third_person.jpg`). In first person at eye height it does not: gap.
- **Others, side-on:** direction and speed read at 40, 100 and 133 (`d5rj_flight_side*.jpg`, `d5rj_ref_flight_*.jpg`).
- **6 s cooldown:** the hit owns the target's 7 studs for 1.2 s and is gone 2 s later; nothing fills the screen
  beyond the flash frames. Not filmed at the real cadence on the final build.

## Where the references are still better (round 2)

1. **Mass in flight.** FIREBALL and the ICE-BARRAGE orb are bodies ten times our width with internal motion. Ours
   is a thin lance of light by its use; at 100+ studs it is a streak with a bright head and little inside it.
2. **The energy volume at +0.1 s.** ICESHOT-1's turning orb with dark crescents is larger, denser and more layered
   than our swirl shells, which last a quarter of a second and sit behind the crystal.
3. **The linger.** ICESHOT-1 leaves a drifting sparkle field across 40 studs; ours keeps its glints inside the ring.
4. **Dark accents.** ARZIE-BLUE's dark debris and smoke are bolder; ours are present but small at distance.
5. **Soft against hard.** Our hold is hard-edged crystal with little soft matter around it, so the linger row reads as
   objects more than as energy.

## What to revise next

- Phase B pair shot first; do not tune further on stills.
- A first-person cue for the rooted target (frost at the screen edge of the world, or taller front shards).
- More soft cold around the crown during the hold (slow mist shells), to answer point 5.
- A lighter root at quality 1 and 2 (fewer mesh parts) once a clean frame-time run exists.

## Lead review of BUILD 9 (round 2, Phase A), 2026-12-05, about 04:45

Looked at large: `d5r_lineup_stills_2.jpg`, `d5r_phase_hit_vs_ICESHOT-1.jpg`. Not looked at: the other sheets named
above.

- **The provisional 71 stands.** It cannot pass on stills and the builder says so.
- **Line-up, the lead's reading: ours is the odd one out, and not only by size.**
  - Travel: at 133 and 98 studs ours is a hairline with a white dot. FIREBALL and the ICE-BARRAGE orb are bodies.
    A 7-stud rooting shot has reason to be smaller than a 25-stud showpiece, but the head, the thing the eye
    follows for 0.8 s, has no body of its own: in the 3x row it is a star on a braided thread.
  - Hit: the flash is a clean angular white star, small. At +0.1 s ours is a dome, a ring and stakes where ICESHOT
    has a turning mass. The hold is crystal objects on a ring with almost no soft matter round them, where ICESHOT
    leaves a drifting sparkle field and ARZIE smoke and debris.
- **Keep:** the idea (pinned in a closing ring of ice), the phase order, the UV-mapped crystal stakes (the first
  demo that uses a designed mesh as the hero of a phase), the rim on the 7-stud marker, the three endings.
- **`still_metrics.py` was changed after this round** on the builder's notes (new rows `tint`, `lighter`, `darker`;
  a `flash:` label turns WHITE-OUT into a note; a palette note replaces PALE OR SMALL when the pale-colour area
  matches; new flag NO DARK). Three ARZIE-BLUE pairs of `d5r_lineup_stills_2.jpg` measured again with it: contact,
  notes only; body, WHITE-OUT (0.7 % against 0.0 %) and PALE OR SMALL (strong colour 0.6 % against 4.3 %, pale
  colour 3.8 % against 12.9 %); linger, BUSY OR HARD (8.51 against 3.61). What survives the tool's blind spots:
  less coloured mass than ARZIE in the body phase, and hard edges in the hold. Still provisional.
- **Decision: Phase B in the reference place when it is free.** It opens with one revision on the evidence above,
  then the pair shots:
  1. a head with a body (two to three studs across by default, a turning or flickering inner layer, a colour body
     at negative LightEmission round a small white core: the orb's round-2 recipe at small scale);
  2. the wake as one closed, tapering body, particles only as breakup;
  3. soft cold matter in the body phase and the hold (mist shells, a sparkle field that drifts past the ring for
     one to two seconds);
  4. bolder dark accents.
  Pair shots at 31 and 56 studs beside ICESHOT-1 and ARZIE-BLUE, and one scale-matched row (ours filmed at about a
  third of the reference's distance, so both fill the same share of the frame) to judge the look apart from size.
- Mesh kit v3 (Model 95647178999302, four `crystal_*` meshes) is recorded in `references/mesh-vfx.md` section 5.

---

# Round 1

Rubric: `evaluation/rubric.md`. Score only what the cited captures show. Sheets are under `captures/demos/DEMO-PROJECTILE/`.

- **Package revision:** SKILL (lab copy 2026-12-05), DemoProjectile BUILD 5. The `d5f`-`d5k` sheets are BUILD 4-5, and BUILD 4 to 5 removed only RibbonDark. The `d5_still_side100_*` stills are BUILD 3; BUILD 4 brightened the ribbon.
- **Primary comparison references** (all reconstructed playback):
  - ICESHOT-1: `captures/ref/ICESHOT-1/r09_close_slow.jpg`, impact
  - ICE-BARRAGE: `r08_side.jpg`, travel side-on at about 98 studs
  - FIREBALL: `s13_moving_-Z_60_studs_s_side.jpg`, travel
- **Our batches:** d5a-d5b (BUILD 1), d5c-d5d (BUILD 2), d5e (BUILD 3), d5f-d5i (BUILD 4), d5j-d5k (BUILD 5), plus stills. Baseplate lighting, quality 3, 1x unless stated.
- **Stated use:** an aimed skill shot that roots. Cooldown 6 s, range 90, 60 studs/s; root 1.2 s inside 7 studs. Seen by the caster from behind at 15-25, by the target head-on, by others side-on.

| Criterion | Weight | Score | Cap applied (rule, value) | Our evidence (sheet, cell time) | Reference evidence (sheet, cell time) | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 11 | none (5 of 5 axes differ; use card filled; swap test passes) | `d5k_react_character_final.jpg` +0.62-1.4; `d5j_final_player_20.jpg`; `d5h_final_wide_60.jpg` | ICESHOT-1 `r09_close_slow.jpg` +0.03-0.1; ICE-BARRAGE `r08_side.jpg` | A dark crystal lance with a white nose, then a stake cage on a frost patch: "pinned here" in one frame at 20-60 studs. Not top: in flight at 60-100 the lance is a small dash with no motif. ICE-BARRAGE's streak is a stronger travel identity. |
| Shape language and silhouette | 10 | 7 | 60-stud cap not applied (the cage reads at 60 and 120). Marker: the edge sits on the 7-stud ring (`d5f_marker_top.jpg` +0.66-1.9). | `d5h_final_wide_60.jpg`, `d5h_final_wide_120.jpg` +0.65-1.95; `d5f_marker_top.jpg`, `d5f_marker_low.jpg`; `d5_still_side100_plain.jpg`; `d5f_headon_eye.jpg` | ICE-BARRAGE `r08_side.jpg` +0.1-0.37 | Sharp shapes on theme. The root reads from front, side and top. Not top: the plain lance at 100 side-on and at 120 is a few pixels wide. Head-on it is a dot with rings until about 15 studs out. |
| Motion and animation quality | 15 | 11 | none | `d5j_final_launch_close_slow.jpg` (0.25x); `d5j_final_impact_arrival_slow.jpg` (0.25x); `d5e_r2_player_20.jpg` +1.68-1.95; `d5k_react_charged_side_40.jpg`; `d5k_react_miss_end_final.jpg` | ICESHOT-1 `r09_close_slow.jpg`; FIREBALL `s13_moving_-Z_60_studs_s_side.jpg` | Several purposeful motion types (listed below). No popping in the slow sheets. Not top: the lance itself is a rigid, constant-speed object with little secondary motion in flight. ICESHOT's swirl and dissolve are richer. |
| Timing and impact | 15 | 11 | first-visible cap not applied (+0.015); top withheld (no peak flash frame) | `d5e_r2_player_20.jpg` +0.015 / +0.186-0.218; `d5j_final_impact_arrival_slow.jpg` +0.383 / +0.432; `d5f_marker_low.jpg` +1.65; `d5g_cadence_2_casts_6s.jpg` | ICESHOT-1 `r09_close_slow.jpg` +0.006-0.097 | The tell answers within one frame, the release sits on the arm's release key, and the impact is on the contact frame (same frame in code). The hold equals the gameplay 1.2 s, the scene is clear by +2.5, and the real cadence was filmed. Not top: no dip before contact and no 2-3 frame peak that owns the screen; the 0.25x sheet samples only every 0.05-0.06 s. |
| Texture and mesh quality | 15 | 10 | none | `d5_still_trailend_r3_nodark.jpg` (stakes and patch close); `d5_still_floor_r2.jpg`; `d5j_final_top.jpg`; recipe preview `assets/textures/demo_projectile/_preview.jpg` | ICESHOT-1 `r09_close_peak.jpg` / `r09_close_slow.jpg` | Own frost patch (ferns, double rim) and crack star; crystal meshes with a glowing spine; angular shard families. Middle: the spine is a box-projected strip (stretched streaks on the facets), the particles are library cards, and ICESHOT's wisp and bloom textures have more internal detail. |
| Layering and spatial depth | 10 | 7 | none (dark partners: lance body, HaloDark, ReleaseDark, mist darks, patch shade, crack stain) | `d5j_final_side_40.jpg`; `d5f_marker_low.jpg`; `d5j_final_top.jpg`; `d5h_final_wide_light.jpg` | ICESHOT-1 `r09_close_slow.jpg` | Ground contact (patch, ring, stakes, crack stain), a cage with volume from low and top views, and the target inside it. Not top: the ribbon trail has no dark partner since RibbonDark was removed. The impact has two scales of detail, not three. |
| Colour composition and lighting | 10 | 7 | none (passes light and dark) | `d5h_final_wide_dark.jpg`; `d5h_final_wide_light.jpg`; `d5k_react_character_final.jpg` | ICE-BARRAGE `r15_wide_bg_dark.jpg` | A 5-step ladder (ink, deep, glacier, pale, blue-white) with white only on the nose, release and burst stars. Holds on white (the dark lance and navy patch) and on black (glowing spines and rim). Not top: the release light still tints the caster blue on the dark backdrop (+0.20-0.27), and the stakes and patch sit close in value at 28+ studs. |
| Technical functionality and optimisation | 10 | 7 | top withheld (no clean-place install, capped frame times) | robustness table in `DemoProjectile.md`; `d5i_overlap_x4.jpg`; `d5i_rapid_6x0_2.jpg`; `d5i_final_q1.jpg`; `d5g_cancel_*.jpg`; all reaction sheets | rubric budget (CHARA 77 particles per hit) | 0 leaked, 0 enabled after 20 plays (q3 and q1), rapid 6 x 0.2, 5 overlapped plus a hard reset, and wall reset. Every reaction was filmed in both states. Quality 1 keeps the lance, ribbon, burst and stakes. A root hit is about 103 particles at q3 (above CHARA's 77 for a hit, but it also carries a 1.2 s state). |

Motion types in "Motion and animation quality":
- an inward gather,
- a kickback,
- the lance drawn out of the hand, then rolling,
- a spiral,
- shed with drag and gravity,
- stakes snapping up with overshoot, holding, then cracking into pieces with gravity,
- hanging mist,
- the trail detaching,
- an arm cast with wind-up, release and overshoot,
- a frozen pose on the target.

- **Verified subtotal:** 71 / 100
- **Unscored:** none.
- **Not verified:** an uncapped frame-time run, a clean-place install, and a matched-fov 100-stud sheet pair (the stills are matched).
- **Pass (90+ with all criteria scored):** no

## Required checks
| Check | Result | Evidence |
|---|---|---|
| Release / impact aligned with the action | pass (tell +0.015; release +0.19-0.22 on the arm key; impact on the contact frame) | `d5e_r2_player_20.jpg`, `d5j_final_impact_arrival_slow.jpg` |
| Silhouette readable from two gameplay views and distances | pass for the root (front, side, top, 20-120); partial for the plain lance at 100+ | `d5h_final_wide_60.jpg`, `d5h_final_wide_120.jpg`, `d5j_final_side_40.jpg`, `d5_still_side100_plain.jpg` |
| Readable on light and dark backdrops | pass | `d5h_final_wide_light.jpg`, `d5h_final_wide_dark.jpg` |
| All assets resolve | pass (after a warm-up play) | every d5f-d5k sheet |
| Cleanup | pass | `DemoProjectile.md` robustness table |
| Repeat / overlap / cancel / quality 1 survive | pass | `d5i_overlap_x4.jpg`, `d5i_rapid_6x0_2.jpg`, `d5g_cancel_soft.jpg`, `d5g_cancel_hard.jpg`, `d5i_final_q1.jpg` |
| Prohibited shortcuts | pass | own textures (recipe), shipped meshes, hand-keyed clips, no generators |
| Fit to use | pass with stated reasons | below |

## Fit to use
Stated use: an aimed rooting skill shot, every 6 s, dodgeable, 7-stud root for 1.2 s.

| Check | Result | Evidence (sheet, cell time) | Note |
|---|---|---|---|
| Use card filled, every answer has a design consequence | pass | `DemoProjectile.md`, Use card | |
| Real cadence | pass | `d5g_cadence_2_casts_6s.jpg` | The first impact is gone by +2.5. The second cast starts clean at +6.0. |
| Real camera: caster from behind | pass | `d5j_final_player_20.jpg`, `d5e_r2_player_20.jpg` | The gather ring at the hand reads. The muzzle ring still briefly crosses the head (+0.25-0.32), smaller than in round 1. |
| Target head-on (eye height) | partial | `d5f_headon_eye.jpg` +0.007-0.905 | A white point with a faint light pool from 60 studs; the bow rings face the camera from about 15 studs (+0.74-0.9). Readable as "coming at me" but small early. On contact the burst mist fills the view for about 0.2 s. |
| Others side-on at 100 | pass (small) | `d5_still_side100_plain.jpg`, `d5_still_side100_charged.jpg` | Direction reads (bright nose ahead, trail behind). |
| Honest extent (marker pass) | pass | `d5f_marker_top.jpg` +0.66-1.9, `d5f_marker_low.jpg` | The patch rim sits on the 7-stud red ring and the outer stakes stand just inside it. |
| Honest duration | pass | `d5f_marker_low.jpg` +0.39 up, +1.65 crack | The stakes stand for the 1.2 s root. |
| Reactions filmed in both states: hit kind | pass | `d5k_react_character_final.jpg`, `d5e_r2_react_wall.jpg`, `d5f_r3_react_floor.jpg`, `d5k_react_miss_end_final.jpg` | Three different endings: a cage, a shatter on the surface, a fizzle. |
| Reactions filmed in both states: charge | pass | `d5_still_side100_plain.jpg` vs `_charged.jpg`; `d5k_react_plain_wide.jpg` vs `d5k_react_charged_wide.jpg` | Told apart side-on at 100 by the row of wake blades. The impact has taller stakes and a tomb. |
| Any start / end point | pass | `d5g_other_angle.jpg` | 36 studs from another side, no caster. |
| Swap test | pass | `d5k_react_character_final.jpg` | |
| Clear time shorter than the time to the next action | pass | `d5g_cadence_2_casts_6s.jpg` | |

## Where the references are still better
1. **Impact energy:** ICESHOT-1 owns the screen for 3 frames with a bloom sphere and swirling wisps (`r09_close_slow.jpg` +0.006-0.097). Our impact peak is a small flash and star; the cage carries the moment (`d5j_final_impact_arrival_slow.jpg` +0.432).
2. **Travel read at range:** ICE-BARRAGE's long white streak with an orb head reads at 98 studs (`r08_side.jpg`); our plain lance is a short dash (`d5_still_side100_plain.jpg`).
3. **Texture richness:** ICESHOT's wisps and sparkle families have more internal detail than our library cards and our box-projected spine.

Where ours is better for its use:
- The gameplay area and time are shown exactly (7 studs, 1.2 s).
- The three endings differ.
- The charge adds a new element.
- Nothing white lingers.

## What to revise next
1. A 2-3 frame impact peak: an angular ice flash, plus a short dark dip on the frame before contact.
2. Travel at range: a longer, thin pale streak tail (life about 0.5 s, narrow) or a dark-cored ribbon that does not read as a slab, so the plain lance reads at 100.
3. Head-on: a brighter, larger nose star in the last 30 studs; keep the burst mist out of the target's eye line (Direction "Front" on the shooter's side).
4. UV-mapped lance and stake meshes (a kit mesh request), so the spine can be a designed texture instead of a box projection.
5. An uncapped perf run and a clean-place install.

## Lead review of BUILD 5 (round 1)

I looked at `d5k_react_character_final.jpg`, `d5j_final_impact_arrival_slow.jpg` and `d5h_final_wide_60.jpg`. I agree
with 71. The use is designed well: the rim is the root radius, the stakes stand for the root time, the three endings
differ, the charge adds an element, and the cage reads as a blue ring of spikes at 60 studs. What holds it at 71:

1. **The travel has no screen time.** The stage's default shot flies about 11 studs: the lance exists from +0.206 to
   +0.387 (`d5k_react_character_final.jpg`). A projectile demo whose flight lasts 0.19 s shows a launch and a hit, not a
   projectile. The default shot must fly 45 studs or more, and the flight has to be worth watching: at 60 studs the
   lance is a dash (`d5h_final_wide_60.jpg` +0.257 to +0.354), its roll is invisible on a symmetric body, and nothing
   about it changes on the way.
2. **The hit has no peak.** In the 0.25x sheet the cage is simply there at +0.432 (`d5j_final_impact_arrival_slow.jpg`):
   no dip before contact, no frame that owns the screen, no shock reaching the rim, all stakes up at once.
3. **The stakes read as spotted cones.** One shape and size, a box-projected spine that breaks into dots, no facets.
   The hero object of the whole effect is the weakest surface in it.
4. **The 1.2 s hold is dead.** From +0.62 to +1.65 nothing moves, and nothing tells the rooted player how long is
   left: the break comes unannounced.
5. **The ribbon and trails used strips that lay sideways** (found the same evening: kit patch 5,
   `captures/tests/AXIS/axis_x_files_left_v_twins_right_top.jpg`). The "pale hard-topped slab" of the removed dark
   trail was very likely that. With the `_v` twins the dark partner can come back.
6. Head-on the shot is a white point until 15 studs; the release light tints the caster on dark.

Kept for round 2: the use card, the rim and timing, the three endings, the charge wake, the launch tell.
