# ORB (Workspace/Orb)

Coverage: Original playback observed (b12). Studies (s08-s10) use an anchored duplicate; re-checked after the 2026-12-04 sheet rebuild.

## Read
First: a white-hot core inside a white compass sigil ring. Second: an indigo-black halo about as wide as the ring's tips. Third: orbiting white arcs, faint rays and a small grid "funnel" above. Round silhouette, dark body about 9 studs across on screen (inferred; part 6.94 studs). At 30 studs ring tips, core, dark rim and rays read; at 60 a white core in a dark violet rim with glare streaks; at 120 a ~16-px dot, white centre, dark edge.

## Layer roles
- **Primary shape:** Sigil1 (compass ring, 4.56), sigil2 (1.17), Circle1 (dotted ring, grows 0 to 4), chromaticfloor (grows 0 to 9.3); LE 1, Br 10-30, ZOffset 0-0.002.
- **Core:** Glare (star glare, 7.12, Br 20, ZOffset 1), Hit 1, dotsB (ZOffset 2), debris, two outline-square layers.
- **Secondary motion:** Slash/SurfaceSlash (arcs, rate 15, life 2), Lines/lines, wavering (ZOffset 8.01), ray (life 3-5).
- **Dark support:** Dark (blob, LE -1, Br 0.3, 6.19), Dark (cloud, LE -10, grows 0 to 9), hlow (LE -1.5, grows 0 to 9.7, transparency >= 0.7); ZOffset -0.001 to -0.02.
- **Light:** PointLight #5555ff, range 10; beams EnergyWall (grid) and Beam (dots), Br 10/100.

## Timing
Authored: persistent, lifetimes 0.5-2 s, Dark 3 s, ray 3-5 s. Observed (recorder clock): dark dot 0.15 s, glare flash 0.55-0.82 s, ring complete 0.95 s, full about 1.05 s. Shutdown: core gone about 0.65 s, halo and ray fan to about 2.35 s, rays to about 3 s; beams never stop. Steady: no global pulse, only flicker and irregular glare flares.

## Colour and value
Emitters #af46ff, #4f4795, #8c72ff, #68378d, #5a46c5, #5555ff, #767aad, #b4a1ff; beams #5555ff to #aa00ff. Brightest: core and sigil lines; darkest: the halo. White floor: the halo is the silhouette, the strongest read. Black: the halo disappears and the orb reads as a larger white-violet glow. Without the halo the core is a flat white disc (s09_all_without_dark_halo).

## Techniques worth keeping
1. Negative-LightEmission dark clouds behind the additive core (ZOffset -0.001 to -0.02): contrast on any backdrop, and what survives at 120 studs.
2. A "static" sigil from overlapping copies: rate x life >= 2, transparency 1/0/1, speed ~0, locked.
3. Rings growing from size 0 (Circle1, chromaticfloor) give a constant ripple.
4. Large ZOffset (wavering 8.01, dotsB and Lines 2) keeps motion in front of the sigil.
5. A short horizontal glare (Br 20) gives flashes that still show at 60 studs.

## Weak points
Sunk into the floor (s10 ground sheets), halo, ring and core end on a hard straight line with the darkest band on it, while arcs, sparks and outline-square fragments keep drawing over the floor below the line: the cut looks broken, not buried. At 120 studs only the dot survives. The grid funnel stays after shutdown.
