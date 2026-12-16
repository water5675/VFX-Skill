# LQ-SUSANOOARMS (Aura_SusanooArms)

Coverage: Original playback observed (native loop, anchored rig; shutdown sheet is harness-driven). Sheets: wide steady, close steady, wide shutdown (b25, approximate times).

## Read
First the big pale-pink crescent arm shapes that sweep out from the shoulders, about 8-10 studs long and clearly wider than the dummy. Second the black smoke clumps above and around the head and shoulders. Third purple/magenta lightning and wisps across the whole body. Silhouette: a dark mass with two curved pink wings or arms. Right-hand fire and ice in the wide sheets belong to neighbouring auras, not this one.

## Layer roles
- Primary shape: 10 Beams (`5319761683`, LightEmission 1, Brightness 10, width 0 to 4, curve 3/2 on 8 of them, 4 to 1 with curve 0/-6 on two). Colour #ff19fb > #a50aff > #ff19fb. These form the arm crescents.
- Secondary motion: 19 "Fire"/"Firebody" emitters on the head, torso and every limb (`11534281007`, 15 per s each, 0.4-1.35 s, speed 0.05, drag 17, colour #000000, LightEmission 0). They make the black smoke that clings to the body.
- Accents: `9232398267` lightning (3 per s, #e520ff), shockwave2 rings on Attachment[2] (6 and 20 per s, 0.6 s, size 0 to 10, #c804c5/#721bc8), glow `8663278927` (#ff33fc, size 5), HitParticle2 and Splatter bursts.
- Residue: blue wisp `13686383219` on both lower arms (#1500b3, LightEmission -0.5, 20 per s, rises with acceleration 15).
- Light: one PointLight, range 8, #ff01ff.

## Timing
Authored: no delays or durations; everything runs continuously. Observed: the 2.2 s steady sheets show constant motion without a visible beat. Shutdown (harness): pink glow gone by about +0.57 s, black smoke by about +1 s. Inferred: fade time equals particle lifetime (0.4-2 s). The loop period cannot be read from 2.2 s of film.

## Colour and value
Palette #ff19fb, #a50aff, #d427ff, #f94cff, #c804c5, #1500b3, #000000. Brightest: the beams (near white-pink in the close sheet), darkest: the black Firebody smoke. On the pale blue sky and grey floor the black smoke and pink beams keep their contrast; the pink beams do wash toward white where several overlap (LightEmission 1, Brightness 10).

## Techniques worth keeping
1. Pair additive colour with a black normal-blend smoke layer (Firebody, LightEmission 0, #000000): the dark clumps hold the shape against a bright sky.
2. Put one low-rate smoke emitter on every limb part instead of one on the root, so the aura follows the pose.
3. Use Beams with width 0 > 4 and strong curve values as pseudo-geometry for sweeping arms or wings.
4. Run a thin lightning flipbook (`9232398267`) with a small size on top of the smoke for detail.
5. Vary the ring emitters (6 and 20 per s) with the same 0.6 s lifetime so the rings never line up.

## Weak points
- It is heavy for the look: 19 near-identical smoke emitters (about 190 live particles) that all share one texture.
- Several layers read as nothing: `14687560696` and `13916934000` look empty on the wall.
- The pink arms read as flat, soft shapes with little internal detail in the close sheet, and they bloom to white where they overlap.
- Beams do not fade; they vanish at once on shutdown.
- No grounding on the floor: no ground ring is visible.
