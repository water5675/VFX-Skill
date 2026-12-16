# ORB: priority study

Each point is tagged: **[A]** authored number from `layers/ORB.md`, **[O]** observed in a sheet, **[I]** my inference. Re-verified 2026-12-04 against the rebuilt sheets: every s10 sheet now shows its labelled segment (screen clock), so the old one-segment remapping is gone. Setup facts (groups, camera distances, how far the orb was lowered) come from `lab:tools/_generated/StudyRunner.luau` (`S.orb`).

**Scale [I]:** the study camera is FOV 60 and sits exactly `dist` studs from the orb centre. Using the focal length measured on the Fireball s11 sheets (a 200-stud move spans 212 px at 164 studs, so about 174 px per unit of tan), 1 stud is about 13.4 px at 13 studs, 5.8 px at 30, 2.9 px at 60 and 1.45 px at 120 in a 392-px cell.

## 1. What each group contributes
- **Core** (s08_layer_core: Glare, Hit 1, dotsB, debris, both square): [O] a white diamond glare with a horizontal streak, sparkle dust and tumbling square outlines; pale and nearly colourless on the sky. The streak is weak at 0.04-0.26 s and strongest 0.66-1.23 s (no fixed rhythm). [A] Glare: Br 20, size 7.12, ZOffset 1.
- **Sigil** (s08_layer_sigil: Circle1, Sigil1, sigil2, chromaticfloor): [O] a crisp white compass ring with four pointed tips and dotted inner rings, faint rainbow dots inside; barely changes over 1.2 s. On screen about 115 px tip to tip, about 94 px for the ring itself (8.6 / 7 studs [I]).
- **Dark halo** (s08_layer_dark_halo: both Dark + hlow): [O] an indigo-black blob with soft lumpy edges, constant; its dark core is about 120 px wide (about 9 studs [I]), about 1.25-1.3x the ring circle and about the width of the ring's tips.
- **Motion** (s09_layer_motion: lines, Lines, Slash, SurfaceSlash, wavering, ray): [O] white crescent arcs sweeping around the ball, bright blobs and a few wispy strands rising above; the only group whose shape changes every frame.
- **Beams** (s08_layer_beams_only): [O] a grid funnel (wide end up) with sparkle dots above the centre; clear 0.02-0.4 s, almost gone 0.64-0.92 s, back by 1.05 s.
- **Without the halo vs all layers** (s09 pair, bright sky): [O] without the halo the centre is a flat white disc and the sigil lines merge into it; the purple is gone. With the halo: an indigo body, white sigil lines, purple-blue mid tones and a dark rim. [I] The halo is the backdrop the additive layers are drawn against, not decoration.

## 2. Depth layering
- [A] Back to front by ZOffset: hlow -0.02, Dark (cloud) -0.002, Dark (blob) -0.001 | Circle1, Hit 1, Slash, SurfaceSlash 0 | Sigil1 0.001, chromaticfloor 0.001, sigil2 0.002 | debris 0.008, ray and square 0.01 | lines 0.3, Glare 1, dotsB and Lines 2, wavering 8.01. Every layer is LockedToPart.
- [A] Sizes against the 6.94-stud part: sigil2 1.17, Sigil1 4.56, Dark 6.19, Glare 7.12, while Dark2, hlow, chromaticfloor and wavering grow to about 9-9.7. [O/I] On screen the ring and halo measure roughly twice their Size value; not reconciled (see unresolved). Resolved 2026-12-05: a particle's Size is the half-width of its quad (measured: Size 10 draws a 20-stud quad, `captures/tests/SIZE/size_quad_vs_bars_top.jpg`), so twice the Size is the expected on-screen width.
- [I] Tiny offsets (0.001-0.002) only sort coplanar layers; large ones (2, 8) keep the arcs in front of the ring.
- **Holding still images:** [A] Sigil1: rate 2, life 1, transparency 1/0/1, speed 0.0008, so two copies are always alive; likewise sigil2 (2 x 1), Dark (3 x 3) and Glare (3 x 0.75). [O] The sigil looks steady with slight shimmer. [I] Rate x life of 2 or more with a symmetric fade sums to near-constant opacity; random rotation (Circle1 ±360) reads as churn, not popping.

## 3. Gameplay distance (s10, all layers, bright sky and grey floor)
- [O] 30 studs (orb about 50 px): the compass tips, white core, dark violet rim and faint rays above all read; thin arcs show as crescents outside the ball in some frames (0.16, 0.53 s).
- [O] 60 studs (about 29 px): a white core in a dark violet rim; faint violet rays above and a soft horizontal glare streak in several frames; ring tips barely readable; arcs gone.
- [O] 120 studs (about 16 px, about 11 studs [I], blur included): a white centre inside a dark violet ring; glare and rays not reliably visible.
- [O] The grid beam funnel is not visible at any of the three distances.
- [I] The silhouette at range is the halo plus the core (dark ring around a white centre); detail layers drop out by 60 studs.

## 4. Ground intersection (orb centre 0.3 studs above the baseplate)
- [O] Wide (16 studs, camera higher): a dome whose lower edge is a straight, hard line; the darkest band of the halo sits right on that line. Below it, bright specks, short sparkle streaks and thin arc pieces keep drawing on the floor, reaching about a third of the dome's height below the rim.
- [O] Low close (9 studs, camera near floor level): the compass ring is a half-ring whose side tips sit exactly on the floor line; the halo and core end on the same line. Arcs sweep down across the line and continue over the floor (0.56-0.80 s); small white outline-square fragments and sparks show just below the line. The grid funnel is visible above the dome.
- [I] Sprites are flat camera-facing quads, so the floor cuts them along a straight line. The big low-ZOffset sprites (hlow 9.7, Dark2 9, chromaticfloor 9.3, Dark 6.19, Sigil1 4.56) are depth-tested at their real position and end on the line; the positive-ZOffset layers (lines 0.3, Glare 1, dotsB and Lines 2, wavering 8.01) are pushed toward the camera and pass the depth test over the floor, which is why sparks and arcs "leak" below the cut.

## 5. Dark vs light backdrop (13 studs, orb back near its authored height)
- [O] Dark: the halo vanishes into black; the core, the full sigil and the arcs carry the read, the white core looks larger and a violet glow surrounds it; the grid funnel is prominent above.
- [O] Light (white floor, blue sky): the halo becomes the silhouette, an indigo body framing the white core and ring; the strongest read of all sheets.
- [I] The negative-LightEmission halo plus the additive core make the orb backdrop-proof.

## 6. Idle rhythm
- [O] No global beat in any steady sheet over 2.2 s. The changes are arc sweeps every frame, irregular horizontal glare flares (about 0.55-0.82 s in startup, 1.09-1.35 s in wide steady; recorder clock) and slow churn of the halo edge.
- [A] Per-layer cycles: Glare 0.75 s, Sigil 1 s, Slash 2 s, Dark 3 s, ray 3-5 s, all heavily overlapped. [I] The overlap removes any common period; the life comes from the arcs, not from pulsing.
- [O] Entry: dark dot (0.15 s), dark blob and arcs (0.42 s), core and glare (0.55 s), ring complete (0.95 s), full by about 1.05 s. Exit: bright layers go in under 1 s, halo and ray fan linger to about 2.35 s, rays to about 3 s, beams stay.

## 7. Rebuild recipe (back to front)
1. **Dark body:** 2-3 soft cloud/blob sprites, LightEmission -1 to -10, Brightness 0.3, size 0.9-1.4x the orb diameter (some growing from 0), rate x life 9-10, ZOffset -0.001 to -0.02, locked.
2. **Sigil ring:** 1-2 crisp ring textures, LE 1, Br 10, size 0.6-0.7x the diameter, rate 2, life 1, transparency 1/0/1, speed ~0, locked.
3. **Ripple rings:** a dotted ring flipbook and a chromatic ring growing 0 to 0.6-1.3x the diameter, life 1, rate 5-10.
4. **Core:** a horizontal star glare (Br 20, ~1x the diameter, life 0.75, rate 3, ZOffset 1) plus a sparkle field (ZOffset 2) and dissolving geometric outlines (rate 8-15).
5. **Motion:** crescent arcs, rate 15, life 2, VelPerpendicular, random rotation ±360, size 0.6x the diameter; extra arc strokes at ZOffset 2-8.
6. **Long rays:** a tapered ray texture, life 3-5, size shrinking from ~1.4x to 0, as the slowest layer (it also carries the exit).
7. **Light:** PointLight in the main hue, range ~1.5x the diameter, brightness 1.
8. Keep it clear of the ground or add a contact layer (section 4).

## Targets for an original effect
- **Core size:** visible dark body 8-10 studs across, white core plus ring about 7 studs (measured on screen at 13 studs). Hold that ratio: dark body about 1.25-1.3x the ring circle.
- **Isolated roles:** at least 4 roles that each read alone in an isolation sheet: dark body, sigil ring, core glare, orbiting motion (plus an optional light/beam accent). Each should be switchable as one group for a check like s08/s09.
- **At 120 studs (about 16 px):** a white centre inside a dark ring must still separate from both the sky and the grey floor. Check a 120-stud frame: if the dark ring is lost, the dark body is too small or too faint. Ring detail, arcs and rays may drop out from 60 studs on.
- **Backdrops:** the read must hold on a white floor (dark body as silhouette) and on black (additive core and ring alone); check both, plus the s09-style "without dark body" frame to make sure the core is not just a blown-out white disc.
- **Floor cut:** keep the centre at least half the visible diameter (about 5 studs for a 9-10-stud orb) above any walkable surface; if it must touch the ground, give the ground-touching version no positive-ZOffset sparks or arcs (or lift them above the floor) and add a flat ground-contact layer (ring or scorch, Orientation VelocityPerpendicular with an upward emission direction so it lies flat) so the floor line is covered instead of showing a straight cut with sparks leaking under it.
- **Loop:** no global beat; entry about 1 s from a dark dot; exit with bright layers gone in under 1 s and the dark body as the last thing to go (2-3 s).
