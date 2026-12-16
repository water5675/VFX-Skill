# Water

**Start from (1.2.0):** `../craft/recipes/orb.md` (tide, waterline, slosh) and `../craft/recipes/aura.md` (strands); no demo is water. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "water aura / the body turns to water", "bubbles rising around a character", "splash on landing or hit", "water ripple on the floor", "aquatic buff", "rain of droplets", "underwater feel around a player".

Not this file: ice and frost (`ice.md`), a whirlpool or water tornado's rotation (`vortexes.md`), weather over a whole zone (`environmental.md`).

## What the player must read
- **Gameplay need:** water is mostly a state (buff, element affinity, submerged) or a soft impact (splash). It must read as liquid: flowing, refracting, falling under gravity, and clearly not fire, ice or smoke.
- **Camera distance:** body water at 7-16 studs (AQUA b14/b15 close 7, wide 16-22); splashes at 12-30 studs (proposal; WATERBUBBLETRIO close 12).
- **The one thing:** moving caustic light on a surface (lines that flow) plus round bubbles with bright thin rims. Splashes add crown shapes that fall back down.

## Reference evidence
| Key | What it shows for water | Evidence |
|---|---|---|
| AQUA-AURA | body skin from 80 flat beams on each face (caustic textures scrolling 0.5 and 1), 40 edge beams 0.05 wide FaceCamera = bright box edges; haze Br 0.25 at rate 40 behind (ZOffset -1); floor pool and rolling rings (VelocityPerpendicular); no dark layer | `evidence/ref/AQUA-AURA/b14_close_steady.jpg`, `b14_wide_steady.jpg`, `b14_wide_shutdown.jpg` |
| AQUA-PART | separate 5x5x5 invisible Box volume around the rig: specs and bubbles rate 40, life 2, accel up 2-3; bubble pop = size curve 0.37 -> 1.12 -> 0.31 between t 0.486 and 0.512; streaks rise from the bottom face, speed 10, accel 15, drag 5; haze Br 0.02-0.5; SpotLight #1198ff Br 5 range 10 | `evidence/ref/AQUA-PART/b15_close_steady.jpg`, `b15_wide_shutdown.jpg` |
| LQ-WATERBUBBLETRIO | feet splash from the same colour ramp at three sizes (to 15.9 / 13.3 / 8.9 studs); bubbles shot at 110-189 studs/s with accel (0,400,0) and drag 35; 30 fps wave flipbook spun to 1000 deg/s; failure: warm cream light pool clashes, frame crowded | `evidence/ref/LQ-WATERBUBBLETRIO/b29_close_steady.jpg` (neighbours in frame) |
| LQ-FROZENBLOOM, LQ-ROMANTICBLOOM | the same floor-ripple kit (ring flipbook at two sizes + "water wave" 4x4 at 30 fps, 3 per s) used for ice and for petals: the ripple is element-neutral, colour makes the element | `evidence/ref/LQ-FROZENBLOOM/b35_close_steady.jpg`, `evidence/ref/LQ-ROMANTICBLOOM/b28_close_steady.jpg` |
| LOVE-SKILL | splatter technique: one 8-9 stud sprite whose texture is a cluster of specks reads as many drops; LE -5 rims, gravity -33, speed 20-62 | `evidence/ref/LOVE-SKILL/s07_impact_band_0_3-1_0s.jpg` |

No reference shows a splash impact, rain, or a water projectile. Full numbers: `../references/layers/AQUA-AURA.md`, `../references/layers/AQUA-PART.md`, `../references/effects/LQ-WATERBUBBLETRIO.md`, `../references/studies/auras_cross_study.md`.

## Construction principles
1. **Flow is texture scroll, not particles.** AQUA-AURA skins the body with flat beams across every face, scrolling at 0.5 and 1 (two speeds = parallax); zero particle cost and the exact silhouette. On meshes the same idea is a `Kit.surface` strip turned with `Spin` (a ring with a strip surface and `Spin` is filmed in `evidence/tests/TEMPLATES/`; a surface cannot scroll). A flat picture drifting over a flat mesh is a `Kit.decal` with `Scroll` (KitSelfTest "mesh decal scrolls" tests the mechanism).
2. **Caustic edges.** 0.05-stud FaceCamera beams on box edges = a bright rim / wireframe (AQUA); our `caustic_strip` is the matching texture.
3. **Haze is many dim particles.** Brightness 0.001-0.5 at rate 40, life 2 (AQUA haze Br 0.25; AQUA-PART haze Br 0.02): it lifts the value without blowing out. Put it behind (ZOffset -1 to -3).
4. **Bubbles: thin bright rim, clear centre, a pop.** Size curve spike 0.37 -> 1.12 -> 0.31 over 0.026 of life = one-frame pop without another emitter (AQUA-PART). Rising slowly: accel (0,2-3,0). Thrown: 110-189 studs/s with accel 400 and drag 35, so they leave fast and hang (WATERBUBBLETRIO).
5. **Water falls.** Unlike fire, splash drops follow gravity (LOVE splatter petals gravity -33, speed 20-62). Splash crowns rise and fall back within 0.5-0.8 s (our `water_splash_4x4` design range; proposal).
6. **Value: one blue ramp, plus a dark you must add.** References run #1e83ff -> #a7d2ff (AQUA) and #92bcff > #66a1ff > #0b2cff (WATERBUBBLETRIO). None has a dark layer, and on the sky the pale edges merge with the horizon (AQUA note). Add a deep-blue partner (#0b2cff or navy, LE 0, Br 1) under splash bodies and the floor pool (proposal, rule from every other study).
7. **Ripples on the floor.** Two sizes of the same ring flipbook overlapping, 3 per s, VelocityPerpendicular, life 1-2 (FROZENBLOOM / ROMANTICBLOOM / WATERBUBBLETRIO), plus a 30 fps wave flipbook spun up to 1000 deg/s for turbulence.
8. **Light in the water's colour.** AQUA-PART: SpotLight #1198ff from 6.2 studs above (Br 5, range 10). Do not light water warm: the WATERBUBBLETRIO cream pool (#ffc38e light + #ffbf50 beam) clashes and washes the floor.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 76951334461630 | not readable on the wall (wall 06 r3 c6) | PE | 8x8 OneShot | 0 | 15 | 5.4 | VPerp | LQ-FROZENBLOOM, LQ-ROMANTICBLOOM, LQ-WATERBUBBLETRIO |
| 13992197350 | not labelled (wall 08 r3 c5) | PE | 4x4 OneShot | 0 | 15 | 5.1 | VPerp VPar | LQ-FROZENBLOOM, LQ-ROMANTICBLOOM, LQ-WATERBUBBLETRIO |
| 14919880888 | smoke flipbook: 4x4 dark soft puffs (wall 08 r3 c6) | PE | 4x4 OneShot | 1 | 5 | 4.6 | FC | LOVE-SKILL, LQ-FROZENBLOOM, LQ-ROMANTICBLOOM |
| 12872162107 | not labelled (wall 12 r2 c5) | PE | none | 0 | 4.6 | 0.2 | FC | LQ-FROZENBLOOM, LQ-ROMANTICBLOOM |
| 16879659749 | not labelled (wall 14 r2 c4) | PE | 4x4 OneShot | 0 | 4.6 | 0.5 | FC | LQ-FROZENBLOOM, LQ-ROMANTICBLOOM |
| 18671876469 | not labelled (wall 14 r4 c4) | PE | 2x2 PingPong @0 | 0 | 4.6 | 0.3 | FC | LQ-FROZENBLOOM, LQ-ROMANTICBLOOM |
| 106048361727685 | speedline / streak: thin pointed spindle with a bright core (wall 01 r1 c2) | Bm PE | none | 0 | 7 | 0.3 | VPar | AQUA-PART |
| 16892512753 | beam strip: soft vertical band (wall 01 r1 c4) | Bm | none | 1 | 5 | beam w 0.1 | n/r | AQUA-AURA |
| 18824145778 | beam strip: vertical water-caustic net (wall 01 r1 c5) | Bm | none | 1 | 5 | beam w 1.5 | n/r | AQUA-AURA |
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Body skin | flat Beams across each face, texture scroll | face-centre attachments, rotated so the ribbon lies on the face | `caustic_strip`, `plasma_strip` | width 1.5 limbs / 3-3.4 torso, scroll 0.5 and 1, LE 1, Br 0.1-5 (AQUA BeamWater) | 1 |
| Edges | FaceCamera Beams on box edges | corner attachments (+-0.48, +-0.975, +-0.48 on a limb) | `energy_strip` | width 0.05, Br 5 (Beam25) | 2 |
| Mesh skin (alt.) | `sphere` / `dome` / `tube` mesh + `Kit.surface` (no scroll; `Spin` turns it) | around the body or object | `caustic_strip` surface, Alpha 0.3-0.6 | proposal; dome + `caustic_strip` surface is filmed static (board 6); sphere and tube with a surface are not filmed | 2 |
| Haze | dim particles, behind | per body part | `cloud_soft` | rate 40, life 2, size 0.6 -> 0.93, Br 0.25, ZOffset -1 | 2 |
| Floor pool | flat ring + pool sprites | attachment at y -3 | `ring_expand_4x4`, `ground_aura_ring` | Fading Shockwave 3.1 -> 7.7 rate 40 life 1 Br 0.1; Water22 1.55 -> 6 rate 15 life 2 Br 2 | 1 |
| Ripple | 2 sizes of one ring flipbook + spun wave | feet | `ring_expand_4x4` + `water_splash_4x4` | sizes 1-3.6 and 1.5-5.4, rate 3, life 1-2; wave rot 1000 deg/s, 30 fps | 2 |
| Ambient volume | separate invisible Box Part around the host, emits through the volume | own carrier, toggled alone | `bubble`, `dust_specks` | 5 x 5 x 5, rate 40, life 2, accel (0,2,0), ZOffset -2 / -3 (AQUA-PART) | 2 |
| Bubbles (rising) | size spike = pop | volume | `bubble` | curve 0.37 -> 1.12 -> 0.31 at 0.486-0.512 of life | 2 |
| Bubbles (thrown) | fast + accel + heavy drag | feet / impact | `bubble` | speed 110-189, accel (0,400,0), drag 35, life 0.3-0.6, rate 25 | 3 |
| Splash crown | one-shot flipbook | impact point | `water_splash_4x4` | life 0.5-0.8 (texture design); proposal for size | 1 |
| Droplets / splatter | gravity, speckle cluster sprites | impact point | `droplet`, `dust_specks` | speed 20-62, gravity -33, LE -5 rim (LOVE petals) | 2 |
| Light | SpotLight above | above the host | none | #1198ff, Br 5, range 10, 6.2 studs up (AQUA-PART). `Kit.light` makes PointLights only: add a SpotLight by hand | 3 |

## Timing
| Phase | Values (source) |
|---|---|
| Skin on / off | beams switch instantly: on at startup, off in one frame at shutdown (AQUA b14 shutdown cell 1): a hard cut. Fade them with `WidthIn` / `WidthOut` (kit beam keys; proposal 0.2-0.4 s) |
| Haze and pool fill | about 1 s (AQUA startup), lifetimes 1-2 s |
| Pool fade | about 2 s after shutdown (AQUA) |
| Volume layer | sparkle thins by about 1 s, last specs gone by 1.5 s; back in 0.5-1 s (AQUA-PART) |
| Bubbles thrown | leave in about 0.1 s, hang to 0.3-0.6 s; gone by about +1 s after shutdown (WATERBUBBLETRIO) |
| Splash | proposal: crown 0-0.15 s up, falls 0.15-0.6 s, droplets land by 0.8 s, ripple rings 1-2 s |

## Worked authoring decision
**Request:** "when the player activates the water stance, their body becomes flowing water for 10 s."
- **Gameplay need:** a buff state readable on the character's own silhouette at 7-25 studs, without hiding the body (the player still needs to read animation).
- **Technique:** AQUA-AURA beam skin (two scroll speeds) + edge beams + a dim haze, plus the AQUA-PART ambient volume as a separate toggleable carrier, and a floor pool. No bright halo beyond about 1 stud off the body.
- **Anchor / space:** beams on rotated face attachments of each body part (pose-following, zero particle cost); haze on each part; pool on a floor attachment at y -3 relative to the root; volume on its own 5 x 5 x 5 Box carrier welded to the root.
- **Cue timing:** `Kit.loop` on stance start (skin `WidthIn` 0.3 s so it does not pop; haze and pool fill in about 1 s); `Stop()` at 10 s (skin `WidthOut` 0.3 s, haze and pool drain 1-2 s by lifetime).
- **What the player reads:** the character's own block shape lit from inside with blue lines flowing upward, bright edges, a bright pool at the feet, bubbles drifting up. At 25 studs: a blue character on a bright pool.
- **Inputs:** scroll speeds (faster = more agitated water; keep two different speeds), beam Brightness (above about 5 it washes to white), haze rate x Brightness (fog thickness), pool size, bubble rate. Add a navy partner under the pool if the scene is bright.
- **When another technique fits better:** a non-blocky or mesh character (beams across faces need box parts): use a `sphere` / `tube` mesh shell with a caustic `Kit.surface` (proposal, not filmed), or particles per limb (`auras.md`); a water attack is a splash (proposed below) or a `beams.md` jet with `caustic_strip`.

## Adaptations
- **Tested (reference): separable layers.** AQUA-PART was shut down and restarted while the AQUA-AURA rig kept running (`evidence/ref/AQUA-PART/b15_wide_shutdown.jpg`): the volume layer is an independent toggle.
- **Tested (reference): one ripple kit, three elements.** The ring puff flipbook + 30 fps wave flipbook appear as water (WATERBUBBLETRIO, sizes up to 15.9 / 12.3), ice (FROZENBLOOM, cyan #83EEEF -> #4A8CF7, sizes to 5.4) and petals (ROMANTICBLOOM, #ffbf66 > #ff6297). Resize and recolour the same layers; the motion is element-neutral.
- **Proposed (untested): splash impact.** No reference. Build from `water_splash_4x4` (crown), LOVE's splatter technique (speckle sprites with gravity -33 and LE -5 rims), thrown bubbles (WATERBUBBLETRIO numbers) and two ripple rings; test: crown height vs camera, whether drops need a dark rim on the sky, ground clipping of the crown.
- **Proposed (untested): water jet / beam** with `caustic_strip` on a Beam and `droplet` spray at both ends; see `beams.md`.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- skin one box part (size s) on its front face with two scrolling beams; repeat per face and per part
local function skinFace(part: BasePart, s: Vector3)
	local a0 = Kit.attachment(part, "SkinF0", CFrame.new(0, -s.Y / 2, -s.Z / 2 - 0.02))
	local a1 = Kit.attachment(part, "SkinF1", CFrame.new(0, s.Y / 2, -s.Z / 2 - 0.02))
	-- rotate a0 / a1 until the ribbon lies flat on the face (AQUA used rotated face-centre attachments; check in Studio)
	Kit.beam(part, a0, a1, { Name = "Flow", Texture = T.caustic_strip, Width = s.X, TextureSpeed = 0.5, Loop = true,
		Color = { { 0, "#075eff" }, { 1, "#beddff" } }, LE = 1, Brightness = 2, WidthIn = 0.3, WidthOut = 0.3 })
	Kit.beam(part, a0, a1, { Name = "Flow2", Texture = T.plasma_strip, Width = s.X, TextureSpeed = 1, Loop = true,
		Transparency = 0.5, Color = "#1e83ff", LE = 1, Brightness = 1, WidthIn = 0.3, WidthOut = 0.3 })
end

local function buildWaterStance(root: Model) -- root: an effect Model welded to the character
	local c = root.PrimaryPart
	local floor = Kit.attachment(c, "Floor", CFrame.new(0, -3, 0))
	Kit.emitter(floor, { Name = "PoolRing", Texture = T.ring_expand_4x4, Flipbook = "4x4", Loop = true, Locked = true,
		Rate = 40, Life = 1, Size = { { 0, 3.1 }, { 1, 7.7 } }, Orientation = "VelocityPerpendicular", Speed = 0.01,
		Color = "#1e83ff", LE = 1, Brightness = 0.1 })
	Kit.emitter(floor, { Name = "PoolDark", Texture = T.ground_aura_ring, Loop = true, Locked = true, Rate = 4, Life = 2,
		Size = 6, Orientation = "VelocityPerpendicular", Speed = 0.01, Transparency = { { 0, 1 }, { 0.5, 0.6 }, { 1, 1 } },
		Color = "#0b2cff", Brightness = 1, ZOffset = -0.01, Tier = 2 }) -- proposal: the dark the references lack
	local vol = Kit.carrier(root, "Volume", c.CFrame, Vector3.new(5, 5, 5))
	Kit.emitter(vol, { Name = "Bubbles", Texture = T.bubble, Loop = true, Rate = 40, Life = 2, Shape = "Box",
		Accel = Vector3.new(0, 2, 0), Size = { { 0, 0.37 }, { 0.486, 0.37 }, { 0.5, 1.12 }, { 0.512, 0.31 }, { 1, 0.2 } },
		Color = "#a7d2ff", LE = 1, Brightness = 2, ZOffset = -2, Tier = 2 })
	Kit.emitter(vol, { Name = "Haze", Texture = T.cloud_soft, Loop = true, Rate = 40, Life = 2, Shape = "Box",
		Size = { { 0, 3.1 }, { 1, 4.7 } }, Color = "#1e83ff", LE = 1, Brightness = 0.02, ZOffset = -3, Tier = 3 })
	return root
end
-- Kit.loop(effect) on stance start; handle:Stop() after 10 s
```
The volume carrier is a separate part: weld it to the root (or the character) so it follows; `Kit.spawn(..., { weldTo = hrp })` welds only the root part.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Particles instead of a scrolling surface | blobby, reads as smoke or steam | scroll beams / decals for the surface; particles only for bubbles and haze |
| Beams cut off at shutdown | the skin vanishes in one frame (AQUA shutdown) | `WidthOut` / transparency fade, haze keeps draining |
| No dark value | pale edges merge with the horizon on the sky (AQUA) | navy partner under pool and splash bodies |
| Warm light on water | cream floor patch, hue clash (WATERBUBBLETRIO) | blue SpotLight, or no light |
| Haze too bright | fog washes the character to white | Br 0.02-0.5 at rate 40 |
| Bubbles as filled circles | reads as orbs or projectiles | rim-only `bubble` texture, pop curve |
| Splash that hangs in the air | reads as foam or cloud | gravity on drops, crown falls back within 0.8 s |
| Uncovered parts | the bare head reads as a grey block (AQUA head has no beams) | skin every visible part or hide it under haze |
| Ripples at the same ZOffset as the floor decal | flicker on the ground | step floor layers by 0.001 (auras study) |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Liquid read | lines visibly flow (scroll) in a 2 s steady sheet | Motion |
| Silhouette kept | for a body state the character's outline is still the outline | Shape and silhouette |
| Two scroll speeds | parallax between two surface layers | Layering and depth |
| Gravity | splash drops arc down; bubbles rise slowly and pop | Motion |
| Value | a dark-blue step exists; edges hold on the sky | Colour and lighting |
| Entry / exit | no one-frame pop on or off | Timing and impact |
| Texture | rims on bubbles, caustic lines, no soft blobs as the hero | Texture and mesh quality |
| Cost | body skin by beams (0 particles); steady particles within 400-900 | Technical quality and optimisation |
| Palette | no warm light or off-hue accents | Artistic direction |
| Backdrops | splash and skin hold on sky and on a dark floor | Colour and lighting |

## Combines with
| Category | Hand-over |
|---|---|
| `auras.md` | the water stance is an aura whose coverage method is a beam skin (auras_cross_study rule 1) |
| `ice.md` | freeze: water skin -> ice shell; share the blue family, switch round to angular shapes on the freeze frame |
| `vortexes.md` | whirlpool = ripple rings + a tangent ring of carriers |
| `projectile-impacts.md`, `ground-impacts.md` | the splash goes on the impact cue; ripples on the floor afterwards |
| `healing.md` | rising bubbles / streaks double as a gentle restore read |
| `environmental.md` | the AQUA-PART volume is the template for an ambient underwater zone |
