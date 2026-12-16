# Priority reference studies (working notes, evidence-tied)

> **SUPERSEDED FOR TIMINGS (corrected 2026-12-05).** This note was written before the capture-clock fix of
> 2026-12-04 and before the full studies. For every time, count and sheet observation use the studies
> `studies/chara_study.md` (slash), `studies/love_study.md` (explosion) and the inventory entries
> (`inventory/CHARA-COMBO.json`, `inventory/CHARA-SLASH1.json`, `inventory/LOVE-SKILL.json`) instead.
> Statements contradicted by them are struck through in place as `~~old~~` and followed by the corrected value and
> its source. Authored (instance-data) facts that the studies do not contradict are unchanged.

Sources: `lab:dumps/static/*.json` (authored values), `lab:tools/chara_anim.py`, `lab:tools/love_study.py`, `lab:tools/void_ratio.py`,
capture sheets under `evidence/ref/`. "Authored" = read from the instance; "observed" = seen in a capture;
"inferred" = my reading, not confirmed by a driver.

## ModelChara (CHARA-SLASH1, CHARA-SLASH2, CHARA-RIG)

### Rig and animation (authored, from forward kinematics of the saved KeyframeSequence)
- `ModelChara/Rig` is an R6 rig with one extra Motor6D `default` (Right Arm -> sword MeshPart `default`, 2.93 studs long).
- `Rig/AnimSaves/Chara Slashes`: 80 keyframes at 60 fps, 0..1.35 s, Loop=true, Priority=Action, every pose Linear
  (baked curve), **no markers and no events**. Nothing in the place plays it (no Animator script).
- Sword tip path in HumanoidRootPart space (x right, y up, -z forward), `lab:analysis/chara_sword_path.json`:

| time (s) | what the sword does | tip speed (studs/s) |
|---|---|---|
| 0.000-0.083 | hold, sword out to the left and low | < 8 |
| 0.083-0.150 | anticipation 1: lifts up over the left shoulder | 28-37 |
| 0.150-0.383 | slow carry behind the body (wind-up, body yaw -80 -> -39 deg) | 10-36 |
| 0.400-0.450 | drop and start of swing 1 | 60-94 |
| **0.467-0.483** | **swing 1 crosses the front, left to right, rising** (tip x -0.4 -> +2.8, z -3.3) | **178-219 (peak)** |
| 0.500-0.533 | follow-through to the right, brakes hard (113 -> 14) | |
| 0.533-0.683 | settle and dead hold (0 speed for 2 frames at 0.667-0.683) | < 10 |
| 0.700-0.900 | anticipation 2: lifts over the right shoulder (tip y 1.1 -> 3.0) | 6-29 |
| 0.917-1.017 | wind behind and round the right side | 44-152 |
| **1.033-1.050** | **swing 2 crosses the front, right to left, rising to the left** (tip z -4.6) | **151-201 (peak)** |
| 1.067-1.083 | follow-through up-left, brakes (178 -> 77 -> 5) | |
| 1.100-1.350 | long settle, 0.25 s of near-still hold | < 4 |

- Timing shape per swing: ~0.38 s anticipation, **2 frames (0.033 s) of contact**, ~0.05 s brake, 0.15-0.27 s hold.
  Body yaw sweeps 190 degrees during swing 1 (-105 -> +87) and back during swing 2.
- Reconstructed cue times (inferred, no markers exist): SlashOne at **0.467 s** (first frame the tip is in front,
  peak speed), SlashTwo at **1.033 s**. Gap between hits 0.567 s.

### Where the slash carriers sit (authored)
- Both slash models sit 4.4-4.8 studs in front of the root (the tip crosses the front at z -3.3 .. -4.6): the effect is
  placed at the *far reach of the blade*, not on the blade.
- `SlashOne/SlashPartThree` is rolled +7.5 deg (rising to the right), `SlashTwo/SlashPartThree` -3 deg (rising to the left):
  the carrier roll matches each swing's tilt. `SlashPartTwo` is the same pose turned 90 deg (its emitters fire along the cut).
- The main `Slash` flipbook is on its own attachment offset to the side and rotated, VelocityPerpendicular.

### Layer build of one slash (authored, 48 emitters, all EmitDelay 0 or unset = one frame; all LockedToPart)
- **Primary read**: `Slash` 4x4 one-shot flipbook, 1 particle, life 0.15 s, size 7.26, colour #ff4343 -> #671d1d,
  LightEmission **-5**, Brightness 2.75, ZOffset 1.
- **Directional streaks**: 5 `SpeedLine` flipbook emitters (life 0.115-0.2 s, size 5.6-13 shrinking, Squash 0.5 -> 2.1 stretch),
  three red, one #220a0a at transparency 0.935 and one #000000 at 0.74-1 (dark underlay for contrast on bright backgrounds).
- **Directional thrust**: 11 `Downward Impact` flipbooks on `SlashPartTwo` (speed 43-65, drag 3, life 0.2-0.55 s,
  ZOffset 1.5-2), bright red plus dark-red copies (#822525, #671d1d).
- **Hit accent**: `Star138` (life 0.05 s, size 0 -> 12 -> 0), `Glowing Spiked Impact` (life 0.07 s), 2 `Fast Circle` rings
  (life 0.235/0.35 s, size 3.3 -> 5.8), 5 `Impact524` + `Shockwave` (white -> black colour fade, LightEmission 1).
- **Breakup**: `Shards` x3, `ShardsFlipbook` (speed 40-80, squash 1 -> 2.3), `Spike`, 2 `Star138` (one dark #320e0e).
- **Secondary**: 7 `Specs` spark emitters (life 0.44-1.1 s, speed 5-50, drag 6, a little gravity (0,2.6,0) upward).
- **Smoke residue**: `Pixel Explosion Smoke`, `Pixel topleft Burst`, `pixel burst 3132` (life 0.6-0.85 s, drag 9.2,
  transparency 0.82-1 = very faint), plus dark-red copies with Brightness 10.
- Technique notes: (1) near-zero Speed (0.001) with VelocityParallel / VelocityPerpendicular is used purely to *aim* a single
  big sprite; (2) every bright layer has a darker twin; (3) LightEmission is pushed outside 0..1 (-5 .. 1) with Brightness
  0.5..11; (4) emit counts are tiny (1-8 per emitter, ~~~110 particles per slash~~ **77 particles per slash**, chara_study "What makes it read..." item 9); (5) lifetimes: accents 0.05-0.2 s,
  body 0.2-0.45 s, residue 0.6-1.1 s.
- Observed (reconstructed preview, `evidence/ref/CHARA-SLASH1/b1_*`): streak + spike burst + ring peak inside ~0.05-0.1 s,
  ~~pixel smoke and sparks carry to ~0.65 s~~ smoke, dots and squares carry to +0.58 s, last specks +0.713 s, clear at +0.783 s
  (r19_close, screen clock, t=0 at fire; inventory CHARA-SLASH1 `timing.observed`; chara_study "Cue times").

## Love (LOVE-SKILL, LOVE-RIG)

### Structure (authored)
- `Love/LoveSkill` (invisible 2.15 stud part) holds everything: 17 `DebrisNN` carrier parts x 12 emitters (204),
  `Attachment` (2 centre glows), `VFX2` (18), `VFX` (64), 4 loose emitters `15/16/18/19`. No beams, no trails, no scripts.
- The 17 debris carriers form a **ring of radius ~~8.5-10.1~~ 8.9-9.7 studs** around the pivot, 0.8-1.1 studs below it, ~~at irregular angles~~ at 45-degree steps
  (two of them, Debris65 and Debris90, overlap at the same spot) (love_study "Debris carriers").

### Authored timeline (EmitDelay / EmitDuration / lifetimes; plugin semantics confirmed)
| time | group | what fires |
|---|---|---|
| 0.0 s | ring, 204 emitters | **1.3 s enable windows** (EmitDuration 1.3): clouds x3 kinds, fog flipbook, lightning-spark sheet, debris flock, glints; life ~0.5-0.76 s, speed about -9.3 (travels *against* the emission face), accel (10, 24, -24.6) |
| 0.0 s | centre | `glow2`/`glwo1` 2 s windows (size ~35), heart flipbooks, `Star`, loose `15/16/18/19` |
| 0.1 s | `VFX2`, 15 emitters | 1.3 s windows: shockwaves x4, sparks x2, smoke, balls, impact, stars, rocks x2, lightning x2 |
| 1.3-1.4 s | | all windows close; last ring particles die by ~2.1 s |
| **1.7 s** | `VFX`, 64 emitters | **the hit**: 62 one-frame bursts (sum EmitCount 822) + 2 short windows (0.1, 0.15 s); flash, impact, crescents, shockwave, smoke flipbooks, rocks, 15 `s`, 7 `spec`, 7 `w`, 7 `a`, 6 `impat`... |
| 1.7-5.5 s | tail | longest lifetime 3.84 s -> authored end 5.54 s; 90 % of layers are done by 2.6 s |

- Shape of the timing: **1.4 s build-up -> ~0.3 s of thinning out -> one-frame hit -> 0.9 s main body -> 3 s tail.**
- Unresolved: `EmitType="attribute"` on 5 emitters, `TimeScale_Duration` on 23 (Start/End on 2). All authored values are neutral.

## VoidStorm vs Love (VOIDSTORM)
- VoidStorm is the **charge ring of Love turned into a persistent loop**: the same 17 carriers x 12 emitters + the 2 centre glows
  (206 emitters, every one has a name+texture twin in Love), all Enabled, plus 6 beams that Love does not have.
- What was changed on every emitter (authored, Love -> VoidStorm):
  - Lifetime x2.66 (0.70 -> 1.85 s) and FlipbookFramerate / 2.65 (1.65 -> 0.62): same animation, played slower.
  - Rate / 2.2-4 (e.g. 14.3 -> 5): particle population stays about the same (rate x life roughly constant).
  - Size x2.37; Speed unchanged; Acceleration (10, 24.1, -24.6) -> (0, 4.8, -11.6): slower, calmer swirl.
  - Brightness minus ~7.7 flat (32.7 -> 25, 12.7 -> 5, 128 -> 120); ZOffset minus 5 flat (8.9 -> 3.9).
  - Colour: hue moved from pink/magenta to violet/indigo and the first key from brown #31230f to black.
  - LightEmission untouched (dark cloud layers at -0.9/-0.8/-0.7/-0.25 next to additive layers at 1.11 and 2).
- Beams (authored): two textures alternating, width 21.5 -> 30.5, TextureLength 600, TextureSpeed 0.1/0.15,
  CurveSize +-3.58, 110-150 segments, LightEmission 1, not camera-facing.
- Lesson for the skill: a burst build-up becomes an idle loop by scaling life up, frame rate and rate down together,
  cutting acceleration and brightness, and adding slow wide beams for a base.

---

## Observed playback from the study batches (2026-12-04, screen-clock timing)

All of the following was filmed in Play mode from anchored client-side duplicates
(`ReplicatedStorage.VFXAudit.Refs`), fired by the capture harness with the confirmed plugin semantics.
Status for these keys is therefore "Reconstructed preview observed". Sheet names are under `evidence/ref/<KEY>/`.

### ModelChara combo (CHARA-COMBO; sheets s01, s04, s05, s06)

Setup: `Rig.AnimSaves.Chara Slashes` converted to Motor6D transforms (no publishing), SlashOne fired at the
reconstructed cue 0.467 s and SlashTwo at 1.033 s. Layer ladder sheets `s04_L1..L5` are 0.25x slow motion of the
clip window 0.38-0.6 s; their labels are effect time from the window start, so the cue sits at +0.087 s.

Observed (s04_L1, flipbook `Slash` alone): nothing until +0.10 s, then a black elongated blade smear with a red
inner core, about 10-12 studs long, for two samples (+0.100, +0.154), a small red zigzag remnant at +0.196, gone
by +0.24. At normal speed that is 3-4 video frames. The primary shape is a flat dark smear with a hot core, not
a bright arc: on the bright sky it is the black that carries the silhouette.

Observed (s04_L5, all 48 layers; cue at +0.087 s): ~~+0.125 s~~ +0.114 s a white-hot red starburst with speed streaks 20+ studs wide across
the whole frame; ~~+0.184~~ +0.175 a thick horizontal red band with the black smear inside it and shards flying; ~~+0.242~~ +0.233
streaks thinning, a thin white shock ring around the character; ~~+0.30 to +0.42~~ +0.30 to +0.409 one thin red horizontal line
lingers with grey pixel-block smoke and orange pixel-icon squares (the `Specs` layers); ~~+0.47 to +0.88~~ +0.47 to +0.815 red
sparkles and squares drift and fade (CHARA-COMBO `timing.observed`, chara_study L5 and "Cue times"). So: flash peak about 0.04 s after the cue,
main band ~~about 0.12 s~~ about 0.09 s after the cue (+0.175 minus the +0.087 cue; computed), linger
0.25 s, residue gone ~~about 0.8 s after the cue~~ at +0.815 s on the label = **0.73 s after the cue** (specks run to 0.94 s after the cue at normal speed, s05_L5: last specks +1.106, cue +0.167).

Inferred: the cue lands exactly where the sword crosses the front of the body (reconstructed from the FK scrub),
and the effect is authored as "one frame of whiteout, three frames of shape, long thin tail": the body animation
supplies anticipation and follow-through, the VFX supplies almost nothing before the cue.

~~Open point: the orange squares with a glyph look like deliberate pixel-art particles (the character is a
pixel-art game reference), not a failed texture, because a failed texture renders nothing. Not confirmed.~~
Resolved (chara_study "Open questions"): the orange squares are **the texture itself**: texture 115761594211230 (hero wall page 2) is an
orange square with a black glyph and a baked glow; the two `Specs` emitters that use it are white-tinted, so the colour is the texture's own.
Only the purpose is unconfirmed.

### Love (LOVE-SKILL; sheets s02b, s03, s07, r05)

Observed in context (s02b_impact_in_context_wide_1x, r05; screen clock): +0.0 s empty (first spark 0.05-0.08 s); +0.35 s a pink-magenta mass with
a white heart-shaped core is already 12-15 studs wide (love_study: 12-19 studs, heart readable from about 0.29 s); +0.68 to +1.35 it holds and breathes, with black rock
chips orbiting; full-width horizontal lens streaks are seen at 0.11-0.16 s (love_study Phases, LOVE-SKILL `timing.observed`) and again in r05_wide at about +0.26-0.40 s
(~~a full-width horizontal lens streak pulsing (+1.0, +1.35)~~ no streak is visible in r05_wide at +0.865 or +1.333; the lead-supplied corrections "+0.34 and +0.68 s" and
"four-point star at +1.35 s" are NOT stated in the study files and are not adopted here, see the report); ~~+1.69 s full-frame white flash
with pink radial streaks (authored impact delay 1.7 s)~~ at +1.687 s the charge has thinned to a pale small mass (love_study "Main impact alone and in context"): the whiteout with radial needle shafts
peaks at **1.79-1.83 s** (authored impact cue 1.7 s); ~~+2.05 s the flash is gone and a wide spray~~ pink spray 2.1-2.8 s (a wide spray of small
pink petals, black-rimmed pink shapes and black rocks, 40+ studs; love_study: 45-60 studs); ~~+2.4 to +3.5 s~~ dark purple smoke 2.7-3.7 s hangs
at the centre while petals fall; ~~clear by about +3.85 s~~ faint at 4.15 s, clear by about 4.2-4.6 s (r05_wide: faint at +4.162, gone by +4.630). Peak-brightness frame of the busiest pass: ~~+1.80 to
+1.83 s~~ 1.79-1.83 s (r05 wide / close / top; all views).

Observed in isolation (s03, s02b): the ring of 204 emitters alone is a modest magenta torus; the impact group
alone is ~~a 0.04 s flash, a peak at 0.14 s~~ white from +0.017 through +0.10 s after its cue (the isolated impact white at 0.05-0.10 s **is the peak**; s02b slow: white +0.051, still white +0.100) and dark smoke faint at +2.6, clear +2.8 after its cue (LOVE-SKILL `timing.observed`). Neither is the hero by itself; the
read comes from the charge mass in the centre and the contrast of the white flash against the dark residue.

### LightEmission x Brightness chart (BLEND; evidence/ref/BLEND/blend_*.jpg)

One soft round sprite (colour #ff4e22, texture 16879789169), columns LightEmission -5, -2, -1, 0, 0.5, 1, 2,
rows Brightness 0.3, 1, 5, 30, on four cards.
Observed:
- LightEmission < 0 darkens whatever is behind the sprite's soft edge: a black rim appears around a saturated
  core. The more negative, the wider and blacker the rim. At Brightness 0.3 the sprite is mostly a black blob with
  a dim red centre; at Brightness 30 it is an orange-yellow core with a red edge and a thin dark outline.
- LightEmission 0 is a plain alpha blend: flat colour, weak at low opacity.
- LightEmission 0.5 to 2 is additive: on the dark card it glows and blooms white at Brightness 30; on the light and
  sky cards it washes out to pale pink / white and loses its hue.
Consequence: on bright backgrounds, colour and contrast come from negative LightEmission layers (dark rim,
saturated core); additive layers only add the hot centre. This matches the references' use of LightEmission
-10..-1 "dark twins" under their bright layers.

### Fireball while moving (FIREBALL; sheets s11, s12, s13)

Observed: the core ball stays on the carrier at every speed. Wisps that are not LockedToPart are left behind and
make a swirling tail about one ball-length long at 100 studs/s; when the carrier stops, the tail closes up
into a symmetric spiky ball within about 0.4 s. Moving along +Y or -Z both give a tail, plus a faint wide
ribbon from the Trail (its attachments are 37.6 studs apart on X), visible as a pale column behind the ball.
No authored travel direction could be confirmed: the effect is a ball with world-space wisps, so any travel
direction perpendicular to X produces a similar tail. Full write-up: `references/studies/fireball_study.md`.
