# CARNAGE: Carnage

Coverage: Original playback observed (160 Enabled emitters plus 11 Client scripts). Sheets: `b17_wide_steady`, `b18_close_steady` (18 s each, recorder clock, sampled about every 1.1 s).

## Read
First: a red arena. Wide floor swirl discs and rings under a small central figure, tall red fog curtains behind, falling sparks. Second: two swirl discs orbiting fast through the foreground (Spinning2 at a 40-stud radius). Third: occasional large bursts high above the figure, white at about 0.81 s top right and dark red-black at about 5.36 s top left. The floor is lit red by the PointLight.

## Layer roles
- Ground (Floor attachment, y -2.37): 17 flat rings on Floor/light, VelPerpendicular, size 0 -> 39.5 over about 1.2-1.6 s, LockedToPart, LE 0.5-1, Br 0.05-15, colour #e63e3e, each with its own ZOffset (0.001-0.015) so the stacked discs do not fight. Floor x4 (size to 45 +-9) and light/up x3 (to 32, Br 10) add depth.
- Atmosphere (Fog part, 18 layers): 13778319879 (4x4 white blots) and 13387960381 (soft dot), speed 49, size to 70, mostly LightEmission -5 (some -3 to 1), Br 0.1-300. Two layers accelerate down at 288 and 480 studs/s squared: falling streaks. deb1-3 debris at speed 147, Br 300, size about 1.
- Orbiters (Spinning2 x2, 16 layers each): Glow size 25, debris speed 68.6, fire layers 16503813045 (8x8 small fire puffs) and 12683695494 (8x8 dark smoke tufts), some LE -15 / -5, plus black #000000 copies.
- High sources (Main[1], Main[2]): big face-camera sprites to size 29 (LE -10 to 1, Br up to 200), Darkslasher streaks (speed 97.9, rate 83.4), Bezier (LE -5, Br 100, size 30), slash layers, and script-fired ts_ bursts (up to 200 dots per firing).
- Body: limbs 1525327413 (smoky cloud) LE -3 plus fire puffs, life 2.04 s; Head and Torso small extras.

## Timing
Authored: bursts 214 every 8 s (Main[1]) and 215 every 5 s (Main[2]); Main attachments circle every about 6.28 s; spin 3 degrees per frame. Observed: no global pulse over 18 s; two high bursts. Inferred: bursts match the script timers; the pattern repeats every 40 s.

## Colour and value
One hue: #e63e3e reds, all colours capped at #e6. Value range comes from Brightness (0.05 to 300) and negative LightEmission, not from colour, so the fog stays saturated red on light backgrounds and dark copies give black-red cores.

## Techniques worth keeping
- Stack flat rings with tiny ZOffset steps for a layered floor aura without z-fighting.
- Negative LightEmission (-5 to -15) on big sprites for saturated red with dark rims.
- Orbit emitter carriers with a tiny spin script on a parent attachment for moving sources.
- Two burst timers with co-prime periods (5 s, 8 s) avoid an obvious rhythm.

## Weak points
About 3364 steady particles is heavy. The small figure is lost in the noise. Spin depends on frame rate.
