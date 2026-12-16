# FIREBALL (Workspace/Fireball)

Coverage: Reconstructed preview observed (anchored duplicate: still in r12/r12x, moved in s11-s13).

## Read
First: a pale yellow ball with an orange zig-zag band like a jaw of flame teeth. Second: orange spikes and toon flame licks around the rim. Third: a soft orange glow, a faint rainbow ring under the ball and, when moving, a short wispy tail. On screen (inferred) the pale body is about 25 studs, flames 38-40, spike tips 50-60 studs across (part 22.8).

## Layer roles
- **Primary shape (LockedToPart):** 3D Circle (teeth-band flipbook 8x8, size 16, #a13300), Filled circle (disc, 12, #ff5429, ZOffset -1), Fire32 #2 (flame blob, 20±5) and Fire38 (burst ring, 23.6±5.9), both LE 0.2.
- **Glow / accent:** Flare170New (rainbow ring, 30 to 35, transparency 0.8 to 1, locked) and Spec19 (soft glow, 79 to 92, transparency 0.8 to 1, not locked).
- **Secondary motion (not locked):** Fire32 #1 (flame, grows 5 to 20, fades 0 to 1), Wind39 (swooshes, grow 0 to 35, rotation speed 360), Upwards impact 3 (burst flipbook, rate 40, life 0.3-0.4, squash 1.2 to 3, ZOffset -2: the spikes).
- **Residue:** Trail "BeamSmoke beam 3" (wispy strands, life 0.5, width 1 to 0, transparency 0 to 1 by 0.7), attachments ±18.8 studs on X.
- Every layer uses Brightness 5 and LightEmission 0-0.2.

## Timing
Authored: persistent, lifetimes 0.3-1 s, trail 0.5 s. Observed (screen clock, two takes): startup shows a pale flame blob at 0.15 s, a plain disc with spikes at 0.3 s, the teeth band at 0.42 s, full read by 0.55 s. Shutdown: teeth band fades 0.25-0.36 s, a bare pale disc alone at 0.4 s, gone by 0.5 s, stray specks until about 0.75 s. Steady: no pulse. Moving: the visible tail dies within 0.15-0.2 s of the stop.

## Colour and value
Emitters #ff7834, #ff843d, #ff5429, #ff5100, #ff5918, #a13300, white flare; trail #ff9a41. Brightest: pale yellow body; darkest: the teeth band. Low LightEmission keeps the orange saturated on the sky. The rainbow ring is a cool fringe under the ball.

## Techniques worth keeping
1. Locked "body" layers plus unlocked "spill" layers: moving the carrier makes its own tail (s12_moving_-Z_chase).
2. A two-attachment Trail wider than the body, tapering to 0, adds smoke wisps on Y and Z travel.
3. A toon flipbook band (3D Circle) gives the ball a readable face from every view.
4. A huge faint glow (Spec19, 80-90 studs, transparency 0.8 or more) gives bloom without blowing out.
5. A layered exit: band, then bare disc, then specks, about 0.5 s; no pop.

## Weak points
Standing at its authored height the lower flames are cut flat by the floor (r12 wide 0.61-0.74 s, r12x side 0.56-0.79 s). The tail is short: under half a ball width at 40-60 studs/s, and thin, beaded at 160. From ahead or behind there is no tail cue. On -Y the ball sinks into the floor and is cut flat; +Y starts as a cut dome. The rainbow ring reads off-palette. X travel was not tested; with this trail it would give no ribbon (inference).
