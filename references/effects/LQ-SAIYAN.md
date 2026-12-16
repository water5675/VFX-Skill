# LQ-SAIYAN (Aura_Saiyan)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b26, approximate times).

## Read
First big orange-red flame sheets rolling upward from ground level; second a blown-out white-yellow flame mass beside them; third small embers. The silhouette is a flame cloud 4-6 studs wide. In the sheets the dummy itself is not clearly visible and neighbouring auras (white-blue glow, red wings) cross the frame, so some pixels cannot be assigned to a layer.

## Layer roles
- Primary shape: two feet-level flame emitters on Attachment[1]: `17006181290` (flame tongues) and `8133845150` (streak shards), 200 per s each, 0.2-0.5 s, speed 20-50, acceleration (0,475,0), drag 10, VelParallel, orientation 90, size 0 > 1.76 > 0, ZOffset 0.95. Colour #ff470a > #ffac05 > #ff5409 > #ff0000. The first uses LightEmission -5 (dark rim), the second LightEmission 1.
- Secondary motion: smoke/flame puffs `13013256540` (size 0 to 6.3, 25 per s, 0.1-0.5 s, #ffc69e > #ff965a > #ff5a28 > #ff0000) on the feet and on the torso (LightEmission -5, Brightness 60, ZOffset -2).
- Accents: head flame outline `116213970344441` (2x2, size 4.9, LightEmission 0.5, #ff561e, 0.2 s, FaceCamera upward).
- Residue and light: none (no light, no trail, nothing outlives 0.5 s).

## Timing
Authored: continuous, no delays; every layer lives 0.5 s or less. Observed: no beat in 2.2 s; on shutdown the fire shrinks over about 0.2 s and is gone by about +0.3 s. Startup (b26_wide_startup): first flame about 0.15 s, full by about 0.4-0.55 s.

## Colour and value
Palette #ff470a, #ffac05, #ff5409, #ff0000, #ffc69e, #ff965a, #ff5a28, #ff561e. Brightest: the white-yellow mass (blown out by the high Brightness values of 15-60); darkest: the red edges of the flames and the negative LightEmission rim. On the pale sky the orange reads strongly; on the grey floor the flames hold, but the white mass is a flat blob with no internal shape.

## Techniques worth keeping
1. Very high rate (200 per s) with very short lifetimes (0.2-0.5 s) and strong upward acceleration (475) gives a fast rolling flame from just two emitters.
2. Put a negative LightEmission layer (-5) beside a LightEmission 1 layer of the same colour keys so the flame has a dark rim and still glows (see the BLEND chart: negative values keep a saturated core on bright backgrounds).
3. Colour keys that run from near-white through yellow and orange to red mimic fire cooling over the particle's life.
4. A negative ZOffset (-2) puts the torso puff behind the body, so the flame sits around the figure.

## Weak points
- Only five layers, no light, no ground contact; it is a plain fire with no character.
- Brightness 15-60 on the puffs blows them out to a white-yellow lump in the sheets, losing flame detail.
- Lifetimes under 0.5 s make the edge flicker; shutdown is abrupt.
- Fire detail looks rolled and cartoonish; no sparks or smoke trail to read as heat.
- The rig is not readable in the sheets, which hides whether the aura wraps the body.
