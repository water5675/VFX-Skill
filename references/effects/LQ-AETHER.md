# LQ-AETHER (Aura Aether)

## Read
First: a big pale-violet fan of curved streaks on one side of the character and a glowing white sci-fi square frame, about 5 studs across, flickering around the torso. Second: yellow four-point sparkles popping at random spots. Third: faint violet rings and wisps at the feet and a violet point light. Silhouette is a hologram HUD, not a flame. Beams are 6.6 to 8.7 studs wide, so the fan is bigger than the character. (The wide sheets also show neighbouring auras; I separated the Aether using the shutdown sheet.)

## Layer roles
- Primary shape: ten beams (110811012355416, #8731ff, LightEmission 1, Brightness 25, widths 6.64 / 7.2 / 8.71, Stretch mode, texture lengths 1 and 0.1 in pairs) form the violet fan. Emitter 17837655315 (HUD frame, Brightness 5, lifetime 0.1-0.5, size 5, 15/s) is the white frame.
- Secondary: 12364122981 corner brackets (size 5.5, lifetime 0.3, 15/s, transparency 0 to 1). Three flipbook rings/wisps at the feet (size 5.5 growing to 8.6, lifetime 0.7-1, 3/s, colour #5479ff to #840aff).
- Accents: two Specs23 emitters (sparkle 9997556038 at Brightness 25 and plain square 121618485324424), 50/s each, speed 8-50, acceleration up, lifetime 0.2-1. A 4x4 sparkle sheet (13448020277, #ffe562, 25/s, lifetime 0.1-0.3, speed up to 250) and four gold camera-facing beams (1803393098, 0.6 wide, Brightness 4).
- Residue: none; everything lives under 1 s.
- Light: PointLight, #9e3cff, brightness 2, range 8.

## Timing
Authored: no EmitDuration on any emitter; EmitDelay 2.15 s on the two Specs23 layers only. Observed (native, 2.2 s): frame and brackets flicker, the fan is constant, sparkles pop at random. Inferred: no loop period.

## Colour and value
Palette: #8731ff, #5479ff, #840aff, #ffe562, #ffca60, #ffcf6e, white core. Brightest spots are the frame and sparkles, darkest is the violet fan edge. On the grey floor and pale sky the white frame reads strongly and violet stays visible; yellow sparkles wash toward cream on the sky.

## Techniques worth keeping
- HUD frame and corner-bracket textures as large camera-facing sprites with 0.1-0.5 s lifetimes make a hologram flicker.
- Beam pairs on the same attachments, one with long texture length and one with 0.1, give a fan with fine streak detail.
- Gold camera-facing thin beams with texture speed 3-9 add moving glints.
- Colour keys running blue #5479ff to violet #840aff on the foot rings.
- Sparkle sheet at speed up to 250 with drag 50 gives a sharp burst that stops quickly.

## Weak points
Compared with a top-tier aura this one has only 11 emitters and relies on 10 near-identical beams; the pale beam fan overexposes to near white at the centre. The Specs23 layers are low-information (a plain white square and a dot). The frame is hard-edged and reads flat and pasted-on. The effect has no ground contact or residue, so it does not sit in the world. The yellow plus sparkles feel unrelated to the violet palette. No clipping against the floor seen.
