# Cross-reference studies: what each reference adds

Keys: VOIDSTORM, LOVE-SKILL, ORB, FIREBALL, ICESHOT-1..6, ICE-BARRAGE, ARZIE-PURPLE, ARZIE-BLUE, MAINEXP, R6-AURA,
KING-AURA, AQUA-AURA, AQUA-PART, GALACTIC-AURA, MONARCH-FLAMES, MONARCH-DAGGER, TRAIL-1..9. Source studies:
`studies/voidstorm_vs_love.md`, `studies/orb_study.md`, `studies/fireball_study.md`, `studies/ice_arzie_study.md`,
`studies/auras_cross_study.md`, `studies/trails_cross_study.md`; per-key notes in `effects/<KEY>.md`.
Evidence paths are relative to the package root. Tags: **A** authored, **O** observed, **I** inferred.

## Summary: the one thing each reference teaches

| Reference | Category | Lesson | Evidence |
|---|---|---|---|
| VOIDSTORM vs LOVE-SKILL | persistent storm vs staged burst | the same 12-emitter carrier kit makes both; tempo change = lifetime x k, flipbook rate / k, Rate / k | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`, `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` |
| ORB | persistent orb | a negative-LE dark halo is what survives at 120 studs and on bright floors | `evidence/ref/ORB/s09_all_without_dark_halo.jpg`, `s10_gameplay_distance_120.jpg` |
| FIREBALL | projectile | locked body + unlocked spill = a tail made by motion alone; trail attachments must be perpendicular to travel | `evidence/ref/FIREBALL/s12_moving_-Z_chase.jpg` |
| ICESHOT / ICE-BARRAGE | hit-scan projectile, volley | one 64-layer kit, six copies offset in space and EmitDelay | `evidence/ref/ICE-BARRAGE/r08_wide.jpg` |
| ARZIE-PURPLE / BLUE | ground burst + text callout | a colour variant is a hue rotation with saturation and value kept, then Brightness rebalanced | `evidence/ref/ARZIE-BLUE/r02_close_peak.jpg` |
| MAINEXP | toon explosion | let the flipbook do the phase change (blob -> ring); dark smoke from Brightness 0 on white | `evidence/ref/MAINEXP/b04_side_steady.jpg` |
| Auras (7) | persistent body effects | 400-900 live particles whatever the layer count; every bright aura needs a dark | `evidence/ref/R6-AURA/b13_wide_steady.jpg`, `evidence/ref/KING-AURA/b14_wide_steady.jpg` |
| TRAIL-1..9 | weapon / mover trails | length = speed x Lifetime; pure primaries keep hue under high Brightness | `evidence/ref/TRAIL-5/b22_wide_steady.jpg`, `evidence/ref/TRAIL-9/b24_top_steady.jpg` |

## 1. VoidStorm vs Love: shared ingredients, different jobs

**Controlled comparison** (A, both layer tables compared by script): VoidStorm's 13 emitter texture ids are all in Love; the
12 ring textures are used by exactly 17 emitters in each effect; only the two beam textures (streaky sparkle strip
101987908821349, thin S-curves 121243243146587) are VoidStorm-only. Both use one 12-emitter kit per carrier on 17 carriers
with the same names and layout, including the Debris65 / Debris90 overlap.

Love -> VoidStorm per texture (A):

| Property | Love | VoidStorm | Factor |
|---|---|---|---|
| Ring radius | 9.1 studs | 17.5 studs | x 1.92 (part 1.72 -> 3.29) |
| Height spread | 0.3 studs | flat | |
| Lifetime | 0.70 s | 1.85 s | x 2.66 |
| Flipbook rate | 1.65 fps | 0.62 fps | / 2.65 |
| Rate | | | / 2.2-4 |
| Brightness | 32.7, 12.7 | 25, 5 | about -7.7 |
| ZOffset | | | -5 |
| Acceleration | (9.96, 24.1, -24.6) | (0, 4.8, -11.6) | gentler |
| SpreadAngle | 33 | 15 | |
| First colour key | brown #31230f | black | hue magenta -> violet |

Population stays nearly equal: about 3,000 ring particles alive in Love's charge versus 3,370 in VoidStorm (rate x life),
because the longer life is paid for by the lower rate (A). I: VoidStorm was derived from the Love ring (or both from one
kit); not confirmed.

Jobs (O): Love stages (windows start and stop, a second group at 0.1 s, a 0.3-0.4 s dip, one-frame bursts, 3-frame
whiteout, scale jump). VoidStorm cannot stage, so it keeps moving with overlapping long lifetimes, flipbooks 2.65x slower,
random-start looping lightning, the carrier swirl, gentle acceleration and slowly scrolling beams; no pulse, lightning
flickers every 0.1-0.3 s; ramp in and out each about one particle lifetime (1.5-1.8 s,
`evidence/ref/VOIDSTORM/r13_wide_startup.jpg`, `r13_wide_shutdown.jpg`).
Volume (O): VoidStorm is a pancake 8-10 studs thick from the side (`evidence/ref/VOIDSTORM/r14_side_bg_dark_steady.jpg`),
Love a 15-20 stud dome (`evidence/ref/LOVE-SKILL/r06_side.jpg`). VoidStorm gets height only from 6 beams arching across
the interior (curve +-3.58) and a centre glow (size to 60).
Dark (A): both have the same five negative-LE cloud layers per carrier (LE -0.9, -0.8, -0.7, -0.5, -0.25). Love puts
magenta keys and Br 10-14 on them, so the ring reads magenta; VoidStorm drops Brightness to 2.5-6.7 and starts the colour
at #000000, so the darkness becomes the shape. Negative-LE share: Love 35 %, VoidStorm 41 %. Both lose their dark shapes
on a dark backdrop (`evidence/ref/VOIDSTORM/r14_low_bg_dark_steady.jpg`, `evidence/ref/LOVE-SKILL/r07_wide_bg_dark.jpg`).

Rules: build ring motion from layout; give every bright layer a dark partner; keep population constant when changing tempo
(`Kit.retime(root, k)` does lifetime x k, flipbook rate / k, Rate / k, but not speed or acceleration: reduce those by hand
as VoidStorm did); put sparkle in thin very bright dust sheets (Br 95-128) over dark bodies; check sky and dark.

## 2. Orb: what keeps a persistent effect recognisable

Isolation by group (O, s08/s09): core (`s08_layer_core.jpg`) = white diamond glare + streak + sparkle dust; sigil
(`s08_layer_sigil.jpg`) = crisp compass ring, barely changes over 1.2 s; dark halo (`s08_layer_dark_halo.jpg`) = indigo-black
blob, constant, about 1.25-1.3x the ring circle; motion (`s09_layer_motion.jpg`) = arcs sweeping round, the only group that
changes every frame; beams (`s08_layer_beams_only.jpg`) = a grid funnel.
**Controlled finding**: without the halo the centre is a flat white disc and the sigil lines merge into it
(`evidence/ref/ORB/s09_all_without_dark_halo.jpg` vs `s09_all_layers.jpg`). The halo is the backdrop the additive layers
are drawn against.
**Gameplay distance** (O, s10): at 30 studs tips, core, dark rim and rays read; at 60 studs a white core in a dark violet
rim, arcs gone; at 120 studs (about 16 px) a white centre inside a dark ring only
(`s10_gameplay_distance_30.jpg`, `_60.jpg`, `_120.jpg`). The grid funnel is invisible at all three.
**Ground intersection** (O, `s10_ground_intersection_wide.jpg`, `s10_ground_intersection_low_close.jpg`): camera-facing
sprites are cut along a straight floor line; low-ZOffset sprites end on the line while positive-ZOffset layers (lines 0.3,
Glare 1, dotsB and Lines 2, wavering 8.01) pass the depth test and "leak" below it. I: keep the centre at least half the
visible diameter above walkable ground, or add a flat contact layer and drop positive-ZOffset sparks near the floor.
**Backdrops** (O): on black the halo vanishes and the core + sigil carry the read (`s10_dark_backdrop.jpg`); on white the
halo becomes the silhouette, the strongest read (`s10_light_backdrop.jpg`).
**Holding a still image** (A): Sigil1 rate 2, life 1, transparency 1/0/1, speed ~0, so two copies are always alive; rate x
life >= 2 with a symmetric fade sums to near-constant opacity. No global beat: per-layer cycles 0.75 / 1 / 2 / 3 / 3-5 s
overlap. Entry about 1 s from a dark dot; exit with bright layers gone in < 1 s and the dark body last (2-3 s).
Rebuild recipe and targets: `studies/orb_study.md` section 7.

## 3. Fireball: travel, tail and hand-off

All sheets move an anchored duplicate on a straight path (no mover exists in the place).
- **Locked vs world space** (A): LockedToPart on the body (disc, flame blob, burst ring, teeth band, rainbow ring flare);
  world space for the spill flame, swooshes, spikes and the big glow. Emitter speeds 0.001-0.004, so the tail is made purely
  by carrier motion x particle lifetime (I).
- **Speed sweep, side view** (O, s11-s13): static footprint 50-60 studs; 40 studs/s only faint arcs about 17 studs behind
  (`s12_moving_-Z_40_studs_s_side.jpg`); 100 studs/s a short orange tail plus wisps about 55 studs behind, reads as a comet
  (`s11_moving_-Z_100_studs_s_side.jpg`); 160 studs/s a thin beaded streak (`s13_moving_-Z_160_studs_s_side.jpg`). After a
  stop the tail is gone within 0.15-0.2 s.
- I: visible tail is about speed x 0.15-0.3 s for orange flames (shorter than the 0.5-1 s lifetimes because the spill is half
  transparent by 0.2-0.35 of its life); beading appears when speed / rate exceeds about 3 studs (160 / 20 = 8).
- **Views**: side reads travel best; the chase cam is richest (`s12_moving_-Z_chase.jpg`); from ahead or behind there is no
  tail cue (`s12_moving_-Z_from_ahead.jpg`, `s12_moving_-Z_from_behind.jpg`).
- **Trail** (A): two attachments at +-18.8 studs on X, life 0.5 s, width 1 -> 0, FaceCamera. It contributes only on Y and
  Z travel (O); travel along X would collapse it to a line (I, not filmed).
- **Entry / exit** (O, `r12_wide_startup.jpg`, `r12_wide_shutdown.jpg`): pale blob 0.15 s, disc 0.3 s, teeth band 0.42 s,
  full by 0.55 s; exit band first (0.25-0.36 s), bare disc at 0.4 s, gone 0.5 s, specks to about 0.75 s.
- **Weak points** (O): lower flames cut flat by the floor at the authored height (`r12_wide_steady.jpg`); no arrival or
  impact hand-off exists in the reference. Targets for an original: `studies/fireball_study.md` "Targets".

## 4. Ice shots and the barrage

- One projectile-impact kit (ICESHOT-1, 64 layers, A): a muzzle attachment (17 layers) at the front of a 36-stud invisible
  part, the part itself (6 layers emitting from its back face along the shot), and an impact part 44-77 studs downrange
  (30 impact + 11 mist layers). Everything fires at one cue, so muzzle and impact flash together (O, +0.006 s): a
  hit-scan read, not a travelling bolt (`evidence/ref/ICESHOT-1/r09_wide.jpg`).
- Cold read (A/O): one blue family in three values (impact #719cff / #3271ff, stream #252f59-#425776, mist #b0d1ff), no
  white in any colour key (white comes from Brightness 15-50 clipping); angular textures on every fast layer (spiky frost
  ring, crystal stars, starburst, shard flames; texture wall); 11 mist layers at LE 0, Br 0.1-1.29, life to 3.35 s; glints
  (Br 35, spin to 343 deg/s, life to 1.75 s) outlive the orb by about 1 s; five dark layers at LE -1 / -0.5 keep navy rims
  on the sky where the additive core is flat white for about 0.1 s (`r09_close_peak.jpg`).
- Barrage (A, `tools/diff_ice_arzie.py`): six copies of the kit, every emitter value identical; only part positions (a rough
  hexagon, 19-22 studs between muzzles, impacts at 69-77 / 44-49 studs) and EmitDelay (0, 0.3, 0.6, 1.2, 1.6, 1.8 s; impact
  layers +0.02 s on shots 2-6) differ (`evidence/ref/ICE-BARRAGE/r08_wide.jpg`, `r08_side.jpg`). Budget: 384 emitters, 3,408
  burst particles for the volley (568 per shot).

## 5. Arzies: a controlled recolour

ARZIE-PURPLE / ARZIE-BLUE (A): 35 emitters on one attachment fired at once: a ground-level dark burst, a flat ring flash,
wisps, black smoke, thrown rocks, and a glowing text sprite above the spot until about 1.3 s (O). Structure: 17 bright layers,
each with a "darker one" twin (same texture, motion and size, near-black colour, Brightness 1), plus the text layer.
**Diff** (all 35 paired one to one): 28 colours rotated by exactly -30 deg of hue at identical saturation and value
(#973dff -> #3d44ff, twins #150a2b -> #0a102b); Rock6 re-picked as slate #6681ac with Brightness 7 -> 1; Brightness 7 -> 12 on
the other 17 bright layers. Unchanged: textures, flipbooks, LightEmission, every curve, speed, count, lifetime, orientation,
shape, the twins' Brightness and the neutral colours (#ffffff, #7f7f7f, #000000, #2c2c2c).
O: the x1.7 Brightness raise compensated blue's lower luminance (about 28 % less) but overshot into a whiter core
(`evidence/ref/ARZIE-BLUE/r02_close_peak.jpg` vs `evidence/ref/ARZIE-PURPLE/r02_close_peak.jpg`).
Rule: rotate hue only (`Kit.retint(root, fn)` with a function that keeps S and V; note `Kit.hueShift(h, s, v)` sets an
absolute hue), leave whites, greys and black alone, re-pick props such as rocks by hand, then rebalance Brightness by
luminance and check the peak frame.

## 6. MainExplosion: a 20-emitter toon blast

MAINEXP (A): 20 emitters, 134 burst particles, fired every 3.3 s by the part's own `while wait(3.3)` script, which calls
`Emit(EmitCount)` on every emitter and ignores EmitDelay. Layers: flash (Flares8 + a pre-coloured star-to-ring flipbook,
LE 1 Br 30, life 0.1-0.15 s); fireball A/B/C (blob-to-jagged-ring flipbooks, life 0.5 s, size 2.5 -> 25, opaque until 55 %
of life, ZOffset 3, #ff4e22); flame flicks (speed 90-180, drag 8, squash -1/-2); stars and specs with size curves that drop
to 0 and return (blinking); residue smoke white at Brightness 0-0.01 with LE 0.6-0.7, which reads dark grey; dark crescents
at Brightness 0-0.5 spinning 50-240 deg/s as grey arcs in the smoke.
O (recorder clock): flash at cycle start, full fireball first 0.1 s, ring 0.15-0.25 s, smoke and stars 0.3-0.8 s, gone by
about 1.6-2.1 s (`evidence/ref/MAINEXP/b03_wide_steady.jpg`, `b04_side_steady.jpg`).
Lessons: one flipbook can carry a phase change; opaque-then-fast-fade fireball; dark smoke from Brightness 0 on white;
low-Brightness spinning crescents add swirl lines inside smoke.

## 7. Persistent auras (R6-AURA, KING-AURA, AQUA-AURA, AQUA-PART, GALACTIC-AURA, MONARCH-FLAMES, MONARCH-DAGGER; short names below)

All seven are authored Enabled and were filmed in native playback (b13-b16), entry/exit from harness shutdown/startup
(recorder clock, approximate).
- Layer bands (A): body skins cheap in particles (AQUA-AURA 9 emitters + 80 beams, AQUA-PART 10, GALACTIC 30 + 160 beams
  + 4 trails); particle-built auras 52-56 emitters (R6 52 + 32 beams, KING 56, MONARCH 56).
- Budget (A, sum of Rate x mean life): 385 (R6), 459 (KING), 500 (AQUA-PART), 580 (AQUA-AURA), 591 (each MONARCH), 870
  (GALACTIC): 400-900 alive at once whatever the layer count.
- Lifetimes: body 1-2 s, flashes 0.1-0.2 s, ground 1-1.6 s; only R6 floor rays (3-5 s) and dark floor (3 s) longer. No
  period: continuous overlap. Fade shape: transparency 1 -> 0 at mid-life -> 1, so entry has a 0.3-0.7 s blank.
- Ground layer under every aura: VelocityPerpendicular, speed 0.0001-0.02, attachment at y -2.7 to -3; the same textures
  as the body laid flat.
- Best vs weakest (O): GALACTIC and R6 hold at distance because they pair bright outlines with a dark (black hole at
  ZOffset 1.1; LE -4 / -10 clouds) and keep the character's centre clear (`evidence/ref/GALACTIC-AURA/b15_wide_steady.jpg`,
  `evidence/ref/R6-AURA/b13_wide_steady.jpg`). KING has LightEmission 0 everywhere and no dark, and washes out
  (`evidence/ref/KING-AURA/b14_wide_steady.jpg`). MONARCH is the most spectacular but buries the 5-stud character under
  17-19 stud arcs (`evidence/ref/MONARCH-FLAMES/b16_wide_steady.jpg`).
- Colour variants by colour keys only (MONARCH-DAGGER vs FLAMES); check hue against the sky.

## 8. Trails (TRAIL-1..9)

All nine share one mover (A, `Heartbeat`, `angle += 3 * dt`, radius 15: 45 studs/s, period about 2.09 s; it sets Position
only, so no part rotates). Findings (A/O): ribbon length = speed x Lifetime (Lifetime 1 s gives about 45 studs,
`evidence/ref/TRAIL-9/b24_top_steady.jpg`); TRAIL-3's multi-hue ColorSequence and TRAIL-8's pure #ff0000 outer over a blue
inner keep contrast under Brightness 20 (`evidence/ref/TRAIL-3/b21_wide_steady.jpg`, `evidence/ref/TRAIL-8/b23_wide_steady.jpg`);
TRAIL-5 black + white is the strongest value contrast (`evidence/ref/TRAIL-5/b22_wide_steady.jpg`); TRAIL-2, 4 and 6 wash
toward white; TRAIL-6's non-camera-facing ribbons collapse to lines edge-on because the part never turns.
Full numbers and rules: `beams-and-trails.md`.

## 9. Contradictions found while cross-checking

- The first version of `studies/trails_cross_study.md` said most trails use WidthScale 0 at the head, a peak in the middle
  and 0 at the tail (the shipped copy is corrected). The dumps say otherwise: 29 of 31 reference trails start at 1, hold 0.562 at t 0.792 and end at 0 (a taper); only TRAIL-5
  starts at 0 and rises to 1 by t 0.10-0.15 (A, `layers/TRAIL-*.md`, census in `beams-and-trails.md`).
- `analysis/priority_studies.md` (not shipped) has older, partly wrong timings; the numbers here follow the studies.
- Inventory `steady_particles_estimate` counts only Enabled emitters, so window-driven effects (LOVE-SKILL) show 0 steady
  particles although about 3,400 are alive at the charge peak (study). Read that field as "authored-Enabled layers only";
  for a driven effect use the study's or `performance.md`'s figure.

Related: `modelchara-analysis.md`, `love-analysis.md`, `particle-systems.md`, `beams-and-trails.md`, `performance.md`.
