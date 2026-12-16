# LQ-ROMANTICBLOOM (Aura_RomanticBloom)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b28, approximate times). Caveat: the camera is aimed past this rig and neighbouring auras fill the frame, so what follows pairs the layer table with the pink and peach elements seen in the sheets; it is inferred, not isolated.

## Read
First a pale pink-white swirl dome low on the floor. Second peach and pink petals and small hearts falling and drifting around chest height. Third tiny pink stars. Silhouette: a low skirt of swirl plus a loose scatter above; about 5 studs across.

## Layer roles
- Primary shape: three floor layers at the feet: two 8x8 `76951334461630` puffs (size 1.5 to 5.4 and 1 to 3.6, 3 per s each, 1-2 s, LightEmission 0) and a "water wave" `13992197350` (4x4, 30 fps, size 1.5 to 5, 3 per s, rotation up to 1000 deg/s, LightEmission 0). Colour #ffbf66 > #ff6297 > #ff6198.
- Secondary motion: two "IceEmitter" layers on the torso (`18671876469` 2x2 and `16879659749` 4x4, Sphere shape volume-out, 15 per s, 1-2.4 s, speed 3-10, acceleration (0,-2.9,0) and (0,-5,0), drag 3, size 0.26-0.49, random rotation, #ee9d56 > #ee586c). They fall; the 2x2 layer uses a PingPong flipbook.
- Accents: StarEmitter `12872162107` (size 0.13-0.16, 15 per s, speed 5-14, acceleration up 6.9, rotation speed up to 360, #ee9d56 > #ee586c).
- Residue/light: puff `14919880888` (#ff578c, 4 per s, ZOffset -2) as a soft pink backdrop on the torso; no lights, no beams.

## Timing
Authored: continuous; lifetimes 0.5-2.4 s. Observed: steady for 2.2 s; the floor swirl fades by about +0.7 s on shutdown and is gone by about +1.2 s. Not read: startup.

## Colour and value
Palette #ffbf66, #ff6297, #ee9d56, #ee586c, #ff578c. Brightest: the pale near-white centre of the floor swirl; darkest: the saturated pink of the petals. Against the sheets' light floor and pale sky the pinks are close in value to the ground, so the effect reads weakly; the white-pink swirl is the most visible part.

## Techniques worth keeping
1. A warm-to-pink colour gradient (#ffbf66 to #ff6297) on three floor layers of growing size gives a layered blossom look from three emitters.
2. Petals as falling particles: a downward acceleration of 3-5 with spread 40 and random rotation gives a drifting fall from a torso-centred sphere.
3. A sphere-volume emission shape (outward) spreads petals around the body instead of from a point.
4. A near-zero-size star layer with upward acceleration adds sparkle without clutter.
5. Giving the floor layers rotation speeds near 1000 deg/s turns a 4x4 swirl flipbook into a spinning ripple.

## Weak points
- Low contrast: pale pinks on a pale floor and sky; the petals and stars are tiny at 17 studs.
- Weak identity next to neighbours; the aura gets lost in the sheet frame.
- Both petal layers read blank on the wall page, so their shape cannot be confirmed.
- Only about 78 live particles and no light or glow, so the bloom feels thin; the floor swirl alone carries the look.
- No clear exit or entry shape: it simply stops.
