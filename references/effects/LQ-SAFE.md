# LQ-SAFE (safe aura)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First a solid white column, about as tall as the rig (about 6 studs) and 2 to 3 studs wide, with feathery edges. Second, long white rays shooting up and out from the top left in the close sheet (the beams). Third, a little lilac tint at the fringe. The interior has no value range: everything is clipped to white in both the wide and close sheets, so the body shape cannot be read. Neighbouring auras (lime, orange, purple) stand beside it.

## Layer roles
- Primary shape: 5 emitters on each of 6 R6 parts: "Flame" (tex 8285438061, LightEmission 3, size 0.3 to 0.5, rate 35-55, lifetime 0.35 s, VelocityParallel, squash 0 to -0.56), "Boom" (tex 10741166746, size 0.63 to 0.38, rate 35-55), "Spark" (tex 4787159578, size 0.25 to 0.38, rate 35-55).
- Secondary motion: "out" (tex 7216852934, speed 3.5, spread 5, rate 15-35, lifetime 0.5 s) throws bits away from the body; "Shines" (tex 8214517543, colour #FFAAFF, rate 15-25, lifetime 0.5 s, ZOffset +1).
- Beams: 28 beams, 4 per body part (tex 7673945506 #55AAFF, 6045867277 #00AA00, 1849531275 #FF55FF, 6091474388 #FFFFFF), widths 1.5 to 3 (torso 5-6 on Torso/2[1]), Stretch mode, texture length 0.1-0.3, speeds 1-2, FaceCamera on, transparency 1/0.5/1. One 7-wide beam (tex 8285797183) 10 studs above the torso.
- Light: Torso Glow emitter (tex 1075864321, size 4.25 to 3.38, rate 4, Brightness 1) and a PointLight (3, range 5, white).
- No dark or residue layer.

## Timing
Authored: lifetimes 0.35-1 s, continuous. Observed: constant for 2.2 s; shutdown (harness-driven) collapses the mass to a small glow within about 0.35 s, gone by about 0.8 s. Inferred: no rhythm.

## Colour and value
Mostly #FFFFFF, with #FFAAFF shines and beam tints #55AAFF, #00AA00, #FF55FF. Brightest value is everywhere (clipped white): LightEmission 1-3 with LightInfluence 1 on every layer, and many overlapping beams. Darkest value is none. On pale sky it reads as a hard white cutout; on the grey floor it still clips.

## Techniques worth keeping
- Using the same five-emitter recipe on every limb gives uniform coverage with minimal authoring.
- A flame wisp with VelocityParallel and negative squash (-0.56) stretches thin flickers along the motion.
- Spark layer rotation speed +-200 with a 0.35 s lifetime makes a fast twinkle.
- A tall beam placed 10 studs above the torso (Torso/1TopSymbol) as a marker above the character (not seen clearly in sheets).

## Weak points
- Weaker than a top-tier aura: everything is white and additive; no colour contrast, no dark layer, no negative LightEmission, so the figure blows out to one flat white shape (wide and close sheets).
- 28 beams use near-identical widths and the same bottom-to-top routing; they stack into undifferentiated white streaks.
- Rays at the left edge leave the body at odd angles in the close sheet.
- Very short lifetimes (0.35-1 s) keep the shell tight, so nothing lingers after the body.
