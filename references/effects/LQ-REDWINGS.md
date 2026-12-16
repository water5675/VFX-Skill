# LQ-REDWINGS (Aura_RedWings)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b26, approximate times).

## Read
First the big dark red bat wing on the back (about as tall as the dummy). Second red bats flapping off upwards. Third pink-red hearts rising near the torso. Silhouette: a wing plus loose flying bits, roughly 5 studs wide. Neighbouring effects in the frame are not part of this one.

## Layer roles
- Primary shape: two wing emitters `140086278326241` (a painted bat-wing picture, size 3, FaceCamera, VelPerpendicular, 3 per s, 2 s, LightEmission 0, Brightness 10, colour #aa0000 > #000000 > #aa0000, lock to part). One per side, on rotated attachments.
- Secondary motion: Bat `12800352088` (2x2 flipbook, Loop 30 fps, 10 per s, 1.75 s, size 0.5 to 0.7, speed 25, acceleration (0,10,0), drag 10, spread 360, Brightness 10, squash curve that stretches at the end).
- Accents: hearts `12758468376` in two layers (4x4, random frames, LightEmission 1, Brightness 4, size 1 to 2, 8 and 5 per s, 2 s, same speed 25 / drag 10 as the bats; one rotates and grows from 0 to about 2).
- Residue: none beyond the 2 s lifetimes.
- Light: two PointLights at the wings, range 3, one #ff0000 and one #ffffff, brightness 1.

## Timing
Authored: continuous, no delays; wing transparency 1 > 0 at 11.5% > 0 until 87% > 1. Observed: nothing visibly pulses at the 2.2 s scale; shutdown takes about 1.6 s for the wing (full to about 1.0 s, then fading) and about 2 s for the last hearts and bats. Startup (b26_wide_startup): faint wing from about 0.55 s, full by about 1.1 s.

## Colour and value
Palette #aa0000, #000000 and the white/pink of the additive hearts. Darkest value: the wing body (normal blend, goes to #000000 mid life); brightest: the hearts and bats' highlights, which bloom pinkish-white. The dark red wing holds well against the pale blue sky and light floor; the hearts are pale pink and lose contrast against the floor.

## Techniques worth keeping
1. Use a single painted illustration (the wing, `140086278326241`) as a FaceCamera sprite with speed about 0 and lock-to-part, so it acts as a 2D wing on a moving rig.
2. Stagger six 2 s wing lives with a hold-then-fade transparency curve to get a solid wing with soft edges.
3. Pair a dark normal-blend body layer with additive accents (hearts, bats) on the same carrier.
4. Give bats and hearts the same speed/drag (25 / 10) so they burst out and decelerate as one group.
5. A small coloured PointLight per wing (range 3) tints the nearby floor.

## Weak points
- Sprite wings are flat: from the side or from behind they cannot give depth, and in the close sheet only one reads clearly.
- Only five layers and about 56 live particles, so the aura has little interior motion; the wing looks static.
- Hearts and bats do not match the red-black wing theme in value (pale pink on pale ground).
- The tail on shutdown (about 2 s) keeps the wing after the harness turned it off.
- None of the layers is grounded (no floor ring, no trail).
