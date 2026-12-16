# TRAIL-1: Trail Pack / Right Arm

Coverage: Original playback observed (the place's own mover script). Sheets: `b20_wide_steady`, `b20_close_steady` (recorder clock, times approximate).

## Read
First: a white-hot ribbon with a pink outer edge and a cyan inner edge, about half a circle long, sweeping round at floor height. Second: a wake of small cyan and pink puffs strung along the ribbon (close sheet, 0.53-0.79 s). Third: tiny star glints. Silhouette is a flat crescent lying on the floor plane; the orbit is 30 studs across and the visible ribbon about 45 studs long (inferred: 45 studs/s x 1 s).

## Layer roles
- Primary shape: two Trails, both texture 18919601682 (a pre-coloured magenta/cyan/white strip on the wall), LightEmission 0, Brightness 15, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, Stretch, TextureLength 1, FaceCamera off. Colours #4184ff and #ff55ff tint the already coloured strip.
- Secondary motion: two ParticleEmitters on the part, 14050565084 4x4 OneShot flipbook (blank on the wall), LightEmission -5, Brightness 15, size 1.3, life 1 s, rate 20, speed 1.3, drag 2, spread 180. Not LockedToPart, so they stay where they were born and line the path. Colours #21b9ff and #fa63ff; ZOffset -2 and -1 keep them behind the ribbon.
- Accents, residue, light: none authored.

## Timing
Authored: everything Enabled; mover 3 rad/s, radius 15, 45 studs/s, period 2.09 s; trail and puffs live 1 s, so ribbon and wake are the same length. Observed: continuous, the same pose recurs about every 2.1-2.2 s. No entry or exit filmed.

## Colour and value
Palette #4184ff, #ff55ff, #21b9ff, #fa63ff over a magenta/cyan texture. Brightness 15 on LightEmission 0 clips every non-zero channel, so the ribbon core reads white and hue survives only on the soft edges. The LightEmission -5 puffs keep a saturated cyan core with a darker rim, which holds on both the bright sky band and the grey floor in the close sheet.

## Techniques worth keeping
- Pre-coloured trail texture plus a tint: two hues on one ribbon with no extra layer.
- Unlocked particles with lifetime equal to the trail lifetime give a wake exactly as long as the ribbon.
- Negative LightEmission on the wake puffs gives them a dark rim, so they separate from the white ribbon.
- Negative ZOffset on the puffs keeps the ribbon on top.

## Weak points
The ribbon is flat (FaceCamera off) and the part never turns: from a low camera it thins to a line on parts of the orbit (inferred from the geometry, not isolated in the sheets because other trails overlap). The first 8 close cells look frozen (capture stall).
