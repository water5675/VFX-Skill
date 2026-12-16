# TRAIL-7: Trail Pack / Part[6]

Coverage: Original playback observed (mover script in the place). Sheets: `b23_wide_steady`, `b23_close_steady` (recorder clock).

## Read
First: a thick cloud of red and orange toon flames with yellow hearts, dragged behind the head and drifting upward (close 1.36 s, 1.63 s, 3.59 s). Second: two or three thin yellow-orange lines under the flames, curving with the orbit. Third: small orange sparks thrown out sideways. At wide distance it is the most solid, opaque shape in the pack.

## Layer roles
- Primary shape: Fire1 18923564321 (a pre-coloured orange-red flame flipbook on the wall), 4x4 OneShot, LightEmission 0, Brightness 10, size 3, life 1.6 s, rate 44, speed 3-8, acceleration (0,15,0), drag 4.5, spread 15, colour #ff5e00 -> #ff4800 -> #ff0000. Unlocked: the cloud is the wake.
- Ribbon: two Trails on 18921149454 (white wavy flow pattern), LightEmission 0, Brightness 20, colours #ff1100 and #ff4800, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, FaceCamera off.
- Secondary: two Smoke layers 13712007292 (4x4 Loop 5 fps curling wisps), LightEmission 1, Brightness 1, size 0 -> 4.7, transparency 1 -> 0.47 -> 1, ZOffset -0.2.
- Accents: two Specs 15887200134 (2x2 pixel sparks), Brightness 15, rate 89, speed 15-50, drag 15, spin -300..300, size 1 -> 0.

## Timing
Authored: everything Enabled; mover 45 studs/s; trails 1 s; flames 1.6 s; sparks 0.5-1 s. Observed: continuous; the cloud keeps a steady density.

## Colour and value
#ff5e00, #ff4800, #ff0000, #ff1100. Brightness 20 on #ff1100 clips red to 1 and lifts green (0.067 x 20) to 1, so the trail lines read yellow; the flames at Brightness 10 keep their pre-coloured orange-red because they use LightEmission 0 and a coloured texture. The flames are opaque-looking and hold on both sky and floor; the brightest values are the yellow lines and flame hearts.

## Techniques worth keeping
- A pre-coloured toon flame flipbook with LightEmission 0 stays saturated at high Brightness; use it when the fire must read on a bright background.
- Particles that outlive the trail (1.6 s vs 1 s) extend the effect past the ribbon tail; upward acceleration makes it read as heat.
- Thin bright lines under a dense cloud give the shape a clean leading edge.
- Brightness on a near-red colour (#ff1100) shifts the trail to yellow: a cheap hot-core colour.

## Weak points
The flame cloud hides the ribbon almost completely; the trail layers add little. The cloud is heavy close to the camera (close 1.36-1.92 s) and has no breakup at its end: it just thins.
