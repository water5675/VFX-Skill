# ICESHOT-1: Workspace/Model/ShotEf

Coverage: Reconstructed preview observed (anchored duplicate, harness bursts at EmitDelay 0; Sigil Enabled). Sheets: `r09_wide`, `r09_close`, `r09_close_slow` (+ peaks), `b09_close`.

## Read
First: a white spiky flash at muzzle and impact at once (+0.006 s). Second: an ice-blue orb 25-35 studs across with dark-navy swirl outlines (fullest 0.09-0.11 s), joined to the muzzle by a white frost streak about 70 studs long. Third: the orb cracks into dark-blue shards and glints (0.2-0.4 s), then faint mist. A 10-stud rune sigil stays at the muzzle.

## Layer roles
- Primary (Ice3/1, #719cff / #3271ff): rings growing to 16-27 studs in 0.28-0.5 s (Images/1234 spiky frost ring, OTHERBOOM, IMPACT OF BOOM spinning 176-529 deg/s); lit swirl shells ParticleEmitter3/4, particle5/9 (LE 0, LI 1, Br 3, 12.7 -> 38 studs, transparency 0.8 -> 1).
- Flash: ParticleEmitter1 (starburst, LE -1, Br 50, 0.083 s, Z 10); Images/3333 (crystal stars, 0.128 s); muzzle HIT EFFECTS 2 (Br 25, 70 -> 0 studs in 0.06-0.12 s).
- Secondary motion: part `.` Back-face stream, VelParallel, speed 8.6-257: Images/18 needle streaks, trace_05, IMG_9350 puffs (10 -> 25 studs), 100 spark dots (Br 35).
- Accents: 75 impact sparks (Br 15, speed 93-125, drag 8.7); SparksLinger x2 (Br 35, spin to 343 deg/s); Starts 4-point glints with a flickering size curve.
- Dark support: LE -1 layers particle13, particle2, particle3 (and particle4 at -0.5) give the navy rims seen on the sky.
- Residue: Ice3/Smoke, 11 layers, #b0d1ff, LE 0, Br 0.1-1.29; smh lives 1.79-3.35 s.

## Timing
Authored: one cue, delay 0 for all 64. Observed: flash 0.006 s, orb peak 0.1 s, shards 0.2-0.4 s, sparkles to 1.3 s, mist to about 2 s. Inferred: muzzle and impact are simultaneous, so it reads as a hit-scan shot.

## Colour and value
Palette #719cff, #3271ff (impact), #b0d1ff (mist), #252f59-#425776 (stream), #111111-#1f2730 on additive muzzle rings (faint). Brightest: flash cores (Br 25-50). Darkest: navy rims from LE -1 and lit shells. On the sky the core washes to white and the cold read comes from the dark-blue rims; on the dark backdrop (ICE-BARRAGE r15) it reads saturated blue.

## Techniques worth keeping
- Pair a white additive flash with an LE -1 starburst of the same moment: white core, dark rim, holds on sky.
- Lit (LE 0, LI 1) ring shells at transparency 0.8 add form without blowing out.
- Three spark textures share one colour and count (25 each) for variety at no design cost.
- Long, faint pale-blue mist (life to 3.35 s) under a 0.1 s flash gives the cold aftermath.

## Weak points
On the sky the orb core clips to flat white for about 0.1 s; the 3.35 s mist is too faint to read; the sigil pops in after cloning (preview artefact, inferred).
