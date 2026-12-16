# TRAIL-6: Trail Pack / Part[5]

Coverage: Original playback observed (mover script in the place). Sheets: `b22_wide_steady`, `b22_close_steady` (recorder clock).

## Read
First: a broad white band, about 6 studs wide, with pink-violet streaks inside and a pink rim, sweeping half a circle 15 studs above the floor. Second: when the band turns edge-on it breaks into three thin parallel white-pink lines (close 1.05-1.62 s). Third: a few small sparkles. In the wide sheet it is the white streak nearest the horizon, the brightest object in frame.

## Layer roles
- Primary shape: band, two Trails l2 -> r2 (6 studs), textures 18734775448 and 18734793824 (blank on the wall), TextureLength 5, Stretch.
- Rims: two Trails l1 -> l2 and r1 -> r2 (1 stud each, no texture, TextureLength 0.1): solid colour edge lines on both sides of the band.
- All four: FaceCamera on, LightEmission 1, Brightness 10, colour #ee37ff, Lifetime 1, WidthScale 0:1 1:0 (straight taper), MinLength 0.1.
- Accents: Spec1 10953167939 (small soft dot), LightEmission 1, Brightness 15, life 0.4-1.5 s, rate 45, speed 2-5, drag 6, colour #ce3cff, unlocked.

## Timing
Authored: everything Enabled; mover 45 studs/s, period 2.09 s; trails 1 s. Observed: full band about 0.52-0.75 s, separated lines about 1.05-1.62 s, a single thin streak about 1.92-2.19 s, full band again about 2.75 s and 4.72 s. The look cycles with the orbit.

## Colour and value
One hue #ee37ff with LightEmission 1 (additive) and Brightness 10: the band core is pure white and only the thin rims and texture gaps show magenta. Against the pale sky it is nearly white-on-white; against the grey floor it reads as a hot white blade.

## Techniques worth keeping
- Rim trails: two narrow untextured trails on the outer attachments framing a wide textured band give a clean outlined blade.
- Naming the attachments (l1, l2, r1, r2) makes each trail's span explicit; the other eight parts use duplicate "Attachment" names that cannot be resolved later.
- FaceCamera on keeps the band facing the viewer across most of the orbit, unlike the flat trails of the pack.
- A long TextureLength (5) on the band stretches interior marks into speed streaks.

## Weak points
Additive LightEmission 1 at Brightness 10 whites out the hue; magenta survives only at the rims. The band shows a hard square end in the close sheet (0.52-0.75 s, 2.75 s). When foreshortened the band and rims separate into three disconnected lines, which reads as a different effect.
