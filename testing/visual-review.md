# Visual review checklist

The repeatable visual and gameplay checks every effect passes before scoring. Each item names the capture that proves
it (`testing/capture-workflow.md` pass numbers) and what counts as a pass. Record results with sheet paths and cell
times in the scorecard ("Required checks") or the revision log. A check without a sheet is "not verified", not "pass".

## 0. Reproducible setup (once per effect)
- [ ] The effect has a documented entry point: `build()`, `play(opts)` returning a handle with `Cancel(hard)` and
      `duration`, `reset()`; persistent effects `Stop()` / `Stop(true)`.
- [ ] The `VFXCapture.film` spec is saved with the effect (`Demo.capture = { centre, radius, duration, frame }` or the
      spec in the revision log), so every round films the same views, distances, backdrops and phases.
- [ ] The primary reference and its matching sheets are named (`evidence/ref/<KEY>/...`).

## 1. Matched reference / effect views per phase
For each phase the effect has, put our cell next to the reference cell at the same view and comparable distance:

| Phase | Our sheet + time | Reference sheet + time | Same view / distance? | Verdict |
|---|---|---|---|---|
| Anticipation | | | | |
| Release / impact | | | | |
| Follow-through | | | | |
| Dissipation | | | | |
| Persistent: startup / steady / shutdown | | | | |

- [ ] A phase board exists for the key phases (`testing/phase_board.py`, see `capture-workflow.md` section 4): ours and
      the reference in one image, one row per phase, same view. Judge "is the reference still better here?" row by
      row and write the answer down; a row where the reference wins is the next revision.
- [ ] Fast bursts: a `slow = 0.25` pass shows which cue leads and which trails (first visible, peak, order of layers);
      the order matches the timing table.
- [ ] Persistent effects: startup, steady (>= 2 s) and shutdown are filmed; steady shows no global beat unless the
      brief asks for one; the dark body leaves last.

## 1b. Pair and line-up (before any score)
Sheets of the effect alone flatter it. Two shots decide whether it belongs to the library:

- [ ] **Pair shot.** Ours and the primary reference playing **in the same shot**, same distance from the camera,
      close (8 to 10 studs) and wide (22 to 30) for an effect a few studs across; scale both with the subject
      (a 34-stud cut was paired at 18 and 30). When no camera holds both subjects whole at the close distance,
      box the contact region and take whole-subject measures from the wide shot. When ours is much smaller by
      its use, add one scale-matched row (ours at a nearer distance so both fill the same share of the frame):
      it judges the look apart from the size. Work on a clone of the reference; never move the original. Each
      shot holds about 0.3 s of **bare frame**: both rigs, effects off, camera unchanged.
- [ ] **Pair numbers.** `python testing/pair_metrics.py --video <mp4> --t0 <s> --dur <s> --ours x0,y0,x1,y1
      --ref x0,y0,x1,y1 --base <time of the bare frame> --out <board.jpg>` (rectangles as fractions of the frame,
      same size, tight around each figure). It reports how much of each effect adds light and how much covers the
      picture, near-white area, motion, coverage and brief bright events, and flags where ours is far below the
      reference (OBJECT NOT LIGHT, HARD EDGES, NO HOT CORES, DIM, STILL, SMALL, SHORT, NO SPARKLE). Every flag is a
      revision or a written reason with the close sheet that shows it is harmless. The numbers compare two subjects
      in one shot; they support the eye, they do not replace it. When ours is smaller by its use, run it a second
      time with `--normalise`: one box per subject, shares of each subject's own box, the size in a row of its
      own (`capture-workflow.md` section 4, "Numbers for a still board"); a flag that stays is about the look.
- [ ] **Check the boxes before you trust a number.** `python testing/pair_boxes.py --video <mp4> --t0 <s> --dur <s>
      --base <s> --out <check.jpg>` proposes both rectangles (what differs from the bare frame over the window,
      split into the two subjects, with a margin), draws them on the bare frame and prints the `--ours` / `--ref`
      arguments. It is a proposal from pixel differences: open its picture before you use them (on the projectile
      demo it put ICESHOT-1's second bright burst beside the orb inside the box; the builder's hand box held the
      orb only. Which is right is your decision, not the tool's).
      Then run `pair_metrics.py`, open the picture that tool wrote and look at the two rectangles
      on the bare frame: each must hold its whole effect (flame top, floor ring) and nothing of its neighbour. A
      reported width or height of 98 % or more means the box is too tight or a neighbour's light is inside it; the
      tool flags it (CHECK THE BOX). In the aura rebuild wrong boxes cut the reference in half for several rounds
      and every wide number from those rounds had to be thrown away. Take-to-take noise on the same build is about
      ±0.3 motion and ±2 points of twinkle: a smaller change is not a change. The **reference** moves between
      takes too (ICESHOT-1's white-hot share ran from 1.2 to 2.4 % over five takes, which switched NO HOT CORES on
      and off for an unchanged build of ours): when a flag flips between takes, film the pair three times, quote
      the reference's spread, and count the flag as standing unless ours clears it against the whole spread.
      The spread can be large: LOVE-SKILL's twinkle in the same 0.25 s window measured 15.3, 23.9, 42.1 and 43.0 %
      in four passes of one round and 23.6 to 31.0 % in another (sixth demo, rounds 2 and 3; those films ran at
      about 40 fps on a busy PC, which thins an 8-frame window: film pairs at 55 fps or more and say the rate). So
      **put a control pass of your previous build beside the same reference in the same recording**: a change is
      the build's only when the control does not show it (`examples/DemoUltimate.md`, "Pair numbers across the
      builds"; `evidence/demos/DEMO-ULTIMATE/d6d10_pm_pair_love_r7_hit025_low.jpg` beside
      `evidence/demos/DEMO-ULTIMATE/d6d10_pm_pair_love_hit025_low.jpg`).
- [ ] **What the flags cannot know.** OBJECT NOT LIGHT compares how much each subject darkens its box. On a bright
      sky every dark partner darkens the picture, the reference's too (ORB darkens 39 to 47 % of its box), so read
      the flag as "more dark than the reference", and film the dark backdrop as well. When both subjects are wider
      than the frame allows (two 12-stud orbs at 10 studs), CHECK THE BOX fires on every row: check the boxes on the
      bare frame once, say so, and go on. A flag is answered by a revision or by the close sheet that shows it is
      harmless; when the close sheet shows the same thing the number says, apply the cap (orb round 2 did, on three
      criteria).
      An effect built to be found on a pale floor (alpha-blended, dark in its own hue) will flag OBJECT NOT LIGHT
      and DIM beside an additive reference on a mid-grey floor: that is the design showing, so answer it with
      the pale-floor sheet where it reads and the dark-map sheet where it still must (projectile Phase C).
- [ ] **What the twinkle number sees** (pass 2b; `evidence/tests/KIT11/glint_twinkle_grid.jpg`, method in
      `evidence/tests/KIT11/README.md`). Twinkle is the share of the **animated** pixels of a box whose brightest
      frame is more than 0.25 above their median, on a 640-pixel-wide copy at 30 fps. Three things follow, each
      measured with star glints (LightEmission 1, Brightness 8) in a 12 x 12-stud cell:
      **(a) Size and count decide, lifetime hardly.** On black at 60 studs (5.9 px per stud) a glint registers over
      about a quarter to a third of `Size`² studs²: 30 glints of Size 0.5 / 1 / 2 / 4 light 1.3 / 5.7 / 26.6 / 53.6 %
      of the cell at life 0.1 s; life 0.05 s (1.5 frames) still gives 1.0 / 4.3 / 19.7 / 53.8 %. Under about 3 px
      peak width (Size 0.5 at 60 studs, Size 1 at 120) a glint mostly stays under the 0.25 step (0.3 to 1.7 %).
      **(b) It is a share of what moves.** A hit that animates 1,000 studs² of picture needs brief bright events over
      100 studs² for 10 points. The sixth demo's 100+ glints of Size 1.9 (about 1.1 studs² each, a third of them
      inside the 0.25 s window) could not move 6.5 % toward the reference's 41.1 % (inference from these numbers;
      the builder's finding, feedback 9). A reference with a high twinkle flickers in large pieces: flares, needles
      and whole sprites that appear for a few frames. Match that, or add glints by the hundred at Size 2 and up.
      **(c) It is blind on a bright background.** A pixel cannot rise 0.25 above a background brighter than 0.75:
      the same glints over a daylight horizon band gave 0.0 / 1.1 / 6.7 / 20.1 % at 60 studs and 0 % up to Size 2
      at 120. Quote twinkle from the dark-backdrop pair, or say which backdrop it is from.
      **(d) It is blind inside a held hot picture.** The median of a pixel over the window is high wherever a white
      heart holds for most of it, so a glint inside the heart cannot rise 0.25 above it: NO HOT CORES and NO SPARKLE
      pull against each other in a 0.25 s hit window. The references that score high (LOVE-SKILL) make their first
      0.25 s of many separate short shapes over frames that change. The sixth demo kept its held heart and staggered
      foot pops, spike bursts, popping stars and ray bursts round it one to three frames apart: twinkle rose from
      4.4 to 6.0 % to 13 to 14 %, still under half of most of the reference's passes
      (`evidence/demos/DEMO-ULTIMATE/d6d12_f2_strip_a.jpg`; `categories/ultimates.md`, "What builds 7 and 8 changed").
      **(e) White-hot counts only pixels whose three channels are all above 0.90.** A drawn body in a warm cream in
      front of a white glow lowers the number although the picture looks as bright; a deep tint at high `Brightness`
      (bright cells clip to white, creases stay coloured) keeps it (`references/artistic-direction.md` section 3).
- [ ] **Line-up.** Ours in a row with three or four references of the category (clones), same distance, front and
      three-quarter, close and wide, light and dark backdrop. Write the answer to one question under the board:
      **which one is the odd one out for quality?** If it is ours, the effect is not finished (rubric rule 5a caps
      the total at 70). Every looping subject must have been inside the camera's view for 2 to 3 s before its frame:
      an emitter that is off screen holds no particles (`capture-workflow.md`, section 2).
      Compose the board with `testing/lineup_board.py` (columns = subjects, rows = phases after each subject's own
      cue, one block per backdrop or distance; it prints the question under the board and marks every cell whose
      frame is not at the asked time; commands in `capture-workflow.md` section 4).
- [ ] **Before / after between two builds.** Every revision that changes the look gets a matched board: the same
      camera, crop and moments, one row per build (`testing/before_after_board.py`, `capture-workflow.md`
      section 4). The tool refuses rows whose pass label, camera distance, slow factor or crop differ.
- [ ] When the reference place is not open, use the references' evidence sheets at the same framing
      (`evidence/ref/<KEY>/`) for a still pair board, say so in the scorecard, and treat the result as provisional.
- [ ] Look for the six basics on the pair board: light not object; covers its subject (for an aura the whole figure
      and the floor); three scales of detail; never still; grounded; textures of the library's quality.

## 2. Gameplay views and distances
- [ ] Normal speed (1x) for every judgement of read and feel; slow motion only for timing.
- [ ] At least **two meaningful gameplay angles** (pass 2 `player` plus pass 5 `top`/`front`/`back`, or `side`): the
      read statement holds in both.
- [ ] Representative distances: the brief's gameplay distance and 60 studs (120 for orbs, projectiles, area effects).
      Detail may drop out; the primary silhouette and the action cue may not.
- [ ] Camera or character motion where relevant: a pass with the rig moving, or the projectile travelling at real
      speed through the frame; the shape leads, trails or stays locked as designed.
- [ ] **The affected player's own view.** For anything that lands on a character (a hit, a root, a stun, an aura):
      film from that character's camera, first person and close third person, at contact and through the hold.
      Debris born at the torso flies into that camera, a ground ring inside a few studs is out of its view, and a
      flash can fill it. The demo that skipped this view had black chunks across the rooted player's screen.
      Film it again after every change to a projectile's wake or debris: what is shed in the last studs hangs there.
- [ ] **From inside the effect, before a hit is scored.** For an effect a player can stand in (a zone, a dome, a
      storm), film the hit from a camera inside it at 1x before any pair number is taken. Camera-facing halos and
      big glows that look right from 60 studs fill the frame there: the sixth demo found its inside whiteout after its
      pair metrics, and the trim moved the numbers it had just measured (`evidence/demos/DEMO-ULTIMATE/d6c13_inside.jpg`
      -> `evidence/demos/DEMO-ULTIMATE/d6c17_inside.jpg`). The answer that kept the outside picture was a distance-aware
      layer (`categories/ultimates.md`, "Distance-aware heart"). Say where the lens is against the scripted hit
      points: a side bolt or a debris shape that lands on the test camera washes or blots a frame
      (`evidence/demos/DEMO-ULTIMATE/d6d05_f3_inside.jpg`, `evidence/demos/DEMO-ULTIMATE/d6d13_f4_react.jpg` at +0.20 s).
- [ ] **Under a canopy, film the edge from below.** A plan camera above a cloud or dome sees only the canopy until it
      breaks; the edge-against-markers pass then needs a camera under it looking down (the sixth demo: y 15.5,
      FOV 112; `evidence/demos/DEMO-ULTIMATE/d6c18_under.jpg`).
- [ ] **The phase the opponent reacts to, at the distance they react from.** A skill shot is dodged by its flight
      picture, a blast by its warning: that phase must be found at once at the use distance on a light and a dark
      floor, whatever the hit looks like.

## 2b. Fit to use (`references/use-and-context.md` section 7)
- [ ] The use card (brief section 2b) is filled and each answer names what it changed in the design.
- [ ] Real cadence: the effect is filmed the way the game plays it (a basic attack 5 times at its cooldown, a combo as
      a combo, a persistent effect for 10 s on a moving rig). The last repeat reads like the first; no white pile-up;
      the character stays readable.
- [ ] Real camera: the camera type and distance from the use card; the read statement holds.
- [ ] Second reader: where a target or ally must learn something (a warning, a safe edge), their view is filmed and
      they can learn it in the time the brief gives.
- [ ] Honest extent: where the brief gives a gameplay shape, one pass has a marker of that shape in the stage and the
      effect's edge sits on it at the hit frame. **Film this pass first**, before the review recordings (1.1.0;
      `testing/capture-workflow.md` section 3): in the blind trial it came last and showed the review footage to be
      of a build whose ground cracks overran the zone.
- [ ] Reactions: every reaction input is filmed in both states from the same view (reaction board); someone shown the
      two cells can say which is which. A per-target reaction that plays inside the hit's brightest picture is
      swallowed by it: it must outlast that picture or draw over it (the sixth demo's hit / no-hit rows were
      identical until each struck character got a `Highlight`, which draws through particles:
      `evidence/demos/DEMO-ULTIMATE/d6c14_react.jpg` -> `evidence/demos/DEMO-ULTIMATE/d6d13_f4_react.jpg`).
- [ ] Swap test: the effect would not fit another ability, weapon or character unchanged. If it would, the look was
      not designed from its use.
- [ ] Clear time: the last bright cell is earlier than the next action (cooldown, next combo cue).

## 3. Backdrops
- [ ] Light backdrop (pass 8): the dark partner carries the shape; no washed-out white blob longer than about 0.1 s.
- [ ] Dark backdrop (pass 9): the additive core and edges carry the shape; dark-only layers are not the whole read.
- [ ] Place lighting (pass 1) matches what the brief says the game uses, or the difference is stated.
- [ ] **Additive beams and strips: the dark pass comes before any score** (pass 2b). An effect that draws a
      textured `Beam` with LightEmission above 0 (a bolt, a laser, a slash strip) is filmed on the dark backdrop at
      1x and read frame by frame over the first 0.1 s of each cue before a pair, a line-up or a scorecard is made.
      On a daylight board a solid slab and a drawn bolt both read as "a bright line": the sixth demo's light boards
      hid untextured strips for three revisions (`evidence/demos/DEMO-ULTIMATE/d6b02_lineup_light.jpg` beside
      `evidence/demos/DEMO-ULTIMATE/d6b03_lineup_dark.jpg` and `evidence/demos/DEMO-ULTIMATE/d6b03_dbg.jpg`; cause and cure in
      `categories/lightning.md`, "Drawn strike", defect). Film the first take of a fresh Studio process: the
      texture stays loaded afterwards and a second take hides the defect
      (`evidence/tests/KIT11/beam_strip_first_use_second_session.jpg`).

## 4. Ground and occlusion
- [ ] Ground clipping (pass 12 `low`, pass 4 `side`): no straight floor-cut line through camera-facing sprites at the
      gameplay view; no positive-ZOffset sparks drawing below the floor; ground-contact layers lie flat.
- [ ] Occlusion: the effect does not hide the character's read (face, weapon, silhouette) during the action unless the
      brief wants it; the caster's body does not hide the primary shape from the `player` view.
- [ ] Effects placed at the action (reach, contact point, target) in every view, not floating beside it.

## 5. Busiest frame
- [ ] In the `_peak.jpg` sheet and the densest cells of the 1x sheets, the primary silhouette is still traceable
      (outline it mentally: if you cannot, the effect is cluttered; see `references/troubleshooting.md` "Clutter").
- [ ] No more than one layer at the top value outside the brief whiteout.

## 5b. Scales of detail, and bodies against layers (finishers, zone-sized effects) (1.1.0)
From the blind trial (`lab:trial/TRIAL_RESULT.md` A3; sheets in `evidence/trial/`): a multi-stage ultimate passed
every check above this line and still was the odd one out in the line-up, because its finisher had one size of
detail and its storm canopy was a layer, not a body. Both are questions a reviewer can answer from a sheet.

- [ ] **Scales of detail on the climax frame.** On the `_peak.jpg` or `-DenseAt` sheet of the finisher, name what is
      there at each size: the large shape (zone-sized: ring, disc, column), the middle shapes (a few studs: flares,
      needles, shards, bolts), the fine detail (under a stud: sparks, specks, dust). Write the three lists down. An
      empty list is the finding: the trial's finisher was bars, a flat disc and chips, "one size of detail" in the
      lead's reading (`evidence/trial/h4_player_slow_from_4_20.jpg`); LOVE-SKILL's hit has a white core, flares, needles, debris
      and smoke in several sizes (`evidence/trial/REF_phase_LOVE-SKILL_wide.jpg`,
      `evidence/ref/LOVE-SKILL/s07_impact_all_bands.jpg`).
- [ ] **Is the canopy a body or a layer?** For anything that is meant to be a mass (a storm, a cloud, a field, a
      dome of energy), answer from the `side` sheet and the player sheet, not from above:
      1. Thickness: does it have depth front to back and top to bottom, or is it one sheet of sprites at one height?
      2. Interior: is there light or movement inside it (lit cores, bolts at random points, beams across it), or
         only an outer surface?
      3. Overlap: do its sprites overlap into one mass, or can the single puffs be counted?
      4. Is it in the player's frame during the phase it belongs to?
      A "no" on any of the four is a layer. VOIDSTORM is the body to compare with (17 carriers x 12 emitters, about
      3,370 particles alive, beams across the interior: `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`,
      `r14_side_bg_dark_steady.jpg`, `references/studies/voidstorm_vs_love.md`); the trial's canopy was a ring of
      puffs seen from below (`evidence/trial/REF_phase_VOIDSTORM_canopy.jpg`).
- [ ] **Each phase at the zone's real size.** A zone-sized effect is judged at its real radius from the distances
      of the brief, one phase board per phase against that phase's reference (`categories/ultimates.md`, "Zone-sized
      stages"). A phase that only holds in a close crop does not hold.

These checks do not lower or replace any cap; a finding here is entered under Layering and depth and under Texture
and mesh in the scorecard. How to build a canopy or a finisher that passes: pass 2 (not in this version).

## 6. Repeat, cancel, restart, cleanup
Transient effects:
- [ ] Repeat trigger while playing: the previous play finishes or is cancelled cleanly; no doubled flash, no frozen layer
      (pass 10 `repeatN = 5`).
- [ ] 5 overlapping plays render as 5 effects, then clear.
- [ ] Cancel in the middle: `h:Cancel()` lets live particles finish; `h:Cancel(true)` removes them at once; nothing is
      left enabled.
- [ ] Quality 1 (pass 11): silhouette, cue and impact survive; only `Tier` 2-3 layers drop.
Persistent effects:
- [ ] Start -> stop -> start again in one session: the second start looks like the first.
- [ ] `Stop()` runs the outro and ends with nothing alive; `Stop(true)` ends at once.
- [ ] Character death, respawn, unequip: the effect is stopped by game code (document the hook).
Projectiles:
- [ ] Launch (muzzle), travel (tail at speed, head-on view), impact (hand-off on the hit frame), and how the trail ends
      after the impact: it fades over >= 0.3 s or is covered by the impact, never cut off.
Cleanup (after every test above):
- [ ] `Kit.activeMeshes() == 0`
- [ ] `#workspace.VFXKit_Live:GetChildren() == 0`
- [ ] `VFXCapture.stress(...)`: `leakedInstances == 0`, `leftEnabled == 0` (`testing/clean-place-and-performance.md`)

## 7. Prohibited shortcuts
- [ ] SKILL.md section 6 checked; none ticked.

## 8. Write-up
- [ ] Every item above has a sheet path or a measured output next to it, or is marked "not verified" with the reason.
- [ ] "Where the reference is still better" is written in the scorecard.
