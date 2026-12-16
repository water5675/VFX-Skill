# LQ-FLAMECROWN (Aura Flame Crown)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First two or three tall orange-yellow flame arcs with a hot white core line, standing about 8 to 12 studs tall in the close sheet. Second, a swept orange ribbon crossing sideways to the right. Third, small orange sparks below. The shape reads as concentric rings seen on edge, a crown in the sense of a halo stack, not as fire on a head. The rig is not visible, and a purple smoke aura from a neighbour overlaps the top.

## Layer roles
- Primary shape: ring emitters on four HumanoidRootPart attachments (Attachment9 and 12 at +6.44 studs, Attachment10 at +8.41): "Circle12" (tex 16877946118, size 6.8-7.7, Brightness 25), "Fire40" (8x8, size 4.8-7.5, rate 3), "High Quality LE Ripple" (4x4, LightEmission 1, size 9.6-15, rate 3), "Dull Triangular Circle" (size 4.35), "rune_11" and "Rune_Heal_In003" (size 8.5). All colour #FF3714, locked to part, rate 3, lifetime 1 s, speed 0.03-0.3.
- Secondary motion: 14 beams: 12 ribbon beams (tex 113083314207224 smoke wisp and 125283151882051, width 1 to 3, #FF7E22, Brightness 5, curve -2/-7, Stretch) and 2 wide ring beams (Beam13 and Beam14, tex 137185023437881, width 12, curve +-2.4, 40 segments, Static, speed +-3, Brightness 20, #FF5820).
- Accents: three "1" soft dot flashes (tex 12159555294, size peak 11-20 at 0.09 of life, rotation speed +-1000, lifetime 0.2-0.4 s, rate 5) pulse as a flicker.
- Light: one blue PointLight (brightness 1, range 8). No dark or smoke layer.

## Timing
Authored: continuous rings, lifetime 1 s, 3 per second per emitter, flashes every 0.2 s. Observed: steady for 2.2 s with a faint flicker; shutdown (harness-driven) clears arcs by about 0.9 s. Inferred: the continuous motion comes from the two counter-scrolling wide beams.

## Colour and value
Palette #FF3714, #FF5820, #FF7E22 (red-orange to orange), with white-yellow cores from Brightness 20-25. Brightest at the arc cores; darkest value is the sky behind, as no dark layer exists. The orange on pale blue sky has strong hue contrast, so it holds; against the grey floor it also holds.

## Techniques worth keeping
- Two same-width beams with curve +2.4 and -2.4 and opposite scroll speeds (+3, -3) build a rotating ring without particles (Beam13/14).
- Brightness 20-25 on thin ring textures keeps a thin line reading hot white at the centre.
- A random-flip rotation speed of +-1000 on a short-lived soft dot makes a fast flare flicker.
- Stacking different ring textures (clean ring, swirl flipbook, ripple, rune) at nested sizes gives depth with only 3 per second.

## Weak points
- Lowerish: all 18 emitters share one colour #FF3714 with no darker tone, so the overlap saturates to flat orange (close sheet).
- Rings are stacked so closely that they read as one repeated orange arc rather than a crown shape.
- No smoke or ember residue; the effect vanishes at the end of its lifetime.
- The "crown" is hard to read as such in the sheets because the rig is not visible.
