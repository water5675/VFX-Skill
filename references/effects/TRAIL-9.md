# TRAIL-9: Trail Pack / Part[8]

Coverage: Original playback observed (mover script in the place). Sheets: `b24_wide_steady`, `b24_close_steady`, `b24_top_steady` (recorder clock).

## Read
First: a pink-violet ribbon with a bright white-pink head (top view: an even, thin crescent about 180 degrees of the 30-stud orbit). Second: dark violet flame licks and pale violet smoke shed along it (close 1.90 s, 2.17 s, 4.17 s). Third: a flickering white flare and sparks on the head. From the side it is a low crescent with a flame fringe; from above a clean arc.

## Layer roles
- Primary shape: five Trails, same stack as TRAIL-2: 18227878318 and 18227822694 (blank on the wall, #d631ff) plus three 18568378162 (white jagged flame cut-out, #761b8d), all LightEmission 0, Brightness 20, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, FaceCamera off. The darker colour on the three ragged copies keeps a violet fringe after Brightness clipping.
- Secondary: Fire1 x2 and Fire2 x2, 15719960552 (4x4 crescent claw flames), LightEmission 0, Brightness 8, size 0 -> 3, life 0.25-0.75 s, rate 20 each, speed 3-8, colour #ffffff -> #cb77ff -> #3d047f over life (white-hot to dark violet); Fire1 copies accelerate up 15. Smoke x2 13712007292 (LE 1, Br 1, #c123ff), size to 4.7.
- Accents: Specs x2 15887200134 (pixel sparks), Brightness 15, rate 89, speed 15-50, colour #f8ddff -> #a74ef3 -> #310882.
- Head light (Attachment[3]/0, all LockedToPart, life 0.1-0.3 s): Flare1 13711999895 size 7.8, Flare2 x2 (one fixed at -30 deg), Glow 13712004045 size 4.4, Glow1 shrinking 4.8 -> 0, rate 53.

## Timing
Authored: everything Enabled; mover 45 studs/s, period 2.09 s; trail 1 s; flames under 0.75 s so they stay near the front half of the ribbon. Observed: steady ribbon, shimmering head.

## Colour and value
#d631ff, #761b8d, #cb77ff -> #3d047f, #c123ff, #d52eff / #fb83ff head. Brightest: the white-pink head and ribbon core. Darkest: the #3d047f end of the flame colour ramp, which gives dark violet licks that keep contrast on the grey floor.

## Techniques worth keeping
- Colour-over-life white -> mid -> very dark on flame flipbooks: hot at birth, dark smoke-like at death, no extra smoke layer needed.
- Short-lived locked flares (0.1-0.3 s, rate 20-53) give a living head that flickers while the ribbon stays smooth.
- Re-use one trail stack with a darker colour on the ragged copies to keep hue on the fringe.
- Flame lifetimes shorter than the trail lifetime keep the fire at the front and leave a clean tail.

## Weak points
Flame licks thin out at wide distance (wide sheet: the trail reads mostly pale pink). Same pink-white wash as TRAIL-2 on the ribbon core.
