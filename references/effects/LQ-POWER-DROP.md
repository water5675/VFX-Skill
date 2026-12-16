# LQ-POWER-DROP (Power Drop aura)

## Read
First: a big glowing yellow-white teardrop, roughly 5 studs wide and 8 or more studs tall, noticeably larger than every neighbouring aura. Second: thin pale-green arcs and wisps curling around it. Third: a faint green outer glow. Silhouette is a single blob with a pointed top. The body is invisible (all rig parts Transparency 1), so the aura is the character.

## Layer roles
- Primary shape: six "in" emitters (7451746284 swirl cloud, #3bff05, LightEmission 1, Brightness 1, size 0.9, lifetime 3, speed 0.1, spread 200 x 3, Z -1, rate 300 each), one on each body part. Their sum is 5,400 steady particles, far above anything else in the group.
- Secondary motion: Torso arcs (7387058218 thin curved line, size 4, lifetime 0.4, rate 90, VelPerpendicular, speed 2, spread 40, Brightness 2.71, colour #ffff7f to #eaff70 to #75ff18 to #55ff00).
- Accents: two "out" emitters (7451697448, not viewed, #82fe0e, Brightness 2.92, lifetime 0.1, size 1 to 6.5 to 1, speed 31, rate 33) on Head and Torso.
- Residue and dark support: none.
- Light: none.

## Timing
Authored: steady only. Observed (startup, harness): the full column already stands in the first cell (+0.02 s), no build-up is visible; shutdown (harness, 3.2 s): the column holds to about +2.4 s, thins from about +2.6 s, small by about +3.0 s. Steady: constant, with edge wisps flickering at 0.1-0.4 s. Inferred: very high rate and 3 s lifetimes mean it fills almost at once and drains slowly.

## Colour and value
Palette #3bff05, #82fe0e, #55ff00, #75ff18, #eaff70, #ffff7f. Because the 6 x 300/s additive layers overlap, the middle is blown out to pure white in every sheet and only the outer edge shows yellow-green. Brightest: the whole core; darkest: the faint green rim. On the pale sky and light floor the white core has almost no contrast, and the pale green wisps all but vanish; only the shadows of the neighbours give it any edge.

## Techniques worth keeping
- Putting an identical soft-smoke emitter on each limb with spread 200 and speed 0.1 builds a body-shaped mass of any pose.
- Very short (0.1 s) "out" layers with a size curve 1 to 6.5 to 1 give a pulse of expansion without a lifetime tail.
- Thin curved arc sprites at 90 per second with perpendicular orientation as energy ripples around a blob.
- Colour keys from yellow-white (#ffff7f) at birth to saturated green (#55ff00) at death so the heat falls off toward the rim.
- Cheap layer count (9) used through rate instead of more emitters, for a quick build.

## Weak points
Heavily overexposed: the core is a flat white blob with no inner structure, and the colour only survives at the very edge. There is no ground contact, no dark layer, no secondary colour, and the wisps are too thin to read against the white. At 5,400 estimated steady particles it is by far the most particle-heavy effect in this group for the least visual information. The core also swallows the other auras nearby. As an aura it is a loud silhouette, but not refined: lower quality than the others in the folder for shape control, though it reads well from far away.
