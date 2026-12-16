---
name: roblox-high-end-vfx-creator
description: >
  Author original, production-ready Roblox VFX (sword slashes, combat hits, explosions, projectiles and impacts,
  beams, charge-ups, auras, orbs, water and vortexes, transformations, elemental and magic abilities, multi-stage
  ultimates) at the level of a professional reference library, then film, review, score and hand them off with
  evidence. Ships a tested Luau runtime (VFXKit cue player, pooling, loops, animation sync, camera feel), an own
  texture and mesh library, a capture and contact-sheet pipeline, measured guides to the particle Detail / Warp /
  AlphaErosion beta, reference evidence from 64 audited professional effects, category guides, a 100-point rubric and
  handoff templates. Use it whenever someone asks to make, redesign, polish, debug, review or optimise a visual
  effect, ability effect, particle effect, aura, slash, explosion, vortex or projectile in Roblox Studio, even when
  they only say "make this attack look better", "add VFX to my skill" or "realistic water vortex". Every effect
  reaches the package's quality bar from a short brief, with no extra prompts, and ships as a landscape 1080p60 film.
---

# Roblox high-end VFX creator (1.4.13)

**Version 1.4.13** (2026-12-11; runtime `Kit.VERSION` stays 1.1.0). New in 1.4.13: the Ninefold aura ships as a
playable example (`examples/DemoNinefold.*`, the top-tier aura; `VFXInstall.content()` installs its fur tail) and a
single-user `LICENSE.md`. New in 1.4.12: the place installs from the
package file `assets/VFXSkillRuntime.rbxm` (`VFXInstall.all(false, folder)`), no runtime asset needed; a first-day
guide for a new user, `GETTING_STARTED.md`. New in 1.4.11:
`craft/fight-animation.md` section 21, an air fight and a finisher into the floor. New in 1.4.10:
`craft/fight-animation.md` section 20, more action, harder hits, one continuous camera. New in 1.4.9:
`craft/fight-animation.md` section 19, a new scene at a reference's intensity. New in 1.4.8:
`craft/fight-animation.md` section 18, body life between the blows. New in 1.4.7:
`craft/fight-animation.md` section 17, strikes with force, no shuffle steps, a pace map. New in 1.4.6:
`craft/fight-animation.md` section 16, a longer fight in a reference's rhythm (travel by a world shift, whole turns,
contacts from the posed receiver, sprint passing keys, camera segments and cuts). New in 1.4.5: general
measuring and particle lessons (line-up and measuring in `references/recreating-from-video.md`, `Squash` sizing,
drawn animation on ones and `Clear()` at a phase change in `references/particle-systems.md`). New in 1.4.4:
`craft/fight-animation.md` section 15, legs that hang from a pelvis and planted feet that never drag. New in 1.4.3:
`craft/fight-animation.md` section 14, robotic motion (its four causes, the motion profiler, the step rules). New in
1.4.2: section 13, a whole fight (exchanges, spacing, footwork, hits with force). New in 1.4.1:
section 12, landing from a jump. New in 1.4.0: reading a short
brief (`craft/short-brief.md`: decide the form before anything else, read the adjectives as material and finish,
search the packs before making a texture, take the defaults a short ask leaves out), the whirlpool recipe
(`craft/recipes/whirlpool.md`) with its module and record (`examples/DemoMaelstrom.*`), the particle-beta maps with
their generator (`assets/beta_maps/`, `scripts/make_beta_maps.py`), and the package cleaned of personal details for
distribution. 1.3.x added the bar (`craft/the-bar.md`, the Storm Eye aura), the particle beta guide
(`craft/particle-beta.md`), the frame devices round a hit (`craft/frame-devices.md`) and many
`craft/anti-patterns.md` rows; 1.2.x added `craft/` (default rules, recipes, fight animation) and the community
texture packs. Every change with its evidence: `CHANGELOG.md`.

**Before any layer is made, read `craft/README.md`.** It is the page that turns this package's tools into effects at
the demos' level. A builder who skipped it built flat effects from a sound workflow (the Hollow Purple cutscene:
"NOWHERE near the level of the vfx we have made").

**Then read `craft/the-bar.md`.** It is the level the first version shown to the user must already reach. A short brief
("make an aura", "add VFX to my skill") is a full brief: you design the signature, rhythm, focal point, crowning motif
and body effects yourself. Never wait for the user to ask for them, and never ask the user to name them.

**Read every brief with `craft/short-brief.md`.** "Realistic water vortex" is a whole brief: that page decides the
form (a flat whirlpool on the floor, not a standing spout), what "realistic" asks of the material, where the
textures come from and every default the ask leaves out. The user's first sight of the work is a finished first
version and one question, never a list of questions.

## 1. Scope and quality bar

- **The bar is the Storm Eye (se5d, `craft/the-bar.md`).** The client who set it: "this should be the bar for quality of
  vfx. I shouldnt have to make extra adjustments or prompts to get it to this level." Every effect, at its own size
  and length, has the bar's seven qualities before it is shown, and is argued against the Storm Eye's film in the
  level question. Nothing below it goes to the user; a gap is another internal round.
- Builds real instances in Roblox Studio from Luau modules (ParticleEmitters, Beams, Trails, Lights, MeshPart elements
  textured by a Decal or a SurfaceAppearance) driven by cue attributes, played on the client, pooled, cancellable and
  cleaned up.
- **The audited reference library is the minimum bar.** An effect is finished only when it would look right next to the
  references under the same camera, lighting, scale and playback (rubric 90+ on verified criteria, and no item where
  the reference is clearly better at the core read).
- "It runs" is not "it works". Only filmed playback proves how an effect looks. Never judge from code or one still.
- **The references are the look as well as the bar.** A new effect speaks the library's visual language: it is made
  of light (additive, see-through, white-hot in the cores with the colour in the falloff), it has three scales of
  detail in every frame, it never stands still, and it uses textures of the library's quality. "Original" describes
  what the effect does and how it is composed. It never means a different, cheaper look. An effect that would be the
  odd one out in a row of the library's effects of its category is not finished, whatever it scores. The whole rule
  on one page, with its checks: `references/reference-language.md`.
- **Build from the library's own materials.** The textures extracted from the reference place are catalogued with
  their asset ids (`references/reference-textures.md`, `assets/reference_textures.json`, 551 of 555 load in a fresh
  place) and every reference layer is written down with its real numbers (`references/layers/<KEY>.md`). Use those
  textures first and start each layer from a reference layer's numbers. Code-made textures are for shapes the
  catalogue lacks.
- **Composed, not cloned.** Do not ship one reference rebuilt layer for layer or recoloured: no more than about a
  third of the layers from any single reference effect, and the composition, timing and reactions are your own.
  A layer here is a design (a texture with its motion, numbers and role), not a texture id: a themed pack, for
  example the ice pack for an ice effect, may supply most of your textures.
- **Designed for its use.** How an effect reacts and plays, its size, weight and timing come from what it is used
  for and where it is seen (the ability, how often it fires, who must read it, the camera, the gameplay shape, what
  varies from one use to the next). `references/use-and-context.md`. A use constraint is solved inside the genre's
  look, never by stripping the effect down (section 6).
- Cosmetic only: VFX never decide damage or hits. Gameplay code fires the effect; the effect never feeds back.

## 2. Package map (load only what the current step needs)

| When | Load |
|---|---|
| Always first | this file, then `craft/README.md` (the default rules every effect follows), then `craft/the-bar.md` (the level every effect reaches unprompted, and its checklist) |
| Before any layer (step 2) | `craft/choose-a-recipe.md` -> one or two of `craft/recipes/{slash,explosion,aura,orb,projectile,ultimate,storm-aura,whirlpool}.md` (read the whole recipe: textures, numbers, timing, revision lessons, what the demo still lacks). `storm-aura.md` is the bar's own recipe: read its sections 0 and 1 for every effect, the rest for big persistent effects |
| Every film sent to the user | `craft/the-bar.md` section 5, `testing/delivery_film.ps1` (landscape 1080p60, TikTok HLG copy, sizes for the phone) |
| While building | `craft/anti-patterns.md` (every rejected look, its cause and fix) |
| Cutscene, multi-stage ultimate, anything that owns the camera | `craft/cinematics.md` |
| Step 6 for any effect with a contact or release moment (hits, bursts, casts): the frames around it | `craft/frame-devices.md` (the ten devices, ranked, each with a with / without test) |
| Using the particle Detail / Warp / AlphaErosion beta (texture inside a sprite, licking or swirling UVs, dissolving alpha) | `craft/particle-beta.md` (measured behaviour, starting strengths, live-game fallback); worked example `craft/recipes/whirlpool.md`; ready Detail and Warp maps with ids in `assets/beta_maps/` |
| Hand-keyed R6 fight animation (punches, combos, slams) that the effects ride on | `craft/fight-animation.md` |
| Before any score (steps 7, 11, 12) | `craft/self-review.md` (the in-motion protocol and the yes / no questions) |
| Step 1 (read the brief) | `craft/short-brief.md` (the form, the material words, the defaults of a short ask), `templates/effect-brief.md`, `references/use-and-context.md` |
| Step 2 (pick references) | `categories/INDEX.md` -> the category file(s); `references/reference-inventory.md`; per-key `references/effects/<KEY>.md`, `references/inventory/<KEY>.json`, `references/layers/<KEY>.md`; studies in `references/studies/*.md`; sheets in `evidence/ref/<KEY>/` |
| Steps 3-5 (direction, silhouette, layers) | `references/reference-language.md` (one page: the look every effect must pass, and its checks), `references/use-and-context.md`, `references/artistic-direction.md`, `templates/layer-table.md` |
| Step 6 (timeline) | `references/animation-and-timing.md`, `templates/timing-table.md` |
| Steps 7-8 (textures, meshes) | `references/texture-design.md`, `references/reference-textures.md`, `references/texture-packs.md` (the community packs, contact sheets in `assets/texture_packs/community_2026-12/_sheets`), `references/mesh-vfx.md`, `references/reference-meshes.md`, `assets/textures/_sheets/sheet_*.jpg` (01 to 08), `assets/meshes/_sheets/meshes_*.jpg` (01 to 03, and `meshes_views_01` / `02`), `assets/meshes/_sheets/katana_01.jpg` |
| Step 9 (build): starting code | `templates/runtime/README.md` and one of `BurstEffect.luau`, `PersistentEffect.luau`, `ProjectileEffect.luau`, `SequenceEffect.luau` (also in Studio as `VFXSkill.Templates`) |
| Step 9 (build) | `references/particle-systems.md`, `references/beams-and-trails.md`, `references/scripting-and-runtime.md`, header of `scripts/VFXKit.luau` (first 37 lines) and the doc comment above every function you call |
| Steps 10-11 (sync, test) | `references/animation-and-timing.md`, `testing/capture-workflow.md`, `testing/visual-review.md` |
| Steps 12-14 (compare, fix) | `evaluation/rubric.md`, `references/troubleshooting.md`, `references/lessons-learned.md`, `templates/revision-log.md`, `templates/scorecard.md` |
| Cost, quality levels, clean place | `references/performance.md`, `testing/clean-place-and-performance.md` |
| Deep dives on the two priority references | `references/modelchara-analysis.md` (slash), `references/love-analysis.md` (explosion), `references/cross-reference-studies.md` |
| A recreation brief ("make this effect from this clip", only when asked in words) | `references/recreating-from-video.md`, `testing/video_board.py`, `evaluation/rubric.md` rule 9 |
| Handoff | `templates/handoff.md`, `templates/inventory-entry.json` |
| Worked examples | the distilled craft of each demo is its recipe in `craft/recipes/` (start there); the full records are `examples/Demo<Name>.md`: use card, layer table, timing, revision log and open points of each demo effect (the method, not a look to repeat), and the playable modules `examples/Demo<Name>.luau` of all six (five since 1.1.0 pass 2b, the storm ultimate `DemoUltimate` since pass 2c (final); what they are for: `examples/README.md`). None of the six reached the target of 90; the sixth scored 76 in the lead's review. Also the bar's own module (`examples/DemoStormEye.*`) and the particle-beta example, the whirlpool (`examples/DemoMaelstrom.*`). Overview: `references/use-and-context.md` section 9 |
| Test stage and runner | `examples/DemoStage.luau` (caster and target rigs, marks, Baseplate review lighting; `testing/capture-workflow.md`), `examples/client/DemoRunner.luau` (keys that trigger the modules in `VFXSkill.Demos`) |

## 3. Set up a place

The runtime (every ModuleScript, the demos and the demo runner) ships as the file `assets/VFXSkillRuntime.rbxm`.
No runtime asset and no HttpService are needed. Edit mode, command bar or `execute_luau`.

1. Drag `assets/VFXSkillRuntime.rbxm` into Studio (it lands as `Workspace.VFXSkillRuntime`). Luau cannot import a
   file, so when you work through the Studio MCP, ask the user to drag it in.
2. Run, in Edit mode:

```lua
-- moves the modules into ReplicatedStorage.VFXSkill (the runner into StarterPlayerScripts), then builds the mesh
-- templates (VFXSkill.Meshes) and the katana prop (VFXSkill.Props) from the mesh kit and katana Model assets
local f = workspace:FindFirstChild("VFXSkillRuntime", true) or game.ReplicatedStorage:FindFirstChild("VFXSkillRuntime", true)
print(require(f.VFXInstall:Clone()).all(false, f))
```

Then check:
1. `print(require(game.ReplicatedStorage.VFXSkill.VFXInstall).verify())` -> every module "ok", "meshes: all present".
2. Play, on the **client**: `return require(game.ReplicatedStorage.VFXSkill.Testing.KitSelfTest).run()` -> first line
   "VFXKit 1.1.0 self test: N checks, 0 failed". N is **122** in a place with the test stage built
   (`require(VFXSkill.Demos.DemoStage).build({ katana = VFXSkill.Props.Katana })`, Edit mode) and **118** without
   it: the report then has one "skip" line, for the PersistentEffect skin checks that need the stage's caster (both
   run 2026-12-05 in one Play session, pass 2b; pass 2a: 117 and 113; kit 1.0.0: 104 and 100). The rule is "0 failed
   and every skip explained" (passed 2026-12-05, 122 of 122, a little over 25 s: start it in a `task.spawn` when the call
   has a time limit; also passes right after a `VFXCapture.film` in the same session: the self test first takes the
   camera back from the capture harness). `DemoStage.build()` without the katana option gives a caster with no
   blade; an effect that reads the blade attachments then stops on a nil index.
3. Later runtime updates: drag the new package's `assets/VFXSkillRuntime.rbxm` in and run the same two lines. Only
   changed modules are replaced; your own modules stay. (Edit mode caches required modules, hence the clone. An unparented clone has no `script.Parent`; for your own modules that
   read it, see `templates/runtime/README.md`, "Rules that save time".) Before an update, note
   `require(game.ReplicatedStorage.VFXSkill.Testing.TemplateFingerprint).report()` (one hash per built effect);
   rebuild after the update and compare: a changed hash on an effect you did not edit is a kit regression, and
   `.diff(a, b)` names the instance and property.

**Getting your own effect module into the place.** Write the module on disk (start from a file in
`templates/runtime/`), keep it in a folder of your own outside this package, and pick one route:

| Route | When | How |
|---|---|---|
| Model asset (the route every demo here was built with) | modules over a few KB, many pushes; no source text passes through the chat | 1. `python scripts/build_runtime_model.py --out <upload dir> --format rbxm --demos <your folder>` packs the kit plus every `.luau` in your folder (as `VFXSkill.Demos.<FileName>`). 2. Upload the `.rbxm` with the Open Cloud Assets API (scopes `asset:read`, `asset:write`; the file must lie in a directory approved for uploads): the first time `POST /assets/v1/assets` with `request = { assetType = "Model", displayName, description, creationContext = { creator = { userId = "<your user id>" } } }` and the file as `fileContent`, then poll `GET /assets/v1/operations/<operationId>` until `done` for the new asset id; later pushes `PATCH /assets/v1/assets/<id>` with `request = { assetId = "<id>" }` and the file. 3. In Edit mode: `print(require(game.ReplicatedStorage.VFXSkill.VFXInstall:Clone()).runtime(<your asset id>, true))`. A fresh upload can take a few seconds to serve the new version: check for a marker string in your module's `Source` and repeat the install until it is there. |
| Direct | a small module, or one quick fix | create a ModuleScript in `ReplicatedStorage.VFXSkill.Demos` and set its `Source` (Studio's script editor, or `execute_luau` in Edit mode). The whole source passes through the call each time. |
| Drag and drop | no Open Cloud access | drag the `.rbxm` into Studio and move the modules into `ReplicatedStorage.VFXSkill`. |

**After every install, sweep for modules that do not compile** (Edit mode; a typo otherwise shows up only as a
failed `require` in the middle of a Play session). It compiles each module and calls nothing. It was only ever run
in local, unpublished places (18 modules, 0 failed with kit 1.1.0); `loadstring` in a published or team-create place
was not tested:
```lua
local bad, n = {}, 0
for _, m in ipairs(game.ReplicatedStorage.VFXSkill:GetDescendants()) do
	if m:IsA("ModuleScript") then
		n += 1
		local fn, err = loadstring(m.Source, "=" .. m:GetFullName())
		if not fn then table.insert(bad, tostring(err)) end
	end
end
return string.format("%d modules, %d failed", n, #bad) .. (#bad > 0 and ("\n" .. table.concat(bad, "\n")) or "")
```

Do not edit the package's own assets and do not write into the package folder: your effect, its
textures, its captures and its notes live in your own working folder. Templates built by `Kit.surface` need Edit mode;
rebuild them there after each push, before Play.

Assets by id: textures `A.T.<name>` and meshes in `scripts/VFXAssets.luau` (`local A = require(ReplicatedStorage.VFXSkill.VFXAssets)`;
`A.T` errors on typos; `A.info.<name>` = kind / grid / use). The runtime is the file `assets/VFXSkillRuntime.rbxm`; mesh kit model 95647178999302 (26 templates),
katana model 77212291340067 (`assets/asset_ids.json`, `VFXInstall.RUNTIME_ASSET`).

**Whose the ids are.** Two kinds, and they behave differently (clean-place check of the five demos, 2026-12-05,
`MarketplaceService:GetProductInfo` on every id):
- The package's **own uploads** (runtime model, mesh kit, katana, the textures of `assets/textures/`) belong to the
  account that uploaded them.
- The **reference-pack textures** (`references/reference-textures.md`, `assets/reference_textures.json`) belong to
  the many users and groups who made them, not to the package. They are most of what a hero layer uses: summed over
  the five demos, 145 of 161 texture uses (aura and orb: every texture). An effect built on them depends on those
  owners keeping the images public; the package cannot re-upload them for you. Name every reference-pack id and its
  creator in the handoff, and for a game that must not depend on them, remake those layers with textures you own.
- Pixel sizes are recorded for a minority of the reference-pack ids, so texture memory can only be bounded: 85 to
  200 MB per demo if every unknown one were 1024 x 1024, uncompressed with mips (an upper bound, not a measurement).

**Another account or group.** Every id resolved in a local place opened by the account that owns the package's own
uploads. Whether `LoadAsset` and the texture ids work in a place owned by another account or group, in a published
place or on a live server was **not tested**. If an install or one of the package's own textures fails there:
1. Upload `assets/textures/*.png` as images and `assets/meshes/vfx_mesh_kit.fbx` (+ `katana.fbx`) as models; put the new
   ids in `scripts/VFXAssets.luau` (`A.tex`, `A.mesh`, `A.models`) and `assets/asset_ids.json`.
2. Build the runtime model: `python scripts/build_runtime_model.py --out <dir> --format rbxm` and upload the **binary
   `.rbxm`** as a Model (the Assets API rejects `.rbxmx`); or drag the file into Studio and rename the folder `VFXSkill`.
3. Re-run call 2 and the checks above. Record the new ids in the handoff.

Lighting: every reference capture and every test used the Studio "Baseplate" template lighting (Bloom Intensity 1,
Size 24, Threshold 2). Different lighting changes how additive layers bloom; state it in the handoff.

## 4. Authoring workflow (14 steps, do not skip or reorder 7)

Keep one working folder per effect: brief, layer table, timing table, revision log, scorecard, capture batches.

1. **Understand the request and its use.** Read the words with `craft/short-brief.md` first: write the form in one
   sentence, what the adjectives ask of the material, and where the textures will come from. Then fill `templates/effect-brief.md`, including the **use card** (section 2b,
   method in `references/use-and-context.md`): the one verb, how often it plays, who must read it and what each must
   learn, the real camera, where it lives, the gameplay shape, what else is on screen, and the **reactions** (what
   differs from one use to the next: hit or miss, charge, radius, surface, the wearer's movement, team, interrupt).
   Write next to every answer what it changes in the design. Write one **read statement**: what a player must
   recognise, from where, in which phase ("a left-to-right horizontal cut at blade reach, readable at 30 studs, before
   the blade stops"). Missing facts: take the defaults of `craft/short-brief.md` section 4 and record them; ask only what no default can
   answer (the user's own game, rig or code), and never before the first version is shown. A short brief is a full brief
   (`craft/the-bar.md` section 1): write down, in the brief, what will be this effect's version of each of the bar's
   seven qualities (signature, rhythm, centre, crowning motif, body, polish, delivery film) before step 2.
2. **Start from the craft, then choose reference techniques.** Before any layer is made:
   - Read `craft/README.md` (once per effect, fully).
   - Pick the recipe(s) with `craft/choose-a-recipe.md` and read them whole.
   - Start the layer table from that recipe's layer stack: its textures, numbers, dark partners, scales and timing.
     Re-colour it (the whole value ladder together), re-scale it (through the recipe's parameters, section 5) and
     re-compose it for the new use (motif, timing, reactions). It is never a copy: the "Composed, not cloned" rule of
     section 1 holds.
   - In each row's "Why it exists" (`templates/layer-table.md`), name the recipe layer it started from and what you
     changed.
   Then open `categories/INDEX.md`, find the brief type and read its category file(s). Name
   one **primary reference** (quality bar and timing) and 1-2 **technique references**; open their notes and sheets.
   Choose by mechanism (cut, detonation, travel, persistent body), not by colour. Then open their layer documents
   (`references/layers/<KEY>.md`) and write into your layer table, per tier, the textures (asset id, flipbook layout)
   and the real numbers they use: rate, lifetime, size, speed, acceleration, drag, Brightness, LightEmission, ZOffset.
   They are far stronger than a cautious guess (one flame aura: Brightness 15 and 60, LightEmission -5 and 1, 200
   particles a second living 0.2 to 0.5 s, speed 20 to 50 against an acceleration of 475; but a negative
   LightEmission of -4 or -5 belongs to that reference's colour and texture: on another hue start from -1.2 to -2,
   `craft/README.md` rule 4). Your first build starts
   from these numbers.
3. **Establish an original direction, from the use.** Start from the use card, not from a reference: the verb gives
   the mechanism and silhouette, the frequency gives the weight (screen time, frame share, camera feel), the camera
   gives the plane, the gameplay shape gives the extents and the cue, the reactions give the `play(opts)` inputs
   (`references/use-and-context.md` sections 3-6). Then follow "Original direction" in
   `references/artistic-direction.md`: theme metaphor, shape language, palette (dominant hue family, value ladder,
   dark partner, one accent), motion verbs, hero motif, and the difference table against the nearest reference.
   Differ in composition, motion, timing and reactions; do **not** differ in rendering language or texture quality
   (a motif that can only be drawn as solid shapes, such as leaves, feathers or armour pieces, is the wrong motif
   for an energy effect: find its form as light). Swap test: if the result would fit another ability, weapon or
   character unchanged, it was not designed for this one.
4. **Design the primary silhouette.** One element carries the read. Write: shape, plane and orientation, size in
   studs, frame share at gameplay distance, which layer is its dark partner.
5. **Plan the components.** `templates/layer-table.md`: every layer gets a role (primary, secondary, accent, residue,
   dark support, light), a scale tier (large / medium / small), a value step and a reason to exist. Set a budget
   (`references/performance.md`).
6. **Construct the timeline.** `templates/timing-table.md`: phases (anticipation, activation, impact, follow-through,
   dissipation; only the ones the effect needs), the cue frame, lifetimes that create the order, and the reference times
   you are matching. See `references/animation-and-timing.md`.
7. **Playable primary-shape study (gate).**
   - Build only: the primary shape layer(s) with their dark partner, at final scale, final value contrast and final cue
     time; if motion shapes the result (a swing, a travelling projectile, a moving character), the real moving rig or
     carrier with its clip (`VFXAnim`) or `Kit.projectile`. No accents, sparks, smoke or camera feel yet.
   - Placeholder texture allowed only here; note it in the layer table.
   - Film with `VFXCapture.film` (`testing/capture-workflow.md`), at normal speed: `player` view at the gameplay distance
     from the brief (default `dist = 30`, plus `dist = 60` for anything seen across an arena), one `wide` and one `side`
     pass, `backdrop = "light"` and `"dark"` passes, and one `slow = 0.25` close pass to check the cue frame.
   - **Pass only if all hold** (judge the 1x real-time film first, then the 1x sheets; the slow pass only for the cue):
     1. Someone shown only the 1x `player` film can state the read statement (action, direction, phase).
     2. The silhouette separates from sky, grey floor, light and dark backdrops (dark partner visible on light, bright
        core on dark).
     3. First visible frame within one frame (<= 0.033 s on the screen clock) of the authored cue, and the peak where
        the timing table says.
     4. Frame share at gameplay distance matches step 4 (see `references/artistic-direction.md`, "Spatial composition").
     5. On moving carriers the shape leads, trails or stays locked as designed in both the side and the player view.
   - Where the brief gives a gameplay shape (a radius, a lane, a zone), add the **marker pass** here, before any
     review recording: floor and edge layers only, markers of the shape in the stage, from above
     (`testing/capture-workflow.md` section 3, "Order"). Sizes change when the edge is wrong; film them right first.
   - Fail: change silhouette, contrast or timing (not size, not brightness, not more layers), refilm the same passes
     with a new batch id, log it in `templates/revision-log.md`. Repeat until it passes. Keep the passing sheets: they
     are the "primary study" evidence in the handoff.
8. **Select the remaining textures and geometry.** In this order: (a) a texture from the reference place's
   catalogue (`references/reference-textures.md`, contact sheets `evidence/textures/wall_*.jpg`, usage numbers per id
   in `assets/reference_textures.json`), used by `"rbxassetid://<id>"` with the flipbook layout the catalogue
   records, id and "reference texture" noted in the layer table; (b) the package's own library
   (`assets/textures/_sheets`) for neutral helpers such as soft glows, plain rings and strips; (c) a new code-made
   texture (`references/texture-design.md`) only for a shape both lack, and only if it holds up beside the place's
   textures in a close pair sheet. Hero layers carry catalogue textures unless you can show a sheet where yours is
   as good. Before using a catalogue id check its `opaque_background` field: 18 of them have no transparency and
   only work at `LightEmission = 1` (`references/reference-textures.md`, "Textures without transparency"). Take
   textures and numbers from the references, never a reference's signature shape. Meshes: `assets/meshes/_sheets`.
   No placeholders survive this step.
9. **Assemble in Studio.** One ModuleScript per effect on `VFXKit` (pattern below). All layers under one `Kit.root`,
   cue attributes (`Delay`, `Count`, `Duration`, `Tier`, `Role`, `Loop`, `Outro`), mesh elements via `Kit.mesh` plus
   `Kit.decal` (flat drawings) or `Kit.surface` (strips that follow the mesh; needs an Edit-mode build). Build once,
   play many times; no `Instance.new` per frame.
10. **Implement animation and activation.** `Kit.play` / `Kit.spawn` (bursts), `Kit.loop` (persistent), `Kit.projectile`
    (travel), cue sync with `Kit.syncToTrack`, `Kit.bindMarkers` or `VFXAnim` markers; camera feel (`Kit.shake`,
    `Kit.fovPunch`, `Kit.flash`, `Kit.hitStop`) only on the client of the player who should feel it.
11. **Test the complete effect.** Full pass list in `testing/capture-workflow.md`; checks in `testing/visual-review.md`
    (two gameplay angles, distances, backdrops, ground, occlusion, busiest frame, repeat, cancel, restart, cleanup);
    cost in `testing/clean-place-and-performance.md`. Include the fit-to-use passes (`visual-review.md` section 2b):
    real cadence, real camera, the second reader's view, a marker pass for the gameplay shape (again, on the full
    build, **before** the review passes of this step), and every reaction input filmed in both states. Effects
    longer than about 4 s use the long-effect variant of the pass list (same file, section 3).
12. **Compare against the references, in motion first.** **Mandatory before any score:** the in-motion protocol of
    `craft/self-review.md`:
    - a real-time film at the gameplay camera;
    - ours beside the **closest demo** (playable as `VFXSkill.Demos`) and the closest reference, in one recording
      where possible, at matched camera and scale;
    - light and dark backdrops;
    - its yes / no questions;
    - the written answer to "would the user call this the same level as the Storm Eye?" (`craft/the-bar.md`, its film
      or its module beside ours), argued from the film, and the bar's checklist (`craft/the-bar.md` section 4) all yes.
    A "no" sends you to step 13, not to the rubric. Then three comparisons, in this order (`testing/visual-review.md`,
    "Pair and line-up"): (a) a **pair shot**: ours and the primary reference playing in the same shot at the same distance,
    close and wide, with a bare frame of the same camera, measured with `testing/pair_metrics.py` (light or object,
    hot cores, motion, coverage; `testing/pair_boxes.py` proposes its two boxes: check them on the bare frame before
    trusting a number); when the reference place is not open, a phase board against its sheets
    (`testing/phase_board.py`) with its cells measured by `testing/still_metrics.py` (white-out, ink shapes, colour;
    provisional, middle band at most); (b) a **line-up**: ours in a row with three or four references of the category
    (`testing/lineup_board.py` composes the board from the recordings and marks any cell that is not at the asked time);
    (c) the question for the line-up board: which one is the odd one out for quality? If the honest answer is
    "ours", go back to step 13 before scoring. Then score with `evaluation/rubric.md` into `templates/scorecard.md`.
13. **Identify and correct weaknesses.** Match the failing frames against `craft/anti-patterns.md` first, then
    diagnose with `references/troubleshooting.md` (fix causes, never add particles,
    brightness or size to hide a problem). Each change: evidence -> change -> matched before/after sheets in the revision
    log (`testing/before_after_board.py`: one row per build, same camera, crop and moments; it refuses rows that do
    not match).
14. **Repeat 11-13** until the verified score is 90+ with every weighted criterion supported, the "reference still
    better" list holds nothing about the core read, and the cleanup checks pass. Then hand off (section 9).

### Module pattern (same contract as the demos)

```lua
local VFXSkill = game.ReplicatedStorage.VFXSkill
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)
local Fx = { KEY = "MY-EFFECT" }
local template
function Fx.build()            -- idempotent: creates the template once
	if template then return template end
	template = Kit.root("MyEffect")
	local att = Kit.attachment(template.PrimaryPart, "Core")
	Kit.emitter(att, { Name = "Body", Role = "primary", Texture = A.T.slash_toon_4x4, Flipbook = "4x4", Count = 1,
		Life = 0.15, Size = 12, LE = 1, Brightness = 4, Color = "#ffffff" })
	-- ... dark partner, secondary, accents, residue, light (see the layer table)
	return template
end
function Fx.play(cf, opts)     -- returns a handle with :Cancel(hard) and .duration
	opts = opts or {}
	return Kit.spawn(Fx.build(), cf, { speed = opts.speed, quality = opts.quality })
end
return Fx
```

Persistent effects: mark loop layers `Loop = true`, exit bursts `Outro = true`, start with `Kit.loop(root)`, stop with
`handle:Stop()` (outro, waits for particles) or `handle:Stop(true)` (immediate). After editing a played template call
`Kit.invalidate(root)`.

**Start from a runtime template, not from this snippet.** `templates/runtime/` holds four complete starter modules with
the full lifecycle (build once, play many, cancel, reset, quality tiers, capture spec): burst, persistent, projectile,
multi-stage sequence. They are installed with the runtime as `ReplicatedStorage.VFXSkill.Templates`; clone one into
`VFXSkill.Custom`, rename it, and replace its placeholder layers with your layer table
(`templates/runtime/README.md`). Their layers are scaffolding: shipping one recoloured is a prohibited shortcut.

## 5. Category index

`categories/INDEX.md` is organised by the brief a requester writes ("a sword combo that...", "an ultimate that...",
"a buff aura that...") and points to one or more of: slashes, multi-hit-combat, ground-impacts, explosions,
projectiles, projectile-impacts, beams, charge-ups, ultimates, cinematic-sequences, transformations, energy-orbs, auras,
lightning, fire, ice, wind, water, dark-energy, holy-energy, magical-abilities, healing, portals, vortexes,
environmental, combining-categories. Multi-stage requests: read `combining-categories.md` first. Every category file
opens with a **"Start from"** line naming the recipe(s) in `craft/recipes/` to build from (the full table:
`craft/choose-a-recipe.md`).

Reference coverage is uneven: the audit holds slashes, explosions/bursts, auras (36 keys), orbs, projectiles, ice
impacts, trails and one environmental storm. Categories without an audited reference say so; use the nearest mechanism
and mark parity with any reference as "not established".

## 6. Prohibited shortcuts (check before every review)

Unacceptable unless the brief's direction explicitly requires it:

- [ ] Generic neon sphere with a few particles
- [ ] Default Roblox sparkles (or any stock emitter) as the primary effect
- [ ] Simple expanding neon ring presented as an advanced explosion
- [ ] Slash made of rectangular parts
- [ ] Emitters placed without a composition (every layer needs a row in the layer table)
- [ ] Bloom or Brightness used to hide weak geometry
- [ ] Effect readable from only one camera angle
- [ ] Uniform brightness across components (no value ladder)
- [ ] Particle density that hides the primary shape
- [ ] Effect out of sync with the animation
- [ ] Abrupt start or end without intended timing
- [ ] Effect distinguished from another only by colour
- [ ] Flat, single-plane look without depth
- [ ] Slow, linear, unnatural motion (linear size/transparency ramps on hero layers)
- [ ] Placeholder textures in a finished effect
- [ ] Particle spam (count without a role)
- [ ] Impressive only because it is huge
- [ ] Technically functional but artistically inferior
- [ ] Unverified asset ids or missing dependencies
- [ ] A complex reference recreated with an oversimplified substitute
- [ ] A reference's look rebuilt (same silhouette, motion and timing with other colours or textures) instead of an
      effect designed for this brief's use
- [ ] An effect that plays identically whatever happened (no reaction to hit or miss, charge, radius, surface,
      movement or state where the brief has such a variable)
- [ ] Weight out of proportion to use (a basic attack staged like an ultimate; opaque layers that hide the wearer)
- [ ] An object where the references are light: opaque, hard-edged, mid-value shapes with no white-hot cores and
      nothing visible through them
- [ ] A code-made texture carrying a hero layer where the catalogue of place textures has a better one
- [ ] A use constraint solved by stripping the effect (an aura moved behind the head to keep the view clear, a floor
      disc shrunk to nothing to avoid a hit-area look) instead of inside the genre's look (see-through layers,
      dense mass low and close to the body)
- [ ] The odd one out for quality in a line-up with the category's references
- [ ] (1.2.0) An own drawn hero texture where the reference library has one for that shape (`craft/README.md` rule 1)
- [ ] (1.2.0) Big flat billboards or ground decals as the main body of the effect: the "PNG / drawn" look
      (`craft/anti-patterns.md`)
- [ ] (1.2.0) A layer stack built without a recipe start: no row of the layer table names the `craft/recipes/` layer
      or reference layer it began from
- [ ] (1.2.0) Judging or scoring from stills only: no real-time film beside the closest demo and reference
      (`craft/self-review.md`)
- [ ] (1.2.0) Colour-inversion or full-screen negative frames, unless the user asked for them
- [ ] (1.2.0) A camera that eases to a stop at every key (stop-start); paths must keep their speed through keys
      (`craft/cinematics.md` section 3.1)
- [ ] (1.3.0) A first version shown to the user without one of the bar's seven qualities (`craft/the-bar.md`
      section 2), or a question to the user asking which of them to add
- [ ] (1.3.0) A film sent to the user that is not landscape 1080p60 (unless asked), or a TikTok copy that is not
      HLG, or files over the phone limits (`craft/the-bar.md` section 5)

Any ticked box blocks the handoff. Do not lower the standard because a technique is hard; investigate and improve.

## 7. Mandatory review and improvement loop

- **Matched captures.** Before and after are filmed with the same `spec` (centre, radius, frame, isolate) and the same
  passes (view, dist, slow, backdrop, fov); only the batch id changes. Compare cells at the same effect time.
- **At least one evidence-driven revision** per effect beyond the primary-shape study: a weakness seen in a sheet,
  its cause, the change, and the same moment before and after (`templates/revision-log.md`). Keep the most informative
  failures; add them to `references/lessons-learned.md` (section "From the demos").
- **Repeat and cleanup checks** every round that changes timing or structure: replay while playing, 5 overlapping plays,
  cancel mid-effect, quality 1, and after it ends `Kit.activeMeshes() == 0` and `#workspace.VFXKit_Live:GetChildren() == 0`;
  persistent effects: start, stop, restart. Moving projectiles: launch, travel, impact, trail end.
- **Diagnose before fixing** with `references/troubleshooting.md`: if a slash is flat, check geometry, texture,
  orientation and layering; if an explosion lacks impact, check anticipation, expansion speed, contrast, secondary bursts;
  if an aura is generic, check silhouette, circulation, motif; if a projectile is weak, check speed cues, streaks, core,
  impact hand-off; if cluttered, check hierarchy and delete; if cheap, check textures, geometry, easing, composition.
- Record every successful fix as a reusable lesson.

## 8. Scoring rule

- **No score before the in-motion review.** Run `craft/self-review.md` first: a real-time film, ours beside the closest
  demo and the closest reference at matched camera and scale, light and dark backdrops, and the Storm Eye's film
  (`craft/the-bar.md`). Write the answer to "same level
  as the demos?", argued from the film. A "no" is another round, not a number. Scores from stills alone are void.
- Use `evaluation/rubric.md` (8 criteria, 100 points, target 90+). Fill `templates/scorecard.md`.
- Score only what the captures show. A criterion with no supporting capture stays **unscored**; report the verified
  subtotal and its available weight ("71 / 75 verified, 25 unscored"). No 90/100 pass until every weighted criterion
  is supported.
- Every score cites the comparison reference (key + sheet path), its playback status (original playback / reconstructed
  preview), and our sheet path.
- List where the reference is still better. If the effect scores high but looks inferior side by side, it is not done.
- **Line-up gate.** A score is a claim; the pair and line-up boards are the evidence. If ours is the odd one out for
  quality in the line-up, the total cannot exceed 70 whatever the criteria add up to, and no criterion scores above
  what the pair board supports. (The rejected aura in `references/lessons-learned.md` was self-scored 66, 73 and
  "about 80" across three rounds while its pair sheets showed a leaf headdress beside glowing auras.)
- Fill the scorecard's fit-to-use block. An effect that matches the reference's quality but does not fit its job (fails
  the swap test, hides what the player must see, ignores a variable the brief names) is not done either; the rubric
  caps marked "use" apply.
- Never inflate. A score that the next reviewer cannot reproduce from the cited sheets is wrong.

## 9. Handoff rule

Hand off only with `templates/handoff.md` filled: the playable effect and how to trigger, replay and reset it; source
package revision (this file's version line and the runtime `Kit.VERSION`) and every input (brief, asset ids, reference
pack textures); design decisions with reasons; before/after evidence (sheet paths); the scorecard; and the guidance you
needed but could not find in this package. Add an inventory entry (`templates/inventory-entry.json`). Every film that
goes to the user is a delivery film (`craft/the-bar.md` section 5).

## 10. Honesty rules

- Never invent asset ids, numbers, timings or test results. Unknown = "not established". Untested = "untested".
- Keep authored (instance data), observed (a sheet) and inferred (your reasoning) apart, and label them.
- State what was not verified: other accounts, mobile devices, other lighting, server-side playback, real gameplay
  load. A reconstructed preview is not original playback.
- Cite sheets by path; cite only files that exist. Times come from sheet labels (screen clock exact to about 0.02 s,
  recorder clock to about 0.05 s); never read times by seeking a variable-frame-rate video by frame index.
- If a tool, permission or asset blocks a check, write down the exact limitation and finish the independent work.

## 11. Runtime facts worth knowing before you build

- Cue semantics: after `EmitDelay`, `EmitDuration > 0` enables the emitter for that window at its `Rate`; otherwise
  `Emit(EmitCount or 1)`. `Tier` 1..3 filters by quality; `Kit.tierScale = {0.45, 0.7, 1}` scales counts and rates.
- `Kit.play(root, { speed = 0.25 })` slows the schedule and the particles (TimeScale) for review; mesh elements follow
  the same speed. Camera feel and `VFXAnim` clips must be given the same speed by your code.
- Mesh surfaces come in two kinds, and picking the wrong one is the commonest mesh mistake
  (`references/mesh-vfx.md` section 3, boards in `testing/mesh-technique-tests.md`):
  - `Kit.decal`: the MeshPart stays invisible (`Alpha = 1`) and a Decal carries the look. A Decal **ignores the mesh
    UVs**: it is a flat projection through one bounding-box face, cut out by the mesh. Use it for square drawings
    (rings, sigils, magic circles) on `disc_planar`. It stacks (`ZIndex`: a dark Decal under a bright one keeps the
    shape on a bright sky), slides (`Scroll`) and glows only with an emissive mask (`Emissive` 5..20).
  - `Kit.surface`: a SurfaceAppearance, which **follows the mesh UVs**. Use it for a strip around a ring, along a
    crescent, over a dome or a tube. One per mesh, Edit-mode build only, no scroll (move the mesh: `Spin`), lit like a
    part (give it `Emissive`).
  - Neon, `MeshPart.TextureID` and ForceField are not substitutes (lessons-learned).
- Engine properties the references rely on: flipbooks (`Flipbook`, `FlipMode`, `FlipFps`), `Squash`, `Orientation`
  (`VelocityParallel` for streaks, `VelocityPerpendicular` for flat ground / cut-plane sprites), negative
  `LightEmission` (down to -5) for dark ink, `ZOffset` for depth order, `LockedToPart`, `Drag`, `Shape*`.
- Crescent meshes bulge toward the pivot's LookVector (-Z); dome and spike pivots sit on their base; most kit meshes
  are 2 units wide (`Scale 6` = 12 studs).
