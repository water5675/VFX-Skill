# Scorecard: DEMO-AURA, Rebuild ("Jadefire", BUILD 20)

Rubric: `evaluation/rubric.md`. Sheets are under `captures/demos/DEMO-AURA/` (prefix `d3x`). Scored by the builder:
a claim until a reviewer repeats it. The client approved the look on the v4 line-up boards ("the aura looks great");
that approval is about the look and is not used as evidence for any criterion.

- Build: DemoAura BUILD 20 (`DEMOAURA-B20`), rebuilt from zero 2026-12-05. The final build is the v4 build of the
  line-up boards; two later changes do not touch the quality-3 steady look (the light pool moved to quality tier 1,
  the closing shade of the timed end became emerald).
- Primary comparison reference: R6-AURA, original playback, in the same shot (clone, never the original). Secondary:
  LQ-SAIYAN, KING-AURA, GALACTIC-AURA (line-up and wide pair).
- Batches: line-up d3xv-d3xy; pair d3xu; states d3xz, d3x2b, d3x2c, d3x2f. Baseplate stage, quality 3, 1x. Our rig
  carries the R6 dummy's colours (grey torso) in the pair and state shots.
- Line-up gate (rule 5a): ours is not the odd one out for quality on any of the four boards
  (`d3x_lineup_v4_10_light.jpg`, `_10_dark`, `_24_light`, `_24_dark`); on the light backdrop R6, GALACTIC and KING
  wash out more than ours. No 70 cap.
- Pair flags (final build, corrected crop boxes): none beside R6 (close 8 and wide 22); beside LQ-SAIYAN at 22 studs
  STILL (motion 2.61 against 5.50) and NO SPARKLE (twinkle 8.3 % against 23.2 %). Not fixed (a tuning trial changed
  nothing, `d3x_v4_vs_trial.jpg`), so both caps are applied: Motion and Layering stay in the middle band.

| Criterion | Weight | Score | Cap applied | Our evidence | Reference evidence | Observation |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 12 | none | `d3x_lineup_v4_10_dark.jpg`, `d3x_lineup_v4_10_light.jpg`, `d3x_rev4.jpg` | same boards (R6, GALACTIC, KING, SAIYAN in the row) | An emerald spirit flame with the body inside and three sweeping crescent ribbons: recognisable in one frame and not a recolour of any of the four. Not higher: the flame itself is the SAIYAN idea in another colour until the crescents are seen, and they are thin at 24 studs. |
| Shape language and silhouette | 10 | 7 | none (no SMALL / SHORT flag) | `d3x_lineup_v4_24_dark.jpg`, `d3x_state_group.jpg` (30 and 60), `d3x_state_move.jpg` | `d3x_lineup_v4_24_dark.jpg` | A tall tapering flame on a ringed disc, picked out at 60 studs. Not higher: four wearers together merge into one wall that hides the bodies behind; the crescents do not read at 60. |
| Motion and animation quality | 15 | 10 | STILL beside SAIYAN: middle band | `d3x_rev4.jpg`, `d3x_final_metrics_SAIYAN.jpg`, `d3x_state_move.jpg`, `d3x_state_events.jpg` | `d3x_rev4.jpg` (SAIYAN, R6) | Several kinds of motion (rising tongues, licks, orbiting crescents at three rates, turning floor, leaping sparks, lean when running); livelier than R6 in the close pair (4.66 against 2.72). SAIYAN's flame changes twice as much per frame. |
| Timing and impact | 15 | 11 | none | `d3x_state_events.jpg` (start-up, surge, timed end, break), `d3x_state_meter30.jpg` | not filmed side by side this round (older `captures/ref/R6-AURA/b13_wide_startup.jpg`, `b13_wide_shutdown.jpg`) | Start-up in layers from the skin outward (steady by 1.3 s), a surge with a clear white frame, a timed end that winds down in order in 0.9 s, a break that is gone in one frame. Top band withheld: no same-shot comparison of start-up or shutdown; the timed end leaves a green haze for about 0.8 s. |
| Texture and mesh quality | 15 | 12 | none (every texture is a catalogue texture of the place) | `d3x_rev4.jpg` close row, `d3x_tier3_floor.jpg` | `d3x_rev4.jpg` (R6) | Place textures on every layer; crisp flame tongues, a fine seal and two thin rims on a see-through disc. Not higher: R6's sigil ring and floor star are more ornate; no mesh is used. |
| Layering and spatial depth | 10 | 7 | NO SPARKLE beside SAIYAN: middle band | `d3x_rev4.jpg`, `d3x_lineup_v4_10_dark.jpg` (three-quarter row) | same | Six tiers in every steady frame; flames behind and low flames in front of the body, crescents passing in front and behind, floor, sparkle at three sizes. |
| Colour composition and lighting | 10 | 8 | none (no DIM / NO HOT CORES / OBJECT flag; gain +22.4 against R6 +13.5, white-hot 5.5 % against 4.3 %) | `d3x_lineup_v4_10_dark.jpg`, `d3x_lineup_v4_10_light.jpg`, `d3x_rev4_metrics.jpg` | same | White and mint cores, emerald body, deep emerald floor; holds on white and on black. Not higher: on a bright blue sky the additive flame drifts toward aqua. |
| Technical functionality and optimisation | 10 | 8 | none | robustness table in `DemoAura.md`; `d3x_state_quality.jpg`; `d3x_state_events.jpg` row 5 (quality 1) | aura budget 400-900 live (rubric) | 0 leaks and nothing left enabled after overlapping restarts, break and stop edge cases clean; modelled steady particles 103 / 301 / 483 at quality 1 / 2 / 3; four wearers cost about 1.2 ms on average (p95 +3.4 ms) under a 60 fps cap. Not higher: 76 emitters and 62 beams is heavy for a worn effect; no other device; Highlight limit not exercised. |

- **Verified subtotal:** 75 / 100
- **Unscored:** none. Not verified: start-up and shutdown beside a reference in the same shot; a second device;
  more than four wearers; real avatars.
- **Pass (90+ with all criteria scored):** no

## Required checks, rebuild
| Check | Result | Evidence |
|---|---|---|
| Silhouette readable from two views and distances | pass (front and three-quarter, 10 / 24; group at 30 / 60) | line-up boards, `d3x_state_group.jpg` |
| Readable on light and dark backdrops | pass | `d3x_lineup_v4_10_light.jpg`, `d3x_lineup_v4_24_dark.jpg` |
| All assets resolve | pass (catalogue ids only) | every d3x sheet |
| Cleanup, repeat, overlap, cancel | pass | `DemoAura.md` robustness table |
| Quality 1 survives | pass | `d3x_state_quality.jpg`, `d3x_state_events.jpg` row 5 |
| Fit to use | pass with reasons: who is awakened reads at 30 and 60; full, half and last 3 s differ at 30; the wearer's view ahead stays clear when running. Weak: half against a quarter; a tight group | `d3x_state_meter30.jpg`, `d3x_state_group.jpg`, `d3x_state_move.jpg` |

## Where each reference is still better
- LQ-SAIYAN: flicker and spark size (motion 5.50 against 2.61, twinkle 23.2 % against 8.3 % at 22 studs).
- R6-AURA: more ornate halo and floor artwork; floor contrast 4.05 against 2.60 at 22 studs.
- KING-AURA: floor spread of 10 and more studs with specks; ours ends at 6.
- GALACTIC-AURA: stronger flames on the skin itself.

---

# History: Scorecard: DEMO-AURA (Verdant Crown), round 2 (rejected by the client 2026-12-05)

Rubric: `evaluation/rubric.md`. Score only what the cited captures show. Sheets are under `captures/demos/DEMO-AURA/`.

- Package revision: SKILL (lab copy 2026-12-05) / VFXKit `Kit.VERSION` 1.0.0; DemoAura BUILD 9 (`DEMOAURA-B9`); sheets
  from BUILD 5-8 as listed (BUILD 9 changed only the own light's range, not re-filmed)
- Primary comparison reference: R6-AURA, original playback (`captures/ref/R6-AURA/b13_*`); secondary GALACTIC-AURA
  (`b15_*`); JOYBOY checked for "flame behind the body"
- Our batches: before set d3va-d3ve (BUILD 4); d3vf (primary subset); d3vg-d3vp (BUILD 5-8); boards `d3v_*.jpg`.
  Baseplate stage lighting, quality 3, 1x unless stated; 0.25x sheets for startup and shutdown (`Kit.loop` speed)
- Stated use: an awakened form (meter, up to 45 s, at most every 90 s, wearer hits harder), wearer camera 10 studs,
  others 30-60 studs at eye height in a group, up to four wearers.

| Criterion | Weight | Score | Cap applied (rule, value) | Our evidence (sheet, cell time) | Reference evidence (sheet, cell time) | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 11 | none (5 of 5 axes differ, swap test passes, use card filled) | `d3vh_close_4_steady.jpg`; `d3vn_close_8_steady.jpg`; `d3vj_group_eye_30_front.jpg` | R6 `b13_close_steady.jpg`; GALACTIC `b15_close_steady.jpg` (`d3v_phase_galactic_close.jpg`) | A flame made of broad leaf tongues behind the body, a gold-tipped leaf crown and a leaf rosette seal: "nature spirit awakened" in one frame at 4-14 studs. Not top: from 22 studs out the mantle reads as "green flame" and the leaf idea is gone; GALACTIC's core stays itself further out. |
| Shape language and silhouette | 10 | 7 | 60-stud cap no longer applies (readable at 60) | `d3vj_group_eye_60_front.jpg`, `_60_side.jpg`, `_60_light.jpg`, `_60_dark.jpg`; `d3v_before_after_group60.jpg`; busiest frame `d3vo_wearer_10_full.jpg` / `d3vl_wearer_10_run_full_10s.jpg` | R6 `b13_wide_steady.jpg` | The awakened rig is picked out of four at 60 from front and side on grey, light and dark (a tall flame above the heads; BUILD 4 was a speck). Pose, arms and the view ahead stay clear on the wearer's busiest frame. Not top: at 60 it is one flame blob, the crown does not read; four wearers merge into one wall (`d3vk_4_wearers_wide_26.jpg`). |
| Motion and animation quality | 15 | 11 | none | `d3vk_wide_startup_slow.jpg`, `d3vk_wide_shutdown_slow.jpg` (0.25x); `d3vm_wearer_10_run_full_10s.jpg` (10 s, 1x); `d3v_react_stand_run.jpg`; `d3vn_wide_surge_22.jpg` | R6 `b13_close_steady.jpg` | Several purposeful motion types: inward gather, updraft with a drawn curl, a torn tip shedding leaves, crown counter-spin and bloom with overshoot, lean and trailing leaves when running, collapse into the seal, a falling-leaf ending. No popping seen. Not higher: the steady state was not filmed at 0.25x, and at wide distance the mantle's motion reads as a generic flicker more than an updraft. |
| Timing and impact | 15 | 11 | first-visible cap not applied (faint seal at +0.007 on the 0.25x sheet; readable at +0.11) | `d3vk_wide_startup_slow.jpg`; `d3vn_wide_startup.jpg` (on-frame +0.94); `d3vp_wide_shutdown.jpg` and `d3vk_wide_shutdown_slow.jpg` (far read gone by +0.19-0.20); `d3v_react_shutdown_vs_break.jpg`; `d3vh_restart_in_outro_wide_22.jpg`; real cadence `d3vl/d3vm` 10 s run | R6 `b13_wide_startup.jpg` (assembly ~1 s), `b13_wide_shutdown.jpg` (~2.3 s); `d3v_phase_r6_startup.jpg`, `d3v_phase_r6_shutdown.jpg` | Ground-up 1.15 s growth (seal, gather, column, mantle, crown bloom) with one "it is on" frame; the end drops the far read inside 0.25 s as the use demands, and a broken end reads differently. Not top: the on-frame is modest and has no dip before it; the timed exit's tail is thin (the seal fold barely shows), less ceremony than R6. |
| Texture and mesh quality | 15 | 11 | none | `d3vh_close_4_steady.jpg`; `d3vi_close_8_steady.jpg`; recipe previews `skill/assets/textures/demo_aura/_mantle_rev_b.jpg`, `_preview_part.jpg` | R6 `b13_close_steady.jpg`; `d3v_phase_r6_steady_close.jpg` | Own hero flipbook: curling leaf-shaped flame tongues with veins, dark rim, saturated mid and bright core (three values), torn leaves at the tip; opaque rosette seal with thin lines and seeds; leaf-and-vine crown band on a mesh. Not top: R6's cells carry more internal detail (rings, sparks, crackle); our mantle's leaves blur into one lime mass at 22 studs. |
| Layering and spatial depth | 10 | 8 | none | `d3vj_group_eye_60_side.jpg`; `d3vn_close_8_steady.jpg`; `d3vg_wide_light.jpg`; `d3v_react_viewer_self_other.jpg` | R6 `b13_close_steady.jpg` | Depth ladder: forest-ink partner behind, mantle behind the body (ZOffset), body, crown and halo above, seal and its ink skirt on the floor, trailing leaves in world space. Holds on white. Not top: no element in front of the body by design, and from the side the mantle is still camera-facing sprites. |
| Colour composition and lighting | 10 | 7 | none (passes light and dark) | `d3vg_wide_light.jpg`, `d3vg_wide_dark.jpg`, `d3vj_group_eye_60_light.jpg`, `_dark.jpg`; `d3vk_attack_beside_aura_side_24.jpg`; `d3vk_4_wearers_wide_26.jpg` | R6 `b13_close_steady.jpg` | Emerald / lime on near-black forest ink, gold only on the crown, amber only in the ending; attacks stay brightest; four wearers do not light the floor. Not top: at wide distance the mantle collapses to nearly one lime value; the crown's halo is close to white. |
| Technical functionality and optimisation | 10 | 7 | none; top withheld (no quality-1 sheet this round, no clean-place install, capped frame times) | robustness table in `DemoAura.md`; `d3vk_4_wearers_wide_26.jpg` (overlap x4); all `d3v_react_*` boards | aura budget 400-900 live (rubric) | 0 leaks / 0 enabled after 20 start-stop cycles; restart in the outro, wearer destroyed, break, hard-after-soft all clean (`Kit.activeMeshes() == 0`, `VFXKit_Live` empty); every reaction filmed in both states; modelled peak 160 (q3); 4 wearers +0.10 ms P95 but under a 60 fps cap. |

- **Verified subtotal:** 73 / 100 (round 1: 66)
- **Unscored:** none. Not verified: quality 1 on film, BUILD 9 light change on film, steady-state 0.25x, uncapped frame time, clean-place install.
- **Pass (90+ with all criteria scored):** no

## Required checks, round 2
| Check | Result | Evidence |
|---|---|---|
| Release / impact aligned with the action | pass (faint seal +0.007 at 0.25x; the on-frame at +0.94 is authored) | `d3vk_wide_startup_slow.jpg` |
| Silhouette readable from two gameplay views and distances | pass (front and side, 30 and 60) | `d3vj_group_eye_30_front.jpg`, `d3vj_group_eye_60_front.jpg`, `d3vj_group_eye_60_side.jpg` |
| Readable on light and dark backdrops | pass | `d3vg_wide_light.jpg`, `d3vg_wide_dark.jpg`, `d3vj_group_eye_60_light.jpg`, `d3vj_group_eye_60_dark.jpg` |
| All assets resolve | pass | every d3v sheet |
| Cleanup | pass | `DemoAura.md` robustness table |
| Repeat / overlap / cancel / quality 1 survive | pass (quality 1 measured in code, not filmed) | stress log; `d3vh_restart_in_outro_wide_22.jpg`; `d3vk_4_wearers_wide_26.jpg` |
| Prohibited shortcuts | pass | own textures, no generators, hand-built motion |
| Fit to use | pass with stated reasons | below |

## Fit to use, round 2
Stated use: an awakened form others must pick out of a group at 30-60 studs and read the time left from, worn for up to
45 s under a 10-stud third-person camera.

| Check | Result | Evidence (sheet, cell time) | Note |
|---|---|---|---|
| Use card filled, every answer has a design consequence | pass | `DemoAura.md`, Use card | |
| Real cadence | pass | `d3vm_wearer_10_run_full_10s.jpg` (10 s, 1x, running); `d3vl_wearer_10_run_half_10s.jpg` | No visible period; the flame stays behind the body while running. |
| Real camera holds the read statement | pass at 10, 30 and 60 | `d3vo_wearer_10_full.jpg`; `d3vj_group_eye_30_front.jpg`; `d3vj_group_eye_60_front.jpg` | At 60 "a tall green flame", not the crown. |
| Second reader learns what they must, in time | pass | `d3vm_group_eye_30_last3s_vs_full.jpg`; `d3vj_group_eye_30_half_vs_full.jpg`; `d3v_react_group30_last3s.jpg` | Full vs last 3 s is a change of shape (flame gone, leaves falling); half vs full is height plus shoulder tongues, readable at 30 but subtle. |
| Honest extent | not relevant (no gameplay shape); seal stays 1.5 studs past the feet, closes inward, startup light range 5 | `d3vi_wide_startup.jpg` | |
| Reactions filmed in both states | pass | `d3v_react_*` boards | meter (3 states), movement, viewer, surge, timed end vs break |
| Swap test | pass | `d3vh_close_4_steady.jpg` | |
| Clear time | pass | `d3vp_wide_shutdown.jpg` | Far read gone by +0.2 s, visible tail by about +0.9 s. |
| Never the brightest thing outside the activation beat | pass | `d3vk_attack_beside_aura_side_24.jpg` | The slash's white core and purple fan stay brightest. |
| Four wearers | pass for the floor, partial for the read | `d3vk_4_wearers_wide_26.jpg` | No green floor (no lights on others' copies); four flames 5 studs apart merge into one wall. |

## Where the reference is still better (round 2)
1. Close detail: R6 fills every cell with rings, sparks and crackle (`d3v_phase_r6_steady_close.jpg`); ours is one flame mass, a crown and a seal.
2. Value range at 22 studs: R6 keeps white cores, violet mids and dark seams; our mantle flattens to one lime value (`d3v_phase_r6_steady_wide.jpg`).
3. Ceremony: R6's startup and exit are longer and layered (`d3v_phase_r6_startup.jpg`, `d3v_phase_r6_shutdown.jpg`). Ours is shorter on purpose (the use asks the end to drop in 0.25 s), but the timed exit's tail is thin.
Where ours is better for its use: R6's halo sits in front of the body; ours keeps pose, hands and the view ahead clear, reads at 60 studs in a group, and tells the last 3 s by shape.

## What to revise next
1. A darker, more varied value inside the mantle at range (a forest-green body band in the flipbook, lime only at the tongues' edges), so the leaf structure survives at 22 studs.
2. Crown far read: a larger, darker crown band or crown leaves standing higher above the flame, so the crown is visible at 60.
3. A visible seal fold in the timed exit (an opaque inward-closing leaf ring), and a short dip before the on-frame.
4. Film quality 1 and the BUILD 9 light, a steady 0.25x sheet, an uncapped perf run, a clean-place install.

---

# Round 1 (history)

- Package revision: SKILL (lab copy 2026-12-05) / VFXKit `Kit.VERSION` 1.0.0; DemoAura BUILD 4 (`DEMOAURA-B4`)
- Primary comparison reference: R6-AURA, original playback (`captures/ref/R6-AURA/b13_*`)
- Secondary references: GALACTIC-AURA (original playback, `b15_*`), LQ-TOXIC (original playback, `b36_*`, green hue check)
- Our capture batches: d3a, d3b (primary-shape study), d3c, d3d (full build, before / after revision 3), d3e, d3f, d3g
  (fit to use, robustness); Baseplate stage lighting, quality 3 unless stated, speed 1x (no slow sheet exists: `Kit.loop`
  has no speed option)

| Criterion | Weight | Score | Cap applied (rule, value) | Our evidence (sheet, cell time) | Reference evidence (sheet, cell time) | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 11 | none (5 of 5 axes differ; swap test passes) | `d3g_close_8_steady.jpg` +0.9-1.5; `d3d_full_player_10.jpg`; `d3d_full_wide_dark.jpg` | R6 `b13_close_steady.jpg`; GALACTIC `b15_wide_steady.jpg` | One leaf-blade family at three scales, a climbing vine and a leaf circlet over the head read as "nature spirit" in one frame at 8-22 studs. Not top: at 30-60 studs the identity collapses to "green flames" (`d3e_board_intensity_30.jpg`); GALACTIC's black-hole core reads as itself further out. |
| Shape language and silhouette | 10 | 5 | not readable at 60 studs -> max 5 | `d3d_full_player_10.jpg`; `d3c_full_side_22.jpg`; `d3d_full_wide_60.jpg`; `d3g_wide_120.jpg`; busiest frame `d3e_board_intensity_10.jpg` (intensity 1.0) | R6 `b13_wide_steady.jpg` (16-22 only; no 60-stud reference sheet) | Clear frame of the body from player and side views at 10-22; at 60 only a green tint and floor pool remain, no shape. The busiest frame keeps the face and pose (pass), so the cap, not the busiest frame, sets the score. |
| Motion and animation quality | 15 | 10 | none; top withheld (no 0.25x sheet) | `d3e_walk_10s_1x.jpg` (+1.4-9.4); `d3f_board_stand_vs_run.jpg`; `d3d_surge_player_10.jpg` | R6 `b13_close_steady.jpg` | Several motion types: flames rise and lean back when running, a climbing spiral, a counter-turning crown, an orbit that leaves a trail of leaves, rim sprouts, a surge column. No popping seen at 1x. Not higher: no slow sheet to check easing, and the flames' flipbook reads as swaying grass more than burning. |
| Timing and impact | 15 | 10 | none | `d3d_full_wide_startup.jpg` (+0.016 flash, ring +0.182, loop by about +0.6); `d3b_wide_shutdown.jpg` (+0.134-0.985); `d3f_restart_in_shutdown.jpg`; `d3e_walk_10s_1x.jpg` (real cadence) | R6 `b13_wide_startup.jpg` (first visible +0.415, full about +1.0); `b13_wide_shutdown.jpg` (exit about 2.3 s, dark body last) | Entry is short and ordered (ring, burst, body, ground, crown); exit 0.5 s with nothing popping; no visible period in 10 s. Not top: no screen-clock slow sheet; the exit has no dark body last and no staged release like R6's rising rays. |
| Texture and mesh quality | 15 | 10 | none | `d3g_close_8_steady.jpg`; dark crop of `d3d` (lab video of batch d3d at 11.9 s, not shipped); recipe previews `skill/assets/textures/demo_aura/_preview.jpg` | R6 `b13_close_steady.jpg` | Own designed textures throughout (leaf-flame flipbook, sigil with blades and seeds, vine and crown strips on UV-mapped meshes); edges clean up close. Middle: the wisp texture reads as a leaf or grass blade more than a flame, and R6's arcs and floor stack have more internal detail per cell. |
| Layering and spatial depth | 10 | 7 | none (light-backdrop pass weak, see colour) | `d3c_full_side_22.jpg`; `d3g_close_8_steady.jpg`; `d3d_full_wide_light.jpg` | R6 `b13_close_steady.jpg` | Depth ladder: back wisps and dark haze behind, body, ribbon passing in front and behind, crown above, sigil and its shade on the floor; the side view shows volume. Not top: the dark partner under the sigil does not hold on the white floor. |
| Colour composition and lighting | 10 | 6 | fails the light backdrop (sigil) -> max 6 | `d3d_full_wide_dark.jpg`; `d3d_full_wide_light.jpg`; `d3d_full_player_10.jpg` | R6 `b13_close_steady.jpg`; LQ-TOXIC `b36_close_steady.jpg` (one flat lime value) | Emerald-lime body, deep green partner, gold as a rare accent; holds on dark. On white the sigil fades to a faint ring; the flames hold. Revision 3's shade change did not fix it. |
| Technical functionality and optimisation | 10 | 7 | none; top withheld (no clean-place install) | log in `DemoAura.md` (robustness table); `d3f_quality_1_player_10.jpg`; `d3f_4_wearers_wide_22.jpg`; `d3g_destroy_wearer_clear.jpg`; `d3e_board_*`, `d3f_board_stand_vs_run.jpg` | aura budget 400-900 live (rubric) | 0 leaks after 20 start/soft-stop cycles; cleanup on character destroy (live 4 -> 3, meshes 12 -> 9); quality 1 keeps ring, flames, vine, crown; 4 wearers +0.01 to +0.14 ms P95 against the same-session baseline; modelled peak 89 particles. Both reactions filmed in both states. |

- **Verified subtotal:** 66 / 100 (all criteria scored)
- **Unscored:** none. Not verified inside scored criteria: 0.25x timing, clean-place install, R6-name limb fallbacks on film.
- **Pass (90+ with all criteria scored):** no

## Required checks (any "fail" blocks the pass)
| Check | Result | Evidence |
|---|---|---|
| Release / impact aligned with the action (first visible <= 0.033 s from cue) | pass (startup flash at +0.016) | `d3d_full_wide_startup.jpg` |
| Silhouette readable from two gameplay views and distances | pass at 10-30 (player, side); fail at 60 | `d3d_full_player_10.jpg`, `d3c_full_side_22.jpg`, `d3e_board_intensity_30.jpg`, `d3d_full_wide_60.jpg` |
| Readable on light and dark backdrops | dark pass; light partial (flames hold, sigil fades) | `d3d_full_wide_dark.jpg`, `d3d_full_wide_light.jpg` |
| All assets resolve (no missing textures or meshes) | pass | every sheet; surfaces drew after a warm-up play |
| Cleanup: `Kit.activeMeshes() == 0`, `VFXKit_Live` empty, no enabled emitters left | pass | robustness table in `DemoAura.md` |
| Repeat / overlap / cancel / quality 1 survive | pass | stress log; `d3f_restart_in_shutdown.jpg`; `d3f_quality_1_player_10.jpg`; `d3f_4_wearers_wide_22.jpg` |
| Prohibited shortcuts (SKILL.md section 6): none ticked | pass | no reference-pack textures, no generated animation |
| Fit to use: every row of the block below is "pass" or has a stated reason | pass with stated reasons | below |

## Fit to use (`references/use-and-context.md` section 7)
Stated use: a power-up state a player keeps on for minutes in a third-person combat game, seen by the wearer at about
10 studs and by others at 30-60.

| Check | Result | Evidence (sheet, cell time) | Note |
|---|---|---|---|
| Use card filled, every answer has a design consequence | pass | `DemoAura.md`, Use and context | |
| Real cadence: plays as the game will, last repeat reads like the first | pass | `d3e_walk_10s_1x.jpg` (10 s on a running rig, 1x); `d3f_restart_in_shutdown.jpg` | No beat or period visible over 10 s; a restart inside the outro does not cut it. |
| Real camera (use card) holds the read statement | pass at 10 and 30, partial at 60 | `d3d_full_player_10.jpg`; `d3e_board_intensity_30.jpg`; `d3d_full_wide_60.jpg` | At 60 the state reads ("that player is powered up") through tint and floor pool, the shape does not. |
| Second reader (target / ally) learns what they must, in time | pass | `d3e_board_intensity_30.jpg` | Others can tell low from high power at 30 studs. |
| Honest extent: edge on the gameplay shape at the hit frame (marker pass) | not relevant | | A state with no gameplay shape; the sigil stays inside the body's footprint plus about one stud. |
| Reactions: each input filmed in both states, states told apart at gameplay distance | pass | `d3e_board_intensity_10.jpg`, `d3e_board_intensity_30.jpg`, `d3f_board_stand_vs_run.jpg` | Intensity changes shape (flame count and height), not only brightness; running bends the flames back. |
| Swap test: would not fit another ability / weapon / character unchanged | pass | `d3g_close_8_steady.jpg` | Leaf crown and vine say "nature spirit". |
| Clear time shorter than the time to the next action | pass | `d3b_wide_shutdown.jpg` | Bright layers gone by about +0.5 s after Stop; dark haze by about +1.0 s. |

**Comfortable for five minutes, four in one fight?** Comfortable to wear: dim flames, no beat, face and pose clear even at full
intensity (`d3e_board_intensity_10.jpg`). Four wearers 5 studs apart stay four readable bodies, but their stacked lights
turn the floor between them green (`d3f_4_wearers_wide_22.jpg`): not soup, close to it on the floor.

**Own idea a player would name:** "the vine crown": a leaf circlet floating over the head with a vine climbing the body.

## Where the reference is still better
1. R6 has far more density and glow at 9-22 studs: a full halo frame, a stacked floor disc with spikes and crackle
   (`b13_close_steady.jpg` against `d3g_close_8_steady.jpg`). Ours is sparse next to it (by design, but it looks less powerful).
2. R6's exit is staged (body collapses, dark body last, rising rays for about 2.3 s, `b13_wide_shutdown.jpg`); ours is a
   0.5 s fade with one sparkle (`d3b_wide_shutdown.jpg`).
3. R6's startup assembles over about 1 s (`b13_wide_startup.jpg`); ours is a snap ring and a fade-in, less ceremony.
4. R6 keeps its shape on the white floor better than our sigil (our `d3d_full_wide_light.jpg`).
Where ours is better for its use: R6's halo sits in front of the body and LQ-TOXIC covers the whole body in one lime
cloud (`b36_close_steady.jpg`); ours leaves pose and face readable.

## What to revise next (feeds the revision log)
1. A ground-level read for 60 studs: a larger, darker sigil footprint and a taller flame ring at the feet, not more light.
2. A dark-edged sigil that holds on white (opaque deep-green blades under the glow, not a soft shade).
3. A real flame flipbook: tongues that tear and curl at the tip, so the wisps read as fire made of leaves, not grass.
4. A staged exit: flames fall back to the feet, the vine unwinds upward, the crown rises and breaks into leaves.
5. Per-wearer light budget: only the local player's aura keeps the floor light when several wearers are close.

## Lead review of BUILD 9 (round 2)

Sheets read: `d3v_phase_r6_steady_close.jpg`, `d3v_before_after_group60.jpg`, `d3v_before_after_wearer.jpg`,
`d3vn_close_8_steady.jpg`. Demo place saved at version 49 after the report.

- **The use is solved.** At 60 studs the wearer is picked at once (a green flame above one body in a group against
  a tint in round 1); from the wearer's camera the pose is clear and the mass sits behind the body. Mass behind the
  body through a negative ZOffset did both. The reactions (viewer, meter, last 3 s, timed end against break) are
  designed from the use and filmed.
- **The lead agrees with 73, and would not go higher.** Next to R6-AURA in the same board the aura is one bright
  green cutout: its outline is nearly the same in all 22 cells of the 2 s close sheet (little flow), it is one lime
  value with white veins, and it has one size of thing where R6 has rings, sparks and crackle at three sizes.
  Texture 11 is at the top of what the close sheet supports.
- **Round 3** (`briefs/demo3_aura_rev3.md`, in the reference place, filmed next to R6-AURA in one shot): flow in
  the mantle, a value structure inside it, second and third tier, circulation, a richer floor, the loose ends.
- **Guide changes from this round:** `categories/auras.md` has a new section "The aura as game state" (viewer copy,
  about to end, timed end against break, with these sheets) and the budget is now a ceiling, not a target;
  `evaluation/rubric.md` says how the first-visible cap applies to a staged startup.
- **Kit gaps reported, not yet fixed (both places are in use):** Loop layers ignore `Delay` in `Kit.loop`; a hard
  stop after a soft stop does not fire `onDone`.

---

## Lead review of the rebuild (Jadefire, BUILD 20), 2026-12-05 night
Boards I opened: `d3x_lineup_v4_10_light.jpg`, `d3x_lineup_v4_24_dark.jpg`, `d3x_rev4.jpg` (close 8 beside R6, wide 22
beside R6 and SAIYAN, bare frame), `d3x_state_events.jpg`, `d3x_state_group.jpg`.

**Client's verdict on the look (not evidence for any criterion):** the client saw the two v4 line-up boards and said
"the aura looks great". The client had rejected the first aura on sight.

**I agree with 75 / 100, no pass.** What the boards show:
- It is the same kind of thing as the place's auras now: light, see-through, wrapping the figure, a designed floor,
  three scales. On no line-up board is it the odd one out; at 10 studs on the light floor it holds its value better
  than R6, GALACTIC and KING, which wash out there.
- My four notes from round 2 are answered: R6's diamond ring is gone (three beam crescents instead), torso and face
  read at 8 studs, the floor is a see-through emerald disc with fine rims, the hue moved toward emerald.
- Composition is ours: the largest share of recipes from one reference is 18 %.

Why not more than 75 (each is visible on a board, none is a matter of taste):
1. **Motion against the nearest reference of its kind.** At 22 studs beside LQ-SAIYAN ours changes 2.61 per frame,
   SAIYAN 5.50; brief bright events 8.3 % against 23.2 % (`d3x_final_metrics_SAIYAN.jpg`). Beside R6 ours is the
   livelier one (4.66 against 2.72 close). A flame aura is judged against the flame aura.
2. **The timed end is the weakest phase** (`d3x_state_events.jpg`, row 3): at +0.54 s the floor flips to a black disc
   with a white ring, and from +0.69 to +1.09 s a dull green haze hangs round the torso with nothing in it.
3. **The surge whites out the wearer** for two cells (+0.20, +0.25 s) at 12 studs.
4. **Distance and groups** (`d3x_state_group.jpg`): the crescents carry the meter and are thin at 24 studs and gone
   at 60; four wearers in a tight group merge into one wall of flame; full against half is hard to tell there.
5. **Hue:** on the bright sky the additive flame still reads mint / aqua more than emerald.
6. **Cost:** 76 emitters and 62 beams per wearer (483 steady particles at quality 3; quality 1 is light at 103).
7. **Not shown:** start-up and shutdown beside a reference in one shot; more than four wearers; a real avatar.

**Decision on the open STILL / NO SPARKLE flags:** the approved v4 stays the shipped build. A later polish round may
try to close them inside the look (two or three large flame sprites swapping behind the small tongues, which is
SAIYAN's own method; fewer, larger glints for distance), and must show v4 against the result in a matched pair so
the client picks. It may also fix points 2 to 4. Nothing in it may change palette, composition or the crescents.
