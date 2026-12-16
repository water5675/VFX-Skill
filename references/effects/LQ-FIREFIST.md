# LQ-FIREFIST (Aura Fire Fist)

Coverage: Original playback observed (steady wide/close, shutdown wide). Framing caveat: in all three sheets a neighbouring purple aura and a large orange effect dominate; only small parts of Fire Fist itself are visible.

## Read
What can be seen of Fire Fist: small orange-white sparks and thin red streaks at a grey block, black smoke trails rising from it, and dark specks drifting off. At about 2 to 3 studs in size these are hard to read at the wide distance. The expected silhouette (fire at both fists, flame skin on the torso) cannot be confirmed from the sheets.

## Layer roles (authored)
- Primary shape: per-hand fire stacks on LeftHand/Attachment and RightHand/Attachment, six emitters each: three copies of tex 13013256540 and 15333825012 (4x4 smoke flipbooks) with LightEmission -1, -3, -5, Brightness 60, size 0.7 to 2.1, lifetime 0.1-0.5 s, acceleration (0,18.6,0), colour ramp #FFC69E to #FF965A to #FF5A28 to #FF0000. Plus a black copy (#000000, Brightness 5, lifetime to 0.8 s) behind them.
- Secondary motion: "FLAME SHARDS 22" (tex 16879789169 soft dot, #FF743D, LightEmission 1, size 2.5 to 7.3, rate 5, volume spawn inward, ZOffset 2) on each hand and the chest; sparks (tex 12110213243, LightEmission 0, Brightness 25, rate 15, speed up to 9.4, acceleration (0,37.7,0)).
- Accents: Head and UpperTorso "6" (tex 93312079157280, 260 spread, drag 55, lifetime 0.1-0.15 s, LightEmission -1, size peak 1.2-1.44) in red #FF2222 and black copy, 15-25 per second: tiny tooth flickers. A 64-frame 8x8 flipbook (tex 117243679200566, 25 fps) and a black loop emitter (tex 17006081258, speed 13-53, acceleration (0,53,0)).
- Residue: UpperTorso black smoke (tex 13013256540, #000000, 0.5-1 s, acceleration (0,8.25,0)).
- Rings: three Circle layers at the chest (tex 14687560696, 115257157082446; size growth to 2.5-5, speed near 0, LightEmission 0 to -2).
- No lights, no beams.

## Timing
Authored: lifetimes 0.1-1 s (rings 0.5-3 s). Observed: orange sparks present throughout 2.2 s; shutdown (harness-driven) clears them by about 0.7-0.9 s (faint trace at 0.67 s, none at 0.9 s). Inferred: flicker below the frame step.

## Colour and value
Palette red-orange gradient #FFC69E, #FF965A, #FF5A28, #FF0000, plus #FF2222 and #FF743D; black #000000 as the dark layer. Brightest at the hand cores (Brightness 60); darkest at the black smoke copies. With negative LightEmission on the hand stack the fire should hold on the bright sky, though in these sheets the visible pieces are too small to judge.

## Techniques worth keeping
- Triple fire stack with LightEmission -1, -3, -5 at Brightness 60: stronger negative values give darker rims on the same sprite.
- A black copy of each fire emitter with a longer lifetime (0.8 s) adds smoke trails behind the flame.
- Short 0.1-0.15 s tooth sprites with drag 55 as a red/black pair make a flicker edge.
- Spawning "FLAME SHARDS" on a volume shape (inward) gives glow that gathers to the fist.

## Weak points
- The sheets are mostly not usable for Fire Fist: the camera framing shows a neighbouring aura, so the fist fire and torso layers are barely visible (wide and close sheets). The effect is judged lowerish on the layer table alone: only 23 emitters, no light, no beams, and 3 textures that look empty on the wall.
- Lifetimes 0.1-0.5 s are very short, so flames cannot trail or lift.
- Fire reads as small sparks against a bright sky, not as a fist-sized flame.
