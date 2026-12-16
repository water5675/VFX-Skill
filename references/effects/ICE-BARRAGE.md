# ICE-BARRAGE: Workspace/Model (six ice shots as placed)

Coverage: Reconstructed preview observed (anchored duplicate of the whole Model, harness bursts at each EmitDelay; six Sigils Enabled). Composite key, no own layer table: it is ICESHOT-1..6 together. Sheets: `r08_wide`, `r08_side`, `r08_front` (+ wide peak), `r15_wide_bg_dark`, `r15_close_bg_dark` (+ peak), `b08_side`.

## Read
First: a ring of six rune sigils (10 studs each) floating in a hexagon, read from the side as a vertical column of discs. Second: one shot after another: a white flash at a sigil, a frost streak and an ice orb 44-77 studs downrange. Third: overlapping glints and mist hanging between the sigils and the impact zone until about 3 s.

## Layer roles
Each shot is the full ICESHOT-1 kit (64 layers; see that note). Placement makes the composition: muzzles on a rough hexagon around (-19.5, -2.2), neighbours 19.4-21.7 studs apart, all firing along +z in parallel. Upper row (y 6.7-13.3) impacts 69-77 studs out; lower row (y -11 to -17) impacts 44-49 studs out, so the orbs land at two depths instead of on one wall.

## Timing
Authored: shots at 0, 0.3, 0.6, 1.2, 1.6, 1.8 s (impact layers +0.02 s for shots 2-6). Order by muzzle x: upper row -40 -> -19 -> -1, then lower row -19 -> -38 -> 0. Observed: flashes at 0.03, 0.33, 0.83, 1.26, 1.69 s and shot-6 residue at 2.12 s on `r08_front` (coarse sampling); two impacts on screen together at 1.64 s on `r15`; only sigils after about 3.4 s.

## Colour and value
Same palette as ICESHOT-1. On the sky the sigils read pale white-blue and the orbs white with navy rims; on the dark backdrop (`r15`) the sigils turn saturated royal blue with visible runes and the orbs read #3271ff-#719cff blue. Brightest moments are each flash; the stack never washes the whole frame because only one or two shots overlap.

## Techniques worth keeping
- Build a barrage from one authored shot copied six times; vary only position and EmitDelay.
- Stagger irregularly (0.3, 0.3, 0.6, 0.4, 0.2 s) so it reads as volleys, not a metronome.
- Split ranges between rows (70+ vs about 47 studs) for depth in side views.
- Keep the muzzle sigils always on (Enabled, rate 17.2, life 1.17) as an idle "armed" state.

## Weak points
On the sky, overlapping white streams merge into one bright bar in the side view (`r08_side`, 0.1-0.4 s). Budget: 384 layers, 3408 burst particles (6 x 568), about 121 steady (6 sigils); shots 5 and 6, only 0.2 s apart, put about 1100 particles in flight together (inferred).
