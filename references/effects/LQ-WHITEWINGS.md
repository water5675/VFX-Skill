# LQ-WHITEWINGS (Aura White Wings)

## Read
First: a pair of large white feathered wings on the character's back (rig meshes, about 5 studs across per side). Second: white hearts of mixed sizes floating up around the torso. Third: loose feathers and soft white puffs drifting off. Silhouette is a standard angel pose with a cloud of hearts above the head; a wide frame shows the wings small, so the effect is only readable in the close view.

## Layer roles
- Primary shape: the wing MeshParts themselves (not particles). The only wing-attached layers are two emitters on the Wing Left and Wing right attachments (texture 93868004453342, size 3, 3/s, lifetime 2, VelPerpendicular, locked to the part, colour white-black-white) plus a 1-brightness PointLight on each wing (the left one #ff0000, the right one white).
- Secondary motion: HumanoidRootPart heart flipbook 12758468376 (4x4, Loop, size curve 0 to 1.6 to 0 to 2.1, 5/s, lifetime 2, LightEmission 1, Brightness 4) and a second OneShot heart emitter (size 1, 8/s). Both use speed 25, acceleration (0,10,0), drag 10, spread 360, so they burst out and slow to a float.
- Accents: feather 115361100558524 (Faether, LightEmission 0, Brightness 10, size 0.5 to 0.7, 10/s, lifetime 1.75, rotation speed up to 360, squash curve that pops at 0.87 to 0.93).
- Residue and dark support: none; the colour keys run white to black at the end, so the fading is by darkening.
- Light: the two wing lights only, range 3.

## Timing
Authored: nothing timed; steady emitters only. Observed in 2.2 s: hearts are sparse at +0.5 s and dense by +1.5 s (field filling). Inferred: lifetime 2 s means about two seconds to full density.

## Colour and value
Palette: #ffffff, #f9f9f9, #000000 (fade key), light-red #ff0000 on the left wing light. Brightest values are the hearts (additive, Brightness 4) and the feather at Brightness 10. On the pale sky the white hearts and the white wings lose contrast; they read best against the dark floor and the shadow. No saturated colour anywhere, so it never clashes.

## Techniques worth keeping
- Using a flipbook of hearts from solid to outline gives built-in size and softness variation with one texture.
- Speed 25 with drag 10 and upward acceleration makes a quick burst that settles into a gentle float.
- A squash curve that jumps near the end of life (feather layer) gives a flip as the feather fades.
- Colour keys ending at black in additive layers as a fade without a transparency curve.
- Per-side coloured point lights on the wings (white and red) tint the character cheaply.

## Weak points
This is thin: five emitters, with the wings carried by rig meshes. In wide shots the wings are too small to read. White hearts disappear on the bright sky and sometimes clump into a white blob over the head. Feather has no trail or ground interaction. The mismatch between a red left wing light and a white right one is odd. No floor clipping seen. Compared to a top-tier aura it has no secondary glow shape, no ground ring and no colour range.
