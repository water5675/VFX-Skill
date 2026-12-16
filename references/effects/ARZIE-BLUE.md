# ARZIE-BLUE: Workspace/"blue arzie"

Coverage: Reconstructed preview observed (anchored duplicate, harness burst at 0). Sheets: `r02_wide`, `r02_close`, `r02_close_slow` (+ close peaks), `b02_close`.

The same ground blast with an "ARISE" text sprite as ARZIE-PURPLE (read that note for roles and timing), recoloured blue.

## Read
Small blue-white core, a flat flash, a royal-blue blast with dark smoke and slate rocks, then ARISE glowing pale cyan-white. The core reads whiter than the purple version. In `r02` the anchored duplicate sits at the authored y 10, so the blast hangs above the floor and rocks fall below it; in `b02` the original rests on the floor and the flat flash reads as a large white disc (0.047-0.15 s).

## Layer roles
Identical to ARZIE-PURPLE. A name-independent match (`lab:tools/diff_ice_arzie.py`, every column except Brightness and colour used as the key) pairs all 35 emitters one to one with zero left over: same textures, flipbooks, LightEmission, LightInfluence, sizes, transparency curves, lifetimes, speeds, drag, spread, rotation, orientation, shapes, ZOffset, counts. Only the child order differs.

## Timing
Same as purple: burst at 0; ARISE alone 0.8-1.12 s, gone by 1.41 s.

## Colour and value
Exact recolour (purple -> blue):
- 28 colours rotate by -30 degrees of hue at identical saturation and value: #973dff -> #3d44ff (x10), #973eff -> #3e45ff (x2), #7c3bff -> #3b5cff (Arise), #8b28ff -> #2830ff, #8922ff -> #222bff, dark twins #150a2b -> #0a102b (x10) and #150a2c / #190a2c / #0d061a likewise (`lab:tools/hue_check.py`).
- Rock6 is the one exception: #a960ff -> #6681ac (hue -50.6, saturation 0.62 -> 0.41, value 1 -> 0.67) and Brightness 7 -> 1, giving slate-grey rocks.
- Brightness 7 -> 12 on the other 17 bright layers; the 17 dark twins keep their Brightness.
- Neutral colours unchanged: #ffffff, #7f7f7f, #000000, #2c2c2c.
Inferred: the blue main colour has about 28% less luminance than the purple, and the Brightness raise (x1.7) overcompensates, hence the whiter core. Inferred direction: purple is the source, since the purple rock follows the family hue while the blue rock is a hand-picked off-family colour; not recorded in the place.

## Techniques worth keeping
- Recolour by rotating hue only, keeping S and V, including the dark twins.
- Re-balance Brightness after a hue change; blue needs more than purple.
- Leave neutrals (white cores, greys, black) untouched so the value structure holds.

## Weak points
The core flash clips to white more than in purple; the floating position at y 10 (authored) makes the ground flash read edge-on in the anchored preview.
