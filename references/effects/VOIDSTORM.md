# VOIDSTORM (Workspace/VoidStorm)

Coverage: Reconstructed preview observed (anchored duplicate; emitters and beams authored Enabled, filmed steady / shutdown / startup).

## Read
First a thick black-violet ring about 35-40 studs across lying on the ground (radius 17.5 studs authored plus sprite size). Second a pale lilac interior: long faint beam arcs criss-crossing the hole and a soft centre glow. Third small white lightning squiggles and spark dots flickering inside the dark band. Silhouette from the side is a flat pancake, 8-10 studs thick (r13 wide, r14 side).

## Layer roles
- Primary shape: per carrier `Images/Cloud` x2 (LE -0.9 / -0.5, Br 5 / 3, life 1.35-1.95, size 3.9-6.1), `bg-clouds` (LE -0.8, rate 35, size 4.9), `realistic_clouds` and `uhh_original_fog_flipbook` (LE -0.25 / -0.7); colour keys start at #000000.
- Secondary motion: all ring layers speed about -9.5 along the tangent face, acceleration (0, 4.8, -11.6), so the band rises and drifts.
- Accents: `Images/11613913346` lightning arcs (Br 25, life 1.6, flipbook 10 fps loop), `lightning spark sprite sheet` (Br 16.9), `image (57)` (Br 15.3).
- Sparkle: `Debrisflock`, `New Project (2) (1)`, `Smoll`, `download_29` dust/dot sheets at Br 95-120, LE 0.11-2.
- Light support: 6 beams 2a -> 2b, width 21.5 -> 30.5, curve +-3.58, LE 1, Br 1-2, TextureLength 600, speed 0.1/0.15, not camera-facing; `glow2`/`glwo1` (rate 8, life 0.5, size to 59.9, Br 0.2/0.5, Z -3).

## Timing
Authored: continuous, steady population about 3,370 particles (rate x life). Observed: startup beams first frame, ring outline 0.3 s, lightning about 1.0 s, full density 1.4-1.6 s; shutdown beams vanish at once, particles gone by 1.83 s. No pulse; lightning flickers at random points every 0.1-0.3 s.

## Colour and value
#000000 / #110e13 cloud bodies, #2b1e35 -> #43395d mids, highlights #765f92, #ad77ef, #c699ff; beams #3d2751 / #301f40; glow #db9cff -> #32009f. Darkest = the cloud wall; brightest = lightning and spark dots. On the sky and grey floor it reads strongly as a black ring round a lit hole; on the dark backdrop the black wall disappears and only a dim violet haze with lightning remains (r14).

## Techniques worth keeping
1. Negative-LightEmission clouds with black first keys as the body: the darkness is the shape (r13 wide).
2. Thin, very bright (Br 95-128) dust sheets over dark clouds for sparkle without washing out.
3. Slow wide beams across the interior as an always-visible base that also announces startup.
4. Ring of tangent-turned carriers: motion from layout, no script.

## Weak points
Loses its silhouette on a dark backdrop. Flat ground torus with no height variation reads as a pancake from low angles. At 16 studs (r13 close) large translucent planes with straight edges show (probably the non-camera-facing beams; not confirmed).
