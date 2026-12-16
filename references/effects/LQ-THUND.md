# LQ-THUND (Aura_Thund)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b27, approximate times).

## Read
First a pale warning-triangle icon floating about 2-3 studs above the head. Second white curly wisps climbing the legs and torso. Third small sparkle crosses. Silhouette: the dummy dressed in thin white curls; overall about 3 studs wide and 8 tall. Neighbouring auras fill the rest of the wide frame.

## Layer roles
- Primary: petir `12800312727` (9 per s, 5 s, size 1, rotation 90, colour #ffbf00 > #ffffff > #ffff00, LightEmission 1, LockToPart) draws the wisps; asap `14197120140` (10 per s, 2 s, size 1, speed 5, rotation speed 3, #90bbff > #e6e6e6 > #9eb0ff, LightEmission 0.4) draws white puffs.
- Accent: blink `14590086212` (7 per s, 3.5 s, size from 0 to 3.25 with a wobble, #ff0004 > #dfff87 > #1e00ff, LightEmission 0.5), a glint star.
- Icon: danger `17426863133` (1 per s, 3 s, size about 1.4-2, #ff0004 > #ffffff, speed 10 straight up) is the triangle above the head.
- Residue: tengkorak `12800350244` (0.3 per s, 7 s, size 0.4 to 1.5): not visible in the sheets.
- All five carry LightInfluence 1 and Brightness 1, so none of them is pushed bright; no light object, no beams.

## Timing
Authored: continuous, lifetimes 2-7 s, rates 0.3-10 per s. Observed: constant over 2.2 s; the triangle reappears about every second. Shutdown: wisps thin out after about +0.9 s and are mostly gone by about +1.5 to +2 s. Not read: startup.

## Colour and value
Palette #ffbf00, #ffff00, #90bbff, #e6e6e6, #ff0004, #dfff87, #1e00ff, white. Everything reads pale: white curls and a pink-white triangle. Brightest: the glint stars; darkest: the grey rig itself. Against the pale blue sky and light grey floor the effect has weak contrast, and the yellow/red colour keys are barely visible because the layers turn to white in the middle of their life.

## Techniques worth keeping
1. Stack layers at fixed heights on one root with different attachments (feet, legs, chest, head, above head) so each layer owns a body zone.
2. Long lifetimes with low rates (7 s at 0.3 per s) give occasional unique details (the skull).
3. Colour keys that run saturated > white > saturated give a short colour flash only at the ends of life.
4. LockToPart on the wisps keeps them attached to the moving rig.
5. An icon flipbook sent straight up (speed 10, drag 5) works as a floating status marker.

## Weak points
- Low contrast and small: thin white curls on a pale ground, easy to lose behind neighbours.
- Brightness 1 and LightInfluence 1 on every layer make it dull; no light, no glow, no ground contact.
- The skull layer never shows; its 7 s life with 0.3 per s means the aura is mostly absent most of the time.
- The warning triangle is a flat icon that does not read as lightning (the folder name suggests thunder; the sheets show wisps and an icon).
- The colour keys (#ff0004 / #1e00ff) are lost, so the intended colour contrast is not visible.
