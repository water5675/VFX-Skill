# LQ-DARKROGER (Aura Dark Roger)

Coverage: Original playback observed (steady wide/close/front, shutdown wide). The front sheet is covered by a neighbouring orange effect.

## Read
First a rig-sized purple flame mass (about 5 to 6 studs across in the close sheet) with thick black outlines, brightest as a pink-white glow in the lower chest. Second, a dark bear-head decal slightly in front of and beside the body, with a purple rim. Third, black smoke curls above and small black bat-like silhouettes falling below. A grey blocky rig is visible inside.

## Layer roles
- Primary shape: hand flame stacks on LeftHand/Attachment and RightHand/Attachment (8 emitters each): smoke puffs (tex 13013256540, 15333825012) at LightEmission -5 and -3, Brightness 60, colour #7B39FF, size to 1.8-2.3, lifetime 0.1-0.5 s, acceleration (0,16.2,0); flame body (tex 11163763158 and 13145063652, 4x4 at 24 fps, colour ramp #6431FF to #020106 to #000000, size to 3.5).
- Secondary motion: "6" (tex 16879669505, 8x8, LightEmission -4, speed 16-54, acceleration (0,82.9,0), drag 55) shoots streaks up. UpperTorso: "Chromatic Water Fog" (tex 104888060261813, #683AFF, size to 5.8, speed 12) plus black copies (#000000, ZOffset -1, size to 8.7 and 5.4).
- Accents: bear head decal on HumanoidRootPart/Attachment (tex 107967854131144, size 4.05-4.25, speed 0.008, VelocityPerpendicular, locked, rate 4): a black copy and a #6334FF copy offset 0.1 in ZOffset. Big torso rings (tex 124359042766194 8x8 size 5.8 to 10.6 and 17006172452 size 2.9 to 5.3, colour #6E4AFF).
- Light and dark support: FLAME SHARDS 22 (tex 15413764911, LightEmission -2, #7A38FF fading to #000000) and (tex 16879789169, LightEmission 1, size to 6.5); black smoke copies at hands and torso; one PointLight (violet).

## Timing
Authored: continuous; hand flame lifetime 0.1-2 s, torso 0.1-1 s, bear head 1 s. Observed: churn constant for 2.2 s; shutdown (harness-driven): flames shrink from about 0.3 s, bear head lingers until about 0.9 s, empty by about 1.1 s. Inferred: no slow rhythm.

## Colour and value
Palette #6334FF, #6937FF, #7B39FF, #7A38FF, #683AFF, #6E4AFF (blue-violet), #000000. Brightest value: the pink-white core near the chest (Brightness 60 on the layered puffs); darkest: black outlines and smoke copies. Violet and black against the pale blue sky and grey floor holds strongly; the dark rim is the key (negative LightEmission, see BLEND chart: darkened edge keeps a saturated core).

## Techniques worth keeping
- Stacking three smoke emitters at LightEmission -5, -3 and 0 (black) gives a bright core with a dark rim in one sprite family.
- A black copy plus a coloured copy of the same decal (bear head) with 0.1 ZOffset gap builds a stencil with outline.
- Flame body flipbook at 24 fps with a ramp that ends in #000000 makes burn-out without extra layers.
- High upward acceleration (82.9) with drag 55 gives streaks that stop quickly.
- Putting the decal on the root attachment, 2.8 studs in front, keeps the emblem readable from the front.

## Weak points
- Lowerish in craft: the hand layers are copy-pasted between left and right hand and reuse the same recipes as FireFist (same "FLAME SHARDS 22" names and the same smoke settings), only recoloured.
- The bear head reads as a flat cut-out; the body mass behind is busy and hides the rig's shape.
- No ground ring or residue on the floor, and the emitters stay at hand/torso so the legs are bare.
- Black bat-like specks falling below look unrelated (unresolved source).
