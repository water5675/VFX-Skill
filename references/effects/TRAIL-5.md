# TRAIL-5: Trail Pack / Part[4]

Coverage: Original playback observed (mover script in the place). Sheets: `b22_wide_steady`, `b22_close_steady` (recorder clock).

## Read
First: a glossy blade-shaped stroke, white on one side and black on the other, that begins as a point at the head and swells behind it (close 1.92 s, 2.19 s, 4.15 s). Second: grey and black smoke balls rolling off the stroke (close 1.62 s, 3.85 s). Third: thin black and white lines at the tail. It looks like an ink brush stroke across the floor; the widest section is several studs (the likely attachment pair is +-4, 8 studs).

## Layer roles
- Primary shape: two Trails, LightEmission 0, Brightness 10, Lifetime 1, Stretch, TextureLength 1, FaceCamera off. One white (#ffffff, texture 18734793824, WidthScale 0:0 0.153:1 0.792:0.562 1:0), one black (#000000, texture 18734775448, WidthScale 0:0 0.101:1 ...). Both textures are blank on the wall; in the sheets the two ribbons overlap with a visible black edge beside the white body.
- Secondary / residue: Smoke1 16669188960 (4x4 OneShot puffy cloud), LightEmission 0.1, Brightness 4.43, size 4, life 0.8 s, rate 35, speed 0.001, rotation -360..360 with -50..50 spin, transparency 1 -> 0 in the first 10% of life, colour #000000 -> #959595 -> #f4f4f4 over life. Unlocked, so puffs stay where they are born.
- No accents or light.

## Timing
Authored: everything Enabled; mover 45 studs/s, period 2.09 s; trail 1 s, smoke 0.8 s. Observed: continuous; puffs appear black at the head and lighten to pale grey along the tail, matching the colour-over-life.

## Colour and value
Pure black #000000 and white #ffffff only. Brightness 10 cannot tint black, so the black ribbon stays black; the white ribbon goes full white. This gives the strongest value contrast of the nine on both the sky and the grey floor. The smoke ages dark -> light, so the head end is darkest.

## Techniques worth keeping
- Black-and-white ribbon pair with slightly different width ramps (head fades in at 0.10 vs 0.15): an ink stroke with a shifting dark edge.
- WidthScale starting at 0 gives a pointed head instead of a blunt cut.
- Smoke colour over life black -> white reads as burning off; fading in over the first 10% hides the spawn pop.
- Value contrast, not hue, keeps a trail readable over a grey floor.

## Weak points
The smoke balls are large (size 4) and dense at the head; when the stroke comes toward the camera they cover the ribbon (close 1.35 s, 3.59 s). No hue at all, so it can look like a placeholder next to coloured effects.
