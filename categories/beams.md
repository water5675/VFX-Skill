# Beams

**Start from (1.2.0):** `../craft/recipes/slash.md` (held line and bands), `../craft/recipes/ultimate.md` (drawn strips) and `../craft/recipes/orb.md` (lash); no demo is a channelled beam (not established). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "channelled laser beam from the hands", "Kamehameha-style energy wave held for 2 seconds", "hit-scan railgun line", "tether / link between two players", "light pillar from the sky", "energy tendrils or arms made of light".

Also the technique file for any Beam instance inside other categories (aura skins, orb funnels, storm arcs). Lightning bolts between two points: `lightning.md`. A flying ball: `projectiles.md`.

**The reference library has no beam attack.** Beams appear only as parts of persistent effects (storm arcs, aura skins, tendrils, pillars), and the one hit-scan shot (ICESHOT) draws its line with particles. Everything below about a channelled attack beam is built from those evidenced techniques and is marked as proposal where it goes beyond them.

## What the player must read
- **Gameplay need (attack beam):** where the line is (the danger zone), that it is still active, and where it hits. **Tether/pillar:** that two things are linked or that a spot is marked.
- **Camera distance:** 20-80 studs; the beam is often seen along its length (caster's view) and across it (others' view).
- **The one thing:** a line with a bright core and a darker sheath that does not change thickness when seen from the side, plus a bright point at each end. Ends are what the eye checks; the middle only has to stay continuous.

## Reference evidence
| Key | What Beams do there | Evidence |
|---|---|---|
| VOIDSTORM | 6 wide flat beams arching across the storm: width 21.5 -> 30.5, curve +-3.58, TextureLength 600, TextureSpeed 0.1/0.15, LE 1, Br 1-2, not camera-facing; they show on the first startup frame and vanish at once on shutdown; at 16 studs their straight edges show | `evidence/ref/VOIDSTORM/r13_wide_startup.jpg`, `r13_close_steady.jpg`, `r14_side_bg_dark_shutdown.jpg` |
| ORB | grid "funnel" beams (Br 10/100) above the orb: invisible at 30, 60 and 120 studs | `evidence/ref/ORB/s08_layer_beams_only.jpg`, `s10_gameplay_distance_60.jpg` |
| AQUA-AURA | 80 beams skinning the body: flat face beams width 1.5-5.5, scroll 0.5 and 1; 0.05-wide FaceCamera edge beams = wireframe; switch off instantly | `evidence/ref/AQUA-AURA/b14_close_steady.jpg`, `b14_wide_shutdown.jpg` |
| GALACTIC-AURA | 160 beams: face beams widening 3 -> 5 so the skin flares like flame; 0.2 / 0.05 edge beams | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg` |
| LQ-KURAMA | 6 camera-facing tendril beams, 100 segments, width 6.1-3.3 -> 0, TextureSpeed 0.5-2, colour #4f14ff -> #ff393c | `evidence/ref/LQ-KURAMA/b30_close_steady.jpg` |
| LQ-SUSANOOARMS | 10 beams as arm crescents: width 0 -> 4, curve 3/2; LE 1, Br 10 bloom white where they overlap | `evidence/ref/LQ-SUSANOOARMS/b25_close_steady.jpg` |
| LQ-ATOMIC | 32 beams: outlined loop lines width 1.33 -> 3.98, curve -5/1, scroll 1; transparency 1 -> 0.16 -> 0.075 -> 1 along the length | `evidence/ref/LQ-ATOMIC/b28_close_steady.jpg` |
| LQ-BINARY404 | a solid black width-5 beam with 0.3-1 wide green Stretch beams scrolling 4-15 over it: dark backing for bright lines | `evidence/ref/LQ-BINARY404/b34_close_steady.jpg` |
| LQ-SAFE | 28 FaceCamera beams, Stretch, TextureLength 0.1-0.3, speed 1-2, transparency 1/0.5/1 | `evidence/ref/LQ-SAFE/b35_close_steady.jpg` |
| ICESHOT-1 | hit-scan line from particles: a 36-stud invisible part emits needles and puffs along the shot (VelocityParallel, speed 8.6-257); muzzle, line and impact all on one cue (+0.006 s) | `evidence/ref/ICESHOT-1/r09_wide.jpg`, `evidence/ref/ICE-BARRAGE/r08_side.jpg` |

## Construction principles
1. **Beams have no lifetime.** `Enabled` switches the whole line in one frame (AQUA, SUSANOO, VOIDSTORM shutdown). Open and close them by tweening width (`WidthIn` / `WidthOut` cue attributes in VFXKit) or hand the ends to particles.
2. **Camera-facing for lines, flat for surfaces.** Lines and tendrils: `FaceCamera = true` (KURAMA, SAFE, AQUA edges) so the width never collapses. Flat sheets (VOIDSTORM arcs, AQUA faces) collapse edge-on and show straight edges up close: use them only as surfaces.
3. **Core + sheath + dark backing.** A thin bright core over a wider coloured beam over a dark wide beam (BINARY404 puts bright lines on a black width-5 slab). Overlapping additive beams bloom to white (SUSANOO), so keep one bright layer.
4. **Taper with width, shape with transparency along the length.** KURAMA tapers 6.1 -> 0; ATOMIC fades both ends with a transparency sequence (1 -> 0.16 ... -> 1). Transparency on a Beam runs along the beam, not over time.
5. **Scroll speed is the motion.** Slow drift 0.1-0.15 (VOIDSTORM, ambient), body flow 0.5-1 (AQUA, ATOMIC), fast energy 4-15 (BINARY404 circuit lines). Attack beams flow away from the caster (proposal: 3-8).
6. **Curves for organic shapes only.** CurveSize 2-6 makes arms, tendrils, arcs (SUSANOO 3/2, ATOMIC -5/1, VOIDSTORM +-3.58). An attack beam stays straight.
7. **Thin beams disappear with distance.** ORB's beams are invisible from 30 studs. Anything that must read at range needs width >= ~1 stud at 60 studs (proposal; verify on film) plus particles at the ends.
8. **Hit-scan reads instantly when everything fires together.** ICESHOT fires muzzle, line and impact on one cue: no travel time, so no projectile; the line is a particle streak that thins over ~0.4 s.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 18824145778 | beam strip: vertical water-caustic net (wall 01 r1 c5) | Bm | none | 1 | 5 | beam w 1.5 | n/r | AQUA-AURA, GALACTIC-AURA |
| 16860267787 | not labelled (wall 14 r2 c1) | PE | 4x4 OneShot | -2 NEG(1) | 20 | 4.1 | FCWU VPar | LQ-ATOMIC, LQ-KURAMA |
| 106048361727685 | speedline / streak: thin pointed spindle with a bright core (wall 01 r1 c2) | Bm PE | none | 0 | 7 | 0.3 | VPar | GALACTIC-AURA |
| 16892471050 | beam strip: tall ragged-edged vertical band (wall 01 r1 c3) | Bm | none | 1 | 5 | beam w 0.1 | n/r | GALACTIC-AURA |
| 16892512753 | beam strip: soft vertical band (wall 01 r1 c4) | Bm | none | 1 | 5 | beam w 0.1 | n/r | AQUA-AURA |
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | VOIDSTORM |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | VOIDSTORM |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | VOIDSTORM |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | VOIDSTORM |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | VOIDSTORM |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | VOIDSTORM |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | VOIDSTORM |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | VOIDSTORM |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | VOIDSTORM |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Core | Beam, FaceCamera, Wrap, scroll | Attachment0 at the muzzle, Attachment1 at the raycast hit | `energy_strip` | width 0.6-1.5 (proposal), TextureSpeed 3-8 (proposal), LE 1 | 1 |
| Sheath | Beam, FaceCamera | same attachments | `plasma_strip`, `lightning_strip` (unstable), `holy_ray_strip` (holy) | 2-3x core width (proposal), Br 1-3 | 1 |
| Dark backing | Beam, FaceCamera, no glow | same | `plasma_strip` tinted near-black, or no texture | wider than the sheath, LE 0, Br 0-1 (BINARY404 black width-5 slab) | 1 |
| Muzzle | emitter Loop, locked | Attachment0 | `hard_glow`, `star_flare_4pt`, `ring_expand_4x4` | flare 70 -> 0 in 0.06-0.12 s on start (ICESHOT muzzle) | 1 |
| End impact | emitter Loop at the hit | Attachment1 | `impact_burst_4x4`, `sparks_sheet_4x4` | continuous sparks while on (proposal); burst on start and stop | 1 |
| Line particles | emitter, Box shape, VelocityParallel | carrier part stretched along the beam (Size Z = length) | `needle`, `speedlines_linear_4x4` | speed 8.6-257 along the line (ICESHOT stream) | 2 |
| Wobble / tendrils | extra beams with CurveSize | attachments around the core | `energy_arc_4x4` (as particles), `plasma_strip` | curve 2-6, width taper 6 -> 0, 100 segments (KURAMA) | 3 |
| Mesh tube (option) | `Kit.mesh(root, "tube", spec)` + `Kit.surface` | between the ends, Scale (r, r, L/2) | `tube` + `energy_strip` surface (no scroll: motion from the mesh) | UV U along the length (`A.mesh.tube`); proposal for close-up cylinders (proposal, not filmed; the strip covered only part of the wall on board 6) | 3 |
| Light | PointLight at both ends | attachments | none | proposal | 2 |

## Timing
No reference times an attack beam. Evidence and proposal:
| Phase | Value | Source |
|---|---|---|
| Hit-scan | muzzle, line and impact on one frame (+0.006 s); line thins over ~0.4 s | ICESHOT-1 `r09_close_slow` |
| Beam start (kit) | `WidthIn` tween from 0 to full width; KitSelfTest uses 0.05 s | `KitSelfTest.luau` (Pillar) |
| Beam stop (kit) | `WidthOut` tween to 0 at the end of `Duration`; KitSelfTest uses 0.15 s; hard cancel restores widths | `KitSelfTest.luau` |
| Ambient beams | on from the first frame, off at once | VOIDSTORM startup/shutdown |
| Channel (proposal) | wind-up 0.3-0.6 s (`charge-ups.md`), open 0.05 s with a muzzle flash, hold for the gameplay duration, close 0.15-0.2 s with a burst at both ends | proposal |

## Worked authoring decision
- **Request:** "Channelled energy beam from both hands, 2 s, 50 studs long, blue-white."
- **Gameplay need:** opponents must see the damage line from the side at 40 studs; the caster must see where it hits.
- **Technique (proposal, built from evidenced parts):** three FaceCamera beams (core, sheath, dark backing) between a hand attachment and a hit attachment moved by a raycast every frame; muzzle and end emitters as Loop layers; start and stop by width tweens; a charge from `charge-ups.md` before it.
- **Anchor / space:** Attachment0 on the caster's hand (follows animation); Attachment1 on an invisible anchored carrier at the raycast hit (moved in Heartbeat); line particles on a carrier part re-sized to the length (optional).
- **Cue timing:** charge 0.4 s -> open on the release frame (`WidthIn` 0.05) -> hold 2 s (`Duration` 2) -> close (`WidthOut` 0.15) with a burst at both ends (Outro layers).
- **What the player reads at 40 studs:** a constant blue-white line with a darker edge, scrolling away from the caster, a bright splash where it hits; it narrows to nothing in 0.15 s when it ends.
- **Inputs a future artist changes:** core/sheath width (readability at distance), TextureSpeed (perceived power; faster = more energy), sheath texture (`plasma_strip` unstable, `holy_ray_strip` holy, `lightning_strip` electric), dark backing opacity (readability on bright skies), open/close times, end-burst size.
- **When another technique fits better:** an instant shot -> ICESHOT hit-scan (particles only, no Beam); a wide wave that should look volumetric up close -> a `tube` mesh with a `Kit.surface` strip (proposal, not filmed) or a stream of large VelocityParallel sprites; an arcing chain between targets -> `lightning.md`.

## Adaptations
- **Tested (kit):** a Beam with `Delay`, `Duration`, `WidthIn`, `WidthOut` and `TextureSpeed` opens, closes and is restored after a hard cancel (KitSelfTest: "hard cancel restores the beam").
- **Tested (reference):** beams as body skins (AQUA, GALACTIC), tendrils (KURAMA), arms (SUSANOO), storm arcs (VOIDSTORM), circuit lines on a black slab (BINARY404).
- **Proposed, untested:** the channelled attack beam as a whole; per-frame raycast length; readable width at 60 studs; a `tube` mesh beam.
- **Needs testing:** FaceCamera beams seen exactly along their length from the caster's camera (risk: they collapse to a dot; cover the muzzle with particles), sorting of additive beams against particles at the ends.

## Build sketch with VFXKit
Sketch, not yet run in Studio. Beam builder keys mirror KitSelfTest's Pillar.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit, A = require(VFX.VFXKit), require(VFX.VFXAssets)
local RunService = game:GetService("RunService")

local fx = Kit.root("ChannelBeam")
local endPart = Kit.carrier(fx, "End", CFrame.new(0, 0, -50))
local a0 = Kit.attachment(fx.PrimaryPart, "Muzzle")
local a1 = Kit.attachment(endPart, "Hit")
local HOLD = 2
local function B(name, s) s.Name = name; s.FaceCamera = true; s.Delay = 0; s.Duration = HOLD; s.WidthIn = 0.05; s.WidthOut = 0.15; return Kit.beam(fx.PrimaryPart, a0, a1, s) end
B("Dark",   { Texture = A.T.plasma_strip_v, Width = 4.5, LE = 0, Brightness = 1, Color = "#0a102b", Transparency = 0.2, TextureSpeed = 2 })
B("Sheath", { Texture = A.T.plasma_strip_v, Width = 3, LE = 1, Brightness = 2, Color = "#3d6bff", TextureSpeed = 4, ZOffset = 0.05 })
B("Core",   { Texture = A.T.energy_strip_v, Width = 1.2, LE = 1, Brightness = 4, Color = "#cfe0ff", TextureSpeed = 6, ZOffset = 0.1 })
Kit.emitter(a0, { Name = "MuzzleFlash", Texture = A.T.star_flare_4pt, Count = 1, Life = 0.1, Size = { { 0, 14 }, { 1, 0 } }, LE = 1, Brightness = 10, Color = "#9fc0ff" })
Kit.emitter(a0, { Name = "MuzzleGlow", Texture = A.T.hard_glow, Rate = 30, Duration = HOLD, Life = 0.2, Size = 3.5, LE = 1, Brightness = 3, Color = "#9fc0ff", Locked = true })
Kit.emitter(a1, { Name = "HitSparks", Texture = A.T.sparks_sheet_4x4, Flipbook = "4x4", FlipMode = "Random", Rate = 60, Duration = HOLD,
	Life = { 0.15, 0.3 }, Size = { { 0, 1 }, { 1, 0 } }, Speed = { 30, 60 }, Spread = 70, Direction = "Back",
	Orientation = "VelocityParallel", LE = 1, Brightness = 6, Color = "#3d6bff" })
Kit.emitter(a1, { Name = "EndBurst", Texture = A.T.impact_burst_4x4, Flipbook = "4x4", Count = 1, Delay = HOLD, Life = 0.3, Size = 8, LE = 1, Brightness = 6, Color = "#9fc0ff" })

-- per shot: clone, place at the hand, steer the end with a raycast while it is on
local inst = fx:Clone(); inst.Parent = Kit.container()
local h = Kit.play(inst)
local conn = RunService.Heartbeat:Connect(function()
	local o = hand.Position; local d = hand.CFrame.LookVector * 50
	inst:PivotTo(CFrame.lookAt(o, o + d))
	local r = workspace:Raycast(o, d, rayParams)
	inst.End:PivotTo(CFrame.new(r and r.Position or o + d))
end)
task.delay(h.duration, function() conn:Disconnect(); inst:Destroy() end)
```
Every width, speed, colour and the rate of the end emitters is a proposal (no reference attack beam). `inst.End` moves with the root on `PivotTo`, so it is re-placed after the root each frame.

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Toggling `Enabled` to start/stop | the line pops in and out in one frame (AQUA/SUSANOO shutdown cut) |
| Flat (non-FaceCamera) beam as a line | it turns into a hairline or vanishes from some angles; flat planes with straight edges at close range (VOIDSTORM r13 close) |
| Several bright additive beams stacked | the core blooms into a white bar with no colour (SUSANOO overlap) |
| No dark backing | on a bright sky the beam is a pale line with no edge |
| Thin beam as the only element at range | invisible beyond ~30 studs (ORB funnel) |
| Texture that does not tile in Wrap mode | visible seam every TextureLength |
| No end impact | the beam seems to pass through the target; nobody knows where it hits |
| Length fixed instead of raycast | beam goes through walls |
| Scroll running toward the caster | the beam reads as being sucked in, not fired out |
| Long curved tether with few Segments | visible kinks along the curve |
| A `Loop` beam without `WidthOut` | the beam pops off on `Stop()`. Give the loop beam `WidthIn` and `WidthOut`: `Kit.loop` opens it over `WidthIn` and closes it over `WidthOut` on a soft stop (KitSelfTest "loop beam closes over WidthOut instead of popping"); a hard `Stop(true)` still removes it at once |

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| Opens in 0.03-0.08 s and closes in 0.1-0.2 s with no one-frame pop (0.25x capture) | Timing and impact |
| Width constant from side, top and 45-degree views; caster view covered by muzzle particles | Shape and silhouette |
| Core, sheath and dark backing each visible in a close capture; reads on sky and dark backdrop | Layering and depth, Colour and lighting |
| Scroll flows away from the source; speed matches the intended power | Motion |
| Hit end follows the raycast, never passes through geometry | Technical quality and optimisation |
| Readable at the intended gameplay distance (film at 30 and 60 studs, as ORB s10) | Shape and silhouette |
| Strip textures tile without seams (`energy_strip`, `plasma_strip`) | Texture and mesh quality |
| Cancel mid-channel: beam narrows out, muzzle and hit-end layers stop, nothing left in `workspace.VFXKit_Live` | Technical quality and optimisation |
| Muzzle and hit-end particles counted with `Kit.estimate`; a long channel's steady population within budget | Technical quality and optimisation |

## Combines with
| File | Hand-over |
|---|---|
| `charge-ups.md` | charge at the hands; the beam opens on the release frame, the charge layers cut on the same frame |
| `projectile-impacts.md` | end impact layers; a hit-scan shot fires muzzle, line and impact together |
| `lightning.md` | bolts, chains and crackle along a line |
| `holy-energy.md` | light pillars (`light_pillar`, `holy_ray_strip`) |
| `auras.md` | beams as body skins (AQUA, GALACTIC) |
| `ultimates.md` | a beam as the climax; the ultimate supplies staging and camera |
| `cinematic-sequences.md` | camera shake while channelling (small, continuous) |
