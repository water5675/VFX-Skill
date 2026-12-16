# Environmental (persistent world effects)

**Start from (1.2.0):** `../craft/recipes/ultimate.md` (storm cell, rain, charged ground) and `../craft/recipes/aura.md` (sparkle field). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "hazard zone that stays on the map", "lava / poison / corruption pool", "ambient embers or dust in the air", "fog patch", "magic shrine glow", "arena atmosphere", "boss arena floor effect", "fireflies", "falling leaves or snow in an area", "a storm left on the ground".

Not this file: a player's body aura (`auras.md`), a timed spell zone that a player casts (the zone parts of `vortexes.md`, `healing.md`, `magical-abilities.md`). This file is about effects that belong to the place: always on, seen by everyone, from many distances, for minutes.

**Partly evidenced.** Persistent zones and arena atmospheres have references (CARNAGE, VOIDSTORM, MONARCH-FLAMES, AQUA-PART). **No direct example** of weather (rain, snow, sandstorm), fireflies, waterfalls, lava surfaces or map-scale fog; those rows are proposals built from the nearest evidenced layers.

## What the player must read
- **Gameplay need:** "this area is different": dangerous (hazard), special (shrine, boss arena) or just alive (ambience). Hazards must show their exact edge; ambience must never hide players or attacks.
- **Camera distance:** everything from 5 studs (walking through it) to 150+ (seen across the map). Most of the time the effect is background.
- **The one thing:** a clear boundary on the floor plus a slow, continuous motion inside it, at low contrast compared with player attacks. Environmental effects are the bottom layer of the value hierarchy.

## Reference evidence
| Key | What it shows for environment | Evidence |
|---|---|---|
| CARNAGE | arena atmosphere: 17 stacked flat floor rings (VelocityPerpendicular, 0 -> 39.5 over 1.2-1.6 s, ZOffset steps 0.001-0.015, LE 0.5-1, Br 0.05-15, one hue #e63e3e); fog curtains (18 layers, speed 49, size to 70, mostly LE -5); falling streaks (accel down 288 / 480); bursts on co-prime timers (8 s and 5 s, pattern repeats every 40 s); red floor PointLight; about 3,364 alive (heavy); the small figure is lost | `evidence/ref/CARNAGE/b17_wide_steady.jpg`, `b18_close_steady.jpg` |
| VOIDSTORM | a storm that stays: 206 always-on emitters + 6 beams, no pulse, overlapping long lives (1.35-1.95 s), random-start looping lightning; start 1.4-1.6 s, stop 1.83 s; about 3,370 alive | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`, `r13_wide_startup.jpg`, `r13_wide_shutdown.jpg` |
| MONARCH-FLAMES | zone dome 30 x 15, ground discs 0 -> 12-36 over 1.2-1.6 s with stepped ZOffset 0.001; dark risers (Br 0, LE -0.5); smoke LE -5 Br 50 life 2 rate 30; about 591 alive; buries the character | `evidence/ref/MONARCH-FLAMES/b16_wide_steady.jpg`, `b16_wide_startup.jpg` |
| AQUA-PART | ambient volume: invisible 5 x 5 x 5 Box carrier; specs rate 40 life 2 accel (0,2,0); rising streaks speed 10 accel 15 drag 5; haze at Br 0.02-0.5; ZOffset -2 / -3 so foreground wins; specs invisible beyond about 16 studs | `evidence/ref/AQUA-PART/b15_wide_steady.jpg`, `b15_close_steady.jpg` |
| KING-AURA | ground rings big but faint: to 29 studs at transparency minimum 0.894 | `evidence/ref/KING-AURA/b14_wide_steady.jpg` |
| ORB | distance: detail stops reading at 60 studs; only core and dark ring at 120 | `evidence/ref/ORB/s10_gameplay_distance_60.jpg`, `s10_gameplay_distance_120.jpg` |
| LQ-TOXIC | failure: one blob texture on 28 duplicate emitters plus dust at rate 1000 (size 0.02-0.07): noise without shape | `evidence/ref/LQ-TOXIC/b36_wide_steady.jpg` |
| LQ-POWER-DROP | failure: 5,443 alive tiny particles from 9 layers, blown white | `evidence/ref/LQ-POWER-DROP/b33_wide_steady.jpg` |

Full numbers: `../references/effects/CARNAGE.md`, `../references/studies/auras_cross_study.md`, `../references/performance.md` (sections 1, 3, 6).

## Construction principles
1. **Boundary first.** A hazard's edge is a flat ring or disc stack on the floor at the exact gameplay radius (CARNAGE, MONARCH discs). Stack flat discs with ZOffset steps of 0.001 so they never fight.
2. **Low in the value hierarchy.** Keep environment Brightness and opacity below player attacks: faint ground rings (0.894 transparency, KING), haze at Br 0.02-0.5 (AQUA-PART). CARNAGE and MONARCH show what happens otherwise: the figure is lost or buried.
3. **One hue, value from Brightness and LE.** CARNAGE keeps one red and gets its range from Brightness 0.05-300 and LE -5 to -15; it stays saturated on light backgrounds. Pick the zone's hue away from the team and attack colours.
4. **Continuous, no global beat.** Overlapping long lifetimes, random-start flipbooks, slow scroll (VOIDSTORM, GALACTIC, CARNAGE: no pulse). A visible loop seam is the main failure of a persistent effect.
5. **Accents on co-prime timers.** Occasional bursts on periods like 5 s and 8 s (CARNAGE) so the pattern repeats only every 40 s.
6. **Ambient volume as a separate part.** A box carrier around the area (AQUA-PART) with its own Tier, so it can be cut alone. Behind everything: ZOffset -2 / -3.
7. **Budget for the whole server.** References run 400-900 alive for an aura and 3,300+ for a storm or arena (heavy). An environmental effect is on screen for everyone all the time: start from the aura band and cut by Tier and distance (performance.md section 3 and 6).
8. **Distance plan.** Beyond about 60 studs only big shapes read; beyond about 120 only the core and boundary (ORB). Pass lower quality at distance, and stop purely ambient layers when no player is near (proposal).
9. **Shape over noise.** Many identical blobs or thousands of tiny specks never form a shape (TOXIC, POWER-DROP).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 14066311352 | spark / dot cluster: 8x8 grid of tiny ticks/dots (wall 01 r1 c1) | PE | 4x4, 8x8 OneShot | 0 | 15 | 1.4 | FC VPar | CARNAGE, MONARCH-FLAMES |
| 6673021984 | soft glow: wide soft glow (wall 03 r1 c3) | PE | none | 1 | 0.5 | 1.5 | FC VPerp | CARNAGE, MONARCH-FLAMES |
| 11866455263 | ring: rough rings of dots in flipbook (wall 03 r2 c3) | PE | 4x4, 2x2 OneShot | 0.50 NEG(2) | 4.7 | 22.8 | VPerp FC | CARNAGE, MONARCH-FLAMES |
| 122460061985642 | slash crescent: thin crescent ring arc (wall 03 r2 c4) | PE | none | 0 NEG(2) | 10 | 22.1 | VPerp | CARNAGE, MONARCH-FLAMES |
| 7451746284 | smoke puff: bright swirled smoke / cloud puff (wall 04 r1 c2) | PE | none | 1 | 1 | 0.9 | FC | LQ-POWER-DROP, LQ-TOXIC |
| 124284659328694 | not readable on the wall (wall 04 r4 c5) | PE | 4x4 OneShot | 1 | 10.6 | 20.0 | VPerp | CARNAGE, MONARCH-FLAMES |
| 110017652984281 | ring: 4x4 small dotted ring frames (wall 07 r1 c5) | PE | 4x4 OneShot | 0.50 | 3.1 | 20.0 | VPerp | CARNAGE, MONARCH-FLAMES |
| 7216852031 | smoke puff: textured dark smoke puff (wall 07 r4 c2) | PE | none | -4 NEG(3) | 1 | 9.0 | FC VPerp | CARNAGE, ORB |
| 102806243653116 | not labelled (wall 09 r3 c5) | PE | none | 0 | 1 | 36.0 | VPerp | CARNAGE, MONARCH-FLAMES |
| 109653213665203 | not labelled (wall 09 r3 c6) | PE | none | 0 | 1 | 29.1 | VPerp | CARNAGE, MONARCH-FLAMES |
| 110554097121962 | not labelled (wall 09 r4 c1) | PE | none | -2 NEG(3) | 2.2 | 13.1 | VPerp | CARNAGE, MONARCH-FLAMES |
| 115742930526861 | not labelled (wall 09 r4 c6) | PE | none | 1 | 1.9 | 24.3 | VPerp | CARNAGE, MONARCH-FLAMES |
| 124890832590567 | not labelled (wall 10 r1 c3) | PE | none | -0.50 NEG(2) | 15 | 21.3 | VPerp | CARNAGE, MONARCH-FLAMES |
| 125115541693480 | not labelled (wall 10 r1 c4) | PE | none | 1 | 6.1 | 14.6 | VPerp | CARNAGE, MONARCH-FLAMES |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Boundary | stacked flat discs / rings, VelocityPerpendicular | floor attachment | `ground_aura_ring`, `ring_expand_4x4`, `shockwave_ring` | 0 -> radius over 1.2-1.6 s, ZOffset +0.001 per layer (CARNAGE, MONARCH) | 1 |
| Boundary (mesh) | `ring_flat` with an emissive `Kit.surface` strip, `Spin` for flow (proposal) | floor | `ring_flat` + `energy_strip` | `Spin` instead of Scroll (the sequence template spins its ring at 240 deg/s); a slower boundary speed is untested | 1 |
| Ground haze | dark low clouds | floor | `smoke_puff_8x8`, `void_smoke_8x8`, `cloud_soft` | LE -5, Br 50, life 2, rate 30 (MONARCH smoke) | 2 |
| Curtains | big slow sprites at the edge | edge carriers | `cloud_soft`, `smoke_puff_8x8` | size to 70, mostly LE -5 (CARNAGE fog); keep faint | 2 |
| Rising motes | embers / specs in a volume | box carrier | `ember_dots`, `dust_specks`, `glint_4x4` | rate 40, life 2, accel (0,2,0) (AQUA-PART specs) | 3 |
| Falling streaks | strong down accel | above the area | `needle`, `speedline_strip` | accel down 288 / 480 (CARNAGE) | 3 |
| Accent bursts | `Kit.spawn` on co-prime timers | random points in the zone | per theme | every 5 s and 8 s (CARNAGE) | 2 |
| Floor scorch / stain | decal on a flat mesh (proposal) | floor | `scorch_decal` (soft), `ground_crack_decal` on `disc_planar` | Emissive 0 for a stain, 5+ for a glow | 2 |
| Light | coloured PointLight lighting the floor | centre | none | CARNAGE red floor light; ORB range about 1.5x the body | 1 |

## Timing
| Use | Values (source) |
|---|---|
| Startup when the zone activates | ground discs grow 1.2-1.6 s (CARNAGE, MONARCH); storm full 1.4-1.6 s (VOIDSTORM) |
| Steady | no global pulse; accents on co-prime timers 5 s / 8 s (CARNAGE) |
| Shutdown | about one particle lifetime: 1.1-1.3 s ground (MONARCH), 1.83 s (VOIDSTORM) |
| Ambient start on streaming in (proposal) | fade in over one lifetime so players walking in do not see a pop |

## Worked authoring decision
**Request:** "a poison swamp area in the map that damages players who stand in it."
- **Gameplay need:** an exact, always-visible edge; "toxic" readable at 20-150 studs; players and attacks inside must stay readable.
- **Technique:** floor boundary as a `ring_flat` with a green emissive `Kit.surface` strip turning with `Spin` at the gameplay radius plus 3-4 stacked VelocityPerpendicular discs (ZOffset steps 0.001) inside; low dark-green haze (LE -5 style dark partner); a sparse ambient box volume of rising bubbles and motes (AQUA-PART pattern); occasional bubble-pop bursts at random points on 5 s and 8 s timers.
- **Anchor / space:** world space, one root per swamp; ambient volume a separate carrier part sized to the area with its own Tier 3.
- **Cue timing:** `Kit.loop` when the area streams in; no Stop until the map unloads; accent bursts via two `task.delay` loops.
- **What the player reads at distance:** a green ring on the ground with a dark green floor haze; up close, bubbles rising and popping.
- **Inputs:** ring radius = damage radius exactly; haze opacity (mood vs readability); bubble rate (life vs noise); accent periods.
- **Effects of each input:** haze too strong hides feet and attacks (MONARCH buries the character); rate too high becomes TOXIC-style noise.
- **When another technique fits better:** a storm that moves or pulls belongs in `vortexes.md`; a player-cast zone with a duration uses `Kit.loop` + Stop in its own category file.

## Adaptations
- **Tested (reference): burst kit -> persistent storm.** VOIDSTORM is LOVE's charge ring made permanent (lifetime x2.66, flipbook / 2.65, Rate / 2.2-4, darker, flat); the same route turns any ring effect into a world hazard (`evidence/ref/VOIDSTORM/r13_wide_steady.jpg`).
- **Observed, not a tested adaptation:** CARNAGE and MONARCH use the same stacked floor-disc technique at two scales (to 39.5 and to 36).
- **Proposed (untested): ambient volume from AQUA-PART.** Recolour the box volume to the zone hue; for embers swap specs for `ember_dots` with accel (0, 2-4, 0); for falling leaves use `leaf_petal` with ROMANTICBLOOM petal motion (accel -2.9 / -5, drag 3).
- **No direct example: weather.** Rain, snow and sandstorm have no reference. Nearest: CARNAGE falling streaks (accel down 288 / 480) for rain, PURP halo rain (speed 5, gravity -10, life 5) for slow snow, ROMANTICBLOOM petals for drifting flakes. Needs testing: a camera-attached volume vs an area volume, counts at 60 fps on low devices.
- **No direct example: fireflies, waterfall mist, lava surface.** Nearest: AQUA-PART blinking specs (size 0.2 -> 0.5 -> 0.2) for fireflies; ICESHOT mist layers for spray; a `disc_planar` with a scrolling emissive `caustic_strip` decal for lava (untested look).

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

local function buildSwamp(radius: number): Model
	local root = Kit.root("PoisonSwamp")
	-- Kit.surface needs a template built in Edit mode; this sketch assumes that. Spin speed: 240 is the sequence template's starting value (not judged on a close film); pick and film your own.
	local edge = Kit.mesh(root, "ring_flat", { Name = "Edge", Scale = radius, CFrame = CFrame.new(0, 0.05, 0),
		Loop = true, FadeIn = 1.2, FadeOut = 1.2, Spin = { 0, 240, 0 } })
	Kit.surface(edge, { Texture = T.energy_strip, Color = "#7dff3a", Emissive = 5 })
	local floor = Kit.attachment(root.PrimaryPart, "Floor", CFrame.new(0, 0.1, 0))
	for i = 1, 3 do
		Kit.emitter(floor, { Name = "Disc" .. i, Texture = T.ring_expand_4x4, Flipbook = "4x4", FlipMode = "Random", Loop = true,
			Rate = 0.8, Life = { 1.2, 1.6 }, Orientation = "VelocityPerpendicular", Speed = 0.01,
			Size = { { 0, 0 }, { 1, radius * 2 * (0.5 + i * 0.15) } }, Transparency = { { 0, 0.85 }, { 1, 1 } },
			Color = "#56c93a", LE = 0.5, Brightness = 1, ZOffset = 0.001 * i })
	end
	Kit.emitter(floor, { Name = "Haze", Texture = T.smoke_puff_8x8, Flipbook = "8x8", Loop = true, FlipFps = 2, Rate = 6,
		Life = 2, Shape = "Disc", Speed = 0.5, Size = { { 0, radius * 0.4 }, { 1, radius * 0.7 } },
		Transparency = { { 0, 1 }, { 0.3, 0.6 }, { 1, 1 } }, Color = "#123d0e", LE = -5, Brightness = 50, ZOffset = -2, Tier = 2 })
	local vol = Kit.carrier(root, "Volume", CFrame.new(0, 2, 0), Vector3.new(radius * 1.6, 3, radius * 1.6))
	Kit.emitter(vol, { Name = "Bubbles", Texture = T.bubble, Loop = true, Rate = 8, Life = 2, Shape = "Box",
		Speed = 0.5, Accel = Vector3.new(0, 2, 0), Size = { { 0, 0.2 }, { 0.486, 0.4 }, { 0.5, 1.1 }, { 0.512, 0 }, { 1, 0 } },
		Color = "#a8ff7a", LE = 1, Brightness = 2, ZOffset = -2, Tier = 3 })
	Kit.light(floor, { Name = "Tint", Color = "#56c93a", Range = radius * 1.5, Brightness = 0.6, Loop = true })
	return root
end

local function buildPop(): Model
	local root = Kit.root("SwampPop")
	Kit.emitter(Kit.attachment(root.PrimaryPart, "A"), { Name = "Pop", Texture = T.water_splash_4x4, Flipbook = "4x4",
		Count = 1, Life = 0.4, Size = 2.5, Color = "#7dff3a", LE = 0.5, Brightness = 2 })
	return root
end

local swamp, pop = buildSwamp(14), buildPop()
local function startSwamp(cf: CFrame, radius: number)
	swamp.Parent = Kit.container(); swamp:PivotTo(cf)
	local h = Kit.loop(swamp, { quality = Kit.quality })
	local alive = true
	for _, period in ipairs({ 5, 8 }) do -- co-prime accent timers (CARNAGE)
		task.spawn(function()
			while alive do
				task.wait(period)
				local r, a = math.random() * radius * 0.8, math.random() * math.pi * 2
				Kit.spawn(pop, cf * CFrame.new(math.cos(a) * r, 0.2, math.sin(a) * r))
			end
		end)
	end
	return function() alive = false; h:Stop() end
end
```
The bubble size keys borrow the timing of AQUA-PART's mid-life pop (0.486 -> 0.512 of life) but end at 0 so the bubble is gone after it pops (AQUA-PART keeps 0.31; proposal). The volume carrier is a separate anchored part, which is fine here because the swamp never moves.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Environment as bright as attacks | players and hits lost in the zone (CARNAGE) | lower Brightness and opacity; faint boundary (0.894) |
| Hazard edge not matching damage | players take damage outside the visible edge | boundary radius = gameplay radius |
| Visible loop seam or pulse | mechanical heartbeat every few seconds | overlapping lives, random-start flipbooks, co-prime accents |
| Thousands of tiny specks | grey noise, blown white (POWER-DROP) | fewer, larger, shaped elements |
| Duplicated blob emitters | flat mush with no shape (TOXIC) | one texture per role, distinct shapes |
| Stacked floor discs at equal ZOffset | flicker | +0.001 per layer |
| Haze too thick | feet and ground attacks hidden (MONARCH) | haze only at the edge or below 0.6 opacity |
| No distance plan | cost paid for an effect that is a few pixels | lower quality beyond 60 / 120 studs; stop when no one is near |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Boundary | edge readable at 60 studs and matches the gameplay radius | Shape and silhouette |
| Hierarchy | a player attack inside the zone is still the brightest thing | Artistic direction |
| Continuity | no visible loop or pulse over 40 s of footage | Motion |
| Floor | no z-fighting in the disc stack; light pool tints the floor | Layering and depth |
| Colour | one zone hue, clear of team and attack colours | Colour and lighting |
| Start / stop | fades in over one lifetime; no pop when streamed in | Timing and impact |
| Texture | shaped elements (rings, bubbles, smoke), no blob mush | Texture and mesh quality |
| Cost | alive count inside the aura band (300-900) per zone at quality 3; measured with `Kit.estimate` | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `vortexes.md` | a storm hazard is a tangent-carrier ring left running |
| `dark-energy.md`, `fire.md`, `ice.md`, `water.md` | zone theme: palette and motion per element |
| `healing.md` | a healing shrine is a heal zone that never stops |
| `portals.md` | a permanent portal is an environmental loop |
| `ground-impacts.md` | a hit inside the zone keeps its own brighter flash; the zone does not react except by optional accent |
| `ultimates.md`, `cinematic-sequences.md` | a boss arena switches its environment on as the last step of an intro |
