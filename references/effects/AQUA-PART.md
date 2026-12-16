# AQUA-PART: bubble and spec volume (AquaticOpenSource/Part)

Coverage: Original playback observed (authored Enabled; b15 steady wide/close, harness shutdown/startup with the AQUA-AURA rig left running; recorder clock, approximate).

## Read
1. Small white bubbles and twinkling specs drifting up in a box round the body (about 5 studs wide, up to head height and a little above).
2. Thin vertical light streaks rising past the body.
3. A faint blue wash (big, nearly invisible wave sprites) that softens the area, and a blue SpotLight from above.
No silhouette of its own: the "air" layer round the AQUA-AURA skin.

## Layer roles
- **Carrier**: one invisible 5 x 5 x 5 Part, Box shape, so particles spawn through a volume that encloses the rig. Everything LockedToPart, ZOffset -2 or -3 (always behind the rig's beams).
- **Secondary motion (sparkle)**: Blinking Spec (8x8, size 0.2 -> 0.5 -> 0.2, rate 40, life 2, accel (0,2,0)); Pixelated Bubbles (0 -> 0.68, rate 40); Glowing Water and Water19 (rate 20, accel (0,3,0)).
- **Accents**: two Bubble Pop layers whose size curve jumps 0.37 -> 1.12 -> 0.31 between t 0.486 and 0.512: a one-frame "pop" in the middle of each life. One rises from the bottom face (Box/Bot, speed 10, drag 5, Br 100).
- **Streaks**: Less Chromatic Line from the bottom face, VelocityParallel, speed 10, accel (0,15,0), drag 5, size 0 -> 0.19 -> 0, rate 40.
- **Haze**: Erica Water Wave Blur (3.1 -> 4.7, Br 0.5), Water Overlay 2 (4.35 -> 2.9, Br 0.02), water current spec (3.1 -> 4.7, Br 0.02), rate 40 each.
- **Light**: SpotLight #1198ff, brightness 5, range 10, 6.2 studs above centre.

## Timing
Persistent, lifetimes 1-2 s. Observed shutdown: sparkle thinned by about 1 s, last specs gone by about 1.5 s; startup: back over about 0.5-1 s.

## Colour and value
Gradient #1e83ff -> #a7d2ff on every layer. Brightest: bubble rims and specs (white). No dark layer. The haze layers are so dim (Br 0.02-0.5) that on the sky they only lift the value slightly.

## Techniques worth keeping
- A separate invisible box Part round the character as an ambient volume, kept apart from the body rig so it can be toggled alone.
- Mid-life size spike in the curve (0.37 -> 1.12 -> 0.31 over 0.026 of life) for a bubble pop without extra emitters.
- Rising streaks from the bottom face with drag 5 so they slow near head height.
- Negative ZOffset (-2/-3) for every ambient layer so the body skin wins depth sorting.

## Weak points
Wide view: specs are pinpoints and the haze is nearly invisible, so the layer adds little beyond 16 studs. None seen otherwise.
