# FIREBALL: priority study

Each point is tagged: **[A]** authored (`layers/FIREBALL.md`), **[O]** observed in sheets, **[I]** inference. All sheets: "Reconstructed preview observed" from an anchored duplicate (no mover exists in the place). Re-verified 2026-12-04 against the rebuilt sheets, now including `r12_*` and `r12x_*` (two takes of steady wide / close / side, startup and shutdown with the duplicate standing still; they agree within about 0.03 s). Movement setup comes from `lab:tools/_generated/StudyRunner.luau` (`S.fireball`): straight path centred 60 studs up, constant speed, then 0.9 s held still; side camera fixed at path length x 0.62 + 40 studs, FOV 60.

**Scale [I]:** in s11 the 200-stud move spans 212 px at 164 studs, which matches FOV 60 on a 392-px cell (about 174 px per unit of tan). So 1 stud is about 4.3 px in the static sheet (40 studs), 1.6 px at 40 studs/s (108), 1.3 px at 60 studs/s (133), 1.06 px at 100 studs/s (164) and 0.92 px at 160 studs/s (188).

## 1. Locked vs world-space emitters
- [A] LockedToPart: 3D Circle (teeth band, 16), Filled circle (disc, 12), Fire32 #2 (20±5), Fire38 (23.6±5.9) and Flare170New (rainbow ring, 30-35).
- [A] World space: Fire32 #1 (5 to 20, fades 0 to 1, life 0.5-1, rate 20), Wind39 (swooshes 0 to 35, rate 20), Spec19 (glow 79-92, transparency 0.8 or more, rate 5) and Upwards impact 3 (spikes, rate 40, life 0.3-0.4).
- [O] Static (s13_static_2s_side, r12 steady): the locked and unlocked layers overlap into one round ball with spikes: pale body about 25 studs, flame mass about 38-40, spike tips about 50-60 studs across [I for the stud values]. Close (23 studs) the band reads as two rows of flame teeth, like a jaw, across the middle of the pale ball.
- [O] Moving (chase, side views): the locked layers stay a crisp ball. The unlocked flame and swooshes pile up behind it as a flame tail with wisps, and spikes are left along the path.
- [I] All emitter speeds are about 0.001-0.004, so the tail is made purely by carrier motion x particle lifetime, with no velocity inheritance.

## 2. Startup and shutdown (r12, r12x; wide 51 studs, screen clock)
- [O] Startup: nothing at 0.02 s. At 0.15-0.17 s a small pale flame blob with spikes; at 0.28-0.30 s a full-size pale disc with a flame rim and spikes but no teeth band; the band appears at 0.42-0.43 s; full read (band, flame licks, swoosh arcs, spikes) by about 0.55 s.
- [O] Shutdown: unchanged to about 0.23-0.25 s; the teeth band fades 0.25-0.36 s; at 0.40-0.43 s a bare pale disc stands alone with a few flame bits; it is gone by 0.49-0.50 s, leaving scattered orange specks and faint swoosh arcs; empty by 0.73-0.83 s.
- [I] Exit order matches lifetimes: body layers 0.5 s, unlocked flames and swooshes up to 1 s. The band arriving about 0.27 s after the disc and leaving before it suggests the 3D Circle flipbook (8x8) carries the teeth only in its middle frames and the bare disc is Filled circle; flipbook frames not inspected, not confirmed.
- [O] The last cell of each startup sheet (2.04 s) is after the segment (a lone flat disc and a row of dark specks) and is not part of the effect.

## 3. The Trail
- [A] Two attachments at ±18.8 studs on X, so the ribbon is 37.6 studs wide, wider than the 22.8-stud part. Life 0.5 s, width 1 to 0, transparency 0 to 1 by 0.7, wispy strand texture, #ff9a41, FaceCamera.
- [O] With ±Z and ±Y travel, faint pale wisps and arcs trail behind the ball, opposite to the direction of travel (below it on +Y, above it on -Y).
- [I] A trail is spanned between its two attachments, so travel along X would collapse the ribbon to a line. It contributes only to Y and Z travel. X travel was not filmed (the study runner defines +X but never used it).

## 4. Speed and view
Footprint = horizontal extent of orange pixels along the path in the side view (threshold R - B > 30), converted with the scale above [I].
- [O] Static / stopped: footprint about 50-60 studs (spikes included). The rainbow ring is visible as a cool fringe under the ball.
- [O] 40 studs/s: footprint 52-63 studs; only faint pale arcs trail the ball, about 17 studs behind the flame edge (about 0.4 flame-ball widths). The ball looks round and full.
- [O] 60 studs/s: footprint 57-66; faint wisps about 19 studs behind (about 0.5 widths).
- [O] 100 studs/s (-Z and +Z alike): footprint 69-77; a short orange flame tail plus wisps reaching about 55 studs behind the flame edge (about 1.4 widths); it starts to read as a comet.
- [O] 160 studs/s: footprint 82-100; a thin, broken (beaded) orange streak, wisps to about 75 studs behind (about 2 widths). The ball looks small against its tail.
- [O] After every stop the visible tail is gone within about 0.15-0.2 s (side -Z 100 at 2.15 s, chase at 2.15 s, 160 at 1.63-1.80 s).
- [O] Side view reads travel best. From behind (70 studs) the receding ball is ringed by pale swoosh arcs in the first 0.6 s, then is just a shrinking ball; from ahead the approaching ball shows its band and the rainbow fringe below, with no tail. The chase cam (close, side-behind) is the richest view: a dense flame stream with swoosh arcs reaching the frame edge.
- [I] Visible tail is about speed x 0.15-0.3 s for orange flames and up to speed x 0.5 s for the faintest wisps, shorter than the 0.5-1 s lifetimes because Wind39 and Fire32 #1 are half transparent by about 0.2 and 0.35 of their life and the Trail is fully faded at 0.7 of 0.5 s. Spacing between unlocked spawns is speed / rate: 40 / 20 = 2 studs, 160 / 20 = 8 studs, which explains the beading at high speed.

## 5. Authored travel axis
- [I] Probably Z (the part's look vector), Y equally valid. The X-axis trail attachments rule out X; everything else is radially symmetric (FaceCamera, ±360 spread), and ±Z and ±Y sheets look alike. Z is the usual forward axis for a mover, but nothing in the place proves it.

## 6. Weak points
- [O] Standing still at its authored height (r12, r12x) the lower flames end on a straight floor line (wide steady 0.61-0.74 s, side steady 1.54-1.74 s, r12x side 0.56-0.79 s). [I] The part centre is 11.4 studs up while the flame mass reaches about 19-20 studs below centre, so the bottom of the camera-facing sprites lies under the floor.
- [O] +Y starts 20 studs below the floor: at 0.19 s it shows as a pale dome cut flat by the floor.
- [O] -Y: the ball touches the floor at about 1.3 s (centre at floor level at 1.4 s by the path), is sunk by 1.5 s with only flame licks above the line, and faint residue stays at floor level to about 2.3 s.
- [O] At 160 studs/s the tail is beaded and faint; at 40-60 studs/s there is almost no tail.
- [O] From ahead or behind there is no motion cue apart from size change.
- [O] When the move stops, the tail is gone within about 0.2 s and nothing marks the stop.
- [I] At speed the unlocked Spec19 glow should trail the ball and shift the bloom off-centre; not visible at sheet resolution.

## 7. Rebuild recipe: travelling projectile body
1. **Locked body (3-4 layers):** a solid disc (0.5x the ball diameter, ZOffset -1), a toon flame blob flipbook (~0.9x the diameter, ±25%), a burst-ring flipbook (~1x the diameter), and one character layer such as a band flipbook (0.7x the diameter, darker hue, ZOffset 0). LightEmission 0-0.2, Brightness 5, rate 5-20, life 0.5-1.
2. **Locked accent:** a ring flare (1.4x the diameter, transparency 0.8 to 1).
3. **Unlocked spill (the tail):** a flame that grows 0.2x to 0.9x the diameter and stays fairly opaque for the first half of its life (this one fades too early to give a long tail), life 0.5-1, rate 20 or more. Keep speed / rate at 2-3 studs or less.
4. **Unlocked swooshes:** crescent sprites growing 0 to 1.5x the diameter, rotation speed 360, rate 20.
5. **Unlocked spikes:** a burst flipbook with squash 1.2 to 3, life 0.3-0.4, rate 40.
6. **Bloom:** a soft glow at 3.5-4x the diameter, transparency 0.8 to 1.
7. **Trail:** attachments perpendicular to the travel axis, spaced 1.5x the diameter, life 0.5, width 1 to 0, wispy texture.
8. **Entry and exit:** stagger the body (glow and disc first, character band last on entry, first on exit) over about 0.5 s each way.
9. Move the carrier with a script (CFrame or a constraint), anchored or massless. Keep the lowest sprite edge above the ground (about 0.8x the flame-mass diameter of clearance from the centre), or end in an impact effect before it touches.

## Targets for an original effect
- **Body size:** a pale locked body about 1x the carrier size (here 25 studs on a 22.8-stud part), flame mass about 1.6x, spike tips at most 2.5x; centre at least 0.8x the flame-mass diameter above any floor when it stands or flies low.
- **Tail length at speed:** at 100 studs/s the visible tail should be at least 1.5 flame-ball widths of solid colour (not just faint wisps), i.e. roughly 0.5 s of travel at readable opacity; at 40-60 studs/s it should still show at least half a width; at 160 studs/s no gaps between puffs (speed / rate at most 3 studs, so rate >= 55 at 160 studs/s).
- **Locked to the body:** the disc, the flame blob, the burst ring, the character band and the ring flare (everything that defines the ball's shape and face).
- **Left in world space:** the spill flame, the swooshes, the spikes and the big glow, plus a Trail whose attachments are perpendicular to the travel axis.
- **Seen from ahead or behind:** the tail is hidden, so the body itself must signal motion: a forward-facing element (for example a VelocityParallel streak or a stretched leading flare, squash along the travel) and, from behind, a receding ring or spark spray that is visibly left behind. Both views need a check sheet like s12.
- **Entry / exit:** about 0.5 s each, staged (as observed here); after a stop the tail should fade over at least 0.3 s, or the stop should hand off to an impact.
