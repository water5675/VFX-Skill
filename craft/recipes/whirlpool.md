# Recipe: whirlpool (DemoMaelstrom, a water vortex on the floor, wv2c)

> **How to use this recipe.** Read `craft/README.md` and `craft/particle-beta.md` first. Then start the new effect's
> layer table from the numbers and textures below and change three things for the new use: **re-colour** (move the
> whole value ladder together, keep its spacing), **re-scale** (through `opts.scale`, never by hand per layer) and
> **re-compose** (motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped.

**Status:** approved by the client from its first preview film. Not scored on the rubric. It looks like water only
with the particle beta on (section 6).

**Asks that start here:** "water vortex", "whirlpool", "maelstrom", "realistic water vortex", "water portal on the
floor", "drain", "sinkhole of water", "tidal trap". A standing column ("water spout", "tornado of water") is a
different form: section 7.

Source of truth: `examples/DemoMaelstrom.luau` (`M.VERSION = "wv2c"`, all numbers in `LAYERS`). Record:
`examples/DemoMaelstrom.md`. Film sheet: `evidence/demos/MAELSTROM/wv2c_film_sheet.jpg`.

---------------------------------------------------------------------------------------------------------------------

## 1. What it is and why it reads as water

A flat disc of turning water around a black hole, about 18 studs across at scale 1. Everything lies on the floor,
everything turns the same way, and everything shrinks toward the hole. It reads as water, not energy, for five
reasons:

1. **A material inside the shape.** The pool is a soft ring with a caustic net painted inside it by Detail, and the
   net turns and wobbles (DetailRotSpeed, DetailWarpStrength). Light-on-water is the one pattern everyone knows.
2. **Edges that are never the same twice.** Warp (the engine's default noise, scrolling) makes every ring and arc
   wobble and tear each frame. Water has no clean outline; a drawn circle does.
3. **Depth.** A black hole in the middle and a navy haze outside: the bright water sits between two darks. Without
   them it is a glowing disc.
4. **Pull.** The swirl rings and arcs shrink over their life (5 -> 3.2, 6.5 -> 4.2) while they spin at 150-300
   degrees a second, so the water is visibly drawn round and down. Speed rises toward the centre: outer arcs 90-140,
   inner band 150-200, swirls 220-300, like a real vortex.
5. **Small scale.** Water specs and curled foam wisps ride a turning disc emitter, so droplets orbit with the water.

## 2. Layer stack, exact

All flat: `Orientation = VelocityPerpendicular`, `EmissionDirection = Top`, `Speed = 0.001`, `LockedToPart = true`,
`Rotation = 0-360`, `LightInfluence = 0`. Two anchored, invisible carrier parts 0.25 studs above the floor: `Core`
(0.2 cube, every layer but two) and `Disc` (12 x 0.2 x 12 x scale, turned 120 degrees a second, for Specs and Wisp
with `Shape = Disc`, `ShapeStyle = Volume`). Size is half-width (`SKILL.md` section 11).

Palette: navy #0a2466, azure #1a8fd0 / #1a7fe0, teal-cyan #2fd8f0 / #35e2ec, ice #74ecff / #a8f4ff, white-hot
#d8fcff / #f2feff, hole #01040c.

| Layer | Start (s) | Texture | Rate | Life | Size (half-width) | Colour | LE / Br | RotSpeed | ZOffset | Beta |
|---|---|---|---|---|---|---|---|---|---|---|
| Haze | 0 | 88437270828540 soft ring | 1.2 | 3 | 10 | #0a2466 | 0 / 1 | 20 | 0 | none |
| PoolOut | 0.05 | 88437270828540 | 1.5 | 2.4 | 9 | #1a8fd0 | 1 / 1.2 | 35-45 | 0.03 | Detail caustic, DSize 0.9, DRot 25; Warp WSize 0.7, scroll (0.2, 0.15), Base 0.3, DWarp 0.6 |
| Pool | 0.05 | 88437270828540 | 2 | 2 | 7 | #2fd8f0 | 1 / 3 | 55-70 | 0.05 | Detail DSize 0.7, DRot 40; Warp WSize 0.7, scroll (0.3, 0.2), Base 0.4, DWarp 0.6 |
| RingGlow | 0.12 | 12402897209 soft ring, radial fringe | 3 | 0.9-1.2 | 4.2 -> 3.4 | #a8f4ff -> #1a8fe0 | 1 / 1.2 | 150-200 | 0.12 | Warp WSize 0.8, scroll (0.5, 0.5), Base 0.4 |
| RingCaustic | 0.12 | 12402897209 | 4 | 0.9-1.2 | 4.2 -> 3.3 | #f2feff -> #74ecff -> #2aa8f0 | 1 / 4.5 | 150-200 | 0.15 | Detail DSize 0.45, DRot 60; Warp WSize 0.8, scroll (0.5, 0.5), Base 0.4, DWarp 0.5 |
| Swirl, Swirl2 | 0.2 | 139071870446239, 136379031693924 swirling rings | 4 each | 0.8-1.2 | 5 -> 3.2 | arc ladder | 1 / 2 | 220-300 | 0.2 | arc beta, Base 0.5 |
| Arc, Arc2 | 0.28 | 14850595833, 15254061120 broken arcs | 3 each | 0.8-1.2 | 6.5 -> 4.2 | arc ladder | 1 / 1.8 | 150-250 | 0.1 | arc beta, Base 0.5 |
| ArcOut | 0.36 | 15254061120 | 3 | 0.8-1.2 | 8.5 -> 6 | arc ladder | 1 / 1 | 90-140 | 0.08 | arc beta, Base 0.3 |
| ArcOut2 | 0.36 | 14850595833 | 2 | 0.8-1.2 | 9 -> 6.5 | arc ladder | 1 / 0.8 | 90-140 | 0.08 | arc beta, Base 0.3 |
| Hole | 0 | 6673021984 glow | 1.5 | 2 | 4.2 | #01040c | 0 / 1 | 0 | 0.4 | none |
| Specs | 0.4 | 95663805385992 water specs, 4x4 OneShot at 16 fps | 6 | 0.9 | 1 -> 1.6 | #9ff4ff | 1 / 2.5 | -60 to 60 | 0 | Warp Base 0.4; Disc emitter, ShapePartial 0.55 |
| Wisp | 0.4 | 101535472799928 curled wisps, 4x4 at 14 fps | 8 | 1.1 | 1.2 -> 2 | #e8fdff -> #2fb4f0 | 1 / 2 | -40 to 40 | 0 | Warp Base 0.5, scroll (0.5, 0.5); Disc, ShapePartial 0.5 |

- **Arc ladder:** #d8fcff -> #35e2ec -> #1a7fe0. Transparency 1 -> 0.05 at 15 % -> 0.7.
- **Arc beta:** Warp on, WarpSize 1, scroll (0.6, 0.4), AlphaErosion 0 -> 0.15 at half life -> 0.75.
- **Pool transparency:** fades in over the first 30 % and out over the last 30 % (Pool 0.1, PoolOut 0.35, Haze 0.3
  in the middle), so a steady rate of 1.5-2 a second gives a surface with no pops.
- **The spray (Gulp):** spindle 106048361727685, 26 at once, Lifetime 0.5-0.85, Speed 14-24 x sqrt(scale),
  SpreadAngle 28, Acceleration (0, -45, 0), Drag 0.4, VelocityParallel, **Squash -1.5** (negative stretches along the
  motion), Size 0.16 -> 0.05, white -> #7fe8ff, Brightness 3. Plus 4 GulpSpecs (specs flipbook at 20 fps, Size
  0.8 -> 2.2).
- **Light:** PointLight #2fb4f0, Range 16 x scale, 2 studs up, Brightness 0 -> 2 over the first 0.5 s.

## 3. Timing and motion

| Phase | Time | What happens |
|---|---|---|
| Open | 0 - 0.7 s | layers switch on from the hole outward (Haze and Hole at 0, pool 0.05, inner band 0.12, swirls 0.2, arcs 0.28, outer arcs 0.36, specs and wisps 0.4). Every emitter's Size sequence is rescaled each frame by f = 0.25 + 0.75 x (1 - (1 - t/0.7)^3): the live particles grow with it, so the pool spreads out of the hole |
| Hold | as long as the use needs | steady rates; the disc carrier turns 120 degrees a second; every sprite spins the same way at its speed class |
| Drain | `Stop()` + 0.8 s | emission stops; Size scale f = max(0.04, 1 - g^3), g = time/0.8: slow, then fast, like water going down a plughole; the light fades with it |
| Spray | at 0.8 s | the emitters are cleared, the hole spits 26 droplets and 4 specs that fall back under gravity |
| Clean | at 2.7 s | RenderStepped disconnected, the folder destroyed |

Changing an emitter's `Size` changes the particles already alive (measured). Use it for any grow-in or suck-out:
no extra emitters, no pops.

## 4. Colour script

The value ladder from outside in: navy haze (darkest, LE 0) -> azure pool -> cyan pool -> white-hot inner band ->
black hole. Two darks frame one bright band: that is the read from any distance. The white is only in the inner band's
crests and the spray. To re-colour, move the whole ladder together and keep both darks (a lava whirlpool: maroon
haze, orange pool, yellow-white band, black hole; a void whirlpool: indigo haze, violet pool, lilac-white band).

## 5. Scale and context rules

- `opts.scale` multiplies every Size sequence, the Disc carrier, the light's range and the spray speed (by its square
  root). Scale 1 is about 18 studs across; keep the hole about a quarter of the width.
- **Floor.** The reference and the approved film are on a dark floor. On a light floor (the grey Baseplate) the
  additive water loses contrast and the navy Haze carries the read; not checked yet. If it fails there, raise the
  Haze to 0.15 transparency and add a second, wider LE-0 haze.
- **Camera.** Built for a third-person camera 10-15 studs away and 30-60 degrees above. From the side (under 15
  degrees) a flat effect turns into a line: add a short standing element (a ring of rising spray) if the game's
  camera is low.
- **Cost.** 16 emitters and about 55 live particles at the hold (rate x lifetime), 12 of the emitters with Detail
  or Warp (each sends twice the vertex data). Cheap for a held area effect.

## 6. Without the beta (live games today)

The Detail / Warp / AlphaErosion layers render only in Studio with the beta on (`craft/particle-beta.md` section 1).
With `M.BETA = false` the same layers read as a **glowing energy portal**: the inner ring blows to white and the
pool is a smooth blue disc (`evidence/demos/MAELSTROM/wv2c_beta_off.jpg`). Detail dims a sprite by its map's mean
grey, so the Brightness values above assume the dimming.

Fallback (untested, a starting point): when the beta is off, divide the Brightness of Pool, PoolOut and
RingCaustic by about 2.5; add one more slowly turning layer with the packs' water caustic net 18824145778 as its
base texture (its pattern is in its alpha, so it works as a base, not as Detail); and raise the arc rates by half, so the torn look comes from more
overlapping arcs instead of warp. Film both versions side by side before shipping to a live game, and tell the user
which one they are looking at.

## 7. Variations (re-compose, do not re-skin)

| Use | Change |
|---|---|
| A trap or area that pulls players in | keep the hold; add a slow inward drift of specs from outside the disc (intake, `craft/recipes/orb.md`), and a heavier spray on the drain |
| A portal on a wall | the same stack on a Core and Disc turned 90 degrees (`CFrame.Angles(math.rad(90), 0, 0)`); the hole becomes the opening; add a rim of spray falling out of its lower edge (gravity still points down) |
| A summon (something rises out of it) | hold, then a column of spindle spray and specs rising from the hole on the summon frame, then the drain |
| A standing water spout or tornado | a different form: a turning funnel wall (`craft/recipes/storm-aura.md`, funnel) dressed in this recipe's water materials (warped arcs, caustic Detail, specs), with this whirlpool as its foot. Not established |
| Other liquids (lava, poison, blood, void) | move the whole ladder; keep both darks; slow the spin for thick liquids (halve every RotSpeed), and replace the specs with a pack texture of that material |

## 8. Anti-patterns seen in this build

| Look | Cause | Fix |
|---|---|---|
| The whole thing built as a standing spout | read "vortex" as a column; the usual form in Roblox VFX clips is flat | decide the form before any layer (`craft/short-brief.md`) |
| Detail on, nothing changes | the Detail map stores its pattern in alpha (most pack textures) | an RGB-patterned Detail map (`assets/beta_maps/`) |
| The water looks like an electric web | caustic cells too small (DetailSize 0.3-0.5) | DetailSize 0.7-0.9 on a 7-9 stud pool |
| The centre fills cyan | a soft glow disc as the pool's base texture | a soft ring as the base, plus a black LE-0 Hole above it |
| Ribbons flat like wafers | positive Squash on a VelocityParallel sprite | negative Squash stretches along the motion |
| It pops in and fades out | emitters switched on and off | rescale the Size sequence: open from a quarter, drain to 4 % |

## 9. Self-review questions (answer yes / no from a real-time film)

1. Is it water at first glance, not energy? (caustic light inside, edges that never repeat, white only in crests)
2. Is the hole the darkest thing on screen, with the brightest thing right beside it?
3. Does the water visibly move inward, not only round?
4. Do three speeds show (outer arcs slow, band fast, swirls fastest)?
5. Does it open out of the hole and drain into it, with no pop at either end?
6. Is there something at the small scale (droplets, foam) in every frame?
7. On the game's real floor and camera, does it still read?
