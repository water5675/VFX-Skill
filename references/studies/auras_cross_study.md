# Persistent auras: cross study (R6, KING, AQUA-AURA, AQUA-PART, GALACTIC, MONARCH-FLAMES, MONARCH-DAGGER)

All seven are authored Enabled and were filmed in native playback (b13-b16 steady sheets); entry and exit come from harness-driven shutdown/startup sheets, recorder clock, so times are approximate. Per-key detail is in `references/effects/<KEY>.md`.

## What they share
- **Layer count bands.** Body skins are cheap in particles: AQUA-AURA 9 emitters (+80 beams), AQUA-PART 10, GALACTIC 30 (+160 beams, 4 trails). Particle-built auras sit at 52-56 emitters (R6 52 + 32 beams, KING 56, both MONARCH 56).
- **Budget.** Steady particles (sum of Rate x mean Lifetime): 385 (R6), 459 (KING), 500 (AQUA-PART), 580 (AQUA-AURA), 591 (each MONARCH), 870 (GALACTIC). The band is 400-900 alive at once, whatever the layer count.
- **Lifetimes.** Body layers live 1-2 s, flashes 0.1-0.2 s, ground 1-1.6 s; only R6 floor rays (3-5 s) and dark floor (3 s) go longer. None has a period: the loop is continuous overlap, not a cycle.
- **Fade shape.** Nearly every layer uses transparency 1 -> 0 at mid-life -> 1 (R6, AQUA, KING bodies) or a delayed reveal (GALACTIC AuraPart 0:1 0.588:1 0.691:0 1:1). Particles are born invisible, so entry has a 0.3-0.7 s blank and exit tails by the longest lifetime.
- **Ground layer.** Every aura has a flat ground stack under the feet: VelocityPerpendicular with speed 0.0001-0.02 on an attachment at y -2.7 to -3. Body layers are FacingCamera; the ground is the same textures laid flat (R6 uses identical sprites in both).
- **Value.** Monochrome palettes (violet, gold, blue, lilac, red/blue). The best ones add a dark: negative LightEmission or Br 0 sprites, or a black core.

## What separates the best from the weakest
GALACTIC and R6 hold best at distance: both pair bright outlines with a dark (black hole at ZOffset 1.1; LE -4 / -10 clouds behind and under the R6 halo), keep the character's centre clear and read as one shape. KING is weakest as an aura: LightEmission 0 everywhere, no dark, body layers 0.8-2.8 studs and hidden by wings; only the spear column reads. The MONARCH pair is the most spectacular but buries the 5-stud character under 17-19 stud arcs.

## Rules for authoring a persistent aura
1. **Pick the coverage method first.** Skin the body with flat beams between face attachments (AQUA-AURA BeamWater, GALACTIC Inverted Energy Beam) when the silhouette must stay the character's; use particles on a Torso halo (R6 Torso/aura) when you want a shape larger than the body.
2. **Outline textures for anything that overlaps the body.** R6 sigil rings and square frames, AQUA/GALACTIC 0.05-0.2 stud edge beams: light at the edges, the body stays visible.
3. **Every bright aura gets a dark.** R6 Torso/aura Dark LE -4 Br 20 at ZOffset -0.002; GALACTIC MiddleBlackhole #000000 LightInfluence 1; MONARCH slash 13 LE -40. KING has none and washes out (b14_wide_steady).
4. **Same texture, two orientations.** FacingCamera on the body, VelocityPerpendicular with near-zero speed on a floor attachment (R6 Floor vs Torso/aura).
5. **Budget 400-900 live particles**; push rate onto one carrier that reads from far away (KING spear Firm Smoke rate 155) and keep body layers dim (AQUA plasma Br 0.25, AQUA-PART haze Br 0.02 at rate 40).
6. **Lock body layers, unlock the ones that should trail.** LockedToPart on body and ground; unlocked KING flame dissolve and GALACTIC Orbit Smudged Star leave trails as the rig moves.
7. **Fix depth with ZOffset.** Ambient volume -2/-3 (AQUA-PART, GALACTIC AuraPart), haze -1 (AQUA plasma), focal core +1 to +1.1, forced front arc +5 (GALACTIC SpecAroundEffect), ground stack stepped 0.001 (MONARCH Floor/light).
8. **Design entry and exit from lifetimes.** Beams switch instantly (AQUA shutdown cell 1); short slashes vanish in 0.15 s; 1.2-1.6 s ground and 3-5 s rays make the tail (MONARCH and R6 shutdown sheets).
9. **Ground rings big but faint.** KING ground discs to 29 studs at transparency floor 0.894; MONARCH underglow to 31.9 at 0.94.
10. **Colour variants by remapping colour keys only.** MONARCH-DAGGER vs FLAMES differ only in colour; check hue against the sky (blue on blue loses separation).
