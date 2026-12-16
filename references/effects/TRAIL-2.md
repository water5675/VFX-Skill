# TRAIL-2: Trail Pack / Part[1]

Coverage: Original playback observed (mover script in the place). Sheets: `b20_wide_steady`, `b20_close_steady` (recorder clock).

## Read
First: a pink-white ribbon with a ragged, scalloped edge sweeping half a circle at floor height. Second: red flame flecks, orbs and puffs left behind along it. Third: an occasional big red spiked flare (about 15 studs) blinking on the head (close 1.34 s, 1.61 s, 3.61 s). Everything is one hue, #ff2525 / #ff2f2f.

## Layer roles
- Primary shape: five Trails, LightEmission 0, Brightness 20, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, Stretch, TextureLength 1, FaceCamera off, colour #ff2f2f. Three use 18568378162 (a white jagged flame cut-out on the wall), two use 18227878318 / 18227822694 (blank on the wall). Stacking three copies of a ragged texture gives the scalloped edge.
- Head (Attachment BALL, rate 100 each, life 1.25 s): centrefire 8x8 flipbook (LE 1 Br 4), fire1/fire2 4x4 (LE 0.5 Br 5), specs1 8x8 (Br 30), specs2 (Br 0, a dark twin), smoke (LI 1, rate 50). Sizes grow 0 -> about 1-3 over life. flare 13189667061 locked to part, size 0 -> 14.6, rate 3: the blinking spike. sparks1 locked, VelPerpendicular.
- Wake (Attachment[5]): -_fire_00000 (size to 5.8, Br 25, VelParallel), two Orbs (13968782648, LE 1 Br 25, rate 25.4, squash wobble), a Smoke sprite (8120749500) at transparency 0.93-1, stars 17062454564 (speed 0-490 with drag 56.8: they burst out and stop dead), and two fast flecks (speed 10.5 with gravity -52, speed 52 with drag 8).
- Dark support: specs2 and the Brightness 0 smoke.

## Timing
Authored: all Enabled, mover 3 rad/s (45 studs/s, period 2.09 s); trails 1 s, particles 1.25 s. Observed: continuous; the spike flare is intermittent because only 3 per second are born.

## Colour and value
One authored hue (#ff2525/#ff2f2f). Brightness 20 on a colour with non-zero green and blue clips to pink-white, so the ribbon reads pale pink; red survives only in the low-Brightness flipbooks and orbs. On the grey floor the pale ribbon has little contrast; the red flecks carry the hue.

## Techniques worth keeping
- Three stacked trails with a ragged cut-out texture make a flame-edged ribbon without a flipbook.
- Head layers (rate 100, near-zero speed, unlocked) and a locked low-rate flare give a "comet head" that differs from the wake.
- Huge speed plus huge drag (490 / 56.8) puts sparkles at a fixed radius around the head instantly.
- A Brightness 0 twin of a bright spec layer adds dark grain inside the glow.

## Weak points
The ribbon washes out to pink-white, so it loses its red identity next to the other trails. 767 particles alive for one trail is heavy. The flare blinking at 3 per second reads as a random pop.
