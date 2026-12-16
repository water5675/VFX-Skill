# texgen: procedural VFX textures

Pure Python (numpy, scipy, opencv, Pillow). Every texture is generated from code and the same seed always gives the same output. No reference image is read, copied or traced.

## Run

From `skill\scripts\texgen` (always write .py files; do not use `python -c` in PowerShell):

```
python build_library.py                      # all 99 textures (81 + 12 length-wise strip twins + 6 inked set) + manifest + contact sheets (~1 min, 15 jobs)
python build_library.py --only flame_8x8,orb_core   # rebuild some; the manifest is merged
python build_library.py --jobs 4 --no-sheets --out D:\tmp\tex
python preview.py ..\..\assets\textures\smoke_puff_8x8.png --grid 8x8   # frame-by-frame review strip
python preview.py ..\..\assets\textures\energy_strip.png --tile 3       # strip tiled 3x to check the seam
```

Output goes to `skill\assets\textures\`:
- `<name>.png`
- `manifest.json`, which lists for each texture its recipe, params, seed, size, grid, loop, use, Roblox settings, default tint and checks
- `_sheets\sheet_NN.jpg`, which shows each texture on black, on mid-grey, tinted additive over a dark scene, and tinted alpha over sky

From code:

```python
from vfxtex.recipes import load_all, generate
load_all()
img = generate("slash_arc", seed=3)   # float RGBA HxWx4, straight alpha
```

## Conventions
- **Format:** RGBA PNG with straight alpha, "white + alpha". Colour comes from the emitter's Color or tint.
  - The luminance channel holds shading only: a hot core, a dark smoke underside.
  - RGB under transparent pixels is bled outward with a push-pull pyramid, never left black, so mips and filtering do not leave dark halos. The `dark_fringe_fraction` check is 0 for every texture.
- **Sizes:**
  - flipbooks 1024 (4x4, 8x8 or 2x2)
  - singles 512 or 1024
  - strips 1024x256 (flow along X: mesh surfaces) and their `_v` twins 256x1024 (flow along Y: Beams and Trails)
- **Rendering:** every texture renders at 2x and is downsampled with premultiplied alpha (`resolve`).
- **Flipbooks:**
  - Frames run left to right, then top to bottom, matching Roblox `Flipbook*`.
  - Each cell keeps a 4 % fully transparent margin: the margin window is 0 at 4 % and ramps to 1 by 6.5 %.
  - One-shot flipbooks use t = i/(n-1): frame 0 is already readable and the last frame is nearly gone.
  - Looping flipbooks use t = i/n with noise that is periodic in time, so frame n equals frame 0.
- **Strips:** tile seamlessly along their scroll axis, using periodic noise lattices. The ends of `trail_tapered_toon` are intentionally not tileable (it uses `Stretch`).
  - Roblox draws a texture's X axis **across** the width of a Beam or Trail and its Y axis along the length (measured: `evidence/tests/AXIS/axis_particle_beam_trail_top.jpg`). A recipe draws its strip wide, flowing along X; every name in `STRIPS_V` (`build_library.py`) is also written transposed as `<name>_v` (same recipe and seed, `strip_axis` "v").
  - Use `<name>_v` on Beams and Trails and `<name>` on mesh surfaces (`Kit.surface`), where U runs along the mesh.
  - A new strip for Beams or Trails: write the recipe wide as usual and add its name to `STRIPS_V`.
- **Coordinates:** `Canvas` works in normalised units, with y in [-1, 1] and +1 at the top. One pixel = `cv.px`.

## Adding a recipe
1. Pick or add a module in `vfxtex/recipes/`. If you add one, list it in `MODULES` in `recipes/__init__.py`.
2. Write a function `name(seed=0, size=..., ss=2, **params)` that returns float RGBA.
   - Singles: build on `Canvas(size*ss)` and end with `finish(lum, alpha, size, size)`.
   - Flipbooks: write `frame(t, rng)` that returns `rgba(lum, a)`, and return `build_sheet(frame, grid, size, ss, seed, loop=...)`. The `rng` is re-seeded identically every frame, so random structure (ray angles, blob positions) persists while `t` animates.
3. Decorate the function with `@recipe(kind, grid=, axis=, loop=, use=, roblox=pe(...)/beam(...), tint=)`.
4. Add a `(texture_name, recipe, params, seed)` row to `LIBRARY` in `build_library.py`.
5. Build with `--only`, then:
   - read the sheet
   - run `preview.py`
   - check the manifest's checks: margins and borders 0, `wrap_ratio` at most about 1.2, and a life curve that starts readable and ends near 0

Useful building blocks in `vfxtex/core.py`:
- periodic `fbm2`/`fbm3` (ridged and billow variants), `worley`, `warp2`, `noise1`
- SDFs plus `cover` for antialiased shapes
- `Canvas.stroke`, for tapered polylines with per-point width and value
- `erode` / `erode_soft`, for noise dissolves
- `smoke.self_shadow`, for lit volumes

## Checks (`vfxtex/checks.py`, stored in the manifest)

| Check | Meaning |
|---|---|
| `cell_margin_max_alpha` | Largest alpha inside the 4 % margin of any cell. Must be 0. |
| `energy_cut_by_margin` | Fraction of a frame's alpha removed by the margin window. Should be under 0.03. |
| `life_curve` | Normalised alpha per frame, used to check one-shot fade-in and fade-out. |
| `continuity_spike` | Largest frame-to-frame change relative to the median. |
| `loop_ratio` | Last-to-first frame difference relative to the median step. At most 1 means a seamless loop. |
| `wrap_ratio` | Seam difference relative to the 95th percentile of neighbouring-column differences. At most 1 means seamless. |
| `border_max_alpha` / `edge_max_alpha` | Singles and strips must reach 0 alpha at the edges, except on the strip's tiling axis. |
| `dark_fringe_fraction` | Share of semi-transparent pixels whose RGB is dark. Must be 0. |

## Which texture for which role

| Role | Textures |
|---|---|
| Melee swing | `slash_arc` (single, scale/rotate), `slash_sweep_4x4` (realistic), `slash_toon_4x4` (cel), plus `speedline_4x4` / `needle` for thrusts |
| Hit / impact | `impact_burst_4x4` + `hard_glow` core + `spike_ring_4x4` (toon) + `glint_4x4` / `star_flare_*` sparkles + `sparks_sheet_4x4` |
| Shockwaves | `ring_expand_4x4` (one-shot), `shockwave_ring` / `ring_double` (static, grow with Size), `ground_crack_decal` (flat, ground) |
| Smoke and dust | `smoke_puff_8x8` (lit, LightInfluence), `toon_smoke_4x4`, `cloud_soft`, `dust_specks`, `void_smoke_8x8` (darkening, LightEmission 0) |
| Fire | `flame_8x8` / `flame_toon_4x4` (loop), `flame_strip_v` (wall Beam), `trail_flame_v`, `ember_dots` |
| Energy and beams | `energy_strip_v`, `plasma_strip_v`, `caustic_strip_v`, `holy_ray_strip_v`, `lightning_strip_v` (Beams; the names without `_v` are for mesh surfaces); `lightning_4x4`, `arc_ring_4x4` |
| Debris | `shards_4x4`, `rock_chunks_2x2` (LightInfluence 0.5-1), `sparks_sheet_4x4` |
| Magic | `magic_circle_arcane/tech/sun` (ground or cast circles), `rune_glyphs_4x4`, `vortex_swirl`, `portal_disc`, `orb_core` + `orb_shell_8x8` |
| Elements | ice (`ice_shard`, `ice_crystal_burst_4x4`, `frost_ring`); water (`water_splash_4x4`, `droplet`, `bubble`); wind (`wind_wisp_4x4`, `leaf_petal`); holy (`holy_ray_strip`, `feather`, `heal_plus_glint`); dark (`dark_tendril_4x4`, `void_smoke_8x8`) |
| Trails | `trail_soft_v`, `trail_streaked_v`, `trail_flame_v`, `ice_trail_strip_v`, `speedline_strip_v` (Trail, Wrap); `trail_tapered_toon_v` (Stretch; round head at the image top = the head of the Trail) |

The suggested ParticleEmitter, Beam and Trail settings for each texture are in `manifest.json` under `roblox`.

## Storm set (`build_storm_set.py`, 1.1.0 pass 2b)

Seven textures the sixth demo added to the catalogue: `bolt_a` to `bolt_d` (256 x 1024 drawn strike strokes with a
white core and a baked gold falloff, for Beams), `lichtenberg_a`, `lichtenberg_b` (floor discharge figures) and
`court_ring` (a toothed zone ring with its outer line at 0.90 of the half-width).

```
python build_storm_set.py                 # all seven into ..\..\assets\textures\ + _sheets\sheet_storm_set.jpg
python build_storm_set.py bolt_a          # one
python build_storm_set.py --out D:\tmp\tex
```

They are the demo builder's own makers (numpy and Pillow, fixed seeds), kept as written so the files stay
byte-identical to the uploaded ones. They are not `@recipe` functions: `build_library.py` does not rebuild them,
`manifest.json` does not list them, and the bolt strips break the "white + alpha" convention on purpose
(their gold is baked so the layer keeps its colour when alpha-blended on a pale sky). Ids are in
`assets/asset_ids.json`; uses and measured drawn fractions in `references/texture-design.md` section 5.

## Storm rings (`ring_halo.py`, `hairline_ring.py`, 1.1.0 pass 2c (final))

Two textures the sixth demo added in its rounds 2 and 3: `ring_halo` (512, a soft band of light whose brightest circle
lies at 0.80 of the half-width, no line in it: light under a hard ring line) and `hairline_ring` (1024, a crisp line at
0.90, a fainter one at 0.865 and 48 inward ticks, no glow: a clock line that stays thin at full strength).

```
python ring_halo.py                       # into ..\..\assets\textures\
python hairline_ring.py
python ring_halo.py --out D:\tmp\tex
```

The builder's own makers (numpy and Pillow, no random part), kept as written except for where the file goes; a
rebuild is byte-identical to the uploaded files (checked in pass 2c (final)). Not `@recipe` functions: `build_library.py`
does not rebuild them and `manifest.json` does not list them. Ids in `assets/asset_ids.json` (108 names); uses and
measured fractions in `references/texture-design.md` section 5 ("Storm rings").

## Inked set (`vfxtex/recipes/inked.py`, `build_inked_set.py`, 1.1.0 pass 2c)

Six registered recipes (they are in `manifest.json`, 99 entries, and `build_library.py` rebuilds them): `ink_bolt_a`,
`ink_bolt_b`, `ink_bolt_c` (one recipe `ink_bolt`, parameter `shape`), `ink_bolt_tip`, `ink_seg` (256 x 1024 Beam
strips, image Y along the beam: white fill, near-black outline painted in) and `tick_dial` (1024, a ring of 60 ticks
with a crisp outer line at 0.90 of the half-width). No glyphs. No random part: a rebuild gives the same files.

```
python build_inked_set.py                 # the six (build_library.py --only ... --no-sheets), then
                                          # _sheets\sheet_inked_set.jpg and _sheets\inked_set_measured.json
python build_inked_set.py --no-build      # sheet and measurements only
```

- The strips break the "white + alpha" convention on purpose: luminance 1 in the fill, 0.06 in the outline, alpha 1
  over both. A Beam's `Color` multiplies both, so the outline stays dark under any tint, but only on an
  alpha-blended beam (`LightEmission = 0`).
- The stroke geometry is in constants at the top of `inked.py` (`HF` fill half-width, `OL` outline, `SHAPES` centre
  lines as (u, v) points). The outline is a distance band round the fill polygon, so it is the same thickness on
  runs and jogs when the beam is four times as long as wide.
- `build_library.py` without `--no-sheets` deletes and rewrites every contact sheet in `_sheets`, also
  `sheet_storm_set.jpg` and `sheet_inked_set.jpg`: after a full build run `build_storm_set.py` (it rebuilds its
  sheet) and `build_inked_set.py --no-build`.
- Uses, measured fractions and what a corner between two strips shows: `references/texture-design.md` section 5,
  `categories/lightning.md` ("Flat, inked bolt").
