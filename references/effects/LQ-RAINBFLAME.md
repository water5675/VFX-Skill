# LQ-RAINBFLAME (Aura Rainbow Flame)

## Read
First: a ragged flame in yellow, orange and hot magenta that flickers around the lower half of the figure, tongues about 3 to 5 studs tall. Second: pink sparks and small red chips thrown off. Third: a faint violet wind swirl. The silhouette is a flicker, not a solid shape. The blue in the colour keys never reads; what you see is magenta, orange and yellow.

## Layer roles
- Primary shape: aa1 flame tongues (138209242993782) on every body part, colour #1121ff to #ff5c1c (at 0.635) to #ff0000, size up to 0.6 (torso up to 1.0), speed 4-13 (torso 7-22), acceleration up 8.5, drag 15, lifetime 0.25-0.75. Torso copies at rate 50 and 15 (LightEmission -1; one with LightEmission -14, Brightness 25, colour #1d46ff to #ff0066).
- Secondary motion: b3 flame chips (16010698693), size 0 to 2.8 (torso 4.8), colour #1736ff to #4e03ef to #ff3b00 to #ff0000, rate 5 per part, rate 50 on torso, LightEmission 0 or -1.
- Accents: Wind35 swirls (91804963265247, #792bff, size to 0.3), Specs dots on torso (8084996370, #fd3300, rate 50, lifetime 0.75-1.15, rotation speed 500-700), a glow 16879789169 (#ff6011, LightEmission 1, size 2.8 to 8) and Chromatic Smoke 119285901217815 (#ff4a26, rate 15).
- Residue and dark support: none; fading by transparency curves.
- Light: one PointLight on UpperTorso.

## Timing
Authored: nothing timed; lifetimes 0.1-1.15 s. Observed (native, 2.2 s): constant flicker; a bigger yellow tongue appears around +0.6 to +0.75 s. Inferred: no loop.

## Colour and value
Authored palette: #1121ff, #1736ff, #4e03ef, #792bff, #1d46ff, #ff0066, #ff5c1c, #ff3b00, #ff0000, #ff4a26, #fd3300. Seen in sheets: yellow-white cores, orange, magenta, red. Brightest: yellow-white flame cores in the close sheet; darkest: the red edges. It reads clearly on the pale floor and sky because of the negative LightEmission layers (-1 and -14) that keep saturation; the blue ends of the keys are too brief to show.

## Techniques worth keeping
- Identical three-layer kit (flame, chips, wind) copied onto all 14 limbs plus a heavier torso kit gives pose-following coverage.
- Colour keys from blue through orange to red over the particle life so the hot core is at the base and the red edge at the tip.
- LightEmission -14 with Brightness 25 on the torso flame is a very strong saturation lock (see the blend chart: negative values keep a core on bright backgrounds).
- Rotation speed 500-700 on small dot sprites for glitter without extra texture.
- Using a glow sprite with a size curve 2.8 to 8 and a low-alpha ramp behind the torso for a hot base.

## Weak points
The aura is 50 layers but the visible effect is a thin ragged flicker; each limb contributes only 5 particles per second per layer, so only the torso really reads. Because every layer lives under 0.75 s it never builds a body. The rainbow in the name is not visible: blue only appears at birth for a tenth of a second. In the sheets the figure is a grey block and the flame is partly cropped, so the wide view shows a small cluster. Hot yellow tongues are bright against the sky but there is no ground contact, no dark support and no ember trail.
