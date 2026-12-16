# Healing

**Start from (1.2.0):** `../craft/recipes/aura.md` (body tiers, sparkle) and `../craft/recipes/orb.md` (floor seal, states by structure); no demo heals. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "heal spell", "regeneration over time", "health pickup", "heal an ally", "healing zone / circle", "revive", "restore effect", "life drain received" (the receiving end).

Not this file: holy damage and smites (`holy-energy.md`), persistent body auras in general (`auras.md`), the bolt that carries a heal to an ally (`projectiles.md`, `beams.md`).

**No direct example.** None of the captured references is a heal. This file assembles a heal from evidenced techniques that do the same visual job (rise, soft burst, ground ring, slow sparkle) and marks every heal-specific number as a proposal. Nothing here has been built or captured as a heal.

## What the player must read
- **Gameplay need:** "this player got health back, and how much / for how long". A heal must be recognisable at a glance and never confused with a hit: no impact flash, no thrown debris, nothing that falls hard.
- **Camera distance:** your own character at 10-20 studs (third person); allies at 20-60 studs in team play, where only a ground ring and a rising column can still read.
- **The one thing:** upward motion in a soft green or gold-green, finished by a brief pulse of plus-sign glints. Rising = gaining; the ring on the floor tells the team who.

## Reference evidence
| Key | What it shows for healing (nearest technique) | Evidence |
|---|---|---|
| AQUA-PART | ambient volume round the body: invisible 5 x 5 x 5 box carrier; rising streaks from the bottom face (VelocityParallel, speed 10, accel (0,15,0), drag 5, size 0 -> 0.19 -> 0, rate 40) that slow near head height; bubble pop by a mid-life size spike (0.37 -> 1.12 -> 0.31 between 0.486 and 0.512 of life); ZOffset -2 / -3 behind the body; specs invisible beyond about 16 studs | `evidence/ref/AQUA-PART/b15_close_steady.jpg`, `b15_wide_steady.jpg` |
| LQ-WHITEWINGS | burst-then-float: hearts speed 25, drag 10, accel (0,10,0), spread 360, size 0 -> 1.6 -> 0 -> 2.1, life 2, LE 1, Br 4; colour keys end black so the fade darkens; white loses contrast on the sky | `evidence/ref/LQ-WHITEWINGS/b30_close_steady.jpg` |
| KING-AURA | ground rings 0 -> 20-29 studs over 1 s at transparency minimum 0.894: presence on the floor without covering it; crossed star glints life 0.2 | `evidence/ref/KING-AURA/b14_close_steady.jpg`, `b14_wide_steady.jpg` |
| LQ-PURP | slow rain from a halo (speed 5, gravity -10, life 5, size 0.2) as a gentle downward sparkle; floor ring flipbook at rate 1 | `evidence/ref/LQ-PURP/b32_close_steady.jpg` |
| R6-AURA | floor stack lying flat (VelocityPerpendicular, speed 0.0001-0.01, y about -2.85); long-life floor rays (life 3-5, squash -0.1 -> 0.9) give a soft exit | `evidence/ref/R6-AURA/b13_close_steady.jpg`, `b13_wide_shutdown.jpg` |
| LQ-ROMANTICBLOOM | three floor puffs growing 1.5 -> 5.4 / 1 -> 3.6 / 1.5 -> 5 with a warm-to-pink gradient; a 4x4 swirl at rotation up to 1000 deg/s as a spinning ripple; weak contrast on pale ground | `evidence/ref/LQ-ROMANTICBLOOM/b28_close_steady.jpg` |
| ICE-BARRAGE | armed-state ring always on while active (rate 17.2, life 1.17): the pattern for a heal-over-time marker | `evidence/ref/ICE-BARRAGE/r08_front.jpg` |

Full numbers: `../references/effects/AQUA-PART.md`, `../references/effects/LQ-WHITEWINGS.md`, `../references/effects/KING-AURA.md`, `../references/studies/auras_cross_study.md`.

## Construction principles
1. **Up, never down.** Main motion rises: streaks from below with accel up and drag (AQUA-PART), glints burst then float (WHITEWINGS speed 25 drag 10 accel up). Only soft sparkle may fall, slowly (PURP rain speed 5).
2. **Soft arrival, no impact.** Grow sizes from 0, fade in over 0.1-0.2 s (proposal); no whiteout, no shake, no debris. A heal that flashes like a hit reads as damage.
3. **A ground ring says who.** Big, faint, flat (KING: to 20-29 studs at 0.894). For a single-target heal use a smaller ring, about 1.5-2x the character width (proposal).
4. **Plus-sign glints are the label.** `heal_plus_glint` in a small burst (proposal 4-8) at the moment the health number changes; this is the only "icon" and must be brief.
5. **Colour: green to gold, with a darker green partner.** No reference sets a heal palette. Proposal: core #eaffd8, body #7dff8a / #3ccf6a, partner #0d3a1c at LE 0 Br 1 (the ARZIE twin rule) so green holds on bright grass and sky. Avoid pure white additive (WHITEWINGS loses contrast on the sky).
6. **Behind the body.** Ambient heal layers at ZOffset -2 / -3 (AQUA-PART) so the character stays readable; only the plus glints come to the front.
7. **Over-time = a quiet loop plus a pulse per tick.** A low-rate loop (rising specks, ring) shows the state; a small burst per tick shows each gain. Pulse rhythm matches the game's tick (proposal: one burst per tick, 0.3-0.5 s long).
8. **Scale with amount.** Bigger heals add layers (ring, column, more glints), they do not just add Brightness.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 115361100558524 | not labelled (wall 09 r4 c5) | PE | none | 1 | 10 | 0.3 | FC | LQ-PURP, LQ-WHITEWINGS |
| 123266658426840 | not labelled (wall 12 r1 c6) | PE | 8x8 OneShot | 1 | 2.8 | 14.4 | FC VPerp | AQUA-PART, KING-AURA |
| 106048361727685 | speedline / streak: thin pointed spindle with a bright core (wall 01 r1 c2) | Bm PE | none | 0 | 7 | 0.3 | VPar | AQUA-PART |
| 107728113301604 | beam strip: wide tile of vertical wavy streaks **(no alpha: LightEmission 1 only)** (wall 01 r3 c6) | Bm | none | 1 | 20 | beam w 1.1 | n/r | R6-AURA |
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | KING-AURA |
| 16503694665 | not readable on the wall (wall 01 r4 c4) | PE | 8x8 Loop @30 | -0.50 NEG(15) | 9.7 | 0.7 | FC | LQ-PURP |
| 11799607237 | smoke flipbook: 8x8 small puffs (wall 02 r2 c3) | PE | 8x8 OneShot | 0.20 | 12 | 5 | FC VPar | KING-AURA |
| 14727016281 | smoke flipbook: 8x8 faint tiny specks (wall 03 r1 c2) | PE | 8x8 OneShot | 0 | 15 | 2.3 | FC VPar | KING-AURA |
| 8030760338 | hard glow / core: small bright dot (wall 03 r3 c6) | PE | none | 1 | 10000 | 0.1 | FCWU | R6-AURA |
| 81379213185698 | not readable on the wall (wall 03 r4 c1) | PE | 8x8 Loop @43.2 | 1 | 10 | 1.6 | FC | R6-AURA |
| 15394194008 | soft glow: small soft dot (wall 03 r4 c4) | PE | none | 0 | 12 | 0.8 | VPar | KING-AURA |
| 85206115924515 | not readable on the wall (wall 04 r1 c4) | PE | 8x8 OneShot | 0 | 15 | 2.8 | FC FCWU | KING-AURA |
| 96084176893980 | other: white square frame outline (HUD-like) (wall 04 r1 c5) | PE | none | 1 | 10 | 0.2 | FC VPerp | R6-AURA |
| 135579750139927 | smoke flipbook: 4x4 grey wisps (wall 05 r2 c1) | PE | 4x4 OneShot | 0 | 3 | 1.4 | VPar | KING-AURA |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Rising streaks | VelocityParallel streaks from a box bottom face | body box carrier (5 x 5 x 5) | `needle`, `aura_streak_rise` (weak teardrop), `speedline_strip` | speed 10, accel (0,15,0), drag 5, size 0 -> 0.19 -> 0 (AQUA-PART); heal size proposal 0 -> 0.3 -> 0 | 1 |
| Ground ring | flat ring, VelocityPerpendicular | feet | `ground_aura_ring`, `ring_double` | 0 -> 20-29 over 1 s, transparency min 0.894 (KING); single target proposal 0 -> 6 | 1 |
| Plus glints | small burst then float | chest | `heal_plus_glint` | speed 25, drag 10, accel (0,10,0) (WHITEWINGS rider set); count 4-8 (proposal) | 1 |
| Soft column | upward light column | feet to above head | `light_pillar`, `holy_ray_strip` | proposal: beam 6-8 studs, Width0 small Width1 big, Duration 0.6 | 2 |
| Sparkle | twinkling specs in the volume | body box | `glint_4x4`, `dust_specks` | rate 40, life 2, accel (0,2,0), size 0.2 -> 0.5 -> 0.2 (AQUA-PART Blinking Spec) | 2 |
| Pop | mid-life size spike | body box | `bubble`, `soft_glow` | 0.37 -> 1.12 -> 0.31 at 0.486-0.512 of life (AQUA-PART) | 3 |
| Leaves / petals | gentle fall around the body | sphere volume, Volume style | `leaf_petal` | accel (0,-2.9,0) / (0,-5,0), drag 3, size 0.26-0.49 (ROMANTICBLOOM) | 3 |
| Dark partner | darker green twin of the ring and streaks | same | same textures | LE 0, Br 1, deep colour (ARZIE twin rule; heal colour proposal) | 2 |
| Light | soft green PointLight | chest | none | proposal: Peak 1-2, range 8-10, In 0.1, Out 0.5 | 3 |

## Timing
All heal timings are proposals derived from the nearest references.
| Use | Values |
|---|---|
| Instant heal | ring and streaks fade in 0.1-0.2 s; plus glints at 0.15-0.25 s; column 0.6 s; ring to 1 s (KING ring growth); sparkle tail to 1.5-2 s (AQUA-PART shutdown 1-1.5 s) |
| Heal over time | loop: rising specks and a faint ring (KING / AQUA-PART rates scaled down); per tick: plus glint burst 0.3-0.5 s |
| Revive | longer build: column 1-1.5 s with the ring growing first (KING ring 1 s), then one plus-glint burst and a soft light peak; no whiteout |
| Exit | streaks and glints first; ring and floor rays last (R6: halo 0.9 s, rays 2.3 s) |

## Worked authoring decision
**Request:** "heal-over-time: an ally standing in my healing circle regains health every 0.5 s."
- **Gameplay need:** two reads: the zone (where to stand, team-wide, 20-60 studs) and the gain (on each player inside, at each tick).
- **Technique:** zone = flat ring on the floor (KING ring pattern) as a `Kit.loop` with a world-fixed `ring_flat` mesh band and a few rising streaks around its edge; gain = a small template spawned on each healed player per tick (rising streaks + 4-6 `heal_plus_glint`), welded to the player.
- **Anchor / space:** zone in world space at the cast point; per-tick burst with `Kit.spawn(tick, hrp.CFrame * CFrame.new(0, -2.5, 0), {weldTo = hrp})` (pivot at the feet).
- **Cue timing:** zone intro 0.3 s, loop until expiry, Stop fades 0.4 s; tick burst glints at 0.1 s, gone by 0.6 s, so ticks every 0.5 s overlap slightly and read as a steady pulse (proposal).
- **What the player reads at distance:** a faint green ring on the ground with a slow edge glow; players inside pulse with small green rising streaks.
- **Inputs:** ring radius = the gameplay radius exactly (players judge by it); tick burst size (amount healed); ring opacity (presence vs floor clutter).
- **Effects of each input:** a ring larger than the real area causes wrong positioning; tick bursts with flash or shake read as damage.
- **When another technique fits better:** a single heal on a target is one burst template (no loop); heal-on-hit lifesteal should travel as a small projectile from the victim to the attacker (`projectiles.md`); a holy-themed heal borrows the gold ladder from `holy-energy.md`.

## Adaptations
- **No direct example.** Nearest evidenced techniques: AQUA-PART rising streaks and pop (`evidence/ref/AQUA-PART/b15_close_steady.jpg`), WHITEWINGS burst-then-float rider set, KING faint big ground ring, PURP slow rain, R6 flat floor stack. What needs testing: green on grass and sky (value partner needed?), `heal_plus_glint` readability at 20 and 60 studs, per-tick overlap at 0.5 s, cost with 5+ players in one zone.
- **Proposed (untested): AQUA-PART -> heal volume.** Recolour the box volume #1e83ff -> green with `Kit.retint(root, Kit.hueShift(0.33))` (absolute hue), swap bubbles for `heal_plus_glint`, keep streak motion. The hue shift on decals is checked in KitSelfTest (`retint recolours decals`); the look is not.
- **Proposed (untested): heal from holy.** Use the holy pillar sketch at 6-8 studs, green-gold, without the whiteout and without the warning circle.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- per-tick burst on a healed player (weld to HumanoidRootPart)
local function buildHealTick(): Model
	local root = Kit.root("HealTick") -- pivot at the feet
	local box = root.PrimaryPart -- weldTo only welds the PrimaryPart, so the shaped emitters live on it
	box.Size = Vector3.new(4, 0.2, 4)
	Kit.emitter(box, { Name = "Streaks", Texture = T.needle, Count = 10, Shape = "Box", Direction = "Top",
		Life = { 0.5, 0.8 }, Speed = 10, Accel = Vector3.new(0, 15, 0), Drag = 5, Orientation = "VelocityParallel",
		Size = { { 0, 0 }, { 0.5, 0.3 }, { 1, 0 } }, Color = "#7dff8a", LE = 1, Brightness = 3, ZOffset = -2 })
	Kit.emitter(box, { Name = "StreaksDark", Texture = T.needle, Count = 5, Shape = "Box", Direction = "Top",
		Life = { 0.5, 0.8 }, Speed = 10, Accel = Vector3.new(0, 15, 0), Drag = 5, Orientation = "VelocityParallel",
		Size = { { 0, 0 }, { 0.5, 0.4 }, { 1, 0 } }, Color = "#0d3a1c", LE = 0, Brightness = 1, ZOffset = -2.1 })
	local chest = Kit.attachment(box, "Chest", CFrame.new(0, 3, 0))
	Kit.emitter(chest, { Name = "Plus", Texture = T.heal_plus_glint, Count = 5, Delay = 0.1, Life = { 0.4, 0.6 },
		Speed = 25, Drag = 10, Accel = Vector3.new(0, 10, 0), Spread = 180,
		Size = { { 0, 0 }, { 0.2, 0.8 }, { 1, 0 } }, Color = "#eaffd8", LE = 1, Brightness = 4 })
	Kit.light(chest, { Name = "Soft", Color = "#7dff8a", Range = 8, Peak = 1.5, In = 0.1, Hold = 0, Out = 0.4, Tier = 3 })
	return root
end

-- the zone: a loop at the cast point
local function buildHealZone(radius: number): Model
	local root = Kit.root("HealZone")
	local ring = Kit.mesh(root, "ring_flat", { Name = "Ring", Scale = radius, CFrame = CFrame.new(0, 0.05, 0),
		Loop = true, FadeIn = 0.3, FadeOut = 0.4, Spin = Vector3.new(0, 15, 0) })
	-- a strip that runs around the ring is a surface (Edit-mode template build); Spin carries the flow
	Kit.surface(ring, { Texture = T.energy_strip, Color = "#7dff8a", Emissive = 6 })
	local floor = Kit.carrier(root, "Floor", CFrame.new(0, 0.2, 0), Vector3.new(radius * 2, 0.2, radius * 2))
	Kit.emitter(floor, { Name = "EdgeRise", Texture = T.needle, Loop = true, Rate = 12, Shape = "Disc", ShapeStyle = "Surface",
		Life = { 0.8, 1.2 }, Speed = 3, Accel = Vector3.new(0, 6, 0), Drag = 2, Orientation = "VelocityParallel",
		Size = { { 0, 0 }, { 0.5, 0.25 }, { 1, 0 } }, Color = "#7dff8a", LE = 1, Brightness = 2, Tier = 2 })
	return root
end

local tickFx = buildHealTick()
-- every 0.5 s for each player inside: Kit.spawn(tickFx, hrp.CFrame * CFrame.new(0, -2.5, 0), { weldTo = hrp })
-- zone: local z = buildHealZone(10); z.Parent = Kit.container(); z:PivotTo(CFrame.new(pos)); local h = Kit.loop(z)
```
Emitters that use Shape sit on a part, not an attachment, so the shape takes the part's size. `Kit.spawn` with `weldTo` welds only the root's PrimaryPart and extra `Kit.carrier` parts are anchored, so a welded template keeps its shaped emitters on the PrimaryPart (the zone is not welded, so its Floor carrier is fine). Whether ShapePartial can thin the Disc down to its edge is not checked; test it in Studio before relying on an edge-only ring.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Impact flash or shake on a heal | players read damage | soft fade-in, no flash, no shake |
| Pure white additive glints | lost on the sky (WHITEWINGS) | green-gold with a darker green twin |
| Heal layers in front of the body | character washed green | ZOffset -2 / -3 for ambient layers (AQUA-PART) |
| Zone ring smaller or larger than the real radius | players stand in the wrong place | ring radius = gameplay radius |
| Specks only | nothing reads past 16 studs (AQUA-PART) | ring and column carry the wide read |
| Pale on pale floor | invisible (ROMANTICBLOOM) | darker partner, test on light floors |
| Same burst for every amount | no feedback on size of heal | scale layer count with amount |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Direction | main motion rises; nothing falls hard | Motion |
| No hit language | no whiteout, shake, debris or sharp flash | Artistic direction |
| Wide read | ring or column visible at 60 studs | Shape and silhouette |
| Colour | green holds on sky and on grass; partner present | Colour and lighting |
| Tick rhythm | per-tick bursts line up with the gameplay tick | Timing and impact |
| Depth | ambient behind the character, plus glints in front | Layering and depth |
| Texture | plus glints read as plus signs, not dots | Texture and mesh quality |
| Cost | zone + 5 players ticking stays low (proposal: under 300 alive) | Technical quality and optimisation |

## Combines with
| Category | Hand-over |
|---|---|
| `holy-energy.md` | shared ring and feathers; heal drops the warning and the whiteout |
| `projectiles.md`, `beams.md` | a heal bolt or tether lands, then the tick burst spawns on arrival (same frame) |
| `auras.md` | regeneration buff = the zone loop scaled to the body, welded |
| `water.md` | a water heal reuses AQUA-PART streaks and bubbles in green-blue |
| `environmental.md` | a healing fountain or shrine is this zone as a persistent world effect |
