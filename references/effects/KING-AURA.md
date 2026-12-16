# KING-AURA: golden spear and wings aura (Workspace/KING)

Coverage: Original playback observed (emitters authored Enabled; sheets b14 steady wide/close, harness shutdown/startup; recorder clock, times approximate).

## Read
1. A vertical column of gold smoke and sparks running the full 12-stud spear, capped by a four-point star glint at the tip.
2. Pale gold rings expanding on the ground round the feet (~10-29 studs at end of life, mostly transparent).
3. Small warm smoke and spark flecks on the body, mostly hidden behind the large wing meshes.
From 23 studs: a tall bright line (spear) over a faint ground halo; the prop carries the aura, not the body.

## Layer roles
- **Primary shape (spear, Chastiefol[2], 4)**: Firm Smoke at **rate 155** (life 0.4-0.7, size 0 -> 2.36, Box/Bac emission along the shaft), Cut Smoke (rate 12, to 3.51), OffCentered Spec sparks (rate 25, speed 6-12, accel (0,15.3,0), drag 5), Purple Lightning flash (life 0.1). All LightEmission 0, Brightness 1-15.
- **Accents (spear tips, 4)**: Bright Gleaming Star pairs at both tips, size 1.21 -> 0, life 0.2, rate 12, rotations 25 and -70 so two glints cross; ZOffset 2 keeps them on top.
- **Body (6 parts x 6 identical layers)**: Cut Smoke (rate 12), Firm Smoke (25), Faint Flash Step and Purple Lightning (life 0.1), OffCentered Spec (ZOffset -2), Realistic flame dissolve (rate 2, accel 22, ZOffset -4, **not LockedToPart**, trails in world space). Sizes 0.8-2.8.
- **Ground (HumanoidRootPart/Attachment, 12, flat)**: rings growing 0 -> 20-29 over 1 s with transparency dipping only to **0.894** (~10 % visible); two Wavy Star Shine (rotations +-50) add sparkle.
- **Light / dark support**: none.

## Timing
Persistent, max lifetime 1.2 s, no cues. Steady flicker with continuous ripples; startup glint about 0.15 s, ground full about 1 s. Shutdown sheet does not reach the end (lag).

## Colour and value
Gold #ffc490, #ffb070, #ffb46a. Brightest: spear-tip star and spear smoke core. No dark layer; on the sky the gold goes pale cream and loses edge; on the floor the ripples read as thin cream lines.

## Techniques worth keeping
- Put the heavy rate (155) on a long prop, not on the body: a 12-stud column reads from far away.
- Crossed glint pair (rotation 25 and -70, life 0.2) at each tip for a cheap twinkle.
- Ground rings at ~10 % opacity (transparency min 0.894) but large (to 29 studs): presence without covering the floor.
- One small identical six-layer kit copied onto every body part.

## Weak points
LightEmission 0 everywhere and no dark backing: on the sky the gold washes towards cream; body layers are lost behind the wings and invisible at 23 studs.
