# Clean-place verification and performance measurement

Two questions: does the effect work in a place that has only this package (not just in the place it was made in), and
what does it cost when it plays alone, repeated and overlapping. Budgets and optimisation techniques are in
`references/performance.md`; this file is the procedure and what the tools really measure.

## 1. Clean-place install

1. New place from the Studio **Baseplate** template (its lighting is the package's reference lighting: Bloom
   Intensity 1, Size 24, Threshold 2). From a script (Windows, 1.1.0): `testing/clean_place/new_clean_place.ps1 -Name
   <name> -Dir <folder>` writes an empty local place file and opens it in its own Studio window; then run
   `testing/clean_place/clean_place_setup.luau` in it (Edit mode) for the template's baseplate, spawn, sky and
   lighting numbers, and save. (Both were used in the lab on 2026-12-05 for the blind trial's place and the
   verification place; from the package copy only the file-writing step was run again.)
   Record the Studio version and who owns the place. A local, unpublished place has **no owner**
   (`game.CreatorId == 0`): write "local place, Studio account <name>", not an owner. `Lighting.Technology` cannot be
   read by a script: read it in the Properties panel or in the place file (`<token name="Technology">`, 4 = Future)
   and write it down with the Bloom numbers.
2. Install (SKILL.md section 3): drag `assets/VFXSkillRuntime.rbxm` in, then `VFXInstall.all(false, folder)`. Keep
   the printed output.
3. `print(require(game.ReplicatedStorage.VFXSkill.VFXInstall).verify())`: every module "ok", "meshes: all present",
   "katana: present".
4. Play, client: `return require(game.ReplicatedStorage.VFXSkill.Testing.KitSelfTest).run()` -> the first line reads
   "VFXKit 1.1.0 self test: N checks, 0 failed". **N depends on what the place holds**: 122 with the test stage built
   (step 5) and the starter templates in `VFXSkill.Templates`; 118 with the templates and no stage (measured, pass
   2b; pass 2a had 117 and 113: `Workspace.VFXDemoStage` taken out on the client, one "skip" line for the PersistentEffect skin checks); fewer
   again without the templates, and then the report carries one
   "skip" line per group it could not run (kit 1.0.0: 104 with the stage, 100 without, which the 1.0.0 texts did
   not say). The pass rule is "0 failed" plus "every skip line explained", not a fixed N. The run takes about 25 s:
   from `execute_luau` start it in a `task.spawn` and fetch the report with a second call. The self test builds
   `TEMPLATE-*` effects in `VFXSkill.Effects` and leaves them for the session, and its own probe prints one kit
   warning (Trail "AxisProbe" on `caustic_strip`); the report says both in its last lines.
   The self test measures instances, pooling, enabled flags, mesh state, timing, camera state; it cannot see particles
   (film `KitSelfTest.spawnOnce()` for that).
5. Install the effect module (through the runtime model's `Demos` folder, or your game's own module) and any rig or stage
   it needs. Write down every extra step: each one is a portability dependency for the handoff.
   The test stage, Edit mode: `require(VFXSkill.Demos.DemoStage).build({ katana = VFXSkill.Props.Katana })`. The bare
   `DemoStage.build()` gives a caster **without** a katana, and an effect that reads the blade attachments then fails
   on a nil index (found by the clean-place check of the slash demo, 2026-12-05). A stage that already stands gets a
   missing katana from the same call; nothing else on it is changed.
   Script-driven checks call the modules (`require(VFXSkill.Demos.<Module>)`): the runner's `_G.VFXDemo` is not
   reachable from `execute_luau`, which has a `_G` of its own.
6. Film the standard pass list (`testing/capture-workflow.md`) in the clean place and compare with the sheets from the
   authoring place at the same passes.

### Dependency checks (record each as "resolves in clean place: yes / no / untested")
| Dependency | How to check | Pass |
|---|---|---|
| Runtime modules | `VFXInstall.verify()` | all "ok" |
| Mesh templates | `VFXInstall.verify()`; `Kit.mesh` errors when a template is missing | all present |
| Textures | film a `close` pass on the light backdrop: every layer shows its shape; optionally preload with **instances** (snippet below) | no empty sprites, no failures |
| Animations | `VFXAnim` clips are code (no asset); published AnimationTracks must be owned by the place's owner or group | clip plays in the `player` pass |
| Attachments and pivots | `side` and `top` passes: carriers at the reach or contact point, crescents bulging the authored way (-Z of the pivot), domes and spikes on their base | matches the authoring place |
| Lighting | compare the `wide` place pass with the authoring place; note Bloom and time of day | same read |
| Ownership | install and textures work under the account that will ship the game; list who made each texture id (`MarketplaceService:GetProductInfo(id).Creator`): reference-pack ids belong to other users and groups (SKILL.md section 3, "Whose the ids are") | yes, or re-upload what is yours to re-upload; the rest named in the handoff |

Texture preload by instance (the string form gave false failures, `references/lessons-learned.md` L4). Tested in the
clean-place check of the five demos, 2026-12-05: one callback per instance that has a texture, status `Success`.
The snippet below was run again exactly as printed (1.1.0 pass 2a, Play, client, `<KEY>` = `DEMO-AURA`): it returns
"no status other than Success (140 instances, 135 callbacks)"; with the `Effects` folder as `root`: 916 instances,
911 callbacks, 0.25 s.
`root` is the built template, or the Folder of templates: an effect built by this kit keeps them in
`ReplicatedStorage.VFXSkill.Effects["<KEY>"]` (a module's `build()` does not have to return them).
```lua
local CP = game:GetService("ContentProvider")
local root = game.ReplicatedStorage.VFXSkill.Effects["<KEY>"]
local list, bad, calls = {}, {}, 0
for _, d in ipairs(root:GetDescendants()) do
	if d:IsA("ParticleEmitter") or d:IsA("Beam") or d:IsA("Trail") or d:IsA("Decal") then table.insert(list, d) end
end
CP:PreloadAsync(list, function(id, status)
	calls += 1
	if status ~= Enum.AssetFetchStatus.Success then table.insert(bad, id .. " " .. status.Name) end
end)
return (#bad == 0 and "no status other than Success" or table.concat(bad, "\n")) .. string.format(" (%d instances, %d callbacks)", #list, calls)
```
Pass rule: **no status other than Success.** "Callbacks = instances" is not the rule: an emitter with an empty
`Texture` gives no callback (the aura's main template: 140 instances, 5 of them with an empty `Texture`, 135
callbacks, all Success; the clean-place check counted 149 and 144 over its root). The slash, explosion, orb and
projectile templates gave one callback per instance (171, 157, 83, 208).
A preload result never replaces the filmed check.

Keep "resolves in the authoring place" and "resolves in the clean place" as separate observations; only the second
supports a portability claim.

## 2. What the measurement tools actually measure

### `Kit.estimate(root, quality?)` (static, no playback)
- Counts emitters, beams, trails, lights, mesh elements (`MeshFx` parts), decals and unique texture ids under `root`.
- `burstParticles`: sum of `EmitCount` over burst emitters (no `EmitDuration`, not looping).
- `peakParticles`: bursts + `Rate x Lifetime.Max` for loop or enabled emitters + `Rate x min(EmitDuration, Lifetime.Max)`
  for windows. It assumes **every layer alive at once** and uses the longest lifetime: an upper bound, not a live count.
- `screenArea`: sum over emitters of particles x (largest size keypoint + envelope)^2, in studs^2. An **overdraw proxy**:
  it ignores camera distance, transparency, Squash, beams, trails and mesh decals.
- `maxLifetime`: longest emitter lifetime.
- Without `quality` it reports every layer at full count (quality 3). With `quality` 1..3 it leaves out layers whose
  `Tier` is above that level (counted in `skipped`) and multiplies particle counts by `Kit.tierScale[quality]`, so
  `Kit.estimate(root, 1)` is the static cost of the low-quality profile. It ignores the speed of playback.
- **Module-driven templates (1.1.0).** A layer with a `Tier` above 3 is fired by no quality level: the module drives
  it itself (the orb demo marks all 94 cue layers of its main template `Tier = 9` and sets their rates from the
  charge). 1.0.0 reported such a template as zeros and "skipped 94" with no reason. Now `moduleDriven` counts those
  layers and `note` says that they are in no field of the estimate. The kit cannot count them: the template holds no
  steady numbers. Such a module ships an estimate of its own that runs its driver and counts what is on
  (`DemoOrb.estimate(quality?, charge?)`, `examples/DemoOrb.md`, "Budget"); quote that in the handoff, with
  `Kit.estimate` for its cue-played templates. Self-test: "estimate reports Tier > 3 layers as moduleDriven and says
  so"; `evidence/tests/KIT11/README.md`.
- A quality level lowers what fires, **not the instance count**: every layer is in every clone
  (`references/performance.md` section 6).
- It sees one root. An effect that clones a second template many times at start (an aura with one skin cell per
  limb: 14 cells on an R15 rig) costs `estimate(main) + cells x estimate(cell)`; add it by hand and say so in the
  handoff (template rework: the persistent scaffold's cells add about 196 particles at quality 3 that the main
  template's estimate does not show).

### `VFXCapture.stress(play, n, interval, settle, roots, opts?)` (Play, client)
- Calls `play({ index = i })` n times, `interval` seconds apart, then waits `settle` seconds.
- Counts **instances** under `roots` (default the whole `workspace`): all descendants, emitters, enabled emitters, beams,
  trails, lights. **Particles are not counted** (Luau cannot read live particle counts).
- `before`, `peak`, `after`. **1.1.0:** `peak` is the highest count at a trigger or at a sample taken every
  `opts.sample` seconds (default 0.1) while the effect plays and settles; `peakAt` is its time after the first
  trigger. 1.0.0 counted at the triggers only, so one cast reported `peak = before` (slash +0 against a real +207,
  projectile +11 against +290; the 1.1.0 tool on the same casts: before 801, peak 1008 and 1091, that is +207 and
  +290). The old number is kept as
  `peakAtTriggers`; `opts.sample = false` gives the 1.0.0 behaviour. A sample walks every root (`sampleMs` says what
  one cost): with thousands of instances under `roots` pass the effect's own folders, or take frame times from a
  run with `sample = false`. Still a sampled value: a spike shorter than the sample step can be missed.
- **The frame rate the run must be read against (1.1.0).** The result carries `baseline` (`frames`, `frameMsP50`,
  `frameMsP95`, `fps`, `cap`), measured for `opts.baseline` seconds (default 0.5, 0 = none) before the first trigger
  in the same call, and `fps` / `cap` of the run itself. `cap` is the frame cap the median sits on (30, 60, 120, 144,
  165 or 240 within 4 %; nil = uncapped). The cap differs between Play sessions (the trial's builder saw 240 and 60 on
  one PC) and two clean-place cases left the 60 cap inside a run.
  `capChanged = true` means the run's cap is not its baseline's. Read `cap` before you throw the run away (pass 2a,
  measured with a stand-in, because a script may not move the real cap: reading or writing
  `UserGameSettings.FramerateCap` stops with "lacking capability RobloxScript"). 20 ms of work added to every frame
  from the trigger on, inside one `stress` call: baseline 60.1 fps, cap 60; run p50 33.3 ms, 30.0 fps, `cap = 30`,
  `capChanged = true`. That is the case the field was made for: the run sits on another plateau, its frame times
  say nothing about the effect, repeat it. 10 ms added instead: run p50 21.7 ms, 46 fps, `cap = nil`,
  `capChanged = true` as well. Here the run did not change caps, it fell off the cap: with `cap = nil` the frame
  times are the load itself and are the result. So: `capChanged` with a number in `cap` = repeat; `capChanged` with
  `cap = nil` after a capped baseline = the effect (or something else in that run) costs more than a frame.
  Compare frame times only between runs of one session with the same cap, and write the cap beside every number.
- Frame times: every `RenderStepped` delta during the run and the settle, in ms: `frameMsAvg`, `frameMsP50`,
  `frameMsP95`, `frameMsMax`, `frames`. Measured inside Studio Play on this machine: includes Studio's own overhead;
  not a device measurement.
- Memory: `Stats:GetTotalMemoryUsageMb()` before and after (whole process, noisy; a trend, not a leak proof).
- `leakedInstances = after.instances - before.instances`; `leftEnabled = after.enabledEmitters - before.enabledEmitters`.
  Pooled clones that went back to the pool are unparented, so they do not count as leaks.
- Anything else that changes in the Workspace during the run is counted too: isolate the test (pass `roots`, or test
  away from other moving content).

### `VFXCapture.baseline(seconds)`
- Frame times (`RenderStepped`, ms: avg, p95, max) with nothing playing, and since 1.1.0 `fps` and `cap` as in
  `stress`. Run it right before `stress` under the same camera and window, and report both.

### Runtime counters
- `Kit.activeMeshes()`: mesh elements being animated right now (0 after every effect).
- `#workspace.VFXKit_Live:GetChildren()`: pooled clones in use (0 after every effect).

### Not covered by the package
GPU time, real particle counts, overdraw in pixels, mobile hardware. Studio's own tools (Stats panel, MicroProfiler)
can show render cost; their use is not documented or tested in v0. Say "not measured" for these.

## 3. Measurement plan per representative effect

Run each line after `baseline(3)`, same camera view (the `wide` view of the capture spec), same window size:

| Case | Call | Settle |
|---|---|---|
| Single cast | `stress(play, 1, 0, dur + 0.5)` | effect duration + 0.5 s |
| Repeated burst | `stress(play, 5, dur + 0.2, dur + 0.5)` | |
| Overlapping burst | `stress(play, 5, 0.25, dur + 0.5)` | |
| Many at once | `stress(play, 10, 0.05, dur + 0.5)` (the brief's maximum simultaneous count if given) | |
| Persistent | start N copies (one per character), `baseline` while running, then stop all and check `after` | longest tail |

Record for each: conditions (Studio version, machine, window size, graphics quality, place, quality level 1-3,
simultaneous count), `Kit.estimate` of the template, the stress table (before / peak / after, frame ms avg / p95 /
max against the baseline), `leakedInstances`, `leftEnabled`. A clean result: `after` equals `before`, `leftEnabled == 0`,
`Kit.activeMeshes() == 0`, `VFXKit_Live` empty.

**How long to settle.** `settle` must cover the effect's cleanup, not what is visible. A persistent effect's soft
stop keeps its instances for its tail: the aura demo is dark after 1.65 to 1.84 s but removes its 285 instances
2.28 s after `Stop()` (2.08 s at quality 1; divided by `opts.speed`), so its leak check waits 2.4 s
(`examples/DemoAura.md`, "Stop and cleanup times"). State the cleanup time of your own effect in its page: a check
that waits "the effect's duration" reports a leak that is not one. Layers a module keeps on a rig on purpose (the
slash demo's five blade layers per caster) are counted as leaked by a stress run with new casters: name them, and
give the module a way to strip them.

Compare with the reference budgets for the category (`references/performance.md`; for scale: CHARA-SLASH1 48 layers
and 77 burst particles per hit; LOVE-SKILL 292 layers and 824 burst particles; persistent auras 400-900 live particles,
estimated as Rate x mean lifetime).

## 4. Low-quality profile and distance

- Package quality levels: `Kit.quality = 1` (global) or `opts.quality = 1` per play: only `Tier = 1` layers fire, and
  counts and rates are multiplied by `Kit.tierScale[1] = 0.45` (0.7 at quality 2).
- Test: film pass 11 (`quality = 1`) and run the stress cases at quality 1. Pass = the primary silhouette, the action cue
  and the impact still read; only detail dropped. If not, move the missing layer to `Tier = 1` and cut elsewhere.
- Roblox's own graphics quality setting and mobile hardware: not measured in v0. Studio's device emulator changes screen
  size and input, not GPU power; do not report it as a mobile performance test.
- Distance-based reduction is not built into the kit. Pattern (untested): before `play`, measure the camera distance to
  the effect and pass `quality = 2` beyond about 60 studs and `quality = 1` beyond about 120 studs (the ORB's detail
  layers already drop out from 60 studs on and only core and dark ring remain at 120, `references/studies/orb_study.md`
  section 3). Tune the thresholds on your own distance passes.
- Keep cosmetic playback on clients; gameplay (damage, hit detection) runs elsewhere and only sends the cue.
