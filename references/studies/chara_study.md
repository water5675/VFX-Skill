# ModelChara two-hit slash: priority study

Keys: CHARA-RIG, CHARA-SLASH1, CHARA-SLASH2, CHARA-COMBO. All playback is a reconstructed preview (anchored duplicate, harness burst). Authored = instance data / FK; observed = sheets; inferred = mine.

## Weapon motion
Authored (FK of `Chara Slashes`, tip speed per 1/60 s, `lab:analysis/chara_sword_path.json`):

| | anticipation | contact | brake | hold |
|---|---|---|---|---|
| swing 1 | 0.083-0.45 s: lift over left shoulder (28-37 studs/s), slow carry 10-36, drop 60-94 | 0.45-0.483 s: 178, 219 studs/s | 0.483-0.533: 113 -> 45 -> 14 | 0.533-0.70 (dead stop 0.65-0.683) |
| swing 2 | 0.70-1.017 s: lift over right shoulder, wind 44-152 | 1.017-1.067: 151, 201, 178 | 1.067-1.10: 77 -> 5 | 1.10-1.35 (< 4 studs/s) |

One slow frame precedes each contact (35 studs/s at 0.45 s, 92 at 1.017 s) where the tip turns. Torso yaw: -36 -> +87 deg (swing 1), +88 -> -132 deg (swing 2).
Observed (s06 poses, first and last cells identical): 0.417-0.450 blade tucked near the body; 0.483-0.500 the release pose, arm straight out to one side, arm and blade in one line, torso turned with it; 1.000-1.017 blade low beside the body; 1.067 arm extended to the opposite side, blade pointing out. s06_body_only_side shows the cocked poses (+0.096..+0.288, +0.755..+0.846) and the held end pose from +1.122.

## Flipbook alone, then layers added (s04, 0.25x, clip window 0.38-0.60 s, SlashOne only, cue at label +0.087)
- **L1 `Slash`** (4x4 OneShot crescent 71632384972173, 1 particle, size 7.26, life 0.15, LightEmission -5, Brightness 2.75, ZOffset 1, VelocityPerpendicular at speed 0.0013, colour #ff4343 -> #671d1d). Silhouette only: +0.100 a black wedge, +0.155 a long black smear with a red core, +0.196 a small red stepped remnant, gone at +0.243. Darkness first: on the sky the black carries the shape.
- **L2 + 5 `SpeedLine`** (streak flipbook 93738574134166, size 5.6-13, life 0.115-0.2, Squash 0.475 -> 2.11, VelocityParallel, LE -0.5..-2, Br 6-10; one #000000 at LE -2 / ZOffset 1.6, one #220a0a). Adds direction and length: +0.100 a red glow cloud, +0.192 a horizontal streak across the whole frame, faint by +0.287.
- **L3 + 11 `Downward Impact`** (flame-spike breakup flipbook 13997926164 on SlashPartTwo, speed 43-65, drag 3, life 0.2-0.55, LE -0.5/-1.75, Br 5-6, ZOffset 1.5-2, dark copies #822525/#671d1d). Adds mass and tearing: +0.150 a solid red band filling the frame, +0.201-0.279 a ragged band breaking into dark-red flakes, last flakes +0.334.
- **L4 + accents** (`Star138` 12.1 studs for 0.05 s; `Glowing Spiked Impact` 2x2, 0.07 s, LE -1.5, Br 6; 2 `Fast Circle` 3.0 -> 5.8; 5 `Impact524` + `Shockwave` white -> black, LE 1). Adds the brightest value: +0.105 a white-hot core with rays, +0.146 vertical spikes, +0.196 a white ring framing the body, +0.237-0.421 two four-point glints riding the thin line.
- **L5 all 48** (+ Shards, ShardsFlipbook speed 40-80, Spike, 7 Specs life 0.44-1.1 drag 6, 6 pixel smoke drag 1.5-9.2). Adds residue: vertical shard spray at +0.175, grey pixel smoke, red dots, orange squares; the effect now lasts to +0.815 instead of +0.42.

## Carrier transforms (authored, relative to the HumanoidRootPart, x right, -z forward)
- SlashPartThree (6x1x1, invisible): centre (+0.44, -0.02, -4.76) in SlashOne, (+0.54, -0.07, -4.76) in SlashTwo; roll +7.5 deg (rising right) and -3.0 deg (rising left), matching each swing's tilt. Its emitters emit from the Left face with VelocityParallel, so streaks lie along the part's X axis.
- SlashPartTwo (1x12x1): the same line turned 90 deg, so its Top face points along the cut (+X); the thrust travels along the cut, about 12 studs (65 studs/s, drag 3, 0.27 s life, computed).
- `Slash` attachment: the SlashOne root part sits at the rig, and the attachment's local offset (-4.39, 0.01, -1.15) maps to 4.40 forward, 0.85 right, 0.30 up (SlashTwo: 3.70 forward, 1.24 right). Its +Y points down, so VelocityPerpendicular lays the crescent nearly flat (tilt 8.5 deg / 2 deg); rotation -100 vs 60 mirrors it.
- Tip crossing: swing 1 at z -3.3 (0.467 s), swing 2 at z -4.6 (1.033 s). The effects sit at the blade's reach, within about 1 stud.
Why it works (inferred): every directional layer shares one cut line, so the hit reads as one stroke from the front (s01_front_1x) and as a flat crescent from above (s01_top_1x); at the reach it keeps the body clear (r19). It is a straight line, not the blade's arc, and SlashTwo still sprays toward +X (s01_wide_1x).

## Cue times
| kind | hit 1 | hit 2 | source |
|---|---|---|---|
| authored | EmitDelay 0 on all 48 layers (one frame) | same | layer tables |
| reconstructed | 0.467 s | 1.033 s | first frame of peak tip speed; no markers |
| observed first frame | +0.010 (r19, t=0 at fire); +0.474 clip (s01 slow) | +0.017 (r19); +1.050 clip | screen / recorder clock |
| observed peak | +0.08 (1x), +0.043 (0.25x) | +0.048, +0.045 | r19 peak sheets |
| observed last residue | +0.713 (r19); +0.815 label = 0.73 after cue (s04_L5); 0.94 after cue (s05_L5) | +0.85..+0.92 (r19) | screen clock |

## What makes it read as a professional slash
1. Nothing before contact; visible within one frame of the fastest blade frame (s01_wide_slow).
2. Black body inside red: `Slash` at LE -5, #000000 streak (s04_L1, b19_close).
3. Length from stretch: SpeedLine Squash 2.11 makes frame-wide streaks (s04_L2 +0.192).
4. Breakup: Downward Impact tears into dark-red flakes (s04_L3).
5. One white frame: 0.05-0.07 s flashes and a white ring (s04_L4).
6. Glints hold the cut line after the band dies (s04_L4 +0.33-0.42).
7. Residue hangs: drag 6-9.2, slight upward acceleration (s04_L5).
8. Value twins: #ff4949, #d73e3e, #671d1d/#822525, #120505, black.
9. 77 particles per hit.

## What an original slash must match or beat
- Visible <= 1 frame (0.017 s) after the cue; flash 2-3 frames at 30 fps.
- Band about 12 studs long (b1_front_peak, approximate) with streaks to about 12 studs out; body readable 0.15-0.2 s; thin line to about 0.3 s; residue to 0.7-0.95 s.
- 7 value steps: black, near-black, dark red, mid red, bright red, additive pink-white core, white ring.
- Reads on dark, grey and light backdrops (s05): keep negative-LE layers so the light backdrop does not wash it out.
- Body: >= 0.3 s anticipation, 2-3 contact frames above 150 studs/s, 0.15-0.25 s hold.
- <= 77 particles, <= 48 layers per hit.

## Open questions
- Orange squares: texture 115761594211230 (hero wall page 2) is an orange square with a black glyph and a baked glow; its two `Specs` emitters are white-tinted (LE 0, Br 3, counts 1 + 3, upward acceleration 2.6, size pops, vanishes, pops again). The colour is the texture's own; purpose not confirmed.
- SlashTwo's thrust goes +X while swing 2 goes -X: intent not confirmed.
- Real cue times and looping (Loop=true) unknown.
- b1 and r19 peak shapes differ (crossing rays vs soft smear); cause not confirmed.
- CHARA-SLASH2 b1_close_slow is truncated at +0.182 s.
