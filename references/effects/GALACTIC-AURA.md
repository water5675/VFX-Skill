# GALACTIC-AURA: singularity aura (GlacticOpenSource/Rig)

Coverage: Original playback observed (authored Enabled, two animation scripts; b15 steady wide/close, harness shutdown/startup; recorder clock, approximate).

## Read
1. A black hole on the chest: a pure black dot with a bright violet ring, the strongest value contrast in the frame.
2. Lilac flames licking up every body part, with bright box edges.
3. A swirling violet vortex on the floor (~7 studs) and a sparkling star cluster orbiting at the side (~4 studs out).
Silhouette: the body block outlined in light, sitting in a bright disc, with one point of black at its centre. The face and head stay clear.

## Layer roles
- **Primary shape (160 beams, 32 per body part)**: flat face beams Inverted Energy Beam (width 3 -> 5, Br 10) and BeamWavey fog (1 -> 5, Br 0.8) widen towards one end so the skin flares like flame; edge beams (0.2 and 0.05 wide, FaceCamera) = glowing wireframe.
- **Focal core (MiddleBlackhole, 5)**: Blurred Spec #000000, LE 0 / LightInfluence 1, size 0.4, rate 40, ZOffset 1.1 (topmost); Circle13 (dark disc, glowing rim) 0.4 -> 0.75 at ZOffset 1; violet glow at 0.8; Energy Swirl 1.61 -> 0. SpecAroundEffect bezier arc (size 5, ZOffset 5, forced in front).
- **Volume (AuraPart 8 + 2 lines)**: specs and faint smokes (Br 0.001-5) with the late-reveal curve; line streaks speed 18-22, rate 45 each. ZOffset -2/-3.
- **Ground (3, flat)**: Expanding Lightening Smoke 1.1 -> 7.45 (rate 40), Glowing Swirl, Swirling InOut (Br 20).
- **Orbiters**: Orbit1/2 Smudged Star **not LockedToPart** (leaves stars as the part moves), rings, two trails each (life 0.5).
- **Light**: SpotLight #cb72ff, tints the shadow purple.

## Timing
Persistent, 1-2 s lifetimes. Startup about 0.15 s (skin) / 0.55 s (core) / 1.6 s (floor); shutdown: skin gone at once, core gone by about 1.6 s, floor swirl by about 2.0 s.

## Colour and value
Particles #db4bff -> #b497ff; beams #f56aff, #e357ff, #a850ff, #ba6cff; trails #f781ff -> #c157ff. Brightest: edges and floor swirl. Darkest: the black core (#000000) and the tinted shadow. Holds on the sky because the skin is on the body, not against the sky.

## Techniques worth keeping
- A tiny black LightInfluence-1 sprite stacked above a rim-ring sprite by ZOffset for a focal black hole.
- Widening face beams (3 -> 5) for flame without particles.
- Late-reveal transparency (invisible to 0.59, visible at 0.69) with drag, so particles show only on the volume edge.
- Unlocked emitter on an animated orbit part for a free star trail.

## Weak points
Head is bare (no beams). Floor swirl is near-white on the grey floor and competes with the core. Only one orbiter clearly reads in the steady sheets.
