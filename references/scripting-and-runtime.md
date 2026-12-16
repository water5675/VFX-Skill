# Scripting and runtime: how the references are driven, and how to drive ours

Answers BRIEF section 4 "Scripting and animation". Part 1 is what the references and the VFX Studio plugin actually do
(source read in `dumps/scripts/` and the plugin dump `dumps/plugin_135581141962270/`, attribute counts from the census
of the reference dumps, lab script `tools/census_vfx.py`). Part 2 is the runtime of this package (`scripts/VFXKit.luau`,
`VFXAnim.luau`, `VFXInstall.luau`, `VFXAssets.luau`). Code marked **tested** mirrors `testing/KitSelfTest.luau`
(83 checks, run on the client in Play, 0 failed per `../SKILL.md`); code marked **sketch** uses only functions and keys that
exist in the source but has not been run as written. Timing rules for animation: `animation-and-timing.md`.

## Part 1. What the references do

### 1.1 Cue attributes and their meaning

| Attribute (count on nodes) | Meaning | Status |
|---|---|---|
| `EmitDelay` (1,038) | seconds after the cue before the layer fires | confirmed: plugin code waits EmitDelay |
| `EmitCount` (1,573) | particles for a burst: `Emit(EmitCount or 1)` | confirmed: plugin code |
| `EmitDuration` (865) | > 0: enable the emitter for that window at its authored `Rate` instead of a burst | confirmed: plugin code |
| `TimeScale_Start/End/Duration` (141 / 141 / 342) | VFX Studio editor data; no runtime code in the dumps reads them | unresolved |
| `SMOOTHSEQUENCE_Size` (204), `Size_Curve` (36), `Transparency_Curve` (54), `Size_End` (36) | editor curve data | unresolved |
| `_vfxEditorScale` (8), `_vfxEditorGraphSize` | editor scale and graph state | unresolved (editor only, assumption) |
| `EmitType` (58), `Amount` (30), `BaseEmitCount` (6), `BaseRate` (6), `phase` (5), `hakiColor` (2), `AuraInstance` (4), `_v` (3) | not read by any reference script or by the plugin code we have | unresolved |
| `bakedAnimationTrack` (15), `WorldCFrame` (41) | stored data; no reader found | unresolved |

Plugin (VFX Studio, asset 135581141962270) facts, confirmed from its code:
- Emitter cue: wait `EmitDelay`; then `EmitDuration > 0` -> `Enabled = true` for the window (authored Rate), else
  `Emit(EmitCount or 1)`.
- Beams: the generated code clones the beam per trigger and enables it for the duration, or 0.03 s by default.
- Sounds: `Play()` after `EmitDelay`.
- The plugin has a TweenExecutor (TweenInfo, EasingStyle, part Size scaling), but no reference uses it at runtime.
- Its default "EmitVFXv2" script runs both the window and the burst branch, loops with `VFXDuration` 1, and reads `Delay`
  (not `EmitDelay`) on Sounds. Treat that template as a preview tool, not the authored semantics.

Contradiction to respect: MAINEXP's own script calls `Emit(GetAttribute("EmitCount"))` and ignores `EmitDelay`, so the
same attributes mean different things under different drivers (A, `dumps/scripts/MainExplosion/27_Script.lua`).

### 1.2 Drivers found in the references

| Key | Script (run context) | What it does |
|---|---|---|
| MAINEXP | `Script` (Legacy) | `while wait(3.3) do` every emitter `Emit(EmitCount)`; no delays |
| CARNAGE | 8 `emitscript` (RunContext Client) | `Emit(n)` per attachment then `task.wait(rate)`: Main[1] emits 2, 10, 2, 200 every 8 s; Main[2] 2, 3, 10, 200 every 5 s; with `Sound:Play()` |
| CARNAGE | 2 `MoveScript` (Client) | Heartbeat; `t = tick() * speed`; moves the attachment on a vertical circle in HRP-local X/Y; amplitude 6 (phase pi/2) and 8 (phase 0) |
| CARNAGE | `Spinning` Script (Client) | `Orientation += (0, 3, 0)` then `task.wait()`: 3 degrees per frame, so speed follows frame rate |
| TRAIL-1..9 | `Script` (Legacy) x9 | Heartbeat; `angle += 3 * dt`; carrier on a 15-stud circle (45 studs/s); sets Position only |
| R6-AURA | `Anim` (Legacy) | Animator:LoadAnimation idle, `Looped = true` |
| KING-AURA | `Animation` (Legacy) | idle track, `Looped = true` |
| GALACTIC-AURA | `IdleAnimationScript`, `OrbAnimationScript` (Legacy) | idle at speed 0.9 with a "play instantly" helper (AdjustSpeed 2, TimePosition 0, Play with fade 0, AdjustSpeed 0.9) and a DidLoop reset; the orbiting parts are moved by a second looped animation at speed 0.2 |
| AQUA-AURA | `Script` (Legacy) | same idle helper as GALACTIC-AURA |
| CHARA-*, LOVE-SKILL, ICE-BARRAGE, ARZIE-*, JOYBOY, VOIDSTORM, FIREBALL, ORB | none | the cue is fired by whoever uses them (lab harness, plugin semantics) |

What is absent (confirmed by search of the dumps): no TweenService use, no animation markers, no pooling, no cleanup code,
no RemoteEvents, no attribute readers beyond `EmitCount`. Transparency and size animation live entirely in particle
sequences; mesh scaling and rotation are not used (no mesh VFX, `mesh-vfx.md`). The only frame-synchronised timing is
the reconstructed CHARA-COMBO cue: SlashOne at 0.467 s and the second slash at 1.033 s of the rig animation (O,
`evidence/ref/CHARA-COMBO/s06_pose_t_0_467_top.jpg`, `s06_pose_t_1_033_top.jpg`, `modelchara-analysis.md`).

Consequences (I): the references are libraries of authored layers, not runtime systems. Everything a game needs around
them (trigger on a hit, follow a character, clean up, pool, scale for quality) has to come from our runtime.

Preview caveat: unanchored carriers (LOVE-SKILL, VOIDSTORM `MainDebris3`, FIREBALL, ICE-BARRAGE parts, CHARA, ARZIE-*)
fall out of the world in Play; the lab filmed anchored duplicates ("Reconstructed preview observed"). Anchor carriers or
weld them to something anchored.

## Part 2. The package runtime

### 2.1 Install (Studio edit mode, no HttpService)

First install and every update: drag the package file `assets/VFXSkillRuntime.rbxm` into Studio, then run in the
command bar:

```lua
local f = workspace:FindFirstChild("VFXSkillRuntime", true) or game.ReplicatedStorage:FindFirstChild("VFXSkillRuntime", true)
print(require(f.VFXInstall:Clone()).all(false, f))
```

`all(force, from)` takes the dragged-in folder or the id of a runtime Model asset you uploaded yourself. Check:
`VFXInstall.verify()`.
`VFXInstall.content(force)` loads the mesh kit (model 95647178999302, 26 templates) into `VFXSkill.Meshes` and the katana
(77212291340067) into `VFXSkill.Props`, and fixes pivots (`mesh-vfx.md` section 7). Asset ids live in `VFXAssets`
(`A.T.<texture>` errors on a typo; `A.mesh`, `A.models`). Ids belong to the uploading account; see `texture-design.md`
section 7 for re-uploading under the shipping account.

### 2.2 Authoring an effect as code

Build each effect in a module function that returns a template (`Kit.root` Model with an invisible PrimaryPart).
Layers carry the cue attributes (same names as the references):

| Spec key | Attribute | Effect in `Kit.play` |
|---|---|---|
| `Delay` | `EmitDelay` | wait before the layer fires |
| `Count` | `EmitCount` | burst size x `Kit.tierScale[quality]` x `opts.scale` (at least 1). `opts.scale` multiplies **counts and rates, not size**: to make an effect bigger use `Kit.rescale` on the template |
| `Duration` | `EmitDuration` | emitter window at Rate x scale; beam / trail enabled window; mesh time visible |
| `Tier` | `Tier` | 1 always, 2 medium and high, 3 high only |
| `Loop` | `Loop` | skipped by `play`; started by `Kit.loop`. With `Delay`, the layer starts that long after `Kit.loop` is called (staged startup); stopped before its Delay it never starts (self-test) |
| `Outro` | `Outro` | fired when a loop stops |
| `Role` | `Role` | documentation ("primary", "accent", "residue") |
| Beams `WidthIn` / `WidthOut` | same | width tweens open (Quad Out) and closed (Quad In); a `Loop` beam opens over `WidthIn` when the loop starts and closes over `WidthOut` on a soft `Stop()` |
| Lights `Peak`, `In`, `Hold`, `Out` | same | brightness envelope (Quad Out) |
| Meshes `FadeIn`, `FadeOut`, `Scale0`, `Scale1`, `Ease`, `Spin`, `Drift`, `Gravity`, `Pulse` | same | stepped per frame (`mesh-vfx.md`) |
| Mesh texture: `Kit.decal` (flat projection, ignores the mesh UVs) or `Kit.surface` (SurfaceAppearance, follows the UVs, Edit-mode build) | `Alpha`, `ScrollU` / `ScrollV` on decals | shown and faded with the mesh element (`mesh-vfx.md` sections 3 and 4) |

The kit's semantics match the plugin's confirmed branch (window or burst, never both). `Kit.duration(root)` is the
authored end (last delay + window or lifetime); `Kit.plan` caches it, `Kit.invalidate(root)` clears the cache after edits.

Mesh elements skip property writes whose value did not change since the last frame: size and pivot offset while the scale
holds, the pose while nothing moved, transparency while the fade holds. With many elements alive the writes were the
cost. The effect on the explosion's quality-3 number is being measured in round 4; until then the gain is not
quantified (`performance.md`).

A `--` comment inside a one-line spec table hides every key after it (it happened twice: a beam's four values in round
3, an emitter's `Size` in round 4). Put comments on their own line. `Kit.emitter` now warns when `Size` or `Life` is
missing.

### 2.3 Playing

| Call | Use |
|---|---|
| `Kit.play(root, {scale, quality, speed, onDone})` -> `{duration, done, Cancel(self, hard)}` | fire every non-loop cue of an instance you own |
| `Kit.spawn(template, cf, {parent, weldTo, scale, quality, speed, onDone})` -> `{instance, duration, inner, Cancel}` | pooled clone, placed, played, returned to the pool; `weldTo` welds every carrier part (`Kit.weld`) |
| `Kit.weld(inst, part)` -> `unweld()` | make a placed instance follow a part (a `Kit.loop` aura on a character); the welds are removed and the carriers anchored again by `unweld()`, or by themselves when the part is destroyed |
| `Kit.loop(root, {quality, scale, intro, speed, onDone})` -> `{Stop(self, hard)}` | persistent effects; Stop fires Outro layers, onDone after the tail. `Stop(true)` ends everything now, also when called during the outro; `onDone` is called exactly once on every path (self-test). `speed` above 1 only shortens the schedule: `ParticleEmitter.TimeScale` cannot exceed 1. `speed` below 1 is slow-motion review: intro, loop particles, beam scroll, mesh elements, fades and the outro all slow down (self-test) |
| `Kit.prewarm(template, n)` | clone n copies and cache their plans before the first cast |
| `Kit.preload(...)` -> number of textures | instances as varargs or one list: loads the textures of every ParticleEmitter, Beam, Trail, Decal, Texture and every `Kit.surface` under them through temporary Decals with `ContentProvider:PreloadAsync`; yields. `PreloadAsync` on the instances themselves does not load SurfaceAppearance maps, so without it the first play can draw a mesh untextured. A surface mesh can still draw untextured on the first play of a session after it ran (explosion dome, round 3): play the effect once before filming, or once out of the player's view while loading; an off-screen warm-up was not tested. `VFXCapture.film` uses it before the slate (self-test "preload finds every texture of the effect") |
| `Kit.liveCurve(root, quality?, dt?)` -> `{ peak, peakTime, curve, loopSteady, quality }` | expected number of live particles over time from the cue data; `peakTime` is the time of its peak; tighter than `Kit.estimate(...).peakParticles`; a model, not a measurement (`performance.md`) |
| `Kit.timeline():at(t, fn):play({speed})` -> `{Cancel}` | a scripted sequence of cues and calls |
| `Kit.syncToTrack(track, {{t, fn(lateBy)}}, {keep})` -> Heartbeat connection | cues by AnimationTrack time; survives speed changes, hit-stop and loops |
| `Kit.bindMarkers(track, {Marker = fn})` -> connections | cues from published animation markers |

Speed: `speed < 1` also sets every emitter's TimeScale (slow-motion review) and multiplies each beam's `TextureSpeed`
(beam textures slow down too), restoring both at the end and on cancel (self-tests "speed 0.5 slows the beam texture",
"slow motion restores the beam texture speed"); `speed > 1`
only compresses the schedule, particles keep their authored speed. For a faster variant, build it with `Kit.retime(root,
k < 1)` instead. `Kit.loop` follows the same rule since 1.1.0 pass 2b: above 1 its start delays, fades, outro cues and
the wait before `onDone` (tail / speed) run faster and its particles do not, so a soft-stopped stage loop no longer
holds a fast-forwarded cast for its whole real tail (before, a loop played any speed above 1 at 1; self-test "a soft
stop at speed 4 ends after tail / 4"). What is still alive when `onDone` fires is cut: a fast-forward for tests.

Tested (KitSelfTest: spawn, pool, overlap, hard cancel, slow motion):

```lua
local h = Kit.spawn(T.template(), T.ORIGIN, { onDone = function() doneAt = os.clock() end })
-- onDone fires near Kit.duration (0.9 s here); the clone goes back to the pool; VFXKit_Live is empty afterwards
for i = 1, 5 do Kit.spawn(T.template(), T.ORIGIN * CFrame.new(i * 3 - 9, 0, 0)); task.wait(0.05) end -- 5 instances
local h3 = Kit.spawn(T.template(), T.ORIGIN); task.wait(0.15); h3:Cancel(true) -- window off, mesh hidden, beam reset
Kit.spawn(T.template(), T.ORIGIN, { speed = 0.5 }) -- TimeScale 0.5, duration doubled, TimeScale restored
local lh = Kit.loop(loopFx, { onDone = function() loopDone = true end }); task.wait(0.6); lh:Stop()
```

Sketch (melee cue from an AnimationTrack, the CHARA cue times as an example):

```lua
local track = animator:LoadAnimation(slashAnim)
Kit.syncToTrack(track, {
	{ t = 0.467, fn = function(lateBy) Kit.spawn(SlashFx, bladeCF(), { quality = q }) end },
	{ t = 1.033, fn = function(lateBy) Kit.spawn(Slash2Fx, bladeCF(), { quality = q }) end },
})
track:Play()
```

`lateBy` is how far the clock already passed the cue (a frame or more at low frame rates); subtract it from the first
delay if exact sync matters. With published animations prefer markers (`Kit.bindMarkers`); without markers use
`syncToTrack`. For lab review with unpublished clips use `VFXAnim` (2.6).

### 2.4 Feel, motion and variants

| Call | Notes |
|---|---|
| `Kit.shake(mag, dur, freq = 22, rot = 0.01)` | client only (returns on the server); bound to RenderStep at Camera + 10; on a camera nobody rewrites (Scriptable, set once) the offsets do not pile up and the camera returns to its pose |
| `Kit.fovPunch(delta, tIn = 0.04, tOut = 0.3)` | client only; tested: FOV returns, and the base value is forgotten when the punch is done, so a later change by the game is respected (KitSelfTest "fovPunch returns to the current field of view, not a stale one") |
| `Kit.flash({Brightness, Contrast, Saturation, Tint, In, Out})` | client only; one `Lighting.VFXKit_Flash` ColorCorrection; tested: returns to neutral |
| `Kit.hitStop(track, dur, roots, slow = 0.05)` | for dur seconds: an AnimationTrack (or nil) is slowed, and under `roots` the particles (TimeScale) and the running mesh elements run at `slow`; then everything is restored. Not held: beam and light tweens, and cues still waiting in a `Kit.play` schedule or a `Kit.timeline` (with a 0.04 to 0.12 s stop they arrive that much early against the held layers) |
| `Kit.resetFeel()` | client only; ends every shake, returns the field of view of an active punch and clears the flash at once. Call it in an effect's `reset()` and after a hard cancel |
| `Kit.projectile({carrier, from, to or direction + range, speed = 80, arc, accel, params, spin, onStep, onHit})` | Heartbeat, swept raycast per step; tested: 40 studs at 80 studs/s arrives in 0.5 s |
| `Kit.orbit(part, centre or fn, radius, radPerSec, {phase, tilt, bob})` | Heartbeat; faces the tangent; returns the connection (disconnect it) |
| `Kit.meshFx(part, {Dur, Size0, Size1, SizeEase, Spin, Transparency, Color0, Color1, onDone})` | one-off part animation |
| `Kit.retime(root, k)` | Lifetime x k, flipbook rate / k, Rate / k, RotSpeed / k, trail Lifetime x k, beam TextureSpeed / k, timing attributes x k, Spin / Drift / Scroll / PulseHz / k, mesh Gravity / k^2; does not scale particle Speed, Acceleration or Drag |
| `Kit.rescale(root, k, opts?)` | sizes, speeds, acceleration, beam widths, curves and TextureLength, trail WidthScale, light Range, attachment positions, mesh Scale and Drift. **Not scaled by default:** `ZOffset`, carrier part positions and sizes, counts. `Kit.rescale(root, k, { zoffset = true })` (kit patch 9) also multiplies every emitter and beam `ZOffset` by k: use it when the order of layers rests on ZOffset, or the layers swap order at another size (the explosion demo's `scaledTemplate` did that by hand). Self-test: "rescale leaves ZOffset alone by default", "rescale with zoffset = true scales ZOffset with the size" |
| `Kit.retint(root, fn(Color3, inst))`, `Kit.hueShift(hue, satMul, valMul)` | recolour every sequence, decal, surface (`Color`, `EmissiveTint`) and light; `hueShift` sets an absolute hue |
| `Kit.estimate(root, quality?)` -> `{emitters, beams, trails, lights, meshes, decals, textures, burstParticles, peakParticles, maxLifetime, screenArea, quality, skipped}` | static cost; with `quality` it leaves out the layers above that tier and applies `Kit.tierScale` (print single fields: the result is a table). `root` may be a **list** (kit patch 9) for an effect that is more than one clone of one template: each entry an Instance or `{ root, count, scale }`, e.g. `Kit.estimate({ main, { limbTemplate, 14 } }, q)` for a template cloned once per limb. `count` multiplies that entry's instances and particles, `scale` its particles only (the `opts.scale` you play it with); textures are counted once; the result gains `roots`. One plain Instance gives the same numbers as before. `PersistentEffect.estimate(target, quality?)` uses it for the skin cells |

After `Kit.retime`, scale Speed and Acceleration by hand (1 / k for the same travel at longer life, as VOIDSTORM did
against LOVE-SKILL by hand, `cross-reference-studies.md`). The LOVE -> VOIDSTORM k = 2.66 is the only reference retime.

### 2.5 Cleanup, cancellation, respawn

- `Cancel(false)` (soft): stops future cues and windows, lets living particles finish; a spawned clone returns to the
  pool after the longest single layer still able to be alive (`Kit.plan(inst).span`), not after the whole effect
  (self-test "soft cancel frees the clone after the longest layer, not the whole effect": effect 2.2 s, clone freed
  after about 0.25 s). `Cancel(true)` (hard): also clears particles and trails, hides meshes, stops
  sounds, and the clone is back in the pool before the call returns (tested: KitSelfTest "hard cancel returns the clone
  before the call returns"). A hard cancel after a soft one works ("hard cancel after a soft cancel returns the clone").
  A hard cancel does not undo camera feel: call `Kit.resetFeel()`. A hard cancel must also stop the animation clip (the
  `VFXAnim` handle) and blend the caster back, or the body stays in the cut pose (slash builder, round 2).
- `Kit.loop` handles: `Stop()` fires outros and calls `onDone` after the tail; `Stop(true)` removes everything now, also in the middle of the outro. A looping beam closes its width over `WidthOut`; a restart during that fade runs at the authored width (self-test).
- `Kit.estimate` and `Kit.liveCurve` count every Loop layer as running and see nothing that your own code drives (a mesh you tween yourself, an emitter you enable by hand). Add those by hand in the effect's cost table. Clones your code makes of a second template (one per limb, one per target) are counted when you hand `Kit.estimate` a list (2.4).
- Disconnect what returns a connection (`syncToTrack`, `bindMarkers`, `orbit`) when the owner goes away.
- Character death and respawn: `Kit.weld` (and so `Kit.spawn` with `weldTo`) removes its welds and anchors the
  carriers when the target part is destroyed, so nothing falls out of the world. A worn loop still has to be stopped
  by its owner: `templates/runtime/PersistentEffect.luau` listens to the wearer's `AncestryChanged` and calls
  `Stop(true)` when it leaves the game (tested in Play: wearer destroyed, no instances left, `VFXKit_Live` empty).
  Start loops again from `Player.CharacterAdded`. Not tested: a `Humanoid.Died` ragdoll that keeps the parts in the
  world; stop the loops on `Died` yourself.
- Firing a cue on a layer whose instance was destroyed: behaviour not established (assumption: `Emit` on an unparented
  emitter shows nothing; `fireItem` has no guard). Keep templates intact and clone through `Kit.spawn`.
- A clone with layers destroyed **before** its first `Kit.spawn` is a template of its own (kit patch 9, tested): the
  plan is built from that instance's own descendants and cached per instance, the pool is per instance, and nothing
  is indexed by position against the original, so the layers left in it play on their own cues (self-test "a clone
  with emitters destroyed plans exactly the layers left in it", "a stripped clone plays the layers left in it", "a
  stripped clone has its own pool"). Patch 8's report that such a clone "plays almost nothing, only delayed layers"
  did **not** reproduce: filmed twice (`evidence/tests/KIT9/k9a_p6_*`, `k9b_p6_alone_grid_*`), every 0-delay layer
  that is visible on its own drew from the first frame on the first spawn; two pale layers alone were not visible
  over a white floor at any time. Layer-alone grids made this way are valid; judge pale layers on the dark
  backdrop. Destroying layers **after** the first spawn is the case of the line above: do not.
- Clean-run criteria: `VFXKit_Live` empty, `Kit.activeMeshes() == 0`, no emitter left enabled
  (`VFXCapture.stress` reports `leakedInstances` and `leftEnabled`, `performance.md`).

**Weak tables do not track Instances (1.1.0; found on the slash demo's lifecycle patch, 2026-12-05).** A weak-keyed
Lua table (`setmetatable({}, { __mode = "k" })`) does **not** keep an entry for an Instance just because the Instance
is still in the game. The key is the script-side wrapper of the Instance; when no script holds that wrapper any
more, the entry is collected, although the Instance lives on in the Workspace. The first version of `Demo.strip()`
kept "katanas I dressed" in a weak set and had lost one 4 s after its cast (462 instances instead of 461 after
`reset(true)`, runtime revision 161; fixed in 162). Rules:
- A registry of Instances a module must find again (to strip, cancel or clean them) is a **strong** table, pruned
  when the Instance leaves the game (`AncestryChanged` to nil, or a sweep that drops entries whose `Parent` is nil).
- A weak table is only good as a cache whose loss costs a recompute (the slash demo's `rigCache`: a lost entry
  costs one re-measure of the rig).
- An attribute or a tagged child on the Instance itself is the registry that cannot be lost.
### 2.6 VFXAnim: test the effect against body motion without publishing

- `Anim.clipFromPoses({length, loop, poses = {{t, ease, dir, [Part] = {rx, ry, rz, px, py, pz}}}, markers})` builds a clip
  from hand-keyed poses (degrees YXZ, offsets in studs; `ease` / `dir` = how the rig leaves that pose).
- `Anim.fromKeyframeSequence(kfs)` converts a saved KeyframeSequence (keeps markers).
- `Anim.play(rig, clip, {speed, loop, startAt, onMarker(name, value, t), onEnd, holdLast})` -> handle with `time`, `speed`,
  `Pause`, `Resume`, `Seek`, `Stop(resetPose)`; it writes `Motor6D.Transform` (and AnimationConstraint rigs) on
  PreSimulation, so body and cues share one clock. With `startAt`, markers before the start are skipped (tested:
  start at 0.5 s fires only the later markers).
- `Anim.partCFrameAt(rig, clip, t, partName)`: where a weapon tip is at a cue time, for placing carriers.
- `Anim.hitStop(h, dur, slow = 0.03)`: slows the clip to `slow` x its current speed for `dur` seconds of normal-speed
  time. It follows the handle's speed, so pass the hold as authored and do not divide by the speed yourself (tested:
  0.2 s at speed 1 delays the next marker by 0.2 s; at 0.5x the hold lasts 0.4 s of real time; a doubled call keeps the
  right base speed). Markers ride the clip clock, so every marker after a hold arrives later by the hold length: plan
  cue times with the holds included.
- After a hard cancel in the middle of a clip, stop the clip with `Stop(true)` or the caster stays frozen in its pose
  (found in the slash demo's first round).
- Shipped games: publish the animation and use `AnimationTrack` + `Kit.syncToTrack` / `Kit.bindMarkers`. Hand-made
  keyframes only; never generated or catalog animations (`animation-and-timing.md`).

Sketch (lab review at quarter speed):

```lua
local h = Anim.play(rig, clip, { speed = 0.25, onMarker = function(name)
	if name == "Slash1" then Kit.spawn(SlashFx, bladeCF(), { speed = 0.25 }) end
end })
```

Give the same `speed` to `Kit.spawn` and to `Anim.play`; camera feel calls are not slowed by the kit.

### 2.7 Client and server

- Play cosmetic effects on clients. The server decides the gameplay event (hit, cast, landing) and tells clients, each
  client spawns the effect from its own template copy and its own quality level. The feel functions return immediately on
  the server by design (`RunService:IsClient()` check in the kit).
- Mesh elements step on RenderStepped on a client (glued to a root moved in the previous Heartbeat) and on Heartbeat on a
  server; the self test runs on the client.
- The kit ships no networking layer. Sketch of the split (not tested):

```lua
-- server
Remote:FireAllClients("Slash", attacker, hitCF)
-- client
Remote.OnClientEvent:Connect(function(name, who, cf)
	local q = (workspace.CurrentCamera.CFrame.Position - cf.Position).Magnitude > 120 and 1 or Kit.quality
	Kit.spawn(Effects[name], cf, { quality = q })
	if who == game.Players.LocalPlayer.Character then Kit.shake(0.4, 0.2) end
end)
```

The 120-stud distance threshold is a proposal from the ORB distance passes (`performance.md`), not a measured rule.

### 2.8 Nonlinear motion

- Particles: shape `Size`, `Transparency` and colour as hand-made sequences or with `Kit.curve(Kit.ease.outQuint, 8,
  scale, env)` (eases available: `outCubic`, `outQuint`, `inCubic`, `inOutSine`, `pop`). The references never use linear
  two-key growth on hero layers (`particle-systems.md` section 1).
- Meshes: `Ease` on `Scale0 -> Scale1`; FadeOut late in Duration.
- Beams and lights: the kit tweens with Quad easing; for snappier opens set `WidthIn` 0.03-0.05.
- Drag gives exponential slowing for free: use it instead of scripted deceleration.

Not established from the references: frame synchronisation under real network latency (no networked reference), and
whether `TimeScale_*` attributes drive a runtime curve in VFX Studio's own player (settle by exporting an effect with
those attributes from VFX Studio and reading the generated code).

Related: `animation-and-timing.md`, `performance.md`, `mesh-vfx.md`, `beams-and-trails.md`, `troubleshooting.md`.
