# LQ-FROZENBLOOM (Aura Frozen Bloom)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First the pale blue ground swirl (concentric ripple rings, roughly 4 to 5 studs across, about 5 studs for the largest layer). Second, small ice sparkles and tiny flower-like bits rising and falling around the torso. Third, a faint soft puff at the chest. The silhouette is low and flat, a floor ripple with specks; there is no vertical form. Neighbouring pink auras in the frame mask the torso part.

## Layer roles
- Primary shape: HumanoidRootPart/Attachment3 (at the feet): two 8x8 ring flipbooks (tex 76951334461630, sizes 1.0 to 3.6 and 1.5 to 5.4, lifetime 1-2 s, rate 3, VelocityPerpendicular, Brightness 15) and "water wave" (tex 13992197350, size 1.5 to 5, rotation speed up to +-1000, lifetime 0.5-1 s, rate 3, 30 fps flipbook).
- Secondary motion: UpperTorso "IceEmitter" x2 (tex 16879659749 4x4 random, tex 18671876469 2x2 PingPong; size about 0.26 to 0.49, rate 15, speed 3-10, acceleration -5 down, drag 3, spread 40 from a Sphere surface). They are the sparkle/petal fall.
- Accents: StarEmitter (tex 12872162107, four-point star, size 0.13-0.16, rate 15, speed 5-14, acceleration +7 up, rotation speed +-360). A chest puff (tex 14919880888, size 0 to 4.6, Brightness 5, ZOffset -2, colour #6CB9F9).
- Residue and light: none authored (no PointLight, no dark layer).

## Timing
Authored: continuous, lifetimes 0.5-2.4 s. Observed: ripple rings rebuild about every 0.7 s; shutdown (harness-driven) removes swirl by about 1.0 s. Inferred: rhythm comes from the 3-per-second ring emission.

## Colour and value
Palette #83EEEF to #6CB9F9 to #4A8CF7 (ice cyan to blue). Brightness 15 on the ring layers gives the white-hot core of the swirl; all other values are mid-tone. On the pale sky and grey floor the cyan is low contrast: the swirl reads as lighter-than-floor white, but the sparkles are very small and nearly disappear at wide distance. There are no dark values.

## Techniques worth keeping
- A single ground ring flipbook scaled in two sizes (1.0-3.6 and 1.5-5.4) overlapping gives a fast ripple depth for two emitters only.
- Very high rotation speed (+-1000) on the 30 fps water layer makes the splash look turbulent.
- Spawning sparkles on a Sphere surface with drag 3 and downward acceleration gives a falling snowfall look.
- A tight cyan-to-blue three-key ramp shared by all layers keeps the palette coherent with just 7 emitters.

## Weak points
- The lowest-budget of the group (7 emitters, no lights, no dark layer, estimate about 78 particles).
- Torso layers (IceEmitter, Star) are tiny (0.13-0.5 studs) and hard to see in the wide sheet.
- No vertical silhouette: nothing reads above the knees, so it is weak as a character aura.
- Low contrast against the pale sky/floor: no negative LightEmission or dark underlay.
- Two of the texture ids (16879659749, 18671876469) look empty on the wall, so those layers may add little.
