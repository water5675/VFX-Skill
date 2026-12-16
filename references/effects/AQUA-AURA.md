# AQUA-AURA: water-skin aura on the rig (AquaticOpenSource/Rig)

Coverage: Original playback observed (authored Enabled; b14 steady wide/close, harness shutdown/startup; recorder clock, approximate). AQUA-PART runs on the same spot in every sheet.

## Read
1. The body itself turns to moving water: torso and limbs carry a blue caustic texture flowing upward, with thin bright edges on every box.
2. A bright water pool on the floor (~6-8 studs) with rings rolling outward.
3. Soft blue plasma haze hugging each body part.
The silhouette is the character's own block shape, lit from inside; there is no halo beyond about one stud off the body.

## Layer roles
- **Primary shape (80 beams, all Br 0.1-5, LE 1)**: per body part, flat (non-FaceCamera) beams laid across the faces between rotated face-centre attachments: BeamWater ripples (18824145778, width 1.5 on limbs, 3-3.4 on torso, scroll 0.5) and BeamWater greyscaled (1246346065, width 2.4 limbs / 5.5 torso, scroll 1). Edges: 40 Beam25 (16892512753, width 0.05, FaceCamera, Br 5) between the corner attachments (+-0.48, +-0.975, +-0.48) = a glowing wireframe of each box. Head has none.
- **Secondary (5 emitters, one per part)**: Erica Plasma Water 8x8 flipbook, size 0.6 -> 0.93, rate 40, life 2, speed 0.001, Br 0.25, ZOffset -1 (behind the beam skin). Many dim particles stack into haze.
- **Ground (4)**: floor Attachment (y -3): Fading Shockwave 3.1 -> 7.7 (rate 40, life 1, Br 0.1) and Water22 1.55 -> 6 (rate 15, life 2, Br 2), both VelocityPerpendicular; 0.4 above: Erica Water Specs (rate 40, Br 0.001) and Energy Shockwave (rate 15, Br 0.05).
- **Light / dark support**: none (AQUA-PART has the SpotLight).

## Timing
Persistent, lifetimes 1-2 s, no cues. Observed: continuous upward flow. Shutdown: beam skin gone at once, floor fades over about 2 s. Startup: skin instant, haze and pool full in about 1 s.

## Colour and value
#1e83ff -> #a7d2ff on particles, #075eff -> #beddff on beams. Brightest: box edges and pool centre. No dark layer. On the sky the pale edges merge with the horizon but the blue mid-faces hold; on the floor the pool reads strongly.

## Techniques worth keeping
- Skin the body with flat beams spanning each face (texture scroll for flow) instead of particles: zero particle cost and an exact silhouette.
- 0.05-wide FaceCamera beams on box edges = a cheap rim light / wireframe.
- Very low Brightness (0.001-0.25) at high rate (40) for haze that never blows out.
- ZOffset -1 on the body haze so the beam skin stays on top.

## Weak points
Beams switch off instantly (hard cut in the shutdown sheet). The bare head reads as an uncovered grey block.
