# Layer table: <EFFECT KEY>

Write it before building (step 5), keep it in sync with the module, attach it to the handoff. One row per instance that
renders (ParticleEmitter, Beam, Trail, mesh element, Decal, Light). The module's `Name` and `Role` attributes match
this table.

Legend:
- **Role**: primary / secondary / accent / residue / dark support / light / ground.
- **Class for a mesh layer**: name the tool, not just "mesh + decal". A square drawing (ring, sigil, magic circle) =
  `Kit.decal` on `disc_planar`. A strip that runs around a ring, along a crescent, over a dome, up a tube or along a
  ribbon = `Kit.surface` on that mesh, motion by `Spin`. Mark a combination that is not filmed as "(proposal, not
  filmed)" in "Why it exists".
- **Scale tier**: L (about 1x effect size, carries the silhouette), M (about 0.3-0.6x), S (under 0.1x).
- **Value step**: 1 = black ... 7 = white (`references/artistic-direction.md` section 3).
- **Partner**: the dark partner's row for every bright shape layer (or "n/a" with a reason).
- **Texture source**, in order of preference: `ref pack: <id>` (reference pack texture from
  `references/reference-textures.md`: the first choice for every layer a viewer looks at), `A.T.<name>` (own library:
  neutral helpers such as soft glows, plain rings, noise), `new: <file>` (made for this effect: only a shape the
  catalogue lacks, and only if it holds up in a close pair sheet beside a reference).
- **Start numbers**: name the layer each row started from in "Why it exists": first choice a recipe layer
  (`craft/recipes/<name>.md`, section and layer name, since 1.2.0), else a reference layer
  (`references/layers/<KEY>.md`, layer name). Then write what you changed and why. A row with no starting layer is a
  guess.
- **Brightness against size**: a reference Brightness belongs to the reference's sprite size. Before copying it onto a
  sprite more than about twice as large on screen, read `references/particle-systems.md` ("Brightness and sprite
  area") and lower it.

## Phase map
| Phase | Primary layer | Time window (s) |
|---|---|---|
| Anticipation | | |
| Activation | | |
| Impact | | |
| Follow-through | | |
| Dissipation | | |

## Layers
| # | Name | Class | Role | Phase | Tier (quality 1-3) | Scale tier | Value step | Partner | Texture source | Flipbook / mode / fps | Orientation / shape | Size (studs, curve) | Life (s) | Count or Rate x Duration | Speed / drag / accel | LE / LI / Brightness | ZOffset | Colour keys | Locked | Delay (s) | Why it exists |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 1 | | | primary | | 1 | L | | | | | | | | | | | | | | | |
| 2 | | | dark support | | 1 | L | 1-2 | partner of 1 | | | | | | | | | | | | | |

## Carriers and attachments
| Name | Parent | Offset from root (studs, deg) | Why here (reach, plane, ground) |
|---|---|---|---|
| | | | |

## Budget check (from `Kit.estimate(root)`)
| emitters | beams | trails | lights | meshes | decals | textures | burstParticles | peakParticles (upper bound) | screenArea (studs^2) | maxLifetime |
|---|---|---|---|---|---|---|---|---|---|---|
| | | | | | | | | | | |

Reference budget for comparison (key, layers, particles): ____
Placeholders still in use (allowed only during the primary-shape study): ____
