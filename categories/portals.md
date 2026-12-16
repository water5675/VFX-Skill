# Portals

**Start from (1.2.0):** `../craft/recipes/orb.md` (rings, globe outline) and `../craft/recipes/aura.md` (orbit); no demo is a portal. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "portal", "rift / tear in space", "gateway that opens and closes", "teleport door", "summoning gate", "black hole on the wall", "dungeon entrance swirl".

Not this file: the swirl around a storm or a pull-in (`vortexes.md`), the floor circle of a spell (`magical-abilities.md`), the dark value plan (`dark-energy.md`).

**No direct example.** No captured reference is a portal. The nearest are a camera-facing violet ring that "reads like a portal" (R6-AURA), a sigil with a dark body (ORB), a black-hole focal point (GALACTIC-AURA), and our own tested emissive decal on a flat mesh. Everything portal-specific below is a proposal built from those parts.

## What the player must read
- **Gameplay need:** "there is a hole here, and it leads somewhere". The player reads an opening (a darker or different interior) with an energetic edge, and its state: opening, open, closing.
- **Camera distance:** world portals at 20-80 studs, often from the side; spell portals at 15-30.
- **The one thing:** a bright, moving rim around an interior that is clearly different from the world behind it (darker, or a different hue). A bright filled disc reads as a shield or an orb, not a hole.

## Reference evidence
| Key | What it shows for portals (nearest technique) | Evidence |
|---|---|---|
| R6-AURA | camera-facing violet ring about 6-7 studs that "reads like a portal": outline-only sigils (2.93 / 3.01), chromaticfloor ring 0 -> 7.72, Glare 9.16; dark cloud behind it (LE -4, Br 20, 0 -> 7.36, ZOffset -0.002); the same set lying flat on the floor through VelocityPerpendicular at speed 0.0001-0.01 | `evidence/ref/R6-AURA/b13_close_steady.jpg`, `b13_wide_startup.jpg` |
| ORB | sigil ring + dark body construction: dark halo LE -1 / -10 at Br 0.3, 0.9-1.4x the ring, behind (ZOffset -0.001 to -0.02); white core in front (ZOffset 1); entry dark dot 0.15 s -> ring complete 0.95 s; exit bright < 1 s, halo 2.35 s; at 120 studs only "white centre in dark rim" survives | `evidence/ref/ORB/b12_wide_startup.jpg`, `b12_wide_shutdown.jpg`, `s10_gameplay_distance_120.jpg` |
| GALACTIC-AURA | black-hole stack: #000000 sprite, LE 0, LightInfluence 1, size 0.4, rate 40, ZOffset 1.1, on top of a glowing rim ring (0.4 -> 0.75, ZOffset 1); floor swirl 1.1 -> 7.45 | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg` |
| VOIDSTORM | darkness as the shape: black ring of clouds around a lit centre seen from the top; interior beams | `evidence/ref/VOIDSTORM/r13_top_steady.jpg` |
| LQ-FLAMECROWN | two ring beams scrolling in opposite directions (speed +3 / -3, width 12, curve +-2.4, 40 segments, Static) | `evidence/ref/LQ-FLAMECROWN/b36_close_steady.jpg` |
| ICE-BARRAGE | always-on sigils (rate 17.2, life 1.17, about 10 studs) as an "open" state; on a dark backdrop they read as royal blue with runes | `evidence/ref/ICE-BARRAGE/r15_close_bg_dark.jpg` |
| Tests | emissive magic-circle decal glows on a flat mesh; scrolling emissive ring decals (mechanics only: straight stripes, not a ring look); ForceField only shows a rim | `evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`, `evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg` |

Full numbers: `../references/effects/R6-AURA.md`, `../references/effects/ORB.md`, `../references/effects/GALACTIC-AURA.md`, `../references/mesh-vfx.md`.

## Construction principles
1. **World-fixed, not camera-facing.** A camera-facing sprite (R6 halo) turns with the camera and looks wrong from the side. A portal on a wall or in the air must be a plane: a flat mesh (`disc_planar`, `ring_flat`) rotated upright, or particles with `Orientation = "VelocityPerpendicular"`, speed about 0 and `Direction = "Front"` on a rotated part (the R6 floor stack uses this trick lying flat; standing it upright is a proposal).
2. **Dark interior, bright rim.** Interior darker than the world (ORB dark halo LE -1 / -10, GALACTIC #000000 LI 1); rim bright and saturated. `portal_disc` is drawn this way (dark centre, energetic rim).
3. **Interior must move differently from the rim.** Rim spins one way, interior swirl the other (FLAMECROWN counter-scroll); interior swirl slower and darker (`vortex_swirl` with low RotSpeed).
4. **Depth by stacking along the normal.** Back to front: dark interior disc, slow swirl, rim, sparks thrown outward. Separate the planes by 0.05-0.1 studs or by ZOffset steps (auras study: ground step 0.001; ORB dark halo -0.001 to -0.02).
5. **Edge leaks into the world.** A few sparks or wisps fly out of the rim and fall or drift away; that tells the player the edge is energy, not a painted ring (proposal; GALACTIC orbiters leave star trails life 0.5).
6. **Open and close are events.** Open from a point (ORB dark dot first, ring last); close by shrinking the rim inward, then a small flash (proposal). Bright parts leave first, dark residue after (ORB exit).
7. **Check the side view.** A flat portal is a line from the side. Give it a thickness: a short `tube` or `ring_band` rim (proposal) or sparks with sideways spread.
8. **Size against the player.** A walk-through door is taller than the character (proposal: radius 4-5 studs for a 5-stud avatar); a spell rift can be small. The ORB at 120 studs shrinks to "white centre in dark rim", so a distant portal needs the rim and the light pool, not detail.
9. **Light the surroundings.** A coloured PointLight at the rim tints the floor and walls (ORB #5555ff, range about 1.5x the body).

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
| Interior | dark disc, upright, low ZIndex dark decal + dim swirl decal | world plane | `disc_planar` + `portal_disc`, `void_smoke_8x8` | dark: LE -1 to -10 at Br 0.3 (ORB), #000000 LI 1 (GALACTIC); `portal_disc` LE 0-0.6 | 1 |
| Rim | emissive ring strip as a `Kit.surface`, Spin (a drawn ring such as `gyro_ring` is a `Kit.decal` on `disc_planar` instead) | same plane, 0.05 studs in front | `ring_flat` + `energy_strip` surface | Emissive 5-20 (mesh_tech_02 is a decal board; give a surface Emissive 3 or more); `Spin` instead of Scroll (proposal, not filmed upright) | 1 |
| Counter rim | second ring, opposite Spin | same plane | `ring_flat` + `arc_ring_4x4` as a particle, or ring beams | scroll +3 / -3 (FLAMECROWN) | 2 |
| Swirl | slow rotating sprite or decal, darker than the rim | interior | `vortex_swirl` (spin with RotSpeed) | proposal: RotSpeed 30-90 | 2 |
| Rim thickness | short band seen from the side | rim | `ring_band` | proposal | 2 |
| Edge leaks | sparks thrown out tangentially | rim carrier, Disc Surface | `glint_4x4`, `ember_dots` | trails life 0.5 (GALACTIC orbiters) | 3 |
| Ground glow | flat ring under the portal | floor | `ground_aura_ring` | 0 -> 20-29 at transparency min 0.894 (KING) | 3 |
| Light | coloured PointLight | rim centre | none | #5555ff, range about 1.5x the portal, Br 1 (ORB) | 2 |
| Open / close flash | core glare on the open and close frames | centre | `hard_glow`, `star_flare_6pt` | life 0.75, ZOffset 1 (ORB core) | 2 |

## Timing
Portal timings are proposals scaled from the nearest references.
| Phase | Values |
|---|---|
| Open | dark point 0.15 s, dark disc grows to 0.5 s, rim completes by 0.95-1.05 s (ORB entry); R6 halo first at 0.4 s, full 1.0 s |
| Open (fast, gameplay) | proposal: whole sequence compressed to 0.4-0.5 s with `Kit.retime(root, 0.45)` |
| Steady | no global pulse in any reference (ORB, R6, GALACTIC): flicker and counter-spin only |
| Close | rim shrinks inward 0.3-0.5 s (proposal); bright core gone by 0.65 s, dark halo by 2.35 s (ORB exit) |

## Worked authoring decision
**Request:** "a portal on the wall of the lobby that players walk into to teleport."
- **Gameplay need:** a door that reads at 20-80 studs from any angle, stays open forever, and shows "active" clearly. Players walk through it, so nothing must block the view of where to step.
- **Technique:** world-fixed mesh stack: interior `disc_planar` with a dark `portal_disc` decal and a dim swirl decal; rim `ring_flat` with an emissive `Kit.surface` strip turning with `Spin`; counter rim spinning the other way; a few edge sparks; PointLight. Run as `Kit.loop`.
- **Anchor / space:** root placed at the wall with its PrimaryPart rotated so the mesh plane faces out of the wall (`ring_flat` and `disc_planar` are flat in XZ: rotate 90 deg about X to stand them up). Not welded.
- **Cue timing:** intro FadeIn 0.3-0.5 s on all meshes, loop forever; `handle:Stop()` only when the portal is disabled.
- **What the player reads at distance:** a glowing coloured ring with a dark centre on the wall and a coloured light pool on the floor; from the side a bright band plus sparks.
- **Inputs:** portal radius (door size), rim Emissive (5 reads as light; 20 blooms), interior darkness (hole vs disc), spin speed (calm vs unstable).
- **Effects of each input:** a light interior makes it a shield; spin above about 90 deg/s reads as dangerous.
- **When another technique fits better:** a portal that opens for one second for a spell or a summon can use the R6 camera-facing ring (faster to build, fine from the front); a pull-in or storm is `vortexes.md`.

## Adaptations
- **No direct example.** Nearest evidenced techniques: R6 ring + dark cloud (camera-facing), ORB sigil + dark body (open / close order), GALACTIC black-hole stack, FLAMECROWN counter-scrolling rings, our emissive decal on a flat mesh (`evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`). What needs testing: `disc_planar` and `ring_flat` stood upright (double-sided set at import; check the back face), interior darkness on a bright and a dark wall, the side view, `portal_disc` at Emissive 0 vs 5.
- **Proposed (untested): ORB -> portal.** Flatten the ORB stack into a world plane: dark halo -> interior disc, sigil -> rim decal, motion arcs -> edge sparks; retime the entry x0.45 for gameplay.
- **Proposed (untested): horizontal rift on the floor.** VOIDSTORM seen from above is already a black ring around a lit centre (evidence/ref/VOIDSTORM/r13_top_steady.jpg); laid flat and shrunk it is a floor rift, built as in `vortexes.md`.
- **Proposed (untested): VelocityPerpendicular particle portal.** The R6 floor stack stood upright with Direction Front; cheaper than meshes, softer edges.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

local UPRIGHT = CFrame.Angles(math.rad(90), 0, 0) -- flat XZ meshes -> facing local -Z / +Z

local function buildPortal(radius: number, hue: string): Model
	local root = Kit.root("Portal")
	local inner = Kit.mesh(root, "disc_planar", { Name = "Inner", Scale = radius, CFrame = UPRIGHT,
		Loop = true, FadeIn = 0.5, FadeOut = 0.5, Scale0 = 0.05, Scale1 = 1, Spin = Vector3.new(0, 25, 0) })
	Kit.decal(inner, { Name = "Hole", Texture = T.portal_disc, Color = "#0b0714", ZIndex = 1 })
	Kit.decal(inner, { Name = "Swirl", Texture = T.vortex_swirl, Color = hue, Alpha = 0.6, Emissive = 2, ZIndex = 2 })
	local rim = Kit.mesh(root, "ring_flat", { Name = "Rim", Scale = radius * 1.05, CFrame = CFrame.new(0, 0, -0.05) * UPRIGHT,
		Loop = true, FadeIn = 0.4, FadeOut = 0.3, Scale0 = 0.2, Scale1 = 1, Spin = Vector3.new(0, -60, 0) })
	-- strips that run around a ring are surfaces (Edit-mode template build); Spin carries the flow
	Kit.surface(rim, { Texture = T.energy_strip, Color = hue, Emissive = 12 })
	local rim2 = Kit.mesh(root, "ring_flat", { Name = "CounterRim", Scale = radius * 0.92, CFrame = CFrame.new(0, 0, -0.1) * UPRIGHT,
		Loop = true, FadeIn = 0.5, FadeOut = 0.3, Spin = Vector3.new(0, 40, 0), Tier = 2 })
	Kit.surface(rim2, { Texture = T.energy_strip, Color = "#ffffff", Emissive = 6 })
	local edge = Kit.attachment(root.PrimaryPart, "Edge")
	Kit.emitter(edge, { Name = "Leaks", Texture = T.glint_4x4, Flipbook = "4x4", Loop = true, Rate = 10, Life = { 0.4, 0.8 },
		Speed = { 3, 8 }, Spread = 180, Drag = 2, Accel = Vector3.new(0, -4, 0), Size = { { 0, 0.5 }, { 1, 0 } },
		Color = hue, LE = 1, Brightness = 5, Tier = 3 })
	Kit.emitter(edge, { Name = "Close", Texture = T.star_flare_6pt, Outro = true, Count = 1, Life = 0.3,
		Size = { { 0, radius * 1.2 }, { 1, 0 } }, Color = "#ffffff", LE = 1, Brightness = 4, ZOffset = 1 })
	Kit.light(edge, { Name = "Pool", Color = hue, Range = radius * 3, Brightness = 1, Loop = true })
	return root
end

-- local p = buildPortal(4, "#8c72ff"); p.Parent = Kit.container()
-- p:PivotTo(wallCFrame)               -- local -Z / +Z out of the wall
-- local h = Kit.loop(p)               -- h:Stop() closes it (Close flash, meshes fade)
```
The leak sparks come from a point here; for sparks along the whole rim, move the emitter to a part sized to the portal with a Disc shape (proposal). Which side `UPRIGHT` makes the decal face must be checked in Studio. `Spin` turns around the element's own axes (VFXKit spec), so Spin Y is the plane normal after `UPRIGHT`.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Camera-facing sprite for a wall portal | portal turns with the camera, wrong from the side | world-fixed meshes or VelocityPerpendicular particles |
| Bright filled interior | reads as a shield or orb | dark interior, bright rim only |
| Interior and rim spin together | flat sticker rotating | counter-spin, slower interior |
| Planes at the same depth | z-fighting flicker | 0.05-0.1 stud steps along the normal |
| No side read | invisible line from the side | rim band thickness, sideways sparks |
| Bright parts linger after close | portal seems still open | bright first (< 0.65 s), dark residue after (ORB) |
| Portal stands in the floor | rim cut by a hard line, sparks drawn below the floor (ORB ground sheets) | lift the bottom of the rim above the floor, or sink it fully behind a frame |
| Same colour as the map lighting | portal vanishes on its own map | pick a rim hue opposite the map's key light |
| Non-emissive rim layer | painted ring, no glow (mesh_tech_01) | Emissive 5-20 |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Hole read | interior clearly darker / different from the world behind | Shape and silhouette |
| Angles | readable from front, 45 deg and side | Shape and silhouette |
| Rim | emissive rim visible at 80 studs | Colour and lighting |
| Motion | rim and interior counter-rotate; edge leaks | Motion |
| Open / close | open from a point; close inward; bright first, dark last | Timing and impact |
| Depth | no z-fighting between stacked planes | Layering and depth |
| Texture | rim pattern runs around the ring without a visible seam | Texture and mesh quality |
| Floor contact | rim clear of the floor or framed; light pool on the floor | Layering and depth |
| Cost | 3-4 meshes + 1 low-rate emitter + 1 light per portal (proposal) | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `magical-abilities.md` | a floor circle that stands up into a portal on its final frame |
| `vortexes.md` | a portal that pulls things in adds a tangent-carrier swirl in front of the plane |
| `dark-energy.md` | rift look: black interior with violet rim and black twins |
| `energy-orbs.md`, `projectiles.md` | things launched from a portal spawn at the rim plane on the open frame |
| `environmental.md` | a permanent portal in the world is an environmental loop with Tier-scaled leaks |
| `beams.md` | a beam fired through the portal starts at the rim plane, not at the caster |
| `cinematic-sequences.md` | an arrival through a portal: open, character steps out, close |
