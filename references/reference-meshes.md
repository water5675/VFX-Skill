# Reference mesh census

Census of every `MeshPart`, `SpecialMesh` and `Part` in the 24 reference dumps (`dumps/static/*.json`, 8706 nodes), taken to learn which mesh geometry the professional pack uses as VFX. All numbers below are computed by `tools/build_ref_meshes.py`; `n/r` = not recorded in the dump.

## Headline

**The reference pack builds its effects almost entirely from ParticleEmitters, Beams and Trails. It contains very little custom VFX mesh geometry.** Of 362 MeshParts, 360 are standard R15 avatar body parts on visible dummy rigs (aura demos), and only 2 are anything else: the ModelChara sword and one KING carrier mesh. The 22 SpecialMeshes are 13 built-in R6 head shapes and 9 FileMesh accessory handles (clothing / hair / wings on character rigs). So the shape families a mesh-driven effect needs (ring, dome, crescent, ...) are **not** documented by this pack; the skill's own mesh templates stand on their own evidence (`assets/meshes/_sheets`), not on the reference.

## What the dump records

- MeshPart props: `MeshId`, `TextureID`, `Material`, `Transparency`, `Size`, `Color`, `CFrame`, `DoubleSided`, `RenderFidelity`, `Reflectance`, `CanCollide`, `Anchored`, `CastShadow`. SpecialMesh: `MeshType`, `MeshId`, `TextureId`, `Scale`, `Offset`, `VertexColor`. Part: `Shape`, `Material`, `Transparency`, `Size`, `Color`.
- Children are recorded as separate nodes (Decal, Texture, SurfaceAppearance, ParticleEmitter, Weld, Attachment). Scripts are recorded as nodes only; their source is in `dumps/scripts/<Root>/`. Tweens are recorded only through node attributes (`bakedAnimationTrack`) or by reading those scripts.
- Mesh geometry itself (triangle counts, UV layout) is **not** in the dump, so a shape family is stated only where a node name or `Part.Shape` says so.

## Class totals

| class | count | notes |
|---|---|---|
| MeshPart | 362 | 360 avatar body parts (R15 names), 2 other |
| SpecialMesh | 22 | 13 MeshType Head (R6 head), 9 FileMesh on accessory Handle Parts (Part-with-mesh) |
| Part | 205 | 204 Block, 1 Ball; 133 at Transparency 1 (invisible particle / trail carriers) |
| Decal / Texture on any part | 12 | rbxasset://textures/face.png x6; (empty) x4; 6372755229 x1; 7046277 x1 |
| SurfaceAppearance | 1 | on KING `Chastiefol[2]` MeshPart (ColorMap / NormalMap / MetalnessMap / RoughnessMap, AlphaMode Overlay) |
| Script (nodes) | 26 | none touch a MeshPart's Size / Transparency / Color; see Animation |

## Per root

| root | inventory keys | MeshPart (avatar / other) | SpecialMesh (Head / FileMesh) | Part (total / Transp.1 / Neon / ForceField / Ball) | Decal+Texture | scripts |
|---|---|---|---|---|---|---|
| AquaticOpenSource | AQUA-AURA, AQUA-PART | 0 / 0 | 1 / 0 | 8 / 2 / 0 / 0 / 0 | 1 | 1 |
| Auras | MONARCH-DAGGER, MONARCH-FLAMES | 0 / 0 | 2 / 0 | 18 / 6 / 0 / 0 / 0 | 2 | 0 |
| Baseplate | - | 0 / 0 | 0 / 0 | 1 / 0 / 0 / 0 / 0 | 1 | 0 |
| Carnage | CARNAGE | 0 / 0 | 1 / 0 | 8 / 2 / 0 / 0 / 0 | 1 | 11 |
| Fireball | FIREBALL | 0 / 0 | 0 / 0 | 1 / 1 / 0 / 0 / 0 | 0 | 0 |
| GlacticOpenSource | GALACTIC-AURA | 0 / 0 | 1 / 0 | 11 / 5 / 0 / 0 / 0 | 1 | 2 |
| JoyboyUser | JOYBOY | 0 / 0 | 1 / 8 | 16 / 1 / 0 / 0 / 0 | 1 | 0 |
| KING | KING-AURA | 0 / 1 | 1 / 1 | 8 / 1 / 0 / 0 / 0 | 1 | 1 |
| Love | LOVE-RIG, LOVE-SKILL | 0 / 0 | 1 / 0 | 25 / 19 / 0 / 0 / 0 | 1 | 0 |
| Lowerish_quality_vfx | 27 | 360 / 0 | 3 / 0 | 45 / 45 / 0 / 0 / 0 | 0 | 0 |
| MainExplosion | MAINEXP | 0 / 0 | 0 / 0 | 1 / 1 / 0 / 0 / 0 | 0 | 1 |
| Model | 6 | 0 / 0 | 0 / 0 | 12 / 12 / 0 / 0 / 0 | 0 | 0 |
| ModelChara | CHARA-RIG, CHARA-SLASH1, CHARA-SLASH2 | 0 / 1 | 1 / 0 | 13 / 7 / 0 / 0 / 0 | 1 | 0 |
| Orb | ORB | 0 / 0 | 0 / 0 | 1 / 1 / 0 / 1 / 1 | 0 | 0 |
| Part | - | 0 / 0 | 0 / 0 | 1 / 0 / 0 / 0 / 0 | 0 | 0 |
| R6 | R6-AURA | 0 / 0 | 1 / 0 | 7 / 1 / 0 / 0 / 0 | 2 | 1 |
| Trail_Pack | 9 | 0 / 0 | 0 / 0 | 9 / 9 / 6 / 0 / 0 | 0 | 9 |
| VoidStorm | VOIDSTORM | 0 / 0 | 0 / 0 | 18 / 18 / 0 / 0 / 0 | 0 | 0 |
| blue_arzie | ARZIE-BLUE | 0 / 0 | 0 / 0 | 1 / 1 / 0 / 0 / 0 | 0 | 0 |
| pruple_arzie | ARZIE-PURPLE | 0 / 0 | 0 / 0 | 1 / 1 / 0 / 0 / 0 | 0 | 0 |

## Non-avatar meshes in detail (the VFX-candidate geometry)

| root | inv key | class | node | MeshId | TextureID | children (decal / SurfaceAppearance / other) | Material | Transparency | Size / Scale | Color | animation |
|---|---|---|---|---|---|---|---|---|---|---|---|
| KING | KING-AURA | MeshPart | HumanoidRootPart/Chastiefol[2] | 93212817190277 | none | SurfaceAppearance x1, Attachment x2, ParticleEmitter x4 | Plastic | 0 | 1.8x0.39x12.15 | #A3A2A5 | not recorded (KING root has only the idle-animation Script) |
| ModelChara | CHARA-RIG | MeshPart | Rig/SwordHandleChara/default | 12967848800 | 12967848769 | none | Neon | 0 | 2.93x0.64x0.1 | #A3A2A5 | rig is animated by KeyframeSequence (AnimSaves); the mesh itself has no tween recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Meshes/luffythingNEWAAccessory)/Handle | 16534136255 | 16534136459 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Meshes/luffylAccessory)/Handle | 16533929754 | 16533929916 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Meshes/luffyrAccessory)/Handle | 16533929235 | 16533929516 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Body.001Accessory)/Handle | 16782903564 | 16782903719 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | HEADAccessory[1]/Handle | 12459730886 | 12501784928 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | HEADAccessory[2]/Handle | 12459730886 | 12501784928 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Meshes/Luffy vegapunk UGC_Cube.006Accessory)/Handle | 103798260609175 | 135771738937117 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| JoyboyUser | JOYBOY | SpecialMesh FileMesh | Accessory (Luffy)/Handle | 89745798643719 | 89450765000368 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |
| KING | KING-AURA | SpecialMesh FileMesh | Angel wings/Handle | 7236038907 | 7236038444 | none | Plastic (Handle) | 0 | scale 1x1x1 | VertexColor #FFFFFF | not recorded |

Reading: the ModelChara sword is the only mesh in the pack with a Neon material (own texture, DoubleSided true). The KING `Chastiefol[2]` MeshPart (1.8 x 0.39 x 12.15 studs) is an emitter carrier with a PBR SurfaceAppearance and several emitter children; what it depicts is not named in the dump, so no shape is claimed. The nine FileMesh handles are character accessories (hair, body, wings) on rigs.

## Avatar body-part MeshParts per inventory key

These are the R15 dummy parts that carry the aura emitters; they are not VFX geometry, but they dominate the MeshPart count. Every dummy uses the same 15 mesh ids (below).

| inv key | MeshParts | distinct MeshIds | Material | Transparency | Size range (studs) | distinct colours | with TextureID | `bakedAnimationTrack` attr | emitter children |
|---|---|---|---|---|---|---|---|---|---|
| LQ-AETHER | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-ANON | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 30 |
| LQ-ATOMIC | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-BINARY404 | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-BLAZINGPINKHEART | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 59 |
| LQ-BLINDOBSESSION | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 13 |
| LQ-DARKROGER | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 9 |
| LQ-FIREFIST | 15 | 15 | Plastic | 0/1 | 0.3-2 | 1 | 0 | 0 | 7 |
| LQ-FLAMECROWN | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 15 | 0 |
| LQ-FROZENBLOOM | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 4 |
| LQ-KURAMA | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-PUMPK | 15 | 15 | Plastic | 0/1 | 0.3-2 | 1 | 0 | 0 | 7 |
| LQ-PURP | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 30 |
| LQ-RAINBFLAME | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 50 |
| LQ-REDHEARTFIRE | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 59 |
| LQ-REDWINGS | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-ROMANTICBLOOM | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 4 |
| LQ-SAIYAN | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 1 |
| LQ-SNOWFLAKES | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 4 |
| LQ-SUSANOOARMS | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 18 |
| LQ-THUND | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-TIMEKILLINGA | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |
| LQ-WATERBUBBLETRIO | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 2 |
| LQ-WHITEWINGS | 15 | 15 | Plastic | 0 | 0.3-2 | 1 | 0 | 0 | 0 |

## Distinct mesh ids

Distinct MeshIds over MeshPart + FileMesh: **25** (MeshPart 17, FileMesh 8; 0 shared ids counted once; 13 SpecialMesh Head entries have no id).

| MeshId | class | uses | node name(s) | roots |
|---|---|---|---|---|
| 7430070993 | MeshPart | 24 | Head | Lowerish_quality_vfx |
| 7430070991 | MeshPart | 24 | LeftHand | Lowerish_quality_vfx |
| 7430070997 | MeshPart | 24 | RightHand | Lowerish_quality_vfx |
| 7430071005 | MeshPart | 24 | LeftLowerArm | Lowerish_quality_vfx |
| 7430071013 | MeshPart | 24 | RightLowerArm | Lowerish_quality_vfx |
| 7430071044 | MeshPart | 24 | LeftUpperArm | Lowerish_quality_vfx |
| 7430071041 | MeshPart | 24 | RightUpperArm | Lowerish_quality_vfx |
| 7430071039 | MeshPart | 24 | LeftFoot | Lowerish_quality_vfx |
| 7430071049 | MeshPart | 24 | LeftLowerLeg | Lowerish_quality_vfx |
| 7430071038 | MeshPart | 24 | UpperTorso | Lowerish_quality_vfx |
| 7430071065 | MeshPart | 24 | LeftUpperLeg | Lowerish_quality_vfx |
| 7430071082 | MeshPart | 24 | RightFoot | Lowerish_quality_vfx |
| 7430071105 | MeshPart | 24 | RightLowerLeg | Lowerish_quality_vfx |
| 7430071109 | MeshPart | 24 | LowerTorso | Lowerish_quality_vfx |
| 7430071119 | MeshPart | 24 | RightUpperLeg | Lowerish_quality_vfx |
| 12459730886 | SpecialMesh FileMesh | 2 | HEADAccessory[1], HEADAccessory[2] | JoyboyUser |
| 93212817190277 | MeshPart | 1 | Chastiefol | KING |
| 12967848800 | MeshPart | 1 | default | ModelChara |
| 16534136255 | SpecialMesh FileMesh | 1 | luffythingNEWAAccessory) | JoyboyUser |
| 16533929754 | SpecialMesh FileMesh | 1 | luffylAccessory) | JoyboyUser |
| 16533929235 | SpecialMesh FileMesh | 1 | luffyrAccessory) | JoyboyUser |
| 16782903564 | SpecialMesh FileMesh | 1 | Accessory (Body.001Accessory) | JoyboyUser |
| 103798260609175 | SpecialMesh FileMesh | 1 | Luffy vegapunk UGC_Cube.006Accessory) | JoyboyUser |
| 89745798643719 | SpecialMesh FileMesh | 1 | Accessory (Luffy) | JoyboyUser |
| 7236038907 | SpecialMesh FileMesh | 1 | Angel wings | KING |

Most reused: the 15 R15 avatar part ids appear 24 times each (one per aura dummy); every other id is used 1 to 2 times.

## Material and transparency patterns

| geometry | Material | Transparency |
|---|---|---|
| MeshPart (362) | Plastic 361, Neon 1 | 0: 360, 1: 2 |
| Part (205) | Plastic 194, Neon 6, SmoothPlastic 4, ForceField 1 | 0: 72, 1: 133 |

- **Neon**: 1 MeshPart (ModelChara sword) + 6 Parts (the six Trail Pack carriers, all Transparency 1, so the Neon material is never visible; the glow comes from the Trails).
- **ForceField**: 1 Part (the Orb root, Shape Ball, 6.94x6.94x6.94 studs, Transparency 1, so also invisible as recorded).
- **Glass**: 0. **Transparent MeshPart with decals**: 0 (no Decal or Texture is parented to any MeshPart; the 12 Decals are avatar faces / torso placeholders and the Baseplate texture).
- **SurfaceAppearance**: 1 MeshPart (KING `Chastiefol[2]`, Transparency 0). The reference never uses the 'invisible mesh + Decal' technique that our kit uses; its invisible geometry is Parts that only hold emitters, beams and trails.
- Invisible carriers: 133 of 205 Parts are Transparency 1 Blocks. Their sizes range 0-72.76 studs on the largest axis (the Carnage `Fog` part, SmoothPlastic, is 50.6 x 27.2 x 72.8 and holds emitters only).

## Typical sizes

- Avatar body-part MeshParts: largest axis 1-2 studs, median 1.17 (standard R15 proportions).
- Non-avatar MeshParts: ModelChara sword 2.934 x 0.639 x 0.1006; KING `Chastiefol[2]` 1.798 x 0.391 x 12.147.
- FileMesh accessory Handle scale is 1 x 1 x 1 on all 9 (real size is in the mesh, not recorded).

## Animation of mesh geometry

- 15 MeshParts (the Aura_FlameCrown dummy, LQ-FLAMECROWN) carry the attribute `bakedAnimationTrack`: a one-keyframe track (Size 1, 1.1930999755859375, 1, Lifetime 0.5, ScalePercentage 0.1, Transparency 0, EasingStyle Linear, Delay 0). No script in that aura reads it, so whether it drives anything is not recorded.
- The 26 Script nodes (sources in `dumps/scripts/`) do only these things: loop an Animation on a rig (Aquatic, Glactic x2, KING, R6; 5 scripts); in Carnage, 8 `emitscript` scripts call `Emit(200)` on the emitters of their Attachment every 8 s (and play a Sound if present), 2 `MoveScript` orbit a carrier Part on a circle (Amplitude default 6) and 1 `Spinning` script turns a Part by +3 degrees per frame; 9 Trail Pack scripts orbit a Part on a circle (radius 15, speed 3); MainExplosion calls `Emit(EmitCount)` on every emitter every 3.3 s. None tweens a MeshPart or changes mesh Transparency, Size or Color.

## Shape families

A family is listed only where a node name or `Part.Shape` states it. Node names containing ring, disc, dome, crescent, cone, spike, rock, shard, tube, spiral, plane, wedge, cylinder were searched in all MeshPart / Part / SpecialMesh / Model / Folder / Accessory names; none matched. Matches that exist: `sword` (Model `SwordHandleChara`, Model `jinwoosword`), `wing` (Accessory `Angel wings`, Models `Aura_RedWings` / `Aura_WhiteWings`, which are R15 dummies with emitters, not wing meshes), `orb` / `ball` (Parts holding emitters).

| family | evidence in the dump | status |
|---|---|---|
| sphere | Orb root: Part `Orb`, Shape = Ball, ForceField, 6.942 studs, Transparency 1 | established (only one) |
| sword / weapon | ModelChara `SwordHandleChara/default` MeshPart (Neon, textured); Auras `jinwoosword` models | established by name |
| wings | KING `Angel wings` accessory, FileMesh | established by name (character accessory) |
| avatar body (R15 / R6 head) | 360 MeshParts + 13 SpecialMesh Head | established by node names; not VFX geometry |
| ring, disc, dome, crescent, cone / spike, rock, shard, tube, spiral, plane | none | shape not established from the dump |
| KING `Chastiefol[2]` (1.8 x 0.39 x 12.15) | name is not a shape word | shape not established from the dump |

## Mapping to our own mesh templates

Templates (22, `references/mesh-vfx.md` section 5): arch_ribbon, cone_swirl, crescent_flat, crescent_shell, crescent_wedge, crescent_wide, disc, disc_planar, dome, quad, ring_band, ring_flat, rock_a, rock_b, shard_a / b / c, sphere, spike, spiral_ribbon, tube, wave_blade; plus the katana mesh. Sheets: `assets/meshes/_sheets/meshes_01.jpg`, `assets/meshes/_sheets/meshes_02.jpg`, `assets/meshes/_sheets/meshes_03.jpg`, `assets/meshes/_sheets/meshes_views_01.jpg` (the four newest from four sides).

| reference family | our template | note |
|---|---|---|
| sphere (Orb ForceField ball) | `sphere` | ours is used with Decals; the reference ball is an invisible ForceField Part |
| sword / weapon mesh (ModelChara) | katana mesh | different asset; only the idea (Neon, own texture) is comparable |
| wings (KING accessory) | none | no wing template |
| avatar body parts, character hair / body accessories | none (not VFX geometry) | out of scope for the kit |
| invisible carrier Part holding emitters, beams, trails (all Transparency 1 Parts) | `Kit.root` | no mesh needed; same idea as our invisible root |
| ring, disc, dome, crescent, cone / spike, rock, shard, tube, spiral | `ring_band`, `ring_flat`, `disc`, `disc_planar`, `dome`, `crescent_flat/_wedge/_wide`, `cone_swirl`, `spike`, `rock_a/b`, `shard_a/b/c`, `tube`, `spiral_ribbon` | **our templates have no reference counterpart**: the reference pack gets these shapes from emitter, beam and trail textures instead (see `reference-textures.md`) |

Reference families with no template of ours: wings, humanoid / avatar parts, PBR-textured elongated carrier (KING `Chastiefol`). Our families with no reference evidence: everything in the last row.

## Totals (for reports)

- MeshPart 362 (avatar 360, other 2); SpecialMesh 22 (Head 13, FileMesh 9); Part 205; distinct mesh ids 25; Neon MeshPart 1; Neon Part 6; ForceField Part 1; Glass 0; SurfaceAppearance 1.
