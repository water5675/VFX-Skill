# Mesh VFX: what the references do, what our kit adds, how to make and import geometry

Answers BRIEF section 4 "Mesh-based VFX" and the mesh rows of section 12. Per-node mesh tables of the references:
`reference-meshes.md`. Our mesh kit: `assets/meshes/manifest.json`, sheets `assets/meshes/_sheets/meshes_01.jpg`,
`meshes_02.jpg`, `meshes_03.jpg` (the four meshes of patch 6), `meshes_views_01.jpg` (those four from 3/4, top, side
and front), `katana_01.jpg`. Evidence paths are relative to the package root.

## 1. How the references use meshes: almost not at all (confirmed)

- Census of the reference dumps: 384 MeshPart + SpecialMesh nodes, of which 373 are avatar body parts and heads. The
  other 11 are the ModelChara sword (MeshPart "default", 2.93 x 0.64 x 0.10 studs, Neon, CHARA-RIG), the KING
  `Chastiefol[2]` MeshPart (1.8 x 0.39 x 12.15 studs, Plastic, a SurfaceAppearance, carrier of 4 emitters, KING-AURA) and
  8 + 1 accessory handles (SpecialMesh FileMesh: hair, body, wings on JOYBOY and KING rigs). See `reference-meshes.md`.
- No reference effect animates a mesh, scales a mesh, scrolls a texture on a mesh or uses Decals on invisible geometry.
  The lab note for Place2 says it plainly: almost no mesh-based VFX. Invisible Parts exist only to hold emitters, beams
  and trails.
- So every mesh category the BRIEF lists is drawn with particles and beams in the references. The table maps each to
  the construction that actually carries it, so you know what a mesh would replace and what it must beat.

| BRIEF category | Reference construction (no mesh) | Keys | Evidence |
|---|---|---|---|
| Crescent slash | 1 OneShot 4x4 flipbook sprite, VelocityPerpendicular, speed 0.0013, laid in the cut plane, LE -5 | CHARA-SLASH1, CHARA-COMBO | `evidence/ref/CHARA-COMBO/s04_L1_flipbook_only_slow_0_25x.jpg` |
| Rings and shockwaves | flat ring sprites (VelocityPerpendicular) with ease-out size; dark partner twins | LOVE-SKILL ShockwaveB, CHARA Impact524 | `evidence/ref/LOVE-SKILL/s07_impact_band_life_0_3s.jpg` |
| Curved energy meshes | curved Beams (Curve0/Curve1 3.6-5, 110-150 segments) | VOIDSTORM, LQ-ATOMIC, LQ-KURAMA | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg` |
| Spirals and vortexes | ring of 17 carriers, tangent Disc emission, negative speed, shared acceleration | LOVE-SKILL, VOIDSTORM | `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` |
| Impact shapes | flipbook impact sprites (fireball blob that turns into a jagged ring) | MAINEXP, CHARA-SLASH1 | `evidence/ref/MAINEXP/b04_close_steady.jpg` |
| Energy spikes | squashed VelocityParallel streaks | FIREBALL spikes (Squash 1.2 -> 3), CHARA Downward Impact | `evidence/ref/FIREBALL/r12_side_steady.jpg` |
| Tornadoes | the vortex above, slowed (retime 2.66) and kept on | VOIDSTORM | `evidence/ref/VOIDSTORM/r14_side_bg_dark_steady.jpg` |
| Domes and spheres | stacked camera-facing sprites: core, sigil, dark halo at ZOffset steps | ORB | `evidence/ref/ORB/s09_all_layers.jpg` |
| Stylized smoke geometry | flipbook smoke, white at Brightness 0-0.01 for dark smoke | MAINEXP Cut Smoke | `evidence/ref/MAINEXP/b03_wide_steady.jpg` |
| Distortion-like geometry | none found in any reference | - | - |
| Projectile silhouettes | locked body sprites + unlocked spill and spikes on one moving carrier | FIREBALL, ICESHOT-1 | `evidence/ref/FIREBALL/s12_moving_-Z_40_studs_s_side.jpg` |

Inferred reasons (I): sprites always face the camera or a chosen plane, so a 2D drawing keeps its designed silhouette;
negative LightEmission and flipbooks are only available to particles; particles cost no upload of geometry. The cost of
the choice: sprites flatten when the camera looks along their plane (CHARA slash from the top or side,
`evidence/ref/CHARA-COMBO/s01_top_1x.jpg`).

## 2. When to use a mesh (rules)

Use a mesh when one of these holds; otherwise use the particle or beam construction in the table:

1. **The shape must keep its volume from every angle**: a dome or shell the camera circles, a spike that must stand on the
   ground, a projectile body seen from the side and from behind.
2. **The shape must be large and constant for longer than a flipbook can hold** (a ring on the floor for 0.5 s, a 360
   degree spin slash): a flipbook either loops visibly or stretches.
3. **A pattern must sit on, or move over, a fixed surface**: a rotating sigil on a disc (flat drawing: `Kit.decal` plus
   `Spin`), energy running around a ring or along a crescent, a shell with a pattern (strip texture that must follow the
   surface: `Kit.surface` plus `Spin`). Section 3 explains why these are two different tools.
4. **The silhouette needs geometry that a sprite cannot fake**: thickness (crescent_wedge), a swirl around an axis
   (cone_swirl, spiral_ribbon), a tube.

Do not use a mesh to replace a flash, sparks, smoke, specks or any shape that lives under 0.15 s: the references do these
with particles and get variety for free. Never replace custom geometry with primitive Parts; use the kit templates or
build a new one (section 6). Pair every mesh layer with particle accents: a mesh alone reads as rigid.

## 3. The verified mesh technique (lab tests, no reference)

Tested in Studio with the kit: seven static boards (`evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`,
`mesh_tech_02_emissive_uv_neon.jpg`, `mesh_tech_03_decal_face_dome_tube.jpg`, `mesh_tech_04_decal_is_planar.jpg`,
`mesh_tech_05_surface_vs_decal.jpg`, `mesh_tech_06_surface_variants.jpg`, and board 7 as five images
`mesh_tech_07a_overview.jpg` to `mesh_tech_07e_rough_grazing.jpg`) and the KitSelfTest sheets
`evidence/tests/KIT-SELFTEST/k01_*.jpg`. Which cell of each board shows which setup:
`testing/mesh-technique-tests.md` (the legend, written from the test code).

**The fact everything else follows from: there are two ways to put a texture on a mesh element, and they map the
texture differently.**

- A **Decal ignores the mesh UVs.** It is a flat projection through one face of the part's bounding box, clipped by
  the mesh, and it shows only on triangles that look toward that face. The mesh acts as a cut-out mask for a picture
  stretched over its bounding rectangle. Proof: a magic circle renders identically on `disc` (polar UVs) and
  `disc_planar` (planar UVs); a strip texture on `ring_flat` shows as straight parallel stripes (board 4).
- A **SurfaceAppearance follows the mesh UVs.** The same strip on `ring_flat` runs around the ring; a tapered trail
  texture on `crescent_flat` gives a clean tapered crescent; a caustic strip covers a dome; a magic circle on the
  polar-UV `disc` comes out wrapped and distorted, as the UVs dictate (boards 5 and 6).

An earlier revision of this guide said that a Decal follows the mesh UVs. That was a misreading of boards 1 and 2
(tilted rings on which straight stripes looked plausible) and it is withdrawn; boards 4 and 5 were built to settle it.

| Technique | Result | Status |
|---|---|---|
| Invisible MeshPart (`Alpha = 1`) + Decal (`Kit.decal`) | flat projection through one bounding-box face, clipped by the mesh; blends with alpha, takes `Color3` | confirmed (board 4) |
| Decal on a curved mesh, one face | covers only the triangles facing that face: `dome` with Top = the cap, `tube` with Top = nothing | confirmed (board 3) |
| Decal on all six faces (`Faces = "All"`) | a box projection: the whole dome and tube are covered, with stretching where the surface turns away | confirmed (board 3) |
| Decal `UVScale` | the SIZE of one tile: `(3, 1)` = the picture three times larger along U, `(1/3, 1)` = three repeats; a negative value draws nothing. The kit key `Repeat = {u, v}` sets `1 / Repeat` | confirmed (boards 3, 4; demo 2 round 1) |
| Decal `UVOffset` animated (kit `Scroll`) | slides the flat projection in a straight line; it does not run around a ring or along an arc | confirmed (KitSelfTest check "mesh decal scrolls" for the mechanism, board 4 for the mapping) |
| Decal + `EmissiveMaskContent` + `EmissiveStrength` 5-20 (kit `Emissive`) | glows and feeds Bloom; strength without a mask does nothing | confirmed (board 2) |
| Dark Decal at a lower `ZIndex` under an emissive one | keeps the shape readable on a bright sky | confirmed (board 2) |
| SurfaceAppearance, alpha ColorMap, `AlphaMode = Transparency` (`Kit.surface`) | follows the mesh UVs; the part's Color does not tint it, `SurfaceAppearance.Color` does | confirmed (boards 1, 2, 5, 6) |
| SurfaceAppearance fade | the part's `Transparency` fades it (0.6 = soft and faint) | confirmed (board 6) |
| SurfaceAppearance glow | `EmissiveMaskContent`, `EmissiveStrength`, `EmissiveTint` exist and glow (strength 8 = clearly brighter than the tinted one beside it) | confirmed (board 6) |
| SurfaceAppearance maps at run time | `ColorMap` and the emissive mask can be written only in Edit mode; clones of an Edit-built template keep them | confirmed (templates built in Edit, played in Play) |
| SurfaceAppearance scroll | no UV offset property: the pattern moves only when the mesh moves (`Spin`, scale) | confirmed limit |
| SurfaceAppearance roughness | without a RoughnessMap a surface is glossy and mirrors the sky: dark ink reads as pale grey from grazing angles and nearly vanishes against a bright floor. `Kit.surface` now sets a fully rough white map by default (`Roughness` key) | confirmed on film (`evidence/tests/mesh_tech_07e_rough_grazing.jpg`, `mesh_tech_07d_front_row.jpg`) |
| SurfaceAppearance emission | follows ColorMap x mask: `Emissive = 7` blew a violet hero to pink-white, `Emissive = 4` held the hue | found by the slash builder in round 2 (demo place, `captures/demos/DEMO-SLASH/`); no single sheet is named for it |
| `speedline_strip` as a SurfaceAppearance ColorMap | drew nothing on `ring_flat` and on `crescent_flat`, while `energy_strip`, `trail_tapered_toon` and `caustic_strip` drew; the slash builder saw it draw nothing again in round 2 | observed (boards 5, 6); cause unknown, not investigated: use another strip or a beam |
| `MeshPart.TextureID` on a Neon part | no cut-out alpha shape: flat glowing mesh | confirmed failure |
| Neon colour | purple (190, 90, 255) renders hot pink; hue not kept | confirmed |
| ForceField material | only a fresnel-like rim, not the texture | confirmed |
| `Texture` object on an invisible MeshPart | tiles by studs and ignores the mesh UV layout (board 1 row 1 cols 2-3) | confirmed: tiling noise only |
| Neon sphere (`Transparency` 0.6) | a flat disc with no shading or depth (board 2 row 3 col 4) | confirmed: not a ball |
| EditableMesh as a fallback for generated geometry | not tested | unresolved |

**Which tool for which job**

| You want | Use | Why |
|---|---|---|
| a ring, sigil or magic circle on the floor | `disc_planar` + `Kit.decal` with a square drawing of the ring or circle | the drawing is the shape; the disc only masks it |
| a pattern that runs around a ring or a band | `ring_flat` / `ring_band` + `Kit.surface` with a strip, `Spin` for flow | only a SurfaceAppearance follows U around the ring |
| a cut with a hot head and a fading tail along the arc | `crescent_flat` / `crescent_wide` + `Kit.surface` with a strip authored along U, `Spin` to sweep | same; the crescent's pivot is the centre of its circle |
| a shell, dome or tube with a pattern | `Kit.surface` | one decal face covers part of a curved mesh |
| a quick pattern on a curved mesh where stretching does not matter | `Kit.decal` with `Faces = "All"` | box projection |
| two stacked layers on one mesh (dark partner under a glow) | `Kit.decal` twice with `ZIndex` | a mesh takes one SurfaceAppearance; for a surface mesh the dark partner would be a second mesh just behind it (proposal, not filmed) |
| a flat picture that slides (caustics drifting over a pool) | `Kit.decal` with `Scroll` and `Repeat` | decal UV offset animates at run time |
| a flat picture on a rectangle: a ground lane, a crack or scorch mark, a card | `quad` + `Kit.decal` | the drawing is the shape; the quad is the smallest carrier (32 tris) and stretches to any rectangle with a Vector3 `Scale` (section 4, "The four meshes of patch 6") |
| a ground wave or energy fin that must have height and thickness from the side | `wave_blade` + `Kit.surface` with a strip that fills the strip height and is the same in both V halves | a sprite or a flat crescent has no side view; the blade's tail is its pivot, so it grows forward along its length |
| a rib, gate or rainbow-like band standing on the ground | `arch_ribbon` + `Kit.surface` with a strip along U | the feet stay on the ground while it rises (pivot between the feet) |
| a cut that should not vanish when the camera is in the cut plane | `crescent_shell` + `Kit.surface` with a strip along U, `Spin` to sweep | same use as `crescent_wide`, but cupped: the inner edge is raised 0.30, so the edge-on view shows a band |

**Board 7 (`evidence/tests/mesh_tech_07a_overview.jpg`, `mesh_tech_07b_back_row.jpg`, `mesh_tech_07c_mid_row.jpg`, `mesh_tech_07d_front_row.jpg`,
`mesh_tech_07e_rough_grazing.jpg`; Edit-mode stills, 2026-12-04): which kit mesh takes a surface, and with what.** `Kit.surface`
follows the mesh UVs on every kit mesh tried (confirmed on film, `mesh_tech_07a..e`):

| Mesh + texture | Result on board 7 |
|---|---|
| `sphere` + `caustic_strip` (surface) | wraps the ball as a net |
| `cone_swirl`, `ring_band`, `spiral_ribbon` + `energy_strip` (surface) | one thin band or line: that strip is a thin line of light. For a wide body pick a texture that fills the strip height |
| `crescent_wide`, `crescent_wedge` + `trail_tapered_toon` (surface) | a clean tapered blade |
| `tube` + `plasma_strip` (surface) | breaks the tube into torn patches; the mesh's own surface disappears where the texture is transparent |
| `spike` + `caustic_strip` (surface) | only thin streaks (poor UVs) |
| `spike` or `shard_a` + `caustic_strip`, `Kit.decal(part, { Faces = "All" })` | a full crystal body: use this on `spike` and on the rock / shard meshes |

With the two demo builds this covers `dome`, `ring_flat` and `cone` as well (a surface follows the UVs there too).

Open tests: build a `ring_flat` with `AssetService:CreateEditableMesh` and compare with the imported mesh, recording
whether the place can use EditableMesh at run time under the experience's settings; why `speedline_strip` draws
nothing as a ColorMap; whether a decal on Top alone is visible from below on a DoubleSided mesh (the projectile
template puts its rings on Top and Bottom to be safe).

Lessons and the full reasoning: `lessons-learned.md` L8-L12. Fixes for a mesh that does not show: `troubleshooting.md`.

## 4. Kit mesh elements (`Kit.mesh`, `Kit.decal`, `scripts/VFXKit.luau`)

`Kit.mesh(parent, name, spec)` clones a template from `VFXSkill.Meshes` (or `spec.Template`), makes it anchored,
non-colliding, non-querying, shadowless, sets attributes and hides it until played. Keys:

| Key | Meaning | Default |
|---|---|---|
| `Scale` | studs per mesh unit (number or Vector3); kit meshes have radius or half-length 1, so `Scale 6` = 12 studs across | - |
| `CFrame` | where the mesh origin (pivot) goes; the element then follows the effect root | identity |
| `Material`, `Color`, `Alpha` | part material and colour; `Alpha` = part transparency while shown (1 = only Decals show) | Neon, white, 1 |
| `Delay`, `Duration` | stored as `EmitDelay` / `EmitDuration`: seconds before showing and seconds visible | 0, 0.3 |
| `FadeIn`, `FadeOut` | seconds; FadeOut lies inside Duration; a Loop element fades at start and stop | none |
| `Scale0`, `Scale1`, `Ease` | multipliers of `Scale` at start and end, eased by a `Kit.ease` key | 1, 1 |
| `Spin` | Vector3 deg/s around the element's own axes | none |
| `SpinEase` | a `Kit.ease` key (`"outCubic"`, `"outQuint"`): the same total turn (`Spin` x `Duration`) is eased over the life instead of running at a constant rate; a cut that whips round and settles. Not for loops | none |
| `Drift`, `Gravity` | Vector3 studs/s along own axes; studs/s^2 down in world space (debris arcs) | none |
| `Pulse` | `{amplitude, hz}` size pulse for Loop elements | none |
| `Tier`, `Role`, `Loop` | quality tier filter, role tag, keep shown until `Stop` | - |

`Kit.decal(part, spec)` adds a Decal: the flat-projection tool of section 3. Keys:

| Key | Meaning | Default |
|---|---|---|
| `Texture`, `Color` | asset id, tint (`Color3`) | -, white |
| `Alpha` | decal transparency while shown (0 = opaque; this is a transparency, not an opacity) | 0 |
| `ZIndex` | stacking on one mesh, higher on top | 1 |
| `Emissive`, `EmissiveTint`, `Mask` | glow strength (0 = none, 5-20 reads as light), its tint, the emissive mask (the texture itself unless given) | none |
| `Faces` | `"Top"`, `"All"` or a list such as `{ "Top", "Bottom" }`: which bounding-box faces carry the layer (one Decal per face; the first is returned) | `"Top"` |
| `Repeat` | `{u, v}` repeat count across the face (sets `UVScale = 1 / Repeat`) | 1 |
| `UVScale` | the engine's tile SIZE (3 = three times larger); prefer `Repeat`; never negative | 1 |
| `UVOffset`, `Scroll` | offset, and UV units per second (stored as `ScrollU` / `ScrollV`): slides the projection in a straight line | none |

`Kit.surface(part, spec)` adds a SurfaceAppearance: the UV-following tool of section 3. Keys: `Texture` (colour map
with alpha; for strips U runs along the mesh and V across it, see the UV column in section 5), `Color` (tint),
`Emissive`, `EmissiveTint`, `Mask`, `Alpha` (part transparency while shown, default 0), `Roughness` (a roughness map:
default `Kit.WHITE_MAP` = `rbxassetid://139320481213641`, a 16x16 opaque white image = fully rough; pass an asset id for
your own map or `false` for none). It sets the part to SmoothPlastic and white. It also stores its maps as attributes
on the SurfaceAppearance (`Map`, `MaskMap`, `RoughMap`) so tools can read them at run time. Design around its limits:

- **Why `Roughness` is on by default.** Without a RoughnessMap a SurfaceAppearance is glossy and mirrors the sky: dark
  ink reads as pale grey from grazing angles and nearly vanishes against a bright floor. Confirmed on film:
  `evidence/tests/mesh_tech_07e_rough_grazing.jpg` (front row: no roughness map = nearly invisible; white roughness map
  = dark and readable) and `mesh_tech_07d_front_row.jpg`.
- **Emission follows ColorMap x mask.** `Emissive = 7` blew a violet hero to pink-white; `Emissive = 4` held the hue
  (slash builder, round 2).
- **Textures load late.** `ContentProvider:PreloadAsync` on the instances does not load SurfaceAppearance maps, so the
  first play can draw the mesh untextured (the slash builder saw it on the crescent). Call `Kit.preload(template)`
  before the first play; `VFXCapture.film` does it before the slate. Self-test: "preload finds every texture of the
  effect".
- **`speedline_strip` draws nothing as a ColorMap.** Cause unknown, not investigated. Use another strip or a beam.
- **Edit-mode build.** The maps can be written only in Edit mode. Build the template there (`Fx.build`) and save the
  place; clones made at run time keep their maps. Called in a running game, `Kit.surface` raises an error that says so.
  A module that must also build at run time needs a decal fallback for that path.
- **No scrolling.** Move the pattern by moving the mesh: `Spin` on a ring makes the pattern run around it, `Spin` on a
  crescent sweeps the cut along its own arc (the pivot is the centre of the crescent's circle), `Scale0 -> Scale1` grows
  it.
- **Lit like a part.** In shade the surface is dark. Give it `Emissive` 3 or more when it stands for light.
- **One per mesh, one fade.** It fades through the part's transparency (`FadeIn` / `FadeOut` of `Kit.mesh`), not per
  layer. Do not mix it with `Kit.decal` layers on the same mesh.

`Kit.retint` recolours both kinds (a surface through `Color` and `EmissiveTint`; the part stays white).

Runtime: mesh elements are stepped on RenderStepped (client) or Heartbeat (server), follow the root pivot, and stop
stepping when the part leaves the game. `Kit.retime` divides Spin, Drift, Scroll and PulseHz by k and multiplies the
timing attributes; `Kit.rescale` scales `Scale` and `Drift`. `Kit.activeMeshes()` returns the number being stepped.
`Kit.hitStop(track, dur, roots, slow)` also holds the running mesh elements under `roots`.
`Kit.meshFx(part, {Dur, Size0, Size1, SizeEase, Spin, Transparency, Color0, Color1, onDone})` animates any existing part
once, outside a template.

Tested examples (from the first version of `templates/runtime/`, built in Edit and played in Play; since kit patch 7
the templates are particle-built and only the sequence's dome is still a mesh, so the two sheets below show the old
templates and are kept as evidence for these constructions only). Film: the burst's ground ring reads as
a clean ring drawing in `evidence/tests/TEMPLATES/tpl1_burst_close_slow_0_25x_peak.jpg`; the sequence's strip ring
shows as a thin unbroken ring at +2.29 s in `evidence/tests/TEMPLATES/tpl1_sequence_wide.jpg` (filmed from 67 studs,
so the dome's pattern and the spin cannot be judged there). The look of those old templates (a black smoke body, own
textures) is not a model: see `evidence/tests/TPL7/` for the before and after boards.

```lua
-- a ground shock ring: square ring drawing on a planar disc, dark partner under the glow (BurstEffect)
local ring = Kit.mesh(root, "disc_planar", { Name = "ShockRing", Role = "secondary", Tier = 1, Scale = R * 1.6,
	CFrame = CFrame.new(0, -0.9, 0), Duration = 0.38, Scale0 = 0.15, Scale1 = 1, Ease = "outCubic", FadeOut = 0.2 })
Kit.decal(ring, { Name = "Dark", Texture = A.T.shockwave_ring, Color = C.dark, Alpha = 0.2, ZIndex = 1 })
Kit.decal(ring, { Name = "Glow", Texture = A.T.shockwave_ring, Color = C.body, Emissive = 10, ZIndex = 2 })

-- a pattern over a dome and a strip that runs around a ring: surfaces (SequenceEffect, finish stage)
local dome = Kit.mesh(finish, "dome", { Name = "Dome", Role = "secondary", Tier = 1, Scale = R * 1.5, CFrame = CFrame.new(0, 0, 0),
	Duration = 0.4, Scale0 = 0.2, Scale1 = 1, Ease = "outQuint", FadeOut = 0.24, Spin = { 0, 90, 0 } })
Kit.surface(dome, { Texture = A.T.caustic_strip, Color = C.body, Emissive = 8 })
local fRing = Kit.mesh(finish, "ring_flat", { Name = "ShockRing", Role = "secondary", Tier = 1, Scale = R * 2.4,
	CFrame = CFrame.new(0, 0.15, 0), Duration = 0.45, Scale0 = 0.15, Scale1 = 1, Ease = "outCubic", FadeOut = 0.24, Spin = { 0, 240, 0 } })
Kit.surface(fRing, { Texture = A.T.energy_strip, Color = C.accent, Emissive = 12 })
```

Mesh elements without a texture (from `testing/KitSelfTest.luau`; checks "loop mesh follows the root", "loop mesh
faded out", "mesh debris rises first", "gravity bends the arc back down", "debris element resets"):

```lua
-- loop element: a breathing, turning sphere shown until Stop
Kit.mesh(loopRoot, "sphere", { Name = "LoopOrb", Scale = 1.5, Loop = true, FadeIn = 0.3, FadeOut = 0.4,
	Spin = { 0, 90, 0 }, Alpha = 0.3, Pulse = { 0.08, 1.2 } })
-- debris arc
Kit.mesh(arcRoot, "rock_a", { Name = "Rock", Scale = 1, CFrame = arcRoot:GetPivot(), Duration = 0.6,
	Drift = { 6, 12, 0 }, Gravity = 60, Material = "Slate", Alpha = 0, Color = "#3a3a44" })
```

`Alpha = 0` with a solid material shows the mesh itself (rock debris); `Alpha = 1` hides the part so only Decals show.

`KitSelfTest` (83 checks, run on the client in a fresh Play session) covers the mesh mechanics: "mesh element is shown on the cue",
"mesh element grows", "mesh decal scrolls", "mesh element is hidden and reset". Its rig puts a strip decal on
`ring_flat` only to exercise those code paths; as a look it is the straight-stripe case of board 4, so do not copy it.
Film: `evidence/tests/KIT-SELFTEST/k01_close_slow_0_25x.jpg`, `k01_wide_bg_dark.jpg`, `k01_wide_bg_light.jpg`,
`k01_overlap_x4.jpg` (four overlapping spawns stay distinct).

A sweeping cut. The static render is confirmed (board 6, front row left: a clean tapered crescent); the motion values
here are a starting proposal, so film it (`examples/DemoSlash.md` records what the slash demo ended up using):

```lua
local arc = Kit.mesh(root, "crescent_flat", { Scale = 7, CFrame = cutCF, Duration = 0.2, FadeOut = 0.08,
	Spin = { 0, -240, 0 } })
Kit.surface(arc, { Texture = A.T.trail_tapered_toon, Color = "#b060ff", Emissive = 6 })
```

`SpinEase` makes the sweep whip round and settle with the same total turn. Checked in Play (crescent,
`Spin = (0, 180, 0)`, `Duration = 1`), degrees turned at 0.25 / 0.5 / 0.9 s:

| `SpinEase` | 0.25 s | 0.5 s | 0.9 s |
|---|---|---|---|
| none (linear) | 44 | 89 | 161 |
| `"outCubic"` | 100 | 156 | 180 |
| `"outQuint"` | 137 | 174 | 180 |

Crescent orientation (measured, slash builder round 2): the pivot is the centre of the crescent's circle; the middle of
the arc lies along the pivot's -Z (the pivot's LookVector, the direction the arc bulges); the part's own
`CFrame.LookVector` points the opposite way, because the pivot is turned 180 degrees from the part (section 7), so aim
through the pivot and never through the part's `CFrame`; U = 0 is at the -X tip and U = 1 at the +X tip; the top of the
image is the outer edge; a negative Y `Spin` sweeps the blade toward +X.

A cut plane seen edge-on vanishes: a mesh crescent lying in the cut plane has zero width from the side of the plane.
The fix that worked is a camera-facing Beam along the same arc carrying the same strip (its `TextureMode` Stretch), so
some body is always visible. Confirmed on film (side view sheets `captures/demos/DEMO-SLASH/d1rg_*side*`).

### The four meshes of patch 6 (`quad`, `wave_blade`, `arch_ribbon`, `crescent_shell`; tested 2026-12-05)

Shapes and UV flow from four sides: `assets/meshes/_sheets/meshes_views_01.jpg` (Blender renders). Each was built as a
small test effect in Edit mode, played in Play at 1x and filmed from three quarters, the side and the top (batch `m6b`,
key `MESH6`; sheets in `evidence/tests/MESH6/`). The code below is the code that was filmed; the legend of every sheet
is in `testing/mesh-technique-tests.md` ("Patch 6"). The effect root stood at the origin facing -Z.

**`wave_blade`: a fin with height and thickness.** Tail at the pivot, 1 unit long along the pivot's LookVector, 0.37
high, 0.20 wide; the crest sits at about two thirds of the length and leans forward. Because the pivot is the tail, a
small Z in `Scale0` makes it run out forward while the tail stays put.

```lua
local wave = Kit.mesh(root, "wave_blade", { Name = "Wave", Role = "primary", Tier = 1, Scale = 18,
	CFrame = CFrame.new(0, 0.1, -1), Duration = 0.75, Scale0 = { 0.7, 0.6, 0.12 }, Scale1 = 1, Ease = "outCubic", FadeOut = 0.22 })
Kit.surface(wave, { Texture = A.T.holy_ray_strip, Mask = A.T.holy_ray_strip, Color = "#40c8ff", Emissive = 4, EmissiveTint = "#40c8ff" })
-- a smaller, whiter blade inside the first one
local core = Kit.mesh(root, "wave_blade", { Name = "Core", Role = "secondary", Tier = 2, Scale = { 9, 12, 15 },
	CFrame = CFrame.new(0, 0.1, -1.5), Duration = 0.7, Scale0 = { 0.7, 0.6, 0.12 }, Scale1 = 1, Ease = "outCubic", FadeOut = 0.25 })
Kit.surface(core, { Texture = A.T.trail_flame, Mask = A.T.trail_flame, Color = "#e8fbff", Emissive = 5, EmissiveTint = "#e8fbff" })
```

- Film: `evidence/tests/MESH6/m6b_wave_34.jpg` (grows from a stub at +0.02 s to the full fin by about +0.45 s, the tail
  stays in place, gone by +0.8 s; the white core shows inside the cyan body), `m6b_wave_side.jpg` (a fin profile: low
  tail, crest near the front, a steep front edge), `m6b_wave_top.jpg` (a narrow leaf, about a fifth as wide as long).
- UV: U runs tail to tip. V wraps the cross-section: lower edge 0, one flank, upper edge 0.5, the other flank, lower
  edge 1. So a strip is drawn once per flank, mirrored about its own middle line only if the strip is symmetric in V.
  Strips tried as Edit stills (cyan, `Emissive` 3-4): `holy_ray_strip` = a solid body with slits near the base;
  `trail_flame` = solid upper part, soft lower hem; `trail_streaked` = mostly solid with holes; `plasma_strip` = sparse
  patches; `caustic_strip` = thin lines only; `trail_soft` = a thin crest line only; `flame_strip` = flames on one flank
  only; `trail_tapered_toon` = one flank white, one grey, with its fat head at the tail (U = 0).
- It is a closed volume but installed DoubleSided: through the transparent parts of a strip a single-sided blade shows
  the floor, a double-sided one shows the inside of its far flank and reads fuller
  (`evidence/tests/MESH6/m6_still_wave_blade_single_sided.jpg` against `m6_still_wave_blade_double_sided.jpg`; blades
  left to right `holy_ray_strip`, `trail_flame`, `trail_streaked`, part of `flame_strip`). No sorting fault shows in
  the stills or on the 1x sheets; a slow close film of the two flanks crossing was not made.
- Not good for: a wide ground wave (from above it is a narrow leaf; put several side by side or raise the X scale); a
  view from straight ahead or behind (0.20 wide against 0.37 high; not filmed); strips that differ between their top
  and bottom half; anything that must scroll (a surface has no UV offset).

**`arch_ribbon`: a half-circle rib standing on the ground.** Pivot on the ground between the feet; feet at the pivot's
X = -1 and +1, crown 1.19 up; the band is widest at the crown (0.30 half-width) and runs to a point at each foot; its
outer edge sweeps up to 0.46 toward the pivot's LookVector, so the band is tilted and cupped, not flat.

```lua
local arch = Kit.mesh(root, "arch_ribbon", { Name = "Arch", Role = "primary", Tier = 1, Scale = 7,
	CFrame = CFrame.new(0, 0.05, -8), Duration = 0.8, Scale0 = { 0.75, 0.05, 0.75 }, Scale1 = 1, Ease = "outQuint", FadeOut = 0.25 })
Kit.surface(arch, { Texture = A.T.flame_strip, Mask = A.T.flame_strip, Color = "#ff7a30", Emissive = 4, EmissiveTint = "#ff7a30" })
```

- Film: `evidence/tests/MESH6/m6b_arch_34.jpg` (rises from a flat streak at +0.00 s to the full arch by about +0.3 s,
  flame tongues on the outer edge of the crown, fades from +0.6 s), `m6b_arch_side.jpg` (a narrow leaning sliver, much
  narrower than it is high: thin, but not a line), `m6b_arch_top.jpg` (a narrow lens).
- UV: U along the arch (0 = the foot at -X, 1 = the foot at +X, over the crown), V inner edge 0 to outer edge 1.
  Edit stills: `flame_strip`, `trail_flame`, `holy_ray_strip`, `trail_tapered_toon` give a solid rib; `plasma_strip` is
  sparse.
- Not good for: a side view as the hero angle (it is a sliver there); a filled gate or portal (it is a band, the
  middle is empty: put a `disc_planar` or particles inside); a flow that runs along the arch without the arch moving
  (no UV offset: `Spin` would swing the feet off the ground).

**`crescent_shell`: the wide crescent, cupped.** Same span and orientation as `crescent_wide` (220 degree arc, pivot =
centre of the circle, the middle of the arc along the pivot's LookVector, U = 0 at the -X tip), but it lies on a sphere:
the outer edge is in the pivot plane and the inner edge is raised 0.30.

```lua
local cut = Kit.mesh(root, "crescent_shell", { Name = "Cut", Role = "primary", Tier = 1, Scale = 7,
	CFrame = CFrame.new(0, 4, -2) * CFrame.Angles(0, math.rad(-50), math.rad(-18)), Duration = 0.36, FadeOut = 0.12,
	Spin = { 0, 260, 0 }, SpinEase = "outCubic" })
Kit.surface(cut, { Texture = A.T.trail_tapered_toon, Mask = A.T.trail_tapered_toon, Color = "#b060ff", Emissive = 4, EmissiveTint = "#b060ff" })
```

- Film: `evidence/tests/MESH6/m6b_shell_34.jpg` and `m6b_shell_side.jpg` (a tilted, visibly curved band that whips
  round, is faint at +0.35 s and gone after), `m6b_shell_top.jpg` (a crescent turning about a quarter turn counter-clockwise seen
  from above). Enlarged frames of the top pass: `evidence/tests/MESH6/m6b_zoom_shell_top.jpg`: the fat, bright end of
  `trail_tapered_toon` is the leading end and the thin end trails. So a positive Y `Spin` leads with the U = 0 tip.
- Edge-on: in the Blender views (`meshes_views_01.jpg`, side and front tiles) the shell shows a band 0.30 high where a
  flat crescent shows nothing. In Studio the cut was filmed tilted 18 degrees, not exactly edge-on: the exact edge-on
  view is not verified on film.
- Not good for: a cut that must lie flat on a surface (use `crescent_flat` / `crescent_wide`); a heavy blade with a
  rim (`crescent_wedge`); a bowl seen from below as a closed shape (it is a 0.20 wide band).

**`quad`: a flat 2 x 2 square for decals.** Pivot in the centre, lying flat (normal up), planar UVs. Scale it with a
Vector3 to any rectangle. It is a carrier for `Kit.decal`, not a shape of its own.

```lua
-- a lane on the ground with a strip along it, and a crack mark at its far end
local lane = Kit.mesh(root, "quad", { Name = "Lane", Role = "primary", Tier = 1, Scale = Vector3.new(9, 1, 2.2),
	CFrame = CFrame.new(0, 0.12, -10) * CFrame.Angles(0, math.rad(-90), 0), Duration = 0.8, FadeIn = 0.05, FadeOut = 0.3 })
Kit.decal(lane, { Name = "Dark", Texture = A.T.trail_tapered_toon, Color = "#0c0c14", Alpha = 0.3, ZIndex = 1 })
Kit.decal(lane, { Name = "Glow", Texture = A.T.holy_ray_strip, Color = "#ffd060", Emissive = 8, ZIndex = 2, Scroll = { -1.2, 0 } })
local frame = Kit.mesh(root, "quad", { Name = "Impact", Role = "secondary", Tier = 1, Scale = 5,
	CFrame = CFrame.new(0, 0.14, -22), Delay = 0.15, Duration = 0.65, Scale0 = 0.4, Scale1 = 1, Ease = "outCubic", FadeOut = 0.3 })
Kit.decal(frame, { Name = "Crack", Texture = A.T.ground_crack_decal, Color = "#ffd060", Emissive = 8 })
```

- Film: `evidence/tests/MESH6/m6b_quad_34.jpg` and `m6b_quad_top.jpg` (an 18 x 4.4 stud yellow lane with streaks along
  its length; the crack mark appears at its far end at +0.17 s and grows; both fade from about +0.6 s),
  `m6b_quad_side.jpg` (from the side both are a line on the floor: a quad has no side view).
- What the film also shows: `holy_ray_strip` fills the whole rectangle, so the lane ends in two hard straight cuts. For
  a lane that tapers, use a picture that fades to nothing before the edges. The dark partner under the glow cannot be
  made out on these sheets, and whether the `Scroll` is visible cannot be judged on them: not verified.
- Decal orientation (Edit still, `evidence/tests/MESH6/m6_still_quad_decal_orientation.jpg`, `trail_tapered_toon` on
  three quads, camera behind the pivot looking along its LookVector): with the quad at identity the picture's left
  edge (U = 0, the fat head) is at the pivot's -X and its top is toward the pivot's front (left quad). A strip is wide
  in U, so make the quad long in X and turn it about Y: +90 degrees puts U = 0 near the caster (right quad), -90
  degrees puts it at the far end (the filmed lane). A quad made long in Z without the turn squeezes the strip across
  its short side (middle quad).
- The pivot is the centre, so a `Scale0` grows it in both directions; a lane that should run out from the caster needs
  its `CFrame` moved as well, or a picture that does the travelling (`Scroll`).
- Not good for: anything seen from the side; round drawings (use `disc_planar`: the disc clips the corners, so an
  untidy picture edge cannot show); patterns that must follow a curve.

## 5. The 26 templates (`assets/meshes/manifest.json`)

All have radius or half-length 1 unless stated; tris are triangle counts; open meshes are DoubleSided. The UV column
matters only to `Kit.surface` (and to a mesh's own `TextureID`); `Kit.decal` ignores it (section 3). "Texture with"
names the tool that was tested on that mesh; "-" in that column means not tested with a texture.

| Template | Tris | Shape and bounds (Roblox axes) | UV | Use for | Texture with |
|---|---|---|---|---|---|
| `crescent_flat` | 252 | flat arc, x +-0.966, z -1 to -0.259 | U along the arc, V inner to outer | slash bodies, arc sweeps | surface + strip along U (board 6) |
| `crescent_wedge` | 378 | arc with thickness +-0.06 | V wraps the cross-section (use V-mirrored textures) | heavy slashes seen edge-on | surface + `trail_tapered_toon`: clean tapered blade (board 7, `mesh_tech_07a..e`); Neon white core (board 2) |
| `crescent_wide` | 316 | 220 degree arc, z -1 to 0.342 | as crescent_flat | spin attacks, wide sweeps | surface + `trail_tapered_toon`: clean tapered blade (board 7, `mesh_tech_07a..e`) |
| `ring_flat` | 128 | flat ring, r 0.78-1 | U around clockwise from +Z, seam at +X | floor shocks, rings | surface + strip (boards 5, 6); a decal strip gives straight stripes |
| `ring_band` | 288 | vertical band r 1.08, 0.5 tall | V bottom to top | shock walls, gyro rings | decal on all faces = box projection (board 4); surface + `energy_strip` draws one thin band (board 7, `mesh_tech_07a..e`) |
| `disc` | 336 | flat disc | polar (U around, V out) | radial patterns made from a strip | decal = same as disc_planar; surface wraps a square drawing into a distorted swirl (board 5) |
| `disc_planar` | 336 | flat disc | planar | rings, sigils and magic circles drawn as squares | decal (boards 1, 2, 4, 5) or surface (board 5) |
| `dome` | 480 | half sphere, rim at y 0 | V rim to pole | blast domes, shields | surface (board 6); decal Top = cap only (board 3) |
| `sphere` | 960 | full sphere | standard | orb shells, bubbles | surface + `caustic_strip` wraps the ball as a net (board 7, `mesh_tech_07a..e`) |
| `cone_swirl` | 512 | cone, wide end up, r 0.35 to 1 | U sheared 0..2 | tornado and vortex walls | one-face decal covers part of it (board 1); surface + `energy_strip` draws one thin band (board 7, `mesh_tech_07a..e`) |
| `spiral_ribbon` | 222 | 2-turn ribbon | U along the ribbon | aura climbs, drill spirals | one-face decal readable in parts (board 1); surface + `energy_strip` draws one thin line (board 7, `mesh_tech_07a..e`) |
| `tube` | 256 | tube along Y | U along the length | beams with volume, pillars | surface (boards 6, 7): `plasma_strip` breaks it into torn patches, the mesh disappears where the texture is transparent (`mesh_tech_07a..e`); decal Top = nothing (board 3) |
| `spike` | 22 | base at origin, 2 tall | - | ground spikes, lances | surface = thin streaks only (poor UVs); `Kit.decal` with `Faces = "All"` = full crystal body (board 7, `mesh_tech_07a..e`) |
| `shard_a` / `shard_b` / `shard_c` | 8 / 10 / 12 | 1 unit long | - | ice and crystal debris | `shard_a` with `Kit.decal` `Faces = "All"` = full crystal body (board 7, `mesh_tech_07a..e`) |
| `rock_a` / `rock_b` | 24 / 32 | 1 unit | - | rock debris |
| `quad` | 32 | flat square, x +-1, z +-1, pivot in the centre; open | planar: U along the pivot's +X, V toward the pivot's front | decal carrier: ground lanes, crack and scorch marks, cards. Not for: side views, round drawings (`disc_planar`) | decal (`evidence/tests/MESH6/m6b_quad_34.jpg`, `m6b_quad_top.jpg`) |
| `wave_blade` | 256 | fin: tail at the pivot, 1 long toward the front (z 0 to -1), y 0 to 0.37, x +-0.10; closed volume, installed DoubleSided | U tail to tip; V wraps the section: lower edge 0, flank, upper edge 0.5, other flank, lower edge 1 (seam on the ground line) | ground waves, energy fins, blade waves that grow forward. Not for: wide waves, strips that differ top and bottom | surface + `holy_ray_strip`, `trail_flame` (`evidence/tests/MESH6/m6b_wave_side.jpg`) |
| `arch_ribbon` | 248 | half-circle band on the ground: feet at x -1 and +1, crown y 1.19, outer edge swept 0.46 to the front; open | U along the arch (0 = foot at -X), V inner to outer | ribs, gates, arcs that rise from the ground. Not for: the side view as hero angle, filled gates | surface + `flame_strip` (`evidence/tests/MESH6/m6b_arch_34.jpg`) |
| `crescent_shell` | 330 | 220 degree arc as `crescent_wide`, on a sphere: outer edge y 0, inner edge y 0.30; open | as crescent_flat | cuts and sweeps the camera may see edge-on. Not for: cuts that must lie flat, heavy rimmed blades | surface + `trail_tapered_toon` (`evidence/tests/MESH6/m6b_shell_side.jpg`) |
| `crystal_spike` | 64 | six-sided stake, base at the origin, 2 tall (as `spike`) | crystal strip: U base to tip, V = 6 equal bands, one facet per band | ice stakes and crystal eruptions with drawn facets (a strip with a light face, a dark face and a bright edge per band) | surface + an own 6-band crystal strip (used in demo 5; shape sheets `assets/meshes/_sheets/meshes_03.jpg`, `assets/meshes/_sheets/meshes_views_02.jpg`; not on a MESH test board) |
| `crystal_cluster` | 174 | one tall crystal and three smaller ones leaning outward from one base, 2 tall | the strip layout stacked 4 times along V (tile the 6-band texture 4 times) | crowns, ground clusters | as `crystal_spike`, with the strip tiled 4 times |
| `crystal_shard` | 64 | broken fragment, fractured end at the origin, 2 long | crystal strip | debris, stubs left in a wall | as `crystal_spike` |
| `crystal_lance` | 110 | slim shaft, spearhead widest at 70 % of the length, three unequal swept-back barbs; butt at the origin, tip at 2 | crystal strip; each barb flank fills one band | a flying crystal whose roll must show | as `crystal_spike` |
| `katana` (prop) | 2138 | sword for weapon-trail tests | - | demo 1 weapon |

Tested code for the last four: section 4, "The four meshes of patch 6".

Orientation (confirmed on install): `dome` and `spike` pivot on their
base; `wave_blade` pivots on its tail (the part's centre lies 0.5 ahead of the pivot along the LookVector), `arch_ribbon`
on the ground between its feet, `quad` on its centre; crescent orientation is in the sweeping-cut part of section 4; mesh ids belong to the uploading account (`VFXAssets.A.mesh`: id, tris, uv per template; mesh kit model
95647178999302 = "VFXSkill mesh kit v3", 26 meshes (`asset_ids.json`, `mesh_kit`); kit v2, 98866106869268 (22 meshes),
and the first kit, 88028870338956 (18 meshes), stay up, and a mesh that is in several kits has the same MeshId in each; katana 77212291340067). The manifest `use` text mentions `OffsetStudsU` (a `Texture` property); the kit
uses Decal `UVOffset` instead: treat the manifest wording as outdated.

## 6. Making new geometry (Blender headless, `scripts/meshgen/`)

1. Add `build_<name>()` to `make_meshes.py`, returning a Builder: use `grid(b, P, us, vs, UV)` for parametric surfaces or
   `hull_builder` for closed debris. Model at kit scale (radius or half-length 1 unit), pivot at the point that must stay
   fixed while scaling (base of a spike, centre of a ring, hilt side of a crescent), front along Blender +Y.
2. Add a `MESHES` entry with the expectation the validator checks (`flat`, `radial`, `outward`, `closed`).
3. Build and preview: `& $B -b --factory-startup --python make_meshes.py -- --only <name> --render <dir>`, then
   `python sheets.py --tiles <dir>`. Fix any validation failure before export.
4. Export FBX (1 Blender unit = 1 stud; FBX unit scale 100, vertices 1:1).
5. Upload through the Open Cloud Assets API (meshes) and record the new ids; regenerate the asset module with
   `python tools/make_assets_module.py` (writes `VFXAssets` and `assets/asset_ids.json`). Never invent an id.
6. Install in Studio edit mode with `VFXInstall.content(true)`.

Budget: the kit templates run 8-960 tris; the references spend nothing on mesh VFX, so a mesh layer is extra cost on top
of the particle count (`performance.md`).

## 7. FBX import facts (confirmed in the lab)

- Studio places each imported part's `Position` at its bounding-box centre and turns the whole file 180 degrees about Y,
  so the meshgen README remark "Blender +Y becomes Roblox -Z" does not hold for a raw import.
- `VFXInstall.content()` repairs this: `PivotOffset = CFrame.new(-part.Position) * CFrame.Angles(0, math.pi, 0)` puts the
  pivot on the mesh origin and Blender +Y-forward on the pivot LookVector (-Z). It also sets SmoothPlastic, white,
  `RenderFidelity = Precise`, the `UnitSize` attribute, and DoubleSided for the open meshes (`cone_swirl`,
  `crescent_flat`, `crescent_wide`, `disc`, `disc_planar`, `dome`, `ring_band`, `ring_flat`, `spiral_ribbon`, `tube`,
  `quad`, `arch_ribbon`, `crescent_shell`, and the closed `wave_blade`, for the reason given in section 4).
- Updating a place that has an older kit: run the update line twice. The first `all()` still executes the installer
  that is in the place, with its old list of open shapes, so new templates arrive single-sided; the second run
  executes the new installer, which brings `DoubleSided` in line. Seen on the 18 to 22 update (2026-12-05): run 1
  "meshes: 22 templates" with the four new ones single-sided, run 2 "meshes: present (DoubleSided corrected on 4)",
  `verify()` "meshes: all present".
- A custom mesh that skips `VFXInstall` needs the same pivot line and a `UnitSize` attribute, or `Kit.mesh` scales it
  around the bounding-box centre.

## 8. Animation behaviour to use (references give none, so these are kit rules)

- Scale with an ease, never linearly: `Scale0 0.2 -> Scale1 1` with `Ease = "outCubic"` or `"outQuint"` for shocks (the
  particle rings in the references grow the same way: LOVE `s` reaches 39 % of its final size at 20 % of its life).
- Fade by `FadeOut` in the last 30-50 % of Duration; keep the shape opaque before that (the "opaque then cut" rule of
  `particle-systems.md`).
- Spin slowly (30-120 deg/s) for shells and sigils; counter-rotate a second shell for depth (proposal from demo 4 brief,
  untested).
- Energy flow along a shape: `Spin` a surface mesh. The sequence template spins its strip ring at 240 deg/s and its
  dome at 90 deg/s; those are starting values that ran without fault, not values judged on a close film, so film yours. A decal `Scroll`
  only slides a flat picture in a straight line: use it for drifting caustics or noise on a flat disc, and two decals
  at different speeds for parallax (AQUA-AURA does this with beams at 0.5 and 1, `beams-and-trails.md`). Scroll speeds
  for decals are not established by a filmed test.
- A drawn ring or sigil turns with `Spin` on its `disc_planar` (the decal turns with the part).

Not established: whether a mesh crescent reads better than the flipbook crescent at 15-60 studs (settle by filming both
in the same cut at wide and close views, then `../evaluation/rubric.md` scoring); mobile cost of decals with emissive
masks (settle with `VFXCapture.stress` on a phone client).

Related: `particle-systems.md`, `texture-design.md`, `scripting-and-runtime.md`, `performance.md`,
`../categories/slashes.md`.

## 9. `Highlight`: an outline for a character or a prop, not the body of an effect (1.1.0)

**Ruling (lead, after the blind trial, 2026-12-05).** A bolt, beam or blade made of Parts under a `Highlight` is still
a hero shape made of Parts: it keeps the cap of rubric criterion 5 ("hero shape from rectangular parts -> max 6").
The outline does not turn rods into a designed shape. A `Highlight` is acceptable as an outline or tint on a
character or a prop (the aura's `SkinRim`, the projectile's frost tint on the rooted target), never as what the
effect's own body is drawn with. This is a ruling, not a measurement.

What the trial showed (its module drew every bolt as rod Parts in a Model with a `Highlight`; sheets in
`evidence/trial/`, account in `lab:trial/work_original/05_revision_log.md` R0b and R1):

- **The outline is constant in pixels.** A rod that shrinks keeps its outline width, so at the end of a shrink only
  the outline is left: from 62 studs the eight rim bars ended as thin black sticks
  (`evidence/trial/R1_before_after.jpg`, before column). The trial's fix was to stop the shrink at 0.4x and cut. The
  same holds for distance: the further the camera, the larger the share of the outline. Measured (pass 2a, one
  4-stud box, outline only, 2160 x 1104 picture, field of view 60): the outline is 2 pixels wide (3 with its soft
  edge) at 6, 16, 60 and 120 studs, that is 0.03 studs of the scene at 16 studs, 0.10 at 60 and 0.20 at 120
  (`evidence/tests/KIT11/highlight_outline_depth_particles.jpg`, upper row).
- **It reads as a sign of the thing.** Beside the place's lightning the outlined rod has no core, no falloff and no
  branching (`evidence/trial/REF_lineup.jpg`, `evidence/trial/REF_phase_ARZIE_strike.jpg`; the lead's reading:
  `lab:trial/TRIAL_RESULT.md` A3).
- **How many draw at once** (measured 2026-12-05, pass 2a: Studio 0.749 Play, `final_verify.rbxlx`, graphics level
  21; `evidence/tests/KIT11/highlight_count.jpg`). The limit of 31 that the Roblox documentation gives and 1.1.0 pass
  1 quoted was **not** found here: of 40 Models with one enabled `Highlight` each, 1, 16, 31, 32 and 40 enabled gave
  1, 16, 31, 32 and 40 drawn. A grid of 600 gave 64 of 64, 128 of 128, and 254 drawn for 255, 256, 400 and 600
  enabled: the first 254 of ours draw, the rest do not, with no error (one more `Highlight` was in the client's
  datamodel outside the grid, so the cap seen is 255 in all). A disabled `Highlight` does not use a slot (9 disabled
  + 31 enabled: 31 drawn). Which ones are dropped on a real device, and whether a phone has the same cap, is not
  measured: keep the documented 31 as the budget for a game that ships to phones, and read 255 as what Studio on a PC
  drew.
- **Graphics level** (same session; the level was set with `settings().Rendering.QualityLevel` from a client
  script sent through the Studio tool; the picture changed at levels 14, 10 and 4, so the level was applied): fill and outline were drawn at every level tried, 21, 14, 10, 7, 5, 4, 3, 2 and
  1, in both depth modes, the outline 2 pixels wide each time. "Not drawn at the lowest graphics levels" was not
  seen in Studio on this PC. A device was not tested.
- **`DepthMode` behind an opaque wall** (`highlight_outline_depth_particles.jpg`, middle row). `Occluded`: a box
  fully behind the wall draws nothing, a half-hidden box draws fill and outline only on the part above the wall.
  `AlwaysOnTop`: the whole box is drawn through the wall, fill and outline, and it was still drawn through everything
  from 185 studs away in another scene of the same film.
- **Sprites and beams inside the highlighted Model** (same sheet, lower row). A `ParticleEmitter` or a `Beam` under
  the Model gets no fill and no outline: a sprite beside the box and a beam outside its silhouette read the same
  with and without the `Highlight` (sprite 19,179,191; beam 220,204,18). A carrier part with `Transparency` 1 draws
  no fill either. But where a sprite or a beam is in front of the highlighted part on screen, the fill is drawn
  **over** it, in both depth modes (cyan sprite 17,163,176 became 183,72,76 under a red fill of 0.3; the yellow beam
  220,204,19 became 243,83,26). An effect that sits on a highlighted character is tinted by that character's fill.

When you do use one (character or prop):

1. Count them per client at the worst case (every awakened player on screen) and keep the sum under the documented
   31 (measured above: Studio on a PC drew 254; no device was measured); say the number in the handoff.
   `examples/DemoAura.md` does: 1 per wearer, and the aura works without it.
2. Build the fallback first: the effect must read with the `Highlight` removed. Film one pass with it disabled.
3. Never scale the adornee to nothing under it: cut at a size where fill still beats outline, or fade
   `OutlineTransparency` together with the size.
4. `DepthMode = Occluded` unless seeing it through walls is the gameplay: `AlwaysOnTop` shows the whole adornee
   through every wall at any distance (measured above).
5. Keep `FillTransparency` at 1 (outline only) on anything an effect plays in front of, or accept that the fill
   tints the effect's sprites and beams there (measured above).
6. Report "not verified on a device" until someone has filmed it on a phone: the count and the graphics levels above
   are Studio on one PC.

A good use, from the sixth demo (build 8): **a hit target made readable inside a white-hot frame.** Because a
`Highlight`'s fill and outline are drawn over the sprites in front of the character, one `Highlight` per confirmed
target (a dark slate figure with a pale outline for 0.085 s, then the effect's gold, fading by +0.56 s) told hit from
miss on the finisher's frame, where per-target sprites had been swallowed by the heart
(`evidence/demos/DEMO-ULTIMATE/d6c14_react.jpg` -> `evidence/demos/DEMO-ULTIMATE/d6d13_f4_react.jpg`). One per hit
character per client, destroyed with the cast (0 left after a reset in the middle of it).

Instead of rods for a flat, inked bolt there is now a stepped bolt strip with the outline in the texture (`ink_bolt_*`,
1.1.0 pass 2c): `categories/lightning.md`, "Flat, inked bolt".