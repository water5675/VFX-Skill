# meshgen: VFX meshes (and a katana prop) from Blender Python

Every mesh is built from code in `make_meshes.py`, which runs in headless Blender. The same code always gives the same geometry, because there is no unseeded randomness.

## Run

From `skill\scripts\meshgen`:

```
$B = "C:\Program Files\Blender Foundation\Blender 5.2\blender.exe"
& $B -b --factory-startup --python make_meshes.py --                         # build + validate + export all
& $B -b --factory-startup --python make_meshes.py -- --only vfx_disc,katana  # rebuild some; the manifest is merged
& $B -b --factory-startup --python make_meshes.py -- --render D:\tmp\tiles   # also render preview tiles
python sheets.py --tiles D:\tmp\tiles                                         # tiles -> assets\meshes\_sheets\*.jpg
```

Other options are `--out DIR` (default `skill\assets\meshes`) and `--no-export` (validate only).

Output goes to `skill\assets\meshes\`:
- `<name>.fbx`
- `manifest.json`, which lists for each mesh its tris, verts, bounding box (in Blender and Roblox axes), UV convention, shading, use, up axis, validation results and a read-back of the FBX file
- `_sheets\meshes_NN.jpg`: each mesh in a 3/4 view and a top view, with a UV-flow texture (hue = U, brightness = V, chevrons point to +U)
- `_sheets\meshes_views_NN.jpg`: the meshes whose `MESHES` entry has `views4=True`, in four views (3/4, top, side with the camera on +X, front with the camera on +Y looking back). Use it for shapes whose point is their side view. A flat mesh leaves the side and front tiles empty.
- `_sheets\katana_01.jpg`: the katana from the side, along the spine and in 3/4 view, plus a small far-distance render

## Conventions
- **Size:** the main radius or half-length is 1 unit, centred on the origin. Arcs are centred on the circle centre.
  - The spike's base sits at the origin.
  - The dome's rim sits at z = 0.
  - `vfx_wave_blade` is 1 unit long, not 2: its tail sits at the origin and it runs along +Y to y = 1, so it grows forward from the tail when scaled.
  - `vfx_arch_ribbon` stands in the XZ plane with its feet at x = -1 and +1 on z = 0; the origin is on the ground between the feet. Its outer edge sweeps toward +Y.
  - `vfx_crescent_shell` has its outer edge in the XY plane and its inner edge raised to z = 0.30.
  - The four `vfx_crystal_*` meshes follow the spike: base (ground, fractured end, butt) at the origin, 2 units long along +Z.
  - Set `MeshPart.Size` at runtime.
- **Axes:** flat shapes lie in the XY plane (normal +Z). Export uses `-Z forward, Y up` with baked space transform.
  What Studio actually does with the file (verified by import, 2026-12-05; the manifest's "Roblox axes" columns predate this check):
  - Blender +Z becomes Roblox +Y (up); 1 Blender unit = 1 stud
  - the file arrives turned 180 degrees about Y: Blender +Y becomes the part's **+Z**, Blender +X the part's -X
  - every MeshPart's Position is its bounding-box centre relative to the file origin, not the mesh origin

  `VFXInstall.content()` repairs both at install: `PivotOffset = CFrame.new(-Position) * CFrame.Angles(0, math.pi, 0)`.
  After that the pivot is the mesh origin and the authored front (Blender +Y; the way crescent arcs bulge) is the
  pivot's LookVector. Place and rotate templates with `PivotTo`, never with `CFrame`.

  The FBX stores unit scale 100 (metres), and the vertex values are Blender units 1:1.
- **UVs:** U is the direction of flow (around, along, up) and V runs across it (inner to outer, bottom to top).
  - UVs stay in 0..1, except `vfx_cone_swirl`, whose U is sheared to 0..2 for one full spiral turn. Roblox textures wrap, so this works.
  - There are no flipped or overlapping UV faces, and seams sit only where the shape closes.
  - Shards, rocks and the katana use smart-projected UVs.
  - The `vfx_crystal_*` meshes use the crystal strip layout, made for one strip texture on a SurfaceAppearance:
    - U runs base to tip: 0.02 at the lowest point of the base, 1 at the tip. The base cap is a fan from its ring to U = 0 at its centre.
    - V is cut into 6 equal bands. Side facet k owns [k/6, (k+1)/6], inset by 0.004 on both sides; bands count clockwise seen from the tip. A facet's two long edges lie on its band's two borders, up to the tip (tip facets are pinched: `CRYSTAL_TIP_PINCH`).
    - `vfx_crystal_cluster` stacks its 4 sub-crystals along V: sub-crystal j owns [j/4, (j+1)/4] with its 6 bands inside, so the 6-band texture is tiled 4 times along V. Each sub-crystal has its own U from the ground to its own tip.
    - `vfx_crystal_lance`: each barb lies inside one body band (bands 1, 5 and 3) with U from its root to its tip. This overlap is wanted, so the entry carries `uv_shared`.
- **Shading:**
  - Smooth: VFX shapes. Crescent wedge rims and katana facets use sharp edges.
  - Flat: spike, shards, rocks and crystals.
- **Katana colour:** vertex colours, corner domain, sRGB.

## Validation
Each build reports:
- non-manifold, boundary and wire edges
- zero-area faces
- doubled verts
- UV bounds
- flipped UV faces (UV winding vs face winding)
- UV overlap (rasterised)
- normals that are not outward (per-shape rule, or signed volume for closed meshes)
- tris

A cleanup pass fixes what it can before validation: it merges doubles and removes degenerate faces. Any problem is printed as `PROBLEMS:` and listed in the manifest.

A `MESHES` entry with `uv_shared="<why>"` may overlap its own UVs: the overlap is still counted (`uv_overlap_px`) and the reason is written to the manifest, but it is not a problem. Only `vfx_crystal_lance` uses it.

Validation does not see a mesh that cuts through itself. `crystal_body` raises an error when a ledge or tier pushes a corner past its neighbour; for anything else, look at the sheet.

## Add a mesh
1. Write a `build_<name>()` that returns a `Builder`.
   - Use `grid(b, P, us, vs, UV)` for parametric surfaces. Faces wind so that dP/du x dP/dv is the normal, so pick U and V directions that point it outward. If UVs come out flipped, reverse one direction.
   - Collapsed points (tips, poles) are welded automatically and their UVs averaged.
   - Use `hull_builder(points)` for faceted chunks.
   - Use `crystal_body(b, ring, tiers, tip)` for a faceted crystal with the strip layout: exactly planar facets, zigzag shoulders, stepped ledges, an off-centre tip. `crystal_union(parts)` joins closed parts into one shell with no faces left inside and keeps their UVs (`ground=True` also cuts at z = 0 and caps the cut).
2. Add an entry to `MESHES` with name, build, expect (`flat`, `radial`, `outward` or `closed`), shading, uv, use and up; add `views4=True` for side and front tiles. New entries go before `katana`, after the existing VFX meshes, so the older sheets keep their content.
3. Run it with `--only <name> --render <tiles>`, then run `sheets.py`, and look at the sheet.
