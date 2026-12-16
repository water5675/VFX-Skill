# Dark energy

**Start from (1.2.0):** `../craft/recipes/slash.md` (ink partners, violet ladder) and `../craft/recipes/orb.md` (navy halo). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "void / shadow magic", "dark aura", "corruption smoke", "black hole", "summoning from the shadows (arise)", "evil purple blast", "ink tendrils", "a black storm on the ground".

Not this file: the swirl mechanics of a dark storm (`vortexes.md`), the detonation choreography (`explosions.md`), the general persistent-aura structure (`auras.md`).

## What the player must read
- **Gameplay need:** threat and weight. Dark energy is the one category where the darkness itself is the shape: the player reads a black mass with a coloured edge, not a glow.
- **Camera distance:** ground blasts at 31 studs (ARZIE r02 close), storms at 36 (VOIDSTORM r13), auras at 7-25.
- **The one thing:** a black or near-black body with a saturated violet (or red / teal) rim and a few tiny bright sparks. Without the black body it becomes ordinary purple magic.

## Reference evidence
| Key | What it shows for dark energy | Evidence |
|---|---|---|
| VOIDSTORM | darkness is the shape: cloud layers LE -0.25 to -0.9 with colour keys starting #000000, Brightness 2.5-6.7; 41 % of layers negative LE; sparkle from thin dust sheets at Br 95-120; loses its silhouette on a black backdrop | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`, `r13_close_steady.jpg`, `r14_side_bg_dark_steady.jpg` |
| ARZIE-PURPLE | ground dark blast: 17 bright layers each with a "darker one" twin (same texture, motion, size; #150a2b, LE 0, Br 1); LE 0 + Br 7 keeps violet saturated; ends on one readable sprite | `evidence/ref/ARZIE-PURPLE/r02_close_slow.jpg`, `r02_close_slow_peak.jpg`, `r02_wide.jpg` |
| ARZIE-BLUE | the same blast hue-rotated -30 deg, Brightness 7 -> 12 | `evidence/ref/ARZIE-BLUE/r02_close_slow.jpg` |
| LOVE-SKILL | 103 of 292 layers negative LE; black twins under rings and sparks; #000000 smoke tail; fails on black (r07) | `evidence/ref/LOVE-SKILL/s07_impact_all_bands.jpg`, `s07_impact_all_bands_dark.jpg` |
| LQ-DARKROGER | violet fire stack LE -5 / -3 at Br 60, flame ramp #6431FF -> #020106 -> #000000; emblem decal as black copy + coloured copy 0.1 ZOffset apart | `evidence/ref/LQ-DARKROGER/b38_close_steady.jpg` |
| LQ-BLINDOBSESSION | ink: every teal smoke has a #000000 copy at ZOffset -1; fill at LE -25, Br 50; colour sequence ending #000000 so the tail darkens; 3-6 s limb smoke | `evidence/ref/LQ-BLINDOBSESSION/b34_close_steady.jpg` |
| CARNAGE | value from Brightness (0.05-300) and LE -5 to -15 on one red hue; black copies | `evidence/ref/CARNAGE/b18_close_steady.jpg` |
| GALACTIC-AURA | focal black hole: #000000 sprite, LE 0, LightInfluence 1, ZOffset 1.1 over a glowing rim ring | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg` |
| LQ-SUSANOOARMS, LQ-PUMPK | black normal-blend smoke (#000000, LE 0) beside additive colour holds the shape on the sky | `evidence/ref/LQ-SUSANOOARMS/b25_close_steady.jpg`, `evidence/ref/LQ-PUMPK/b31_close_steady.jpg` |
| ORB | dark halo (LE -1 to -10) is what survives at 120 studs | `evidence/ref/ORB/s09_all_without_dark_halo.jpg`, `s10_gameplay_distance_120.jpg` |
| BLEND | LE -5 at Br 0.3 = a dark dot on the sky; LE -5 at Br 30 = coloured core with dark rim | `evidence/ref/BLEND/s14_sky_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg`, `s14_dark_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg` |

Full numbers: `../references/studies/voidstorm_vs_love.md`, `../references/studies/ice_arzie_study.md` (arzies), `../references/layers/VOIDSTORM.md`, `../references/effects/LQ-BLINDOBSESSION.md`.

## Construction principles
1. **Two ways to make black.** (a) Negative LightEmission on a coloured sprite: the lower the value and Brightness, the darker (BLEND: LE -5 at Br 0.3 is a dark dot; at Br 30 a coloured core with a dark rim). (b) A normal-blend #000000 sprite at LE 0, Br 0-5 (ARZIE twins, SUSANOO smoke, LOVE smoke). Use (a) for rims around colour, (b) for solid silhouette.
2. **Darkness as the body.** VOIDSTORM drops Brightness to 2.5-6.7 and starts every colour key at #000000: the black is the shape and the violet is the edge. Target a dark share of 35-41 % of layers (LOVE 35 %, VOIDSTORM 41 %).
3. **Twin every bright layer.** Same texture, motion and size, near-black hue (#150a2b) at LE 0, Br 1 (ARZIE); or a #000000 copy at ZOffset -1 (BLINDOBSESSION). The bright copy keeps LE 0 with Brightness 7 so violet stays saturated instead of washing white.
4. **Value plan:** black body (#000000-#110e13), deep mid (#2b1e35 -> #43395d), saturated highlight (#ad77ef, #c699ff), tiny white sparkle (VOIDSTORM). Darkest and most saturated next to each other (JOYBOY's dark-core lightning is the same idea).
5. **Sparkle in thin sheets.** Very bright (Br 95-128) dust and spark sheets over the dark bodies, never big bright sprites (voidstorm_vs_love rule 4).
6. **Motion: heavy and slow, or a sharp blast.** Persistent dark: long lives (VOIDSTORM 1.35-1.95 s, BLINDOBSESSION 3-6 s), flipbooks slowed (0.62 fps), gentle acceleration, curling. Blasts: flat ground flash, low violet mass 12-18 studs, black smoke and rocks thrown 5-8 studs up (ARZIE).
7. **Colour sequence ending in black** makes residue darken instead of fading pale (BLINDOBSESSION, DARKROGER flame ramp to #000000).
8. **Survive a black backdrop.** Dark energy loses its dark shapes on black (VOIDSTORM r14, LOVE r07). Keep a bright rim, sparkle and a coloured haze so the shape still reads on dark scenes; check both backdrops.
9. **Focal black point.** A tiny #000000 LightInfluence-1 sprite on top (ZOffset 1.1) of a rim ring gives a black-hole focal point that is the strongest value contrast in the frame (GALACTIC).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | LQ-BLINDOBSESSION, LQ-DARKROGER, LQ-PUMPK |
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
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | ARZIE-BLUE, ARZIE-PURPLE |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Dark body | negative-LE clouds, first key #000000 | body / ring carriers | `void_smoke_8x8`, `smoke_puff_8x8`, `cloud_soft` | LE -0.25 to -0.9, Br 2.5-6.7, life 1.35-1.95 (VOIDSTORM) | 1 |
| Solid black | normal-blend #000000 | same | `smoke_puff_8x8`, `toon_smoke_4x4` | LE 0, Br 0-5, life 1.5-2.5, size up to 22 (LOVE smoke) | 1 |
| Coloured edge | same textures, saturated hue | same | same | LE 0, Br 7 (ARZIE), or LE -3 to -5 at Br 25-60 (DARKROGER) | 1 |
| Twins | duplicate of each bright layer | same | same | #150a2b, LE 0, Br 1 (ARZIE) or #000000 at ZOffset -1 (BLIND) | 1 |
| Tendrils | one-shot growing tendrils | ground / body | `dark_tendril_4x4` | proposal: life 0.6-1.0 (texture design range) | 2 |
| Sparkle | thin bright dust | over the dark body | `dust_specks`, `ember_dots` | Br 95-120, LE 0.1-2, small sizes (VOIDSTORM) | 2 |
| Black-hole core | #000000 LI 1 sprite over a rim ring | focal point | `soft_glow` tinted #000000 + `ring_double` | size 0.4 core, rim 0.4 -> 0.75, ZOffset 1.1 / 1 (GALACTIC) | 2 |
| Ground flash | flat discs, VelocityPerpendicular, spread -12 | floor | `shockwave_ring`, `ring_expand_4x4` | life 0.12-0.7 (ARZIE ground layers) | 1 |
| Rocks | thrown, gravity | floor | `rock_chunks_2x2`, `debris_chunks_4x4` | speed 53-106, gravity -52.2, life to 2 s (ARZIE Rock6) | 2 |
| Callout sprite | one readable sprite outliving the blast | above the blast | your own emblem texture (no text on models in our library) | life 1.3, speed 25, drag 8, size 0 -> 4.95, collapse with Squash -1.54 (ARZIE "Arise") | 3 |
| Emblem | black copy + coloured copy 0.1 ZOffset apart | root attachment, VelocityPerpendicular | own emblem texture | size 4.05-4.25, rate 4 (DARKROGER) | 3 |
| Light | coloured PointLight | body | none | violet, range 8 (DARKROGER, BLIND) | 3 |

## Timing
| Use | Values (source) |
|---|---|
| Ground blast | core 0.005-0.02 s; flat ring 0.05-0.1 s; blast 0.12-0.4 s; callout from about 0.25 s, alone 0.8-1.13 s, thin line 1.29 s, gone 1.42 s (ARZIE r02 slow) |
| Persistent dark storm | startup: beams first frame, ring outline 0.3 s, full 1.4-1.6 s; shutdown particles gone 1.83 s; no pulse (VOIDSTORM) |
| Dark aura | flames shrink from about 0.3 s after shutdown, emblem lingers to 0.9 s, empty 1.1 s (DARKROGER); smoke gone 1.7 s (BLIND) |
| Residue | black smoke 2.7-3.7 s after a hit, clear 2.8 s after the cue (LOVE tail) |
| Retime rule | slower variant: lifetimes x2.66, flipbook rate / 2.65, Rate / 2.2-4 (LOVE -> VOIDSTORM) |

## Worked authoring decision
**Request:** "summon: a dark blast on the floor where the shadow soldiers will rise."
- **Gameplay need:** mark a spot on the ground with a clear, threatening event at 20-40 studs, readable on a bright map, short (under 1.5 s) so the summoned units take over.
- **Technique:** ARZIE structure: one attachment on the floor, all layers on one cue; flat ground flash (VelocityPerpendicular, spread -12), a low violet body of smoke flipbooks, black twins under every bright layer, thrown rocks, and one readable emblem sprite that outlives the blast.
- **Anchor / space:** a single world-space attachment at the floor point (spawn with `Kit.spawn(template, CFrame.new(hitPos))`); nothing follows a character.
- **Cue timing:** all at 0; order from lifetimes: ring 0.12-0.3 s, body 0.4-0.7 s, rocks to 2 s, emblem 1.3 s life collapsing by Squash.
- **What the player reads:** a pink-white ring flash on the floor around a dark core, a low violet blast 12-18 studs wide with black smoke and rocks, then the emblem alone. On the sky the twins keep the violet from washing out (LE 0 + Br 7).
- **Inputs:** body Brightness (7 = saturated; raising it whitens the core; blue needs about 12, ARZIE-BLUE), twin colour (darker = heavier), blast size, rock count and gravity (weight), emblem life (how long the spot stays marked).
- **When another technique fits better:** a lasting dark zone uses VOIDSTORM's always-on ring (`vortexes.md`); a dark aura on a character uses DARKROGER / BLINDOBSESSION limb stacks (`auras.md`); a dark projectile uses an ORB-like dark halo body (`energy-orbs.md`).

## Adaptations
- **Tested (reference): purple -> blue.** ARZIE-BLUE = ARZIE-PURPLE with 28 colours rotated -30 deg of hue at the same saturation and value, twins included, neutrals untouched, rock hand-set, Brightness 7 -> 12 on the bright layers (`evidence/ref/ARZIE-BLUE/r02_close_slow.jpg`). Result: core whiter (overshoot); the rule is "re-balance by luminance".
- **Tested (reference): bright burst -> dark storm.** VOIDSTORM reuses LOVE's 12-emitter carrier kit with Brightness about -7.7, first colour key -> #000000, LE clouds dimmed to Br 2.5-6.7 and lifetimes x2.66: the darkness becomes the shape (`evidence/ref/VOIDSTORM/r13_wide_steady.jpg` vs `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg`).
- **Tested (reference): fire stack -> dark fire.** DARKROGER reuses the FIREFIST hand stack (same textures, LE -5 / -3, Br 60) recoloured #7B39FF with a flame ramp ending #000000.
- **Proposed (untested): readable on black.** Add a dim violet haze (LE 1, Br 0.2-0.5) behind the black body and keep the Br 95-120 sparkle; test against VOIDSTORM's failure sheet `evidence/ref/VOIDSTORM/r14_side_bg_dark_steady.jpg`.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- bright layer + its dark twin (ARZIE rule): same texture, motion and size
local function pair(att: Attachment, s)
	local bright = table.clone(s)
	bright.Color, bright.LE, bright.Brightness = s.Color, 0, s.Brightness or 7
	Kit.emitter(att, bright)
	local dark = table.clone(s)
	dark.Name = s.Name .. "Dark"
	dark.Color, dark.LE, dark.Brightness, dark.ZOffset = "#150a2b", 0, 1, (s.ZOffset or 0) - 0.01
	Kit.emitter(att, dark)
end

local function buildDarkBlast(): Model
	local root = Kit.root("DarkBlast")
	local a = Kit.attachment(root.PrimaryPart, "Floor")
	pair(a, { Name = "RingFlash", Texture = T.shockwave_ring, Count = 2, Life = { 0.12, 0.3 },
		Size = { { 0, 2 }, { 1, 16 } }, Transparency = { { 0, 0 }, { 1, 1 } },
		Orientation = "VelocityPerpendicular", Speed = 0.5, Spread = -12, Color = "#d9a6ff" })
	pair(a, { Name = "Body", Texture = T.toon_smoke_4x4, Flipbook = "4x4", Count = 12, Life = { 0.4, 0.7 },
		Speed = { 30, 60 }, Drag = 5, Spread = { 80, 20 }, Size = { { 0, 3 }, { 1, 7 } },
		Transparency = { { 0, 0 }, { 0.6, 0.3 }, { 1, 1 } }, Color = "#973dff" })
	Kit.emitter(a, { Name = "BlackSmoke", Texture = T.smoke_puff_8x8, Flipbook = "8x8", Count = 6, Life = { 1, 1.8 },
		Speed = { 4, 10 }, Spread = 60, Accel = Vector3.new(0, 3, 0), Size = { { 0, 4 }, { 1, 10 } },
		Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = "#000000", Brightness = 1, ZOffset = -1, Role = "residue" })
	Kit.emitter(a, { Name = "Tendrils", Texture = T.dark_tendril_4x4, Flipbook = "4x4", Count = 4, Life = { 0.6, 1 },
		Orientation = "VelocityPerpendicular", Speed = 0.02, Size = { { 0, 8, 2 } }, Rotation = { -180, 180 },
		Color = { { 0, "#2b1e35" }, { 1, "#000000" } }, LE = -0.5, Brightness = 3, Tier = 2 })
	Kit.emitter(a, { Name = "Rocks", Texture = T.rock_chunks_2x2, Flipbook = "2x2", FlipMode = "Random", Count = 18,
		Life = { 1, 2 }, Speed = { 53, 106 }, Spread = { 35, 35 }, Accel = Vector3.new(0, -52.2, 0),
		Size = { { 0, 1.2 }, { 1, 0.8 } }, RotSpeed = { -200, 200 }, Color = "#6c5a8a", Brightness = 1, Tier = 2 })
	Kit.emitter(a, { Name = "Sparkle", Texture = T.dust_specks, Count = 10, Life = { 0.6, 1.2 }, Speed = { 10, 30 },
		Spread = 70, Drag = 4, Size = 3, Color = "#c699ff", LE = 1, Brightness = 100, Tier = 3 })
	return root
end
-- Kit.spawn(darkBlast, CFrame.new(floorPoint))
```

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Purple additive glow with no black | reads as generic magic, washes to lilac on the sky (LQ-ATOMIC) | black body or LE < 0 at low Brightness |
| Black only, no rim or sparkle | the effect disappears on dark maps (VOIDSTORM r14, LOVE r07) | coloured rim, dim haze, Br 95-120 sparkle |
| Dark and colour layers fighting in the same place | muddy knot (BLINDOBSESSION close, KURAMA) | separate by size and ZOffset: black behind and larger, colour in front and smaller |
| Big bright sprites as sparkle | blown-out patches over the dark | thin dust sheets at high Brightness, small sizes |
| Hue rotation without Brightness rebalance | blue variant reads darker, or core clips white at x1.7 | rebalance by luminance (ARZIE-BLUE) |
| Hard-edged black shapes | flat cut-outs (BINARY404 slab, DARKROGER emblem) | soft-edged smoke for bodies; hard shapes only as deliberate emblems |
| Readable callout too small | emblem lost in the wide view (ARZIE text 5 studs) | scale the callout to the camera distance |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Dark share | >= 30 % of layers are negative LE or black (LOVE 35 %, VOIDSTORM 41 %) | Colour and lighting |
| Silhouette on sky | a black / deep shape with a saturated edge on a bright sky sheet | Shape and silhouette |
| Survives black | still readable on a dark backdrop sheet (rim, haze, sparkle) | Colour and lighting |
| Value ladder | black, deep mid, saturated highlight, tiny white all present | Artistic direction |
| Motion weight | persistent dark moves slowly (lives >= 1.3 s); blasts throw rocks that fall | Motion |
| Timing | blast flash <= 0.1 s, body by 0.4-0.7 s, residue clears by about 2.8 s after a hit | Timing and impact |
| Depth | black twins just behind their bright copy; no z-fighting flicker | Layering and depth |
| Texture | smoke flipbooks with tendrils / holes, not flat discs | Texture and mesh quality |
| Cost | persistent dark storm budget in line with VOIDSTORM (about 3,370 alive is the ceiling seen; auras 400-900) | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `vortexes.md` | dark storm = this palette on a tangent carrier ring (VOIDSTORM) |
| `lightning.md` | bolts are the only bright points inside the dark body |
| `explosions.md` | dark tail after a bright hit: black smoke 2.7-3.7 s (LOVE) |
| `auras.md` | dark aura = black smoke per limb + coloured stack (SUSANOO, DARKROGER) |
| `energy-orbs.md`, `portals.md` | the dark halo / black-hole core is the backing of orbs and portal interiors |
| `holy-energy.md` | opposite value plan; a light-vs-dark clash keeps each side's own ladder |
