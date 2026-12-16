# Lessons learned: failed experiments and pitfalls

Each entry: what happened, why, and the rule that follows. Entries in the first two parts were verified while building
the reference audit and the runtime (2026-12-04 / 05). Add new entries at the end of the matching part; never delete
a lesson, mark it "superseded by ..." instead.

## Part 1: Capture and evidence

### L1. Variable-frame-rate video mislabelled every time we measured
- **What happened.** The Studio recorder drops frames under load, so its videos have a variable frame rate. The first
  sheet tool seeked by frame index (OpenCV `CAP_PROP_POS_FRAMES`), which converts the index to a time with the average
  frame rate and lands on the wrong frame. Sheets showed frames up to 0.34 s away from their label in the first
  batches, and up to 2.3 s in two long study batches. When the frames were re-read sequentially and an on-screen clock
  was added, 20 of 30 re-checked effects had at least one timing claim changed.
- **Rule.** Read video frames only sequentially. Take times from the on-screen clock drawn by `VFXPreview` (sheet
  title "(screen clock)", about +-0.02 s); the recorder clock is a fallback (about +-0.05 s). Any timing written before a
  clock existed is suspect until re-checked. `testing/process_capture.ps1` (built on `make_sheets.py`) already does this;
  do not replace it with a seek-based script.

### L2. Temporary capture videos disappear
- **What happened.** The `.mp4` that `video_capture` returns lives in a temporary folder and is deleted later; batches
  not processed straight away were lost and had to be filmed again.
- **Rule.** Run `testing/process_capture.ps1` immediately after stopping the recording. It keeps a compact copy in
  `<OutDir>/_video/<batch>.mp4` and the log in `<OutDir>/logs/`.

### L3. The first screenshot shows nothing
- **What happened.** A still taken right after placing an effect or opening a place showed empty sprites: textures had
  not streamed in yet.
- **Rule.** Wait for textures before the first still or filmed pass (play the effect once off camera, or wait a few
  seconds); `VFXCapture.film` waits 0.2 s after setup and 0.25 s (`lead`) before each pass, which is enough only for
  textures already in memory. Distrust any first frame that is emptier than the second.

### L4. PreloadAsync "failures" that were not failures
- **What happened.** `ContentProvider:PreloadAsync` given plain asset id strings reported `Failure` for 91 reference
  texture ids that rendered correctly on the texture wall and in the effects.
- **Rule.** Preload with instances (the emitters, decals or a temporary `Decal` per id), not id strings, and confirm
  that an asset loads by filming it. Never report a texture as missing from a string preload result alone.

### L5. A test spot too close to the stage
- **What happened.** A self-test placed its effect close to the demo stage and a stage dummy ended up in frame, mixing
  two subjects in one sheet.
- **Rule.** Test away from other content (`KitSelfTest` uses (60, 3, -60)) or pass `spec.isolate = { ... }` to
  `VFXCapture.film` so only the subject stays in the Workspace while filming.

### L6. Reference roots that fall out of the world
- **What happened.** Several reference roots had unanchored, non-colliding carrier parts; in Play mode they fell away
  before the effect could be filmed.
- **Rule.** Film such references from an anchored duplicate (only `Anchored` changed) and label the result
  "Reconstructed preview", never "original playback". Our own carriers are anchored (`Kit.carrier`).

### L7. Third-party textures cannot be exported
- **What happened.** `AssetService:CreateEditableImageAsync` on third-party texture ids failed with "no permission to
  load asset"; only some textures could be fetched directly.
- **Rule.** The evidence for a reference texture is a rendered capture (texture wall pages), not pixels. Do not promise
  pixel copies of third-party assets.

## Part 2: Rendering, meshes and the runtime

The mesh test sheets cited below have a cell-by-cell legend in `testing/mesh-technique-tests.md`.

### L8. Neon shifts hue
- **What happened.** A Neon MeshPart coloured purple (190, 90, 255) rendered hot pink (mesh technique tests,
  `evidence/tests/mesh_tech_02_emissive_uv_neon.jpg`).
- **Rule.** Do not use Neon to carry a hue. Keep mesh parts invisible (`Alpha = 1`) and colour Decals; if Neon is used for
  a white-hot core, judge the colour on a capture, not on the property.

### L9. MeshPart.TextureID with Neon is useless for alpha textures
- **What happened.** An alpha texture applied through `MeshPart.TextureID` on a Neon part did not give a cut-out glowing
  shape (`evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`, `mesh_tech_02_emissive_uv_neon.jpg`).
- **Rule.** Textured mesh VFX = `Kit.mesh` plus either Decals on an invisible part (`Kit.decal`: blend with alpha, take
  `Color3`, stack, slide with `UVOffset`) or a SurfaceAppearance (`Kit.surface`). Which one: L9b.

### L9b. A Decal ignores the mesh UVs; a SurfaceAppearance follows them
- **What happened.** For most of the lab this package said "a Decal follows the mesh UVs" and its templates put strip
  textures on `ring_flat` as Decals. The explosion demo's first round reported a dome whose pattern barely showed and a
  `UVScale` that enlarged the picture instead of repeating it. Two boards settled it (`evidence/tests/mesh_tech_04_decal_is_planar.jpg`,
  `mesh_tech_05_surface_vs_decal.jpg`): a magic circle Decal renders identically on the polar `disc` and on
  `disc_planar`, and a strip Decal crosses `ring_flat` as straight lines, while the same strip in a SurfaceAppearance
  runs around the ring. `UVScale` had also been documented backwards (it is the tile size: 3 = three times larger).
- **Why it was missed.** The first boards showed tilted rings from one angle, where straight stripes on a ring look
  plausible, and nobody put the same picture on two meshes with different UV layouts.
- **Rule.** Flat drawings (rings, sigils) = `Kit.decal` on `disc_planar`, the mesh being a cut-out mask. Anything that
  must follow the surface (a strip around a ring, along a crescent, over a dome or tube) = `Kit.surface`, built in Edit
  mode, moved by `Spin`. To test a mapping claim, put one texture on two meshes whose UVs differ and look straight down.

### L10. No glow without an emissive mask
- **What happened.** Decals without an emissive mask rendered as plain alpha, with no light and nothing for Bloom.
- **Rule.** For glowing mesh layers set `Emissive` 5..20 in `Kit.decal` (it sets `EmissiveMaskContent` to the texture or
  `Mask`). For a dark partner under it, a second Decal at a lower `ZIndex` with no emission. `Kit.surface` takes the
  same `Emissive` key (`evidence/tests/mesh_tech_06_surface_variants.jpg`: strength 8 is clearly brighter than the
  tinted ring beside it); without it a surface is lit like any part and goes dark in shade.

### L11. ForceField gives only a rim
- **What happened.** The ForceField material showed only a fresnel-like rim, not the texture body
  (`evidence/tests/mesh_tech_01_decal_texture_sa_forcefield.jpg`).
- **Rule.** Use ForceField only when a rim is the intended look; never as a texture carrier.

### L12. FBX imports arrive turned and off-pivot
- **What happened.** Studio imported our Blender FBX with the whole file turned 180 degrees about Y and every part's
  Position at its bounding-box centre, so crescents faced backwards and scaled around the wrong point.
- **Rule.** Install meshes through `VFXInstall.content()`, which sets
  `PivotOffset = CFrame.new(-Position) * CFrame.Angles(0, pi, 0)`, so the pivot is the mesh origin and Blender's +Y front
  is the pivot's LookVector. Custom meshes need the same fix and a `UnitSize` attribute.

### L13. The Assets API rejects `.rbxmx`, accepts binary `.rbxm`
- **What happened.** Uploading the runtime as an XML model (`.rbxmx`) through the Open Cloud Assets API was rejected;
  the binary `.rbxm` of the same tree was accepted.
- **Rule.** Upload `python scripts/build_runtime_model.py --format rbxm` output. The XML form is fine for dragging into
  Studio.

### L14. No HttpService to localhost in practice
- **What happened.** A local HTTP bridge worked only from Edit-mode `execute_luau`; it was blocked from the Play client
  and from the Play server, and HttpService is blocked in published places.
- **Rule.** Install code and content through a Model asset and `InsertService:LoadAsset` (`VFXInstall`). Never make an
  effect depend on HTTP.

### L15. `AssetService:CreateAssetAsync` was not available
- **What happened.** Creating assets from inside Studio with `AssetService:CreateAssetAsync` answered "not available yet"
  (2026-12-05).
- **Rule.** Upload assets with the Open Cloud Assets API or Studio's own upload tools; re-check this API before relying
  on it.

### L16. MCP permissions are per place
- **What happened.** Open Cloud scopes granted while one place was the active Studio instance did not apply to calls made
  with another place's Studio id.
- **Rule.** Make permissioned calls (asset upload, update) with the Studio instance that holds the grant, and note in the
  handoff which place that was.

### L17. Our own texture library has known weak spots
- **What happened.** Review of the library sheets found textures weaker than the reference equivalents:
  `slash_crescent_bold` (teeth too regular), `slash_smear` (feathery), `impact_flash_toon` (straight cuts),
  `frost_mist` (a blob), `aura_streak_rise` (plain teardrop), `scorch_decal` (soft), `orb_plasma` (busy), `energy_arc`
  (thin).
- **Rule.** Do not use these for a primary shape without checking a capture against the reference. Options: another
  library texture, a new texture (`texture-design.md`), or a reference pack texture on a supporting layer with its id
  recorded as "reference pack texture" in the layer table.

### L18. Tool limits that shape the capture plan
- **What happened.** `execute_luau` returns after about 30 s (the code keeps running); a Studio recording stops at 30 s.
- **Rule.** One `VFXCapture.film` call must fit in about 22 s; split longer pass lists into several batches with unique
  ids. Read long results from a global or a later call, not from the timed-out return.

## Part 3: From the demos

Failed experiments from the six demo effects go here: what was tried, the sheet that showed it failing, the cause, the
rule. Round 2 of the slash and explosion demos (2026-12-04 night) is L19 to L33.

### L19. A SurfaceAppearance without a roughness map mirrors the sky
- **What happened.** Dark ink on a surface read as pale grey from grazing angles and nearly vanished against a bright
  floor (`evidence/tests/mesh_tech_07e_rough_grazing.jpg`, front row left; confirmed on film).
- **Rule.** Give every surface a roughness map. `Kit.surface` now does, by default (`Roughness`, a white map =
  fully rough). With one, the same ink is dark and readable (`mesh_tech_07d_front_row.jpg`).

### L20. `PreloadAsync` on the instances does not load SurfaceAppearance maps
- **What happened.** The slash builder's first play drew the crescent untextured; the explosion demo's dome drew as a
  flat yellow shell on its first play.
- **Rule.** Call `Kit.preload(...)` before the first play; it loads every texture, including the surface maps,
  through temporary Decals. `VFXCapture.film` uses it. Self-test: "preload finds every texture of the effect".

### L21. Negative `Squash` keeps a strip texture lying along the cut
- **What happened.** Under `VelocityParallel` a horizontal strip texture needs a negative `Squash` to lie along the
  cut. Confirmed on film (`captures/demos/DEMO-SLASH/d1rg_close_slow_cue2_0_25x.jpg`).
- **Rule.** Use a negative `Squash` for that texture.

### L22. A cut plane seen edge-on vanishes
- **What happened.** A mesh crescent lying in the cut plane has zero width from the side of the plane.
- **Rule.** Add a camera-facing Beam along the same arc carrying the same strip (its `TextureMode` Stretch), so some
  body is always visible. Confirmed on film (side view sheets `captures/demos/DEMO-SLASH/d1rg_*side*`).

### L23. Crescent orientation, measured
- **What happened.** The package said "crescents bulge toward the pivot's LookVector". The slash builder measured the
  mesh and found the part's own LookVector pointing the other way. Both hold: the pivot is turned 180 degrees from the
  part (`VFXInstall` sets `PivotOffset` with `CFrame.Angles(0, math.pi, 0)`).
- **Rule.** Place and aim kit meshes through the pivot (`Kit.mesh` `CFrame`, `PivotTo`), never through the part's
  `CFrame`. Measured on the crescents: the pivot is the centre of the crescent's circle; the middle of the arc lies
  along the pivot's -Z (the pivot's LookVector); the part's own LookVector points the opposite way; U = 0 is at the -X
  tip and U = 1 at the +X tip; the top of the image is the outer edge; a negative Y `Spin` sweeps the blade toward +X.

### L24. Emission follows ColorMap x mask
- **What happened.** `Emissive = 7` blew a violet hero to pink-white; `Emissive = 4` held the hue.
- **Rule.** `Emissive` 4 held the hue where 7 did not (slash builder); the glow is ColorMap x mask, so a strong value
  pushes a coloured surface toward white.

### L25. Bright particles over the hero wash it out
- **What happened.** Bright, light-coloured particles drawn over the hero washed it out.
- **Rule.** Keep sparks and glints to the sides or behind the hero in depth, or lower their count at the hit frame.

### L26. Dark smoke can read pale blue against a bright sky
- **What happened.** `toon_smoke_4x4` at `LightEmission = 0` read pale blue against a bright sky; `void_smoke_8x8` stayed
  dark violet.
- **Rule.** Check dark smoke against the light backdrop.

### L27. Carriers that span a rising band leave residue in the sky
- **What happened.** Particles emitted high in the air have nothing behind them and read as dirt.
- **Rule.** Keep after-effects low or give them a short life.

### L28. A hard cancel must also stop the animation clip
- **What happened.** After a hard cancel the body stayed in the cut pose.
- **Rule.** A hard cancel stops the `VFXAnim` handle and blends the caster back, as well as cancelling the effect.

### L29. `speedline_strip` draws nothing as a SurfaceAppearance ColorMap
- **What happened.** Seen on boards 5 and 6 and again in the slash demo.
- **Status.** Cause unknown, not investigated. Use another strip or a beam; film a new strip on a board first.

### L30. A needle texture under `VelocityParallel` at near-zero speed: the "stands upright" claim is withdrawn
- **What happened.** `texture-design.md` said it works; the slash builder saw it fail once. In round 3 one filmed take
  (`captures/demos/DEMO-SLASH/d1sj_needle_VP_speed_0_0_02_0_3_1_5.jpg`) showed spikes at speed 0, 0.02 and 0.3 lying
  along the emission axis; none stood upright. The fourth emitter (speed 1.5) was partly hidden.
- **Status.** The round-1 claim was not reproduced and is withdrawn. Low-speed behaviour: "lies along the emission axis
  in the one take filmed". One take only.

### L31. A reference in the workspace may not be on the client in Play
- **What happened.** In the reference place (which streams) `workspace.Love.LoveSkill` was missing on the client.
- **Rule.** In Edit mode clone the reference (anchored) into ReplicatedStorage; in Play clone that copy next to the
  stage, set the `VFXPreviewKeep` attribute and play it with `VFXPreview.play`. Delete the copy at the end.

### L32. One negative `LightEmission` went wrong
- **What happened.** Dark flame sprites at `LightEmission = -5` rendered as opaque magenta paper in the explosion
  builder's test, while the references' own -5 layers render dark in the audit captures.
- **Status.** The cause is the combination (texture colour, tint), not the value alone; it was not isolated.
- **Rule.** Film every negative-`LightEmission` layer alone on the light backdrop before keeping it; `LightEmission = 0`
  with a dark tint is the safe dark partner.

### L33. A warm ball that stays after the hit reads as a leftover
- **What happened.** In the explosion builder's comparison, Love ends in wide fine mist while a warm ball that stayed
  read as a leftover.
- **Rule.** Width and fine grain in the tail matter more than brightness.

Rounds 3 and 4 of the slash demo and round 3 of the explosion demo are L34 to L55. Sheets are under
`captures/demos/DEMO-SLASH/` and `captures/demos/DEMO-EXPLOSION/`.

### L34. A thin half-transparent dark beam over bright sky reads as haze
- **What happened.** Seen against the sky it read as pale blue-grey haze, not ink
  (`d1sb_iso_BandInk_slow_cue2_0_25x.jpg`). A near-opaque ink band with a violet rim fixed it
  (`d1sg_close_slow_cue2.jpg`). Confirmed on film.
- **Rule.** Make a dark beam near-opaque and give it a rim.

### L35. Ink on a dark backdrop needs a lit rim
- **What happened.** Ink shapes with a thin violet rim read on dark ground and stay plain ink on light ground
  (`d1rh_close_18_dark.jpg` -> `d1sh_close_18_dark.jpg`). Confirmed on film.
- **Rule.** Rim ink shapes, and film them on the dark backdrop too.

### L36. Three values inside one sprite give a stacked look with few particles
- **What happened.** A torn star and torn spikes with a white core, a saturated mid and an ink edge in the texture
  gave the stacked look of the reference's contact frame with 35 and 48 burst particles per cut (reference: 77)
  (`d1sd_iso_StarRend_StarRend2_slow_cue2_0_25x.jpg`; `d1sg_board_study11_cut1.jpg`). Confirmed on film.
- **Rule.** Author the three values in the texture itself (`texture-design.md`).

### L37. Negative `Squash` also works on a single star particle
- **What happened.** It flattens the star so its spikes lie along the cut (same sheets as L36). Confirmed on film.
- **Rule.** Use a negative `Squash` on a star as well as on strips (L21).

### L38. Taper a band by width, not by transparency
- **What happened.** Two beams whose width runs to zero kept the ink dense to the tip; a transparency fade turns the tip
  into haze (L34). Builder's choice, shown in `d1sg_close_slow_cue2.jpg`.
- **Rule.** Taper by width (`beams-and-trails.md`).

### L39. Fewer, larger, rimmed pieces survive distance better
- **What happened.** `d1sa_wide_60.jpg` -> `d1sg_wide_60.jpg`. The follow-through is still small at 60 and 120 studs
  next to the reference.
- **Rule.** Prefer fewer, larger, rimmed pieces to many small ones for a view at distance.

### L40. `Brightness` above 1.15 may clip lilac to white
- **What happened.** `Brightness` 1.6 clipped lilac in coloured textures to white; 1.1 to 1.15 held it. Values between
  were not tested (slash builder, rounds 3 and 4). The round-3 report had no sheet and was not isolated.
- **Rule.** The threshold is "somewhere above 1.15". Check a coloured texture alone before raising `Brightness`.

### L41. Large particles near the ground are cut by the floor
- **What happened.** Reported by the slash builder (round 3); no sheet named.
- **Rule.** Raise their `ZOffset`. Status: reported.

### L42. Frame-time numbers depend on the session's frame rate
- **What happened.** Round 3 of the slash ran at about 240 fps (baseline P95 5.44 ms), round 2 at about 60 fps
  (17.84 ms). The round-4 stress run was capped at 60 fps. Explosion frame times moved by several ms between sessions
  with an unchanged effect.
- **Rule.** Give the baseline of the same session and the frame-rate cap next to every measurement, and compare
  differences, not absolute values (`performance.md`).

### L43. A tail that travels beats a tail that fades in place
- **What happened.** Six outward-facing carriers throwing smoke, low haze, gold specks and motes outward, plus a flat
  haze ring expanding along the floor to about 70 studs, made the explosion's end wider than the reference's on the
  default and dark floors (`d2si_phase_board_wide.jpg`, rows "tail +1.2" and "end +2.0"; before:
  `d2sf_phase_board_BEFORE_b23_wide.jpg`). Confirmed on film.
- **Rule.** Give the tail motion of its own instead of a fade in place.
- **Limit found in round 4 (fit to use).** That tail was built to beat the reference's end, before the effect had a
  stated use. Once the use was written down (a telegraphed ground blast with a damage radius of 10.5 studs), a dense
  ring travelling along the floor to 70 studs read as a wave that hits far outside the radius
  (`captures/demos/DEMO-EXPLOSION/d2tn_radius_10_5_vs_18_top.jpg`, cells 1.845 to 2.915 against the cyan marker). A
  tail may travel **up** or settle **inside** the hit area freely; along the ground past the gameplay edge only as
  clearly lighter dust. Decide the direction of the tail from the use card, not from the comparison
  (`references/use-and-context.md` section 4).

### L44. Each charge beat needs its own event
- **What happened.** Beat 2 = a needle burst and thrown chips; beat 3 = a ring snapping inward, a light shaft, a flash,
  debris lifting (`d2sd_close_iso_pulses.jpg`, `d2si_phase_board_wide.jpg`). Three distinct beats read; next to Love
  the air between the beats is still empty (lead's review).
- **Rule.** Give every beat its own event.

### L45. `Cylinder` / `Surface` / `Outward` did not throw radially
- **What happened.** Particles left in clumps along one face (`d2sb_shape_test_*`). Several carriers turned outward
  with `EmissionDirection = Front` worked. Confirmed on film for that one configuration; cause not isolated.
- **Rule.** Do not rely on that shape setting for a radial throw; film it first.

### L46. The first play of a session can draw a surface mesh untextured, even after `Kit.preload`
- **What happened.** The dome drew untextured for about 0.45 s (`d2sd_close_iso_dome_from_0_9.jpg` against
  `d2se_dome_A.jpg`).
- **Rule.** Play the effect once before filming. In a game, play it once out of the player's view while loading. An
  off-screen warm-up was not tested. See L20.

### L47. A dark partner under a whiteout shows as a dark ring
- **What happened.** Fading the shock ring's dark partner in late removed it (`d2sk_close_slow_0_25x_from_0_97.jpg`).
- **Rule.** Fade the dark partner in late.

### L48. A filled ground disc reads as a flat plate at range
- **What happened.** At 60 to 120 studs, for the frames before it thins (`d2sl_wide_d60.jpg` at 1.185 s).
- **Status.** Open: round 4 starts it as a thin ring.

### L49. Bright gold layers go pale on a light floor
- **What happened.** Charge and tail lost contrast without a rust or maroon dark partner
  (`d2si_phase_board_wide_bg_light.jpg`).
- **Status.** Open: round 4.

### L50. A spray needs a carrier deeper than the band
- **What happened.** Every streak was born inside the band and hidden. The spray on its own carrier behind the band
  showed (`d1te_iso_spray_*`). Confirmed on film.
- **Rule.** Put the spray on its own carrier behind the band.

### L51. A forward-only fan reads as one-sided
- **What happened.** Two thirds forward and one third back along the cut fixed it
  (`d1td_iso_spray_study11_cut1_p009.jpg` -> `d1te_iso_spray_study11_cut1_p009.jpg`). Confirmed on film.
- **Rule.** Send part of the fan back along the cut.

### L52. One fixed texture variant per particle
- **What happened.** A 2x2 or 4x4 variant sheet with `FlipMode = "Loop"`, `FlipFps = 1`, `FlipRandomStart = true` works
  well for streaks: each particle keeps one variant for its short life. Builder's report; visible in the same
  isolation sheets as L50.
- **Rule.** See `texture-design.md`.

### L53. Bright follow-through pieces need a dark partner and size
- **What happened.** Lilac-white crystals with twinkles replaced embers; about 8 pieces read at 60 studs
  (`d1te_pose_wide60_cut2_p040.jpg`); at 120 studs the group is still a small cluster.
- **Rule.** Give bright pieces a dark partner and size.

### L54. A `--` comment inside a one-line spec table hides every key after it
- **What happened.** It happened twice: a beam's four values in round 3, an emitter's `Size` in round 4.
- **Rule.** Put comments on their own line. `Kit.emitter` now warns when `Size` or `Life` is missing.

### L55. Exact-time stills beat board rows for a single frame
- **What happened.** The compact video copy runs at about 30 fps, so a phase board row can sit 0.01 to 0.05 s off the
  time asked for.
- **Rule.** For one exact moment, play at `speed = 0.02` and take a still (`d1te_pose_*`).

### L56. A particle's `Size` is its half-width, and that made a blast 2.5 times too wide
- **What happened.** Explosion round 4 looked level with Love but showed a 10.5-stud damage area as a 26-stud blast
  (`evidence/demos/DEMO-EXPLOSION/d2tn_radius_10_5_vs_18_top.jpg`). Sizes had been chosen as if Size were the full
  width. Measured afterwards twice: the builder with a ring texture, the lead with a full-square texture next to
  bars of known width (`evidence/tests/SIZE/size_quad_vs_bars_top.jpg`): Size 10 draws a 20-stud quad.
- **Fix that worked.** Size = R / (drawn fraction of the texture) for every layer that marks the edge; the blast
  grows upward instead of outward; the round-5 hit frame sits at 1.04 R against markers at radius 6, 10.5 and 18
  (`evidence/demos/DEMO-EXPLOSION/d2uf_radius_top_hit_from_0_95.jpg`, `d2ul_radius_6_vs_18_top.jpg`).
- **Rule.** Read Size as a radius (`particle-systems.md`, Size curves). Film every effect that has a gameplay shape
  against a marker before judging anything else: an honest edge changes every other size decision.

### L57. Restraint is where the mass sits, not how little there is
- **What happened.** Aura round 1 kept the wearer readable by using small tufts on the limbs and a thin ring (48
  particles in the loop against a budget of 400 to 900). It scored 66: no presence at 10 studs, only a tint at 60
  (`evidence/demos/DEMO-AURA/d3d_full_player_10.jpg`, `d3d_full_wide_60.jpg`). Making the shade decal more opaque
  and the floor light wider did not help (`d3d_full_wide_light.jpg`, `d3f_4_wearers_wide_22.jpg`).
- **Rule.** Put the mass behind the body, above the head and on the floor, at body scale or larger, and keep thin
  layers in front (`troubleshooting.md`, "Thin aura"). The fix is being built in round 2; until its sheets exist this
  rule rests on the reference auras (R6-AURA, GALACTIC-AURA), not on our own before / after pair.

Also from round 2, as tool facts rather than failures: the sheet tool takes about 12 consecutive frames after the
trigger (`testing/capture-workflow.md`), and a recording stops at 30 s (L18).

### L58. Twelve strip textures lay sideways on every Beam and Trail, and five demo rounds did not notice
- **What happened.** The library's strips were authored 1024 x 256, flowing along X, and documented "for Beams and
  Trails". A Beam and a Trail draw X across the width and Y along the length, so every one of them drew sideways:
  energy streaks as a comb, the lightning bolt as a zig-zag band, the toon trail as a wedge
  (`evidence/tests/AXIS/axis_x_files_left_v_twins_right_top.jpg`, left column). Nothing errored. Beams glowed, trails
  followed, scores were given. The explosion builder found it in round 6 when a fire wall would not read as flames
  and tested one strip in both orientations; the lead then measured it on a particle, two Beams and a Trail
  (`evidence/tests/AXIS/axis_particle_beam_trail_top.jpg`).
- **Fix that worked.** Each strip has a transposed twin, `<name>_v` (256 x 1024, flows along Y), and `Kit.beam` /
  `Kit.trail` warn in Studio when given the X file. The X files stay for mesh surfaces, where U runs along the mesh.
- **Rule.** A texture is not verified until it has been seen close, alone, on the carrier it was made for, next to the
  image file. "It glows and moves" is script success, not VFX success. When a strip is new, put it on one Beam beside a
  particle showing the same image and look at both before using it in an effect (`beams-and-trails.md` section 1a).

### L59. A tween's last step can land after the code that restores its property
- **What happened.** `Kit.loop` closed a looping beam's width with a tween and restored the authored width in a
  `task.delay` of the same length. On some runs the tween's final step ran a frame later and left the width at 0 on
  the pooled clone (the self test's "loop beam is off with its width restored" failed now and then).
  A restart during the fade-out with no `WidthIn` would also have been driven back to 0 by the old tween.
- **Fix that worked.** Keep the tween, cancel it before restoring, and cancel it whenever the layer starts or stops
  again. A restart-during-fade-out check was added to the self test.
- **Rule.** Never pair `Tween:Play()` with a same-length `task.delay` that writes the same property. Cancel the tween
  first, or write in `Tween.Completed`. A flaky self-test check is a real bug until it is explained.

### L60. The aura that scored 80 and was rejected in one look
The first aura demo ("Verdant Crown") went through three rounds with self-scores of 66, 73 and about 80. The client
saw it beside the place's auras and wrote: "the aura looks HORRIBLE, nothing like the auras in the studio place."
The client was right, and the pair sheets had shown it all along (`captures/demos/DEMO-AURA/d3wh_pair_close_8_R6.jpg`,
`d3wh_pair_front_13_SAI.jpg`): an opaque green leaf headdress beside glowing, see-through, body-wrapping auras.
Causes, each now changed in the package:
- **The package told authors to differ.** The direction card demanded that "texture families" differ from the
  nearest reference and that hero layers use only our own textures; the demo boasted "5 of 5 axes differ". Now:
  differ in composition, motion, timing and reactions, never in rendering language or texture quality
  (`artistic-direction.md` section 7).
- **Code-made textures on every hero layer.** The place's textures were catalogued with ids and never used. Now they
  come first (`SKILL.md` step 8).
- **A motif that only exists as solid things.** Leaves and a crown gave an object. Draw the idea as light.
- **Use constraints stripped the effect.** "Keep the wearer's view clear" moved everything behind the head; "no
  hit-area look" shrank the floor; "the attack stays brightest" dimmed it. Solve such constraints inside the genre's
  look: see-through layers, dense mass low and close to the body.
- **Cautious numbers.** 150 to 224 live particles against the references' 385 to 870; no layer near SAIYAN's
  Brightness 15 to 60 or its 200 particles a second. Start from the reference layer numbers.
- **Scores built from sheets of the effect alone.** Each criterion was argued from our own sheets; nobody asked the
  one question that mattered. Now a pair shot, pair metrics and a line-up come before any number, and being the odd
  one out caps the total at 70 (`evaluation/rubric.md` rule 5a).
- **Three rounds of polish on a failed concept.** The lead's revision briefs refined the leaf idea instead of
  questioning it. A concept is tested in a line-up after the first complete build, before any polish.

### L61. `PreloadAsync` on bare id strings reports Failure for everything
In a fresh local place, `ContentProvider:PreloadAsync({"rbxassetid://<id>", ...}, callback)` returned Failure for all
28 ids in 0.3 s, including textures that load. The same ids on Decal instances returned Success. Always test loading
through an instance (Decal, ImageLabel, the real emitter). Measured that way, 551 of the 555 catalogued place
textures load in a place that has nothing to do with the reference place (placeId 0); these four fail:
14687560696, 15576935481, 17387207972, 117427578305415.

### L62. Local contrast cannot tell sparkle from cut-out edges
The first version of the pair metrics had a "fine detail" number. The rejected aura scored higher on it (5.06) than
R6-AURA (3.43) and LQ-SAIYAN (2.10): its hard leaf edges are local contrast too. High local contrast together with
fewer near-white pixels than the reference means hard edges, not richness. The measure is now called `contrast`,
is flagged only in that combination, and brief bright events (`twinkle`) stand in for sparkle.

### L63. One revision with the place's textures turned a toy into light (orb demo)
The orb's BUILD 4 used 13 code-made textures, a navy tide bowl and thick ring bands: beside the place's ORB it was an
opaque toy gyroscope. BUILD 5 kept the design and its charge behaviour, moved every particle and beam layer to
catalogue textures starting from ORB's numbers (Brightness 6 to 22, symmetric fades), replaced the opaque meshes
with light (a tide of light with a flat waterline, rings made of four beams: soft glow plus a thin hot line), added
ORB's own dark halo textures at negative LightEmission, and built three scales (large glows; dotted rings and
crescents; motes, glitter and bead sparks). Board: `captures/demos/DEMO-ORB/d4m_pair_board_vs_ORB.jpg` (before,
reference, after). It now reads as light and sits in the reference's family; the reference still wins on fine
filigree up close and on value control at full charge (honest score 67, provisional: no pair shot yet). The lesson
is the order: materials and rendering language first, design behaviour on top.

### L64. Catalogue textures did not load as SurfaceAppearance maps, and one disc is off-centre
Observed on the orb demo, cause not verified: three catalogue ids used as a SurfaceAppearance ColorMap
(18824145778, 107728113301604, 16892471050) each left an opaque untextured ball, while the same ids work on
ParticleEmitters, Beams and Decals. Treat catalogue textures as particle, beam, trail and decal materials; for a
SurfaceAppearance use the package's own maps and test any catalogue id on the mesh before designing around it.
Texture 7922645282 (a bright disc) sits off-centre in its image: with random rotation it scattered stray glow balls
around the core. Check a texture's centring on the contact sheet before giving it `Rotation` or `RotSpeed`, and
measure a ring's or disc's radius as a fraction of the sprite before sizing layers to each other.

### L65. A recipe's Brightness belongs to its sprite size (Haymaker test)
A context-free test agent rebuilt a ground-punch effect from footage with this package (2026-12-05, 50 / 100). It
started its release layers from slash recipes, as the workflow says, and kept their Brightness of 4 to 10 on sprites
of 10 to 24 studs: the release was a white cloud for two of its three rounds. Measured afterwards over all 2,262
emitters in the pack: the median additive Brightness is about 15 up to 6 studs, 10 at 6 to 12, 5 at 12 to 25 and 3
above (`references/particle-systems.md`, "Brightness and sprite area"; `assets/brightness_vs_size.json`). Start a
layer from a reference layer of a similar size, or from the table when the size differs by two bins or more.

### L66. A coloured map is a poor emissive mask (Haymaker test)
`Kit.surface` and `Kit.decal` default the emissive mask to the colour texture. On a vivid green wave map that left
the mesh dark; a grey mask (white where it should glow) with the colour in `EmissiveTint` fixed it in one change.
White-plus-alpha textures are fine as their own mask. The doc comments of both functions now say so.

### L67. Things the package did not say at the place where they were needed (Haymaker test)
Each of these was documented somewhere, or known to the lead, and still cost the test agent time, because it was not
at the function, table or step where the decision is made:
- `Shape = "Cylinder"` with `Direction = "Top"` emits sideways (was in `particle-systems.md` and
  `troubleshooting.md`, not at the `Kit.emitter` keys). Now at the keys, with the `Squash` sign.
- The place's textures are the first choice (was in `SKILL.md` step 8, while `reference-textures.md` and
  `templates/layer-table.md` still said "only where ours is clearly weaker"). Both corrected.
- `references/layers/<KEY>.md` as starting recipes (was in step 2, not in the layer-table template). Added.
- `require(module:Clone())` in Edit mode fails for a module that reads `script.Parent` (not said). Now in
  `templates/runtime/README.md`.
- `KitSelfTest` reported 80 checks with 1 failure when run after `VFXCapture.film` (not said anywhere). Cause found
  on 2026-12-05: the capture harness keeps writing the camera pose and field of view every frame after a film, so the
  `fovPunch` check failed and the fixed-camera checks were skipped. Fixed: `VFXPreview.releaseCamera()`, which the
  self test now calls first (83 / 0 right after a film, tested in a fresh local place).
- The capture module had no exact camera pose and no way to hide the SpawnLocation or a stage prop; the test agent
  edited the view table. Added: pass key `cam`, `spec.hide`, `spec.hideSpawn` (`testing/capture-workflow.md`),
  `DemoStage.build({ target = false })`, and `Fx.demo(opts)` for template-style modules in the DemoRunner.
**Rule:** when a fact is learned, write it where the next builder will be looking when they need it (the function's
doc comment, the template's legend, the workflow step), and remove the older sentence that says the opposite. A
correct sentence in a reference file does not outvote a wrong one in a template.

### L68. A recreation needs its own method and its own scoring (Haymaker test)
The package had no path for "rebuild this clip": no way to measure footage, no board with a video on one side, no
camera matching, and a rubric that caps a recolour at 4 of 15 by design. The agent wrote its own board tool and
took the cap. Added: `references/recreating-from-video.md`, `testing/video_board.py` (checked on the test's own
footage and capture: with `--ours-t0` = slateEnd + segment t the cells line up with the agent's board; `videoStart`
from `index.jsonl` was 0.5 s early), and rubric rule 9 (fidelity replaces originality; a video-board gate at 70).
What the test also showed about quality: three rounds went to timing, silhouettes and a white-out, none to depth.
The hero shapes stayed a stretched sphere and flat cards with 18 code-made textures, and beside the footage every
phase was the simpler picture. Order of work in the guide's section 5 follows from that.

### L69. The aura rebuilt in the place's language was approved in one look (aura rebuild)
The same use card, the same state logic, a new look: every layer from catalogue textures with reference numbers,
built in five tiers (skin, volume, floor, orbit, sparkle), each filmed beside the reference that does it best, a
line-up after the first complete version and after every round. The client, who had rejected the first aura on sight,
said "the aura looks great" on the round-4 line-up boards. The builder's honest score is 75 and the lead agrees: an
approved look is not a finished effect (motion against LQ-SAIYAN, the timed end, the far read).
Recorded where it is needed: `categories/auras.md` ("The rebuild that passed the line-up"), `use-and-context.md`
sections 8 and 9, `examples/DemoAura.md`. What to repeat: show the client a line-up board early; lock an approved
look and fix only what the checks show; try a risky change as a trial against the approved build in a matched pair
and revert when neither the numbers nor the film move.

### L70. Things the aura rebuild had to find out (now written down)
- A texture with an opaque black background is additive only; 18 catalogue ids are marked
  (`reference-textures.md`, "Textures without transparency"; field `opaque_background`).
- Negative LightEmission stacks to black; in green it fringes dark teal at -4; additive green drifts to aqua
  (`particle-systems.md`, LightEmission).
- A reference's signature shape reads as that reference even recoloured (`use-and-context.md` section 8).
- Pair numbers are only as good as their boxes: check them on the bare frame; the tool now flags a filled box
  (`testing/visual-review.md` section 1b, `testing/pair_metrics.py` CHECK THE BOX).
- Beam on a limb face, half-circle ribbon, radial floor streaks, the thin ring 16877946118 drawing at 0.65 of the
  sprite's half-width (`beams-and-trails.md` section 4, `particle-systems.md` Shape, `examples/DemoAura.luau`).
- In `VFXCapture.film` a pass of a loop spec starts something only through `trigger = true` or `during`
  (`testing/capture-workflow.md`, "Persistent effects").

### L71. A score from sheets of the effect alone was 27 points too high (slash, round 4 to round 5)
Round 4 of the slash scored 91 by its builder and 90 by the lead, from sheets of the effect alone and boards whose
reference side nobody read as "which of these two is light". Beside CHARA it was black cut-outs with a violet
outline (`captures/demos/DEMO-SLASH/d1ul_board_three_way_close18_cut2.jpg`, top rows). Round 5 rebuilt it on the
place's textures; the same builder method, now with the reference-language rule, scored the better-looking result a
provisional 64. What changed is not the effect's worth but the yardstick: a row is only scored above the middle
band from a pair shot in one recording.
Recorded where it is needed: `categories/slashes.md` (round-5 list), `particle-systems.md` (Orientation: which way
the picture points; LightEmission: the headline rule on negative values for bodies), `use-and-context.md` section 4
(things that fly keep flying; a line under the floor) and section 6 (several targets),
`testing/capture-workflow.md` (events shorter than a cell, Trail lifetime at slow speed, a silent stop of the
recording, `still_metrics.py` for still boards), `SKILL.md` section 3 (compile sweep after every install).

### L72. Two revision rounds were judged on pictures of half-built effects (orb round 2)
A ParticleEmitter that is outside the camera's view holds no particles. Line-ups and slow sheets that cut from one
distant subject to the next showed every subject under-built in the first 1 to 3 s after the cut, ours more than
the references, and two rounds of orb revisions were steered by those cells
(`captures/demos/DEMO-ORB/d4x_cull_check.jpg`). Rule: every looping subject is in view for 2 to 3 s before a frame
that is judged (`testing/capture-workflow.md` section 2, `testing/visual-review.md` section 1b,
`references/reference-language.md`). The same round showed the two ways to miss "light, not object": all-additive
bodies whiten (BUILD 5, 16.2 % white-hot at full), too many dark layers make a black ball (first rebuild, 72 to
81 % of the box darkened). The body that worked is a smoke texture at negative LightEmission with high Brightness
round a small constant white core (`categories/energy-orbs.md`, round-2 list).

### L73. Scaffolds in the library's language are still not the bar (kit patch 7)
The four runtime templates were rewritten on catalogue textures with reference numbers
(`evidence/tests/TPL7/`). Each now belongs to the same kind as its nearest reference and each is clearly weaker:
small in the frame, sparse, near white on a daylight sky, short afterlife. Written into
`templates/runtime/README.md` ("Known limits"). Three engine facts came out of the work and are in the guides: a
loop's first particle comes 1 / Rate seconds late (`particle-systems.md`), a moving emitter drops its unlocked
particles in per-frame clumps (`categories/projectiles.md`), `Kit.estimate` does not see templates cloned per limb
(`testing/clean-place-and-performance.md`).

### L74. A slash that passed its own sheets was the odd one out beside the reference in one shot (slash Phase B)
The first pair recording of the slash beside CHARA showed what stills had not: ours brightened the scene where the
reference darkens it (net gain +5.3 against -4.9, darker pixels 15 % against 52 %) and stood still where the
reference changes every frame. One round of dark copies in front of negative-LightEmission light, a needle instead
of a round flare and a smaller light moved it into the family (`categories/slashes.md`, Phase B list). Rule
unchanged and confirmed: the pair shot comes before tuning, not after.

### L75. The machine voided half a round and nothing said so (2026-12-05)
A foreign process took 41 GB; for 25 minutes three agents recorded passes with stalls of up to 2.4 s. One agent
found it by logging frame times and looking at memory; the takes are named void in its scorecard. The effect was
first blamed on covered windows, which was wrong: covered windows had recorded normally all night. Rules in
`testing/capture-workflow.md` section 8. Also from that night: an agent started Play in a place that was not its
own (read the studio id twice), and a still board at the references' own distances showed a projectile to be a
hairline beside their bodies, which its own close sheets had hidden (`categories/projectiles.md`, round-2 list).

### L76. The explosion's 90 was 56 beside the reference (explosion round 7)
Round 6 scored the explosion 90 from its own sheets. Put on still boards at the reference's own cameras, the same
build held a quarter to a fifth of the reference's screen share, read as objects where the reference is see-through
light, and re-scored 56. The rebuild on catalogue textures reached an honest 66 in one round and is still the odd
one out at the hit frame (a flat white ball where the references keep colour and structure). Third demo in a row
with the same finding (L71 slash, L74 slash pair, this one): a score that was never set beside the reference at the
reference's distance is a claim. The still proof costs minutes and comes first.

### L77. Two numbers in one brief pulled against each other, and the builder said so (explosion round 7, part 2)
The lead asked for a screen cover near the reference's and, in the same brief, for a body no wider than the
gameplay radius. At the reference's camera the second makes the first impossible. The builder kept the rule that
follows from the use, did not add white to win the number, and wrote the arithmetic into the scorecard; the lead
withdrew the target. For briefs: a number copied from a reference is a target only after it has been checked
against the use rules in the same brief; size is compared by matching the cast to the reference (radius-matched)
and the camera to the subject (scale-matched), not by a cover percentage. Same part, on the build: the "fireball"
had been small flipbook pieces under white glow, found by laying the flipbooks out as a texture wall
(`categories/explosions.md`, round-7 list).

### L78. The client liked what the lead had scored as failing, and the "fault" was two different things (slash, Phase B part 2)
The lead reported the slash as "67, not passing"; the client, who had played it, answered that it looked great. The
measured gaps were differences from one reference, not faults a viewer sees. The look was locked and only visible
faults were fixed, each with a matched before / after board. One of those fixes ("lines past the reach") then cost
the hit moment the client had liked, because the lead's fault list had lumped range tellers together with
hit-confirm flair (`categories/slashes.md`, Phase B part 2 list). Rules: say what is a fault and what is a tuning
note before leading with a score; when a look is approved, change it only where a viewer sees a fault; show every
change beside the approved build so the client picks; and test a rule against the use of each layer before
applying it to all of them.

### L79. A kit update was checked by counting instances; whether the approved looks still BUILT the same was not known (kit patch 9)
Kit patch 9 changed six kit files. Its check ran every demo (build, play, reset, instance counts back to the start),
which proves nothing leaks and says nothing about the look. Two of the looks had been approved by the client. The
lead hashed every property of the built templates in the client's place (old kit) and in a scratch place (new kit):
slash, aura and orb were identical, which took minutes instead of a film round. The first hash of the aura did
differ, in the per-limb parts only: a rotated attachment's CFrame held float noise that printed as "-0.0000" in one
place and "0.0000" in the other. Rules: before a kit update, note `TemplateFingerprint.report()`; after it, rebuild
and compare; a changed hash on an effect nobody edited is a regression to explain before anything is filmed; and a
comparison of built numbers rounds them and drops the sign of zero, or it reports noise as change
(`testing/TemplateFingerprint.luau`, `testing/capture-workflow.md` section 8). What it cannot prove is playback:
keep one matched before / after pass per approved effect for that.

## Part 4: From the revision of the sixth demo (1.1.0 pass 2b)
One line each; the recipe or the measurement is at the path named. The demo ("Tempest Verdict", build 6) scored 70
in the lead's review: these are lessons of a round that improved on the trial and did not reach the references.

- **L80. A `Beam` whose texture is not loaded is drawn as a solid slab; a sprite is not drawn at all.** First use of a
  strip without `Kit.preload`: solid quads for 0.18 s (`evidence/tests/KIT11/beam_strip_first_use_cold.jpg`). Preload
  before the first cue; in a heavy place also keep each strip on a hairline loop beam (`categories/lightning.md`,
  "Drawn strike", defect; the builder's slabs after preload: `evidence/demos/DEMO-ULTIMATE/d6b03_dbg.jpg`, cause not established).
- **L81. Light boards hid that defect for three revisions.** A slab and a bolt are both "a bright line" in daylight;
  the dark-backdrop pass comes before any score for additive beams (`testing/visual-review.md` section 3;
  `evidence/demos/DEMO-ULTIMATE/d6b03_lineup_dark.jpg`).
- **L82. A second take in the same Studio process hides it too.** The texture stays loaded across Play sessions
  (`evidence/tests/KIT11/beam_strip_first_use_second_session.jpg`): judge first use from a fresh process.
- **L83. A bolt is several drawn shapes in 0.2 s, not one line that fades.** Three strips in three windows, another
  order per bolt (`categories/lightning.md`, "Drawn strike"; `evidence/demos/DEMO-ULTIMATE/d6b_before_after_hit.jpg`).
- **L84. Core and falloff belong in the strip's texture.** Stacked `FaceCamera` beams lose their order on a path
  with corners (`evidence/tests/KIT11/beam_order_stepped_path.jpg`); soft partners may land in any order.
- **L85. The `Cylinder` emitter's axis lies in the emitting face, never along it** (the part's X axis for Top, Bottom
  and Front; its Z axis for Right; Back and Left not filmed), and Outward is radial from that axis: a wheel, not a fountain
  (`evidence/tests/KIT11/cylinder_emitter_front.jpg`, `evidence/tests/KIT11/cylinder_emitter_top.jpg`;
  `references/particle-systems.md`, "Shape and emission volume"). This is the cause L45 did not isolate.
- **L86. An exact edge needs the texture's drawn fraction.** Scale the floor mesh by radius / fraction: `court_ring`
  0.90, `shockwave_ring` 0.82, `lichtenberg_*` 0.94 (`references/texture-design.md`; `categories/ultimates.md`,
  "The floor shows the exact edge").
- **L87. The one peak sheet of a pass shows one hit.** On an 8 s effect with several hits it picked the wrong frames
  (on the 8.3 s test effect: the fade at 9.06 s); `-Cues` gives a row per cue
  (`evidence/tests/KIT11/long8_r1_wide_cues.jpg`; `testing/capture-workflow.md` section 4).
- **L88. A pair pass must start early enough for the reference's own run-up:** `from <= our hit - the reference's
  time to its hit`, or its hit is outside the pass (`VFXCapture.pairWindow`; `testing/capture-workflow.md` section 4).
- **L89. Twinkle is a share of what moves, and blind on a bright background.** 100+ small glints did not move it
  on a finisher that animates the whole zone (`evidence/tests/KIT11/glint_twinkle_grid.jpg`;
  `testing/visual-review.md` section 1b, "What the twinkle number sees").
- **L90. A finisher of equal bolts on one cue reads as bars round the zone.** Uneven places, widths and delays
  (0 to 0.12 s), a trunk, after-strikes (`categories/ultimates.md`, "The finisher is a trunk and side bolts").
- **L91. The picture thinned out 0.35 s after the hit, and the storm sat above the player's frame.** Both stood on
  build 6 (`evidence/demos/DEMO-ULTIMATE/d6b15_lineup_dark.jpg`, `evidence/demos/DEMO-ULTIMATE/d6b13_player_hit.jpg`): check residue at +0.35
  and +0.9 s, and the steady stage from the player's camera, before the hit is polished.
- **L92. The lab's HTTP bridge is Edit-only (L14), so a look change costs a Play restart.** No reload of one module
  in a running client was built: `require` caches the module for the session and the client cannot fetch. Batch the
  changes of a round into one restart; `VFXCapture.film` after `build(true)` in the new session.

## Part 5: From rounds 2 and 3 of the sixth demo's revision (1.1.0 pass 2c (final))
One entry each; the guide sentence is at the path named. The demo went from 70 (build 6) to 74 (build 7) to **76**
(build 8, the last round) in the lead's review; the target of 90 was not reached (`examples/DemoUltimate.md`,
`evaluation/scorecards/DEMO-ULTIMATE.md`). What moved the lead's score in round 3: motion (+1, a hit window made of
staggered brief shapes) and timing and impact (+1, the inside view and the hit reaction). What did not: texture, where
the heart's drawn body reads only at close range.

- **L93. The cheapest matched before / after is the previous build frozen as a second module.** Its own `KEY` and its
  own props name (a shared props name let the old build's idle clean-up destroy the new build's dummies mid-film);
  side by side in one frame or as a second pass of one recording; working states frozen per fault the same way
  (`testing/capture-workflow.md` section 8; every round-3 board of `examples/DemoUltimate.md`).
- **L94. The reference's own numbers move: film a control pass of your previous build beside it.** LOVE-SKILL's
  twinkle measured 15.3 to 43.0 % in four passes of one round; one pass with no flag proved nothing. Several passes,
  quote the spread, film at 55 fps or more (`testing/visual-review.md` section 1b;
  `evidence/demos/DEMO-ULTIMATE/d6d10_pm_pair_love_r7_hit025_low.jpg`).
- **L95. A flipbook taken from a reference can hold frames that are off-theme.** Look at every frame on a dark ground
  before using a sheet (crescents and crossed rings in a glint sheet; a bat-wing sheet read as cotton and birds)
  (`references/texture-design.md` section 0; `evidence/demos/DEMO-ULTIMATE/d6d03_f2_zoom.jpg`).
- **L96. A held white heart defeats the twinkle measure, and the references' first 0.25 s is many brief shapes.** The
  median under a held heart is high, so no glint inside it counts; NO HOT CORES and NO SPARKLE pull against each other.
  Staggering foot pops, spike bursts, stars and rays one to three frames apart raised twinkle 2.3 to 3 times and the
  flag still stood (`testing/visual-review.md` section 1b (d); `evidence/demos/DEMO-ULTIMATE/d6d12_f2_strip_a.jpg`).
- **L97. A reference ring texture with its own glow cannot be a hairline.** 16877946118 fills a floor band at `Emissive`
  2 and above; the clock line became thin only on a texture with no glow (`hairline_ring`)
  (`references/texture-design.md` section 5, "Storm rings"; `evidence/demos/DEMO-ULTIMATE/d6d07_f5_urge_zoom.jpg`).
- **L98. A flipbook that carries its own glow sums to a band at high brightness.** Arcs at `Brightness` 5 to 7 along a
  floor band became a solid white band in daylight; at 1.3 they read as arcs (`references/artistic-direction.md`
  section 3; `evidence/demos/DEMO-ULTIMATE/d6c07_urge.jpg`).
- **L99. A plan camera above a canopy sees only the canopy.** Film the edge against markers from under it (y 15.5,
  FOV 112) (`testing/visual-review.md` section 2; `evidence/demos/DEMO-ULTIMATE/d6c18_under.jpg`).
- **L100. Film from inside the effect before scoring a hit.** Halos and glows that are right at 60 studs whited out a
  player standing in the zone; found after the pair metrics, the trim moved the numbers just measured
  (`testing/visual-review.md` section 2; `evidence/demos/DEMO-ULTIMATE/d6c13_inside.jpg`,
  `evidence/demos/DEMO-ULTIMATE/d6c17_inside.jpg`).
- **L101. The capture is 30 fps: a 60 fps strip of a hit window is a film at `speed = 0.5`**
  (`testing/capture-workflow.md` section 2; `evidence/demos/DEMO-ULTIMATE/d6d12_f2_strip_b.jpg`).
- **L102. White-hot counts only pixels whose three channels are all over 0.90.** A drawn body in warm cream in front
  of a white glow lowers it while the picture looks as bright; a deep tint at high `Brightness` keeps it
  (`testing/visual-review.md` section 1b (e)).
- **L103. A grey-shaded explosion flipbook at low `Brightness` with a pale tint turns olive.** The reference drives it
  deep at 13 to 15 (`references/artistic-direction.md` section 3; `evidence/demos/DEMO-ULTIMATE/d6d01_f1_heart.jpg`).
- **L104. Pair-metric boxes belong in a file**, reused every round; the tool does not save them
  (`testing/capture-workflow.md` section 4, "Line-up, before / after and pair boxes").
- **L105. Per-target reactions must outlast or sit outside the finisher's heart.** Hit and no-hit rows were identical
  on the hit frame until each struck character got a `Highlight`, which draws over the particles in front of it
  (`references/mesh-vfx.md` section 9; `categories/ultimates.md`; `evidence/demos/DEMO-ULTIMATE/d6c14_react.jpg`,
  `evidence/demos/DEMO-ULTIMATE/d6d13_f4_react.jpg`).
- **L106. A camera inside the effect needs a distance-aware layer.** Splitting the hit's big soft layers into an
  outside and an inside template, picked per client by the local camera's distance on the hit frame, removed the
  whiteout from inside without touching the outside picture; the choice is made once and was filmed on one client
  only (`categories/ultimates.md`, "Distance-aware heart"; `evidence/demos/DEMO-ULTIMATE/d6d05_f3_inside.jpg`).
- **L107. A film pass list has a time budget; a wrapper that drops `film`'s second return value loses the last pass
  silently.** The demo's own harness said "done" twice with a pass missing; a 0.25x pass costs four times its span
  (`testing/capture-workflow.md` section 2, "Time budget").
- **L108. Say where the test lens is against the scripted hit points.** A side bolt landing on the inside camera
  washed a frame gold; a debris shape crossed a close lens as a dark blot (`testing/visual-review.md` section 2;
  `evidence/demos/DEMO-ULTIMATE/d6d13_f4_react.jpg` at +0.20 s).
- **L109. Light behind a soft body is not seen.** A drawn heart behind its glow and a belly light behind the cloud
  deck showed nothing; in front, with dark puffs in front of the light, both read (`references/artistic-direction.md`
  section 3; `evidence/demos/DEMO-ULTIMATE/d6d13_f6_belly.jpg`).
- **L110. A drawn body has to read at the distance the effect is judged from.** The heart's fireball body read at
  34 studs on dark and was a white mass at 60 studs and in daylight, so texture stayed at 10 in the lead's review.
  Not tried: a heart that is mostly the drawn body with a small white core, or an own drawn flipbook
  (`categories/ultimates.md`; `evidence/demos/DEMO-ULTIMATE/d6d11_f1_heart_zoom.jpg`,
  `evidence/demos/DEMO-ULTIMATE/d6d15_lineup_scale.jpg`).

## Part 6: From the Storm Eye (the bar, 1.3.0)

The Storm Eye (`examples/DemoStormEye.md`, `craft/the-bar.md`, `craft/recipes/storm-aura.md`) is the effect the client
named the bar. These are the measured facts its rounds found; its looks are in `craft/anti-patterns.md`.

- **L111. A Highlight's fill is drawn over every particle on the highlighted body.** se5a and se5b's flames, arcs and
  glowing eyes on the rig were invisible under a fill at transparency 0.78. Keep body Highlights to the outline
  (`FillTransparency = 1`) and colour the body with a ForceField-material shell clone (each limb x1.1, welded) or the
  particles themselves.
- **L112. `stripSoft` and `stripThin` light only about the middle fifth of a Beam's width.** Lids at widths 3.8 / 1.9 /
  0.75 drew hairlines (se5c). Check any strip on one solid test Beam (Texture "", red) beside the textured one and scale
  widths to match (x4 here).
- **L113. Disc `ShapePartial` fills from the rim inward.** 1 fills the disc, 0.14 is a thin rim band. A ring wall needs
  a low value (0.08-0.2).
- **L114. A Beam cannot be jagged.** One Beam between two attachments bends only into a smooth curve, however the
  attachment axes are rolled. Lightning is a polyline of straight Beams (CurveSize 0) over points the module re-rolls.
- **L115. A dark `glowSoft` particle is nearly invisible under additive layers.** It shows only its small middle.
  Overlapping smoke puffs at negative LightEmission (about -1.2) make a dark mass that thin bright lines read against.
- **L116. A flat sigil must face the camera.** A horizontal hexagram is edge-on to a low gameplay camera; build its
  plane from the camera each frame on the client.
- **L117. `Kit.play` restores its intro items' `TimeScale` to 1 when the intro ends.** A half-speed review set before
  the intro ends is undone; set `TimeScale = 0.5` after it (the delivery film, `craft/the-bar.md` section 5).
- **L118. `video_capture` gives about 30 fps with jittery spacing; forcing `fps=30` duplicated 18 % of the frames.**
  Encode with `-fps_mode passthrough`; for 60 fps film at half speed and `setpts=0.5*(PTS-STARTPTS)`.
- **L119. HDR10 (PQ) uploads came out flat on TikTok; HLG with the whole picture lifted glows.** SDR white x3 and
  cores to 1000 nits measured median 163-185 nits and 43-47 % of the frame above SDR white (`testing/hlg_nits.py`).
## Part 7. The RoseMoon test combo (2026-12-08, first effect made from the bar alone)

Brief: "make me a 3 combo slash vfx", then "make it a pink with another color, just not black to be unique". Five
versions (rm1a-rm1e) in one session; record `demos/records/RoseMoon.md` in the lab.

- **L120. Two additive hues that overlap make white.** Pink light over a teal haze (rm1b), or seven overlapping pink
  fills (rm1c), saturated to lavender-white: the green channel of the pink clips first. Keep the second colour out of
  the first colour's additive stack (beside it, not under it), and draw a large lit area with fills at LightEmission
  about 0.25, not 1.
- **L121. "Not black" includes the dark partners.** Deep teal #05323d at LightEmission 0 read as black on screen, in
  the cut-line partners, the fan partners and the floor tear. A mid-dark #0f5c6b still gave the contrast and read as
  the second colour.
- **L122. A 180 degree blade turn between two keys swings out sideways.** The overhead finisher went from a blade
  cocked back to a blade forward-down in one segment: the interpolation took it out to the side (cut plane 35 degrees
  from flat). One pass-through key with the blade straight up made it a vertical cut (79 degrees).
- **L123. Land the stepping foot a frame or two after the cut.** Feet that landed before the pelvis came forward
  stretched the leg 0.45 stud past its length (IK clamped); landing 0.02-0.03 s after the cue fixed all 40 samples
  and the foot now slams down with the blade.
- **L124. A downward cut's forward fan goes into the floor.** Only the backward fan shows, spraying up. Trim it, or
  it stands over the effect like grass.
- **L125. A stream that runs straight away from the gameplay camera is invisible.** The moon-to-blade streams were
  lost from behind the caster and read only from the side. Check every stream from both cameras, and keep its
  curve small: CurveSize plus or minus 5 on a 10-stud stream bent it into a lasso.

## Part 8. The creator-clip study and the grade A/B (2026-12-08)

The client: "Study what makes these Roblox VFX work" (four TikTok clips, watched at 60 fps). Study
`references/studies/creator_clips_2026-12.md`; rules `craft/frame-devices.md`. The A/B was on RoseMoon rm1e's
finisher, speed 0.25, "side" camera (`lab:captures/study/grade_ab_2026-12-08/`).

- **L126. A darkening grade on the hit frame makes the effect the brightest thing on screen.**
  - The grade: ColorCorrection Tint (222,214,255), Brightness -0.2, Contrast 0.4, Saturation 0.15, snapped on the
    contact frame, released over 0.42 s.
  - Result: ground luma 109 → 45, and about 3x the saturated pixels, with the effect's pink and teal kept.
  - All four creator clips react on the hit frame, and four of their five devices go darker or greyer, not white.
- **L127. A ColorCorrection grade tints and dims the effect too.**
  - A lilac tint turned the teal partner blue. Keep the tint inside the effect's hue family, or near neutral.
  - While the grade was on, no pixel stayed above 240, the effect's white cores included. The whites return as it
    releases.
  - To darken the world but keep the whites, darken the world itself: sky or backdrop, with the effects at
    LightInfluence 0. One clip did this; not built here yet.
- **L128. A grade that fires a beat early darkens the wind-up instead of the hit.** Our first takes fired about
  0.15 game-s before the visible strike, and the strike then landed in a world already recovering. Fire the grade
  from the contact event, not from a timer.
- **L129. Repeated frames in creator captures are the recorder, not hit-stop.** The four clips ran at 30-58 fps
  inside 60 fps files, and the repeats fall between hits as well as on them. Never copy a "hold" from such a clip as
  designed hit-stop without checking its frame times.
- **L130. A black Highlight fill on the struck body makes the contact point unmissable, and it covers everything in
  front of the body.**
  - Measured on RoseMoon's finisher: 0 → 1,000-1,400 near-black pixels in the target box for 4 game frames. Without
    it, the target was a grey smudge behind white streaks.
  - The fill also hid the cut line and streaks crossing in front of the body, so the figure read as a cut-out on
    top.
  - Deep teal #0f5c6b (a "not black" palette) read almost as well.
  - When a re-run looks for the Highlight by name, it can hook the previous cast's copy, which is still waiting for
    its delayed destroy: take the instance created by this `play`.
