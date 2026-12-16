# Ground impacts

**Start from (1.2.0):** `../craft/recipes/explosion.md` (floor layers, edge on R, shock front) and `../craft/recipes/orb.md` (floor seal). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "ground slam that cracks the floor", "hero landing shockwave", "fist punches the ground, rocks fly", "stomp AoE ring", "dark energy erupts from the floor", "meteor touchdown marker".

Not this file: an airborne blast with no floor contact (`explosions.md`), a projectile hitting a wall or enemy (`projectile-impacts.md`), a persistent floor ring under a character (`auras.md`).

## What the player must read
- **Gameplay need:** the AoE footprint (where and how wide the damage reached) and the moment of contact. The ring on the floor is the hit box made visible.
- **Camera distance:** 20-60 studs, usually from above-behind; ARZIE was filmed at 31 studs (close) and wide.
- **The one thing:** a flat ring flash lying on the floor around a dark core, expanding to the AoE radius in under 0.1 s. Height (smoke, rocks) is secondary and must not hide the ring.

## Reference evidence
| Key | What it shows for ground impacts | Evidence |
|---|---|---|
| ARZIE-PURPLE | 35 layers on one attachment, all fired at once: flat ring flash (VelocityPerpendicular, spread -12), low 12-18 stud violet blast, 18 rocks thrown 5-8 studs up, a dark twin under every bright layer, one readable sprite that outlives the blast | `evidence/ref/ARZIE-PURPLE/r02_close_slow.jpg`, `r02_close_slow_peak.jpg`, `r02_wide.jpg` |
| ARZIE-BLUE | the same blast recoloured by hue rotation (-30 deg), Brightness 7 -> 12 | `evidence/ref/ARZIE-BLUE/r02_close_slow.jpg` |
| LOVE-SKILL | the hit fired near the floor: thin base ring at +0.1 s, grey ground smoke that reads as flat blobs on a grey floor (weak point), rocks drifting outward | `evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`, `r06_side.jpg` |
| CARNAGE | 17 flat rings stacked with ZOffset steps 0.001-0.015 so coplanar discs never fight | `evidence/ref/CARNAGE/b17_wide_steady.jpg` |
| ORB, FIREBALL | what goes wrong at the floor: camera-facing sprites cut on a straight line, positive-ZOffset sparks leak under it | `evidence/ref/ORB/s10_ground_intersection_low_close.jpg`, `evidence/ref/FIREBALL/r12_wide_steady.jpg` |
| tests | flat `ring_flat` mesh with a scrolling emissive Decal (a code-path test: it shows straight stripes, not a ring look), growing 0.2 -> 1 over 0.5 s on the floor | `evidence/tests/KIT-SELFTEST/k01_close_slow_0_25x.jpg` |

Numbers: `../references/layers/ARZIE-PURPLE.md`, `../references/effects/ARZIE-PURPLE.md`, `../references/studies/ice_arzie_study.md`.

## Construction principles
1. **The floor ring is the primary shape.** Lay it flat: VelocityPerpendicular, emission Top, speed ~0.001 (ARZIE Circle7) or small upward speed 4.9-9.9 with drag 12 and spread -12 (ARZIE disc layers). It reads from every elevated camera and states the radius.
2. **Size the ring to the AoE, on film.** ARZIE's Circle7 grows 0 -> 22.8 (+-9.5) over 0.4-0.7 s; its disc layers 0 -> 14.1 (+-5.9) in 0.12-0.6 s. A sprite's `Size` is its half-width (measured: Size 10 draws a 20-stud quad, `evidence/tests/SIZE/size_quad_vs_bars_top.jpg`), so a ring drawn to the edge of its texture has a radius equal to its Size, and a ring that stops at fraction f of the half-image has radius f x Size. Still put a marker at the gameplay radius and match the ring edge to it in a capture. A `disc_planar` mesh is sized exactly: Scale R = R studs radius (the ring edge sits where the drawing puts it, so check it on film).
3. **Keep the blast low.** ARZIE's body is 12-18 studs wide and only a few studs tall; rocks reach 5-8 studs. A ground impact is wider than tall; a dome of smoke turns it into an explosion.
4. **Dark twin under every bright layer.** ARZIE: 17 twins with the same texture, motion and size, LE 0, Br 1, #150a2b. On a pale floor the twins carry the shape.
5. **LE 0 + high Brightness keeps hue on bright floors.** ARZIE's bright layers are LE 0 at Br 7: the violet stays saturated on the grey floor instead of washing white.
6. **Gravity on debris, drag on smoke.** Rocks: speed 53-106, gravity -52.2, life 0.4-2, size 1.5 -> 0 (ARZIE Rock6). Smoke: speed 30-60, drag 5.
7. **Cover the floor line.** Camera-facing sprites centred at floor level are cut straight by the floor (ORB, FIREBALL). Put the volume emitters 1-2 studs above the contact point (ARZIE's attachment is at y 2 in a Baseplate place) and let flat layers cover the contact. No positive-ZOffset sparks spawned below floor level.
8. **Stack coplanar rings with ZOffset steps of 0.001** (CARNAGE) so two flat discs never z-fight.
9. **End on one readable element.** ARZIE ends on a single sprite that outlives the blast by 0.5 s (its text, life 1.3 s). For a crater, the equivalent is a crack decal that stays after the smoke clears (proposal).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | ARZIE-BLUE, ARZIE-PURPLE |
| 14727016281 | smoke flipbook: 8x8 faint tiny specks (wall 03 r1 c2) | PE | 8x8 OneShot | 0 | 15 | 2.3 | FC VPar | ARZIE-BLUE, ARZIE-PURPLE |
| 124005197513236 | soft glow: small off-centre soft dot (wall 03 r2 c5) | PE | none | 0.60 | 9.5 | 1.7 | VPar | ARZIE-BLUE, ARZIE-PURPLE |
| 16892247104 | star / flare: spiky starburst ring (wall 03 r3 c5) | PE | none | 0.50 | 4.5 | 14.1 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |
| 110017652984281 | ring: 4x4 small dotted ring frames (wall 07 r1 c5) | PE | 4x4 OneShot | 0.50 | 3.1 | 20.0 | VPerp | CARNAGE, LOVE-SKILL |
| 13367229656 | not labelled (wall 07 r2 c5) | PE | none | 0.70 | 5 | 15.2 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |
| 13387960381 | hard glow / core: hard-edged white disc (wall 07 r2 c6) | PE | none | -5 NEG(4) | 5 | 9.1 | FC FCWU | CARNAGE, LOVE-SKILL |
| 16504098653 | not labelled (wall 07 r3 c4) | PE | 4x4 OneShot | 0 | 5 | 5 | FC | ARZIE-BLUE, ARZIE-PURPLE |
| 7216852031 | smoke puff: textured dark smoke puff (wall 07 r4 c2) | PE | none | -4 NEG(3) | 1 | 9.0 | FC VPerp | CARNAGE, ORB |
| 12156297119 | not labelled (wall 08 r2 c1) | PE | 4x4 OneShot | 0 | 4 | 14.1 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |
| 12441202218 | not labelled (wall 08 r2 c3) | PE | 8x8 OneShot | 0.40 | 4 | 5 | FC | ARZIE-BLUE, ARZIE-PURPLE |
| 12491910393 | not labelled (wall 08 r2 c4) | PE | none | 0 | 4 | 12 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |
| 16509892607 | not labelled (wall 09 r1 c1) | PE | 4x4 OneShot | 0 | 4 | 24.2 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |
| 16877873829 | not labelled (wall 09 r1 c3) | PE | 8x8 OneShot | 0 | 4 | 22.8 | VPerp | ARZIE-BLUE, ARZIE-PURPLE |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Contact core | emitter burst, 1 frame | contact point + 2 studs up | `hard_glow`, `impact_flash_toon_4x4` | visible +0.02 s (ARZIE core) | 1 |
| Floor ring (flash) | emitter, VelocityPerpendicular, Top, spread -12 | same attachment | `shockwave_rough_4x4`, `ring_expand_4x4` | 0 -> 14.1 +-5.9 studs, life 0.12-0.6, speed 4.9-9.9, drag 12, LE 0-1, Br 7 (ARZIE discs) | 1 |
| Floor ring (wide) | emitter flat, slow | same | `shockwave_ring`, `spike_ring_4x4` | 0 -> 22.8 +-9.5 studs, life 0.4-0.7, transparency 1 -> 0.84 -> 1 (Circle7) | 1 |
| Floor ring (mesh, option) | `Kit.mesh(root, "disc_planar", spec)` + emissive `Kit.decal` | contact CFrame, flat | `disc_planar` + `shockwave_ring` decal (a strip that runs around the ring would be a `Kit.surface` on `ring_flat` with `Spin`: proposal, not filmed with this effect) | Scale0 0.2 -> Scale1 1 over 0.5 s, FadeOut 0.25, Emissive 12 (mesh mechanics tested in KitSelfTest) | 2 |
| Blast body | emitter, FacingCamera | contact + 2 studs | `explosion_smoke_toon_4x4`, `toon_smoke_4x4` | count 12-18, speed 30-60, drag 5 (ARZIE Cut Smoke / Gray Fog) | 1 |
| Dark twins | duplicate of each bright layer | same | same texture | LE 0, Br 1, near-black of the hue (#150a2b for violet) | 1 |
| Streak sparks | emitter, VelocityParallel | same | `sparks_sheet_4x4`, `needle` | 43 sparks, speed 30-81, size 1.5-1.83 -> 0 (ARZIE) | 2 |
| Rocks | emitter, gravity, Random flipbook | same | `debris_chunks_4x4`, `rock_chunks_2x2` | 18, speed 53-106, gravity -52.2, life 0.4-2, size 1.5 -> 0 | 2 |
| Rock meshes (option) | `Kit.mesh(root, "rock_a", spec)` with Drift | contact | `rock_a`, `rock_b` | no reference: proposal for hero slams | 3 |
| Crack / scorch | flat emitter or `disc_planar` mesh + Decal | contact, flat, 0.05 studs up | `ground_crack_decal` (prefer to `scorch_decal`, which is soft) | life 1.5-3 s (proposal) | 2 |
| Light | PointLight pop | contact + 2 | none | Peak, In 0.03, Out 0.25 (kit defaults) | 2 |
| Callout (optional) | one sprite rising | contact + 2 | game-specific | life 1.3, speed 25, drag 8, size 0 -> 4.95, squash -1.54 at end (ARZIE text) | 3 |

## Timing
ARZIE-PURPLE (one burst at 0, screen clock):
| Phase | Time | What is on screen | Source |
|---|---|---|---|
| Core | +0.005-0.02 s | a small dark core with a pink flash | `r02_close_slow` |
| Ring | +0.05-0.10 s | flat pink-white ring at full radius around the core | `r02_close_slow` |
| Blast | +0.12-0.40 s | low violet mass, black smoke, rocks up | `r02_close_slow` |
| Settle | +0.4-0.8 s | smoke thins, rocks fall, callout rises from +0.25 | `r02_close_slow` |
| Tail | to 1.13 s, gone 1.42 s | only the end sprite | ARZIE note |

Rules: ring at full size by 0.1 s (it is the hit box); body 0.1-0.4 s; debris falls within its 0.4-2 s life; everything except the end element gone by ~1.4 s. A crack decal may stay longer (proposal: fade over 1.5-3 s).

## Worked authoring decision
- **Request:** "Heavy hero lands from a jump; 12-stud damage radius; readable from a top-down-ish camera at 40 studs."
- **Gameplay need:** show the 12-stud radius exactly and the landing frame.
- **Technique:** ARZIE structure: flat ring flash + low blast + dark twins + rocks; add a `disc_planar` mesh carrying a ring drawing (`Kit.decal`) at the AoE edge because a mesh ring has a constant crisp edge at 40 studs where a sprite ring blurs (proposal; the mesh ring itself is a tested technique).
- **Anchor / space:** raycast down from the character on the landing frame; place the root at the hit position with its up vector = surface normal; volume emitters on an attachment 2 studs up; flat layers and mesh at 0.05 studs up.
- **Cue timing:** cue = the frame the feet touch (from the landing animation or `Humanoid.StateChanged` to Landed). All layers on that frame; `Kit.shake(0.5, 0.3)` on the same cue (proposal values).
- **What the player reads at 40 studs:** a 24-stud bright ring snapping out in 0.1 s around a dark core, a low smoke ring, rocks popping up and falling; after 1.4 s a fading crack.
- **Inputs a future artist changes:** ring end size (mesh Scale = radius; sprite size calibrated on film), ring speed (time to full size: keep under 0.1 s for a hit box, 0.3-0.5 s for a shockwave that travels), blast height (smoke speed and size), rock count and gravity (weight: higher gravity = heavier), hue (rotate hue only, rebalance Brightness by luminance, ARZIE-BLUE), crack lifetime.
- **When another technique fits better:** the blast must be seen from 100+ studs or rise high -> `explosions.md` (volume, scale jump); the ground keeps burning or freezing after the hit -> hand over to a persistent layer from `environmental.md`; a moving wave along the ground -> `projectiles.md` with a flat carrier.

## Adaptations
- **Tested (reference):** hue variant by rotating hue -30 deg at constant S and V, twins included, Brightness 7 -> 12 to make up for blue's lower luminance; the core overshot to white at x1.7 (ARZIE-BLUE `r02_close_peak`).
- **Tested (kit):** flat `ring_flat` mesh element on the floor, growing 0.2 -> 1, scrolling emissive Decal (code-path test: straight stripes, not a ring look), fades out and resets (`evidence/tests/KIT-SELFTEST/k01_close_slow_0_25x.jpg`).
- **Proposed, untested:** crack decal on `disc_planar` (the square drawing fills the disc) that fades over 1.5-3 s; `ground_crack_decal` with a dark Color for stone, LE 0.6 glowing Color for energy.
- **Proposed, untested:** `spike` meshes erupting around the ring (Scale0 0 -> Scale1 1, Duration 0.4) for an earth-spike slam; spike pivot sits on its base, so it grows out of the floor.
- **No reference** for uneven terrain or slopes: orient the root to the raycast normal (proposal); test on a slope before shipping.

## Build sketch with VFXKit
Sketch, not yet run in Studio. The `disc_planar` ring element follows the tested BurstEffect shock ring (`templates/runtime/`).
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit, A = require(VFX.VFXKit), require(VFX.VFXAssets)

local R = 12                                            -- gameplay radius
local fx = Kit.root("Slam")
local up2 = Kit.attachment(fx.PrimaryPart, "Volume", CFrame.new(0, 2, 0))
local flat = Kit.attachment(fx.PrimaryPart, "Flat", CFrame.new(0, 0.05, 0))

local function pair(spec, darkColor)                     -- bright layer + dark twin (ARZIE rule)
	Kit.emitter(spec.Parent, spec)
	local d = table.clone(spec); d.Name = spec.Name .. "Dark"; d.LE = 0; d.Brightness = 1; d.Color = darkColor
	d.ZOffset = (spec.ZOffset or 0) - 0.001
	Kit.emitter(spec.Parent, d)
end
pair({ Parent = flat, Name = "RingFlash", Texture = A.T.shockwave_rough_4x4, Flipbook = "4x4", Count = 5,
	Life = { 0.12, 0.6 }, Size = { { 0, 0 }, { 0.2, R * 0.5 }, { 1, R, R * 0.3 } }, Transparency = { { 0, 1 }, { 0.05, 0 }, { 1, 1 } },
	Orientation = "VelocityPerpendicular", Direction = "Top", Speed = { 4.93, 9.86 }, Drag = 12, Spread = -12,
	Rotation = { -360, 360 }, LE = 0, Brightness = 7, Color = "#973dff" }, "#150a2b")
pair({ Parent = up2, Name = "Blast", Texture = A.T.explosion_smoke_toon_4x4, Flipbook = "4x4", Count = 14,
	Life = { 0.4, 0.8 }, Size = { { 0, 2 }, { 1, 6, 2 } }, Speed = { 30, 60 }, Drag = 5, Spread = { 80, 15 },
	Direction = "Top", LE = 0, Brightness = 7, Color = "#973dff" }, "#150a2b")
Kit.emitter(up2, { Name = "Rocks", Texture = A.T.debris_chunks_4x4, Flipbook = "4x4", FlipMode = "Random", Count = 18, Tier = 2,
	Life = { 0.4, 2 }, Size = { { 0, 1.5 }, { 1, 0 } }, Speed = { 53, 106 }, Accel = Vector3.new(0, -52.2, 0), Drag = 9,
	Spread = 50, Direction = "Top", Rotation = { -360, 360 }, RotSpeed = { -200, 200 }, Color = "#565656" })
local ring = Kit.mesh(fx, "disc_planar", { Name = "AoE", Scale = R, CFrame = CFrame.new(0, 0.05, 0), Duration = 0.5,
	Scale0 = 0.2, Scale1 = 1, FadeOut = 0.25, Tier = 2 })
Kit.decal(ring, { Texture = A.T.shockwave_ring, Color = "#d9a8ff", Emissive = 12, ZIndex = 2 })
Kit.decal(ring, { Texture = A.T.shockwave_ring, Color = "#150a2b", Alpha = 0.3, ZIndex = 1 })
Kit.light(up2, { Name = "Pop", Color = "#b06bff", Range = R * 1.5, Peak = 4, In = 0.03, Hold = 0.05, Out = 0.3 })

-- landing: root on the hit point, up = surface normal
local hit = workspace:Raycast(hrp.Position, Vector3.new(0, -10, 0))
if hit then Kit.spawn(fx, CFrame.lookAt(hit.Position, hit.Position + hit.Normal) * CFrame.Angles(-math.pi / 2, 0, 0)) end
```
`Parent` is a helper key of this sketch only; `Kit.emitter` ignores unknown keys. Mesh Scale R works because `disc_planar` is 2 units wide (Scale R = 2R studs across). The sprite ring's end size (R) is a starting value to calibrate on film; other size curves and counts outside the ARZIE numbers are proposals.

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Ring made of camera-facing sprites | from a low camera it is a vertical disc standing in the floor; from above it is not round |
| Volume emitter centred on the floor | blast cut by a straight floor line; sparks leak under it (ORB/FIREBALL weak point) |
| Smoke rises higher than it spreads | reads as an explosion, the AoE footprint gets hidden |
| No dark twins, all LE 1 | white-washed puddle on a light floor; on the Baseplate the ring vanishes |
| Grey smoke on a grey floor | flat grey blobs with no shape (LOVE-SKILL weak point); tint smoke dark or into the hue |
| Coplanar flat layers with equal ZOffset | flicker / z-fighting between discs |
| Ring end size not tied to gameplay radius | players misjudge the hit box |
| Rocks without gravity | debris floats away like sparks; no weight |

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| Ring at full radius by +0.1 s, matching the gameplay radius within 10 % | Timing and impact, Shape and silhouette |
| Footprint readable from a 40-60 stud elevated camera and from a low side camera (no straight floor cut, no leaking sparks) | Shape and silhouette, Layering and depth |
| Blast width > blast height in the side view | Shape and silhouette |
| Holds on grey floor, white floor and dark backdrop; violet/hue stays saturated (LE 0 + Br) | Colour and lighting |
| Every bright layer has a dark twin or a negative-LE partner | Colour and lighting |
| Debris arcs and falls (gravity), smoke slows (drag) | Motion |
| Everything except the end element gone by ~1.4 s; `Kit.activeMeshes() == 0` after the effect | Technical quality and optimisation |
| Floor ring uses a crisp ring texture or a `disc_planar` mesh with a ring drawing, not a soft glow | Texture and mesh quality |

## Combines with
| File | Hand-over |
|---|---|
| `slashes.md`, `multi-hit-combat.md` | a downward finisher: ground impact cue = the blade's contact frame |
| `projectiles.md` | a falling projectile (meteor) hands over on the raycast hit; the projectile's tail must fade 0.3 s or more after it stops (FIREBALL lesson) |
| `explosions.md` | a big slam = ground impact + an explosion volume on the same cue; the ring stays the primary for the AoE |
| `charge-ups.md` | the charge gathers above the spot; leave a 0.3-0.4 s dip before the slam cue (Love) |
| `environmental.md`, `fire.md`, `ice.md` | lingering ground state (burning, frozen) starts when the blast body ends (~0.4 s) |
| `dark-energy.md` | ARZIE is the dark-energy ground blast reference; colour rules live there |
