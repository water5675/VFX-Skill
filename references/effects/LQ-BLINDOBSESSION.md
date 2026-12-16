# LQ-BLINDOBSESSION (Aura Blind Obsession)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First the teal liquid smoke shapes with black ink ribbons curling through them (close sheet, about 1.5 to 3 studs thick lumps). Second, small floating text lines ("My Compass Is Curiosity", "Hold On Tight" legible in the sheets). Third, thin bright capsule streaks. The silhouette is a lumpy smoke mass around the torso and limbs. The rig body is not visible in the sheets, and neighbouring auras (orange flame at right, green slab at lower left) share the frame.

## Layer roles
- Primary shape: per-limb smoke. LowerTorso, both lower arms and both lower legs each carry one 8x8 flipbook (tex 16866150548, size 1.33 to 2.64, lifetime 3-6 s, speed 0.04) and one 4x4 smoke (tex 16865899680, size 1.7 to 3.4, rate 10, squash 0 to 1.35). Colour ramps #57FFDD to #06120F to black. ZOffset +1 and -1 split front and back.
- Secondary motion: UpperTorso fill (tex 13013256540, size 0 to 6.2, LightEmission -25, Brightness 50, acceleration (0,5,0)); Attachment7 two puffs growing 0 to 5.9 and 0 to 8.5, LightEmission -5.
- Accents: 8 "Circle" pill streaks (tex 136724319117686, size 0.65 to 1.4, rate 25, EmitCount 5, squash 0.3, VelocityPerpendicular, Rig shape), plus two text emitters (LightEmission 1, rate 0.5 and 1.5).
- Ground and residue: HumanoidRootPart/Attachment11 four stacked ground wisps (tex 15828867903, size 1.2 to 10.9, rotation +-90, LightEmission -1/0); anchor decal (tex 119633194454523, size 3.85, Box/Bot, LightEmission -4).
- Dark support: duplicates with colour #000000 at ZOffset -1 under the teal copies.

## Timing
Authored: Enabled throughout, lifetimes 0.2-6 s. Observed: steady 2.2 s sheet shows constant churning smoke. Shutdown (harness): smoke thins from about 0.5 s, gone by about 1.7 s. Inferred: loop rhythm comes from 3-6 s limb smoke overlapping.

## Colour and value
Teal #52FFCB, #57FFDD, #50FFD9, #62FFBE; shadows #06120F, #081914, #000000; light colour [0.22,1,0.78] (about #39FFC7). Brightest at the smoke cores and capsule streaks; darkest at the black ink copies. Negative LightEmission on the fills keeps the teal saturated against the pale sky and grey floor.

## Techniques worth keeping
- Pair each coloured smoke emitter with a black copy (ZOffset -1, same ramp) for an ink outline on bright sky.
- Squash values of opposite sign (-0.578 vs +0.168) on two mirrored flipbooks make shear and twist.
- Text-texture particles as occasional ground-level accents (tex 100641853729658 etc.) give identity.
- Per-limb emitters with long lifetimes (3-6 s) and almost no speed (0.04) make a body-hugging smoke.
- Colour sequence ending in #000000 makes the tail darken instead of fading to pale.

## Weak points
- Lowerish: smoke is large and low-contrast in the wide sheet (teal on grey blue), reading as a mass rather than a designed shape.
- Close sheet shows the teal smoke and the black ink overlapping into a muddy knot.
- Text particles are tiny and hard to read at wide distance.
- Only one PointLight (range 8); no accent flashes.
