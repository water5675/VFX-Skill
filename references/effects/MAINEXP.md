# MAINEXP: MainExplosion / Slash Explosion

Coverage: Original playback observed (the part's own `while wait(3.3)` script). Sheets: `b03_wide_steady`, `b04_close_steady`, `b04_side_steady` (recorder clock, times approximate).

## Read
First: a white star flash (wide 0.58 s). Second: a round orange-yellow toon fireball about 20 studs across, hanging 15 studs above the floor (wide 0.63-0.79 s). Third: it hollows into a ring of jagged flame fragments around a dark centre (0.83 s), and the ring is replaced by a dark grey smoke ball crossed by thin grey crescent arcs, with orange four-point stars thrown outward (1.26 s). Smoke fades by about 2 s.

## Layer roles
- Flash (life 0.1-0.15 s): Flares8 107202748597502 (soft starburst) and Yellow outlined 12795814652 (pre-coloured star-slash-to-ring flipbook), LE 1 Br 30, size 0 -> 15; Flare174New / Flare180New, LE 1 Br 15/25, size 2.5 -> 25, colour #ff4e22, ZOffset 3.
- Primary fireball: A 87962185594365 (blob breaking into a jagged ring, LE 0 Br 15, 2 particles), B 16860226897 and C 16860307403 (LE 0.2 Br 15, 3 each), life 0.5 s, size 2.5 -> 25, transparency 0 until 55% of life then fade, ZOffset 3, colour #ff4e22. The flipbook itself turns the ball into the ring.
- Secondary motion: Flares1 x2 14379746490 (flame flicks), speed 90-180, drag 8, VelParallel, squash -1/-2, life 0.65-1.3 s.
- Accents: Star12 / Star30 (LE -3 / -2, Br 40, 8 + 6 particles), Specs1 x2 (LE -2, Br 30, 20 each, speed 45-135, drag 7, spin +-600, locked) with size curves that drop to 0 and come back: blinking stars.
- Residue: Cut Smoke 11799607237 (12) and Low Res 8x8 Smoke 16503748507 (18), colour #ffffff but Brightness 0 / 0.01 with LE 0.7 / 0.6, life 1.2-2.4 s, size 3 -> 17.
- Dark support: Crescents (Blur 3, Crescent1 x2, New56 x2), Brightness 0-0.5, size 3 -> 27-30, VelPerpendicular, spin 50-240: grey arcs swirling in the smoke.

## Timing
Authored (one cycle, all at t = 0 because the script ignores EmitDelay): flash 0-0.15 s; fireball 0-0.5 s, solid to 0.27 s; flame flicks to 1.3 s; stars to 1.2 s; specs to 1.8 s; crescents to 2.2 s; smoke to 2.4 s. Observed: flash at cycle start; full fireball first 0.1 s; ring about 0.15-0.25 s; smoke and stars 0.3-0.8 s; smoke thins to nothing by about 1.6-2.1 s; next cycle about 3.3 s after the last.

## Colour and value
Fire #ff4e22 / #ff2b0f / #ff2c19; white smoke at Brightness 0 reads dark grey; crescents read grey. Brightest: flash and fireball core (yellow-white at Brightness 15-30). Darkest: the smoke ball, which holds on the sky (side 1.67 s). Negative-LE stars keep orange cores.

## Techniques worth keeping
- Let the flipbook do the phase change: one blob-to-ring flipbook gives fireball then ring with no second layer.
- Dark smoke from Brightness 0 on a white colour.
- Fireball opaque to about 55% of life, then a fast fade.
- Low-Brightness spinning crescents as dark swirl lines in smoke.
- Size curves that dip to 0 and return make stars twinkle.

## Weak points
The close camera sits inside the blast. The script ignores the authored 0.02 s offsets. About 1.5 s of dead time between cycles.
