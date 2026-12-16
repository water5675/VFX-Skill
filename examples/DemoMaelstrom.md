# DemoMaelstrom: a water whirlpool (wv2c, 2026-12-09)

A water whirlpool lying on the ground: a ring of turning water around a dark hole. It opens out of the hole, turns
while it is held, then drains into the hole and spits a small spray. It is the package's worked example of the
particle Detail / Warp / AlphaErosion beta (`craft/particle-beta.md`). The craft, distilled: `craft/recipes/whirlpool.md`.

**Status:** approved by the client from its first preview film ("Looks great"). Not scored on the rubric. It renders
as water only with the Studio beta on (section 5).

**Module:** `examples/DemoMaelstrom.luau` (`M.VERSION = "wv2c"`). **Film:** a 9.4 s plain SDR 1080p preview on a dark
floor; contact sheet `evidence/demos/MAELSTROM/wv2c_film_sheet.jpg` (1.5 frames a second, left to right).

## 1. Brief and the wrong first turn

- **The ask:** "create like a water vortex type of vfx. It should look like water ... with the new beta vfx update
  pretty sure you can warp it".
- **wv1a to wv1d answered a different question:** a standing water spout (helical ribbons on spinning parts) made from
  four textures drawn in code. The client stopped it, asked whether the packs' own textures would do, and sent a
  reference clip: a creator practising the beta, a FLAT whirlpool / water portal on a dark floor.
- **What that teaches:** a short brief names a thing, and the thing has a usual form in Roblox VFX clips. "Vortex"
  in a water context is the flat whirlpool. The form is decided before any layer is built, and the packs are searched
  before any texture is drawn. Both are now rules: `craft/short-brief.md`.
- **The reference, read frame by frame:** a bright, turbulent inner band; a large black hole; thin wobbling cyan and
  white strands, sparse toward the edge; dark blue haze behind; strands that change shape every frame (fast warp).

## 2. Use card

| Question | Answer | What it changes |
|---|---|---|
| The verb | something is drawn down into the floor | flat, turning one way, everything shrinks toward the hole |
| How often | held: an area or a trap that lasts seconds, then ends | a start, a loop and a drain-out end (`Stop()`) |
| Who reads it | players around it, from a third-person camera 10-15 studs away and above | readable from above at 30-60 degrees; the hole is the centre of attention |
| Gameplay shape | a disc, about 18 studs across at scale 1 | `opts.scale` scales every layer, the disc emitter and the light |
| Reactions | turn direction (`opts.spin`), size (`opts.scale`) | spin flips every RotSpeed and the disc's turn |

## 3. Layers

Every texture you see comes from the reference library or the community packs. The Detail map is the only own image.

| Layer | Texture | What it does |
|---|---|---|
| Haze | 88437270828540 soft ring | navy dark partner, LightEmission 0: the depth around the pool, and the read on a light floor |
| PoolOut, Pool | 88437270828540 soft ring | caustic Detail (`assets/beta_maps/detail_caustic.png`, cells 0.9 / 0.7) plus default Warp: the water surface |
| RingGlow, RingCaustic | 12402897209 soft ring with radial fringe | the hot inner band; RingCaustic at Brightness 4.5 with finer caustic Detail (0.45) |
| Swirl, Swirl2 | 139071870446239, 136379031693924 swirling rings | spin fast and shrink 5 to 3.2 over life: the water is drawn inward |
| Arc, Arc2, ArcOut, ArcOut2 | 14850595833, 15254061120 broken arcs | Warp 0.3 to 0.5 plus AlphaErosion: tearing water filaments; the outer two slower and dimmer |
| Hole | 6673021984 glow | black, LightEmission 0, half-width 4.2, drawn above the rings |
| Specs, Wisp | 95663805385992 water specs, 101535472799928 curled wisps (4x4 flipbooks) | on a turning Disc emitter (LockedToPart): droplets and foam that orbit |
| Gulp, GulpSpecs | 106048361727685 spindle, water specs | the spray at the end: Squash -1.5, falls under gravity |
| PointLight | none | #2fb4f0, Range 16 x scale, Brightness 2 |

All the exact numbers are in `LAYERS` in the module and in the recipe's section 2.

## 4. Versions

| Version | Asset | What changed |
|---|---|---|
| wv1a to wv1d | (spout, retired) | a standing spout from drawn ribbons. Learned: positive Squash flattens a VelocityParallel ribbon into a wafer, negative Squash stretches it along its motion; deep sheets read as smoke until made light and translucent |
| wv2a | 112935257184264 | rebuilt flat from pack textures. The caustic Detail first showed nothing (pack textures as Detail), then filled the centre cyan (glow disc base) |
| wv2b | 92710902869533 | soft-ring base plus a black Hole layer; larger caustic cells (an "electric web" at 0.3 to 0.5 became water at 0.7 to 0.9); the camera moved closer |
| wv2c | 99443448476930 | the opening (sizes ramp up from a quarter over 0.7 s) and the drain (sizes shrink to 4 % over 0.8 s, easing in, then a spray). Approved |

## 5. Lessons (measured in this build)

- **Detail reads the map's RGB only.** Pack textures that keep their pattern in alpha over white RGB show nothing as
  Detail: the water caustic net 18824145778 gave a plain glow. Use a pack texture as the base shape and an
  RGB-patterned map as Detail.
- **The caustic cell size decides water or electricity.** At DetailSize 0.3 to 0.5 the net read as an electric web;
  at 0.7 to 0.9 it read as water.
- **Warp turns thin rings and arcs into water.** The engine's default noise warp at 0.3 to 0.6, scrolling, makes them
  wobble and tear differently every frame. That is the reference's look, with no new textures.
- **Changing an emitter's Size resizes the live particles.** A still 0.5 s into the drain showed the pool at about
  three quarters of its width. The opening and the drain are just the Size sequence rescaled every frame.
- **Without the beta it is a different effect.** The same layers with `M.BETA = false` read as a glowing energy
  portal: the inner ring blows to white and the pool is a smooth blue disc
  (`evidence/demos/MAELSTROM/wv2c_beta_off.jpg` against `wv2c_beta_on_drain.jpg`). Detail darkens a sprite by the
  map's mean grey, so the Brightness values were set for a sprite that Detail dims. A live-game fallback is not
  built; the recipe's section 6 gives the starting point.

## 6. Open points

- Filmed on a dark floor, like the reference. Not checked on the light grey Baseplate, where the Haze has to carry
  the read.
- No sound.
- Not scored on the rubric.
- The live-game fallback (beta off) is not built.
