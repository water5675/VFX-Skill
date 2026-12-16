# Holy energy

**Start from (1.2.0):** `../craft/recipes/aura.md` (sparkle, light) and `../craft/recipes/ultimate.md` (gold rules, pillar); no demo is holy. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "holy light", "divine smite from the sky", "angel wings aura", "halo", "golden blessing", "judgement pillar", "sacred sigil on the ground", "light vs dark clash".

Not this file: heal-over-time and plus-sign feedback (`healing.md`), the beam mechanics of a long ray (`beams.md`), persistent body-aura structure (`auras.md`).

## What the player must read
- **Gameplay need:** sanctity and authority. The player reads warm white-gold light arriving from above (pillar, rays) or standing as a symbol (halo, wings, sigil), clean and ordered rather than chaotic.
- **Camera distance:** auras at 7-25 studs (KING read at 23), smites at 30-60.
- **The one thing:** a tall, clean, vertical or radial shape in gold with a small white core. Holy is the category most likely to clip to a flat white blob: every bright layer needs a gold or warm-dark partner.

There is no reference of a holy smite, a holy beam from the sky or a holy blast. The evidence is holy-looking auras (gold, white, wings, halo) and their failures. Smite and pillar builds below are proposals.

## Reference evidence
| Key | What it shows for holy | Evidence |
|---|---|---|
| KING-AURA | gold (#ffc490, #ffb070, #ffb46a): a 12-stud spear column of smoke at rate 155 reads from far away; crossed star glints (life 0.2, rotations 25 and -70, ZOffset 2); ground rings 0 -> 20-29 studs at only about 10 % opacity; LE 0 everywhere and no dark: gold washes to cream on the sky | `evidence/ref/KING-AURA/b14_wide_steady.jpg`, `b14_close_steady.jpg`, `b14_wide_startup.jpg` |
| LQ-PURP | best angel silhouette in its group: wing emitter on a shoulder attachment (rate 3, life 2, locked), halo with rotation 360, floor ring flipbook 30 fps, falling halo rain (speed 5, gravity -10, life 5); wing at LE 1 Br 10 washes white | `evidence/ref/LQ-PURP/b32_wide_steady.jpg`, `b32_close_steady.jpg` |
| LQ-WHITEWINGS | white hearts burst out and decelerate (speed 25, drag 10, accel (0,10,0)); feathers Br 10, rate 10, life 1.75, squash pop near end of life; colour keys end black so fading darkens; white loses contrast on the sky | `evidence/ref/LQ-WHITEWINGS/b30_close_steady.jpg`, `b30_wide_steady.jpg` |
| LQ-REDWINGS | the same rider set (speed 25 / drag 10) under a dark normal-blend wing sprite: the dark wing holds on the sky where the white one does not | `evidence/ref/LQ-REDWINGS/b26_close_steady.jpg` |
| LQ-SAFE | failure: all white, LE 1-3 with LightInfluence 1, 28 near-identical beams: one clipped white cut-out, body unreadable | `evidence/ref/LQ-SAFE/b35_close_steady.jpg`, `b35_wide_steady.jpg` |
| LQ-AETHER | 10 Stretch beams at LE 1 Br 25 (widths 6.64-8.71) overexpose; foot rings 5.5 -> 8.6 | `evidence/ref/LQ-AETHER/b29_close_steady.jpg` |
| R6-AURA | floor rays: life 3-5, rate 14, spread 180, squash -0.1 -> 0.9 (spikes standing up from a flat disc); long-life rays under a 1 s halo give a soft exit | `evidence/ref/R6-AURA/b13_close_steady.jpg`, `b13_wide_shutdown.jpg` |
| BLEND | on the sky, LE -5 at Br 30 gives an orange core with a dark rim; LE 1-2 at Br 30 is plain white | `evidence/ref/BLEND/s14_sky_card_LE_cols_-5_-2_-1_0_0_5_1_2_Brightness_rows_0_3_1_5_30.jpg` |
| Tests | emissive gold magic-circle decal on a flat mesh glows; scrolling emissive ring decals (mechanics only: straight stripes, not a ring look); a vertical energy_strip beam pillar with WidthIn / WidthOut (mechanics test) | `evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`, `evidence/tests/KIT-SELFTEST/k01_close_slow_0_25x.jpg` |

Full numbers: `../references/effects/KING-AURA.md`, `../references/effects/LQ-PURP.md`, `../references/effects/LQ-SAFE.md`, `../references/studies/auras_cross_study.md`.

## Construction principles
1. **Gold, not white.** Keep white to the core and the tips (KING's star glints). The body of the effect is saturated gold to orange; pure white additive layers stack to clipping (SAFE, AETHER).
2. **Give gold a warm dark partner.** KING has no dark layer and turns cream on the sky. Use the BLEND result: a gold layer at LE -5 with Br 30 keeps an orange core and a dark rim on bright skies; or a deep amber (#3a2000-#5a3a10, proposal) normal-blend twin behind the bright layer, the ARZIE twin rule in warm colours.
3. **Vertical and radial order.** Holy shapes are straight: a column (KING spear, 12 studs), rays fanned evenly (R6 floor rays, `ray_fan`), a level halo, a flat ground circle. Avoid turbulence and tangled crackle in the main shape.
4. **Ground rings big but faint.** 20-29 studs at transparency minimum 0.894 (KING): presence on the floor without covering it.
5. **Slow, rising residue.** Feathers and motes rise or float down slowly (feathers life 1.75, hearts speed 25 drag 10 accel up 10, halo rain speed 5 life 5). Holy residue lingers 2-5 s and never falls hard.
6. **Use beams sparingly.** One or two wide light beams with a dark-to-bright gradient beat many identical ones (SAFE 28, AETHER 10 at Br 25 both clip). For a pillar, start narrow and widen (`holy_ray_strip`: Width0 small, Width1 big).
7. **Symbols as flat meshes or VelocityPerpendicular sprites.** A sun circle on the ground reads best as an emissive decal on `disc_planar` (tested: mesh_tech_02) or a flat particle (R6 floor stack, speed 0.0001-0.01).
8. **Check both backdrops.** White-gold must be checked on the sky (washes) and on a dark floor (where it reads best: WHITEWINGS).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 12758468376 | other: 4x4 heart flipbook, white (wall 07 r2 c4) | PE | 4x4 OneShot | 1 | 4 | 2.1 | FC | LQ-REDWINGS, LQ-WHITEWINGS |
| 115361100558524 | not labelled (wall 09 r4 c5) | PE | none | 1 | 10 | 0.3 | FC | LQ-PURP, LQ-WHITEWINGS |
| 107728113301604 | beam strip: wide tile of vertical wavy streaks **(no alpha: LightEmission 1 only)** (wall 01 r3 c6) | Bm | none | 1 | 20 | beam w 1.1 | n/r | R6-AURA |
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | KING-AURA |
| 16503694665 | not readable on the wall (wall 01 r4 c4) | PE | 8x8 Loop @30 | -0.50 NEG(15) | 9.7 | 0.7 | FC | LQ-PURP |
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | KING-AURA |
| 14727016281 | smoke flipbook: 8x8 faint tiny specks (wall 03 r1 c2) | PE | 8x8 OneShot | 0 | 15 | 2.3 | FC VPar | KING-AURA |
| 8030760338 | hard glow / core: small bright dot (wall 03 r3 c6) | PE | none | 1 | 10000 | 0.1 | FCWU | R6-AURA |
| 81379213185698 | not readable on the wall (wall 03 r4 c1) | PE | 8x8 Loop @43.2 | 1 | 10 | 1.6 | FC | R6-AURA |
| 15394194008 | soft glow: small soft dot (wall 03 r4 c4) | PE | none | 0 | 12 | 0.8 | VPar | KING-AURA |
| 1849531275 | beam strip: thin vertical streak (wall 03 r4 c5) | Bm | none | 1 | 1 | beam w 1.5 | n/r | LQ-SAFE |
| 6045867277 | beam strip: vertical smoke-wisp tile (wall 04 r1 c1) | Bm | none | 1 | 1 | beam w 2.5 | n/r | LQ-SAFE |
| 7673945506 | smoke puff: grey smoke puff (wall 04 r1 c3) | Bm | none | 1 | 1 | beam w 1.5 | n/r | LQ-SAFE |
| 85206115924515 | not readable on the wall (wall 04 r1 c4) | PE | 8x8 OneShot | 0 | 15 | 2.8 | FC FCWU | KING-AURA |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Pillar | vertical beam, narrow at the sky end, wide at the ground (proposal) | two attachments, world space | `holy_ray_strip`, `light_pillar` | width ramp via WidthIn / WidthOut; KitSelfTest pillar 1.5 wide, in 0.05, out 0.15 | 1 |
| Column body | dense smoke on a vertical box | along the column | `smoke_puff_8x8`, `cloud_soft` | rate 155, life 0.4-0.7, size 0 -> 2.36 (KING spear) | 1 |
| Glint | crossed star pair | tip, ZOffset 2 | `star_flare_4pt`, `star_flare_6pt` | size 1.21 -> 0, life 0.2, rate 12, rotations 25 / -70 (KING) | 1 |
| Dark partner | gold at LE -5, or amber twin | behind the bright layer | same textures | LE -5 Br 30 (BLEND); twin rule from ARZIE | 1 |
| Ground circle | emissive decal on a flat mesh | floor | `disc_planar` + `magic_circle_sun` | Emissive 5-20 (tested look: mesh_tech_02) | 2 |
| Ground rings | flat expanding rings | floor | `ground_aura_ring`, `shockwave_ring` | 0 -> 20-29 over 1 s, transparency min 0.894 (KING) | 2 |
| Floor rays | squashed sprites standing up | floor disc | `ray_fan`, `needle` | life 3-5, rate 14, spread 180, squash -0.1 -> 0.9 (R6) | 2 |
| Halo | flat ring, slow spin | above the head | `ring_double`, `gyro_ring` | rotation 360 (PURP); as a mesh: these are ring drawings, so a `disc_planar` with `Kit.decal` and `Spin` (proposal, not filmed as a halo) | 2 |
| Wings | locked slow sprite on a shoulder attachment | body | own painted wing texture (none in our library) | rate 3, life 2, size 2-3, locked (PURP, REDWINGS) | 3 |
| Feathers | drifting, spinning | body / burst | `feather` | Br 10, size 0.5-0.7, rate 10, life 1.75, RotSpeed to 360 (WHITEWINGS) | 2 |
| Motes falling | slow rain | halo / sky | `dust_specks`, `ember_dots` | speed 5, gravity -10, life 5, size 0.2 (PURP halo rain) | 3 |
| Light | warm PointLight | ground hit point | none | warm white-gold; KING has none (proposal: range 16, the Kit default) | 3 |

## Timing
No holy smite reference: the smite column below is a proposal assembled from evidenced parts.
| Phase | Values (source) |
|---|---|
| Aura startup | glint about 0.15 s, ground rings full about 1 s (KING); wing faint 0.55 s, full 1.1 s (REDWINGS) |
| Aura shutdown | halo gone 0.9 s, floor rays 2.3 s (R6); wing gone about 1.7 s (PURP) |
| Smite warning (proposal) | ground circle armed and readable before the strike; armed-sigil pattern from ICE-BARRAGE (rate 17.2, life 1.17) |
| Smite strike (proposal) | thinning dip 0.3-0.4 s before the hit, then pillar + whiteout on one frame for 0.05-0.1 s (LOVE hit pattern) |
| Residue | ground rings 1 s, feathers 1.75 s, motes up to 5 s (KING, WHITEWINGS, PURP) |

## Worked authoring decision
**Request:** "judgement: a beam of holy light slams down on a marked enemy."
- **Gameplay need:** a telegraphed area attack. The target must see the warning circle; everyone must see the strike from 30-60 studs.
- **Technique:** ground circle as an emissive `magic_circle_sun` decal on `disc_planar` (tested look) for the warning; pillar as one wide `holy_ray_strip` beam from high above to the ground plus a KING-style smoke column; crossed glint at the ground contact; KING faint ground rings and feathers as residue.
- **Anchor / space:** all world-space at the target point; the beam's top attachment 40-60 studs up (proposal). Spawn the warning and the strike as two templates on a `Kit.timeline()` so the warning length can be tuned.
- **Cue timing (proposal):** warning circle 0.8-1.0 s; circle thins 0.3 s before the hit; strike frame: beam, glint, whiteout (`Kit.flash` 0.05-0.1 s), PointLight peak; rings and feathers to 1.75 s.
- **What the player reads at distance:** a golden circle on the ground, then a vertical gold column with a white-hot contact point, then faint gold rings and drifting feathers.
- **Inputs:** warning length (fairness), beam width (area of effect), gold value (on sky needs the LE -5 / amber partner), feather count (ceremony vs clutter).
- **Effects of each input:** a short warning is unfair; a wide all-white beam clips like SAFE; more than about 2 beams lose the "one pillar" read.
- **When another technique fits better:** a holy aura on a character follows KING / PURP (`auras.md`); a light projectile is an orb (`energy-orbs.md`); a blessing on allies is `healing.md`.

## Adaptations
- **No direct example** of a holy smite, pillar or light explosion. Nearest evidenced techniques: KING's 12-stud smoke column (rate 155) for the pillar body, the armed-sigil loop from ICE-BARRAGE for the warning, LOVE's dip-then-one-frame hit for the strike, KitSelfTest's energy_strip pillar beam with WidthIn / WidthOut for the beam mechanics (`evidence/tests/KIT-SELFTEST/k01_wide.jpg`). Needs testing: a sky-to-ground beam at 40-60 studs length (TextureLength, FaceCamera), gold on sky with LE -5 vs an amber twin.
- **Observed, not a tested adaptation:** WHITEWINGS and REDWINGS share the same rider set (speed 25 / drag 10), so the same rig can carry white or dark-red wings; only the wing layer's blend changes the sky read.
- **Proposed (untested): gold aura from KING with a dark partner.** Add a deep amber twin under the spear smoke and set ground rings to stay at 0.894. Compare against `evidence/ref/KING-AURA/b14_wide_steady.jpg`.
- **Proposed (untested): holy from dark.** Run `Kit.retint(root, Kit.hueShift(0.11, 0.7, 1.2))` on a dark-energy build (hueShift sets an absolute hue; 0.11 is a gold hue, proposal) and then swap the black twins for amber ones; the shape language must also change (straight, radial), so recolour alone is not enough.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

local function buildWarning(): Model
	local root = Kit.root("HolyWarning")
	local circle = Kit.mesh(root, "disc_planar", { Name = "Circle", Scale = 6, CFrame = CFrame.new(0, 0.05, 0),
		Duration = 1.0, FadeIn = 0.15, FadeOut = 0.3, Scale0 = 0.6, Scale1 = 1, Spin = Vector3.new(0, 40, 0) })
	Kit.decal(circle, { Name = "Under", Texture = T.magic_circle_sun, Color = "#5a3a10", ZIndex = 1 })
	Kit.decal(circle, { Name = "Glow", Texture = T.magic_circle_sun, Color = "#ffc490", Emissive = 10, ZIndex = 2 })
	return root
end

local function buildStrike(height: number): Model
	local root = Kit.root("HolyStrike")
	local base = root.PrimaryPart
	local a0 = Kit.attachment(base, "Sky", CFrame.new(0, height, 0))
	local a1 = Kit.attachment(base, "Ground")
	Kit.beam(base, a0, a1, { Name = "Pillar", Texture = T.holy_ray_strip, TextureMode = "Stretch",
		Width0 = 3, Width1 = 10, WidthIn = 0.03, WidthOut = 0.4, Duration = 0.5,
		Color = "#ffc490", LE = 1, Brightness = 2, FaceCamera = true })
	local column = Kit.attachment(base, "Column", CFrame.new(0, 6, 0))
	Kit.emitter(column, { Name = "ColumnSmoke", Texture = T.smoke_puff_8x8, Flipbook = "8x8", Rate = 155, Duration = 0.4,
		Life = { 0.4, 0.7 }, Size = { { 0, 0 }, { 1, 2.36 } }, Shape = "Box", Speed = { 2, 6 },
		Color = "#ffb070", LE = -5, Brightness = 30 })
	Kit.emitter(a1, { Name = "GlintA", Texture = T.star_flare_4pt, Count = 1, Life = 0.2, Size = { { 0, 6 }, { 1, 0 } },
		Rotation = 25, Color = "#fff4d8", LE = 1, Brightness = 5, ZOffset = 2 })
	Kit.emitter(a1, { Name = "GlintB", Texture = T.star_flare_4pt, Count = 1, Life = 0.2, Size = { { 0, 4 }, { 1, 0 } },
		Rotation = -70, Color = "#fff4d8", LE = 1, Brightness = 5, ZOffset = 2 })
	Kit.emitter(a1, { Name = "Rings", Texture = T.ground_aura_ring, Count = 3, Life = 1, Orientation = "VelocityPerpendicular",
		Speed = 0.01, Size = { { 0, 0 }, { 1, 24 } }, Transparency = { { 0, 0.9 }, { 1, 1 } }, Color = "#ffb46a", LE = 1, Tier = 2 })
	Kit.emitter(a1, { Name = "Feathers", Texture = T.feather, Count = 12, Life = 1.75, Speed = 25, Drag = 10,
		Accel = Vector3.new(0, 10, 0), Spread = 180, Size = { { 0, 0.6 } }, RotSpeed = { -360, 360 },
		Color = { { 0, "#fff4d8" }, { 1, "#000000" } }, Brightness = 10, Tier = 2 })
	Kit.light(a1, { Name = "Hit", Color = "#ffd27a", Peak = 4, In = 0.02, Hold = 0.05, Out = 0.4, Tier = 3 })
	return root
end

local warning, strike = buildWarning(), buildStrike(50)
local function judgement(pos: Vector3)
	Kit.timeline()
		:at(0, function() Kit.spawn(warning, CFrame.new(pos)) end)
		:at(1.0, function()
			Kit.spawn(strike, CFrame.new(pos))
			Kit.flash({ Brightness = 0.3, Tint = Color3.fromRGB(255, 230, 180), In = 0.02, Out = 0.08 })
		end)
		:play()
end
```

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| White additive everywhere | flat clipped white cut-out, body unreadable (SAFE) | gold body, white only at core and tips |
| No dark partner | gold goes cream on the sky (KING) | LE -5 at Br 30 on gold, or an amber twin |
| Many identical beams | undifferentiated white streaks (SAFE 28, AETHER 10) | one or two beams with width ramp |
| Wings too small for the camera | wings lost in the wide frame (WHITEWINGS) | size wings for the gameplay distance, or drop them below Tier 3 |
| Fast or falling residue | reads as debris, not blessing | slow rise or slow rain (speed 5-25 with drag) |
| Turbulent crackle in the main shape | looks like dark or lightning magic | keep crackle tiny and secondary (PURP black crackle is barely visible) |
| Ground rings opaque | floor covered, feet lost | transparency minimum about 0.894 |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Gold holds on the sky | colour still gold, not cream, on the sky sheet | Colour and lighting |
| White budget | white only in core, tip glints and whiteout | Colour and lighting |
| Shape | one vertical or radial read in the wide sheet | Shape and silhouette |
| Warning fairness | telegraph circle visible before any strike (proposal 0.8-1.0 s) | Timing and impact |
| Strike | pillar and whiteout on one frame; whiteout 0.05-0.1 s | Timing and impact |
| Residue | feathers / motes drift slowly 1.75-5 s and clear | Motion |
| Floor | rings faint and large; decal circle crisp | Layering and depth |
| Texture | `holy_ray_strip`, `ray_fan` and the decal circle show detail, not a soft blob | Texture and mesh quality |
| Cost | aura steady count inside 400-900; beams 1-2 | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `healing.md` | a smite and a heal share the gold ring and feathers; heal uses green-gold and rises |
| `dark-energy.md` | light vs dark: each side keeps its own value ladder; clash frame is one whiteout |
| `beams.md` | the pillar is a beam; long-beam texture length rules live there |
| `charge-ups.md` | the warning circle is a ground charge-up; dip 0.3-0.4 s before release |
| `auras.md` | KING / PURP aura structure for a persistent holy state |
| `ground-impacts.md` | the pillar's contact point hands over to ground rings and dust on the strike frame |
