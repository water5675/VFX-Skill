# LQ-BLAZINGPINKHEART (Aura Blazing Pink Heart)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First outlined pink hearts of mixed sizes (about 0.5 to 1.5 studs in the close sheet) floating up in a loose column. Second, a pink wisp and spark cluster near the base. Third, tiny dots between hearts. The silhouette is a rising cluster, not a body shell. In the sheets the rig looks like small grey blocks, so the layout around limbs is not visible.

## Layer roles
- Primary shape: "AZFI20" hearts (tex 71361577926659, 4x4 flipbook, LightEmission 1, Brightness 4, colour #FF61DA, lifetime 0.3-1.3 s, size 0 to peak 0.27-1.1 at 0.585 of life then 0). On the feet-level HumanoidRootPart attachment they travel at speed 4.5-22.5 with acceleration (0,20.4,0), spread 100, drag 6, rate 15, which makes the rising cluster. On limbs and torso (rate 5-15) speed is -2 to 2, so they hover.
- Secondary motion: "smoksmok" pairs per body part (tex 14066311352 at LightEmission 0, Brightness 15, size to 2.8; tex 16867567145 at LightEmission -1, Brightness 25, size to 1.5), colour #F45CFF, lifetime 0.2-1 s, VelocityParallel with squash 0 to +0.76 or -0.24 to 0.76, speeds 1 to 7; these make the pink flame-shaped wisps.
- Accents: a second heart-layer variant on the root attachment using tex 9997556038 (soft dot, LightEmission -1, Brightness 25, squash -0.3, rotation speed +-300) as glow beads.
- Light and dark support: none (no light, no dark layer); the only depth cue is LightEmission -1 on the wisp layer.
- 61 emitters over 15 parts = 4 per part, so the budget is spread thin.

## Timing
Authored: continuous, lifetimes 0.2-1.3 s. Observed: steady sheet keeps a rising heart cluster for 2.2 s with larger hearts at about 0.8 s and about 1.2 s; shutdown (harness-driven) leaves last heart at about 0.8 s. Inferred: no authored rhythm.

## Colour and value
Palette #FF61DA, #F45CFF (pink to magenta), almost white heart cores (Brightness 4, LightEmission 1). Brightest at heart outlines and wisp cores; darkest value is the grey floor behind. The pink holds on the sky and grey floor because the heart outlines are thin and saturated, but the hearts are small.

## Techniques worth keeping
- A shape flipbook (4x4 hearts growing in size) whose size curve peaks at 0.585 of life gives a pop-then-shrink without extra curves (tex 71361577926659).
- Strong upward acceleration (0,20.4,0) plus drag 6 and a 100-degree spread makes a rising fan from one point.
- Mixing LightEmission 1 (hearts) with -1 (wisps) in one palette keeps both bright and saturated against the sky.
- Pairing a parallel-velocity wisp with a camera-facing wisp (VelParallel vs FC) creates streaked flame forms from the same colour.

## Weak points
- Lowerish: 61 emitters but only 4 textures; four near-identical layers per part, so the aura looks like one repeated recipe.
- Hearts hover at limb level and drift apart; the effect reads as floating icons, not a "blazing" aura (close sheet).
- No light, no dark layer, no ground ring, so it has little weight on the grey floor.
- Hearts are small at wide distance (wide sheet), nearly lost against the pale haze.
