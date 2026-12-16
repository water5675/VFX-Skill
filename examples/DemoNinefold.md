# DemoNinefold: a nine-tailed foxfire aura (nf12b, 2026-12-09)

A top-tier aura for an RNG-style game: a fox spirit adopts the wearer. Nine foxfire fur tails fan out behind them,
a foxfire fireball burns as the main piece, the floor becomes a night pond with a foxfire shore, and the wearer burns
too. It beats every 1.75 s and surges every third beat. The craft it teaches is in `craft/recipes/aura.md` (the
top-tier section) and the "Ninefold" rows of `craft/anti-patterns.md`.

**Status:** the client: "looks good" on v11, then asked for the wearer to burn and for the film to open from the
front (v12). v12 was the last build; no answer on it. Not scored on the rubric.

**Module:** `examples/DemoNinefold.luau` (`M.VERSION = "nf12b"`, about 3,400 lines). The comments keep every round.
**Film:** a spinning 1080p60 SDR take, half speed, opening on the wearer from the front.

## 1. Brief

- **The ask (the client, 2026-12-08):** "make an aura that sols rng would use for an aura in the hundreds of millions
  in rarity. Be creative like sols rngs aura and be high quality as possible. You can study their high tier auras
  before creating yours."
- **Study first:** nine top-tier auras of that game, measured: they hold 14-63 % near-black, one saturated ramp whose
  hue shifts as it brightens, a footprint about six character heights across, a beat, an event with an inhale, a
  roll cutscene as the start-up, and they change the wearer.
- **Originality:** none of the studied auras has a fox. The icon (nine tails) is ours; the studied auras give only the
  tier's measured rules.

## 2. What plays (v12)

| Part | What it is |
|---|---|
| Tails | nine skinned fur-tail meshes (`Demos.NinefoldHero.Tail`, 12 bones each) posed along cubic curves every frame, each swaying on its own period; a ForceField shell carrying a drifting nebula map; foxfire tongues and night smoke along each tail |
| Main piece | a foxfire fireball 14.5 studs up: a white heart, a cyan rolling-fire body, a violet ragged rim, the dark night behind it |
| Floor | a night pond (a dark pool kept local), a crest of nine swirling tails (own texture), a shore of leaning foxfire, slow rings from the feet |
| Wearer | body flames from the aura recipe's volume tier, recoloured to the fireball's ladder; a small fireball in each hand; the body turns to ink while the power is on so the glowing eyes stay |
| Rhythm | a beat every 1.75 s runs through the tails; every third beat a 0.45 s inhale, then the surge: the fan snaps open, the tips flare, the fireball erupts |
| Start and stop | a reveal (the world dims, the tails whip open, the fireball forms); an outro (the tails fold in, the fireball implodes) |

Palette: white, ice, cyan, azure, blue, violet, with indigo and night as the dark partners. No second theme colour.

## 3. How to play it

Install the runtime (`GETTING_STARTED.md` section 3). `VFXInstall.content()` also loads the fur tail into
`Demos.NinefoldHero`. In Play, from a LocalScript or the client command bar:

```lua
local VS = game.ReplicatedStorage.VFXSkill
require(VS.Demos.DemoStage).build({ katana = VS.Props:FindFirstChild("Katana") }) -- once, on the server or in Edit
local NF = require(VS.Demos.DemoNinefold:Clone())
local h, rig = NF.demo({ levitate = 0.8 })   -- a stage dummy at (0, 0, 210) with the aura on it
NF.cam("front")                              -- or "back", "side", "wide", "close", "low", "high", "q34"
-- h:Stop()  (h:Stop(true) cuts it at once);  NF.reset()
```

On a player: `NF.start(character, { quality = 3 })` from the client. Options: `quality` 1-3, `speed` (review
playback), `levitate` (studs), `world = false` (no grade of the world round the wearer). `NF.orbit(opts)` gives the
slow orbit used for the film; `NF.estimate(q)` counts its emitters.

## 4. Needs and limits

- **The particle beta** (Detail, Warp, AlphaErosion) for the night smoke and the eroding fire: see
  `craft/particle-beta.md`. Without it those layers draw as plain particles and the aura still plays.
- **Heavy:** nine 18.7k-triangle skinned tails (about 168k triangles) and several hundred emitters at quality 3.
  Not tested on phones; use quality 1-2 there and test.
- **Daylight:** the white tails have no dark partner against a bright sky; the aura hits hardest at night or on a
  dark map.
- **Textures:** mostly reference-catalogue ids (owners in `references/reference-textures.md`), plus own uploads (the
  crest, the paw, the energy strip, the tail's emissive and nebula maps).

## 5. How it got here (12 versions)

| Version | Change | Why (the client's words, short) |
|---|---|---|
| v1-v2 | beam-strip tails and a light-drawn kitsune mask, then modelled fur tails and a sculpted mask | "fire sticks", "white fire"; then "a lotus", "a candelabra" until "THOSE are fox tails" |
| v3-v4 | foxfire blue, the mask removed, burning tails | "HORRIBLE still ... bland", "just remove the kitsune" |
| v5-v7 | a moonlit pond, galaxy night in the tails, a foxfire shore instead of rings | "the base could be better", "looks like youre just spamming circles" |
| v8 | aurora curtains (set aside) | "I love how it looks it's just idk doesn't fit" |
| v9-v10 | a star pearl, then a flaming jewel | "doesn't really stand out" |
| v11 | the foxfire fireball in the tails' colours, hotter | "looks good" |
| v12 | the wearer burns, the film opens from the front | "add vfx to the rig too" |

Lessons from these rounds are in `craft/anti-patterns.md` (source "Ninefold") and `craft/the-bar.md`.
