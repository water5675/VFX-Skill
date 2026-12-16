# DemoAura: "Jadefire" (awakened spirit flame), BUILD 20

Module `examples/DemoAura.luau`, marker `DEMOAURA-B20`, key `DEMO-AURA` (+ `-SURGE`, `-BREAK`). Rebuilt from zero on
2026-12-05 after the client rejected the first aura ("Verdant Crown", BUILD 10: "looks HORRIBLE, nothing like the auras
in the studio place"; kept in `demos/rejected/`). The client saw the v4 line-up boards of this build and approved the
look ("the aura looks great"); concept, palette and composition are locked as filmed there.

All boards are in `captures/demos/DEMO-AURA/` (prefix `d3x`); the scorecard is `evaluation/scorecards/DEMO-AURA.md`.

## Use

An awakened form in a third-person combat game: earned in a fight, triggered on purpose, worn for up to 45 s while a
meter drains. Other players must see who is awakened from 30-60 studs in a group and roughly how much is left; the
wearer plays it from a camera about 10 studs behind the shoulder. No hit area.

## What it is

A living spirit flame made of light with the body inside it. White and pale mint cores, a jade / emerald body, deep
emerald only as grounding on the floor. Six tiers, all present in every steady frame.

| Tier | What you see |
|---|---|
| 1 skin | strands of light running up the lower third of every limb face (beams), steam above the limbs, wisps, glints, burning eyes, a jade rim (Highlight). The torso gets half the light and no steam, so shirt and face read |
| 2 volume | flame tongues: a low set in front of the legs, a tall set and single "licks" behind the body, a flickering flame outline, a white-hot core column behind the spine, a saturated cloud behind, wisps off the top |
| 3 floor | a see-through deep emerald disc of 3.5 studs, two fine rims, a turning swirl, ripples, a counter-turning seal, an outer arc ring, rim flames, an emerald light pool, and at a full meter flame spikes along the ground to 6 studs |
| 4 orbit | three crescents: half-circle ribbons of flowing light that sweep round the body at knee, chest and crown height, bright head first; two motes on trails; a slow pulse ring |
| 5 sparkle | embers rising from the disc, sparks that leap and fall back, thin fast lines, twinkles, pops, glitter shed by the crescents and motes |
| 6 light | one PointLight at the chest |

## What the references taught (study boards `d3x_study_R6.jpg`, `_GALACTIC`, `_KING`, `_SAIYAN`)

- R6-AURA: a weak skin layer (steam streak beams at the limb bottoms, an eye glint), a deep saturated cloud made with
  negative LightEmission and high Brightness, a crisp camera-facing sigil halo, a dark disc with an ornate rim and
  spikes to about 6 studs, a dense sparkle ring.
- GALACTIC-AURA: flames lying flat on every limb face (beams), orbiters, a turning swirl floor.
- KING-AURA: per-part smoke and flashes on the skin, a dozen flat ring flipbooks growing to 10-29 studs, specks.
- LQ-SAIYAN: one big 2x2 flame-outline sprite carries the silhouette, additive tongue sprites fill it, alpha puffs
  hug the body.

## Layers (steady loop, counts from the built template: 76 emitters, 62 beams, 2 trails, 1 light, 1 Highlight)

Texture labels are the catalogue's (`assets/reference_textures.json`); "from" names the reference layer whose recipe
and numbers the layer started from ("own" = no reference layer). T = quality tier (1 always, 2 medium up, 3 high only).

| Layer (count) | Tier / role | Class | Texture id | Catalogue label (place effect) | From | T | Rate, blend |
|---|---|---|---|---|---|---|---|
| SkinRim (1) | skin: rim and tint on the body | Highlight | - | - | own | 1 | fill 0.97, outline 0.25 |
| Vein (40) | skin: light up each limb face | Beam | 1246346065 | flowing strands (AQUA-AURA) | GALACTIC face flames | 2 | LE 0.45, Br 1.9 (torso 1.2) |
| Steam (16) | skin: steam above the limbs | Beam | 107728113301604 | steam streaks (R6-AURA) | R6 limb steam | 2 | LE 1, Br 1.0 |
| SkinWisp (11) | skin: wisps leaving limbs | Emitter | 135579750139927 | wisp 4x4 (KING-AURA) | KING per-part smoke | 3 | 7/s, LE 0.5 |
| SkinSpark (11) | skin: glints on limbs | Emitter | 89272816038619 | sparkle 4x4 (GALACTIC) | GALACTIC sparkle | 2 | 3/s, LE 1, Br 10 |
| EyeGlint (2), EyeFlame (2) | skin: burning eyes | Emitter | 73245886600206, 135579750139927 | glint (KING), wisp (KING) | R6 eye glint; own | 1, 2 | 9/s |
| Tongues (1) | volume: low flames in front of the legs | Emitter | 8133845150 | flame tongue, no alpha (LQ-SAIYAN) | SAIYAN tongues | 1 | 52/s, LE 1, Br 1.5 |
| TonguesBack (1) | volume: the tall mass behind the body | Emitter | 8133845150 | same | SAIYAN tongues | 1 | 56/s, Br 2.1 |
| TonguesHot (1) | volume: pale hot tongues behind | Emitter | 8133845150 | same | SAIYAN tongues | 1 | 26/s, Br 3.4 |
| Lick (1) | volume: single tall licks past the outline | Emitter | 8133845150 | same | SAIYAN tongues | 1 | 26/s, Br 2.6 |
| Outline (1), Flare (1) | volume: the flame's silhouette, and its pale flicker | Emitter | 116213970344441 | flame outline 2x2 (LQ-SAIYAN) | SAIYAN outline (size 4.9) | 1, 2 | 12/s LE 0.4; 4/s LE 1 |
| BodyPuff (1) | volume: saturated mass hugging the body | Emitter | 13013256540 | puff 4x4 (KING, SAIYAN) | SAIYAN puffs (LE -5, Br 60) | 1 | 34/s, LE -1.2, Br 8 |
| Crackle (1) | volume: jagged streaks | Emitter | 17006181290 | crackle 4x4 (SAIYAN, CARNAGE) | SAIYAN crackle | 2 | 24/s, Br 5 |
| Core (1) | volume: white-hot column behind the spine | Emitter | 100867778640864 | blob 4x4 (AQUA-PART) | own | 1 | 24/s, Br 6 |
| Cloud (1) | volume: saturated cloud behind | Emitter | 7216852031 | soft smoke (R6, ORB, CARNAGE) | R6 cloud (LE -4, Br 20) | 1 | 7/s, LE -1.5, Br 9 |
| Glow (1) | volume: soft glow behind | Emitter | 6673021984 | round glow (JOYBOY) | own | 2 | 1.6/s |
| TopWisps (1) | volume: wisps tearing off the top | Emitter | 135579750139927 | wisp 4x4 (KING) | KING wisps | 2 | 10/s |
| Shade (1) | floor: see-through deep emerald disc | Emitter | 7216852031 | soft smoke | R6 dark disc | 1 | 1.3/s, LE -2, Br 2.2 |
| Pool (1) | floor: emerald light pool | Emitter | 6673021984 | round glow | own | 1 | 1.4/s |
| Rim (1), RimFine (1) | floor: two fine rims | Emitter | 16877946118 | thin ring (LQ-FLAMECROWN) | FLAMECROWN ring | 1, 2 | 3/s, Br 1.3 / 1.2 |
| Seal (1) | floor: slow counter-turning seal | Emitter | 71046177668087 | seal (FLAMECROWN) | FLAMECROWN seal | 2 | 0.6/s, Br 7 |
| Outer (1) | floor: outer ring of sparkling arcs | Emitter | 133073163609304 | arc ring (FLAMECROWN) | FLAMECROWN | 2 | 1.2/s |
| Swirl (1) | floor: fast turning swirl | Emitter | 13367229656 | swirl (KING, ARZIE) | GALACTIC swirl floor | 1 | 6/s, Br 5 |
| Ripple (1) | floor: expanding ripples | Emitter | 16877839414 | ripple 4x4 (KING) | KING flat rings | 2 | 3/s, Br 8 |
| RimFlame (1) | floor: flames licking up from the rim | Emitter | 8133845150 | flame tongue | own | 2 | 60/s |
| Spikes (1) | floor: ground spikes to 6 studs (full meter only) | Emitter | 8133845150 | flame tongue | own (answers R6's spikes) | 2 | 44/s |
| Crescent (3) | orbit: ribbon of flowing light | Beam | 1246346065 | flowing strands | own | 1 | LE 1, Br 3.2 |
| CrescentCore (3) | orbit: the ribbon's white-hot line | Beam | none | - | own | 2 | Br 5 |
| CrescentHead (3) | orbit: glint at the ribbon's head | Emitter | 73245886600206 | glint (KING) | own | 1 | 14/s |
| RingClose (3) | orbit: a crescent's exit (manual emit) | Emitter | 16877946118 | thin ring | own | - | 1 per exit |
| MoteTrail (2), MoteGlint (2) | orbit: two motes on trails | Trail, Emitter | none, 73245886600206 | glint | GALACTIC orbiters | 2 | - |
| Pulse (1) | orbit: slow pulse ring behind the chest | Emitter | 16877946118 | thin ring | own | 3 | 0.77/s |
| Embers (1) | sparkle: embers rising from the disc | Emitter | 8030760338 | dot (R6-AURA) | R6 specks | 1 | 60/s, Br 18 |
| Leap (1) | sparkle: sparks that leap and fall back | Emitter | 106048361727685 | spindle (GALACTIC, AQUA-PART) | own | 1 | 30/s |
| Lines (1) | sparkle: thin fast lines | Emitter | 106048361727685 | spindle | GALACTIC lines | 2 | 16/s |
| Twinkle (1) | sparkle: stars round the body | Emitter | 89272816038619 | sparkle 4x4 | GALACTIC sparkle | 3 | 30/s |
| Pop (1) | sparkle: hard glints in the flame | Emitter | 73245886600206 | glint | KING flashes | 2 | 5/s |
| CrescentDust (3), MoteDust (2) | sparkle: glitter shed along the orbits | Emitter | 8030760338 | dot | own | 2 | 26/s, 34/s |
| Ash (1), Sputter (1) | last 3 s only: falling ash, sputtering core | Emitter | 8030760338, 73245886600206 | dot, glint | own | 1 | 18/s, 2.6/s |
| Glow light (1) | light | PointLight | - | - | own | 1 | range 10, peak 1.1 |

One-shots: IgniteCore, IgniteGlint, IgniteRing (start-up); CloseRim, CloseShade, CloseGlint, LastWisp (timed end);
`DEMO-AURA-SURGE` (SurgeColumn, SurgeLines, SurgeRipple, SurgeFlash, SurgeLight); `DEMO-AURA-BREAK` (SnuffSmoke,
Shards, DeadEmbers, RimGone, ShadeGone; no light).

Recipe origins over the 45 steady layer kinds: SAIYAN 8, GALACTIC 7, R6 5, KING 5, FLAMECROWN 4, own 16. The largest
share from one reference is 18 %. No texture was made by code or uploaded: every id is a catalogue texture of the
place. R6-AURA's ring textures (113974948433764, 16877853821) were used in the first complete version and removed.

## Reactions

| State | What changes | Board |
|---|---|---|
| Start-up | in layers: skin 0.00, core 0.18, flame 0.28, outline 0.40, floor 0.50-0.80, crescents 0.80 / 0.95 / 1.10 | `d3x_state_events.jpg` row 1 |
| Meter (`SetIntensity`) | crescent count 3 / 2 / 1 (the crown crescent and the ground spikes belong to a full meter), flame height and rate, motes leave at 1/3 | `d3x_state_meter30.jpg` |
| Last 3 s (`Ending`) | the flame gutters low with irregular dips, colour drains to grey, one crescent, ash falls | `d3x_state_meter30.jpg` row 4 |
| Surge (`Surge`) | white-hot column, flash, ripple, the crescents whip round for 0.35 s | `d3x_state_events.jpg` row 2 |
| Timed end (`Stop`) | crescents close into contracting circles, the flame sinks (0.42 s), the rim closes onto the feet with a glint | row 3 |
| Break (`Break`) | everything gone on that frame; a dark puff, dead embers and grey wisps fall, no glow | row 4 |
| Movement | the flame leans back against the motion; wisps, embers, sparks and dust trail in world space | `d3x_state_move.jpg` |
| Viewer "self" | flame 0.82, no cloud or glow behind, outline 0.6: the view ahead stays clear | `d3x_state_move.jpg` row 1 |
| Quality 1 / 2 / 3 | modelled steady particles 103 / 301 / 483 | `d3x_state_quality.jpg`, `d3x_state_events.jpg` row 5 |

## Boards

- Line-up (R6, GALACTIC, ours, KING, SAIYAN; front and three-quarter): `d3x_lineup_v4_10_light.jpg`,
  `d3x_lineup_v4_10_dark.jpg`, `d3x_lineup_v4_24_light.jpg`, `d3x_lineup_v4_24_dark.jpg` (first complete version:
  `d3x_lineup_v0_*`).
- Pair shots, final build: `d3x_rev4.jpg` (close 8 beside R6, wide 22 beside R6 and SAIYAN, bare frame),
  `d3x_rev4_metrics.jpg`, `d3x_final_metrics_SAIYAN.jpg`, `d3x_final_metrics_R6_wide.jpg`.
- Tier by tier: `d3x_tier1_skin_b.jpg`, `d3x_tier2_volume.jpg`, `d3x_tier3_floor.jpg`, `d3x_tier4_orbit.jpg`
  (the first orbit, replaced), `d3x_tier5_sparkle_b.jpg`.
- Revision rounds, same cameras: `d3x_rev0.jpg` to `d3x_rev4.jpg`; trial not kept: `d3x_v4_vs_trial.jpg`.

## Pair numbers (final build, batch d3xu, `tools/pair_metrics.py`)

| | ours | R6 (close 8) | ours | SAIYAN (wide 22) | R6 (wide 22) |
|---|---:|---:|---:|---:|---:|
| cover | 55 % | 48 % | 63 % | 48 % | 60 % |
| gain | +22.4 | +13.5 | +23.0 | +22.9 | +9.2 |
| darker | 6 % | 13 % | 5 % | 2 % | 19 % |
| white_hot | 5.5 % | 4.3 % | 4.5 % | 0.5 % | 2.0 % |
| motion | 4.66 | 2.72 | 2.61 | 5.50 | 1.96 |
| twinkle | 36.8 % | 22.1 % | 8.3 % | 23.2 % | 11.8 % |
| contrast | 2.52 | 2.46 | 2.60 | 2.57 | 4.05 |

Flags: STILL and NO SPARKLE against LQ-SAIYAN at 22 studs. Reason: Jadefire's flame is about 65 small additive
tongues alive at once whose sum holds a steady brightness with a moving edge; SAIYAN's is two or three big sprites
swapped whole, so every pixel of its silhouette changes on each swap, and its sparks are half-stud streaks. A trial
with 25 % shorter lives and 27 % higher rates, Flare 4 to 7 per second and Pop 5 to 9 changed neither number (motion
2.61 to 2.58, twinkle 8.3 % to 6.7 %, inside take-to-take noise) and nothing on film (`d3x_v4_vs_trial.jpg`), so it
was not kept. Closing the gap needs whole-silhouette brightness swings, which would change how the approved look
reads.

The wide-shot numbers printed during the tier block-in (files `d3x_tier*_metrics_<REF>.jpg`, `d3x_rev0`-`rev3`
`_metrics_SAIYAN / _KING`) used crop boxes that cut the reference in half and let its neighbours into ours; only
their close-pair halves (ours beside R6) are valid. The table above uses corrected boxes.

## Robustness and performance (final look, Studio play, same session)

| Check | Result |
|---|---|
| 8 starts 0.35 s apart, each soft-stopped at 0.6 s | 0 leaked instances, 0 emitters left enabled, memory 2741 to 2741 MB |
| Break x4 with restart, stop + restart in the wind-down, surge in the ending, double stop, break after stop | no error, live container empty, no Highlight left |
| Hard stop of four wearers | container empty after 4.5 s |
| Modelled particles (`Kit.liveCurve` steady / `Kit.estimate` peak) | q1 103 / 135, q2 301 / 386, q3 483 / 616; textures 12 / 20 / 20 |
| Frame time, 60 fps cap active, 22 studs | bare 16.8 ms (p95 18.4); four wearers q3 17.9-18.1 ms (p95 21.6-21.9) |
| Frame time, four wearers filling the screen at 7 studs | 17.3 ms (p95 21.1) against 16.8 (p95 18.3) bare |
| Frame time, first run of the session (cap not active) | one wearer q3 8.8 ms, four q3 11.1 ms, four q1 7.9 ms; the bare figure of that run (17.1 ms) was taken under the cap and is not comparable |

Not verified: a device other than this PC; more than four wearers (the documented limit is 31 Highlights per client;
Studio on this PC drew 254, `references/mesh-vfx.md` section 9; the aura works without its Highlight); a place with streaming and real avatars with layered clothing; sound.

## Stop and cleanup times (`Demo.LIFECYCLE = 2`, 1.1.0)

Measured 2026-12-05 in the clean place, runtime revision 162 (`lab:demos/CLEAN_PLACE_VERIFICATION.md` sections 12
and 13; film pairs `evidence/demos/DEMO-AURA/lp3_pair_stop_dark.jpg`, `lp3_pair_stop_place.jpg`). The look
is unchanged (fingerprints `1f928d4649fe88ee`, `a1ff20c9eeba9a5d`, `9da11b045d597f96`).

| After a soft `Stop()` | Time |
|---|---|
| Closing glint | 0.9 s (this is not the end, as an earlier text said) |
| Last visible wisp and glow, 4 film passes, threshold 14 of 255 | 1.65 to 1.84 s |
| Instances removed, quality 2 and 3 | **2.28 s** (3.70 s before the patch) |
| Instances removed, quality 1 | 2.08 s |
| Instances removed, `viewer = "self"` | 1.77 to 1.79 s |
| With `opts.speed` | divided by the speed (4.50 s at 0.5) |

**A leak check waits 2.4 s after a soft stop** (`testing/clean-place-and-performance.md` section 3). A hard stop
(`Stop(true)`) and `reset()` are back at the baseline within 0.1 s.

Cost of a start: one `Demo.start` takes 4.2 to 8.7 ms and makes 285 instances (267 cloned, 18 welds), the same at
quality 2 and 3. 5 starts in one frame gave one 45 ms frame, 8 gave one of 53 to 68 ms (2,280 clones). A game that
awakens many players on one cue spreads the starts over frames. A pre-warm is not offered: `start` fits the clone to
its wearer (skin cells, welds, tiers, head height).

## Where the references are still better

- LQ-SAIYAN: the flame flickers twice as hard (numbers above) and its sparks are bigger.
- R6-AURA: the halo sigil and the floor's star are more ornate drawn artwork; its floor has more contrast (4.05
  against 2.60 at 22 studs).
- KING-AURA: its floor spreads over 10 and more studs with many specks; ours stops at 6.
- GALACTIC-AURA: its face flames are more vivid on the skin than our veins, which were pulled back so the wearer's
  torso and face read.
- Own weaknesses: four wearers standing together merge into one wall of flame that hides bodies behind them
  (`d3x_state_group.jpg`); the crescents are thin at 24 studs and gone at 60; on a bright sky the additive flame
  drifts from emerald toward aqua (it is true emerald on dark, `d3x_lineup_v4_10_dark.jpg`); half and a quarter
  meter differ only by one crescent at 30 studs.
