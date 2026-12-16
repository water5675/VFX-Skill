# Troubleshooting: symptom -> investigation -> root-cause fix

Fix causes, not symptoms. "Add more particles", "raise Brightness", "make it bigger" and "add bloom" are not fixes;
they are listed under "Do not" where people reach for them. Every fix is proven by a matched before/after capture
(`templates/revision-log.md`). Reference evidence paths are package-relative.

How to use: find the symptom, walk the investigation in order (cheapest and most common cause first), stop at the
first confirmed cause, apply its fix, refilm the same passes.

---

## Flat slash
Seen as: a sticker in one plane; vanishes from the side; reads as a smear, not a cut.
1. **Orientation.** Is the crescent laid in the cut plane (VelocityPerpendicular, or a mesh crescent aligned to the
   swing) or facing the camera? CHARA lays its crescent nearly flat in the cut plane, tilt 8.5 deg (`chara_study.md`).
2. **One cut line.** Do all directional layers (crescent, VelocityParallel streaks, thrust) share one line at the
   blade's reach? Use `VFXAnim.partCFrameAt` at the cue time to place them.
3. **Value inside the shape.** Is there a dark body inside the coloured edge (LE -5 or #000000 layer)? Without it the
   slash is one flat colour (`evidence/ref/CHARA-COMBO/s04_L1_flipbook_only_slow_0_25x.jpg`: darkness carries the shape).
4. **Length.** Do streaks stretch along velocity (Squash up to about 2, VelocityParallel)? CHARA streaks cross the frame
   (`evidence/ref/CHARA-COMBO/s04_L2_speedlines_slow_0_25x.jpg` +0.192).
5. **Breakup.** Does the band tear into flakes (a breakup flipbook on a thrust layer, drag 3) instead of fading?
6. **Body.** Does the rig have >= 0.3 s wind-up, 2-3 fast contact frames and a brake? (`animation-and-timing.md`)
7. **Edge-on plane.** Does the cut vanish from some angles (the side of the cut plane)? A mesh crescent lying in the
   cut plane has zero width seen edge-on. Add a camera-facing Beam along the same arc carrying the same strip (its
   `TextureMode` Stretch) so some body is always visible. Confirmed on film (side view sheets
   `captures/demos/DEMO-SLASH/d1rg_*side*`; `mesh-vfx.md` section 4).
Fix the first failing item. Do not: add a second identical crescent, widen it, or brighten it.

## Weak explosion
Seen as: a pop with no weight; big but not powerful.
1. **Anticipation and dip.** Is there a build and a 0.2-0.4 s withdrawal before the hit (LOVE windows close 0.3-0.4 s
   early)? Without the dip the hit has nothing to contrast with.
2. **One cue frame.** Do all impact layers fire on the same frame? Staggered delays smear the hit.
3. **Order from lifetimes.** Is something biggest at birth (flash, needles) and the body peaking 0.04-0.07 s later
   (`evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`)?
4. **Expansion speed.** Do needles or streaks leave at hundreds of studs/s with short life (LOVE 273-535 studs/s, life
   <= 0.17 s), then drag-decelerated bodies follow?
5. **Contrast.** Is the whiteout brief (0.05-0.10 s) and followed by saturated mid tones and black (smoke, black twin
   rings)? A long white blob reads as overexposure, not force.
6. **Scale jump.** Is the hit clearly larger than the charge (LOVE 19-stud charge -> 70-80 stud hit sprites)?
7. **Secondary bursts and debris.** Are there at least 3 motion types (radial, upward debris with gravity, hanging smoke)?
8. A filled ground disc reads as a flat plate at 60 to 120 studs for the frames before it thins
   (`captures/demos/DEMO-EXPLOSION/d2sl_wide_d60.jpg` at 1.185 s). Open: round 4 starts it as a thin ring.
Do not: raise counts or Brightness, add a bigger ring.

## Reads as an object, not as light
Seen as: beside a reference it looks like a prop, a costume piece, a toy or cut paper: opaque mid-value shapes with
hard edges, where the reference is see-through, white-hot in the core and coloured in the falloff. A requester
rejects this in one look ("nothing like the auras in the studio place": the leaf aura, lessons L60; the orb before
its rework, L63; the slash that was black cut-outs with a neon outline).
1. **Materials.** Are the hero layers on code-made textures or opaque meshes? Move every layer a viewer looks at to
   place textures (`reference-textures.md`) on particles, beams and trails, and start each from a reference layer's
   numbers (`references/layers/<KEY>.md`). This one change took the orb from a toy to light in a single revision.
2. **Blend.** Count the layers with LightEmission at or near 1 and a transparency that never reaches 0 for long. If
   the body of the effect is LightEmission 0 at full opacity, it is paint. Dark layers are partners and grounding,
   never the body.
3. **Value structure.** Is there a white or near-white core with the hue in the falloff, at three scales (large soft
   glow, mid shapes, tiny crisp sparks)? One flat hue at one scale is a sticker.
4. **Motion.** References restart constantly: hundreds of particles a second living tenths of a second. A few slow
   long-lived shapes read as things.
5. **Theme check.** Can the theme be drawn as light? A leaf, a feather, a gear or a chain drawn literally is an
   object; the same idea as a flame that curls like a leaf is energy (`artistic-direction.md` section 7).
6. Measure it: `testing/pair_metrics.py` on a pair shot with a bare frame flags OBJECT NOT LIGHT, NO HOT CORES,
   HARD EDGES and STILL.
Do not: add glow layers on top of the object, raise Brightness, or polish the concept. Replace the materials, and
if the concept itself is a thing, change the concept.

## Generic aura
Seen as: "particles around a character"; no identity; looks like every other aura.
1. **Coverage method.** Skin the body (beams between attachments) or a halo larger than the body? Pick one on purpose
   (`auras_cross_study.md` rule 1).
2. **Silhouette.** Does the aura keep the character's centre clear and read as one shape at 20-25 studs
   (`evidence/ref/R6-AURA/b13_wide_steady.jpg`, `evidence/ref/GALACTIC-AURA/b15_wide_steady.jpg`), or bury it
   (MONARCH arcs 17-19 studs on a 5-stud body)?
3. **Dark.** Is there a dark (LE -4 to -10 cloud, #000000 core)? KING has none and washes out
   (`evidence/ref/KING-AURA/b14_wide_steady.jpg`).
4. **Circulation.** Does energy move with intent (rise, orbit, tangent swirl, trails that drag behind a moving rig) or
   just puff in place?
5. **Ground stack.** Is there a flat layer under the feet (VelocityPerpendicular, y -2.7 to -3)?
6. **Motif.** One thematic element (black hole, sigil, crown, spear) that only this aura has.
Do not: add another particle layer of the same kind.

## Thin aura
Seen as: the wearer is perfectly readable, but looks decorated, not powerful; next to a reference aura it is a
mannequin with tufts and a floor ring; at 60 studs only a tint is left (aura demo, round 1:
`evidence/demos/DEMO-AURA/d3d_full_player_10.jpg` and `d3d_full_wide_60.jpg` against
`evidence/ref/R6-AURA/b13_wide_steady.jpg`). It is the opposite failure of "Generic aura", and it comes from reading
"keep the body clear" as "use little".
1. **Scale of the largest piece.** Is anything in the aura as large as the body? If every piece is limb-sized, there
   is no far shape. One or two pieces at body scale or larger carry it (`references/use-and-context.md` section 5).
2. **Where the mass sits.** The reference auras wrap the figure: light on the skin, a volume around the body, a
   floor layer, orbiting pieces. Keep the body readable with see-through additive layers and a clear face, not by
   moving everything behind it: an aura built only as a piece behind the back read as a backpiece and was rejected
   (lessons L60). Thin, see-through layers in front; the denser volume around and behind.
3. **Values inside the hero sprite.** A wisp with one value and a thin outline reads as a blade of grass. It needs a
   dark base or edge, a saturated mid and a small bright core, and a silhouette that says what it is in one frame.
4. **Floor motif on a light floor.** Does it have an opaque dark body under the glow?
5. **Budget.** Compare `Kit.liveCurve(root).loopSteady` with the aura budget (400-900): round 1 ran at 48.
Failed experiments worth knowing (round 1, revision 3): making the soft shade decal under the sigil more opaque
(transparency 0.5 -> 0.22) gave **no visible gain** on a white floor (`d3c_full_wide_light.jpg` against
`d3d_full_wide_light.jpg`); widening the floor light (range 9 -> 13, peak 1.1 -> 1.5) made the state visible at 60
studs as a green pool but gave no shape, and four such lights turned the floor green
(`d3f_4_wearers_wide_22.jpg`).
Do not: fix it with brightness or a bigger light.

## Weak projectile
Seen as: a ball that slides; no speed; the hit feels disconnected.
1. **Locked vs unlocked.** Body layers `LockedToPart`, spill and swooshes in world space so the motion builds the tail
   (FIREBALL). Everything locked = no tail; everything unlocked = no ball.
2. **Spawn spacing.** Is speed / Rate <= 2-3 studs on the spill layer? At 160 studs/s and Rate 20 the tail beads
   (FIREBALL, `fireball_study.md` section 4, sheet `evidence/ref/FIREBALL/s13_moving_-Z_160_studs_s_side.jpg`).
3. **Tail length.** At 100 studs/s about 1.5 ball widths of solid colour (`evidence/ref/FIREBALL/s11_moving_-Z_100_studs_s_side.jpg`
   shows the reference only reaching this at 100 studs/s and above).
4. **Head-on read.** From ahead or behind the tail is hidden: is there a forward-facing streak or stretched leading
   flare, and a receding ring or spray behind?
5. **Core.** A pale locked core about 1x the carrier with a darker character band, not a uniform glow.
6. **Impact transition.** Does the projectile hand off to an impact on the hit frame, with the trail ending on its own
   (Trail Lifetime, wake particles <= trail life)? FIREBALL's tail disappears 0.15-0.2 s after a stop with nothing to
   mark it.
Do not: make the ball bigger or brighter.

## Clutter
Seen as: busy, noisy, the main shape lost.
1. **Hierarchy.** Write the layer table roles; is there exactly one primary per phase?
2. **Ladder test.** Film primary only, then add groups; cut every group that adds nothing at 1x gameplay distance
   (CHARA `s04` method).
3. **Value.** Do several layers share the top value at once? Demote all but the primary.
4. **Sparkle.** Are there clouds of mid-bright dots over the primary? Replace by a few very bright small ones over dark.
5. **Overlap in one place.** Are many layers stacked at the same point and size? Spread them across scales and depth.
Fix by deleting and demoting, never by adding contrast layers on top.

## Cheap look
Seen as: technically fine, artistically low-end.
1. **Textures.** Placeholder, generic soft dots or code-made shapes on hero layers? Shapes need designed silhouettes
   (flipbooks that change shape over life). The place's textures are the first choice for every layer a viewer looks
   at (`reference-textures.md`); a code-made hero texture with uniform line weight is the usual reason an effect looks
   simpler than its reference at every phase (lessons L60, L68).
2. **Geometry.** Rectangular parts, plain spheres, flat discs where a crescent, wedge, ribbon or ring band is needed
   (`mesh-vfx.md`)?
3. **Easing.** Linear size and transparency ramps (`animation-and-timing.md` section 5).
4. **Composition.** One plane, one scale, no ground contact, no ZOffset order (`artistic-direction.md` section 5).
5. **Colour.** One tint everywhere, or many unrelated hues (`artistic-direction.md` section 3).

## Unreadable on a bright sky
1. Dark partner missing or too weak? Add the same shape at LE -5..-1 or near-black at Brightness 0-1, ZOffset slightly
   lower (`evidence/ref/BLEND/blend_sky.jpg`; `evidence/ref/ORB/s09_all_without_dark_halo.jpg` vs `s09_all_layers.jpg`).
2. Primary at LE >= 0.5 with high Brightness? Additive washes to pale on bright backgrounds; lower LE or Brightness on
   the body and keep additive for the core.
3. Mixed hues under high Brightness clip to white; use pure primaries or Brightness 1-3 (TRAIL study).
4. Dark smoke reads pale blue against the sky? `toon_smoke_4x4` at `LightEmission = 0` did in the explosion/slash
   demos; `void_smoke_8x8` stays dark violet. Check dark smoke against the light backdrop (slash builder, round 2).
5. A dark layer turned into opaque magenta paper at a negative `LightEmission`? One builder saw dark flame sprites at
   `LightEmission = -5` render that way. The references' own -5 layers render dark in the audit captures, so the cause
   is the combination (texture colour, tint), not the value alone, and it was not isolated. Film every
   negative-`LightEmission` layer alone on the light backdrop before keeping it; `LightEmission = 0` with a dark tint is
   the safe dark partner.
6. A thin, half-transparent dark beam over bright sky reads as pale blue-grey haze, not as ink (isolation sheet
   `captures/demos/DEMO-SLASH/d1sb_iso_BandInk_slow_cue2_0_25x.jpg`). Make the band near-opaque with a violet rim
   (`d1sg_close_slow_cue2.jpg`, same folder). Taper it by width, not by transparency (`beams-and-trails.md`). Confirmed
   on film.
7. Bright gold layers (charge, tail) go pale on a light floor without a rust or maroon dark partner
   (`captures/demos/DEMO-EXPLOSION/d2si_phase_board_wide_bg_light.jpg`). Open: not fixed yet (explosion, round 4).

## Unreadable on a dark backdrop
1. Shape carried only by negative-LE or black layers? They vanish on black (LOVE `evidence/ref/LOVE-SKILL/r07_wide_bg_dark.jpg`).
   Give the primary an additive edge or core.
2. Check the dark pass every round; it is a separate failure from the bright one.
3. Ink shapes vanish on a dark backdrop? Give them a thin violet rim. A rimmed ink shape reads on dark ground and stays
   plain ink on light ground (`captures/demos/DEMO-SLASH/d1rh_close_18_dark.jpg` -> `d1sh_close_18_dark.jpg`). Confirmed
   on film.

## Washed-out bloom
1. Count layers at Brightness > 10 that overlap at the peak; more than the core is the usual cause.
2. Additive (LE >= 0.5) bodies stacked on additive bodies: change the body to LE 0-0.2 or negative.
3. Whiteout longer than about 0.1 s? Shorten the flash lifetime.
4. Place lighting: the package assumes Bloom 1 / 24 / threshold 2. A place with stronger bloom needs the values in the
   handoff; do not tune an effect for a different place's bloom without saying so.
5. The hero (a mesh cut, a ball) washed out at the hit? Bright, light-coloured particles drawn over it wash it out.
   Keep sparks and glints to the sides or behind the hero in depth, or lower their count at the hit frame. On a
   `Kit.surface` hero, check `Emissive` too: `Emissive = 7` blew a violet hero to pink-white and `Emissive = 4` held the
   hue (slash builder, round 2).
6. A dark ring appears under a whiteout? The shock ring's dark partner shows through the flash. Fade the dark partner in
   late; that removed it (`captures/demos/DEMO-EXPLOSION/d2sk_close_slow_0_25x_from_0_97.jpg`). Confirmed on film.
7. Lilac in a coloured texture clips to white? `Brightness` 1.6 clipped it and 1.1 to 1.15 held it. Values between were
   not tested, so the threshold is "somewhere above 1.15" (slash builder, rounds 3 and 4). Round 3's report of clipping
   above about 1.1 named no sheet and was not isolated.
8. A white cloud where large sprites overlap (a release, a shock front)? A recipe's Brightness belongs to its sprite
   size: the pack's typical additive Brightness is about 15 up to 6 studs, 10 at 6 to 12, 5 at 12 to 25, 3 above
   (`particle-systems.md`, "Brightness and sprite area"). Slash-recipe values of 4 to 10 on 10 to 24 stud sprites
   whited out a release for two rounds (lessons L65). Use fewer, smaller, dimmer sprites; give a filled shape
   LightEmission 0 and Brightness 1 and let a thin edge layer carry the glow.

## Invisible mesh element
1. Template missing? `VFXInstall.verify()` must report "meshes: all present"; `Kit.mesh` errors if not.
2. Was it played? Mesh elements stay hidden (`Transparency = 1`) until `Kit.play` / `Kit.loop` fires them.
3. Decal on a face that the mesh does not look toward? A Decal is a flat projection through one bounding-box face
   (`Faces`, default Top) and shows only on triangles facing it: nothing on a standing tube, only the cap of a dome.
   Use `Faces = "All"` or `Kit.surface` (`mesh-vfx.md` section 3).
4. No glow? A Decal glows only with an emissive mask (`Emissive` 5..20); without it the decal is plain alpha.
5. Open shape seen from the back? DoubleSided is set by `VFXInstall` for open meshes; custom templates need it too.
6. Using `MeshPart.TextureID` or Neon to carry an alpha texture? It will not work (`lessons-learned.md`); use
   `Kit.decal` or `Kit.surface`.
7. Scale tiny? `Scale` is studs per mesh unit; most kit meshes are 2 units wide.
8. Negative `UVScale` on a Decal (tried as a mirror)? It draws nothing. Mirror the texture file instead.
9. `Kit.surface` raised "can only be authored in Edit mode"? Build the template in Edit mode and save the place.
10. A surface is there but dark or invisible? It is lit like a part: add `Emissive`. Some strips draw nothing as a
    ColorMap (`speedline_strip`, cause unknown): try the texture on a test board first.
11. Untextured (a flat plain colour) on the first play only? `ContentProvider:PreloadAsync` on the instances does not
    load SurfaceAppearance maps. Call `Kit.preload(template)` before the first play (`VFXCapture.film` does it before
    the slate). Seen by the slash and explosion builders, round 2; self-test "preload finds every texture of the
    effect".
12. A mesh with a `Kit.surface` still untextured on its first play of a session after `Kit.preload` ran? The explosion
    dome drew untextured for about 0.45 s (`captures/demos/DEMO-EXPLOSION/d2sd_close_iso_dome_from_0_9.jpg` against
    `d2se_dome_A.jpg`). Play the effect once before filming. In a game, play it once out of the player's view while
    loading. An off-screen warm-up was not tested.

## Mesh pattern looks wrong
1. Straight stripes across a ring, or a strip that does not follow a crescent: that is a strip texture in a Decal. A
   Decal ignores the mesh UVs. Use `Kit.surface` (`evidence/tests/mesh_tech_04_decal_is_planar.jpg`,
   `mesh_tech_05_surface_vs_decal.jpg`).
2. A magic circle wrapped into a swirl: a square drawing in a SurfaceAppearance on the polar `disc`. Use `disc_planar`,
   or a Decal.
3. A pattern three times too large where three repeats were meant: `UVScale` is the tile size. Use `Repeat = { 3, 1 }`.
4. The pattern on a ring does not flow: a surface cannot scroll and a Decal `Scroll` only slides the flat picture. Give
   the mesh a `Spin`.
5. Only one of two stacked layers shows on a surface mesh: a mesh takes one SurfaceAppearance. Stack Decals on a
   `disc_planar` instead, or add a second mesh.
6. A surface looks grey or pale, mirrors the sky, or dark ink nearly vanishes against a bright floor? A
   SurfaceAppearance without a RoughnessMap is glossy. `Kit.surface` now sets a fully rough white map by default
   (`Roughness` key, `Kit.WHITE_MAP`); `Roughness = false` turns it off. If the template was built before that change,
   rebuild it in Edit mode. Confirmed on film: `evidence/tests/mesh_tech_07e_rough_grazing.jpg` and
   `mesh_tech_07d_front_row.jpg`.
7. A surface mesh turns into a milky glass tube while it fades: a SurfaceAppearance at partial part Transparency
   shows its whole body as haze. Do not fade a surface mesh. Let a full-opacity twin sink into the floor, shrink, or
   be cut by its texture's alpha instead (explosion round 6: `evidence/demos/DEMO-EXPLOSION/d2vc_iso_bloom6_close.jpg`
   against `d2vd_iso_bloom6_close.jpg`).
8. A surface mesh is plain white or untextured on the first play after its texture changed: the SurfaceAppearance
   maps were not loaded yet. Preload the effect's textures and play it once off screen before filming or before the
   first real use (the demos expose `preload()`; `Kit.preload(root)` lists what an effect needs).

## Beam or trail texture looks sideways
Signs: streaks run across a beam instead of along it (a comb), a lightning beam shows a short zig-zag band, a tapered
trail is a wedge with no head, `TextureSpeed` slides the picture but nothing seems to flow, or Studio prints
`[VFXKit] Beam "..." uses ..., which flows along the image's X axis`.
1. A Beam and a Trail draw the image's X axis across the width and its Y axis along the length
   (`beams-and-trails.md` section 1a, `evidence/tests/AXIS/axis_x_files_left_v_twins_right_top.jpg`). Use the `_v`
   twin of a library strip (`A.T.energy_strip_v`); author your own strips 256 x 1024 flowing down the image.
2. Head at the wrong end (tapered or one-sided images): on a Beam the image top sits at Attachment0, on a Trail at the
   head. Swap the attachments.
3. Stretched or squashed detail: with `Stretch`, one copy covers the whole length whatever the length is. For a long
   or changing length use `Wrap` and set `TextureLength` in studs per copy (per the Roblox documentation; about
   4 x the width keeps a 256 x 1024 strip in proportion; not measured here).
4. Not this problem: straight stripes on a ring mesh are a strip in a Decal ("Mesh pattern looks wrong").

## Effect cut by the floor
Seen as: a straight horizontal line through sprites; sparks drawing below the ground.
1. Camera-facing sprites are depth-tested at their position: big sprites end on the floor line (ORB, FIREBALL;
   `evidence/ref/ORB/s10_ground_intersection_low_close.jpg`).
2. Positive-ZOffset layers pass the depth test over the floor and leak below the cut.
Fix: lift the centre (ORB: at least half the visible diameter; FIREBALL: about 0.8x the flame-mass diameter), or
design a ground-contact version: no positive-ZOffset sparks near the floor, plus a flat ground layer (ring, scorch;
VelocityPerpendicular emitting upward, or a `disc_planar` mesh) that covers the line.
3. Large particles near the ground cut by the floor even without positive ZOffset? Raise their `ZOffset`. Reported by the
   slash builder (round 3); no sheet named.

## Late or early cue
1. Read the slow pass (screen clock): first visible frame vs the authored cue vs the contact pose.
2. Cue taken from clip start or a marker placed by eye? Re-derive it from the fastest frame
   (`VFXAnim.partCFrameAt` sampled per frame) or the impact pose.
3. `task.wait` chains or server round trips in the trigger path? Fire from `Kit.syncToTrack`, markers, or the clip's
   `onMarker` on the client.
4. Template built on first play (first play late, later plays on time)? Build or `Kit.prewarm` before the first cue.
5. Slow pass only: body and particles on different clocks? Pass the same speed to `Anim.play` and `Kit.play`.

## Particles popping
1. Born at full opacity and full size? Start transparency at 1 or size at 0 unless it is a flash meant to pop.
2. Rate x lifetime < 2 on a held layer? It flickers; keep two copies alive with a symmetric fade (ORB sigil).
3. Flipbook OneShot frames ending early with life longer than the flipbook? The last frame snaps; match FlipFps to life.
4. Window emitters that stop at once (`EmitDuration` end) with short lifetimes: add an outro or a longer fade.
5. Quality tier removes a layer that carries the shape? Shape layers must be `Tier = 1`.

## Leftover instances or emitters
1. After the effect: `Kit.activeMeshes() == 0`, `#workspace.VFXKit_Live:GetChildren() == 0`, no enabled emitters
   (`VFXCapture.stress(...).leftEnabled == 0`, `leakedInstances == 0`).
2. Effects cloned with `Clone()` + `Parent` instead of `Kit.spawn`? Use the pool.
3. Loops never stopped, or stopped without `Stop()`? Keep the handle; stop on death, respawn and unequip.
4. Your own carriers or welds created in `play`? Create them in `build`, or destroy them in the handle's cleanup.
5. Template edited after the first play? Call `Kit.invalidate(root)` so the plan is rebuilt.
6. Dirt left in the sky after the effect? Particles emitted high in the air have nothing behind them and read as dirt:
   carriers that span a rising band leave this residue. Keep after-effects low or give them a short life (slash
   builder, round 2).
7. The caster stays frozen in the cut pose after a hard cancel? A hard cancel must also stop the animation clip
   (`VFXAnim` handle) and blend the caster back (slash builder, round 2; `scripting-and-runtime.md`).

## Particles leave in clumps
1. An emitter with `Shape = Cylinder`, `ShapeStyle = Surface`, `ShapeInOut = Outward` did not throw particles radially:
   they left in clumps along one face (`captures/demos/DEMO-EXPLOSION/d2sb_shape_test_*`). The fix that worked: several
   carriers turned outward with `EmissionDirection = Front`. Confirmed on film for that one configuration; the cause was
   not isolated.

## Slash spray hidden or one-sided
1. The spray is not visible? Every streak is born inside the band and hidden. Put the spray on its own carrier deeper
   than (behind) the band (`captures/demos/DEMO-SLASH/d1te_iso_spray_*`). Confirmed on film.
2. The fan reads as one-sided? A forward-only fan does. Two thirds forward and one third back along the cut fixed it
   (`d1td_iso_spray_study11_cut1_p009.jpg` -> `d1te_iso_spray_study11_cut1_p009.jpg`, same folder). Confirmed on film.

## Spec keys silently missing
1. A `--` comment inside a one-line spec table hides every key after it. It happened twice: a beam's four values in
   round 3, an emitter's `Size` in round 4. Put comments on their own line. `Kit.emitter` now warns when `Size` or
   `Life` is missing (`scripting-and-runtime.md`).

## Repeat trigger breaks the effect
1. A non-pooled template played twice restarts its mesh elements (by design) and stacks emitters: use `Kit.spawn` for
   anything that can overlap.
2. Handles overwritten so the old effect cannot be cancelled: keep a list or cancel the previous one first.
3. Run the overlap checks (`testing/visual-review.md`): replay while playing, 5 overlapping plays, cancel, quality 1.

---

## Before you fix a layer: prove which layer it is
A wrong guess costs a round. In the explosion demo a flat yellow shape was "the corona ring" to one reviewer and
another layer to the builder; it was the petals.
1. Freeze the effect on the frame that shows the fault: play a **private clone** of the template and set
   `TimeScale = 0` on its emitters at that moment (a `slow = 0.25` pass tells you the moment). Never freeze
   emitters inside a pooled clone: the pool hands the frozen instance to the next play.
2. Switch layers off one at a time (`Enabled = false` and `Clear()` for emitters, `Transparency` for beams and
   meshes) and watch the fault. The layer whose removal removes it is the one to change.
3. Write the layer's name into the revision log with the sheet that shows the fault with and without it.

## From the demos

Lessons from the six demo effects are added here after each revision round (symptom, investigation, cause, fix,
before/after sheet paths). Most of the round-2 findings sit in the sections above; this one has no better place.

### A reference effect is missing on the client in Play
Seen as: you film next to a reference that sits in the workspace, and in Play it is not there (the explosion builder:
`workspace.Love.LoveSkill` was missing on the client in the reference place).
1. Cause: the place streams, so a workspace model may not be on the client.
2. Fix that worked: in Edit mode clone the reference (anchored) into ReplicatedStorage; in Play clone that copy next to
   the stage, set the `VFXPreviewKeep` attribute on it and play it with `VFXPreview.play`. Delete the ReplicatedStorage
   copy at the end.
