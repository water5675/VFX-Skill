# TRAIL-8: Trail Pack / Part[7]

Coverage: Original playback observed (mover script in the place). Sheets: `b23_wide_steady`, `b23_close_steady` (recorder clock).

## Read
First: two ribbons side by side, a saturated red one on the outside of the curve and a cyan-white one inside it (close 0.51-0.78 s). Second: a row of pale blue outlined cloud puffs riding along the top of the inner ribbon. Third: small white four-point sparkles at the tail. The red band sits a stud or two outside the blue band all the way round, so the pair reads as one two-tone blade.

## Layer roles
- Primary shape: two Trails on 18919601682 (pre-coloured magenta/cyan/white strip), LightEmission 0, Brightness 20, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, Stretch, TextureLength 1, FaceCamera off; colours #182fff and #ff0000. The lateral offset between them comes from different attachment pairs (candidates +-3.185 and -3.729/-1.734).
- Secondary: Spec1 18919770734 (4x4 Loop 16 fps outlined cloud puffs), LightEmission 1, Brightness 8, size about 1.8-2.2 shrinking to 0, life 0.9 s, rate 45, speed 2-5, drag 6, colour #0011ff.
- Accents: Spec1 18919902168 (blank on the wall), LightEmission 1, Brightness 10, life 0.4-1.5 s, rate 45, colour #d792ff: the white sparkles.
- Both emitters unlocked, on an attachment 0.26 studs off centre.

## Timing
Authored: everything Enabled; mover 45 studs/s, period 2.09 s; trail 1 s. Observed: continuous, no pulse.

## Colour and value
#ff0000 and #182fff, puffs #0011ff, sparkles #d792ff. Brightness 20 multiplies every channel: pure red has zero green and blue, so it clips to pure red and stays saturated, while #182fff has some red and green and clips to cyan-white. Result: a dark-saturated outer edge and a bright inner core, which holds on the grey floor and on the sky.

## Techniques worth keeping
- Put the colour you want to keep saturated in a pure primary (zero in the other channels); under high Brightness only zero channels survive.
- Two trails on offset attachment pairs, one saturated and one washed, read as a blade with a coloured rim.
- Outlined toon puffs (an outline built into the flipbook) give the wake a drawn, anime look without a dark twin layer.

## Weak points
In the close sheet TRAIL-7's flame cloud repeatedly fills the frame (1.35-2.45 s, 3.58-4.42 s); the pack's orbits overlap. The puffs at Brightness 8 on #0011ff are close to the sky colour and lose contrast when seen against the sky.
