# ModelChara: the slash reference, taken apart

Keys: CHARA-RIG, CHARA-SLASH1, CHARA-SLASH2, CHARA-COMBO. Full data: `inventory/CHARA-*.json`, `effects/CHARA-*.md`,
`layers/CHARA-SLASH1.md`, `layers/CHARA-SLASH2.md`, `studies/chara_study.md`.
Evidence paths (`evidence/...`) are relative to the package root. Tags: **A** authored (instance data, forward kinematics),
**O** observed on a capture sheet, **I** inferred. All playback is a reconstructed preview (anchored duplicate, cues fired by
the harness): nothing in the reference place plays the clip or fires the slashes (A, CHARA-COMBO).

## 1. What is in the model (A)

| Part | Content |
|---|---|
| `Rig` (CHARA-RIG) | R6 rig, all parts unanchored. Sword MeshPart `SwordHandleChara/default`, 2.934 x 0.639 x 0.101 studs, Material Neon, on a Motor6D from the Right Arm. No trail on the sword. |
| `Rig.AnimSaves.Chara Slashes` | KeyframeSequence, 80 keyframes over 0-1.35 s, Loop true, Priority Action, every pose Linear (a baked curve), no markers, no events |
| `SlashOne`, `SlashTwo` (CHARA-SLASH1/2) | 48 ParticleEmitters each, 96 in total, all `Enabled = false`, no beams, trails, meshes, lights, sounds or scripts. 77 particles per hit (sum of EmitCount) |
| Cue attributes | 34 emitters `EmitDelay = 0`, 14 without the attribute; every emitter is a burst (no `EmitDuration > 0`) |

Carriers of one hit (A, `layers/CHARA-SLASH1.md`):

| Carrier | Holds | Placement |
|---|---|---|
| `Attachment` (direct child of the hit root) | `Slash`, the main flipbook | local (-4.39, 0.01, -1.15); maps to 4.40 forward, 0.85 right, 0.30 up of the HumanoidRootPart; its +Y points down |
| `SlashPartThree` (6 x 1 x 1, invisible) + `Attachment`, `Attachment2` | 36 layers: speed lines, rings, flashes, shards, specs, smoke | centre (+0.44, -0.02, -4.76) from the root, roll +7.5 deg (SlashTwo: (+0.54, -0.07, -4.76), roll -3.0 deg) |
| `SlashPartTwo` (1 x 12 x 1) + `Attachment` | 11 `Downward Impact` layers | the same line turned 90 deg so its Top face points along the cut (+X) |

## 2. The body motion that the effect is timed against (A, FK of the clip)

Tip speed per 1/60 s, from `analysis/chara_sword_path.json` (summarised in `studies/chara_study.md`):

| Phase | Swing 1 | Swing 2 |
|---|---|---|
| Anticipation | 0.083-0.45 s: lift over the left shoulder (28-37 studs/s), slow carry (10-36), drop (60-94) | 0.70-1.017 s: lift over the right shoulder, wind (44-152) |
| Turn frame | 0.45 s: 35 studs/s (tip reverses) | 1.0 s area: 92 studs/s |
| Contact | 0.45-0.483 s: 178, 219 studs/s | 1.017-1.067 s: 151, 201, 178 studs/s |
| Brake | 0.483-0.533 s: 113 -> 45 -> 14 | 1.067-1.10 s: 77 -> 5 |
| Hold | 0.533-0.70 s (dead stop 0.65-0.683) | 1.10-1.35 s (< 4 studs/s) |
| Torso yaw | -36 -> +87 deg | +88 -> -132 deg |

O: `evidence/ref/CHARA-COMBO/s06_body_only_side_slow_0_25x.jpg` shows cock, fast cross, hold; `s06_pose_t_0_483_top.jpg`
is the release pose (arm straight out, arm and blade in one line, torso turned with it); `s06_pose_t_1_067_top.jpg` the
mirrored release of swing 2.

The ratio that sells the hit (I): about 0.35 s of anticipation against 2-3 contact frames above 150 studs/s, a 2-frame
brake, and a 0.17-0.25 s hold in which the residue plays.

## 3. Cue times: authored, reconstructed, observed

| | Hit 1 | Hit 2 | Source |
|---|---|---|---|
| Authored | all 48 layers on one frame (EmitDelay 0 or absent) | same | layer tables |
| Reconstructed cue (clip time) | 0.467 s | 1.033 s | first frame of peak tip speed; there are no markers |
| First visible frame | +0.010 after the cue (r19); clip +0.474 | +0.017 (r19); clip +1.050 | screen clock / recorder |
| Brightest frame | +0.08 at 1x, +0.043 in 0.25x | +0.048, +0.045 | r19 peak sheets |
| Last residue | +0.713 (r19); 0.73-0.94 s after the cue (s04_L5, s05_L5) | +0.85 to +0.92 (r19) | screen clock |

Gap between hits: 0.567 s; hit-1 residue is still in the air when hit 2 fires (O, `evidence/ref/CHARA-COMBO/s01_wide_1x.jpg`).
Tip crossing: swing 1 at z -3.3 (0.467 s), swing 2 at z -4.6 (1.033 s); the effects sit at the blade's reach within about
1 stud (A/I).

## 4. Construction, layer by layer

Replayed alone and then with groups added, 0.25x, SlashOne only (O, s04 ladder, `evidence/ref/CHARA-COMBO/s04_*`):

| Step | Layers (A) | What it adds (O) | Sheet |
|---|---|---|---|
| L1 silhouette | `Slash`: 4x4 OneShot crescent flipbook (texture 71632384972173), 1 particle, size 7.26 constant, life 0.15 s, LightEmission -5, Brightness 2.75, ZOffset 1, VelocityPerpendicular at speed 0.0013, Rotation -100 (SlashTwo 60), colour #ff4343 -> #d73e3e@0.78 -> #671d1d | +0.100 a black wedge, +0.155 a long black smear with a red core, +0.196 a small red stepped remnant, gone at +0.243. On sky the black carries the shape | `s04_L1_flipbook_only_slow_0_25x.jpg` |
| L2 direction | 5 `SpeedLine`: streak flipbook 93738574134166, size 5.6-13 shrinking to 2.1-4.95, life 0.115-0.2 s, Squash 0.475 -> 2.11 (7 keys), VelocityParallel, LE -0.5 to -2, Br 6-10; one #000000 (LE -2, ZOffset 1.6) and one #220a0a twin | +0.100 a red glow cloud, +0.192 a horizontal streak across the whole frame, faint by +0.287 | `s04_L2_speedlines_slow_0_25x.jpg` |
| L3 mass and tearing | 11 `Downward Impact` on SlashPartTwo: flame-spike breakup flipbook 13997926164, speed 43-65 studs/s, drag 3, life 0.2-0.55 s, LE -0.5 / -1.75, Br 5-6, ZOffset 1.5-2, dark copies #822525 / #671d1d | +0.150 a solid red band filling the frame, +0.201-0.279 the band rips into dark-red flakes, last flakes +0.334 | `s04_L3_thrust_slow_0_25x.jpg` |
| L4 brightest value | `Star138` 0 -> 12.1 -> 0 studs in 0.05 s; `Glowing Spiked Impact` 2x2, life 0.07 s, LE -1.5, Br 6; 2 `Fast Circle` rings 3.0 -> 5.8; 5 `Impact524` + `Shockwave` white -> black, LE 1 | +0.105 a white-hot core with rays, +0.146 vertical spikes, +0.196 a white ring framing the body, +0.237-0.421 two four-point glints riding the thin line | `s04_L4_accents_slow_0_25x.jpg` |
| L5 residue | 3 `Shards`, `ShardsFlipbook` (speed 40-80), `Spike`, 7 `Specs` (life 0.44-1.1 s, drag 6), 6 pixel smoke (drag 1.5-9.2) | vertical shard spray at +0.175, grey pixel smoke, red dots, orange squares; the effect lasts to +0.815 instead of +0.42 | `s04_L5_all_layers_slow_0_25x.jpg` |

At 1x the same ladder: `evidence/ref/CHARA-COMBO/s05_L1_flipbook_only_1x.jpg`, `s05_L3_flipbook_speedlines_thrust_1x.jpg`,
`s05_L5_all_layers_1x.jpg`.

Role split (I, from the ladder): the flipbook draws the silhouette but is only 0.15 s long and mostly black; the speed lines
give direction and length; the thrust gives mass; the accents give the white value; the residue gives duration. Remove any
one and a different property of the read is lost, not the whole slash.

## 5. Geometry of the cut (A, with the views that confirm it)

- One cut line for every directional layer: SpeedLines emit from SlashPartThree's Left face with VelocityParallel, so the
  streaks lie along the part's X axis; SlashPartTwo is the same line turned 90 deg, so its thrust travels along the cut
  (about 12 studs: 65 studs/s, drag 3, 0.27 s life, computed).
- The crescent is laid flat: the `Slash` attachment's +Y points down and VelocityPerpendicular at near-zero speed lays the
  sprite in the cut plane (tilt 8.5 deg in SlashOne, 2 deg in SlashTwo). From above it is a flat crescent seen face-on
  (`evidence/ref/CHARA-COMBO/s01_top_1x.jpg`); from the front it is one long stroke (`s01_front_1x.jpg`); from the side the
  band collapses to a round burst in front of the body (`s01_side_1x.jpg`).
- The cut is a straight line, not the blade's arc, placed at the blade's reach 4.4-4.8 studs in front of the root, so the
  body stays clear (I, r19).
- SlashTwo mirrors SlashOne with three changes only (A): flipbook Rotation 60 instead of -100, attachment 3.70 forward /
  1.24 right, carrier roll -3.0 instead of +7.5 deg. Its thrust still sprays toward +X although swing 2 travels toward -X
  (O, `s01_wide_1x.jpg`); intent not confirmed.

## 6. How values change over the life (A, `layers/CHARA-SLASH1.md`)

Nothing is linear. Recurring curve shapes:

| Curve | Example | Effect |
|---|---|---|
| Opaque, then a late fast cut | SpeedLine transparency 0 until 0.797 of life, then 1; Downward Impact 0 until 0.702; Shards 0 until 0.658; Specs 0 until 0.902 | the shape stays solid while it moves and vanishes in the last 10-30 % of its life: no mushy fade |
| Ease-out growth | Impact524 ring 0.69 -> 3.37 (t 0.2) -> 5.21 (0.4) -> 7.99 (1.0); Fast Circle 3.34 -> 4.42 (0.22) -> 5.82 | fast expansion that settles; reads as a shock |
| Pop | Star138 flash 0 -> 12.1 (t 0.5) -> 12.1 (0.85) -> 0 in 0.05 s | one bright frame |
| Shrink while stretching | SpeedLine size 9.06 -> 3.45 while Squash 0.475 -> 2.11 | the streak gets thinner and longer: speed |
| Grow while stretching | Downward Impact size 2.98 -> 5.67, Squash 0.75 -> 1.68 | the tear widens and lengthens |
| Twinkle | Specs size 0 -> 0.87 (0.36) -> 0 (0.60) -> 1.22 (0.70) -> 0 (15 keys) | a speck that blinks off and on |
| Value drop over life | colour #ff4949 -> #d73e3e@0.78 -> #671d1d@1 on most red layers; rings #ffffff -> #000000 | each particle darkens as it dies, so the tail is darker than the hit |

Brightness is constant per layer (no layer animates Brightness); the hierarchy comes from per-layer values: Slash 2.75,
SpeedLine 6-10, Downward Impact 5-6, Spike 11, Impact524 0.5-3. Rotation is mostly fixed per layer (90 or -90 to align the
texture with the velocity); only smoke, specs and rings are randomised (-180..180 or -500..500).

## 7. Why it reads as a professional slash (O unless marked)

1. Nothing before contact; the effect is visible within one frame of the fastest blade frame
   (`evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg`). The body does the anticipation.
2. Black body inside red: `Slash` at LE -5 and a #000000 speed line (`s04_L1_flipbook_only_slow_0_25x.jpg`,
   `evidence/ref/CHARA-SLASH2/b19_close.jpg`, where the LE -5 crescent is fully black on the grey floor).
3. Length from stretch: Squash 2.11 makes frame-wide streaks (`s04_L2_speedlines_slow_0_25x.jpg` +0.192).
4. Breakup: the thrust tears into dark-red flakes (`s04_L3_thrust_slow_0_25x.jpg`).
5. One white frame: 0.05-0.07 s flashes and a white ring (`s04_L4_accents_slow_0_25x.jpg`).
6. Glints hold the cut line after the band dies (`s04_L4_accents_slow_0_25x.jpg` +0.33-0.42).
7. Residue hangs: drag 6-9.2, slight upward acceleration (Specs Accel (0, 2.6, 0)) (`s04_L5_all_layers_slow_0_25x.jpg`).
8. Seven value steps (A): black, near-black #120505-#3f1212, dark red #671d1d / #822525, mid #d73e3e, bright
   #ff4343-#ff5a4e, additive pink-white core, white ring.
9. It holds on dark, grey and light backdrops because the negative-LE pieces stay red when the additive rays wash to pale
   pink (`evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x_light.jpg`, `s05_L5_all_layers_1x_dark.jpg`).

## 8. Silhouette, dissipation, power

- Silhouette: a long flat horizontal cut about 12 studs wide (approximate, measured against the 2-stud torso in
  `evidence/ref/CHARA-SLASH1/b1_front_peak.jpg`), centre 4.4-4.8 studs in front of the root, streaks to about 12 studs out.
- Dissipation order comes from lifetimes, not delays: flash 0.05-0.07 s, body 0.15-0.2 s, thin line to about 0.3 s,
  residue 0.44-1.1 s. Observed (r19): thin line by +0.21, residue to +0.58, last speck +0.713, clear +0.783.
- Power (I): speed contrast in the body (section 2), a whole-body yaw of 120-220 deg per swing, a frame-filling band for
  0.1 s, and a hold that lets the residue be seen. The VFX adds no camera work: there is no shake, flash or hit-stop in the
  reference (nothing scripted at all). Our runtime offers them (`Kit.shake`, `Kit.flash`, `Kit.hitStop`): see
  `scripting-and-runtime.md`; their use on a slash is our choice, not reference evidence.

## 9. Flipbook versus meshes, trails and other constructions

- The reference draws the slash with particles only: one flipbook sprite laid in the cut plane plus stretched streaks. No
  crescent mesh, no weapon trail, no beam (A).
- What the flipbook gives (O/I): a hand-drawn shape with its own internal motion in 16 frames over 0.15 s, free
  orientation (VelocityPerpendicular), and the LE -5 dark body at no extra cost. What it lacks: its last frames show stepped
  pixel edges (`s04_L1_flipbook_only_slow_0_25x.jpg` +0.196), and the shape varies between passes (b1 vs r19 peaks differ,
  cause not confirmed).
- A mesh crescent (our `crescent_flat` / `crescent_wedge` / `crescent_wide`, see `mesh-vfx.md`) gives a resolution-
  independent edge, a sweep by UV scroll, and real 3D thickness from the side. A weapon Trail follows the true blade arc
  (see `beams-and-trails.md`). No controlled comparison of these against the reference flipbook was filmed: which reads
  better at combat speed is **not established**. Settle it with a side-by-side capture (same rig, same cue, wide + close +
  0.25x slow) of flipbook-only, mesh-only and mesh + flipbook.

## 10. What a new slash must reproduce (in principle, not in appearance)

| Principle | Measurable target (from the reference) |
|---|---|
| Lands on the fastest frame | first visible frame <= 1 frame (0.017 s) after the cue; cue = first frame of peak tip speed, or a marker placed there |
| Body does the anticipation | >= 0.3 s anticipation, 2-3 contact frames above 150 studs/s, 0.15-0.25 s hold |
| One cut line | every directional layer (streaks, thrust, crescent) shares one carrier axis placed at blade reach |
| Dark body inside the colour | a LE -2..-5 or #000000 layer the same size as the main shape |
| Value range | 6-7 steps from black to white; white only for 0.05-0.1 s (2-3 frames at 30 fps) |
| Length from stretch | Squash growing to about 2 on VelocityParallel streaks; streaks reaching about as far as the band is long |
| Breakup and residue | a tearing layer (0.2-0.55 s) and residue with drag 3-9 lasting 0.7-0.95 s |
| Lifetime banding | flash < 0.1 s, body 0.15-0.25 s, line to 0.3 s, residue to 0.7-1.1 s |
| Budget | <= 48 layers and <= 77 particles per hit |
| Backdrops | reads on dark, grey and light (check all three) |

Variations, each from evidence:
- **Direction**: rotate the carrier (roll) and the flipbook `Rotation`, keep the layers (SlashTwo, section 5). Also turn the
  thrust carrier so the spray follows the swing (the reference does not; a known weak point).
- **Multi-hit**: reuse one build per hit; 0.567 s between hits lets hit-1 residue overlap hit 2 (CHARA-COMBO).
- **Elemental style**: change texture families and palette with the value structure kept; hue rotation rules from the
  arzie recolour are in `cross-reference-studies.md`.
- **Combat speed**: tie cues to the animation clock (`Kit.syncToTrack`), so a faster clip moves the cue with it; scale
  lifetimes only for slow variants (`Kit.retime`), see `scripting-and-runtime.md`. The reference has no speed variants:
  the right lifetime scaling for a faster swing is **not established** (test: film 1x / 1.25x / 1.5x clip speed with
  fixed vs retimed lifetimes and compare the residue overlap).
- **Weapon type**: place the carrier at the weapon's reach at the contact frame (`VFXAnim.partCFrameAt` gives the tip
  position at a clip time). Reach for other weapon types was not measured in the references.

## 11. Weak points and open questions

- Orange glyph squares (texture 115761594211230: orange square, black glyph, baked glow; `Specs` LE 0 Br 3) are off-palette
  and last longest (O, `s04_L5_all_layers_slow_0_25x.jpg` +0.35-0.76). Purpose not confirmed.
- Thrust direction ignores swing 2 (A/O). Real cue times unknown (no markers, no driver). `Loop = true` on a clip that ends
  in a held pose (A).
- `evidence/ref/CHARA-SLASH2/b1_close_slow.jpg` is truncated at +0.182 s: use `evidence/ref/CHARA-SLASH2/b19_close_slow.jpg`.
- `_vfxEditorScale = 1.8` on the pixel-burst layers: an editor attribute, runtime meaning unresolved (see
  `scripting-and-runtime.md`).

Related: `love-analysis.md` (multi-phase burst), `particle-systems.md` (property recipes), `animation-and-timing.md`,
`artistic-direction.md`, `../categories/slashes.md`.
