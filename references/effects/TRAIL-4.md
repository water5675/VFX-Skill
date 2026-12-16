# TRAIL-4: Trail Pack / Part[3]

Coverage: Original playback observed (mover script in the place). Sheets: `b21_wide_steady`, `b21_close_steady` (recorder clock).

## Read
First: a spiky green burst with black spikes sitting on the head (close 0.52-0.78 s, 3.05 s). Second: a pale mint ribbon behind it, layered with two or three parallel bright lines. Third: soft green flame wisps scattered along the ribbon. The head burst is about 4 studs; the ribbon about half the orbit.

## Layer roles
- Primary shape: two Trails, LightEmission 0, Brightness 20, colour #25ff25, Lifetime 1, WidthScale 0:1 0.792:0.562 1:0, Stretch, TextureLength 1, FaceCamera off. One uses 18919601682 (pre-coloured strip), one 12251459424 (soft wavy smoke strands).
- Head burst (all LockedToPart): C1 16006613845 (4x4 teardrop sparks), size 4.05, rate 42, VelParallel, Squash 0 -> -0.6, two copies: one LE 1 Br 10 at ZOffset -1, one LE 0 Br 0 at ZOffset -2 (a black copy behind = the black spikes). Fire 15634556419 4x4 16 fps: one LE 1 Br 10 (rate 15, ZOffset 3), one LE 0 Br 0 black copy (ZOffset 0). Layer "7" 12738486019 (thin wispy ring), LE 1 Br 10, size 0.25 -> 2.6, rotation speed -300..-100: a spinning ring around the head.
- Wake: Fire LE 1 LI 1 Br 10 unlocked, rate 46, ZOffset 2, squash -0.3; colorme 11755027734 (glow dot) Br 25, rate 88, speed 3.6-10.7, size peaks 0.28, VelParallel: fast green flecks.

## Timing
Authored: all Enabled; mover 45 studs/s; particles 1.25 s; trail 1 s. Observed: continuous, with flipbook flicker at the head; no pulse.

## Colour and value
One hue #10ff18 / #25ff25. Brightness 20 on the trail clips red and blue (0.145) to white, so the ribbon is pale mint rather than green; Brightness 10 emitters keep more green. The darkest values are the black Br 0 twins on the head, which give the burst a hard dark outline that holds on the bright sky and the grey floor.

## Techniques worth keeping
- Black twin: duplicate a head flipbook with LightEmission 0, Brightness 0 and a lower ZOffset; it prints a dark silhouette behind the glow.
- Lock the head layers to the part and leave the wake layers unlocked: the head stays compact while the wake is left behind.
- A spinning thin ring (rotation speed -300..-100) around the head adds motion without extra particles.
- Mix a pre-coloured strip with a soft smoke strand texture on two trails for a ribbon with both hard and soft edges.

## Weak points
The ribbon is washed to near white-mint; at wide distance it competes with TRAIL-1/TRAIL-6 for "white". 339 particles alive for one trail.
