# Mesh technique tests: what each cell of the seven sheets shows

Seven static test boards were built in Studio (Edit mode, default Baseplate lighting) to find out which ways of putting a texture or a glow on a MeshPart work. The sheets are cited across the package as proof of the mesh rules. This file is their legend. Sheets 1 and 2 (camera looking toward -Z, meshes tilted toward it): cells are read **left to right (columns 1 to 4), rows from the bottom up (row 1 = nearest the ground)**. Sheets 3 to 7 (meshes lying flat on a dark floor, camera above and in front): **back row = the upper row in the picture, front row = the lower one, left to right**.

**Correction, 2026-12-04.** Sheets 1 and 2 were first read as "a Decal follows the mesh UVs". That reading was wrong. Sheets 4 and 5 were built to test it and show that a Decal is a flat projection through one bounding-box face, clipped by the mesh, and that only a SurfaceAppearance follows the mesh UVs. The verdicts in the tables below are the corrected ones; cells whose first reading changed are marked "(re-read)".

Textures used (all from this skill's own library, see `assets/asset_ids.json`): `STRIP` = a streaked horizontal strip with alpha (117683772124460), `CIRCLE` = a magic circle line drawing with alpha (116744575962210), `GLOW` = a soft radial glow (124891783779363). All meshes are kit meshes (`VFXSkill.Meshes`), tilted about 70 degrees toward the camera.

Nothing here moves: these sheets prove how a surface renders, not how an effect reads in motion. Motion of mesh elements (scale, spin, drift, gravity, decal scroll, fade) is covered by `KitSelfTest` and the sheets in `evidence/tests/KIT-SELFTEST/`.

## Sheet 1: `evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| 1 | 1 | `ring_flat` | part invisible (`Transparency = 1`), `Decal` STRIP on Top, Color3 light blue | (re-read) blue streaks with soft alpha edges on the ring. The picture is projected flat through the Top face and clipped by the ring: the streaks are straight, they do not run around it (sheet 4 shows this head-on) | works as a flat projection: the technique for flat drawings, not for a strip around a ring |
| 1 | 2 | `ring_flat` | part invisible, `Texture` object, 2 studs per tile | repeated patches around the ring; tiling ignores the mesh UV layout | works, but tiles by studs, not by UV: use only for tiling noise |
| 1 | 3 | `ring_flat` | as col 2 with `OffsetStudsU = 1` | the same patches shifted | offset works (a way to scroll a `Texture`), same tiling limit |
| 1 | 4 | `ring_flat` | `Material = Neon`, part Color light blue, `MeshPart.TextureID` = STRIP | a pale solid ring; the texture's alpha does not cut the shape and the streaks are barely visible | **fails as a texture carrier** |
| 2 | 1 | `disc_planar` | part invisible, `Decal` CIRCLE | clean line drawing with full alpha | **works** |
| 2 | 2 | `disc_planar` | visible part (Color orange), `SurfaceAppearance` with `ColorMap` = CIRCLE, `AlphaMode = Transparency` | the line drawing with alpha, pale; the part's orange Color does not tint it | works for alpha; tint must come from `SurfaceAppearance.Color` (see sheet 2), not from the part |
| 2 | 3 | `crescent_flat` | part invisible, `Decal` STRIP, Color3 pink | (re-read) a streaked pink and violet crescent with soft tips: the strip is projected flat and cut out by the crescent outline, so the streaks do not follow the arc | a tinted crescent cut-out; for a strip that runs along the arc use a SurfaceAppearance (sheet 6) |
| 2 | 4 | `sphere` | `Material = ForceField`, Color blue, `TextureID` = STRIP | only a thin rim around the silhouette; the body is empty | ForceField = rim only |
| 3 | 1 | `cone_swirl` | part invisible, `Decal` STRIP green (face left at default) | faint green streaks on part of the cone | one decal face reaches only the triangles that look toward it; a curved mesh needs all faces (box projection) or a SurfaceAppearance |
| 3 | 2 | `tube` | as col 1, yellow | faint streaks on the tube wall | same |
| 3 | 3 | `dome` | `Material = ForceField`, Color orange-red, `TextureID` = GLOW | a bright rim along the dome's outline, almost nothing inside | ForceField = rim only (usable when a rim is the intended look) |
| 3 | 4 | `spiral_ribbon` | part invisible, `Decal` STRIP lilac | streaked ribbon segments, readable | (re-read) only the segments facing the decal's face show; usable as an accent, not as a continuous ribbon |
| 1 | far right | katana prop | as imported | the prop, for scale | not a technique test |

## Sheet 2: `evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| 1 | 1 | `ring_flat` | invisible part, `Decal` STRIP blue, no emissive properties | plain alpha blue, dull | baseline |
| 1 | 2 | `ring_flat` | same + `EmissiveMaskContent` = STRIP, `EmissiveStrength = 5`, `EmissiveTint` blue | clearly brighter, cyan highlights | **glow works with a mask** |
| 1 | 3 | `ring_flat` | same, `EmissiveStrength = 20` | brightest, near white-cyan cores | strength scales the glow |
| 1 | 4 | `ring_flat` | `EmissiveStrength = 20` and tint but **no mask** | identical to the baseline | **no mask = no glow** |
| 2 | 1 | `ring_flat` | `Decal` STRIP with `UVOffset = (0.25, 0)` | the pattern is shifted | (re-read) `UVOffset` slides the flat projection sideways (this is what `Scroll` animates); it does not move the pattern around the ring |
| 2 | 2 | `ring_flat` | `UVScale = (3, 1)` | first read as three repeats around the ring | (re-read) withdrawn: `UVScale` is the size of one tile, so (3, 1) makes the picture three times larger along U and (1/3, 1) gives three repeats (sheets 3 and 4; confirmed again in the explosion demo) |
| 2 | 3 | `ring_flat` | `UVScale = (1, 0.5)`, `UVOffset = (0, 0.25)` | first read as a cropped, stretched band | (re-read) by the tile-size rule this is two repeats along V, shifted by a quarter; the cell is too small to tell the two readings apart, so it proves nothing on its own |
| 2 | 4 | `disc_planar` | two Decals: CIRCLE gold with an emissive mask (strength 8) at `ZIndex 2`, GLOW tinted near-black violet at `ZIndex 1` | glowing gold lines on a dark disc; reads against the bright sky | **the dark partner under a bright layer works on one mesh** |
| 3 | 1 | `disc_planar` | visible part, `SurfaceAppearance` ColorMap CIRCLE, `AlphaMode = Transparency`, `SurfaceAppearance.Color` pink (emissive properties were set inside a `pcall`, result not recorded) | pink line drawing with alpha | tint through `SurfaceAppearance.Color` works; the glow question was settled later on sheet 6 (it works) |
| 3 | 2 | `crescent_flat` | `Material = Neon`, Color (190, 90, 255) violet | a solid hot-pink crescent | **Neon shifts the hue** (violet became pink) and gives a flat fill |
| 3 | 3 | `crescent_wedge` | Neon, white, `Transparency = 0.5` | a solid white crescent, no visible transparency falloff | Neon white is usable as a white-hot core only |
| 3 | 4 | `sphere` | Neon, blue (40, 120, 255), `Transparency = 0.6` | a flat light-blue disc with no shading or depth | a Neon sphere reads as a flat circle, not as a ball |

## Sheet 3: `evidence/tests/mesh_tech_03_decal_face_dome_tube.jpg`

Question: which part of a curved mesh does a one-face Decal cover, and what does `UVScale` do. Textures: `caustic_strip` (amber tint) on the domes and tubes, `lightning_strip` (blue tint) on the rings. All parts invisible (`Kit.mesh` default), Decals made with `Kit.decal`.

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| back | 1 | `dome` | Decal on Top only | the caustic web on the upper cap; the lower flanks are bare | **one face = only the triangles facing it** |
| back | 2 | `dome` | the same Decal on all six faces | the whole dome is covered | all faces = a box projection that covers a curved mesh |
| back | 3 | `tube` (2 x 5 x 2, standing) | Decal on Top only | nothing visible | a standing tube has no triangles facing Top |
| back | 4 | `tube` | Decal on all six faces | the web on the tube wall (the tube leaves the frame at the top right) | all faces works on a tube |
| front | 1 | `ring_flat` | `lightning_strip` Decal, `UVScale = (3, 1)` | two short blue arcs, left and right, where the horizontal bolt crosses the ring | the bolt is a straight line through the bounding square: **planar projection**, not around the ring |
| front | 2 | `ring_flat` | `UVScale = (1/3, 1)` | the same two crossings | the three `UVScale` values cannot be told apart on this board; sheet 4 shows the difference |
| front | 3 | `ring_flat` | no `UVScale` | the same two crossings | baseline |

## Sheet 4: `evidence/tests/mesh_tech_04_decal_is_planar.jpg`

Question: does a Decal use the mesh UVs. All textures white, Decal on Top unless stated.

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| back | 1 | `disc` (polar UVs) | `magic_circle_arcane` Decal | a clean, undistorted magic circle | identical to col 2 although the UV layouts differ: **the Decal ignores the UVs** |
| back | 2 | `disc_planar` (planar UVs) | the same Decal | the same clean circle | |
| back | 3 | `ring_flat` | `shockwave_ring` Decal (a square drawing of a ring) | a clean ring line | a square ring drawing works on a ring or disc mesh: the mesh is only a mask |
| back | 4 | `ring_band` (raised 2 studs) | `energy_strip` Decal on all six faces | a thin streaked sliver along the near side of the band | box projection on a band: visible, stretched, not a strip running around it |
| front | 1 | `ring_flat` | `energy_strip` Decal | straight, parallel streaks crossing the ring | **a strip does not wrap around a ring** |
| front | 2 | `ring_flat` | same, `UVScale = (3, 1)` | the same streaks, three times longer | `UVScale` 3 = larger |
| front | 3 | `ring_flat` | same, `UVScale = (1/3, 1)` | finer, repeated streaks | `UVScale` 1/3 = three repeats |
| front | 4 | `ring_flat` | `speedline_strip` Decal | short straight dashes on the left and right of the ring | same planar behaviour with another strip |

## Sheet 5: `evidence/tests/mesh_tech_05_surface_vs_decal.jpg`

Question: does a SurfaceAppearance use the mesh UVs where a Decal does not. Back row = SurfaceAppearance (part visible, SmoothPlastic, white, `ColorMap`, `AlphaMode = Transparency`); front row = Decal with the same texture on the same mesh.

| Row | Col | Mesh | Texture | What it rendered | Verdict |
|---|---|---|---|---|---|
| back | 1 | `disc` (polar UVs) | `magic_circle_arcane` | the drawing wrapped into a distorted swirl | **the SurfaceAppearance follows the polar UVs** |
| back | 2 | `disc_planar` | `magic_circle_arcane` | the clean circle (thinner lines than the Decal below it) | planar UVs give the drawing as drawn |
| back | 3 | `ring_flat` | `speedline_strip` | nothing visible | this texture does not draw as a ColorMap; cause not established |
| back | 4 | `ring_flat` | `energy_strip` | a thin bright line running all the way around the ring | **the strip runs around the ring** |
| front | 1 | `disc` | `magic_circle_arcane` Decal | the clean circle | Decal: same as on `disc_planar` |
| front | 2 | `disc_planar` | `magic_circle_arcane` Decal | the clean circle | |
| front | 3 | `ring_flat` | `speedline_strip` Decal | straight dashes on two sides | planar |
| front | 4 | `ring_flat` | `energy_strip` Decal | straight streaks crossing the ring | planar |

## Sheet 6: `evidence/tests/mesh_tech_06_surface_variants.jpg`

Question: how a SurfaceAppearance takes tint, fade and glow, and how it sits on other meshes. A property probe run with this board found `Color`, `EmissiveStrength`, `EmissiveTint` and `EmissiveMaskContent` on SurfaceAppearance.

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| back | 1 | `ring_flat` | `energy_strip`, no tint | a thin white line around the ring | baseline |
| back | 2 | `ring_flat` | `SurfaceAppearance.Color` = orange (255, 120, 30) | the same line in orange | **tint works** |
| back | 3 | `ring_flat` | part `Transparency = 0.6` | a soft, faint ring | **the part's transparency fades the surface** |
| back | 4 | `ring_flat` | orange tint + `EmissiveMaskContent` = the strip, `EmissiveStrength = 8`, `EmissiveTint` orange | a clearly brighter yellow-orange ring | **glow works** |
| front | 1 | `crescent_flat` | `trail_tapered_toon` | a clean white crescent, thick in the middle and tapering to both tips | **a strip along U gives the cut shape: the slash surface** |
| front | 2 | `crescent_flat` | `speedline_strip` | nothing visible | same texture, same failure as sheet 5 |
| front | 3 | `dome` | `caustic_strip`, tint gold (255, 190, 60) | gold veins over the whole dome | **a strip covers a dome through its UVs** |
| front | 4 | `tube` (default proportions, lying as built) | `energy_strip` | a ragged white patch on part of the wall | maps, but this strip's content sits in a narrow band of V: check the mapping with your texture before using a tube |

## Sheet 7: `evidence/tests/mesh_tech_07a_overview.jpg`, `mesh_tech_07b_back_row.jpg`, `mesh_tech_07c_mid_row.jpg`, `mesh_tech_07d_front_row.jpg`, `mesh_tech_07e_rough_grazing.jpg`

Question: does a SurfaceAppearance follow the UVs on the kit meshes not yet filmed with one, and what does a roughness map change. Edit-mode stills on a dark floor under the default sky, 2026-12-04. Five images: `07a` is the overview of all three rows, `07b` the back row, `07c` the middle row, `07d` the front row, `07e` the front row at a grazing angle. Three rows of cells (back, middle, front). All surfaces are made with `Kit.surface` at `Emissive = 4`, except the front row, which is at 0. The board script is not shipped: it is 60 lines of `Kit.mesh` + `Kit.surface` / `Kit.decal` calls as listed in this table.

| Row | Col | Mesh | Setup | What it rendered | Verdict |
|---|---|---|---|---|---|
| back | 1 | `sphere` | `caustic_strip` surface | the strip wraps the ball as a net | UVs followed |
| back | 2 | `cone_swirl` | `energy_strip` surface | one thin band | UVs followed; that strip is a thin line of light, so for a wide body pick a texture that fills the strip height |
| back | 3 | `spiral_ribbon` | `energy_strip` surface | one thin line | same |
| back | 4 | `ring_band` | `energy_strip` surface | one thin band | same |
| middle | 1 | `crescent_wide` | `trail_tapered_toon` surface | a clean tapered blade | **works** |
| middle | 2 | `crescent_wedge` | `trail_tapered_toon` surface | a clean tapered blade | **works** |
| middle | 3 | `tube` | `plasma_strip` surface | the tube breaks into torn patches; the mesh's own surface disappears where the texture is transparent | follows the UVs; the look is torn, not a clean wall |
| middle | 4 | `spike` | `caustic_strip` as a surface | only thin streaks | the `spike` UVs are poor: a surface does not suit it |
| middle | 5 | `spike` | `caustic_strip` as a `Kit.decal`, `Faces = "All"` | a full crystal body | **use this on `spike`** |
| middle | 6 | `shard_a` | `caustic_strip` as a `Kit.decal`, `Faces = "All"` | a full crystal body | same on the rock / shard meshes |
| front | 1 | `crescent_flat` | `trail_tapered_toon` surface, dark ink `#18101c`, **no roughness map** (`Roughness = false`), `Emissive = 0` | pale grey from grazing angles, nearly invisible against the bright floor (`07e`) | glossy: it mirrors the sky |
| front | 2 | `crescent_flat` | the same with the white roughness map (the kit default) | dark and readable (`07d`, `07e`) | **roughness map fixes it** |
| front | 3 | `crescent_flat` | violet `#8030ff` without a roughness map | the fact sheet records no separate verdict for the violet pair | - |
| front | 4 | `crescent_flat` | violet `#8030ff` with the white roughness map | same | - |

## Patch 6 (2026-12-05): `quad`, `wave_blade`, `arch_ribbon`, `crescent_shell`

Four meshes were added to the kit (18 -> 22 templates; mesh kit model 98866106869268). This section is the legend of
their evidence in `evidence/tests/MESH6/`. The filmed code is in `references/mesh-vfx.md` section 4 ("The four meshes
of patch 6"). Shapes and UV flow as Blender renders: `assets/meshes/_sheets/meshes_03.jpg` (3/4 and top) and
`meshes_views_01.jpg` (3/4, top, side, front; the quad's side and front tiles are empty because a flat plane seen
edge-on draws nothing).

**Install test** (scratch place holding an 18-template install, runtime revision 126): first `VFXInstall.all()` ->
"runtime updated: VFXAssets, VFXInstall, DemoAura, DemoSlash / meshes: 22 templates; katana: present", with the four
new templates still `DoubleSided = false` (the old installer in the place ran); second `all()` -> "runtime: no change /
meshes: present (DoubleSided corrected on 4); katana: present"; `verify()` -> "VFXKit: ok; VFXAssets: ok; VFXAnim: ok;
VFXPreview: ok; meshes: all present; katana: present"; third `all()` -> "runtime: no change / meshes: present; katana:
present". The 18 older templates in the new model have the same size, position and MeshId as before (0 mismatches).
`KitSelfTest.run()` on the client in a fresh Play session: "VFXKit 1.0.0 self test: 83 checks, 0 failed".

**Film** (batch `m6b`, key `MESH6`): four test effects built in Edit mode under `VFXSkill.Effects` (`MESH6-WAVE`,
`MESH6-ARCH`, `MESH6-SHELL`, `MESH6-QUAD`), spawned at the origin facing -Z with `Kit.spawn`, one `VFXCapture.film`
call with twelve passes at 1x (per effect `view = "wide"` three quarters, `"side"`, `"top"`, each with its own `dist`),
baseplate as the only background. Clock read on 528 of 528 frames; largest real gap between frames 0.069 s. An earlier
batch (`m6a`) had the camera at 27-31 studs and the effects too small to judge; it was deleted. The `_peak` sheets of
both batches were deleted too: the peak picker chose the camera move to the next pass.

| Sheet | Camera | What it shows |
|---|---|---|
| `m6b_wave_34.jpg` | 3/4, 20 studs | `wave_blade` + `holy_ray_strip` (cyan) with a smaller `trail_flame` blade inside: a stub at +0.02 s, the full fin by about +0.45 s, the tail fixed, visibly fading at +0.68 s |
| `m6b_wave_side.jpg` | side, 21 | a fin profile: low tail, crest near the front; the white core inside the cyan body |
| `m6b_wave_top.jpg` | top, 24 | a narrow leaf, about a fifth as wide as long |
| `m6b_arch_34.jpg` | 3/4, 17 | `arch_ribbon` + `flame_strip` (orange): a flat streak at +0.00 s, the full arch by about +0.3 s, flame tongues on the outer edge at the crown |
| `m6b_arch_side.jpg` | side, 16 | a narrow leaning sliver: thin, not a line |
| `m6b_arch_top.jpg` | top, 19 | a narrow lens |
| `m6b_shell_34.jpg` | 3/4, 16 | `crescent_shell` + `trail_tapered_toon` (violet), tilted 18 degrees, `Spin = { 0, 260, 0 }` with `SpinEase = "outCubic"`: a curved band whipping round, faint at +0.35 s |
| `m6b_shell_side.jpg` | side, 15 | the same band with visible curvature and depth; the cut plane was tilted, so this is not the exact edge-on view |
| `m6b_shell_top.jpg` | top, 18 | a crescent turning about a quarter turn counter-clockwise |
| `m6b_zoom_shell_top.jpg` | top | three enlarged frames of the top pass: the fat bright end of the strip leads, the thin end trails |
| `m6b_quad_34.jpg` | 3/4, 26 | `quad` (18 x 4.4 studs) + two decals: a yellow lane with streaks along its length and hard straight ends; a second `quad` with `ground_crack_decal` appears at the far end at +0.17 s and grows |
| `m6b_quad_side.jpg` | side, 26 | both are a line on the floor |
| `m6b_quad_top.jpg` | top, 30 | the lane as a rectangle, the crack mark beyond its far end |

**Edit stills**

| Still | What it shows |
|---|---|
| `m6_still_wave_blade_single_sided.jpg` | four `wave_blade` with `DoubleSided = false`, left to right `holy_ray_strip`, `trail_flame`, `trail_streaked`, part of `flame_strip`: the floor shows through the transparent parts of each strip |
| `m6_still_wave_blade_double_sided.jpg` | the same four, same relative camera, `DoubleSided = true`: the inside of the far flank shows through the gaps and the blades read fuller. This is why the closed `wave_blade` is in `VFXInstall.OPEN` |
| `m6_still_quad_decal_orientation.jpg` | `trail_tapered_toon` as a decal on three quads over a dark board, camera behind the pivot: left = quad at identity (fat head, U = 0, at the pivot's -X); middle = quad long in Z, strip squeezed across the short side; right = quad long in X and turned +90 degrees about Y (fat head near the camera) |

Strips on `wave_blade` and `arch_ribbon`, seen in Edit stills (cyan or orange, `Emissive` 3-4; only the two blade
stills above were kept as files, the others were looked at and not saved): on the blade `holy_ray_strip` = solid body with slits near the base, `trail_flame` = solid upper part with a
soft lower hem, `trail_streaked` = mostly solid with holes, `plasma_strip` = sparse patches, `caustic_strip` = thin
lines only, `trail_soft` = a thin crest line only, `flame_strip` = flames on one flank only, `trail_tapered_toon` = one
flank white and one grey; on the arch `flame_strip`, `trail_flame`, `holy_ray_strip` and `trail_tapered_toon` give a
solid rib and `plasma_strip` is sparse.

Not verified in patch 6: the exact edge-on view of `crescent_shell` in Studio; `wave_blade` from straight ahead or
behind; transparency sorting of the two blade flanks in slow motion (no fault on the 1x sheets or the stills); whether
the lane's decal `Scroll` and its dark partner are visible (the sheets do not resolve them); cost on a phone; any of
the four inside a full effect with particles.

Rules added by this patch:

- `wave_blade` wraps V around its cross-section, so each flank gets half of the strip height: use strips that fill
  their height and are the same in both V halves, and check a new strip on a still first.
- A `quad` is a decal carrier. A strip on it needs the quad long in X and turned about Y; the side view is a line.
- With `trail_tapered_toon` on a crescent, a positive Y `Spin` leads with the fat head (U = 0 tip).
- After an update that adds templates, run `VFXInstall.all()` twice.

## Rules these sheets support

1. There are two tools. A **Decal** (`Kit.decal`) is a flat projection through one bounding-box face, clipped by the mesh; it ignores the mesh UVs. A **SurfaceAppearance** (`Kit.surface`) follows the mesh UVs.
2. Flat drawings (rings, sigils, magic circles) go on `disc_planar` as Decals; the mesh is a mask. A drawing on the polar `disc` as a SurfaceAppearance comes out distorted.
3. A strip that must run around a ring, along a crescent or over a dome or tube needs a SurfaceAppearance. As a Decal it shows as straight stripes.
4. A one-face Decal reaches only the triangles facing that face. Curved meshes need all six faces (`Faces = "All"`, a box projection) or a SurfaceAppearance.
5. `UVScale` is the size of one tile (3 = larger, 1/3 = three repeats). `UVOffset` slides the flat projection.
6. A Decal **glows only with an emissive mask** (`EmissiveMaskContent`) and `EmissiveStrength` about 5 to 20; strength without a mask does nothing. A SurfaceAppearance glows the same way.
7. A **dark partner** on a decal mesh is a second Decal at a lower `ZIndex` without emission.
8. A SurfaceAppearance takes its tint from `SurfaceAppearance.Color`, not from the part, and fades with the part's `Transparency`. Its maps can be written only in Edit mode, and it has no UV offset: move the mesh to move the pattern.
9. **Neon** is not a texture carrier and does not keep a hue; **ForceField** gives a rim only; `MeshPart.TextureID` does not cut the shape by alpha; `Texture` objects tile by studs.
10. Not every strip draws as a ColorMap (`speedline_strip` did not; cause unknown, not investigated): put a new texture on a board before building on it.
11. A SurfaceAppearance follows the UVs on every kit mesh tried in sheet 7: `sphere`, `cone_swirl`, `ring_band`, `spiral_ribbon`, `crescent_wide`, `crescent_wedge`, `tube`. `energy_strip` is a thin line of light, so on a wide body (`cone_swirl`, `ring_band`, `spiral_ribbon`) it draws one thin band: pick a texture that fills the strip height. `plasma_strip` on a `tube` tears it into patches.
12. `spike` has poor UVs: a surface draws only thin streaks. Use `Kit.decal` with `Faces = "All"` on `spike` and on the rock / shard meshes for a full crystal body.
13. Without a roughness map a SurfaceAppearance is glossy and mirrors the sky; dark ink reads as pale grey from grazing angles and nearly vanishes against a bright floor. `Kit.surface` now sets a white roughness map by default (`Roughness` key; `false` for none).

## Rebuilding the boards

The boards were removed from the place after capture (sheet 7's script is not shipped; see its legend). To rebuild one in Edit mode: `Kit.mesh(folder, "<mesh>", { Scale = 5, CFrame = ... })` for each cell, then `Kit.decal` or a SurfaceAppearance as the table says, and set the Decals' `Transparency` to 0 (the kit hides layers until an effect plays). Sheets 3 to 6 used a dark SmoothPlastic floor part under the meshes. Take the screenshot in Edit mode after `ContentProvider:PreloadAsync` on the board's descendants. Sheets 1 and 2 were built by hand from `VFXSkill.Meshes` clones (size from the `UnitSize` attribute, place with `PivotTo`).
