# Runtime templates

Four starter effect modules. Each one is a complete, playable effect built only from the shipped kit, textures and
meshes, with the lifecycle code that production use needs (build once, play many, cancel, reset, quality levels).
They exist so the first hour of a new effect goes into the look, not into plumbing.

They are **scaffolds, not finished effects**. Since kit patch 7 they are written in the reference place's rendering
language (`SKILL.md`, "The references are the look as well as the bar"): every viewed layer wears a texture from the
reference catalogue (`references/reference-textures.md`) by id, starts from the numbers of a real reference layer scaled
by the template's size constant, and says so in a trailing comment (texture label; reference effect and layer). Each
template is composed from several reference effects and is neutral: no theme prop, no glyphs. So a scaffold now shows
what a layer in that language looks like (dark partner that grounds, large soft glow, mid shapes, tiny crisp sparkles in
every phase), but it still has no job. Shipping one with new colours is a prohibited shortcut (`SKILL.md` section 6):
replace the layers with the ones from your own layer table and timing table, and keep the comment habit.

Since kit patch 8 they also **hold their colour on a daylight sky**: every body layer (the mass you read first) is
drawn at a negative `LightEmission` with a saturated tint and a `Brightness` of 4 to 8, two or three live copies per
spot, and additive is kept for the thin things (core, glints, sparks, rings of light, a flash of two or three
frames). Each file's header has a `colour` paragraph with the rules measured while doing it; the short version is
under "What to change first", point 1. Before / after boards: `evidence/tests/TPL8/t8_board_*_before_after.jpg`.

| File | Use it for | Entry points | Kit calls it shows |
|---|---|---|---|
| `BurstEffect.luau` | one-shot: impact, explosion, slash hit, pickup pop | `build`, `play(cf, opts)`, `reset` | `Kit.spawn`, 16 particle layers in four lifetime bands (flash 0.1 s, body 0.6 to 0.9 s, spray 0.85 s, residue 1.6 to 2.6 s), a cloud mass and ember clouds at negative `LE`, flat floor sprites, a ground scorch as the dark partner, tiers, camera feel |
| `PersistentEffect.luau` | worn or placed loop: aura, held orb, status, ambient zone | `build`, `start(target, opts)` -> `Stop(hard)` / `Surge()`, `stop`, `reset` | `Kit.loop` (startup one-shots, Loop layers, Outro layers), `Kit.weld`, the five aura tiers (skin cells welded to every limb, a volume box that wraps torso and arms, floor, orbit, sparkle), a second template cloned per limb, `Surge()` |
| `ProjectileEffect.luau` | launch, travel, impact or fizzle | `build`, `fire(from, to, opts)` -> `Cancel()`, `reset` | `Kit.projectile`, head (locked layers: small core, flickering shell, spinning ring) + body + wake on one carrier, a wake led by three trails (colour ribbon, hot core line, dark partner) with particles as breakup, launch and impact bursts aligned to the firing line and the surface normal |
| `SequenceEffect.luau` | multi-stage: ultimate, charged attack, summon, transformation | `STAGES`, `build`, `play(cf, opts)` -> `Cancel()` / `.stage`, `reset` | `Kit.timeline`, one template per stage, loop stages handing over to burst stages, `onStage` hook, inward shape emitters over a filled floor disc, three beams as a column, a finish that is three times the sustain's mass, `Kit.surface` on a dome (the one own-library texture left) |

All four share one contract (the shipped demos use the same):

- `Fx.KEY`: stable key, also the name of the built template(s) under `ReplicatedStorage.VFXSkill.Effects`.
- `Fx.build(force?)`: creates the template instances once. Run it in Edit mode and save the place, and the place then
  holds real instances that anyone can inspect. `force = true` rebuilds after a code change.
- A play function that returns a handle which can always be cancelled.
- `Fx.reset()`: stops everything the module started and restores the camera (`Kit.resetFeel`). Capture scripts call it
  between passes (`testing/capture-workflow.md`).
- `Fx.capture`: centre, radius and duration for `VFXCapture.film`.
- `opts.quality` 1..3 on every play function: layers carry a `Tier`, and tier 1 alone must still give the read.
- `opts.speed` (bursts, sequences) or `opts.timeScale` (projectile) below 1 for slow-motion review. Camera feel is
  skipped in slow motion because it is not slowed.

## Getting a template into Studio

The templates ship inside the runtime model as ModuleScripts in `ReplicatedStorage.VFXSkill.Templates`, so no file
transfer is needed to start:

```lua
-- Edit mode (execute_luau or the command bar)
local VFXSkill = game.ReplicatedStorage.VFXSkill
local mine = VFXSkill.Templates.BurstEffect:Clone()
mine.Name = "MyEffect"
local home = VFXSkill:FindFirstChild("Custom") or Instance.new("Folder")
home.Name = "Custom"; home.Parent = VFXSkill
mine.Parent = home
```

Then edit `game.ReplicatedStorage.VFXSkill.Custom.MyEffect` with the script tools (small replacements, not a whole file
per change), change `Fx.KEY` first, and build:

```lua
-- Edit mode: build the instances, look at them, save the place
local Fx = require(game.ReplicatedStorage.VFXSkill.Custom.MyEffect)
local template = Fx.build(true)
local est = require(game.ReplicatedStorage.VFXSkill.VFXKit).estimate(template) -- a table: print its fields
print(template:GetFullName(), "emitters", est.emitters, "peak particles", est.peakParticles, "meshes", est.meshes)
```

`Kit.surface` layers (the sequence template's dome) exist only if the build ran in Edit mode: a
SurfaceAppearance cannot be authored in a running game. Build in Edit mode, save the place, then play.

Every template texture is a reference-catalogue id. Call `Kit.preload(VFXSkill.Effects)` once before the first play
(or before filming), or the first play shows untextured squares for a frame or two.

```lua
-- Play mode, client: fire it
local Fx = require(game.ReplicatedStorage.VFXSkill.Custom.MyEffect)
Fx.build()
Fx.play(CFrame.new(0, 3, 0))
```

Rules that save time:

- **Edit mode caches required modules.** After changing the source, `require` returns the old table until the module
  is replaced. Either require a clone (`require(module:Clone())`) for an Edit-mode build, or test in Play, where every
  session starts clean. An unparented clone has no `script.Parent`: the templates here find the kit through
  `FindFirstAncestor("VFXSkill")` with a fallback to `ReplicatedStorage.VFXSkill`, so they work unparented, but a
  module that reads `script.Parent` (sibling modules, a config next to it) fails. For those, parent the clone first
  and remove it after:
  `local c = module:Clone(); c.Name ..= "_edit"; c.Parent = module.Parent; local M = require(c); M.build(true); c:Destroy()`.
- A module anywhere under `VFXSkill` finds the kit through `script:FindFirstAncestor("VFXSkill")`; anywhere else it
  falls back to `ReplicatedStorage.VFXSkill`. A runtime update (`VFXInstall.runtime`) replaces only the modules the
  runtime model ships; `Custom` is left alone.
- Keep the source on disk too (your working folder) so the effect can be rebuilt in a clean place and handed off as a
  file. `templates/handoff.md` asks for both the playable instances and the source.
- Wider effects need a wider `Fx.capture.radius`; the capture camera frames from it.
- **Listing your module in the DemoRunner** (number keys and buttons in Play): name the file `Demo<Name>.luau`, pack it
  into `VFXSkill.Demos` (`build_runtime_model.py --demos <your folder>`) and give it one more function, because the
  runner calls a module with the options table only:
  `Fx.demo = function(opts) return Fx.play(CFrame.new(0, 0, -14), opts) end` (for a persistent effect start it on
  `workspace.VFXDemoStage.Caster` and return the handle; for a projectile fire between the stage marks `ShotFrom` and
  `ShotTo`). Optional: `Fx.TITLE`, `Fx.ORDER`.

## What to change first

0. **The use.** A scaffold has no job; your effect has one. Fill the use card (`references/use-and-context.md`,
   brief section 2b) and decide which reaction inputs your play function needs before touching layers. Each template's
   header lists the usual ones for its kind (hit or miss, radius, power level, surface, movement, interrupt). The
   projectile scaffold already reacts to hit or miss and to the surface normal, the persistent one has `Surge()`;
   the burst and the sequence play the same way every time until you add yours.
1. `Fx.KEY`, the size constants and the colour table. The size constant drives every ratio below it, so the effect
   rescales with one number, and it is honest against the engine fact that a particle's `Size` is its half-width:
   - burst: `R` = visible body radius; `FLOOR` = studs from the play CFrame down to the surface (0 when the caller
     passes the contact point; the header shows the CFrame for a wall).
   - persistent: `H` = wearer height; `FEET` = root part to floor (0.58 H on an R15 rig, change it for other rigs or
     the floor tier floats or sinks). `opts.skin = false` leaves out the per-limb cells.
   - projectile: `D` = head diameter, `SPEED` = studs per second. The wake's spacing is `SPEED / Rate`; raise the
     wake rates with the speed.
   - sequence: `R` = zone radius, `HGT` = column height, `CORE` = height of the gathering point; `RING` is the factor
     that puts the thin-ring texture's drawn edge exactly on `R` (it draws at 0.65 of its half-width).
   When you swap a texture, look it up in the catalogue first: set its flipbook layout and mode, and keep
   `LE = 1` on the ids marked `opaque_background` (the templates mark theirs "additive only" in the layer comment).
   The colour table is saturated on purpose. What was measured on these four files in kit patch 8:
   - A negative `LE` layer shows its tint as it is, with a dark rim. Soft cloud and puff textures take it well; a
     texture that is line work (the burst's `Body` flipbook) turns into black contours, so it stays near `LE` 0.2
     and a cloud layer behind it carries the colour.
   - At `LE` 0 the `Brightness` multiplies the tint and clips to white: a violet ring at `Brightness` 12 was white.
     `LE` 0 layers here use 1.5 to 4. A reference layer's `Brightness` 15 to 25 belongs to its `LE` 1.
   - `Beam.LightEmission` and `Trail.LightEmission` clamp to 0..1. A column or a ribbon cannot go negative: it holds
     its hue at `LE` 0 with a low `Brightness`, and a negative particle layer inside it gives the body.
   - More than three live negative copies on one spot stack their rims to ink. Raise the size or the life, not the
     count. Film each changed layer alone on the light backdrop before you keep it, then the whole on the dark one.
   - A `PointLight` over a pale floor draws a white pool that washes the colour next to it (the sequence's column
     light went from peak 3 to 1.5).
2. The primary layer: pick the texture or mesh that gives the silhouette named in your read statement, and prove it in
   the primary-shape study (workflow step 7) before adding anything else.
3. The dark partner: keep one. It is what holds the shape on a bright background.
4. Timing: delays, lifetimes and the stage table come from your timing table, not from these files.
5. Accents and residue last, and only with a role each.

## Known limits of the scaffolds

- `PersistentEffect`: the floor tier rides on the character. A ring that must stay on the floor while the wearer
  jumps needs its own carrier placed every frame (raycast down from the root).
- `PersistentEffect`: the skin cells are made for Model targets only, at `start`; parts added to the character later
  get none. On an R15 rig that is 14 cells, each with two emitters at quality 2 and 3 (one at quality 1).
  `Kit.estimate` of the main template does not see them; `PersistentEffect.estimate(target, quality?)` does (kit
  patch 9: main template + one limb template per cell at the cell's rate; `target` = the character, or nil for a
  14-limb R15; self-test "PersistentEffect.estimate counts the skin cells like the live instance": 47 emitters and
  386 peak particles with the cells, 19 and 203 for the main template alone).
- `PersistentEffect` dresses the character's **own limbs only** (kit patch 9): a visible BasePart directly under the
  character that the Humanoid counts as a limb (`Humanoid:GetLimb`), except the root part and the head. A held
  weapon, a tool handle or an accessory part gets no cell any more (before, the demo stage's katana got one and drew
  a wisp cluster on the blade: `evidence/tests/KIT9/k9c_p8_before_steady_side12.jpg` against
  `k9d_p8_after_steady_side12.jpg`; the body look is the same, 14 cells before and after on the limbs). To dress
  more, name the parts: `start(character, { skinExtra = { katana } })`. A Model without a Humanoid is dressed as
  before (every visible direct-child part). `opts.skin = false` still switches the skin off.
- `PersistentEffect` at quality 1 keeps the skin, the floor and one volume layer (`Mantle`); beside its reference at
  the same distance it covers about 40 % of the reference's area (still board `t8_still_persistent_close9_q1_light`).
- `ProjectileEffect`: a moving emitter releases its unlocked particles once per frame, so at 110 studs per second the
  wake's particles arrive as one clump every 1.8 studs, whatever the `Rate`. Since kit patch 8 the wake is led by three
  trails, which are continuous, and the particles are only breakup; keep that order for a faster shot.
- `ProjectileEffect`: the shot is `D` = 2.4 studs. From 56 studs it is a few pixels of the frame, far smaller than
  the reference shot filmed from there (still board `t8_still_projectile_close56_*`: SMALL on every cell). The
  launch star and the contact ring are white on purpose for two or three frames. The launch and impact lights draw
  a pale pool on a pale floor.
- `SequenceEffect`: the gather and the column are small beside the nearest reference at the same distance (about a
  quarter of its area: SMALL on those cells, and PALE OR SMALL on the light backdrop, where the thin column's
  coloured area is small). That is the design here, the finish is the scale jump; widen `R` and the beam widths
  when the build-up must own the frame.
- `BurstEffect` and `SequenceEffect`: the residue clouds are thin by design and end on a fade, so on a white floor
  their last half second is pale (the burst holds colour to about 1.8 s on a white floor and 2.0 s on a grey one, the
  sequence to about 1.8 s after the hit; on the white floor the burst's 1.6 s cell still measures PALE OR SMALL).
  Grey smoke and dark debris, which the references use to ground the tail, are not in the scaffolds (NO DARK on the
  burst's still board).
- All four are still scaffolds: beside a finished reference effect they have fewer distinct shapes (needles,
  debris, lightning) and no theme. Kit patch 8 gave them colour, mass and afterlife on daylight (the burst now
  covers 35 to 52 % of the cell where its reference covers 47 to 84 %, was 5 to 31 %; boards
  `evidence/tests/TPL8/t8_still_*` and `t8_board_*_before_after.jpg`). Density of detail and the idea are yours.
- `ProjectileEffect.reset` clears everything at once (kit patch 9): shots in flight, the launch and impact one-shots
  already spawned and the body that is fading after a hit (self-test "ProjectileEffect.reset with a shot in flight
  leaves nothing behind" and "... after a hit clears the impact, the launch and the fading body"; before, the launch
  root stayed about 0.5 s and three roots stayed up to 3.5 s after a hit). A single shot's `Cancel` still stops only
  that flight: its launch one-shot finishes on its own (at most 1.2 s, nothing left enabled).
- `ProjectileEffect`: the hit test is one cosmetic ray along the path. Gameplay hit validation is server code and is
  not part of the effect.
- `SequenceEffect`: `opts.speed` slows the clock, the burst stages and, since 1.1.0, the loop stages too (their
  particles, beam scroll and mesh elements with `Drift` / `Gravity` / `Spin`). In 1.0.0 this line read "loop stages
  keep their normal particle speed": the template started `Kit.loop` without the cast's speed, and so did the body
  loop of `ProjectileEffect`. A module copied from a 1.0.0 template still does; the fix is `speed = speed` (sequence)
  or `speed = ts` (projectile) in the options of its `Kit.loop` call. The blind trial's builder met it as "gravity is
  not scaled by playback speed" on a slow pass (`evidence/tests/KIT11/s11g1_grav_slow025_left10_right11.jpg`;
  self-test "SequenceEffect runs its stage loops at the cast's speed", "ProjectileEffect slows the body loop of a
  slowed shot"). At speed 1, which is what a game uses, nothing changed. `Kit.loop` clamps the speed to 0.01 .. 1.
  `Kit.hitStop` does not hold a `Kit.timeline`; for a sequence that must freeze on contact, drive the stages from
  animation markers (`VFXAnim.play` with `onMarker`, or `Kit.syncToTrack`).
- Two ways to texture a mesh, not interchangeable (`references/mesh-vfx.md` section 3). Square drawings (magic
  circles, `shockwave_ring`, `ground_aura_ring`) go on `disc_planar` with `Kit.decal`: a Decal ignores the mesh UVs and
  the disc only cuts the picture out. Strip textures (`energy_strip`, `caustic_strip`) that must run around a ring or
  over a dome go on `ring_flat`, `ring_band`, `dome`, `tube` with `Kit.surface`, and move by `Spin`. A strip in a Decal
  on a ring shows as straight stripes.
- Since kit patch 7 no template uses a Decal on a mesh; the only mesh left is the sequence's dome. For a worked
  decal-on-disc ring see `references/mesh-vfx.md` section 3.
