# LQ-KURAMA (Aura Kurama)

## Read
First: a dense, chaotic knot of magenta, violet and blood-red energy around the character, about 8 to 10 studs tall, with thin red lightning tendrils reaching out of it. Second: big red and white four-point stars flashing above and beside it. Third: dark smoke wisps and a purple glow on the floor. The silhouette is a messy, jagged cloud with no clear outline. (In the wide sheets the white HUD frame and the hearts belong to the neighbouring Aether and White Wings.)

## Layer roles
- Primary shape: six beams (18952237905, width 6.1/4.5/4.1/3.3 to 0, 100 segments, Brightness 5, camera-facing, colour #4f14ff to #ff393c, texture speeds 0.5 to 2) make the tendrils. Flame 16009847884 (Brightness 50, speed 123, up to 295 upward acceleration) and Aura2 (rate 100, LightEmission -5, Brightness 25, lifetime 0.2-0.4) form the body.
- Secondary: lightning layers 16034579669, 95424096298889, 17061859426 (lifetime 0.1-0.3, Brightness 15, size 5-12, spread 65-360, flipbook 16-32 fps) and flame shards 11517935503 (25 per burst, speed 17-63).
- Accents: 17061926066 four-point star (rate 25, lifetime 0.1-0.2, size curve up to 7.9, speed up to 518) and sparks 10205180639 (not viewed).
- Residue: four 15828867903 puffs (lifetime 1-2, size 2 to 12-18, two coloured, two #000000, Z -1) give dark smoke behind the colour.
- Light: two PointLights at the feet, violet (brightness 5, range 12) and red (1, 15); Circle rings (14687560696, LightEmission -1, colour fading to black) are floor rings, not viewed.

## Timing
Authored: Aura2 starts 0.4 s with a 2 s window; otherwise steady. Observed (native, 2.2 s): churn, no period, stars every few tenths of a second. Inferred: the 0.1-0.3 s layers dominate, so frames rarely repeat.

## Colour and value
Palette #4f14ff, #842cff, #8e72ff, #fe393e, #ff2024, #ff0000, #000000. Brightest: star cores and Aura2/Flame cores; darkest: black puffs and the Circle rings fading to #000000. The pink-violet reads clearly on the grey floor; on the pale sky the red stars hold well because of the negative-LightEmission layers (-1, -3, -5), which keep a saturated core.

## Techniques worth keeping
- Negative LightEmission (-1 to -5) on a high-rate layer (Aura2) gives a dark-edged saturated body that survives a bright sky.
- Violet-to-red colour keys on every layer so the whole thing reads as one gradient.
- A very fast star (speed 21-518, lifetime 0.1-0.2) with a size curve that spikes at 0.43 makes a lightning flash.
- Black smoke layers (#000000, LightEmission 0) beside coloured puffs for depth.
- Wide, many-segment beams with a size 6 to 0 taper as organic tendrils.

## Weak points
It is busy: with 17 emitters on short lifetimes the middle becomes a muddy magenta knot where the red tendrils and violet puffs overlap, and the character is hard to read. The four-point stars are large and randomly placed, so they flicker like glitches. It is mostly a dim-quality version of a lightning aura. Beam tendrils come from fixed attachments, so they look repetitive. No floor clipping seen. It is not weak in layer count; it is weak in readability.
