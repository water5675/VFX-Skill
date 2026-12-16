# Magical abilities

**Start from (1.2.0):** `../craft/recipes/orb.md` (lines of light, rings, seal) and `../craft/recipes/slash.md` (accents). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "arcane spell", "magic circle when I cast", "rune sigil", "summoning circle", "channelled spell", "buff that shows a symbol", "time / clock magic", "card / heart / themed pictogram ability", "mage casting".

Not this file: the energy ball itself (`energy-orbs.md`), the gateway shape (`portals.md`), elemental looks (`fire.md`, `ice.md`, `lightning.md`, `water.md`, `wind.md`), the dark or holy value plans (`dark-energy.md`, `holy-energy.md`). This file covers what makes something read as a spell: symbols, circles, runes, orbiters and the cast rhythm.

## What the player must read
- **Gameplay need:** "a spell is being cast, of this school, and it is armed / released". Symbols do that job faster than any particle cloud.
- **Camera distance:** caster at 15-30 studs; circles must read from 30-60 (ICE-BARRAGE sigils at 10 studs read at the wide view).
- **The one thing:** one clean geometric symbol (circle, sigil, pictogram) that appears before the effect and disappears with it. Everything else (orbiters, sparks, glyphs) supports it.

## Reference evidence
| Key | What it shows for magic | Evidence |
|---|---|---|
| ORB | sigil built as a near-static particle: LE 1 Br 10, size 0.6-0.7x the body, rate 2 x life 1 (rate x life >= 2 keeps one always visible), transparency 1/0/1, speed about 0, locked; core glare on top (ZOffset 1), dark body behind | `evidence/ref/ORB/s08_layer_sigil.jpg`, `s09_all_layers.jpg`, `b12_wide_startup.jpg` |
| ICE-BARRAGE | armed-state sigils always on (rate 17.2, life 1.17, about 10 studs) while shots fire 0.2 s apart; on a dark backdrop the sigils read as royal blue with runes | `evidence/ref/ICE-BARRAGE/r08_front.jpg`, `r15_wide_bg_dark.jpg` |
| R6-AURA | one outline-only sigil set in two orientations: FacingCamera halo (about 6-7 studs, "like a portal") and VelocityPerpendicular floor copy (speed 0.0001-0.01); negative-LE cloud (LE -4) behind as value backing | `evidence/ref/R6-AURA/b13_close_steady.jpg`, `b13_wide_steady.jpg` |
| LQ-TIMEKILLINGA | literal pictogram (clock face, VelocityPerpendicular) plus a separate black hand sprite at RotSpeed -360 / -600; LE -4 rim holds colour on the sky; 3 attachments at different angles with sizes scaled 8.2 / 6.3 / 5.3 for depth; muddy when 15 faces overlap | `evidence/ref/LQ-TIMEKILLINGA/b27_close_steady.jpg`, `b27_wide_startup.jpg` |
| LQ-ANON | icon classes separated by motion: masks drift up, cards fall (gravity -10), text barely moves; white icon over a black twin rim | `evidence/ref/LQ-ANON/b33_close_steady.jpg` |
| LOVE-SKILL | theme motif inside a charge: hearts 7 studs up, life 1.82, size to 10, under a vortex ring | `evidence/ref/LOVE-SKILL/s03_VFX2_only_wide.jpg`, `r05_wide.jpg` |
| ARZIE-PURPLE | one readable callout sprite outlives the blast (life 1.3, speed 25, drag 8, size 0 -> 4.95, collapse by Squash -1.54) | `evidence/ref/ARZIE-PURPLE/r02_close_slow.jpg` |
| GALACTIC-AURA | orbiters left unlocked so they leave star trails (life 0.5); black-hole focal point | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg` |
| LQ-AETHER | tech-magic: HUD frame sprites (life 0.1-0.5, size 5, rate 15), corner brackets, foot rings 5.5 -> 8.6 | `evidence/ref/LQ-AETHER/b29_close_steady.jpg` |
| LQ-FLAMECROWN | ring beams scrolling in opposite directions (speed +3 / -3, width 12, curve +-2.4, 40 segments) | `evidence/ref/LQ-FLAMECROWN/b36_close_steady.jpg` |
| Tests | emissive magic-circle decal on a flat mesh glows; non-emissive decal does not; scrolling emissive ring decal on `ring_flat` (mechanics only: straight stripes, not a ring look) | `evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`, `evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`, `evidence/tests/KIT-SELFTEST/k01_close_slow_0_25x.jpg` |

Full numbers: `../references/effects/ORB.md`, `../references/effects/LQ-TIMEKILLINGA.md`, `../references/effects/R6-AURA.md`, `../references/studies/orb_study.md`.

## Construction principles
1. **Symbol first.** Pick one symbol per spell school (arcane circle, tech circle, sun circle, clock, heart) and make it the hero; our textures `magic_circle_arcane`, `magic_circle_tech`, `magic_circle_sun`, `rune_glyphs_4x4`, `gyro_ring`.
2. **Two ways to hold a symbol still.** (a) A flat mesh with an emissive decal: crisp, world-fixed, spins with `Spin` (tested look, mesh_tech_02). (b) A locked particle with rate x life >= 2, transparency 1/0/1, speed about 0 (ORB): cross-fades copies so the symbol never pops. Use (a) for ground circles you can walk on, (b) for symbols that must face the camera.
3. **Outline symbols, not filled discs.** Outline-only textures never fill the body (R6). A filled bright disc flattens the caster.
4. **Back each symbol with dark.** LE -4 rim on the pictogram (TIMEKILLINGA), a negative-LE cloud behind the halo (R6), a black twin under white icons (ANON), a dark body behind the sigil (ORB).
5. **Separate icon classes by motion.** Different symbols must move differently (ANON: up, fall, still) or they merge into one cloud.
6. **Depth from copies, not more layers.** Three attachments at different angles with scaled sizes (TIMEKILLINGA) or a halo plus a floor copy of the same set (R6). Keep it to about 3 copies: 15 overlapping faces turned muddy.
7. **Counter-motion makes circles feel alive.** Two rings spinning or scrolling in opposite directions (FLAMECROWN speed +3 / -3; TIMEKILLINGA hands -360 / -600).
8. **Callout lives longest.** The symbol that names the spell should outlive the blast so the player sees what happened (ARZIE text alone 0.8-1.13 s). In our library: emblems, never letters on models.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 96084176893980 | other: white square frame outline (HUD-like) (wall 04 r1 c5) | PE | none | 1 | 10 | 0.2 | FC VPerp | ORB, R6-AURA |
| 7216852031 | smoke puff: textured dark smoke puff (wall 07 r4 c2) | PE | none | -4 NEG(3) | 1 | 9.0 | FC VPerp | ORB, R6-AURA |
| 12713358087 | slash crescent: thin crescent arc **(no alpha: LightEmission 1 only)** (wall 08 r3 c1) | PE | none | 1 | 1 | 5.3 | VPerp | ORB, R6-AURA |
| 16877853821 | ring: 4x4 faint arc-segment rings (wall 09 r1 c2) | PE | 4x4 OneShot | 1 | 30 | 3.4 | FC VPerp | ORB, R6-AURA |
| 112778012978199 | slash crescent: crescent ring arc (wall 09 r4 c2) | PE | none | 1 | 1 | 5.3 | VPerp | ORB, R6-AURA |
| 113974948433764 | rune / glyph / circle: thin circle with eight diamond markers (wall 09 r4 c4) | PE | none | 1 | 10 | 3.0 | FC VPerp | ORB, R6-AURA |
| 14128173698 | speedline / streak: soft narrow cone / teardrop spike (wall 10 r2 c6) | PE | none | 1 | 5 | 8.5 | FC VPerp | ORB, R6-AURA |
| 3052949762 | star / flare: horizontal lens-flare streak (wall 11 r1 c4) | PE | none | 1 | 10 | 7.1 | FC VPerp | ORB, R6-AURA |
| 71933679055307 | ring: 4x4 small green-tinted dotted rings (wall 11 r1 c5) | PE | 4x4 OneShot | 1 | 2 | 8.1 | FC VPerp | ORB, R6-AURA |
| 92606481798283 | rune / glyph / circle: ornate circle with diamond ornaments (wall 11 r2 c1) | PE | none | 1 | 10 | 4.3 | FC VPerp | ORB, R6-AURA |
| 108130357346045 | other: 4x4 hollow square outline frames (wall 11 r3 c3) | PE | 4x4 OneShot | 1 | 1 | 1.5 | FC VPerp | ORB, R6-AURA |
| 13712002536 | ring: 4x4 small dotted rings (wall 12 r4 c2) | PE | 4x4 OneShot | 1 | 5.5 | 7.9 | VPerp | ORB, R6-AURA |
| 18539291909 | hero sheet: spark / dot cluster: faint speckle scatter (wall 14 r4 c3) | PE | none | 1 | 20 | 5.5 | FC | ORB, R6-AURA |
| 448862775 | hero sheet: soft glow: large soft glow (wall 15 r1 c5) | PE | none | -1 NEG(2) | 0.3 | 5.8 | FC VPerp | ORB, R6-AURA |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Ground circle | emissive decal on flat mesh, Spin | floor, world | `disc_planar` + `magic_circle_*`; dark decal at lower ZIndex | Emissive 5-20 (mesh_tech_02); size proposal 8-12 studs | 1 |
| Camera sigil | locked near-static particle | caster front / hand | `magic_circle_*`, `gyro_ring` | rate 2, life 1, transparency 1/0/1, speed ~0, LE 1, Br 10 (ORB) | 1 |
| Dark backing | negative-LE cloud or dark disc behind | same, ZOffset below | `void_smoke_8x8`, `soft_glow` | LE -1 to -10, Br 0.3, 0.9-1.4x the sigil (ORB); LE -4 (R6) | 1 |
| Counter ring | ring turning the other way | around circle | `ring_flat` + `energy_strip` `Kit.surface` (`Spin` opposite to the circle), or ring beams | `Spin` instead of Scroll (the sequence template spins its ring at 240 deg/s); beams speed +-3 (FLAMECROWN) | 2 |
| Runes | flipbook glyphs rising slowly | over the circle | `rune_glyphs_4x4` | proposal: life 1-1.5, speed 1-3, FlipMode Random | 2 |
| Orbiters | unlocked emitter on an orbiting part | caster | `glint_4x4`, `star_flare_4pt` + `trail_soft` | trail life 0.5 (GALACTIC); `Kit.orbit` radius 2.6-3.1 (R6 DebrisRing) | 3 |
| Theme icon | pictogram + rotating hand or icon burst | around caster | own emblem textures | RotSpeed -360 / -600 (TIMEKILLINGA); hearts life 1.82 size to 10 (LOVE) | 2 |
| Release flash | core glare on top | hand / circle centre | `hard_glow`, `star_flare_6pt` | ZOffset 1, life 0.75 (ORB core) | 1 |
| Callout | one emblem sprite outliving the effect | above | own emblem | life 1.3, speed 25, drag 8, Squash collapse (ARZIE) | 3 |
| Light | coloured PointLight | circle | none | #5555ff, range about 1.5x the body, Br 1 (ORB); Br 5 range 5 per cluster (TIMEKILLINGA) | 3 |

## Timing
| Use | Values (source) |
|---|---|
| Sigil build-up | dark dot 0.15 s, dark blob + arcs 0.42 s, core 0.55 s, ring complete 0.95 s, full 1.05 s (ORB) |
| Pictogram aura | first faces 0.27 s, full 0.55 s; breaks up from +0.45 s, gone +1.1 s (TIMEKILLINGA) |
| Armed and firing | sigils on for the whole volley; shots 0.2 s apart (ICE-BARRAGE) |
| Charge to release | charge 0.3-1.35 s, thinning dip 0.3-0.4 s, release on one frame (LOVE) |
| Callout | from about 0.25 s after the blast, alone 0.8-1.13 s, gone 1.42 s (ARZIE) |
| Exit | bright parts < 1 s, halo 2.35 s, long rays 3 s (ORB): let the bright symbol go first |

## Worked authoring decision
**Request:** "channelled arcane spell: a circle under the mage while they hold the button, then a burst when they let go."
- **Gameplay need:** show "channelling" for as long as the input is held, then a clear release; readable from 30 studs on any floor.
- **Technique:** `Kit.loop` on a world-fixed ground circle (emissive `magic_circle_arcane` decal on `disc_planar`, dark decal under it, slow `Spin`), a counter-spinning `ring_flat` band (`Kit.surface` strip), rising `rune_glyphs_4x4`; Outro layers for the release burst so `handle:Stop()` plays it.
- **Anchor / space:** circle at the caster's feet, parented to the live folder, not welded (the caster may turn; the circle stays). If the caster moves while channelling, weld the root's PrimaryPart to the HumanoidRootPart yourself (unanchor it, add a WeldConstraint) before `Kit.loop`; `Kit.spawn` `weldTo` is for one-shots (proposal).
- **Cue timing:** intro: circle FadeIn 0.3 s scaling 0.6 -> 1 (the ORB ring completes at 0.95 s; a channel should arm faster); loop until release; outro burst 0.3 s and circle FadeOut 0.4 s.
- **What the player reads at distance:** a violet circle on the floor turning slowly with an inner ring turning the other way and glyphs rising; on release a flash and a quick collapse.
- **Inputs:** circle size (area of the spell), Spin speed (calm vs urgent), emissive strength (5 reads as light; 20 blooms), rune rate (busy vs calm).
- **Effects of each input:** Spin above about 90 deg/s reads as panic; Emissive 20 on a bright floor blooms out the symbol detail.
- **When another technique fits better:** a symbol that must face the camera (on a hand or above the head) uses the ORB locked particle; a one-shot cast with no hold uses `charge-ups.md` timing; a spell that opens a gateway is `portals.md`.

## Adaptations
- **Tested (reference): recolour a spell school.** ARZIE-PURPLE -> ARZIE-BLUE: hue -30 deg on all colours at the same saturation, Brightness 7 -> 12 to match luminance (`evidence/ref/ARZIE-BLUE/r02_close_slow.jpg`). Use for school colours (`Kit.retint` + `Kit.hueShift`; hueShift sets an absolute hue).
- **Tested (reference): charge ring -> persistent field.** LOVE's charge ring became VOIDSTORM's always-on storm (retime x2.66, scale 1.92, darker), so a cast circle can become a lingering zone (`evidence/ref/VOIDSTORM/r13_wide_steady.jpg`).
- **Tested (our kit, mechanics):** emissive decal glow vs no glow (`evidence/tests/mesh_tech_02_emissive_uv_neon.jpg` vs `evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`); scrolling ring decal (mechanics only), Kit.loop intro / Stop / Outro in KitSelfTest (`evidence/tests/KIT-SELFTEST/k01_wide.jpg`).
- **Proposed (untested): pictogram cluster for a themed spell.** TIMEKILLINGA layout with 3 copies and one dark-rim hand layer; keep to 1-2 faces per copy to avoid the muddy centre.
- **No direct example:** a teleport / blink spell. Nearest evidenced: ORB entry (dark dot 0.15 s -> full 1.05 s) as the arrive, ARZIE ground flash as the depart; needs a test of both on one frame pair.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

local function buildChannel(radius: number): Model
	local root = Kit.root("ArcaneChannel")
	local circle = Kit.mesh(root, "disc_planar", { Name = "Circle", Scale = radius, CFrame = CFrame.new(0, 0.05, 0),
		Loop = true, FadeIn = 0.3, FadeOut = 0.4, Scale0 = 0.6, Scale1 = 1, Spin = Vector3.new(0, 30, 0) })
	Kit.decal(circle, { Name = "Dark", Texture = T.magic_circle_arcane, Color = "#110a22", ZIndex = 1 })
	Kit.decal(circle, { Name = "Glow", Texture = T.magic_circle_arcane, Color = "#9a6bff", Emissive = 8, ZIndex = 2 })
	local band = Kit.mesh(root, "ring_flat", { Name = "Band", Scale = radius * 0.75, CFrame = CFrame.new(0, 0.08, 0),
		Loop = true, FadeIn = 0.3, FadeOut = 0.3, Spin = Vector3.new(0, -50, 0) })
	-- a strip that runs around the ring is a surface (Edit-mode template build); the negative Spin above carries the flow
	Kit.surface(band, { Texture = T.energy_strip, Color = "#c6a8ff", Emissive = 10 })
	local a = Kit.attachment(root.PrimaryPart, "Centre", CFrame.new(0, 0.3, 0))
	Kit.emitter(a, { Name = "Runes", Texture = T.rune_glyphs_4x4, Flipbook = "4x4", FlipMode = "Random", Loop = true,
		Rate = 6, Life = { 1, 1.5 }, Speed = { 1, 3 }, Shape = "Disc", ShapeStyle = "Surface", Size = { { 0, 0.8 }, { 1, 0.4 } },
		Transparency = { { 0, 1 }, { 0.2, 0 }, { 1, 1 } }, Color = "#d9c6ff", LE = 1, Brightness = 4, Tier = 2 })
	Kit.emitter(a, { Name = "Backing", Texture = T.void_smoke_8x8, Flipbook = "8x8", Loop = true, Rate = 2, Life = 2,
		Orientation = "VelocityPerpendicular", Speed = 0.01, Size = radius * 2.2, Color = "#1a0f33", LE = -1,
		Brightness = 0.3, ZOffset = -0.02 })
	Kit.emitter(a, { Name = "Release", Texture = T.star_flare_6pt, Outro = true, Count = 1, Life = 0.3,
		Size = { { 0, radius * 1.5 }, { 1, 0 } }, Color = "#ffffff", LE = 1, Brightness = 5, ZOffset = 1 })
	Kit.emitter(a, { Name = "ReleaseSparks", Texture = T.glint_4x4, Flipbook = "4x4", Outro = true, Count = 24,
		Life = { 0.3, 0.6 }, Speed = { 20, 40 }, Drag = 6, Spread = 180, Size = 0.6, Color = "#c6a8ff", LE = 1, Brightness = 6 })
	return root
end

-- hold: local fx = buildChannel(5); fx.Parent = Kit.container(); fx:PivotTo(CFrame.new(feet))
-- local h = Kit.loop(fx, { onDone = function() fx:Destroy() end })
-- release: h:Stop()   -- loop layers stop, Outro layers fire, circle fades
```

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Filled bright disc as the circle | caster flattened against a white plate | outline symbol + dark backing |
| Symbol as a fast particle stream | sigil flickers and pops each cycle | rate x life >= 2, transparency 1/0/1, or a decal mesh |
| Non-emissive decal | circle reads as paint, not light (mesh_tech_01) | Emissive 5-20 |
| Too many copies of the pictogram | bright muddy centre (TIMEKILLINGA, 15 faces) | max 3 copies, 1-2 faces each |
| All icons move the same way | one undifferentiated cloud | one motion per icon class (ANON) |
| Circle welded to a turning caster | circle swings with every turn | world-fixed unless the caster moves |
| Circle on the floor at ZOffset 0 with a ground decal under it | flicker where the two layers fight | lift the mesh 0.05 studs; floor particles step ZOffset by 0.001 (auras study) |
| Bright symbol stays after the effect | the spell seems to keep going | bright parts leave first (< 1 s), rays and halo after (ORB) |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Hero symbol | one symbol is the clear read in the wide sheet | Artistic direction |
| Symbol crispness | lines of the circle readable at 30 studs | Texture and mesh quality |
| Backing | each bright symbol has a dark partner | Colour and lighting |
| Counter-motion | at least two parts turning or scrolling opposite ways | Motion |
| Arm / release | channel state readable; release on one frame | Timing and impact |
| Depth | circle on the floor, sigils and orbiters at distinct depths, no z-fighting | Layering and depth |
| Shape | outline shapes; caster silhouette not covered | Shape and silhouette |
| Backdrops | symbol readable on the sky and on a dark floor (ICE-BARRAGE r15) | Colour and lighting |
| Cost | circle + band = 2 meshes; loop particle count small (proposal: under 150 alive) | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `charge-ups.md` | the circle is the charge; dip 0.3-0.4 s before release |
| `energy-orbs.md`, `projectiles.md` | release spawns the orb on the Stop frame; circle fades 0.4 s |
| `portals.md` | a vertical circle becomes a portal rim |
| `vortexes.md` | a circle can grow into a tangent-carrier ring for a lasting field |
| `holy-energy.md`, `dark-energy.md` | school colour and value ladder applied on top of the same circle |
| `auras.md` | a buff keeps a small sigil above the head as a persistent aura |
