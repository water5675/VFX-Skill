# LQ-ANON (Aura Anon)

## Read
First: white happy and sad theatre masks, about 0.6 studs wide in the authored size, floating beside and above the figure. Second: a smoky white outline hugging the body edges, thickest at the feet. Third: tumbling playing cards, small white sparkle stars and trails of "HAHA" and "HIHI" text at the shoulder. The silhouette is a figure with a halo of icons; the outline gives a faint white rim. The effect is monochrome white.

## Layer roles
- Primary shape: the rim. Thirty emitters (two per body part, 126302640718706 4x4 loop at 30 fps, rate 50, lifetime 0.2-0.4, spread 0.5, locked to the part, Z -1): a #ffffff copy (LightEmission 1, Brightness 10, size 0.5) and a #000000 copy (LightEmission 0, size 0.7) under it as a dark edge.
- Secondary motion: Faces (84383250905137 happy and 139500264709395 sad masks, size 0.6, lifetime 1-2, speed 20 with upward acceleration 4, rotation speed +-20, 2/s each); Cards (85877768465936, 2x2 random, size 0.5, lifetime 1-3, speed 15, gravity (0,-10,0), rate 2).
- Accents: laugh sprites Haha 92034245163777 and Hihi 97624449546939 (size 0.4, lifetime 3, speed 1, Brightness 4.3, rate 2 each) and a four-point Star 7216849325 (rate 5, size 0.2 to 0.875 to 0.2, speed 25, acceleration up 10).
- Residue: none; transparency curves fade in and out, with a squash end flick on cards and stars.
- Light: one PointLight at the feet.

## Timing
Authored: steady, lifetimes 0.2-3 s. Observed (close, 2.2 s): masks wobble up and fade in ~1.5 s, cards fall, laugh text builds from about +1.1 s. Shutdown (harness): outline gone ~0.22 s, masks and stars gone ~1.0 s, cards to ~2.2 s, laugh text last (~2.7 s). Inferred: 3 s to full density.

## Colour and value
Palette #ffffff, #f9f9f9 and #000000 only. Brightest: mask cores and star; darkest: the black rim copy. On the grey floor and blue sky the white masks read very well; the white rim is thin on the pale sky.

## Techniques worth keeping
- Theme through sprite content (masks, cards, laughter text) instead of colour: the icon is the effect.
- A white-over-black twin layer on every limb gives a rim that holds on either background.
- Different motion per icon class: masks drift up with wobble, cards fall with gravity, text barely moves; the three classes never overlap in motion.
- Sprite rotation speed of +-20 and +-5 on text and faces for a gentle sway.
- Four cards in one 2x2 random flipbook so the card suit changes with no extra emitters.

## Weak points
Low density and no colour: at 2 emissions per second per icon type the aura is sparse, and at the wide camera the masks and cards are a few white dots. The 30 outline emitters repeat one faint texture (shown as thin swirls on the wall); only a pale rim is visible. There is no ground effect, no glow, no height and no strong accent colour; the pink hearts nearby overpower it. The text sprites are only readable in the close sheet. No clipping seen. Compared with a top-tier aura it has a good concept and clear icons but thin execution.
