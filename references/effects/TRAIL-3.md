# TRAIL-3: Trail Pack / Part[2]

Coverage: Original playback observed (mover script in the place). Sheets: `b21_wide_steady`, `b21_close_steady` (recorder clock).

## Read
First: a thick ribbon whose colour runs from white-yellow at the head through green and cyan to violet at the tail. Second: a halo of white four-point sparkles riding over it. Third: small outlined puffs in the same rainbow colours. It is a flat crescent on the floor plane, about half the 30-stud orbit long. In the close sheet (0.53-0.77 s) the ribbon also shows two parallel strands, which fits two trails on two different attachment pairs.

## Layer roles
- Primary shape: two Trails on 18919601682 (pre-coloured magenta/cyan/white strip), LightEmission 0, Brightness 20, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, Stretch, TextureLength 1, FaceCamera off. Colour is a gradient over the trail: #ff0000 -> #ffb300 (0.39-0.42) -> #2142ff / #1842ff (0.79-0.81) -> #aa55ff.
- Accents: Spec1 18919902168 (blank on the wall), LightEmission 1, Brightness 15, life 0.4-1.5 s, size up to about 0.94, rate 45, speed 2-5, drag 6, rotation speed 50-100, colour #d792ff: the white sparkles.
- Secondary: Spec1 18919770734 (4x4 Loop 16 fps outlined cloud puffs on the wall), LightEmission 1, Brightness 10, life 0.9 s, size about 1.8-2.2, rate 45, with its own rainbow gradient over particle life (#ff0000 -> #ff5e00 -> #26ff00 -> #aa55ff).
- Both emitters sit on an attachment 0.26 studs off centre and are not locked, so they form a wake.

## Timing
Authored: all Enabled; mover 45 studs/s, period 2.09 s; trail 1 s; puffs 0.9 s; sparkles up to 1.5 s. Observed: continuous, no pulse; the colour order is fixed head-to-tail at every point of the orbit.

## Colour and value
Hex: #ff0000, #ffb300, #2142ff, #aa55ff on a coloured texture. With Brightness 20 the red/orange head clips to yellow-white, the blue section clips to cyan, and the violet tail stays violet-pink: the brightest value is at the head and the most saturated colour at the tail. It holds on the grey floor better than the single-hue trails because neighbouring hues contrast with each other.

## Techniques worth keeping
- A ColorSequence on the Trail reads as a head-to-tail gradient (age-based), a cheap "rainbow" or "cooling" ribbon.
- Give the particle wake a matching ColorSequence over its own life so puffs left behind age through the same colours.
- Two trails on different attachment pairs give a double-strand ribbon.

## Weak points
Brightness 20 clips the red start to yellow-white, so the authored red never shows. Flat ribbon (FaceCamera off) thins from low angles (inferred).
