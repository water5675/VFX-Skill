# Love: the explosion / ability reference, taken apart

Keys: LOVE-SKILL (the effect, `Workspace/Love/LoveSkill`), LOVE-RIG (the R6 dummy it stands on). Full data:
`inventory/LOVE-SKILL.json`, `effects/LOVE-SKILL.md`, `effects/LOVE-RIG.md`, `layers/LOVE-SKILL.md`, `studies/love_study.md`.
Evidence paths are relative to the package root. Tags: **A** authored, **O** observed, **I** inferred.
Coverage: reconstructed preview (anchored duplicate on the client, cues fired by the harness with the plugin semantics,
see `scripting-and-runtime.md`). Every part of LoveSkill is unanchored and falls out of the world in Play; no script, no
animation and no driver exist in the place (A). LOVE-RIG has no animation, so the 1.7 s hit cannot be tied to a body action.

## 1. Hierarchy and counts (A)

292 ParticleEmitters, all `Enabled = false`; no beams, trails, meshes, lights or sounds. 81 distinct texture ids.

| Group | Carrier | Layers | Cue |
|---|---|---|---|
| Ring | 17 `DebrisNN` parts (1.72 x 0.52 x 0.86) on a ring of radius 8.9-9.7 studs, 0.8-1.1 below the pivot, 45 deg steps (Debris65 and Debris90 coincide) | 12 each = 204 | no EmitDelay (filmed as 0); `EmitDuration 1.3` windows |
| Centre | LoveSkill part `.` (2.15 stud cube) | 4 sparks / flares | 0 s, 1.3 s windows |
| Glows | `Attachment`: `glow2`, `glwo1` | 2 | 0 s, 2 s windows, size 0 -> 35.3 |
| Hearts | `VFX2/Attachment`, 7 studs up | 2 (`Images/heart`, `hearts_flipbook-modified`) | 0 s, one particle each, life 1.82 s |
| Charge body | `VFX2` | 15 (+ the hearts) | 0.1 s, 1.3 s windows |
| Impact | `VFX` (47), `VFX/Attachment` (15), `VFX/Crescents` (2) | 64 | 1.7 s: 62 bursts (822 particles) + `b` (0.1 s window) + `m` (0.15 s window) |

## 2. Activation sequence (authored vs observed)

| Phase | Authored | First visible (O) | Peak (O) | Gone (O) | Sheet (clock) |
|---|---|---|---|---|---|
| Ring swirl | 0 s, 1.3 s windows, ends 2.06 s | 0.03-0.20 s | full 0.5-1.56 s | 2.03 s | `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` (recorder) |
| Centre + glows | 0 s, 1.3 and 2 s windows, ends 2.29 s | <= 0.17 s | 0.3-1.38 s | faint glow to about 2.1 s | `s03_centre_only_top.jpg` (recorder) |
| VFX2 + hearts | 0.1 s (hearts 0 s), ends 2.4 s | 0.18 s | 0.3-1.38 s | about 2.0 s | `s03_VFX2_only_wide.jpg` (recorder) |
| Withdrawal | no authored pause: the windows close at 1.3-1.4 s | | | charge thins 1.4-1.7 s | `s02b_impact_in_context_wide_1x.jpg` |
| Impact | 1.7 s, ends 5.54 s | <= +0.017 after the cue | +0.05 to +0.10 | smoke +2.6, clear +2.8 | `s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg` (screen) |
| Whole effect | 0 -> 5.54 s authored | 0.05-0.08 s | 1.79-1.83 s in all views | clear 4.6 s | `r05_wide.jpg`, `r06_side.jpg`, `r07_wide_bg_dark.jpg` (screen) |

O at 1x (screen clock, r05-r07): first spark 0.05-0.08 s; a full-width horizontal lens streak 0.11-0.16 s; ring and heart
readable by about 0.3 s; a 12-19 stud magenta mass that breathes (flares, lightning, black chips) until 1.35 s; thinning
1.4-1.7 s; whiteout 1.79-1.83 s; pink spray 2.1-2.8 s; dark smoke 2.7-3.7 s; faint at 4.15 s; clear 4.6 s.
I: 0.09-0.13 s pass between the 1.7 s cue and the brightest frame; 90 % of layers have ended by 2.61 s (A).

## 3. Build-up and anticipation

- The build is a 1.6-1.8 s charge (first spark to peak 1.71-1.78 s, O) in three overlapping layers: a ground swirl
  (ring), a centre glow that grows 0 -> 35 studs over 2 s, and a body of lightning, stars, shockwaves and thrown rocks
  started 0.1 s later (A).
- The anticipation beat is a **withdrawal**, not a build: the 1.3 s windows close at about 1.3-1.4 s, so the charge thins
  for 0.3-0.4 s before the hit (O, `evidence/ref/LOVE-SKILL/s02b_impact_in_context_wide_1x.jpg` shows a pale small mass at
  +1.687 s). Nothing is authored for it (I: it is a by-product of the window lengths; reuse it on purpose).
- A motif carries identity through the charge: a white heart (#ffaaff) flipbook 7 studs up that grows 0 -> 8.4 (t 0.3)
  -> 10 (t 0.89) -> 0 over 1.82 s and breaks apart (A; O `s03_VFX2_only_wide.jpg`).

## 4. The impact frame

All 64 impact layers fire on one frame. The order inside the first 0.1 s comes only from lifetimes and size curves (A):

| Layer | Texture role | Count | Life (s) | Size curve | LE / Br | ZOffset | Role |
|---|---|---|---|---|---|---|---|
| `Flash` | soft burst | 5 | 0.2 | 29.4 -> 25.2 (0.7) -> 0 | 0 / 15 | 7.89 | biggest at birth, shrinking white core |
| `w` (needle pair 1053548563) | needle shafts | 30 | 0.152 | 76.5 constant, fade 0 -> 1 | 1 / 5 | 2 | frame-wide radial shafts, VelocityPerpendicular |
| `b` | cone flash | window 0.1 s, rate 66 | 0.152 | 19.1 -> 72.7 | 1 / 1 | 2 | the expanding white field |
| `impat` (5 layers) | needles, rings | 1-15 each | 0.01-0.17 | to 8-44.6 | 0.4-1 (one -4) / 5-15 | 0.9-4.5 | needles at 273-535 studs/s |
| `a` (3) | rings | 1-2 | 0.34-0.86 | 0 -> 42.6 at t 0.11; 10 -> 24.9 | 0.5 / 10 | 3-4 | fast ring then a lingering one |
| `Impact` | starburst | 15 | 0.1 | 0 -> 29.4 (t 0.65) -> 0 | 0.5 / 5 | 3 | late-peaking star |
| `e`, `spec` | streak specks | 10-50 | 0.17-3.84 | small, flickering curves | -1 to 1 / 10-45 | 2-4 | spray and lingering specks |
| `s` (6) | splash blobs | 4-25 | 0.15-0.91 | 1.6 -> 16; 3.2 -> 44.9 | -5 / -3 / -1 / 0.2 / 0 | 1.7-2.65 | pink mass with black rims |
| `m` | debris flipbook | window 0.15 s | 0.48-0.89 | 5 -> 13 | -0.5 / 10 | 2.25 | burst body |
| `ShockwaveB` | ring | 10 | 0.3-2.2 | 0 -> 30 | 0 / 0, #000000 | 1.4 | black ring under the bright ones |
| `Rocks` | painted rocks 2x2 | 35 | 0.23-2.96 | to 0.9 | 0 / 0.5, #565656 | 0 | slow dark rocks drifting out, gravity -11.7 |

O, 0.25x (`s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`): white at +0.051; still white with pink shafts and a thin
base ring at +0.100; horizontal flare and dark-rimmed blobs at +0.151; pink mass from +0.199. Whiteout lasts about 0.1 s,
3 frames at 30 fps. O, 1x (`evidence/ref/LOVE-SKILL/s07_impact_all_bands.jpg`): +0.014 whiteout, +0.21 pink spray with
black-rimmed blobs, +0.44-0.87 a black-purple cloud speckled pink with rocks, +1.5-2.3 dark smoke thinning, empty by +2.6.

## 5. Lifetime bands (how the components animate independently)

The impact group split by lifetime and filmed separately (O, s07):

| Band | Lifetime | Content | Sheet |
|---|---|---|---|
| Flash | < 0.3 s | flash, needles, cone, stars, fast rings | `s07_impact_band_life_0_3s.jpg` |
| Body | 0.3-1.0 s | splash blobs (LE -5 rims), slow rings, debris flipbook, sparks | `s07_impact_band_0_3-1_0s.jpg` |
| Residue | > 1.0 s | black 8x8 smoke, petals, rocks, grey ground smoke, specks | `s07_impact_band_1_0s.jpg` |
| All, dark backdrop | | rocks and black smoke vanish, tail is a thin pink haze | `s07_impact_all_bands_dark.jpg` |

Each component animates on its own curves and nothing else: no layer is scripted, tweened or moved (A). Independence
comes from: different lifetimes (0.01-3.84 s), size curves that peak at different points (Flash at birth, `a` at t 0.11,
`Impact` at t 0.65), speeds from 0 to 535 studs/s, drag 0-17.6, and per-layer gravity (rocks -91.4 in the charge, -11.7
in the tail; petals -33; specks +18.2 to +136).

## 6. Energy distribution, expansion and dissipation

- **Scale jump** (O, sizes estimated against the 2-stud dummy): a 19-stud charge, a 30-35 stud whiteout, 70-80 stud hit
  sprites (`w` 76.5, `b` to 72.7 authored), a 45-60 stud spray.
- **Every motion type is present** (A): tangential swirl (ring, speed -9.3), radial needles (273-535 studs/s), thrown
  rocks (20-203 studs/s, gravity -91.4), falling petals (speed 20-62, gravity -33), hanging smoke (8x8 flipbook, life
  1.5-2.5 s).
- **Expansion is ease-out** (A): `b` 19 -> 72.7 in 0.152 s; `a` 0 -> 42.6 by t 0.11 then holds; `ShockwaveB` 0 -> 14 (t
  0.2) -> 30 (t 1.0); `s` 3.2 -> 17.7 (t 0.2) -> 41.6 (t 0.7) -> 44.9. Fast at first, settling.
- **Dissipation** is lifetime-ordered: needles < 0.2 s, body 0.5-0.9 s, residue 1-3.84 s; the tail is clear 2.5-3 s after
  the hit (O: +2.8).
- **Debris carriers**: the 17 `DebrisNN` parts hold no rocks. Each carries the same 12 cloud, fog, lightning and dust
  layers; each part is yawed so its emission face (Left, `Shape = Disc`) lies along the ring tangent, all the same way
  round, with speed about -9.3, so particles travel tangentially: a swirl (O, `s03_ring_only_top.jpg`, a turning torus).
  Acceleration (9.96, 24.1, -24.6) is world space and identical on every carrier (I: about 4 studs of rise and a common
  lean over a 0.6 s life). The real debris is `VFX2` Rocks1 (#444444) / Rocks2 (#262626), rate 125 each over 1.3 s, and
  `VFX` `Rocks` (35, #565656) in the tail (A).
- **Petals**: `water` (100) and `New Project (4)` (50), LE -5, speed 20-62, gravity -33, 8-9 stud sprites of splatter
  specks, so one particle reads as many petals (A/I).

## 7. Colour and value hierarchy

| Phase | Brightest | Body | Darkest |
|---|---|---|---|
| Charge | white heart #ffaaff, lens streaks | #df5dd3, #ff35eb -> #a620ff; ring keys from brown-black #31230f to #f6a5e9 | black rock chips #262626 / #444444 |
| Hit | white core (additive clipping) | #f5afe6, #ff59ef, #c91aa5, #ff21e3 | #000000 `ShockwaveB` ring |
| Tail | #c91aa5 specks, #af6cad petals | #47134b -> #220924 | #000000 smoke (LE 0, Br 2), rocks #262626-#565656, grey ground smoke #666666-#808080 |

Dark share (A): 103 of 292 layers (35 %) have negative LightEmission; explicit black twins: `ShockwaveB` and
`Shockwave2B` under `Shockwave` / `Shockwave2`, `SparksB` under `Sparks` (same texture, size and motion, colour #000000,
Brightness 0). LE -5 rims on blobs and petals.
O: on sky (`r05_wide.jpg`, `r06_side.jpg`) the tail reads strongest, a black-purple cloud speckled pink; on the dark
backdrop (`r07_wide_bg_dark.jpg`) charge and hit are more saturated but rocks and black smoke vanish. I: tuned for a bright
scene. An original must check both.

## 8. Depth and layering

- ZOffset is used as a sorting tool, not for depth placement (A): ring layers 8.5-11, VFX2 layers 7-14.1, impact layers
  0-7.89, glows -4. I: large positive ZOffsets push the charge and hit toward the camera so they draw over the dummy and
  the floor; the glow halo sits behind (-4).
- Black twins sit at nearly the same ZOffset as their bright partner (`Shockwave` 9 / `ShockwaveB` 9; `Shockwave2` 10.5 /
  `Shockwave2B` 10.9) so the pair reads as one dark-rimmed ring.
- Volume: the ring is a ground layer; height comes from VFX2 spraying up from a Box Top face (spread 55-90 deg) and from
  the heart 7 studs up. From the side Love is a dome 15-20 studs high (O, `r06_side.jpg`).

## 9. Main impact alone versus in context

Alone (`s02b_impact_alone_wide_1x.jpg`, `s02b_impact_alone_close_1x.jpg`) the hit is complete in itself: whiteout 30-35
studs across, black-rimmed pink blobs to +0.75 s, a 45-60 stud spray, dark smoke and drifting rocks to +2.6 s. In context
(`s02b_impact_in_context_wide_1x.jpg`, `r05_wide.jpg`) it looks almost the same, because the charge has already thinned.
The context adds the build, the heart motif and the `glow2` halo still alive under the flash; it hides nothing. The
staging is sequential: no peripheral layer competes with the flash or the shockwave (O/I). Which peripheral layers add
scale: the 45-60 stud spray (`s`, `spec`, petals) and the rocks; which could obscure: none observed at 40 studs, but at
42 studs close the whiteout fills the frame (O, effect note).

## 10. Particle budget (A, rate x life where windows are involved)

| Item | Value |
|---|---|
| Layers | 292 |
| Burst particles | 824 (impact 822 + hearts 2) |
| Window-emitted | about 7,600 over 1.3-2 s |
| Alive at the charge peak | about 3,400 (ring about 3,000) |
| Texture ids | 81 |

(The inventory's `steady_particles_estimate` is 0 because it counts only `Enabled` emitters; the window figure above comes
from the study.)

## 11. Reusable principles (for explosions, ultimates, elemental bursts)

1. Three phases with their own texture families: swirl clouds + motif, flash + needles, smoke + petals + rocks (s03, s07).
2. A 0.2-0.4 s withdrawal before the hit: end the charge windows before the cue.
3. One cue frame for the whole impact; order from lifetimes (needles < 0.2 s, body 0.5-0.9 s, residue 1-3.8 s).
4. Whiteout for about 0.1 s (3 frames at 30 fps), at least 30 studs across.
5. At least 30 % dark layers (negative LE or #000000 twins); LE -5 rims on blobs.
6. A scale jump of about 4x from charge to hit sprites.
7. Every motion type: swirl, radial needles, ballistic debris, falling petals, hanging smoke.
8. A hero motif that appears in the charge and breaks apart.
9. Swirl from layout: tangent-turned carriers with negative speed, no script.
10. Readable on sky and on dark (Love fails on dark: do better).

Targets for an original (from `studies/love_study.md`): at least 3 phases plus a 0.2-0.4 s dip; build-up 1.6-1.8 s; peak
3-4 frames of whiteout at 30 fps, >= 30 studs across, largest sprite 70-80 studs; residue 45-60 studs wide; tail clear
2.5-3 s after the hit; at least 8 texture families (Love shows 10); budget to beat 292 layers, 824 burst particles, about
3,400 alive at the charge peak.

## 12. How to express this with our runtime

The cue model of the reference is exactly the kit's (A, plugin semantics): a layer with `EmitDuration > 0` is a window
(`Enabled` for that long at its authored Rate), otherwise it bursts `EmitCount`. Build the charge as windows (`Duration =
1.3`, `Delay = 0` / `0.1`), the impact as bursts with `Delay = 1.7`, and let `Kit.play` / `Kit.spawn` schedule it.
Spec keys and examples: `scripting-and-runtime.md`; property recipes: `particle-systems.md`.

## 13. Unresolved (A)

- `EmitType = attribute` on 5 impact emitters (`imp`, `m`, `spec` 13712002093, `w` x2); `TimeScale_Duration = 0.1` on 23
  emitters, `TimeScale_Start/End = 1` on 2. Meaning unknown; they were ignored in every capture.
- 169 ring / centre emitters have no EmitDelay attribute (filmed as 0).
- Debris65 and Debris90 coincide (double density on one side); purpose not confirmed.
- `VFX/Attachment` emitter `a` with `sparkles_main.dds` has lifetime 0 and rate 0 (emits nothing visible).
- The original trigger and the body action at 1.7 s are unknown (no driver, no animation).

Related: `modelchara-analysis.md`, `cross-reference-studies.md` (VoidStorm is built from Love's ring kit),
`performance.md`, `animation-and-timing.md`, `artistic-direction.md`.
