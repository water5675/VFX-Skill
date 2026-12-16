# Fire

**Start from (1.2.0):** `../craft/recipes/explosion.md` (cloud bodies, embers, smoke) and `../craft/recipes/aura.md` (flame tongues). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "a fireball", "flaming fist", "fire aura / burning body", "meteor tail", "fire breath burst", "blue soul fire", "torch or brazier flame", "the ground catches fire".

Not this file: the moving carrier and its hit detection (`projectiles.md`), the fireball's detonation (`explosions.md`, `projectile-impacts.md`), a body-wide aura structure in general (`auras.md`). Load this file for what makes the pixels read as fire.

## What the player must read
- **Gameplay need:** where the heat is (the hurt zone or the travelling body) and which way it is going. Fire must look dangerous at a glance, so the shape and the value ladder matter more than detail.
- **Camera distance:** projectiles are judged side-on at 40-160 studs (FIREBALL s11-s13, 1 stud = 0.9-1.6 px); fist and body fire at 7-25 studs (LQ sheets, close 7-17).
- **The one thing:** a pale hot core inside a saturated orange band with ragged tips that rise, and darker red/black at the edge. If only one layer survives at range, it is the pale-core-orange-rim blob.

## Reference evidence
| Key | What it shows for fire | Evidence |
|---|---|---|
| FIREBALL | locked toon body + unlocked spill = tail made by carrier motion; teeth-band "face"; staged entry 0.15 / 0.3 / 0.42 / 0.55 s; tail length per speed | `evidence/ref/FIREBALL/s12_moving_-Z_chase.jpg`, `s11_moving_-Z_100_studs_s_side.jpg`, `s13_moving_-Z_160_studs_s_side.jpg`, `s12_moving_-Z_40_studs_s_side.jpg`, `r12_wide_startup.jpg`, `r12_wide_shutdown.jpg`, `r12_wide_steady.jpg` (floor cut) |
| MAINEXP | fire burst: one blob-to-ring flipbook does the phase change; opaque to 55 % of life; white smoke at Brightness 0 reads dark grey | `evidence/ref/MAINEXP/b03_wide_steady.jpg`, `b04_side_steady.jpg` |
| LQ-SAIYAN | rolling body flame from 2 emitters at rate 200, life 0.2-0.5, accel (0,475,0), drag 10; LE -5 and LE 1 pair with the same keys | `evidence/ref/LQ-SAIYAN/b26_close_steady.jpg`, `b26_wide_startup.jpg` |
| LQ-FIREFIST | hand stack: same smoke flipbooks at LE -1 / -3 / -5, Br 60, ramp #FFC69E > #FF965A > #FF5A28 > #FF0000, black copy living 0.8 s (sheets poorly framed) | `evidence/ref/LQ-FIREFIST/b37_close_steady.jpg` |
| LQ-RAINBFLAME | one 3-layer kit on all 14 limbs; colour keys hot at birth, red at death; LE -14 / Br 25 saturation lock; blue birth keys never read | `evidence/ref/LQ-RAINBFLAME/b32_close_steady.jpg` |
| LQ-FLAMECROWN | counter-scrolling ring beams (curve +-2.4, speed +-3); failure: one hue #FF3714 on 18 emitters saturates to flat orange | `evidence/ref/LQ-FLAMECROWN/b36_close_steady.jpg` |
| MONARCH-FLAMES | big crescent sprites at LE -3 to -40 keep a dark red rim around white cores on the sky | `evidence/ref/MONARCH-FLAMES/b16_close_steady.jpg` |
| LQ-PUMPK | black smoke (#000000, LE 0) + ember stack LE -1/-3/-5 Br 60 | `evidence/ref/LQ-PUMPK/b31_close_steady.jpg` |
| LQ-REDHEARTFIRE, LQ-BLAZINGPINKHEART | failure: 61 emitters at rate 5 per part, one hue, no dark: thin and detached | `evidence/ref/LQ-REDHEARTFIRE/b31_close_steady.jpg`, `evidence/ref/LQ-BLAZINGPINKHEART/b37_wide_steady.jpg` |
| BLEND | LightEmission x Brightness chart on sky: LE -5 at Br 30 = orange core with dark rim; LE 1-2 at Br 30 = white | `evidence/ref/BLEND/s14_sky_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg` |

Full numbers: `../references/studies/fireball_study.md`, `../references/layers/FIREBALL.md`, `../references/effects/LQ-SAIYAN.md`, `../references/effects/MAINEXP.md`.

## Construction principles
1. **Value ladder, hot to cold over life.** Colour keys go pale at birth to red at death: #FFC69E > #FF965A > #FF5A28 > #FF0000 (FIREFIST, SAIYAN puffs), #ff5c1c at 0.635 -> #ff0000 (RAINBFLAME). The pale core comes from overlap and Brightness, not from white keys. A darker character layer (#a13300 teeth band on #ff5429 disc, FIREBALL) gives the body a face.
2. **Hold saturation with negative LightEmission.** Flame bodies at LE -1 to -5 with Brightness 25-60 (FIREFIST, PUMPK, SAIYAN, KURAMA), up to LE -14 / Br 25 (RAINBFLAME). BLEND chart: LE -5 / Br 30 keeps an orange core and a dark rim on the sky; LE 1 at Br 15-60 blows SAIYAN's puffs into a flat white lump. Rule: at most one LE 1 layer (glow or spark), flame bodies LE <= 0.2.
3. **Fire rises in world space.** Upward acceleration on everything unlocked: 475 with drag 10 for a rolling roar (SAIYAN), 18.6 for lazy licks (FIREFIST), 8.25 for smoke (FIREFIST torso). Licks use VelocityParallel so the sprite stretches along its motion (SAIYAN, FIREBALL Fire32).
4. **Shape from toon flipbooks, not soft dots.** Readable silhouettes come from flame-tongue and burst flipbooks at 0.9x the body (Fire32 20 +-5 on a 22.8 part) and spikes with Squash 1.2 -> 3 (FIREBALL Upwards impact). Soft glows only for bloom.
5. **Tail = carrier speed x particle life.** Lock the body (disc, flame mass, band, ring flare), leave spill, swooshes, spikes and glow in world space. Visible tail ~ speed x 0.15-0.3 s; keep speed / rate <= 3 studs or the tail beads (160 studs/s at rate 20 = 8-stud gaps, `evidence/ref/FIREBALL/s13_moving_-Z_160_studs_s_side.jpg`).
6. **Smoke is the dark partner.** A #000000 copy of the flame texture with a longer life (0.8 s vs 0.1-0.5 s, FIREFIST; PUMPK) or a white smoke at Brightness 0 (MAINEXP, reads dark grey) sits behind (ZOffset -1 to -2).
7. **Bloom without blowout.** One huge faint glow: Spec19 79 -> 92 studs (3.5-4x the body), transparency 0.8 -> 1, rate 5, unlocked (FIREBALL).
8. **Keep it off the floor.** Camera-facing sprites are cut flat by the ground (`evidence/ref/FIREBALL/r12_wide_steady.jpg` 0.61-0.74 s). Centre at least 0.8x the flame-mass diameter above any walkable surface, or hand off to an impact before touching.
9. **Density per limb.** Body fire needs real rate on the carrier that reads: SAIYAN 200/s on 2 emitters reads, REDHEARTFIRE 5/s on 61 emitters does not.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 16879789169 | soft glow: round soft blob (wall 02 r3 c4) | PE | none | 1 | 1 | 7.3 | FC VPerp | FIREBALL, LQ-FIREFIST, LQ-PUMPK, LQ-RAINBFLAME |
| 14066311352 | spark / dot cluster: 8x8 grid of tiny ticks/dots (wall 01 r1 c1) | PE | 4x4, 8x8 OneShot | 0 | 15 | 1.4 | FC VPar | LQ-BLAZINGPINKHEART, LQ-REDHEARTFIRE, MONARCH-FLAMES |
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | LQ-FIREFIST, LQ-PUMPK, LQ-SAIYAN |
| 71361577926659 | other: 4x4 heart flipbook, outline hearts pink (wall 01 r4 c1) | PE | 4x4 OneShot | 1 | 4 | 0.3 | FC | LQ-BLAZINGPINKHEART, LQ-REDHEARTFIRE |
| 16867567145 | flame flipbook: 4x4 white jagged splash / flame frames (wall 01 r4 c5) | PE | 4x4 OneShot | -1 NEG(30) | 25 | 0.8 | VPar | LQ-BLAZINGPINKHEART, LQ-REDHEARTFIRE |
| 93312079157280 | flame flipbook: 4x4 white jagged peaks (wall 03 r4 c2) | PE | 4x4 OneShot | -1 NEG(8) | 13 | 1.3 | FCWU | LQ-FIREFIST, LQ-PUMPK |
| 15333825012 | smoke flipbook: 4x4 faint dark wisps (wall 03 r4 c3) | PE | 4x4 OneShot | -3 NEG(6) | 60 | 2.1 | FC | LQ-FIREFIST, LQ-PUMPK |
| 12110213243 | not labelled (wall 07 r2 c3) | PE | 4x4 OneShot | 0 | 25 | 1.3 | FCWU VPar | LQ-FIREFIST, LQ-PUMPK |
| 115257157082446 | not labelled (wall 08 r1 c3) | PE | 4x4 OneShot | -0.50 NEG(2) | 27.5 | 1.6 | FC VPerp | LQ-FIREFIST, LQ-PUMPK |
| 16860307403 | smoke flipbook: 4x4 ragged ring / ellipse blobs (wall 10 r4 c2) | PE | 4x4 OneShot | 0.20 | 5 | 23.6 | VPar | FIREBALL, MAINEXP |
| 9997556038 | not labelled (wall 11 r2 c4) | PE | none | -1 NEG(2) | 25 | 0.3 | FC | LQ-BLAZINGPINKHEART, LQ-REDHEARTFIRE |
| 117243679200566 | not labelled (wall 11 r4 c3) | PE | 8x8 Loop @25-64 | 0 | 1 | 3.7 | FCWU | LQ-FIREFIST, LQ-PUMPK |
| 17006081258 | not labelled (wall 14 r3 c1) | PE | 4x4 Loop @25-40 | 0 | 10 | 1.2 | FC | LQ-FIREFIST, LQ-PUMPK |
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | MAINEXP |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Body disc | emitter, FacingCamera, locked | carrier attachment, local | `hard_glow` | size 0.5x D, rate 5, life 0.5, LE 0, Br 5, ZOffset -1 (FIREBALL Filled circle) | 1 |
| Flame mass | emitter flipbook, VelocityParallel, locked | same | `flame_toon_4x4` | size 0.9x D +-25 %, rate 20, life 0.5-1, LE 0.2, Br 5, rot +-360 (Fire32 #2) | 1 |
| Character band | flipbook, darker hue, locked | same | `spike_ring_4x4` (proposal: our closest to the teeth band) | size 0.7x D, colour #a13300, rate 5, life 0.5 (3D Circle) | 2 |
| Spill / tail | emitter, unlocked | same attachment, world space | `flame_toon_4x4` or `flame_8x8` | grows 0.2x -> 0.9x D, life 0.5-1, rate >= speed / 3, opaque first half (study recipe 3) | 1 |
| Spikes | burst flipbook with Squash, unlocked | same | `fire_burst_radial_4x4` | life 0.3-0.4, rate 40, Squash 1.2 -> 3, ZOffset -2 (Upwards impact 3) | 2 |
| Swooshes | VelocityPerpendicular, unlocked | same | `wind_wisp_4x4` | size 0 -> 1.5x D, rot speed 360, rate 20, LE 0.2 (Wind39) | 3 |
| Smoke | #000000 copy, unlocked, rises | same | `smoke_puff_8x8` | life 0.8-2, LE 0, Br 1-5, accel (0,8,0), ZOffset -2 (FIREFIST, PUMPK) | 2 |
| Embers | small dots, unlocked, rise | same | `ember_dots`, `sparks_sheet_4x4` | rate 15, speed <= 9.4, accel (0,37.7,0), Br 25 (FIREFIST sparks) | 3 |
| Bloom | soft glow, unlocked | same | `soft_glow` | 3.5-4x D, transparency 0.8 -> 1, rate 5, Br 5 (Spec19) | 2 |
| Trail | Trail between 2 attachments perpendicular to travel | carrier, +-0.75x D on X | `trail_flame` | life 0.5, WidthScale 1 -> 0, transparency 0 -> 1 by 0.7 (FIREBALL trail) | 2 |
| Light | PointLight, warm | carrier | none | proposal: range ~1.5x D, Brightness 1-5 (ORB light rule; TIMEKILLINGA 3 lights Br 5 range 5 #ff6b26 make a floor pool) | 2 |
| Ground scorch | flat emitter (VelocityPerpendicular) or `disc_planar` mesh + Decal | impact point | `scorch_decal` (weak: soft) | only for fire that touches ground; proposal | 3 |

## Timing
| Phase | Values (source) |
|---|---|
| Entry of a persistent fire body | nothing at 0.02 s; small blob 0.15 s; disc + spikes 0.3 s; band 0.42 s; full read 0.55 s (FIREBALL r12/r12x, screen clock). Glow and disc lead, character band last. |
| Body flame aura entry | first flame 0.15 s, full 0.4-0.55 s (SAIYAN b26 startup) |
| Steady | no pulse; flicker from 0.1-0.75 s lifetimes overlapping (all fire refs) |
| Exit | band fades 0.25-0.36 s, bare disc 0.4 s, gone 0.5 s, specks to 0.73-0.83 s (FIREBALL). Body flames gone by 0.3 s (SAIYAN), 0.7-0.9 s (FIREFIST). Band leaves first. |
| Tail after a stop | gone in 0.15-0.2 s (FIREBALL, weak); target >= 0.3 s fade or a same-frame hand-off to an impact |
| Burst fire (MAINEXP) | flash 0-0.15 s; fireball solid to 0.27 s (opaque until 55 % of 0.5 s); ring 0.15-0.25 s; stars to 1.2 s; smoke observed gone 1.6-2.1 s |
| Lifetimes | flames 0.2-0.75 s; embers 0.75-1.15 s; smoke 0.8-2 s |

## Worked authoring decision
**Request:** "a fireball the player throws across an arena; others must dodge it."
- **Gameplay need:** direction, speed and the body's hurt radius readable side-on at 60-120 studs, and an unmistakable end.
- **Technique:** FIREBALL structure: locked body (disc, flame mass, band), unlocked spill + spikes + glow, Trail perpendicular to travel; the carrier is moved by `Kit.projectile` (FIREBALL had no mover; the study moved it with a script). A hit hands off to `explosions.md` on the same frame.
- **Anchor / space:** one Model root; `Kit.projectile` turns it with `CFrame.lookAt`, so -Z is forward and the Trail attachments go on +-X (FIREBALL's attachments were on X, which collapses the ribbon for X travel).
- **Cue timing:** start the loop at cast so the 0.55 s staged entry overlaps the throw wind-up; launch; `onHit`: `Stop()` the loop and spawn the impact in the same frame; body leaves by its lifetimes (0.5 s), spill by 1 s.
- **What the player reads at 100 studs/s:** a pale ball with orange flame tail about 1.4 ball widths long (`evidence/ref/FIREBALL/s11_moving_-Z_100_studs_s_side.jpg`); at 40-60 studs/s almost no tail (`evidence/ref/FIREBALL/s12_moving_-Z_40_studs_s_side.jpg`), so slow throws need a longer spill.
- **Inputs:** `speed` (tail length ~ speed x 0.15-0.3 s; above 100 studs/s raise spill Rate so speed / rate <= 3); spill Transparency curve (opaque longer = longer solid tail); D (rescale with `Kit.rescale`); body LE (lower = darker rim, more saturated); hue (`Kit.retint`, see Adaptations).
- **When another technique fits better:** instant or very fast shots (> ~200 studs/s) read better as hit-scan, muzzle and impact on one cue (ICESHOT pattern, `ice.md`); a continuous stream of fire is a Beam (`beams.md`) with `flame_strip`; seen only from ahead or behind, add a forward streak (VelocityParallel) because the tail is hidden (FIREBALL from ahead/behind sheets).

## Adaptations
- **Tested (reference): speed.** The same FIREBALL was filmed static and at 40 / 60 / 100 / 160 studs/s on +-Z and +-Y: footprint 50-60 / 52-63 / 57-66 / 69-77 / 82-100 studs, tail 0.4 / 0.5 / 1.4 / 2 ball widths, beaded at 160 (`s11`-`s13` sheets, fireball_study section 4).
- **Tested (reference): recolour of a fire kit.** The hand stack (13013256540 / 15333825012 flipbooks, LE -1/-3/-5, Br 60) appears orange in LQ-FIREFIST and LQ-PUMPK and as violet dark fire in LQ-DARKROGER (#7B39FF, ramp to #000000); MONARCH-FLAMES -> MONARCH-DAGGER remaps only colour keys red -> blue and keeps value per layer (`evidence/ref/MONARCH-DAGGER/b16_close_steady.jpg`). Blue loses hue contrast against the sky and relies on the dark rim.
- **Proposed (untested): blue or soul fire** with `Kit.retint(root, Kit.hueShift(h))`: note `hueShift` sets an absolute hue; rebalance Brightness by luminance (ARZIE-BLUE needed more, x1.7 clipped the core, ice_arzie_study rule 6).
- **Proposed (untested): fire wall / burning ground.** Nearest evidence: SAIYAN feet-level flames (rate 200, accel 475) and FLAMECROWN ring beams. Build a row of carriers with the SAIYAN pair plus a flat `flame_strip` Beam; test floor clipping and readability on a light floor.
- **No direct example:** torch / campfire (static ground fire). Nearest: SAIYAN body flames at feet level. Still needs testing: flame height vs rate, smoke column, light pool.

## Build sketch with VFXKit
Sketch, not yet run in Studio. Uses only functions and spec keys that exist in `VFXKit.luau`.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T
local D = 12 -- flame-mass diameter in studs

local function buildFireball(): Model
	local root = Kit.root("Fireball")
	local c = root.PrimaryPart
	local a = Kit.attachment(c, "Core")
	-- locked body (defines the shape and face)
	Kit.emitter(a, { Name = "Disc", Texture = T.hard_glow, Loop = true, Locked = true, Rate = 5, Life = 0.5,
		Size = 0.5 * D, Color = "#ff5429", Brightness = 5, ZOffset = -1, Role = "primary" })
	Kit.emitter(a, { Name = "FlameMass", Texture = T.flame_toon_4x4, Flipbook = "4x4", Loop = true, Locked = true,
		Rate = 20, Life = { 0.5, 1 }, Size = { { 0, 0.9 * D, 0.22 * D } }, Rotation = { -360, 360 },
		Orientation = "VelocityParallel", Color = "#ff843d", LE = 0.2, Brightness = 5, ZOffset = -1.1, Role = "primary" })
	Kit.emitter(a, { Name = "Band", Texture = T.spike_ring_4x4, Flipbook = "4x4", Loop = true, Locked = true, Tier = 2,
		Rate = 5, Life = 0.5, Size = 0.7 * D, Color = "#a13300", Brightness = 5, Role = "primary" })
	-- world-space spill: the tail comes from carrier motion x lifetime
	Kit.emitter(a, { Name = "Spill", Texture = T.flame_toon_4x4, Flipbook = "4x4", Loop = true, Rate = 40, Life = { 0.5, 1 },
		Size = { { 0, 0.2 * D }, { 1, 0.9 * D } }, Transparency = { { 0, 0 }, { 0.5, 0.25 }, { 1, 1 } },
		Color = { { 0, "#ffc69e" }, { 0.4, "#ff965a" }, { 0.7, "#ff5a28" }, { 1, "#a13300" } },
		Rotation = { -360, 360 }, Accel = Vector3.new(0, 6, 0), Brightness = 5, ZOffset = -1, Role = "secondary" })
	Kit.emitter(a, { Name = "Spikes", Texture = T.fire_burst_radial_4x4, Flipbook = "4x4", Loop = true, Tier = 2,
		Rate = 40, Life = { 0.3, 0.4 }, Size = 1.1 * D, Squash = { { 0, 1.2 }, { 1, 3 } }, Rotation = { -360, 360 },
		Transparency = { { 0, 0 }, { 0.79, 0 }, { 1, 1 } }, Orientation = "VelocityParallel", Color = "#ff7834", Brightness = 5, ZOffset = -2 })
	Kit.emitter(a, { Name = "Smoke", Texture = T.smoke_puff_8x8, Flipbook = "8x8", Loop = true, Tier = 2, Rate = 10, Life = { 0.8, 1.2 },
		Size = { { 0, 0.3 * D }, { 1, 0.8 * D } }, Transparency = { { 0, 1 }, { 0.2, 0.4 }, { 1, 1 } },
		Color = "#000000", Brightness = 1, Accel = Vector3.new(0, 8, 0), ZOffset = -2, Role = "residue" })
	Kit.emitter(a, { Name = "Bloom", Texture = T.soft_glow, Loop = true, Rate = 5, Life = 1, Size = 3.5 * D,
		Transparency = { { 0, 0.8 }, { 1, 1 } }, Color = "#ff5100", Brightness = 5, ZOffset = -1.1 })
	local t0 = Kit.attachment(c, "TrailL", CFrame.new(-0.75 * D, 0, 0))
	local t1 = Kit.attachment(c, "TrailR", CFrame.new(0.75 * D, 0, 0))
	Kit.trail(c, t0, t1, { Texture = T.trail_flame, Loop = true, Life = 0.5, Width = { { 0, 1 }, { 1, 0 } },
		Transparency = { { 0, 0 }, { 0.7, 1 }, { 1, 1 } }, Color = "#ff9a41", Brightness = 5, FaceCamera = true })
	Kit.light(a, { Color = "#ff7a2a", Range = 1.5 * D, Peak = 3, In = 0.3, Out = 0.3, Loop = true })
	return root
end

local template = buildFireball()
local function throw(fromCf: CFrame, target: Vector3, onImpact)
	local fx = template:Clone()
	fx.Parent = Kit.container()
	fx:PivotTo(fromCf)
	local h = Kit.loop(fx, { onDone = function() fx:Destroy() end })
	Kit.projectile({ carrier = fx, from = fromCf.Position, to = target, speed = 100,
		onHit = function(pos, normal)
			h:Stop()                   -- body exits by lifetimes, spill hangs up to 1 s
			if onImpact then onImpact(pos, normal) end -- spawn the explosion on this frame
		end })
end
```

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Every layer additive LE 1 at high Brightness | a white-yellow lump with no flame detail (SAIYAN puffs Br 15-60, POWER-DROP) | flame bodies LE <= 0.2 or negative; one glow layer only |
| One colour key on every emitter | flat orange overlap, no depth (FLAMECROWN #FF3714 x18) | hot-to-red ramp over life + a darker character layer |
| Spreading the budget thinly over limbs | thin detached sprites (REDHEARTFIRE: 61 emitters at rate 5) | fewer emitters, real rate on the carrier that reads |
| Lifetimes under 0.75 s on every layer | flicker that never builds a body, abrupt exit (RAINBFLAME, SAIYAN) | body 0.5-1 s, smoke 0.8-2 s |
| Birth colour that differs from the body | colour never seen (RAINBFLAME blue keys last ~0.1 s) | put identity colours in the middle of life |
| Fire low over the floor | flames end on a straight line (FIREBALL r12 wide 0.61-0.74 s) | lift by 0.8x the flame diameter or add a contact layer |
| Spill rate too low for the speed | beaded dotted tail (160 studs/s, rate 20) | rate >= speed / 3 |
| Tail that stops dead | tail gone 0.15-0.2 s after a stop, nothing marks it | longer spill life or same-frame impact hand-off |
| Off-palette accent | the cool rainbow ring under FIREBALL reads as a different effect | keep accents in the warm family |
| No smoke / dark | fire floats as a sticker on bright sky | #000000 copy with longer life behind the flames |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Value ladder visible in a peak frame | pale core, orange body, red edge, black smoke all present | Colour and lighting |
| Holds on the sky | dark rim visible around the core on a sky backdrop (compare BLEND sky card) | Colour and lighting |
| Rises | unlocked flames and smoke drift up in a 1 s side sheet | Motion |
| Tail at speed | at the intended speed the tail is >= 1 ball width solid colour and has no gaps | Motion |
| Silhouette at gameplay distance | ragged-tipped blob distinct from a soft glow at 60-120 studs | Shape and silhouette |
| Entry / exit staged | entry 0.3-0.6 s glow-first; exit band-first, no pop | Timing and impact |
| Not white-clipped | core white area <= about a third of the body in the peak frame | Texture and mesh quality |
| Depth order | smoke behind (ZOffset -2), body -1, accents in front; no sorting flicker | Layering and depth |
| Floor | no straight cut line where flames meet the floor | Technical quality and optimisation |
| Budget | rate x life summed <= the aura band 400-900 for a persistent fire (auras_cross_study) | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `projectiles.md` | the fireball body here, the carrier and swept hit there |
| `explosions.md`, `projectile-impacts.md` | on `onHit`: stop the loop and spawn the burst in the same frame; spill and smoke keep hanging 0.5-1 s under the burst |
| `charge-ups.md` | start the fire body loop during the wind-up so its 0.55 s entry is done at release |
| `auras.md` | body fire is an aura with the FIREFIST / SAIYAN layer kit per limb |
| `dark-energy.md` | dark fire = the same stack recoloured to violet with a ramp ending #000000 (DARKROGER) |
| `ground-impacts.md` | scorch decal and floor flames after a landing |
| `combining-categories.md` | palette and budget split when fire is one phase of a bigger ability |
