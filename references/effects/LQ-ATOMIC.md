# LQ-ATOMIC (Aura_Atomic)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b28, approximate times).

## Read
First a big fan of white-lavender looping streaks, 6-8 studs across, thrown outward from the body. Second a tall pale vertical pillar of light. Third a lavender haze across the floor and a few glassy bubbles from neighbouring effects. Silhouette: a starburst, taller than the figure. In the sheets the dummy is almost hidden by the beams.

## Layer roles
- Primary shape: 32 Beams, 16 attachment pairs drawn twice. `8089467613` (outlined loop lines, width 1.33 > 3.98 or 2.07 > 6.22, curve -5/1, texture length 1, scroll 1) and `18925205019` (smoke swirl, texture length 0.625, scroll 0.8). LightEmission 1, Brightness 5, colour #8741ff, no face-camera. Transparency 0:1, 0.28 to 0.16:1, 0.36:0.075, 1:1.
- Secondary motion: AZFI20 `13413826512` (8x8, 25 per s, 0.3-1.3 s, speed 10-200, acceleration (0,48,0), #6e34ff), Aura2 `16860267787` (4x4, 15 per s, 0.2-0.4 s, size 6, transparency 0.9, acceleration (0,2000,0), #9225ff, ZOffset 1).
- Accents: two Sparks1 `8114157061` (speed 34-453, acceleration (0,1000,0), drag 100, orientation 90, #5f29ff) and AOESPARK2 `9206957843` (8x8, 30 fps, 0.1-0.3 s, size 10, #8a23ff, back-of-box shape).
- Light: PointLight brightness 5, range 8, #7037ff.

## Timing
Authored: continuous; beams scroll at 0.8-1 studs of texture per second; particles live 0.1-1.3 s. Observed: the fan keeps changing shape with no beat over 2.2 s. Shutdown: fan and pillar gone by about +0.3 to +0.4 s; startup (last cell) returns at full size at once.

## Colour and value
Palette #8741ff, #6e34ff, #9225ff, #5f29ff, #8a23ff, lightening to white where beams overlap. Brightest: beam crossings near the body (Brightness 5 with LightEmission 1 stacked 32 times); darkest: none (no dark layer). On the pale blue sky the lavender fan washes toward white and loses edge; on the grey floor the haze reads as a purple pool.

## Techniques worth keeping
1. Pair a thin outline beam with a soft smoke beam on the same attachments: one gives crisp lines, the other gives bulk.
2. Texture scroll (speed 0.8-1) with transparency keys that open at 36 % animates a beam without moving its endpoints.
3. Negative CurveSize0 (-5) with curve 1 bends each beam into a loop, so 16 pairs of attachments give a fan.
4. Extreme drag (100) with speeds up to 453 and 1000 acceleration makes thin sparks that fire and stop.
5. A large soft layer with transparency 0.9 (Aura2) adds haze without hiding the lines.

## Weak points
- Hard to read: the fan blows to white and covers the rig, so there is no clear body silhouette.
- Value range is narrow: everything is light lavender, no dark support layer, weak on the pale sky.
- 32 beams for one look; the pairs duplicate each other.
- Low variety in the 5 particle layers (about 46 live particles); sparks vanish fast.
- Several textures (`9206957843`, `16860267787`) read empty on the wall page, so those layers may add little.
