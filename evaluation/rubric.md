# Evaluation rubric (100 points, target 90+)

Strict, evidence-based, reproducible. Another reviewer reading the same sheets must arrive within a few points of
your score. Fill `templates/scorecard.md`.

## Rules
1. **Score only what the captures show.** Each score cites our sheet (path + cell time) and the comparison reference
   sheet. Code, intentions and memory are not evidence.
2. **Unsupported criteria stay unscored.** Report the verified subtotal and its available weight, for example
   "68 / 80 verified; Technical (10) and Colour (10) unscored: no stress run, no dark pass". The 90/100 pass is withheld
   until every criterion is scored.
3. **Compare side by side** with the named primary reference under comparable camera, lighting, scale and playback
   (same view, similar distance, same backdrop, same phase). State the reference's playback status:

| Reference keys | Playback status |
|---|---|
| CHARA-SLASH1/2, CHARA-COMBO, LOVE-SKILL, VOIDSTORM, FIREBALL, ICESHOT-1..6, ICE-BARRAGE, ARZIE-*, JOYBOY | Reconstructed preview (anchored duplicate or harness cues): composition and layer timing are real, the cue time is reconstructed |
| ORB, MAINEXP, CARNAGE, auras (R6, KING, AQUA-*, GALACTIC, MONARCH-*, LQ-*), TRAIL-1..9 | Original playback |

   Timing parity with a reconstructed reference is "reconstructed parity". When original timing is unknown, verify the
   effect against its own authored action and use a reference with original playback for rhythm where one exists.
4. **Apply caps first**, then pick the band, then the number inside the band.
5. **List where the reference is still better.** If the effect scores 90+ but looks inferior side by side, it is not
   finished; the list drives the next revision.
5a. **Pair shot and line-up before any number.** Film ours beside the primary reference in the same shot (close and
   wide, with a bare frame of the same camera) and run `testing/pair_metrics.py`; film a line-up of ours in a row
   with three or four references of the category (`testing/visual-review.md`, "Pair and line-up"). Then:
   - **Line-up gate:** if ours is the odd one out for quality in the line-up, the total is capped at **70**. The
     question is answered by someone who did not build the effect (the requester, a lead, or a fresh reviewer who is
     shown only the board); the builder's own answer is recorded as a claim until then.
   - **Size that comes from the use.** When ours is smaller than the references because its stated use says so (a
     7-stud root beside 22-stud blasts), add a scale-matched column (ours filmed nearer, or `--normalise` in
     `pair_metrics.py` / `still_metrics.py`) and judge the look there. SMALL and SHORT then stop capping Shape only
     if the scale-matched pair is clean **and** the effect is plainly readable at its real use distance on a light
     and a dark backdrop; a phase that is hard to find at the use distance (a thin shot in flight) keeps the cap.
   - **Pair caps:** a pair-metrics flag caps its criterion at the middle band until it is fixed or shown harmless on
     the close sheet: OBJECT, NOT LIGHT and HARD EDGES cap Texture and mesh and Colour; NO HOT CORES and DIM cap
     Colour; STILL caps Motion; SMALL and SHORT cap Shape and silhouette; NO SPARKLE caps Layering.
   - A code-made texture on a hero layer where the catalogue of place textures has a better one caps Texture and mesh
     at the middle band.
   - **Without the reference place** (a builder who has the package but not the place the references play in; the
     blind trial, 2026-12-05). The pair shot in one recording cannot be made. Nothing is waived; report this instead:
     1. A line-up and phase boards built from the shipped reference sheets (`testing/lineup_board.py`,
        `testing/phase_board.py` with `--ref-sheet`; `testing/capture-workflow.md` section 4), ours filmed at the
        sheet's camera distance and backdrop as far as the sheet states them.
     2. Every score marked **provisional**, with the sentence "references seen as sheets only: other recording,
        other lighting, no pair metrics". `pair_metrics.py` flags cannot be claimed as passed; they are "not run".
     3. Your own line-up answer, written down as a claim, and the cap of 70 applied to your own total whenever your
        answer is "odd one out" or you cannot decide. The trial's builder did exactly this
        (`evidence/trial/REF_lineup.jpg`; claim 66, the lead's score 58).
     4. The list of what a reviewer with the place must still do: the pair shot, `pair_metrics.py`, the line-up
        answered by someone who did not build it. Until then the 90/100 pass is withheld (rule 2).
   A self-given score is a claim. The rejected aura (lessons L60) scored itself 66, 73 and about 80 while its own
   pair sheets showed the gap; the numbers were built criterion by criterion from sheets of the effect alone.
6. **Never inflate.** When torn between two numbers, take the lower and write what would earn the higher.
7. Required checks (scorecard) are pass/fail gates on top of the points: release/impact alignment, readable silhouette
   from gameplay views, all assets resolving, reliable cleanup, and **fit to use**.
8. **Fit to use is judged as well as parity with the reference.** "As good as the reference" answers how well it is
   made; "fits its use" answers whether it is the right effect for its job (`references/use-and-context.md`). The
   scorecard carries a fit-to-use block (use card, real cadence, real camera, honest extent, reactions filmed, swap
   test). Its results feed the caps marked "use" below; the weights do not change.

9. **Recreation briefs are scored for fidelity.** When the requester asks for a specific effect from footage to be
   rebuilt ("this clip, but green"), follow `references/recreating-from-video.md`. Then:
   - Criterion 1 becomes **fidelity** (15): how closely each phase matches the footage on the video board
     (`testing/video_board.py`), with the requested changes applied. Low (0-6): the order of phases is recognisable,
     the shapes are not. Middle (7-11): every phase is recognisable but simpler, flatter or thinner than the footage.
     Top (12-15): with the hue set aside, a viewer could take our cells for the footage. The recolour cap of criterion
     1 does not apply, because the brief asks for it; record that the cap was lifted and why.
   - Every other criterion is judged against the footage at the same effect time and camera, not against a place
     reference; rule 5a's pair shot is the video board.
   - **Video-board gate:** while ours is plainly the simpler picture at the release or peak phase, the total is capped
     at **70**.
   - A recreation is never the worked example of an original brief, and the swap-test and difference-table caps do
     not apply to it.
   First use (Haymaker in green, 2026-12-05): 50 / 100 under the unmodified rubric; the builder took the recolour cap
   (4 of 15) because this rule did not exist yet.

Bands: **low** about 0-40 % of the weight, **middle** 45-75 %, **top** 80-100 %. Top requires matching the cited
reference on that criterion; 100 % requires beating it visibly in the same view.

---

## 1. Artistic direction and visual identity (15)
- **Look at:** the direction card and difference table; whether shape, palette, motion and motif tell one theme;
  whether the identity reads in one frame at gameplay distance; whether it could be mistaken for a reference or for a
  stock effect.
- **Required captures:** 1x `wide` and 1x `player` at gameplay distance; the primary reference's matching sheet.
- **Low (0-6):** generic category default (a glow, a ring, sparks), components that disagree (unrelated textures or
  hues), or a recolour of a reference. Recolour example to compare against: ARZIE-BLUE vs ARZIE-PURPLE (hue -30 deg,
  everything else identical; `references/studies/ice_arzie_study.md`, `evidence/ref/ARZIE-BLUE/r02_wide.jpg`).
- **Middle (7-11):** coherent theme, but the motif is weak, carried by one minor layer, or lost at gameplay distance.
- **Top (12-15):** a motif and texture families that make the effect identifiable in one frame, as LOVE's heart and
  three phase-specific texture families (`evidence/ref/LOVE-SKILL/r05_wide.jpg`) or GALACTIC's black-hole core
  (`evidence/ref/GALACTIC-AURA/b15_wide_steady.jpg`).
- **Caps:** difference table with fewer than 3 of 5 axes different -> max 7. Recolour or near-copy of a reference -> max 4.
  Use: no use card, or the look fails the swap test (it would fit another ability, weapon or character unchanged)
  -> max 9. A reference's look rebuilt with other colours or textures, where the brief's use did not lead there -> max 7.

## 2. Shape language and silhouette (10)
- **Look at:** the primary silhouette at its peak; at gameplay distance; from two gameplay angles; in the busiest frame
  (peak sheet); whether the shape language fits the theme (sharp / round / curved / irregular).
- **Required captures:** 1x `player` at the brief's distance, a pass at 60 studs (120 for orbs and projectiles), `side`
  or `top`, the `_peak.jpg` sheet.
- **Low (0-3):** no primary shape; a blob; readable only from the authoring angle.
- **Middle (4-7):** clear up close, but lost at range or in the busiest frame, or shape language off-theme.
- **Top (8-10):** reads as one shape from front and top, as the CHARA cut line (`evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg`);
  holds at range, as the ORB's white centre in a dark ring at 120 studs (`evidence/ref/ORB/s10_gameplay_distance_120.jpg`).
- **Caps:** not readable at 60 studs (or the brief's gameplay distance if larger) -> max 5. Readable from only one view
  -> max 4. Primary lost in the busiest frame -> max 6. Use: where the brief gives a gameplay shape (radius, range, hit
  box), an edge that misses it by more than about 10 % on the hit frame -> max 6; not filmed against a marker ->
  that part is "not verified" and the top band is withheld.

## 3. Motion and animation quality (15)
- **Look at:** easing (fast start, slow end), drag and gravity, number of motion types, circulation, breakup instead of
  fade, popping, and the body animation (anticipation, contact, brake) where a rig is involved.
- **Required captures:** 1x and `slow = 0.25` sheets of the same view; `side`; moving-carrier sheets for travel.
- **Low (0-6):** linear ramps, uniform drift, frozen sprites, popping, a stiff or missing body motion.
- **Middle (7-11):** eased hero layers but one motion type, or good particles on a weak body animation.
- **Top (12-15):** several purposeful motion types and breakup, as LOVE (radial needles, debris with gravity, hanging
  smoke; `evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`) and CHARA (stretch, tear, hang;
  `evidence/ref/CHARA-COMBO/s04_L5_all_layers_slow_0_25x.jpg`); travel that builds its own tail, as FIREBALL at 100 studs/s
  (`evidence/ref/FIREBALL/s11_moving_-Z_100_studs_s_side.jpg`).
- **Caps:** visible popping -> max 8. A single motion type -> max 9. An attack with no body anticipation -> max 9.

## 4. Timing and impact (15)
- **Look at:** the timing table (authored / observed / reference); first visible frame vs cue; phase order from
  lifetimes; dip before the hit; whiteout length; tail and clear time; for loops: entry, rhythm without a global beat,
  exit with the dark body last.
- **Required captures:** `slow = 0.25` close with "(screen clock)" in the title, the same view at 1x, the peak sheet;
  loops: startup, steady, shutdown sheets.
- **Low (0-6):** cue off by more than 2 frames, everything starts and ends together, abrupt start or end.
- **Middle (7-11):** aligned cue, but flat ordering, a whiteout that lingers, or no build / tail.
- **Top (12-15):** first visible within one frame and peak within 0.05-0.08 s, as CHARA (+0.010 / +0.043..+0.08,
  `evidence/ref/CHARA-COMBO/s04_L5_all_layers_slow_0_25x.jpg`); a dip and a 3-frame whiteout, as LOVE
  (`evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`).
- **Caps:** first visible more than 0.033 s from the cue -> max 7 (for a staged startup or a telegraph the "cue" is
  the trigger: something must answer the button within one frame, for example the ground mark starting to draw; the
  frame on which the state or the hit counts is a second cue, and the brightest frame sits on that one). Whiteout
  longer than 0.2 s -> max 10. No sheet with
  a screen or recorder clock -> unscored. Use: screen time, whiteout or camera feel out of proportion to how often the
  effect plays (a basic attack staged like an ultimate, bright content still up at the next cue or past the cooldown)
  -> max 10; not filmed at its real cadence -> top band withheld. A warning that the release does not keep (place or
  time) -> max 7.

## 5. Texture and mesh quality (15)
- **Look at:** hero textures up close (designed silhouette, flipbook evolution, edge quality), mesh shapes and their
  decals, use of the known weak textures (`references/lessons-learned.md` L17), placeholders.
- **Required captures:** `close` 1x and `close` slow; an isolation pass of the hero layer(s); `side`/`top` for meshes.
- **Low (0-6):** placeholders, stock sparkles, plain soft dots or rectangles carrying the shape.
- **Middle (7-11):** designed textures, but generic, too regular, or visibly weaker than the reference's.
- **Top (12-15):** shapes that evolve over life, as the CHARA crescent going wedge -> smear -> stepped remnant
  (`evidence/ref/CHARA-COMBO/s04_L1_flipbook_only_slow_0_25x.jpg`); angular shard families for fast cold layers, as
  ICESHOT (`evidence/ref/ICESHOT-1/r09_close_peak.jpg`).
- **Caps:** any placeholder in a finished effect -> max 5. Hero shape from rectangular parts, a plain sphere or a plain
  neon ring -> max 6. Parts under a `Highlight` are still Parts: an outlined or highlighted rod bolt, beam or blade
  keeps this cap (ruling of 2026-12-05 after the blind trial, `references/mesh-vfx.md` section 9). A `Highlight` as
  outline or tint on a character or prop is not a hero shape and is not capped by this line.

## 6. Layering and spatial depth (10)
- **Look at:** ZOffset order, three scales of detail, foreground / centre / background, ground contact, dark partners,
  volume from side and top.
- **Required captures:** `side`, `top` or `low`, `close`, a ground-level pass when the effect is near the floor, the light
  backdrop pass.
- **Low (0-3):** a single plane (sticker from the side), all layers in one spot and one size.
- **Middle (4-7):** depth from one view only, or two scales only, or weak ground contact.
- **Top (8-10):** a deliberate depth ladder, as the ORB (dark body behind, sigil, core, front arcs;
  `evidence/ref/ORB/s09_all_layers.jpg`), and volume, as LOVE's dome (`evidence/ref/LOVE-SKILL/r05_wide.jpg`).
- **Caps:** no dark partner under a bright layer that carries a shape -> max 5. Flat sticker from the side -> max 4.
  Visible floor cut line at the gameplay view -> max 7.

## 7. Colour composition and lighting (10)
- **Look at:** one hue family plus neutrals, value ladder (5-7 steps), accent restraint, white only at the peak,
  behaviour on light and dark backdrops, bloom wash.
- **Required captures:** `wide` on the place lighting, `backdrop = "light"`, `backdrop = "dark"`.
- **Low (0-3):** one tint everywhere, uniform brightness, or unrelated hues; washes to white on the sky.
- **Middle (4-7):** a good palette that fails one backdrop, or a whiteout that clips too long.
- **Top (8-10):** a full value ladder that holds on a white floor, as CHARA (`evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x_light.jpg`),
  and a backdrop-proof dark-body + additive-core pair, as the ORB (`evidence/ref/ORB/s09_all_layers.jpg` vs
  `s09_all_without_dark_halo.jpg`). Note: LOVE itself loses its dark tail on black (`evidence/ref/LOVE-SKILL/r07_wide_bg_dark.jpg`);
  beating that is possible and expected.
- **Caps:** fails the light or the dark backdrop -> max 6. Uniform brightness across components -> max 4.

## 8. Technical functionality and optimisation (10)
- **Look at:** cleanup after single, repeated, overlapping and cancelled plays; quality 1; asset resolution; cost
  against the category budget (`references/performance.md`); client-only playback separate from gameplay.
- **Required evidence:** `VFXCapture.stress` output (before / peak / after, frame times), `Kit.estimate` output, an
  `overlap x4` or `repeatN = 5` sheet, a quality 1 sheet, the clean-place install log
  (`testing/clean-place-and-performance.md`).
- **Low (0-3):** leaks, errors, missing assets, or effects that only work once.
- **Middle (4-7):** works and cleans up, but over budget without reason, no quality levels, or untested overlap.
- **Top (8-10):** all checks pass, cost in line with the reference for the category (CHARA 77 particles per hit; auras
  400-900 live), quality 1 keeps the silhouette and the cue, clean-place install verified.
- **Caps:** any leaked instance or emitter left enabled -> max 3. Any asset that does not load -> max 3. No stress or
  cleanup measurement -> unscored. Use: no reaction input at all, or a variable the brief names (radius, charge,
  hit / miss, movement) left as a constant without a stated reason -> max 7; a reaction that exists in code but was
  not filmed in both states -> max 8.
