# Wind

**Start from (1.2.0):** `../craft/recipes/slash.md` (streaks, speed lines, dashes) and `../craft/recipes/aura.md` (motion classes); no demo is wind. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "a gust / wind blast", "dash with a wind burst", "air slash", "tornado" (rotation: see `vortexes.md`), "wind aura", "jump pad or updraft", "leaves blown by wind".

Not this file: a blade cut that happens to be pale (`slashes.md`), the full tornado or whirlpool rotation system (`vortexes.md`), weather that runs for minutes (`environmental.md`).

**The reference library has no direct wind example.** No effect in the 64 inventory keys is a gust, air blast, tornado or wind aura. This file is built from the wind-like layers that do exist inside other effects (listed below) and labels every untested choice as a proposal.

## What the player must read
- **Gameplay need:** direction and force of moving air: where a push goes, where a dash went, where an updraft lifts. Wind is invisible, so the player reads what it draws (stroke lines) and what it carries (dust, leaves, debris).
- **Camera distance:** dash and gust at 10-30 studs (proposal; same range as the CHARA slash sheets), area updrafts at 20-40 studs.
- **The one thing:** thin curved stroke lines that draw on fast along the push direction and trail off, plus something solid being carried. Filled shapes read as smoke.

## Reference evidence (nearest techniques, no direct example)
| Key | Wind-like layer it contains | Evidence |
|---|---|---|
| FIREBALL | "Wind39" swooshes: crescent sprite, VelocityPerpendicular, size 0 -> 35 over 0.5-1 s, transparency 0 -> 0.52 by 0.2 of life -> 1, rot speed 360, rate 20, unlocked; seen as pale arcs ringing the ball, left behind when it moves | `evidence/ref/FIREBALL/s12_moving_-Z_from_behind.jpg`, `s12_moving_-Z_chase.jpg` |
| KING-AURA | ground "Rotating Wind Circle" / "WindOne": 4x4 OneShot, flat (VelocityPerpendicular), size 0 -> 10 / 11.7 over 1 s, transparency floor 0.53 / 0.894, rot speed +-250, rate 3-5, locked | `evidence/ref/KING-AURA/b14_close_steady.jpg` |
| ICESHOT-1 | muzzle "wind_00000" ring burst (5 particles, speed 35, size to 9 +-3, transparency min 0.944) and impact "wind" haze (size to 11.3, rot speed 52.8-159, life 0.57-0.91) | `evidence/ref/ICESHOT-1/r09_close_slow.jpg` |
| CHARA-SLASH1 | SpeedLine streaks: VelocityParallel, Squash 0.475 -> 2.11, life 0.115-0.2, one #000000 copy at LE -2: frame-wide direction lines from 5 particles | `evidence/ref/CHARA-COMBO/s04_L2_speedlines_slow_0_25x.jpg` |
| MONARCH-FLAMES | short-life crescents (0.1-0.3 s) spawned through an invisible box: "blades everywhere" at zero animation cost | `evidence/ref/MONARCH-FLAMES/b16_close_steady.jpg` |
| TRAIL-1..9 | ribbon length = speed x Lifetime; WidthScale 1 -> 0.562 at 0.792 -> 0 is the reference norm (a taper); 0 -> peak -> 0 (TRAIL-5 only) makes a pointed crescent ribbon | `evidence/ref/TRAIL-9/b24_top_steady.jpg`, `evidence/ref/TRAIL-5/b22_close_steady.jpg` |
| LQ-ROMANTICBLOOM | carried matter: petals falling with accel -2.9 / -5, drag 3, from a Sphere volume | `evidence/ref/LQ-ROMANTICBLOOM/b28_close_steady.jpg` |

Full numbers: `../references/layers/FIREBALL.md` (Wind39), `../references/layers/KING-AURA.md` (ground rows), `../references/studies/chara_study.md`, `../references/studies/trails_cross_study.md`.

## Construction principles
1. **Draw strokes, not volumes.** Thin curling lines (`wind_wisp_4x4`, `trail_streaked`, `speedlines_linear_4x4`) that draw on and trail off. FIREBALL's swooshes are pale arcs at about 50 % transparency by 0.2 of life; nothing in them is solid.
2. **Direction is everything.** Use VelocityParallel or a Squash ramp so strokes stretch along the push (CHARA SpeedLine Squash 0.475 -> 2.11), and keep all strokes in one direction family per gust (the "one cut line" rule of the slash study applies to a gust).
3. **Curves for wind, straight lines for speed.** Curved crescents / wisps read as air (Wind39 rotation 360 deg/s while growing); straight streaks read as velocity. A gust uses both: curves at the source, streaks along the path.
4. **Carry something with value.** Pale wind on a pale sky disappears. Dust (`dust_specks`), leaves / petals (`leaf_petal`), small debris (`debris_chunks_4x4`, `rock_chunks_2x2`) at LE 0 give the gust a dark, solid read and show its force (proposal; ROMANTICBLOOM petal motion is the evidenced drift).
5. **Low opacity, short life.** Strokes 0.2-0.7 s (our `wind_wisp_4x4` design range 0.4-0.7; CHARA streaks 0.115-0.2 s), transparency 0.3-0.6 at best; ground swirls 1 s at transparency >= 0.5 (KING WindOne).
6. **Tint from context.** FIREBALL's swooshes are tinted fire orange (#ff7834), ICESHOT's wind ring near-black (#1f1f1f) and its haze pale blue (#b0d1ff): wind takes the palette of the ability that makes it. Pure white wind only where the background is darker.
7. **Ground contact sells the force.** A flat expanding swirl under the source (KING ground rows, VelocityPerpendicular, size 0 -> 10-12 over 1 s, rot speed +-250) and dust thrown outward along the floor.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 17323225068 | ring: 4x4 small broken dotted rings (wall 02 r2 c5) | PE | 4x4 OneShot | 1 NEG(4) | 2.5 | 15.7 | VPerp VPar | CHARA-SLASH1, ICESHOT-1 |
| 17334135713 | spark / dot cluster: single tiny dot, off-centre (wall 02 r3 c5) | PE | none | 1 | 35 | 1.0 | FC VPar | ICESHOT-1, MONARCH-FLAMES |
| 18734775448 | not labelled (wall 14 r4 c5) | Tr | none | 0.50 | 10 | n/r | n/r | TRAIL-5, TRAIL-6 |
| 18734793824 | not labelled (wall 14 r4 c6) | Tr | none | 0.50 | 10 | n/r | n/r | TRAIL-5, TRAIL-6 |
| 14066311352 | spark / dot cluster: 8x8 grid of tiny ticks/dots (wall 01 r1 c1) | PE | 4x4, 8x8 OneShot | 0 | 15 | 1.4 | FC VPar | MONARCH-FLAMES |
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | KING-AURA |
| 13997926164 | flame flipbook: 4x4 jagged flame sprites (wall 02 r1 c1) | PE | 4x4 OneShot | -1.75 NEG(22) | 5 | 5.0 | VPar | CHARA-SLASH1 |
| 139071870446239 | ring: thin swirling ring (wall 02 r2 c1) | PE | none | 1 | 25 | 12.9 | VPerp | ICESHOT-1 |
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | KING-AURA |
| 16879789169 | soft glow: round soft blob (wall 02 r3 c4) | PE | none | 1 | 1 | 7.3 | FC VPerp | FIREBALL |
| 104922764134050 | slash flipbook: 4x4 crescent frames shrinking (wall 02 r3 c6) | PE | 4x4 OneShot | 0 | 3 | 29.1 | VPerp | ICESHOT-1 |
| 12386378844 | hard glow / core: small bright dot with soft halo (wall 02 r4 c1) | PE | none | 1 | 7.5 | 1.3 | FC | ICESHOT-1 |
| 131290109763904 | spark / dot cluster: 8x8 tiny sparks (wall 02 r4 c2) | PE | 8x8 OneShot | 1 | 20 | 17.8 | VPar | ICESHOT-1 |
| 14850595833 | ring: broken thin ring arcs (wall 02 r4 c3) | PE | none | 0 | 1.3 | 13.0 | VPerp | ICESHOT-1 |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Source swirl | flat expanding flipbook | floor attachment under the source | `wind_wisp_4x4`, `ring_expand_4x4` | size 0 -> 10-12 over 1 s, rot +-250, transparency >= 0.53 (KING) | 2 |
| Gust strokes | VelocityParallel wisps, unlocked | source attachment, emitting along the push | `wind_wisp_4x4` | life 0.4-0.7, Squash ramp up to about 2 (CHARA), transparency 0.3 -> 1; proposal for counts | 1 |
| Swoosh arcs | VelocityPerpendicular crescents growing | around a moving body | `slash_arc`, `wind_wisp_4x4` | size 0 -> 1.5x the body, rot 360 deg/s, rate 20, life 0.5-1 (Wind39) | 2 |
| Speed lines | streak flipbook, Squash | along the path | `speedlines_linear_4x4` | life 0.115-0.2, Squash 0.475 -> 2.11, one #000000 copy LE -2 (CHARA) | 1 |
| Dash ribbon | Trail on two attachments perpendicular to motion | torso / weapon | `trail_streaked`, `speedline_strip` | length = speed x Life (trails rule 1); WidthScale 0 -> peak 0.1-0.15 -> 0 for a pointed gust (TRAIL-5 profile), or the 1 -> 0.562 -> 0 taper | 1 |
| Carried matter | dust / leaves / chips, LE 0 | source, thrown along the push, drag | `dust_specks`, `leaf_petal`, `debris_chunks_4x4` | proposal: drag 3-5, slight gravity; petal drift accel -3 to -5, drag 3 (ROMANTICBLOOM) | 2 |
| Pressure ring | ring burst at the source, near-transparent | source | `shockwave_ring` | 5 particles, speed 35, size to 9, transparency 0.944 (ICESHOT wind_00000) | 3 |
| Mesh gust (alt.) | `crescent_wide` / `spiral_ribbon` mesh + `Kit.surface` | source, oriented along the push | `trail_streaked` surface | proposal, not filmed: a surface on `crescent_flat` is filmed static (`evidence/tests/mesh_tech_06_surface_variants.jpg`), `crescent_wide` and `spiral_ribbon` are not; `Spin` sweeps it | 3 |

## Timing
All values below are proposals unless a source is named.
| Phase | Values |
|---|---|
| Wind-up | optional inward strokes 0.2-0.3 s before release (inverse of the gust; mirrors the 0.3-0.4 s anticipation rule of the slash and Love studies) |
| Release | strokes and pressure ring on the release frame; ribbon on during the dash only |
| Travel | strokes 0.4-0.7 s; speed lines 0.115-0.2 s (CHARA) |
| Settle | ground swirl to 1 s (KING), carried dust 1-2 s with drag |
| Persistent updraft | continuous strokes rising, no global beat (auras_cross_study: overlap, not cycles) |

## Worked authoring decision
**Request:** "a dash: the player bursts 20 studs forward and leaves a gust behind."
- **Gameplay need:** where the player went and how fast, readable from behind and from the side at 10-30 studs, without hiding the character at the end of the dash.
- **Technique (proposal, no direct example):** a Trail between two torso attachments (perpendicular to the dash) carrying `trail_streaked`, plus a one-shot burst of `wind_wisp_4x4` strokes and CHARA-style speed lines at the start point, plus dust thrown backward along the floor. Nearest evidence: CHARA speed lines (direction from Squash), FIREBALL swooshes (curved pale arcs), trails study (length = speed x life).
- **Anchor / space:** Trail on the character (pose-following); the burst spawned in world space at the start CFrame, facing the dash direction (`Kit.spawn(template, CFrame.lookAt(start, finish))`), so strokes stay where the dash began.
- **Cue timing:** burst on the dash start frame; Trail enabled for the dash duration (`Delay = 0`, `Duration` = dash time), Life chosen from the length you want: at 80 studs/s, Life 0.25 gives about 20 studs (trails rule 1); dust 1-1.5 s.
- **What the player reads:** a streak ribbon showing the path, curls of air at the start point, dust kicked back. From behind, the ribbon collapses (edge-on): the start-point curls and dust carry the read.
- **Inputs:** Trail Life (ribbon length), stroke count and opacity (force), dust count and drag (how heavy the gust feels), tint (ability palette).
- **When another technique fits better:** a spinning wind column is `vortexes.md` (tangent carriers); a ranged wind blade is a crescent sprite or mesh in `slashes.md` / `projectiles.md`.

## Adaptations
- **No direct example.** Nearest evidenced techniques: Wind39 swoosh arcs (FIREBALL), KING ground wind circles, CHARA speed lines, trail ribbons, ROMANTICBLOOM petal drift.
- **Still requires testing:** (1) whether `wind_wisp_4x4` strokes read at 30 studs on the sky without a dark carried layer; (2) stroke opacity vs readability (FIREBALL's are at 50 % by 0.2 of life and read only close); (3) the Trail edge-on collapse from the chase camera (trails rule 7: FaceCamera or orient the part along velocity); (4) a mesh gust (`crescent_wide` with a `Kit.surface` and `Spin`) vs sprite strokes.
- **Proposed (untested): updraft / jump pad.** `KING` ground swirl + rising `aura_streak_rise` strokes (VelocityParallel, accel up) + lifted leaves; test that strokes read above a bright floor.

## Build sketch with VFXKit
Sketch, not yet run in Studio. Every number not tagged with a source is a proposal.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- one-shot gust at the dash start; root faces the dash (-Z = forward)
local function buildGust(): Model
	local root = Kit.root("DashGust")
	local c = root.PrimaryPart
	local src = Kit.attachment(c, "Src")
	local floor = Kit.attachment(c, "Floor", CFrame.new(0, -2.8, 0))
	Kit.emitter(src, { Name = "Strokes", Texture = T.wind_wisp_4x4, Flipbook = "4x4", Count = 8, Life = { 0.4, 0.7 },
		Direction = "Back", Speed = { 25, 45 }, Drag = 4, Spread = { 25, 15 }, Orientation = "VelocityParallel",
		Size = { { 0, 3 }, { 1, 7 } }, Squash = { { 0, 0.5 }, { 1, 2 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
		Color = "#dfe9f2", LE = 0.4, Brightness = 2, Role = "primary" })
	Kit.emitter(src, { Name = "SpeedLines", Texture = T.speedlines_linear_4x4, Flipbook = "4x4", Count = 5,
		Life = { 0.115, 0.2 }, Direction = "Back", Speed = 30, Orientation = "VelocityParallel",
		Size = { { 0, 6 }, { 1, 12 } }, Squash = { { 0, 0.475 }, { 1, 2.11 } }, Color = "#ffffff", LE = 0.5, Brightness = 6 })
	Kit.emitter(src, { Name = "SpeedLinesDark", Texture = T.speedlines_linear_4x4, Flipbook = "4x4", Count = 2,
		Life = { 0.115, 0.2 }, Direction = "Back", Speed = 30, Orientation = "VelocityParallel",
		Size = 9, Squash = { { 0, 0.475 }, { 1, 2.11 } }, Color = "#000000", LE = -2, Brightness = 6, ZOffset = 1.6 })
	Kit.emitter(floor, { Name = "GroundSwirl", Texture = T.wind_wisp_4x4, Flipbook = "4x4", Count = 2, Life = 1,
		Size = { { 0, 0 }, { 1, 11.7 } }, Transparency = { { 0, 1 }, { 0.5, 0.6 }, { 1, 1 } }, RotSpeed = { -250, 250 },
		Orientation = "VelocityPerpendicular", Speed = 0.02, Color = "#dfe9f2", Brightness = 1, Tier = 2 })
	Kit.emitter(floor, { Name = "Dust", Texture = T.dust_specks, Count = 10, Life = { 1, 1.5 }, Direction = "Back",
		Speed = { 15, 30 }, Spread = { 40, 10 }, Drag = 3, Accel = Vector3.new(0, -4, 0), Size = { { 0, 2 }, { 1, 4 } },
		Transparency = { { 0, 0.2 }, { 1, 1 } }, Color = "#6b6257", LE = 0, Brightness = 1, Tier = 2 })
	return root
end

-- on the character: a dash ribbon, enabled for the dash only (attachments across the torso)
local function addDashTrail(torso: BasePart, dashTime: number)
	local a0 = Kit.attachment(torso, "DashL", CFrame.new(-1.2, 0, 0))
	local a1 = Kit.attachment(torso, "DashR", CFrame.new(1.2, 0, 0))
	return Kit.trail(torso, a0, a1, { Texture = T.trail_streaked, Life = 0.25, Duration = dashTime, Delay = 0,
		Width = { { 0, 0 }, { 0.4, 1 }, { 1, 0 } }, Transparency = { { 0, 0.3 }, { 1, 1 } },
		Color = "#e8f0ff", LE = 0.7, Brightness = 2, FaceCamera = true })
end
```
The Trail carries cue attributes (Delay / Duration), so `Kit.play` on a model that contains it opens and closes it; for a Trail parented to the character, call `Kit.play(torso)` only if nothing else under the torso carries cue attributes, or toggle `Enabled` yourself.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Filled soft sprites as "wind" | reads as smoke or steam | thin stroke textures only |
| Pure white strokes on a bright sky | invisible gust | context tint and a dark carried layer (dust, debris) |
| Strokes in random directions | no push direction, reads as sparkle | one direction family per gust, VelocityParallel |
| Ribbon on a non-rotating carrier | collapses to a line from some angles (TRAIL-6 edge-on) | FaceCamera or orient the part along velocity |
| Strokes that last over 1 s | gust feels like fog | 0.2-0.7 s |
| No ground contact | the gust floats, no force | flat swirl + dust along the floor |
| Same stroke count at every distance | noise up close, nothing at 60 studs | fewer, longer strokes as Tier 1; extra curls Tier 2-3 |
| Wind in a different hue from the ability | looks pasted on | tint strokes with the ability's element or keep them neutral |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Direction | from side and top, every stroke shares the push direction | Motion |
| Visibility | strokes or carried matter readable on sky and grey floor at 30 studs | Colour and lighting |
| Force | dust / debris shows the push (moves fast, then drags to a stop) | Motion |
| Restraint | the character is visible at the end of the dash | Shape and silhouette |
| Timing | strokes on the release frame, gone by 0.7 s; dust settles by 1.5 s | Timing and impact |
| Texture | strokes are thin and tapered, no soft blobs | Texture and mesh quality |
| Depth | dark speed line in front (ZOffset 1.6), swirl on the floor | Layering and depth |
| Quality 1 | the push direction still reads with Tier 2-3 strokes off | Technical quality and optimisation |
| Cost | burst <= about 30 particles; Trail only during the dash | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `vortexes.md` | a tornado = wind strokes on a tangent carrier ring; the gust is its release |
| `slashes.md` | air slash: the crescent body is a slash, the curls and speed lines come from here |
| `projectiles.md` | a travelling wind blade; swooshes around the body as FIREBALL's Wind39 |
| `fire.md`, `ice.md` | wind tinted by the element (orange swooshes, ice "wind" haze) |
| `environmental.md` | blowing leaves or dust over a zone |
| `ground-impacts.md` | the landing after a wind jump: dust ring along the floor |
