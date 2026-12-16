# MONARCH-FLAMES: red Monarch area aura (Auras/MonarchDaggerFlames)

Coverage: Original playback observed (authored Enabled, no script; b16 steady wide 54 / close 25 studs, harness shutdown/startup; recorder clock, approximate). The blue twin MONARCH-DAGGER is in the background of most cells.

## Read
1. Huge white-hot crescent slash arcs (17-19 studs) flashing in every direction through a dome about 30 studs wide and 15 tall.
2. A red ground disc (~30-36 studs) of rippling rings and cracked energy under the character.
3. Black smoke wisps and red embers rising through the arcs.
The 5-stud character is a speck in the middle: a zone aura, read as a red dome of blades.

## Layer roles
- **Primary shape (Slash Move volume, 16 + 3, unlocked)**: crescents and slivers, life 0.1-0.3 s, rates 8-38 per layer (about 410 sprites/s); Attachment crescents 17.8 -> 19 (LE -3, Br 10, ZOffset 1); layer 13 **LE -40 / Br 35**, 14 LE -10, others -1 to 1. Squash curves bend the sprites.
- **Ground (Floor 3 + light 16 + up 3, LockedToPart, flat)**: discs born at size 0, grown to 12-36 studs over 1.2-1.6 s, opaque at about 0.4 of life; ZOffsets stepped 0, 0.001 ... 0.014 to fix draw order. light/6 LE -2 and up/1-3 LE -5 / -0.5 add dark rings.
- **Rising (floor up, 14, Disc volume 36 x 41 studs)**: streaks (speed 13-44, rate 69.5), tiny stars (accel 35), shinies; dark sprites Br 0 or LE -0.5 (size 22-26, ZOffset -2.1) and dark8 spikes (squash 3, ZOffset -5).
- **Residue**: Smoke in1 (LE -5, Br 50, life 2, rate 30, unlocked).
- **Light / dark support**: no lights; darks come from LE < 0 and Br 0 sprites.

## Timing
Persistent. Slashes 0.1-0.65 s, ground 1.2-1.6 s, smoke 2 s. Startup: slashes from about 0.16 s (first cell empty), ground full about 1.0-1.2 s; shutdown: slashes gone about 0.4 s, ground about 1.3 s.

## Colour and value
#ff1f40 (risers), #ef9494 (ground), #ff4c3b-#ffa097 (slashes), #f57668 (smoke). Brightest: slash cores (white). Darkest: black smoke and dark risers. On the sky the LE -40 / -3 crescents keep a dark-red rim; on the floor the disc reads deep red.

## Techniques worth keeping
- Strongly negative LightEmission (-3 to -40) on large slash sprites: a built-in dark edge so white cores hold on the bright sky (BLEND chart).
- Stepped ZOffset (0.001 increments) across 16 stacked ground layers.
- Unlocked short-life slashes in a big invisible box for "blades everywhere" at zero animation cost.
- Br 0 / LE -0.5 tinted sprites as black smoke.

## Weak points
Arcs cross in front of the character constantly; at 25 studs the body is often hidden, and the close frame is mostly overdraw.
