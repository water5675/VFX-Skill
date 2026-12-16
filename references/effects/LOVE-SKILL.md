# LOVE-SKILL (Workspace/Love/LoveSkill)

Coverage: Reconstructed preview observed (anchored duplicate, harness-fired cues). Full study: `references/studies/love_study.md`.

## Read
First a magenta ring (about 19 studs across) swirling round the dummy's feet, a white heart about 7 studs up, lightning, black chips and full-width lens streaks (0.1-1.35 s). Second a whiteout with radial needle shafts at 1.79-1.83 s. Third a 45-60 stud spray of black-rimmed pink blobs, petals and black rocks, then dark purple smoke to about 4.2 s (sizes estimated against the 2-stud dummy).

## Layer roles
- Primary shape: ring of 17 `DebrisNN` x 12 cloud/fog/lightning/dust layers (life 0.5-0.76 s, 1.3 s windows, rates 9-67); `Images/heart` + `hearts_flipbook` (1 each, life 1.82, size to 10, Br 5).
- Secondary motion: `VFX2` lightning (rate 200, size 14.3), `Stars`/`Star` (size spike to 37.8 at mid-life), Rocks1/Rocks2 (speed 20-203, gravity -91.4).
- Hit accents (`VFX`, 1.7 s): `w` needles (30, size 76.5, life 0.15), `b` cone (size 19 -> 72.7), `Flash` (29.4 shrinking), `impat` needles (speed 273-535, life 0.01-0.17), `Impact` starburst, crescents.
- Body: `s` splash blobs LE -5 / -3 (black rims), `a` rings (size 42.6 at 0.04 s).
- Residue: `water` (100) + `New Project (4)` (50) petals, LE -5, gravity -33, life 1.1-2.6; `Rocks` (35, #565656); grey ground smoke `Png_1`, `s`, `d`.
- Dark support: `8x8-flippook-smoke` #000000 (15, size 22, life 1.5-2.5), black twins `ShockwaveB`, `Shockwave2B`, `SparksB`.

## Timing
Authored: ring/centre 0 s (1.3/2 s windows), VFX2 0.1 s, hit 1.7 s (62 bursts, 822 particles), last particle 5.54 s. Observed: first spark 0.05-0.08 s, charge 0.3-1.35 s, thinning 1.4-1.7 s, peak 1.79-1.83 s, clear 4.6 s.

## Colour and value
Charge: #df5dd3, #ff35eb -> #a620ff, white heart #ffaaff; ring keys start brown-black #31230f. Hit: white core over #c91aa5 / #ff59ef; residue #af6cad petals, #000000 smoke, rocks #262626-#565656. Brightest = whiteout; darkest = black smoke and rocks. On sky the black elements carry the tail; on the dark backdrop (r07) they vanish and the tail is a thin pink haze.

## Techniques worth keeping
1. Charge ring on 17 tangent-turned carriers with negative speed: a swirl from plain emitters (s03_ring_only_top).
2. Black twin for each bright ring/spark layer (VFX2 Shockwave/ShockwaveB, Sparks/SparksB).
3. LE -5 on splash blobs and petals for black rims that read on sky (s07 band 0.3-1.0).
4. Hit lands after the charge windows close: a 0.3-0.4 s dip, then the flash (s02b in context).
5. Lifetime banding: needles <0.2 s, body 0.5-0.9 s, residue 1-3.8 s (s07).

## Weak points
Dark smoke and rocks disappear on a dark backdrop. Grey ground smoke reads as flat grey blobs on the grey floor. From the 60-stud top view the ring merges into the centre glow. Close up (42 studs) the whiteout fills the frame.
