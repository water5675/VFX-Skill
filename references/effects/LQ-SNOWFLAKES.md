# LQ-SNOWFLAKES (Aura_SnowFlakes)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b25, approximate times).

## Read
First a bright white-blue glow ball at about chest height, second pale blue wisps rising around the body, third small snowflakes drifting off. The silhouette is a loose cloud about 4-5 studs across; it reads as a light source with flakes, not as a shape. The big purple aura on the left of the wide sheets and the fire behind belong to other effects.

## Layer roles
- Primary: FLAME SHARDS 22 (`16879789169`, size 2 to 6, Brightness 25, LightEmission 1, #7083ff) as the glow ball; PointLight brightness 2, range 8, #5980ff.
- Secondary motion: UpperTorso puffs `13013256540` and `14919880888` (size 0 to about 5, 4 per s, 0.5-1 s, #7d8aff / #709dff) and `12110213243` on Attachment0 (15 per s, speed 18, drag 15, VelParallel, #ffffff > #8f9aff > #4a71ff).
- Accents: Specs23 snowflakes `17226850679` (50 per s, size 0.2-1, rotation speed up to 300, speed 13-53 with upward acceleration 40), AZFI20 `13413826512` sparks (25 per s), two Sparks1 streaks on Attachment2 (15 per s, #6380ff, VelParallel, orientation 90).
- Residue: none; everything lives under 1.3 s.
- Beams (5): Attachment3 pair `5830549480` width 1.6/1.02 and three cape ribbons (`12278581364`, `13486415669`) width 1 to 10 / 1 to 7 / 1 to 5, Brightness 4.

## Timing
Authored: continuous, no delays, lifetimes 0.2-1.3 s. Observed: no beat over 2.2 s; on shutdown the glow and wisps persist to about +0.3 s and are gone by about +0.5 s. Startup (b25_wide_startup): first wisps about 0.3-0.4 s, glow ball about 0.5 s, full by about 0.7-0.8 s.

## Colour and value
Palette #7083ff, #8fa4ff, #5e7cff, #3e58ff, #7b88ff, #ffffff. Brightest value is the white core of the glow ball; darkest is the blue at the ends of the wisps. On the sheets' pale blue sky and light grey floor the glow ball holds because of Brightness 25 and the light; the snowflakes and the wisps are close to the floor value and nearly vanish.

## Techniques worth keeping
1. A single high-Brightness (25) round sprite with a matching PointLight gives a strong light source from one emitter.
2. Snowflakes: a fast rotation speed (up to 300) plus an upward acceleration (40) with high drag makes flakes pop up and float.
3. Orientation VelParallel with orientation 90 turns round spark textures into thin streaks.
4. Per-emitter size ranges like 0.2-1 on the flakes keep the cloud from looking uniform.

## Weak points
- Low contrast: pale blue and white on a pale blue sky and light floor; the flakes are barely visible at 17 studs.
- Small footprint: the effect is much smaller than the neighbouring auras; as an aura it has no body-wide shape.
- Five beams add nothing readable in the sheets (cape ribbons and the pair on `5830549480`, which is blank on the wall page).
- The sheet framing puts it near the edge in the close sheet, so detail could not be judged.
- Short lifetimes (0.5-1 s) leave no residue or trail, so it flickers out at once on shutdown.
