# Ice shots and arzies: what the kit is made of, and how the variants were made

Sources: layer tables ICESHOT-1..6, ARZIE-PURPLE, ARZIE-BLUE; sheets r08/r09/r10/r11/r15 (ice) and r02/b02 (arzies); diff scripts `lab:tools/diff_ice_arzie.py`, `lab:tools/hue_check.py`, `lab:tools/budget_ice_arzie.py`. Authored values, observations and inferences are marked.

## The ice projectile-impact kit (ICESHOT-1, 64 layers)
Authored structure: three carriers. A muzzle attachment (17 layers) at the front of a 36-stud invisible part, the part itself (6 layers emitting from its back face along the shot) and an impact part 44-77 studs downrange (30 impact layers plus 11 mist layers). Everything fires at one cue, so muzzle and impact flash together (observed at +0.006 s): a hit-scan read, not a travelling bolt.

What makes it read cold:
- Colour steps (authored): one blue family in three values. Impact #719cff / #3271ff, stream #252f59-#425776, mist #b0d1ff. There is no white in any colour key; white comes only from additive Brightness (15-50) clipping on the cores.
- Shard shapes (wall pages): spiky frost ring (17323225068), 2x2 crystal stars (16504055084), jagged starburst (127136593142768), spiky-edged ring (133650067075481), shard flames (118422915306523). Hard, angular silhouettes, never round puffs, for every fast layer.
- Mist (authored): 11 pale-blue layers at LightEmission 0 and Brightness 0.1-1.29, lifetimes up to 3.35 s. Observed: barely visible on the sky, a soft haze on the dark backdrop.
- Glints (authored): two SparksLinger layers (soft dots, Br 35, spin up to 343 deg/s, life to 1.75 s) and Starts (four-point star with an 18-key flickering size curve). Observed: twinkles that outlive the orb by about 1 s.
- Dark support (authored): five layers at LightEmission -1 / -0.5 (starburst Br 50, wisps and rings Br 3-40) and four lit shells (LightEmission 0, LightInfluence 1, transparency 0.8). Observed: navy rims and dark-blue shard fragments that keep the orb readable against the bright sky, where the additive core is flat white for about 0.1 s.

The barrage (ICE-BARRAGE) is six copies of this kit. The diff shows every emitter value identical; only part positions (a rough hexagon, 19-22 studs between muzzles, impacts at 69-77 studs for the upper row and 44-49 for the lower row) and EmitDelay (0, 0.3, 0.6, 1.2, 1.6, 1.8 s; impact layers +0.02 s on shots 2-6) differ.

## What the arzies are
Seen in the sheets: a ground-level dark-energy blast, a flat ring flash on the floor, violet (or blue) wisps with black smoke and thrown rocks, ending on a glowing text sprite that reads "ARISE" and floats above the spot until about 1.3 s. It is a burst-plus-text-callout effect, 35 layers on one attachment, all fired at once. Its structure is 17 bright layers each with a "darker one" twin (same texture, motion and size, near-black colour, Brightness 1), plus the single text layer.

## How the recolour was done (purple to blue)
A match on every column except colour and Brightness pairs all 35 emitters one to one. Changed: 28 colours rotated by exactly -30 degrees of hue at identical saturation and value (#973dff -> #3d44ff, twins #150a2b -> #0a102b); Rock6 hand-set to slate #6681ac with Brightness 7 -> 1; Brightness 7 -> 12 on the other 17 bright layers. Unchanged: textures, flipbooks, LightEmission, every curve, speed, count, lifetime, orientation and shape, the dark twins' Brightness, and the neutral colours (#ffffff, #7f7f7f, #000000, #2c2c2c). Inferred: purple is the source (its rock follows the family hue; the blue rock does not), and the Brightness raise compensates for blue's lower luminance (about 28% less), overshooting into a whiter core (observed).

## Authoring rules
1. Build ice from angular textures only on fast layers (frost ring, crystal stars, starburst in ICESHOT Ice3/1); keep round soft sprites for glints and mist.
2. Give every bright additive ice moment a negative-LightEmission partner at the same time and size (ParticleEmitter1, LE -1, Br 50 under HIT EFFECTS 2 and the white rings), so it keeps a dark rim on sky backgrounds (r09 peaks).
3. Step one hue through three values, impact light, stream mid, mist pale, and put no white in colour keys; let Brightness make the white (ICESHOT palette).
4. Let glints and mist outlive the hit by 1-3 s at low Brightness (SparksLinger, Starts, smh) so the cold lingers after a 0.1 s flash.
5. For a colour variant, rotate hue only and keep saturation and value, twins included; leave whites, greys and black alone (ARZIE-BLUE diff).
6. After a hue rotation, re-balance Brightness by luminance, not by eye on one frame: blue needed more than purple, but x1.7 clipped the core (ARZIE-BLUE r02 close peak); check props such as rocks separately (Rock6 was re-picked, not rotated).
