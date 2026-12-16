# R6-AURA: violet sigil aura (Workspace/R6)

Coverage: Original playback observed (authored Enabled; b13 steady wide/close, harness shutdown/startup; recorder clock, approximate).

## Read
1. A camera-facing violet ring (~6-7 studs) round the whole body, like a portal, with dark-violet fill behind the torso.
2. A flat sigil disc on the floor (~8 studs) with thin light spikes radiating along the ground.
3. White sparks rising; blue-violet steam on the lower limbs.
From 22 studs it reads as one violet ball on a bright disc: a circle, not a person.

## Layer roles
- **Primary (Torso/aura, 12, FacingCamera)**: Sigil1 (2.93) and sigil2 (3.01) outline rings, Circle1 dotted arcs (0 -> 3.42), chromaticfloor (0 -> 7.72), Glare (9.16), lines (0 -> 5.25), Slash crescent, wavering, dotsB. LE 1, Br 1-30, life 1 s, transparency 1 -> 0 (mid-life) -> 1.
- **Dark support**: Dark cloud (LE -4, Br 20, 0 -> 7.36, ZOffset -0.002) and hlow (LE -1.5, ZOffset -0.02) behind the body; Floor Dark LE -10 (0 -> 7.8) and LE -1 (5.35, life 3) under the disc.
- **Ground (Floor, y -2.85, 15)**: the halo textures again, VelocityPerpendicular at speed 0.0001-0.01 so they lie flat (sigils 4.05-4.33, chromaticfloor 8.07). ray: life 3-5, rate 14, spread 180, squash -0.1 -> 0.9 = the floor spikes.
- **Secondary**: DebrisRing/1..8 (radius 2.6-3.1): Debris flipbook (speed 5.7-8.2, accel (0,16.4,-30), life 0.5) and Debris2 dots (Br 10000).
- **Body skin**: square-outline specks (Sphere surface, 0.18 -> 0, rate 5) on six parts; 32 limb beams, two per face, scroll 0.25 and 0.1, Br 20, visible on the lower ~40 % only.
- **Accents / light**: eye stars (1.49, drag 20), neck Rune ring; PointLight #5555ff range 10.

## Timing
Persistent, no period. Startup first visible about 0.4 s, full about 1.0 s; shutdown halo gone about 0.9 s, floor dark about 1.7 s, rays about 2.3 s.

## Colour and value
#af46ff -> #4f4795 -> #8c72ff -> #68378d on most layers; accents #5555ff, #b4a1ff. Brightest: ring outlines and Glare. Darkest: the LE -4/-10 clouds. The dark backing keeps the rings saturated on the sky; on the floor the Dark layer drops the value first so the disc reads.

## Techniques worth keeping
- One texture set, two orientations: FacingCamera halo, VelocityPerpendicular floor disc.
- Outline-only textures so the halo never fills the body.
- Negative-LE cloud behind and under the halo as value backing.
- Two beams per limb face at different scroll speeds for parallax.
- Long-life floor rays (3-5 s) under 1 s halo for a soft exit.

## Weak points
Body reads as a dark blue-grey block inside the ring; at 22 studs the character shape is lost in the circle.
