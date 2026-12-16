# Projectiles

**Start from (1.2.0):** `../craft/recipes/projectile.md`. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "fireball that flies at the enemy", "energy bolt with a trail", "magic missile", "comet / meteor shot", "thrown shuriken with a streak", "instant ice beam shot that hits right away" (hit-scan variant).

This file covers launch, travel and the hand-over at the end. The hit itself is `projectile-impacts.md`; a constant line between two points is `beams.md`; a ball that hovers in place is `energy-orbs.md`.

## What the player must read
- **Gameplay need:** where the shot is now, which way it goes and how fast, so the target can dodge; then where it ended.
- **Camera distance:** 40-160 studs and every angle: side (travel reads best), chase (richest), from ahead (the target's view, the hardest: no tail visible).
- **The one thing:** a crisp, round, readable head that never changes shape, with a tail whose length tells the speed. From ahead the head itself must show motion.

## Reference evidence
| Key | What it shows for projectiles | Evidence |
|---|---|---|
| FIREBALL | locked body layers (disc, flame blob, burst ring, teeth band, ring flare) + unlocked spill (flame, swooshes, spikes, glow) + a two-attachment Trail; tail = carrier motion x particle life (speeds 0.001-0.004); measured tail length at 40/60/100/160 studs/s; 0.5 s staged entry and exit | `evidence/ref/FIREBALL/s12_moving_-Z_chase.jpg`, `s11_moving_-Z_100_studs_s_side.jpg`, `s12_moving_-Z_40_studs_s_side.jpg`, `s13_moving_-Z_160_studs_s_side.jpg`, `s12_moving_-Z_from_ahead.jpg`, `s12_moving_-Z_from_behind.jpg`, `r12_wide_startup.jpg`, `r12_wide_shutdown.jpg` |
| ICESHOT-1 | hit-scan alternative: muzzle (17 layers), a 36-stud stream part emitting needles along the shot (VelocityParallel, speed 8.6-257) and the impact all on one cue: first frame +0.006 s | `evidence/ref/ICESHOT-1/r09_wide.jpg`, `r09_close_slow.jpg` |
| TRAIL-1..9 | ribbon rules: length = speed x Lifetime; WidthScale full at the head, tapering to 0 at the tail (29 of 31 reference trails; only TRAIL-5 starts at 0); pure primaries keep hue; head flares 0.1-0.3 s; wake particles live no longer than the trail | `evidence/ref/TRAIL-9/b24_top_steady.jpg`, `evidence/ref/TRAIL-8/b23_close_steady.jpg`, `evidence/ref/TRAIL-5/b22_close_steady.jpg` |
| tests | `Kit.projectile` arrives on time (40 studs at 80 studs/s in 0.5 s) and ends at the target (KitSelfTest) | `skill/testing/KitSelfTest.luau` |

Studies: `../references/studies/fireball_study.md`, `../references/studies/trails_cross_study.md`.

## Construction principles
1. **Split locked body from unlocked spill.** Everything that defines the head (disc, flame blob, burst ring, a character band, ring flare) is LockedToPart and stays crisp. Spill flames, swooshes, spikes and the big glow are world-space and stay where they were born; moving the carrier draws the tail. No velocity inheritance needed (FIREBALL speeds 0.001-0.004).
2. **Tail length = speed x readable time.** Measured: visible tail is about speed x 0.15-0.3 s for orange flames and up to speed x 0.5 s for the faintest wisps. At 100 studs/s FIREBALL's tail reaches ~1.4 ball widths; at 40-60 studs/s it is under half a width (too short). To get a tail at low speed, keep the spill opaque for the first half of its life and lengthen it.
3. **No gaps: speed / rate <= 3 studs.** FIREBALL's spill rate 20 is fine at 40 studs/s (2 studs) and beads at 160 (8 studs). Rate >= speed / 3 (>= 55 at 160 studs/s). **The rule has a floor:** a moving emitter releases its unlocked particles once per rendered frame, so the wake arrives in clumps one frame of travel apart whatever the Rate (1.8 studs at 110 studs/s and 60 fps; template rework, `templates/runtime/ProjectileEffect.luau`). Above about 100 studs/s more particles do not close the wake: carry it with a Trail or a Beam and let particles be the breakup, or make each wake sprite wider than the frame step.
4. **Body proportions** (FIREBALL on a 22.8-stud part): pale locked body ~1x the carrier, flame mass ~1.6x, spike tips <= 2.5x, glow 3.5-4x at transparency >= 0.8.
5. **Trail attachments perpendicular to travel.** FIREBALL's attachments sit at +-18.8 studs on X (1.5x the body), so travel along X collapses the ribbon. `Kit.projectile` points the carrier's -Z along the travel, so put trail attachments on +-X or +-Y. Use WidthScale 0 at the head (TRAIL rule) or 1 -> 0 (FIREBALL).
6. **Signal motion head-on.** From ahead FIREBALL shows no tail, only a growing ball. Give the head a forward-facing element (a VelocityParallel streak, a leading flare squashed along travel) and, for the behind view, something visibly left behind (receding ring or spark spray). This is a target from the study, not yet authored.
7. **Clearance.** Keep the centre at least 0.8x the flame-mass diameter above the floor while flying low, or end in an impact before the sprites touch: FIREBALL is cut flat by the floor when it stands or sinks.
8. **Stagger entry and exit over ~0.5 s each.** Entry: glow and disc first, character band last. Exit: band first, then the bare disc, then specks. After a stop the tail must fade over >= 0.3 s or hand over to an impact; FIREBALL's tail vanishes in 0.15-0.2 s and nothing marks the stop.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 18919601682 | beam strip: multi-colour (pink/blue) spiky strip (wall 03 r4 c6) | Tr | none | 0 | 20 | n/r | n/r | TRAIL-1, TRAIL-8 |
| 139071870446239 | ring: thin swirling ring (wall 02 r2 c1) | PE | none | 1 | 25 | 12.9 | VPerp | ICESHOT-1 |
| 17323225068 | ring: 4x4 small broken dotted rings (wall 02 r2 c5) | PE | 4x4 OneShot | 1 NEG(4) | 2.5 | 15.7 | VPerp VPar | ICESHOT-1 |
| 16879789169 | soft glow: round soft blob (wall 02 r3 c4) | PE | none | 1 | 1 | 7.3 | FC VPerp | FIREBALL |
| 17334135713 | spark / dot cluster: single tiny dot, off-centre (wall 02 r3 c5) | PE | none | 1 | 35 | 1.0 | FC VPar | ICESHOT-1 |
| 104922764134050 | slash flipbook: 4x4 crescent frames shrinking (wall 02 r3 c6) | PE | 4x4 OneShot | 0 | 3 | 29.1 | VPerp | ICESHOT-1 |
| 12386378844 | hard glow / core: small bright dot with soft halo (wall 02 r4 c1) | PE | none | 1 | 7.5 | 1.3 | FC | ICESHOT-1 |
| 131290109763904 | spark / dot cluster: 8x8 tiny sparks (wall 02 r4 c2) | PE | 8x8 OneShot | 1 | 20 | 17.8 | VPar | ICESHOT-1 |
| 14850595833 | ring: broken thin ring arcs (wall 02 r4 c3) | PE | none | 0 | 1.3 | 13.0 | VPerp | ICESHOT-1 |
| 15269685466 | ring: thin broken ring (wall 02 r4 c4) | PE | none | 1 | 3 | 22.5 | VPerp | ICESHOT-1 |
| 73249515680342 | ring: 4x4 small swirling ring frames (wall 02 r4 c5) | PE | 4x4 OneShot | 0 | 3 | 33.3 | VPerp | ICESHOT-1 |
| 7922645282 | hard glow / core: bright disc with soft edge (wall 02 r4 c6) | PE | none | 1 | 35 | 0.6 | VPar | ICESHOT-1 |
| 12104767407 | slash crescent: large crescent streak (wall 03 r1 c1) | PE | none | 1 NEG(5) | 25 | 9.7 | VPerp | ICESHOT-1 |
| 10198439352 | spark / dot cluster: 4x4 small star sparks (wall 04 r1 c6) | PE | 4x4 OneShot | 1 | 25 | 70.2 | VPerp | ICESHOT-1 |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Carrier | `Kit.carrier` moved by `Kit.projectile` | world, -Z = travel | none | speed, arc, spin, swept raycast | 1 |
| Core disc | emitter Loop, locked | carrier attachment | `hard_glow`, `orb_core` | 0.5x ball diameter, ZOffset -1, rate 5-20, life 0.5-1, LE 0-0.2, Br 5 (FIREBALL Filled circle) | 1 |
| Flame blob | emitter Loop, locked, flipbook | same | `flame_toon_4x4`, `orb_plasma_8x8` | ~0.9x diameter +-25 % (FIREBALL Fire32 #2) | 1 |
| Character band | emitter Loop, locked, flipbook | same | `spike_ring_4x4` or `explosion_toon_4x4` frames | 0.7x diameter, darker hue, ZOffset 0 (FIREBALL 3D Circle, 8x8 teeth band) | 1 |
| Burst ring | emitter Loop, locked | same | `ring_expand_4x4` | ~1x diameter (Fire38) | 2 |
| Ring flare | emitter Loop, locked | same | `ring_double` | 1.4x diameter, transparency 0.8 -> 1 (Flare170New) | 3 |
| Spill (tail) | emitter Loop, NOT locked | same | `flame_toon_4x4`, `flame_8x8` | grows 0.2x -> 0.9x diameter, opaque for the first half of life, life 0.5-1, rate >= speed / 3 | 1 |
| Swooshes | emitter Loop, NOT locked | same | `wind_wisp_4x4`, `slash_arc` | grow 0 -> 1.5x diameter, RotSpeed 360, rate 20 (Wind39) | 2 |
| Spikes | emitter Loop, NOT locked, squash | same | `impact_burst_4x4` | squash 1.2 -> 3, life 0.3-0.4, rate 40, ZOffset -2 (Upwards impact 3) | 2 |
| Bloom | emitter Loop, NOT locked | same | `soft_glow` | 3.5-4x diameter, transparency 0.8 -> 1, rate 5 (Spec19) | 2 |
| Trail | Trail between +-X attachments | carrier | `trail_flame`, `trail_streaked`, `trail_tapered_toon` | attachments 1.5x diameter apart, life 0.5, WidthScale 1 -> 0 (FIREBALL); length = speed x Life | 1 |
| Leading streak | emitter Loop, locked, VelocityParallel | front of carrier | `needle`, `speedlines_linear_4x4` | target from the study, proposal: squash along travel | 2 |
| Light | PointLight Loop | carrier | none | range ~1.5x diameter (proposal from ORB) | 2 |
| Muzzle flash | one-shot emitters | caster's hand / muzzle | `star_flare_4pt`, `impact_burst_4x4` | 0.06-0.12 s, size 70 -> 0 (ICESHOT HIT EFFECTS 2) | 1 |

## Timing
| Phase | Time | Content | Source |
|---|---|---|---|
| Muzzle | cue | flash 0.06-0.12 s at the hand | ICESHOT-1 |
| Head entry | 0-0.55 s | nothing at 0.02, pale blob 0.15, disc + spikes 0.30, band 0.42, full read 0.55 | FIREBALL `r12_wide_startup` |
| Travel | range / speed | tail = speed x 0.15-0.3 s solid, x 0.5 s wisps | FIREBALL s11-s13 |
| Stop / hit | on raycast hit | hand over to `projectile-impacts.md` on the same frame | Kit.projectile onHit |
| Head exit | 0-0.5 s after stop | band fades 0.25-0.36, bare disc 0.40, gone 0.5, specks to 0.75-0.83 | FIREBALL `r12_wide_shutdown` |
| Hit-scan variant | everything at cue | muzzle, stream and impact all visible at +0.006 s | ICESHOT-1 `r09_close_slow` |

Fast shots (> 100 studs/s over < 40 studs) arrive before the 0.55 s entry finishes: start the head pre-built (fire the entry while the cast animation winds up, proposal) or use the hit-scan structure.

## Worked authoring decision
- **Request:** "Fireball, 80 studs/s, 70-stud range, has to be dodgeable in a 3rd-person game."
- **Gameplay need:** the target sees it coming from ahead; spectators see speed from the side.
- **Technique:** FIREBALL recipe at a 6-stud body (locked body + unlocked spill + perpendicular trail) plus a forward-facing streak for the head-on view. Persistent layers are `Loop = true`, driven by `Kit.loop`; travel by `Kit.projectile`.
- **Anchor / space:** body layers locked to a carrier attachment; spill unlocked (world space); trail attachments at +-X 4.5 studs (1.5x a 6-stud body cannot collapse because travel is along -Z).
- **Cue timing:** `Kit.loop` on the release frame of the throw animation; `Kit.projectile` starts the same frame. `onHit`: spawn the impact at the hit point, `handle:Stop()` the loop (outro bursts fire, loops stop, the spill fades by its life), return the carrier when `onDone` fires.
- **What the player reads at 50 studs side-on:** a crisp bright ball with a darker band, a solid flame tail about 80 x 0.25 = 20 studs (3 ball widths), wisps behind; from ahead a ball with a pointed leading streak growing in size.
- **Inputs a future artist changes:** speed (tail length scales with it; raise spill life or opacity if slower than 80), spill rate (>= speed / 3), body diameter (all layer sizes are ratios of it: rescale with `Kit.rescale`), trail Lifetime (length / speed), arc (`s.arc` peak height for lobbed shots), spin (`s.spin` rad/s for a spinning shuriken).
- **When another technique fits better:** instant shots or speeds over ~250 studs/s -> hit-scan (ICESHOT: muzzle + stream + impact on one cue, `beams.md` for the line); homing or curved shots -> move the carrier yourself in Heartbeat (`Kit.projectile` is straight or parabolic); a hovering ball -> `energy-orbs.md`.

## Adaptations
- **Tested (reference):** the same body at 40, 60, 100 and 160 studs/s (FIREBALL s11-s13): tail length grows with speed, beads at 160.
- **Tested (kit):** `Kit.projectile` timing and end point; `Kit.loop` start, follow-the-root and stop-with-outro (KitSelfTest loop checks).
- **Proposed, untested:** forward-facing streak for head-on readability (study target, no reference has one).
- **Proposed, untested:** a `sphere` mesh core with an `orb_plasma_8x8`-style `Kit.surface` (it cannot scroll; `Spin` turns it; surface on a sphere: not filmed) for a body that keeps its shape at 160 studs where sprites blur; mesh surfaces tested only statically (`evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`).
- **Not evidenced:** X-axis travel with FIREBALL's trail (never filmed; would collapse); homing paths.
- **Found in the projectile demo, round 2 (Glacier Lance, provisional 71 / 100 on still boards; `../evaluation/scorecards/DEMO-PROJECTILE.md`):**
  - Put on a still board at the references' own camera distances (133, 98, 56, 31 studs), a thin lance with a star head is a hairline with a white dot beside bodies like FIREBALL and the ICE-BARRAGE orb. A small shot may be small, but the head is what the eye follows for the whole flight and needs a body of its own with something moving inside it.
  - A hold made only of hard crystal reads as objects, not energy: the references surround their hard shapes with soft matter (a turning mass, mist, a drifting sparkle field that outlives the ring).
  - A ring of light must land on the gameplay radius: measure where the bright line sits in the texture. The crisp ring 133650067075481 has its line at 0.87 of the half-width (measured against a 7-stud marker from above); the other ring textures were not measured.
  - The target of a rooting shot cannot see a ground ring inside 7 studs from its own eye height at FOV 70: a rooted player needs a cue at eye height (taller front shards, frost at the edge of view). Third-person cameras see it.
  - An upright needle of light with a dark partner marks a hit for the caster 47 studs behind it.
  - Dark partner trails: the `_v` texture twin (`trail_soft_v`, soft across the width) draws a soft ribbon; the plain texture draws a hard slab (`captures/demos/DEMO-PROJECTILE/d5r_trails_alone_v_vs_notv.jpg`).
  - Texture 11448304274 is reported off-centre (catalogue note): it put stray blobs beside the head and outside the ring.
- **Found in Phase B (pair shots beside ICESHOT-1, ARZIE-BLUE, FIREBALL in one recording; BUILD 9 to 14, 74 / 100; boards `d5sb_*`, `d5sk_before_after_*`, `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg` in `captures/demos/DEMO-PROJECTILE/`):**
  - What the first pair shot measured on the "finished" build: change per frame 1.5 against 6.6, twinkle 3 % against 53 %, flags STILL and NO SPARKLE. Two rounds moved it to 5.0 against 6.5 and 32 % against 54 %: a turning inner layer in the head, cloud mass and swooshes instead of thin swirl shells, a drifting glint field (more glints, longer lives), a nova shell for volume at distance.
  - **Look at a flipbook at the size you will use it.** The catalogue "swirl" flipbooks 73249515680342 and 104922764134050 are thin arcs: at 2 to 3 studs they are specks, and a shell built from them never read. The visible part of many flipbooks is about a third of the quad.
  - The soft glow 16879789169 turns into a flat disc when it is over-bright (a pale disc sat over the target); the teardrop 15268229875 needs `Rotation = -90` for the fat end to lead.
  - **Soft dark twins in the effect's own hue.** Ink-black soft smoke beside ice reads as grey soot; a saturated dark blue reads as cold shadow. Keep ink for crisp shapes (shards, outlines).
  - A colour body can also hold at LightEmission 0 with a saturated colour and Brightness 2 to 4: it held on the light and the dark backdrop with less risk of stacking to black than a negative value. Pale mist needs a little emission or it turns grey on a dark map.
  - **Film the affected player's own view at contact.** Debris born at the target's torso flies into a first-person or close third-person camera: navy chunks were black lumps across the rooted player's screen until they were made smaller, bluer and fewer.
  - Still open after Phase B: in flight the lance is a thin streak with a 3-stud head, hard to find at 56 studs on a pale floor. A skill shot is dodged by its flight picture, so that phase is the one that must read first.
- **Found in Phase C (the flight read; BUILD 14 to 17, 75 / 100; boards `d5ta_before_flight_views.jpg`, `d5t_fault1_*`, `d5t_fault4_first_person.jpg`, `d5tu_lineup_final_light.jpg`, `d5tv_lineup_final_dark.jpg`):**
  - **Film the flight from the target's camera before you call it readable.** Head-on, the additive white tip layers covered the blue body, and additive on a pale floor is white on white: the shot was a pale dot until three quarters of the way. From the side it had looked fine.
  - **A head that reads head-on is built across the travel line:** a saturated disc facing the target, a crisp darker ring on the hit width, a turning spike ring, fins that roll with the shot; the white tip smaller and dimmer than before. Declare the hit width in the module (the hit test here is a ray with no width) and size the head from it (1.5 times).
  - **A hard-edged dark wake finds the shot on a pale floor:** the kit's `trail_tapered_toon_v` at constant width with `TextureMode = Stretch` gave a closed blade that is wide at the head and a point at the tail at once; `trail_soft_v` shows about a third of its width. The cost is measured: beside an additive reference the flight then flags DIM and OBJECT NOT LIGHT on a mid-grey floor. Choose by the maps the game has.
  - **A floor cue under the tip** (a soft spot and a frost track, one ray down per step) gives lane and distance and never runs ahead of the shot, so it promises nothing the head does not show. Tested on a flat floor only.
  - **White contact on a pale floor needs a rim in the effect's hue:** a deep-blue star and a larger shade-blue star behind the white flash.
  - **Debris goes outward from beside and behind the target,** never from the torso toward the camera, and the wake is cut short at a character hit. Anything shed in the last studs (mist, the end of the trail) hangs in the hit player's first-person view: film that view again after every change to the wake.

## Build sketch with VFXKit
Sketch, not yet run in Studio. Loop/outro and `Kit.projectile` usage mirror KitSelfTest.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit, A = require(VFX.VFXKit), require(VFX.VFXAssets)

local D = 6                                              -- body diameter
local fx = Kit.root("Fireball")
local c = fx.PrimaryPart
local a = Kit.attachment(c, "Body")
local function L(s) s.Loop = true; return Kit.emitter(a, s) end
L({ Name = "Disc", Texture = A.T.hard_glow, Locked = true, Rate = 12, Life = 0.6, Size = D * 0.5, ZOffset = -1, LE = 0.2, Brightness = 5, Color = "#ffd27a" })
L({ Name = "Blob", Texture = A.T.flame_toon_4x4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 16, Locked = true, Rate = 15, Life = 0.6,
	Size = { { 0, D * 0.9, D * 0.2 }, { 1, D * 0.9, D * 0.2 } }, Rotation = { -180, 180 }, LE = 0.2, Brightness = 5, Color = "#ff7834" })
L({ Name = "Band", Texture = A.T.spike_ring_4x4, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 12, Locked = true, Rate = 8, Life = 0.8,
	Size = D * 0.7, Brightness = 5, Color = "#a13300", Role = "character" })
L({ Name = "Spill", Texture = A.T.flame_toon_4x4, Flipbook = "4x4", Rate = 40, Life = { 0.5, 0.9 }, Size = { { 0, D * 0.2 }, { 1, D * 0.9 } },
	Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } }, Speed = 0.002, LE = 0.2, Brightness = 5, Color = { { 0, "#ff843d" }, { 1, "#ff5100" } } })
L({ Name = "Swoosh", Texture = A.T.wind_wisp_4x4, Flipbook = "4x4", Rate = 20, Tier = 2, Life = 0.7, Size = { { 0, 0 }, { 1, D * 1.5 } },
	RotSpeed = 360, Transparency = { { 0, 0.3 }, { 1, 1 } }, Brightness = 3, Color = "#ffb070" })
L({ Name = "Bloom", Texture = A.T.soft_glow, Rate = 5, Tier = 2, Life = 0.8, Size = D * 3.5, Transparency = { { 0, 0.8 }, { 1, 1 } }, LE = 1, Color = "#ff9a41" })
local t0 = Kit.attachment(c, "TrailL", CFrame.new(-D * 0.75, 0, 0))
local t1 = Kit.attachment(c, "TrailR", CFrame.new(D * 0.75, 0, 0))
Kit.trail(c, t0, t1, { Name = "Wake", Texture = A.T.trail_flame_v, Life = 0.5, Width = { { 0, 1 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.7, 1 } },
	FaceCamera = true, Brightness = 3, Color = "#ff9a41", Loop = true })
Kit.emitter(a, { Name = "Pop", Texture = A.T.impact_burst_4x4, Flipbook = "4x4", Count = 6, Outro = true, Life = 0.3, Size = D, Speed = 8, Spread = 180, Brightness = 5, Color = "#ff7834" })

-- fire (fx lives in ReplicatedStorage as the template)
local inst = fx:Clone(); inst.Parent = Kit.container(); inst:PivotTo(CFrame.lookAt(from, to))
local h = Kit.loop(inst)
Kit.projectile({ carrier = inst, from = from, to = to, speed = 80, params = rayParams,
	onHit = function(pos, normal)
		Kit.spawn(impactTemplate, CFrame.lookAt(pos, pos + normal))   -- projectile-impacts.md
		h:Stop()                                                     -- loops off, outro fires
		task.delay(1, function() inst:Destroy() end)                 -- >= longest spill life
	end })
```
`Kit.loop` has no pool: clone per shot (or keep your own pool). Ratios are from FIREBALL; rates, flipbook frame rates and colours are proposals.

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Every layer LockedToPart | no tail at any speed; a sticker sliding across the screen |
| No layer locked | the head smears into a comet at speed and loses its round shape |
| Spill rate too low for the speed | beaded tail, separate puffs (FIREBALL at 160 studs/s) |
| Spill fades in the first 20-35 % of life | almost no tail at 40-60 studs/s even though lifetimes are 0.5-1 s |
| Trail attachments along the travel axis | ribbon collapses to a line or vanishes |
| Carrier destroyed on hit | tail and trail pop out in one frame; the stop is unmarked |
| Big camera-facing sprites near the floor | ball cut flat by the floor (FIREBALL r12) |
| Only tested side-on | from the target's view it is a growing dot with no direction |

| A plain library strip (flows along X) on the trail | streaks lie across the ribbon, a dark trail reads as a pale slab; use the `_v` twin (`beams-and-trails.md` section 1a) |
| The demo shot flies 10 studs | the "projectile" is a launch and a hit: 0.2 s of flight, nothing to judge (`evidence/demos/DEMO-PROJECTILE/d5k_react_character_final.jpg` +0.206 to +0.387) |

## The projectile as a game object
From the first round of the projectile demo (Glacier Lance, a rooting skill shot; scored 71, round 2 pending). The
use decides more of a projectile than of any other category, because a shot is a promise made at range.

| Question from the use | What it decides | What the demo did | Evidence |
|---|---|---|---|
| Can it be dodged? At what range? | Speed, and therefore how long the flight is on screen: range / speed. A dodgeable shot needs a tell at the hand and a flight long enough to react to (0.5 s or more at typical range) | 60 studs/s over 90 studs; a 0.2 s gather at the hand on the wind-up key | `evidence/demos/DEMO-PROJECTILE/d5e_r2_player_20.jpg` |
| Who watches it, from where? | Three views with different needs: the caster from behind (the hand tell, the aim line), the target head-on (a growing shape, not a point), others side-on at range (direction and speed from the wake) | head-on it stayed a white point until 15 studs: counted as partial | `evidence/demos/DEMO-PROJECTILE/d5f_headon_eye.jpg` |
| Does the hit have an area or a duration? | The hit must draw exactly that: an edge on the radius, an element that stands for the duration and ends on the frame the state ends | the frost patch's rim on the 7-stud ring; stakes standing 1.2 s | `evidence/demos/DEMO-PROJECTILE/d5f_marker_top.jpg`, `d5f_marker_low.jpg` |
| What can it hit? | One ending per outcome. A character hit, a wall or floor hit and a miss at max range are three different events and must not share one impact | cage on a character; crack star on a surface, no stakes; shrink and glint on a miss, no flash | `evidence/demos/DEMO-PROJECTILE/d5k_react_character_final.jpg`, `d5e_r2_react_wall.jpg`, `d5k_react_miss_end_final.jpg` |
| Does a stronger version exist? | The strong version adds an element that reads at range, not only size or brightness | a frozen wake of blade clusters in flight, taller stakes and a tomb on impact | `evidence/demos/DEMO-PROJECTILE/d5_still_side100_charged.jpg` |

Rules that came out of it:
1. **Give the flight screen time before judging anything.** Film the default shot over 45 studs or more. A stage
   with the target 10 studs away hides every travel problem.
2. **A held state after the hit is watched for its whole length by the player it holds.** It needs motion of its own
   and it should count down, so the break is announced. A cage that stands still for 1.2 s and then breaks reads as
   a prop (round 1, `d5k_react_character_final.jpg` +0.62 to +1.65).
3. **The hit still needs a peak.** A designed aftermath does not replace the contact frames: dip, 2 to 3 frames that
   own the screen, a shock that lands on the radius (round 1 had none: `d5j_final_impact_arrival_slow.jpg` +0.432).
4. **Budget.** A hit that carries a held state costs more than a bare impact (round 1: about 103 particles and 38
   meshes at quality 3 against 77 particles for a CHARA hit). Count the hold's steady cost separately from the
   contact burst and multiply by the number of shots that can be rooted at once, not by the fire rate.
5. **Head-on inside the effect's radius** the camera is in the burst: keep the first 0.2 s after contact readable
   from the target's eye (mist thrown away from the shooter's side, nothing opaque at head height).

Open after round 1 (do not copy as solved): a travel silhouette that reads at 100 studs, visible secondary motion in
flight, a contact peak, crystal that reads as crystal (the kit's spike and shard meshes have no useful UVs).

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| Side view at gameplay speed: solid tail >= 1.5 ball widths at 100 studs/s, >= 0.5 width at 40-60 studs/s, no gaps at max speed | Motion |
| Head keeps a round crisp silhouette at every speed and in the chase view | Shape and silhouette |
| From ahead and from behind: a motion cue is visible (sheets like FIREBALL s12 ahead/behind) | Motion, Shape and silhouette |
| Entry and exit staged over ~0.5 s each; after the hit the tail fades >= 0.3 s or the impact covers it | Timing and impact |
| Locked/unlocked split documented per layer; trail perpendicular to travel | Layering and depth |
| No floor cut at the lowest flight height | Layering and depth |
| Hue holds on the sky (LE 0-0.2 for warm colours, pure primaries on trails) | Colour and lighting |
| 5 shots in flight within budget; every carrier and loop cleaned up after `onDone` | Technical quality and optimisation |

## Combines with
| File | Hand-over |
|---|---|
| `projectile-impacts.md` | `onHit` spawns the impact on the same frame; the projectile's loop stops on that frame and fades by lifetimes behind the impact flash |
| `charge-ups.md` | a charged shot: the charge forms the head at the hand; release = start of travel, no dip needed |
| `multi-hit-combat.md` | volleys: one template, staggered launches |
| `beams.md` | hit-scan lines and lasers |
| `energy-orbs.md` | slow, hovering or orbiting balls use the orb's layer stack; once it travels fast add this file's spill and trail |
| `fire.md`, `ice.md`, `lightning.md`, `water.md` | element skins for head, spill and trail |
| `explosions.md` | big payloads: the impact grows into an explosion on the hit frame |
