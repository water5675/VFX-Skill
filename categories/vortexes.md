# Vortexes

**Start from (1.2.0):** `../craft/recipes/aura.md` (floor swirl, speed classes) and `../craft/recipes/orb.md` (intake streams). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "vortex", "swirling storm on the ground", "tornado", "whirlpool", "pull-in / suction", "charge ring that spins around me", "black hole that drags things", "orbiting debris".

Not this file: the gateway reading of a swirl (`portals.md`), a straight gust or dash (`wind.md`), the colour plan of a dark storm (`dark-energy.md`).

## What the player must read
- **Gameplay need:** rotation around a centre, and its direction (inward = pull, outward = push, steady = zone). The centre is the danger or the source.
- **Camera distance:** ground storms 36 studs and from above (VOIDSTORM r13), charge rings 15-30 (LOVE r05), tornadoes 30-80 from the side (no reference).
- **The one thing:** many small elements visibly travelling round one centre on a readable ring or funnel. A single spinning texture reads as a sticker; motion of many parts reads as a vortex.

## Reference evidence
| Key | What it shows for vortexes | Evidence |
|---|---|---|
| LOVE-SKILL | charge ring of 17 carriers (radius 8.9-9.7, 45 deg steps, 0.8-1.1 below the pivot), each emitting from its Left face along the tangent at speed about -9.3 with world accel (9.96, 24.1, -24.6); life 0.5-0.76; 12 layers each; ring visible 0.19-1.73 s; about 3,000 alive in the charge | `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg`, `s03_ring_only_wide.jpg`, `r05_top.jpg` |
| VOIDSTORM | the same kit scaled 1.92x (radius 17.5) and laid flat: Disc / Volume / Outward on the Left face, speed about -9.5, accel (0, 4.8, -11.6), lifetimes 1.35-1.95; 6 beams arching across (width 21.5 -> 30.5, curve +-3.58, 110-150 segments, TextureLength 600, Wrap, scroll 0.1 / 0.15); pancake 8-10 studs thick; about 3,370 alive | `evidence/ref/VOIDSTORM/r13_top_steady.jpg`, `r13_wide_steady.jpg`, `r14_side_bg_dark_steady.jpg` |
| GALACTIC-AURA | floor swirl: Expanding Lightening Smoke 1.1 -> 7.45 at rate 40, Glowing Swirl, Swirling InOut at Br 20 (about 7 studs); black-hole core on top; orbiters unlocked leaving star trails (life 0.5) | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg`, `b15_wide_steady.jpg` |
| CARNAGE | scripted orbiters (Spinning2) at about 40-stud radius, 3 deg per frame (frame-rate dependent); bursts every 8 s and 5 s | `evidence/ref/CARNAGE/b17_wide_steady.jpg` |
| LQ-ROMANTICBLOOM | a 4x4 swirl flipbook at rotation up to 1000 deg/s turns into a spinning floor ripple | `evidence/ref/LQ-ROMANTICBLOOM/b28_close_steady.jpg` |
| ORB | beams forming a grid "funnel" above the orb; arcs at rate 15, life 2, VelocityPerpendicular orbiting the body | `evidence/ref/ORB/s08_layer_beams_only.jpg`, `s09_layer_motion.jpg` |
| R6-AURA | DebrisRing of 8 carriers at radius 2.6-3.1: the same tangent-ring idea at aura scale | `evidence/ref/R6-AURA/b13_close_steady.jpg` |

Full numbers: `../references/studies/voidstorm_vs_love.md`, `../references/layers/LOVE-SKILL.md`, `../references/layers/VOIDSTORM.md`, `../references/effects/GALACTIC-AURA.md`.

## Construction principles
1. **Motion from layout, not script.** Place N invisible carriers on a circle, each turned so its emitting face points along the tangent; a negative speed sends particles round the ring. No script runs (LOVE, VOIDSTORM: "tangent-turned carriers with negative speed give a swirl", rule 1). Flip the sign of Speed to reverse the spin.
2. **Accel bends the swirl into a shape.** An inward-and-up accel lifts the ring into a dome or funnel (LOVE (9.96, 24.1, -24.6), dome 15-20 studs high); a small up-and-back accel keeps it a pancake (VOIDSTORM (0, 4.8, -11.6), 8-10 studs thick). Accel is in world space, so it bends differently on each carrier: that variation is what makes the swirl look turbulent.
3. **Enough carriers.** 17 carriers in both references (8 at aura scale, R6). With fewer, the gaps show as separate jets.
4. **Height from beams or volume.** VOIDSTORM gets height from 6 slow arching beams over the ring; LOVE from a volume spray above it. A ring alone is flat.
5. **Tempo by retime, population constant.** Slower storm: lifetime x2.66, flipbook rate / 2.65, Rate / 2.2-4 (LOVE -> VOIDSTORM). Population stays about 3,000-3,400.
6. **Centre is the strongest value contrast.** A black core on a lit rim (GALACTIC #000000 LI 1 at ZOffset 1.1), or a lit centre in a black ring (VOIDSTORM top view).
7. **Scripted orbiters use dt.** CARNAGE turns 3 deg per frame, so it spins faster at higher frame rates. Use `Kit.orbit` (Heartbeat, dt-based) for orbiting parts with trails.
8. **Never pulse a persistent storm.** Neither VOIDSTORM nor GALACTIC has a global beat; it moves through overlapping long lives and random-start flipbooks.
9. **Plan for black.** Both rings lose their dark structure on a black backdrop (r07, r14); keep a rim glow.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 7216852031 | smoke puff: textured dark smoke puff (wall 07 r4 c2) | PE | none | -4 NEG(3) | 1 | 9.0 | FC VPerp | CARNAGE, ORB, R6-AURA |
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL, VOIDSTORM |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | LOVE-SKILL, VOIDSTORM |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | LOVE-SKILL, VOIDSTORM |
| 87970239798298 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c3) | PE | none | 1.11 | 124.2 | 6.1 | VPar | LOVE-SKILL, VOIDSTORM |
| 89816655384560 | smoke flipbook: 4x4 faint wisps (wall 01 r3 c4) | PE | 4x4 OneShot | -0.70 NEG(34) | 6.3 | 3.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 9732664178 | other: 4x4 thin curly wisps (wall 01 r3 c5) | PE | 4x4 OneShot | 0.32 | 20.7 | 3.2 | VPar | LOVE-SKILL, VOIDSTORM |
| 96084176893980 | other: white square frame outline (HUD-like) (wall 04 r1 c5) | PE | none | 1 | 10 | 0.2 | FC VPerp | ORB, R6-AURA |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Swirl body | emitter kit on each tangent carrier, Disc / Volume / Outward, Direction Left | ring of N carriers | `smoke_puff_8x8`, `void_smoke_8x8`, `wind_wisp_4x4`, `cloud_soft` | N = 17, speed about -9.3 to -9.5, life 0.5-0.76 (fast) or 1.35-1.95 (slow) | 1 |
| Dark clouds | negative-LE layers in the kit | same | `void_smoke_8x8` | LE -0.25 to -0.9; Br 2.5-6.7 for a dark storm (VOIDSTORM) | 1 |
| Lightning in the ring | looping random-start flipbook | some carriers | `lightning_4x4` | Loop 10 fps, life 1.6, size 4.46, LE 0.5, Br 25, rate 2.4 (VOIDSTORM) | 2 |
| Sparkle sheets | thin bright dust | ring | `dust_specks` | Br 95-120, LE 0.11-2 (VOIDSTORM) | 2 |
| Height | beams arching across the ring | attachments on opposite carriers | `energy_strip`, `plasma_strip` | width 21.5 -> 30.5, curve +-3.58, 110-150 segments, TextureLength 600, scroll 0.1-0.15 (VOIDSTORM) | 2 |
| Floor swirl | flat spinning flipbook | centre | `vortex_swirl`, `ring_expand_4x4` | grow 1.1 -> 7.45 rate 40 (GALACTIC); RotSpeed up to 1000 for a ripple (ROMANTICBLOOM) | 1 |
| Funnel | mesh with spiral UV and a `Kit.surface` (proposal, not filmed) | centre, upright | `cone_swirl` + `wind_wisp_4x4` or `energy_strip` surface | `Spin` on a ring with a surface is filmed (sequence template); a surface on `cone_swirl` is not filmed; funnel look untested | 2 |
| Core | black or white focal sprite | centre, top | `soft_glow` tinted, `orb_core` | #000000 size 0.4 rate 40 ZOffset 1.1 (GALACTIC) | 1 |
| Orbiters | parts moved by `Kit.orbit`, unlocked trail emitter | ring | `glint_4x4` + `trail_soft` | trail life 0.5 (GALACTIC); radius 40 at CARNAGE scale | 3 |
| Glow | big soft wash under it | centre | `soft_glow` | rate 8, life 0.5, size to 59.9, Br 0.2 / 0.5, ZOffset -3 (VOIDSTORM glow) | 3 |

## Timing
| Use | Values (source) |
|---|---|
| Charge ring | visible 0.19-1.73 s; first spark 0.05-0.08, charge 0.3-1.35, thinning 1.4-1.7 (dip 0.3-0.4 s), hit at 1.79-1.83 (LOVE) |
| Persistent storm start | beams on the first frame, ring outline 0.3 s, lightning about 1.0 s, full 1.4-1.6 s (VOIDSTORM) |
| Persistent storm stop | beams vanish at once, particles gone 1.83 s (VOIDSTORM); ramp in and out each take about one particle lifetime |
| Floor swirl aura | floor full 1.6 s, gone 2.0 s after stop (GALACTIC) |
| Orbit speed | proposal: 0.5-1.5 rev/s for charge, 0.1-0.3 rev/s for a calm zone |

## Worked authoring decision
**Request:** "gravity well: a swirling dark storm on the ground that pulls enemies in for 6 seconds."
- **Gameplay need:** a zone with a clear edge (radius = pull radius) and a clear centre, readable from above and at 36 studs; "pull" must read as inward motion.
- **Technique:** VOIDSTORM layout: 17 tangent carriers on a flat ring at the gameplay radius, slow kit (lifetimes 1.35-1.95), negative-LE clouds; inward accel component so particles curl toward the centre (proposal: point a share of the accel at the centre per carrier, since accel is world space and can be set per carrier); black core with a rim (GALACTIC); 2-3 arching beams for height.
- **Anchor / space:** world space at the cast point, not welded. Build per radius, or build once and `Kit.rescale(root, k)`.
- **Cue timing:** `Kit.loop`; ring outline by 0.3 s, full by 1.4 s; Stop at 6 s; particles clear about 1.8 s later. Gameplay pull starts at 0.3 s when the outline reads (proposal).
- **What the player reads at distance:** from above, a dark ring turning with a lit edge and a black centre; from the side, a flat storm 8-10 studs thick with lightning flickers.
- **Inputs:** radius (gameplay radius), carrier count (gap-free ring), Speed sign (spin direction), accel inward share (how strongly it reads as a pull), lifetime (tempo).
- **Effects of each input:** fewer than about 12 carriers at radius 17 shows gaps; too much inward accel collapses the ring into the centre.
- **When another technique fits better:** a short charge before a blast uses LOVE's fast kit and windows (`charge-ups.md`); a tall tornado needs a funnel mesh or stacked rings (no reference); a portal-like swirl on a wall is `portals.md`.

## Adaptations
- **Tested (reference): charge ring -> persistent storm.** VOIDSTORM = the LOVE ring scaled 1.92x (radius 9.1 -> 17.5, part 1.72 -> 3.29), laid flat (one height instead of a 0.3-stud spread), lifetime x2.66, flipbook / 2.65, Rate / 2.2-4, Brightness about -7.7, ZOffset -5, accel (9.96, 24.1, -24.6) -> (0, 4.8, -11.6), spread 33 -> 15, first colour key -> black. Compare `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` with `evidence/ref/VOIDSTORM/r13_top_steady.jpg`. Do this with `Kit.retime(root, 2.66)` and `Kit.rescale(root, 1.92)`, then the accel, colour and Brightness by hand.
- **Proposed (untested): tornado.** No reference. Nearest: stack 3-4 tangent rings at increasing radius and height, or a `cone_swirl` mesh with a `Kit.surface` and `Spin` plus a dust ring at the base; test the side view at 30-80 studs.
- **Proposed (untested): whirlpool.** The ring kit in water colours with `water_splash_4x4` and a ROMANTICBLOOM-style fast floor ripple (RotSpeed up to 1000) at the centre.
- **Proposed (untested): pull-in.** Positive inward accel per carrier; check that particles do not all collapse to one point.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- one tangent carrier: Left face (-X) points along the ring after the 90 deg turn
local function addCarrier(root: Model, i: number, n: number, radius: number)
	local a = (i / n) * math.pi * 2
	local cf = CFrame.Angles(0, a, 0) * CFrame.new(radius, 0, 0) * CFrame.Angles(0, math.rad(90), 0)
	local c = Kit.carrier(root, ("Debris%02d"):format(i), cf, Vector3.new(3.29, 0.99, 1.65))
	local inward = -cf.Position.Unit * 3 -- proposal: inward share of the world accel for a pull
	Kit.emitter(c, { Name = "Cloud", Texture = T.void_smoke_8x8, Flipbook = "8x8", Loop = true, FlipFps = 0.62,
		Rate = 3, Life = { 1.35, 1.95 }, Shape = "Disc", ShapeStyle = "Volume", ShapeInOut = "Outward", Direction = "Left",
		Speed = -9.5, Spread = 15, Accel = Vector3.new(0, 4.8, 0) + inward, Size = { { 0, 4 }, { 1, 9 } },
		Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Transparency = { { 0, 1 }, { 0.2, 0.3 }, { 1, 1 } },
		Color = { { 0, "#000000" }, { 0.5, "#2b1e35" }, { 1, "#43395d" } }, LE = -0.7, Brightness = 4, ZOffset = -5 })
	Kit.emitter(c, { Name = "Rim", Texture = T.wind_wisp_4x4, Flipbook = "4x4", Loop = true, Rate = 4, Life = { 1, 1.4 },
		Shape = "Disc", ShapeStyle = "Volume", Direction = "Left", Speed = -12, Spread = 10, Accel = inward,
		Size = { { 0, 2 }, { 1, 5 } }, Color = "#ad77ef", LE = 1, Brightness = 3, Tier = 2 })
	Kit.emitter(c, { Name = "Dust", Texture = T.dust_specks, Loop = true, Rate = 6, Life = { 1, 1.6 }, Direction = "Left",
		Speed = -9.5, Spread = 20, Size = 2, Color = "#c699ff", LE = 1, Brightness = 100, Tier = 3 })
	return c
end

local function buildWell(radius: number): Model
	local root = Kit.root("GravityWell")
	for i = 1, 17 do addCarrier(root, i, 17, radius) end
	local centre = Kit.attachment(root.PrimaryPart, "Centre", CFrame.new(0, 0.5, 0))
	Kit.emitter(centre, { Name = "Core", Texture = T.soft_glow, Loop = true, Rate = 40, Life = 0.4, Size = 3,
		Color = "#000000", LE = 0, LI = 1, ZOffset = 1.1 })
	Kit.emitter(centre, { Name = "CoreRim", Texture = T.ring_double, Loop = true, Rate = 6, Life = 0.6,
		Size = { { 0, 3 }, { 1, 5.5 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 1, 1 } }, Color = "#ad77ef",
		LE = 1, Brightness = 4, ZOffset = 1 })
	Kit.emitter(centre, { Name = "FloorSwirl", Texture = T.vortex_swirl, Loop = true, Rate = 2, Life = 2,
		Orientation = "VelocityPerpendicular", Speed = 0.01, RotSpeed = { -60, -40 }, Size = { { 0, radius * 0.4 }, { 1, radius * 1.2 } },
		Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 1, 1 } }, Color = "#43395d", LE = 0.5, Brightness = 2, Tier = 2 })
	return root
end

-- local w = buildWell(17.5); w.Parent = Kit.container(); w:PivotTo(CFrame.new(pos))
-- local h = Kit.loop(w); task.delay(6, function() h:Stop() end)
```
The `inward` accel is computed in the root's local frame at build time; accel is world space, so build the template unrotated or recompute after `PivotTo` (proposal). Carrier size and count are VOIDSTORM's; rates are reduced from 12 layers per carrier to 3 (about 17 x (3 x 1.65 + 4 x 1.2 + 6 x 1.3) = about 300 alive, a proposal, not the reference's 3,370).

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| One spinning texture | sticker on the floor, no depth | tangent carriers with many particles |
| Too few carriers | separate jets, gaps in the ring | 17 at radius 9-17 (references); about 8 at radius 3 |
| Frame-based rotation script | spins faster on fast PCs (CARNAGE) | `Kit.orbit` (dt-based) or carrier layout |
| Ring with no height | flat decal look from the side | arching beams or volume spray |
| Pulsing persistent storm | mechanical heartbeat | overlapping long lives, random-start flipbooks |
| Inward accel too strong | all particles collapse to the centre | small inward share, test per radius |
| Dark storm on black | structure gone (r14) | rim glow and sparkle sheets |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Rotation read | spin direction readable on the top and wide sheets | Motion |
| Ring continuity | no gaps between carriers | Shape and silhouette |
| Centre | strongest value contrast at the centre | Colour and lighting |
| Side view | height from beams or volume; not a flat disc | Layering and depth |
| Start / stop | outline by 0.3 s; full about 1.4-1.6 s; clears in about one lifetime | Timing and impact |
| Texture | smoke flipbooks slowed, not flickering | Texture and mesh quality |
| Backdrops | readable on sky and on black | Colour and lighting |
| Cost | steady alive count stated; references sit at 3,000-3,400, which is heavy | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `charge-ups.md`, `explosions.md` | fast ring charges; dip 0.3-0.4 s; one-frame burst (LOVE) |
| `dark-energy.md` | dark storm palette on the ring (VOIDSTORM) |
| `lightning.md` | looping random-start bolts on some carriers |
| `portals.md` | swirl in front of a portal plane for a pull-in gate |
| `environmental.md` | a storm left in the world as a hazard; Tier the layers |
| `wind.md` | a tornado or dust devil is a vortex built from wind wisps |
