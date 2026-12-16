# MONARCH-DAGGER: blue Monarch area aura (Auras/MonarchDagger)

Coverage: Original playback observed (authored Enabled, no script; b16 steady wide 54 / close 25 studs, harness shutdown/startup; recorder clock, approximate). Red slashes at frame edges belong to MONARCH-FLAMES, 60 studs away.

## What differs from MONARCH-FLAMES
A column-by-column diff of the two layer tables: the 56 emitter rows are identical in texture, flipbook, LightEmission / LightInfluence / Brightness, lifetime, size and transparency curves, speed, acceleration, drag, spread, rotation, orientation, shape, ZOffset, rate, lock, cue attributes and squash. **Only the colour column differs**, by a consistent red -> blue remap:
- risers #ff1f40 -> #0055ff (14 layers); ground #ef9494 -> #798eeb (20); #d5202c -> #1c43ba; #ee9090 -> #758aea;
- slashes #ff7264 -> #4658ff (7), #ff897e -> #5f6fff (3 attachment crescents), #ff8d83 -> #6473ff, #ff5e46 -> #2732ff, #ff5f50 -> #3145ff, #ff4c3b -> #1d33ff, #ff4946 -> #274bff, #ff6e66 -> #475fff, #ff9b92 -> #7481ff, #ffa097 -> #7986ff; smoke #f57668 -> #4b59f4.
The remap roughly keeps each layer's relative lightness (pale reds -> pale blues, saturated -> saturated), so value structure is preserved.

## Read
As the red twin: 17-19 stud white-cored crescents in a ~30 x 15 stud dome over a ~30-36 stud ground disc, black smoke, rising sparks. In the sheets the blue version reads cooler and slightly darker; the ground disc looks deeper navy and the black smoke separates less from it than red does.

## Layer roles
Identical to MONARCH-FLAMES: Slash Move volume (19, unlocked, life 0.1-0.65, about 410 sprites/s, LE down to -40); ground stack (22, locked, flat, ZOffset stepped 0.001); floor up risers (14, dark Br 0 / LE -0.5 sprites); Smoke in1 (LE -5, life 2).

## Timing
Persistent. Observed startup: slashes from about 0.15 s (first cell empty), ground visible about 1.1 s; shutdown: slashes gone about 0.3 s, ground gone about 1.1 s (faint haze to 1.5 s).

## Colour and value
Blues #0055ff, #798eeb, #4658ff, #1d33ff-#7986ff, #4b59f4. Brightest: slash cores (white with a blue-violet edge). Darkest: black smoke and Br 0 risers. On the bright blue sky the blue slashes have less hue contrast than the red ones, so they rely on the negative-LightEmission dark rim; on the grey floor the disc holds well.

## Techniques worth keeping
- Make colour variants by remapping only the colour keys, keeping lightness per layer: the whole rhythm and value design carries over.
- The same core techniques as the red twin: LE -3 to -40 on big slash sprites, stepped ZOffset on the ground stack, unlocked slashes in an invisible volume.

## Weak points
Blue on a blue sky: less hue separation than the red twin; arcs read mostly by value. The character is hidden by crossing arcs as in the red version.
