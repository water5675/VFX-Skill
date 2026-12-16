# Particle Detail, Warp and AlphaErosion (Roblox Studio beta, measured 2026-12-09)

Roblox's Studio beta "ParticleEmitter Detail & Warp Effects" (announced on the DevForum 2026-12-04) gives every
`ParticleEmitter` and `ParticleEmitter2D` three new layers. Everything below was measured in Studio 0.749 on the
Ninefold aura and on a test wall of single sprites (`lab:demos/records/Ninefold.md`, section v6). Treat the beta's
numbers as provisional: Roblox may change them before release.

## 1. Turning it on, and what players see

- File > Beta Features > "ParticleEmitter Detail & Warp Effects", then restart Studio. Each Studio window is its own
  process; a process reads the per-user beta list only when it was launched with `-userid <id>`. A place reopened
  from a plain command line (`-task EditPlace -placeId ...`) or left open through the restart does not render the
  layers. Check: the newest `%LOCALAPPDATA%\Roblox\logs\*.log` contains "beta feature id ParticleTextureEffects".
- The properties exist on every emitter even without the beta, so code that sets them never errors; they simply
  render nothing. Published games show the emitters without the three layers until Roblox ships the feature to
  clients: **design so the beta-off look is still a finished effect** (build the layers as a pass over a complete
  effect, with a switch that turns the pass off for A/B).
- Cost: each emitter using the features sends twice the vertex data; Warp costs more than Detail; warp maps are kept
  uncompressed (keep them 128-256 px). Eroded fragments still cost their whole quad.

## 2. The properties

| Layer | Properties | Types |
|---|---|---|
| Detail | `DetailEnabled`, `DetailContent`, `DetailSize`, `DetailSquash`, `DetailScrollSpeedX/Y`, `DetailRotation`, `DetailRotSpeed` | `Content` (set with `Content.fromUri("rbxassetid://...")`; a string errors), NumberSequences over the life, NumberRanges for the rotations |
| Warp | `WarpEnabled`, `WarpContent`, `BaseWarpStrength`, `DetailWarpStrength`, `WarpSize`, `WarpSquash`, `WarpScrollSpeedX/Y`, `WarpRotation`, `WarpRotSpeed` | same |
| Erosion | `AlphaErosion` | NumberSequence |

A layer renders only with its toggle on and a non-empty content. Defaults: a cloud Detail map and a simplex Warp map.
Sequences take up to 20 keys.

## 3. What each layer does (measured)

- **Detail repaints the colour inside the base texture's alpha. It does not multiply the base colour.** `Color`
  still tints the result.
  - On an alpha-1 sprite drawn on black (a flame tongue on an opaque black square), the whole square fills with the
    detail. Use Detail only on alpha-masked sprites (glows, smoke, swirls, wisps).
  - A grey map dims an additive sprite by its mean grey: raise Brightness x1.3-1.5 to keep its weight.
  - A soft disc plus a detail map is a new material from one sprite: caustics on water, a nebula with its own stars,
    fire streaks inside a halo. Scroll it (`DetailScrollSpeedY` < 0 rises) or turn it (`DetailRotSpeed`).
  - Do not put a busy map on a crisp graphic sprite: the galaxy arms (a clean swirl) turned into a fuzzy dotted arc.
  - **Detail reads the map's RGB only.** Most reference-pack textures keep their pattern in alpha over white RGB. Used
    as Detail they show nothing: the water-caustic net 18824145778 gave a plain glow, with no net at all (the whirlpool,
    `examples/DemoMaelstrom.md`). Use a pack texture as the BASE (its alpha is the shape) and an RGB-patterned map as
    Detail: `assets/beta_maps/`.
  - The caustic cell size decides what the material reads as. `detail_caustic.png` at DetailSize 0.3-0.5 on a 7-9 stud
    pool read as an electric web; at 0.7-0.9 it read as water tendrils.
- **Warp pushes the UVs** by the map's red (U) and green (V) around 128; strength 1 = 0.1 UV.
  - `BaseWarpStrength` moves the sprite itself, `DetailWarpStrength` moves only the detail. Base 0 with detail > 0
    animates a pattern inside a still mask (the caustic net moving inside the pond disc).
  - Thin sprites tear. Flame tongues at 0.5 -> 1.9 broke into specks and a nine-tail fan lost its fire; 0.15 -> 0.55
    at `WarpSize` 1.3 kept every tongue and made the edges lick. Start at 0.2-0.5 on small or thin sprites.
  - Fine line art breaks into lightning: a crest at 0.22, WarpSize 0.5 read as electric cracks. 0.05 at WarpSize 2
    is a slow swell under water.
  - A vortex map (tangential RG, zero at the centre and rim) at 1.5-3 winds a smoke puff into a spiral: the best
    single use on smoke.
  - The engine's default noise warp at 0.3-0.6, scrolling, turns the pack's thin rings and broken arcs into wobbling
    water filaments that change every frame. Lay them flat, spin them all one way and shrink them over life, and you
    have a whirlpool with no new textures (`craft/recipes/whirlpool.md`).
  - High strength cuts the image at the quad border, and a map whose mean is not 128 drifts the image to a corner:
    centre your maps.
- **AlphaErosion thresholds the base alpha** over the life; the faint parts go first.
  - Measured 2026-12-09 (glow sprite on a black card, erosion 0 / 0.3 / 0.6): the remap is linear,
    alpha' = (alpha - t) / (1 - t), clamped at 0. Not a hard step: what is left still fades toward its edge, alpha 1
    stays 1 until t = 1, and nothing gets brighter.
  - **Time-baked sprites** (Fulgurite, `lab:demos/records/Fulgurite.md`): store an arrival TIME in the alpha
    (1 = first, near 0 = last) and the erosion curve becomes a playhead. Erosion 1 -> 0 plays the drawing in that
    order, 0 -> 1 takes it back last-first, and a dip and return in the curve is a flicker and restrike. One particle
    played a whole Lichtenberg growth (a dielectric breakdown simulation baked into the alpha, `lab:tools/fulgurite/`);
    the same sprite at lower Brightness, on a longer life, is its cooling ember. High Brightness narrows the soft band
    the remap leaves at the front.
  - Flat floor sprites (VelocityPerpendicular) need height and positive ZOffsets: 0.06 studs up with ZOffset -0.1
    sank the char layer into the floor and it vanished at some camera angles.
  - Soft glows shrink to hard discs (rarely wanted). Soft wisp flipbooks are gone by 0.4. Alpha-1 sprites do not
    change until 1.
  - swirlSmoke-type textures at 0.4-0.75 turn into crisp, curling tendrils: smoke that dissolves instead of fading.
  - A texture made for it erodes into fragments: give the shape a grainy alpha (core x (0.3 + 0.7 x grain)) and ramp
    0 -> 0.04 -> 0.5 -> 0.92; a paw print then burns away in pieces.

## 4. How to apply it to an effect

1. Build and approve the effect without the beta first.
2. Add the layers as one table keyed by emitter name and one pcall-wrapped pass after the build (Ninefold:
   `BFX` and `applyBeta`), with a module switch (`M.BETA`) for A/B. The base specs stay untouched.
3. Make your own maps: grey seamless Detail maps (nebula, caustic, fire streaks) and RG Warp maps (flow, vortex),
   generated in code. Five ship ready to use in `assets/beta_maps/` (with their asset ids), made by
   `scripts/make_beta_maps.py`: start your own from it. RG maps may report `Failure` to `PreloadAsync` and still
   render.
4. Judge against a same-frame beta-off still at every round (`M.BETA = false`), and in film: `video_capture` renders
   brighter than `screen_capture`, so compare film with film.
5. When the material only exists with the beta (water caustics, licking fire inside a halo), building with the beta
   from the first round is fine, but then the beta-off version is a second deliverable: film it, and tell the user
   what a live game shows until Roblox ships the feature. The whirlpool with the beta off reads as a glowing energy
   portal, not water (`evidence/demos/MAELSTROM/wv2c_beta_off.jpg`): Detail dims every sprite by its map's mean
   grey, so Brightness tuned with the beta on blows to white without it.

## 5. Worked example: the whirlpool (a short brief, the beta doing the material)

"Realistic water vortex" became a flat whirlpool built only from pack textures, with the beta making it water
(`craft/recipes/whirlpool.md`, module `examples/DemoMaelstrom.luau`, record `examples/DemoMaelstrom.md`):

| Beta layer | On what | Settings | What it gives |
|---|---|---|---|
| Detail (`detail_caustic.png`) | soft rings 7-9 studs (the pool), the 4-stud inner band | DetailSize 0.9 / 0.7 / 0.45, DetailRotSpeed 25-60, DetailWarpStrength 0.5-0.6 | moving caustic light inside the water |
| Warp (default noise) | every ring and broken arc | WarpSize 0.7-1, scroll 0.2-0.6, BaseWarpStrength 0.3-0.5 | edges that wobble and tear differently every frame |
| AlphaErosion | broken arcs | 0 -> 0.15 at half life -> 0.75 | arcs that break into strands as they age |

The rest is ordinary particles: everything flat (VelocityPerpendicular), one spin direction, sizes that shrink over
life (the pull), a black LE-0 hole and a navy LE-0 haze as the two darks, and the Size sequence rescaled every frame
for the opening and the drain.
