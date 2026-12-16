# Capture workflow: film, process, read

Filmed playback is the only accepted proof of how an effect looks and when things happen. This file covers
`VFXCapture.film`, the pass list every effect needs, processing into contact sheets, and how to read them.

## 1. What you need
- Studio in **Play** mode; run capture code on the **client** (`VFXCapture` uses `VFXPreview`'s camera, HUD, slate and
  clock, which exist only on a client).
- A screen or video recorder that captures the Studio viewport, including the bottom-left corner (the clock) and the
  full-screen white slate. In the lab: the Studio MCP `video_capture` tool (30 fps, hard 30 s limit). Video height must
  be at least about 400 px so the clock (2 % of the screen height) can be read.
- On the machine that processes: Python 3 with `opencv-python` and `numpy`; `ffmpeg` for the compact video copy (if it
  is missing, the full video is copied instead).
- Keep the effect's module able to replay itself (`build` once, `play(opts)` returns a handle, optional `reset`).

## 2. Film

Review films (this section) run in real time. A film that goes to the user is a **delivery film**: landscape 1920 x
1080 at 60 fps from a half-speed take, with an HLG HDR copy for TikTok and sizes for the phone (`craft/the-bar.md`
section 5, `testing/delivery_film.ps1`, `testing/hlg_nits.py`, `testing/delivery_luts.py`).

```lua
-- client, Play mode
local VFXSkill = game.ReplicatedStorage.VFXSkill
local Capture = require(VFXSkill.VFXCapture)
local Fx = require(VFXSkill.Demos.DemoMyEffect)   -- your module
Fx.build()
return Capture.film({
	key = "MY-EFFECT",                    -- folder name for the sheets
	centre = Vector3.new(0, 4, -6),       -- what the camera looks at (or a function)
	radius = 10,                          -- rough size in studs; sets default camera distances
	duration = 1.6,                       -- seconds one play needs (span default)
	frame = CFrame.new(0, 0, 0),          -- optional: views relative to this CFrame (front = in front of the caster)
	isolate = { workspace.VFXDemoStage }, -- optional: everything else is hidden while filming
	play = function(o)
		Fx.play({ speed = o.slow, quality = o.pass.quality or 3 })
	end,
	reset = function(pass) Fx.reset() end, -- optional: called before every pass with that pass, and once at the
	                                       -- end with nil
}, {
	{ view = "wide" },
	{ view = "close", slow = 0.25, span = 0.8 },
})
```

Per pass (all optional): `view` (wide, close, side, front, back, top, low, player), `dist` (studs from the centre;
default `radius x factor + 5`), `slow` (0..1, passed to `play` as `o.slow`), `span` (effect seconds to film; default
`spec.duration`), `backdrop` ("place", "dark", "light"), `repeatN` + `interval` (overlapping plays), `fov` (default 60),
`offset` (Vector3 added to the centre), `label` (file name part), `kind` ("burst" default, "steady" for loops),
`lead` (wait before triggering, default 0.25), `hold` (extra film after the span, default 0.35), `trigger` and `during`
(see persistent effects), `cam` (an exact camera, below), `gap` (seconds to wait before the pass, on the camera of
the pass before, so that pass's leftovers die first; default `spec.gap` or 0, see "Residue" below). Any extra field
(for example `quality`) reaches `play` as `o.pass.<field>`.

**An exact camera** (matching footage, or a pair shot whose camera must not move between the effect pass and the
bare frame): `{ cam = { pos = Vector3, look = Vector3 }, label = "..." }` or `{ cam = { pos = ..., dir = Vector3,
fov = 62.5 } }`. `pos` is the world position, `look` a point to look at, `dir` a direction instead of a point, `fov`
the vertical field of view (default 60). Nothing is derived from `view`, `frame`, `dist` or the ground clamp. Tested
2026-12-05: the camera sat at the given position and direction to four decimals.

**Taking things out of the picture:** `spec.hide = { instance, ... }` removes those instances on the client for the
length of the `film` call and puts them back at the end (a stage Target in the effect's lane, a prop);
`spec.hideSpawn = true` does the same for every SpawnLocation directly under Workspace. Tested 2026-12-05. The
picture has the viewport's aspect; to compare with footage of another aspect, crop afterwards
(`testing/video_board.py` does it).

**After a film the harness still holds the camera** (pose and field of view, written every frame, so screenshots
after the call show the last pass). Call `require(VFXSkill.VFXPreview).releaseCamera()` before anything that needs
the camera for itself: a camera-feel check, normal play. `KitSelfTest.run()` calls it by itself.

`film` returns the **log** (one line per pass, `KEY|label|kind|t|dur|slow|dist`). Copy it exactly; the processor needs it.
After the `END` line the log can carry plain lines without a `|` (`NOT FILMED: ...`, `NOTE residue: ...`, kit patch
9): they are for you, the sheet tools skip them, and they may stay in the log you hand to the processor. Read them
before you process: they say which passes are not on the recording and which sheets start inside the pass before.

Details that cost the first demo round time:

- **An emitter that is off screen holds no particles.** Roblox does not simulate a ParticleEmitter outside the
  camera's view, so after a camera cut a continuous layer starts from empty: a halo with a 3 s lifetime needs up to
  3 s to rebuild, four times longer at 0.25x. Line-ups and slow sheets that cut from one distant subject to the next
  showed every subject under-built in their first cells, ours more than the references (orb round 2,
  `captures/demos/DEMO-ORB/d4x_cull_check.jpg`; two revision rounds were judged on partly wrong pictures). Keep every
  looping subject inside the view for 2 to 3 s before the frame you judge (a warm-up camera that sees all of them,
  or one wide frame that is cropped afterwards), and say so in the board's title.
- **The first `film` of a Play session needs no warm-up call any more** (kit patch 9). Cause of the old trap:
  `VFXPreview.camera` wrote the camera once, and only `VFXPreview.setup` (called by `film`) bound the per-frame
  hold, so a `P.camera` before the first `film` was overwritten by the player camera on the next frame (measured:
  frame 0 on the pose, frames 1 to 5 off by 51 studs, type Custom). `P.camera` now binds the hold itself.
  `KitSelfTest.run()` checks it ("VFXPreview.camera holds the camera frame after frame") and
  `KitSelfTest.runCapture()` checks the first pass of a film.
- **Cheap tuning stills:** `screen_capture` works in Play. Use it while tuning one layer; use `film` for anything a
  score rests on.
- **Match the reference sheet's distance, not the default.** The default `close` distance is `radius x factor + 5`
  (14 studs for a 5.5-stud aura); the reference aura sheets were filmed at 9. Read the distance in the reference
  sheet's title bar and pass `dist` (template rework).
- **Look at a texture large before you choose it.** The catalogue wall cells are small and many ids have no
  written label. Put the candidates on a row of plain parts as Decals, or on single-particle emitters, and take
  one `screen_capture`; it costs a minute and saves a wrong pick (template rework and slash round 5 both needed
  it).
- **Start the recorder right before `film`.** The recorder stops at 30 s whatever happened; a recording that ran 13 s
  before the slate cut the last pass short.
- **`frame`.** Without it `front`, `close` and `side` are world directions and can film the caster's back. Pass the
  caster's CFrame. With `spec.frame` given, the `player` and `back` views film from behind the caster (before, `player`
  filmed from the front).
- **`isolate`** hides everything except the listed instances and `workspace.VFXKit_Live` (where spawned effects live),
  so list the stage and anything your effect parents elsewhere.
- **Preload.** `film` preloads the textures under `VFXSkill.Effects` before the slate, so the first pass is not
  blurred. It uses `Kit.preload`, which also loads the maps of `Kit.surface` layers (plain `PreloadAsync` on the
  instances does not). If your templates live elsewhere, pass `spec.preload = { instance, ... }`.
- **Streaming places.** With `StreamingEnabled`, parts far from the player are not on the client: set the stage
  model's `ModelStreamingMode` to `Persistent` (`DemoStage` does) and do the same for anything else the camera must see.
- **A reference next to yours.** For a side-by-side take, put the reference to the camera's right at the same depth
  so neither hides the other, and start both on the same cue (align the hits, not the starts, when their charge
  lengths differ).
- **A streamed reference may be missing on the client.** A reference that sits in the workspace may not be on the
  client in Play when the place streams (`workspace.Love.LoveSkill` was missing in the reference place). What worked:
  in Edit mode clone the reference (anchored) into ReplicatedStorage; in Play clone that copy next to the stage, set the
  `VFXPreviewKeep` attribute on it and play it with `VFXPreview.play`. Delete the ReplicatedStorage copy at the end.

**Time budget.** Each pass films `gap + lead + span / slow + (repeatN - 1) x interval + hold` seconds, plus 0.3 s for
a backdrop change. One `film` call must fit in about 22 s (recorder limit 30 s, slate and setup included). Split longer
lists into several batches.

**`film` checks the budget itself (kit patch 9).** After the slate it adds up the pass list with the setup time it
measured. A pass that would end later than `spec.limit` seconds after the `film` call (default 22) is **not
filmed**, and neither is any pass after it: `film` warns in the Output, appends `NOT FILMED: ...` lines to the log
(one per left-out pass, with its length and where it would have ended) and returns the left-out passes as a second
value (`local log, rest = Capture.film(spec, passes)`; `execute_luau` shows only the first value, so there read the
`NOT FILMED` lines or `Capture.lastPlan.overflow`). Film `rest` in a new recording. Before filming,
`Capture.plan(spec, passes)` gives the same table without touching anything: `{ total, limit, fits, rows = { { label,
seconds, start, stop, fits } }, overflow }` (it assumes 1 s of setup; `film` measured 0.5 to 0.8 s here).
`spec.limit = false` films everything whatever the length (a capture tool without the 30 s stop); a number sets
another limit. The limit counts from the `film` call, not from the recorder's start: in four recordings the slate
ended 5.9 to 11.9 s into the video, so start the recorder and call `film` at once, with nothing slow before `film`
in that call (5.9 s was the best case). `KitSelfTest.runCapture()` proves the skip, the lines and the second value.

Before that check a recording that ran past the recorder's limit **stopped without a warning**: the last pass was
simply short or missing (slash round 5: a cadence take of two casts 6 s apart ended at 22 s, after the second
cast's cuts and before its clear-out). Still check that the last sheet of every batch reaches its last cell (a late
`film` call can still run out of recorder); a pass that needs more than about 15 s gets a batch to itself.
A harness of your own around `film` must pass its second return value (or the `NOT FILMED` lines) on: the sixth
demo's wrapper returned "done" twice with the last pass missing, and a 0.25x pass of an 8 s effect is four times its
span (lessons L107). Run `Capture.plan` on the list first.

**A 60 fps strip needs a half-speed film.** The recorder keeps 30 frames per second, so consecutive video frames of a
1x film are 1/30 s of effect apart; a strip of every 1/60 s of a hit window is filmed at `speed = 0.5` (one video frame
per 1/60 effect second) and labelled as such (`evidence/demos/DEMO-ULTIMATE/d6d12_f2_strip_a.jpg`). The board tools
take the frames you give them; none offers this by itself.

**Residue between passes (kit patch 9).** Passes play back to back by default, so smoke, mist or embers of one pass
are in the first cells of the next sheet. `gap = <seconds>` on a pass (or `spec.gap` for every pass) waits that long
before the pass, on the camera of the pass before, and only then resets and re-aims. Name the effect's template(s)
in `spec.template` (an Instance or a list) and the log says where a gap is missing: `NOTE residue: pass 3 (close
slow) was triggered while the pass before could still be alive for 1.20 s (...): add gap = 1.2 to this pass`. The
time is `Kit.duration` of the longest template over the slow factor of the pass before, minus the time since its
last trigger; a loop spec (`spec.loop`) gets no note. No `spec.template`, no note: the old behaviour.

**Slow motion.** `slow` reaches your `play` function; it must pass it on: `Kit.play` / `Kit.spawn` `speed` slows the
schedule, particles (TimeScale) and mesh elements; `VFXAnim` clips need `speed` too. Camera feel (`Kit.shake`,
`fovPunch`, `flash`) is not slowed: skip it when `o.slow < 1` or accept that it looks fast. **A Trail's `Lifetime`
is not slowed either** (slash round 5): at 0.25x a blade trail is four times shorter against the motion than in the
game. Judge trail length at 1x. (Multiplying `Lifetime` by `1 / slow` for the slow pass should compensate; not tested.)

**Events shorter than a cell.** A full-length 1x sheet has cells about 0.1 s apart and misses a 2 or 3 frame event
altogether (slash round 5: both cuts fell between cells). Film each short event in its own pass that starts just
before it: let your `play` take a start offset (`startAt`, passed through the pass) and use a short `span` (0.8 s
at 1x, 0.3 s at 0.25x).

**A board built from SurfaceGuis can be blank on the first screen capture** after it is made (slash round 5).
Capture twice and use the second picture.

**Persistent effects** (used for the aura demo, batches `d3a` to `d3g`: `loop = true`, trigger passes and `during` worked). Set `spec.loop = true`: `film` then calls `play` only
for passes with `trigger = true`, and the default kind is "steady". Order inside a pass: `reset()`, camera, wait
`lead`, mark the segment start, `play` (if `trigger`), `during(dur)`, film `span / slow + hold`. So the loop must
survive between passes. Either give the spec **no `reset`** and stop the loop yourself after `film` returns (the
example below), or write a `reset(pass)` that only stops the loop when the next pass restarts it or filming is over:
`reset = function(pass) if (pass == nil or pass.trigger) and h then h:Stop(true); h = nil end end`.
**A pass of a loop spec that sets neither `trigger = true` nor `during` films the steady state and nothing else:** an
event (a surge, a meter change, a stop, a break) is only on film when the pass starts it in `during`.
```lua
local h
local spec = { key = "MY-AURA", loop = true, centre = c, radius = 6, duration = 2.2,
	play = function(o)                                      -- (re)starts the loop
		if h then h:Stop(true) end
		h = Fx.play({ quality = o.pass.quality or 3 })
	end,
}
local passes = {
	{ view = "wide", kind = "startup", trigger = true, span = 2.0 },
	{ view = "wide", kind = "steady", span = 2.2 },          -- still running from the previous pass
	{ view = "close", kind = "steady", span = 2.2 },
	{ view = "wide", kind = "shutdown", span = 2.5, during = function() if h then h:Stop() end end },
	{ view = "wide", kind = "startup", trigger = true, span = 2.0, label = "wide restart" },
}
local log = Capture.film(spec, passes)
if h then h:Stop(true) end
return log
```
Check the resulting sheets: a steady or shutdown pass is only valid if its first cells show the full effect.

Slow motion for a loop: start it with `Kit.loop(root, { speed = o.slow })` (pass `o.slow` through your `play`). The intro,
the loop particles, beam scroll, mesh elements, fades and the outro then run at that speed, so startup and shutdown can be
filmed at 0.25x like a burst. A game always uses speed 1.

A loop knows no speed but the one its own `Kit.loop` call is given (1.1.0). A module that starts loops inside a
slowed cast must hand the cast's speed to every one of them: the 1.0.0 starter templates `SequenceEffect` and
`ProjectileEffect` did not, so their loops and every mesh element in them ran at real speed in a slow pass (the trial
read it as "gravity is not scaled": `evidence/tests/KIT11/s11g1_grav_slow025_left10_right11.jpg`, left band the 1.0.0
call, right band the 1.1.0 call). Both templates pass it now; a module copied from a 1.0.0 template needs the same
one-word fix (`speed = speed` in the options of `Kit.loop`).

**A loop cannot be frozen with a very slow speed.** `speed = 0.02` gives a still of a burst (section 4), not of a
loop: `Kit.loop` sets every emitter's `TimeScale` to the speed, so the emitter runs its whole clock at a fiftieth:
the first particle comes after `1 / (Rate x speed)` seconds and the steady population after `Lifetime / speed`
more. A still taken before that is empty. Observed in the blind trial (stills of loop phases at 0.02x came out
empty; `lab:trial/handoff_original/HANDOFF.md` section 8) and measured here (1.1.0 pass 2a, `final_verify.rbxlx`,
Play; `evidence/tests/KIT11/loop_speed_population.jpg`): one loop emitter, `Rate` 20, `Lifetime` 0.5, started with
`Kit.loop(root, { speed })`, `TimeScale` read back as 1, 0.25 and 0.02.

| speed | first particle | full population (10 particles) | at 15 s |
|---|---|---|---|
| 1 | first sample (0.8 s): all 10 | by 1.1 s | 10 |
| 0.25 | 4 of 10 at 0.8 s | by 2.2 s (expected 0.5 / 0.25 = 2 s) | 10 |
| 0.02 | none at 0.8 and 1.6 s, 1 at 3.1 s (expected 2.5 s) | not reached: one more about every 2.5 s | 5 (expected full after 2.5 + 25 s) |
| 0.02, `Rate` 4 | none until 12.9 s (expected 12.5 s) | not reached | 1 |

Pass 1 gave the cause from the code as "rate x speed"; the measurement confirms it and adds the first-particle wait,
which is what makes a slow still of a thin loop completely empty. Take stills of a loop from a real-speed `steady`
pass, or at 0.25x after waiting four lifetimes (0.25x was full after 2.2 s for a 0.5 s lifetime).

## 3. Pass list every effect needs

**Order (1.1.0).** Where the brief gives a gameplay shape, film the **marker pass first**, before any review
recording: floor, edge and seal layers only, markers of the gameplay shape in the stage, from above
(`references/use-and-context.md` section 4; section 7b below). An edge that overhangs the shape changes sizes, and
every sheet filmed before that change shows another build. In the blind trial the marker pass came after the review
footage and found hairlines of the crack decal running from the 12-stud ring out to about 17 studs
(`evidence/trial/R5_before_after_extent.jpg`, upper row; final build against all pegs:
`evidence/trial/EXTENT_markers_top.jpg`); its seven review batches show the build before that fix.

Play the effect once before filming a pass set. A mesh with a `Kit.surface` can draw untextured on its first play of a
session, even after `Kit.preload` ran (the explosion dome, for about 0.45 s; `captures/demos/DEMO-EXPLOSION/
d2sd_close_iso_dome_from_0_9.jpg` against `d2se_dome_A.jpg`). An off-screen warm-up was not tested.

Minimum per review round (split into batches by the 22 s budget):

| # | Pass | Why |
|---|---|---|
| 1 | `wide` 1x | overall read, composition |
| 2 | `player` 1x at the brief's gameplay distance (default `dist = 30`) | the gameplay read; primary-shape gate |
| 3 | `wide` 1x `dist = 60` (orbs, projectiles, area effects also `dist = 120`) | read at range |
| 4 | `side` 1x | depth, flatness, ground |
| 5 | `top` or `front` 1x (slashes and ground effects: `top`; projectiles: `front` and `back`) | second gameplay angle, plane alignment |
| 6 | `close` `slow = 0.25`, `span` = cue window (0.6-1.0 s) | frame-accurate timing, cue alignment, layer order |
| 7 | `close` 1x | texture and edge quality |
| 8 | `wide` `backdrop = "light"` | dark partners |
| 9 | `wide` `backdrop = "dark"` | additive cores |
| 10 | `wide` `repeatN = 5`, `interval` shorter than the effect | overlap and repeat |
| 11 | `wide` with `quality = 1` | low-quality silhouette and cue |
| 12 | `low` 1x | ground clipping, floor cut |

Persistent effects add `startup`, `steady` (at least 2 s), `shutdown`, and a restart (stop then start again in one
pass). Projectiles add a `side` pass at the real travel speed with launch, travel and impact in one span, and a
`front` (from ahead) and `back` (from behind) pass. Effects on a moving character add a pass with the rig moving.

The primary-shape study (SKILL.md step 7) needs passes 2, 1, 4, 8, 9, 6 of this list.

### Long staged effects (longer than about 4 s: ultimates, sequences) (1.1.0)

The list above is written for effects of one or two seconds. An 8-second ultimate does not fit it: one pass of
`repeatN = 5` would film `span + 4 x interval` seconds and break the 22 s budget, and one 1x sheet spreads its cells
0.4 s apart over phases that each need their own look. Use this variant (first used by the blind trial's builder on
an 8.2 s effect, sheets `evidence/trial/h1_player_d16.jpg`, `h1_wide_d62.jpg`, `h4_player_slow_from_4_20.jpg`; run
again in 1.1.0 pass 2a on the `SequenceEffect` starter stretched to 8.3 s, numbers under the table):

| Standard pass | For a long staged effect |
|---|---|
| 1 to 5, 12 (1x views) | The same views over the whole life, one view per batch if the budget needs it, **plus** a `-DenseAt` sheet or a phase board for every cue that the 0.4 s spacing skips (section 4). |
| 6 `close` `slow = 0.25` | One slow pass **per hit phase**, started late: the module needs a way to start at an effect time (`from` / `startAt`), or the pass plays the phase's own template. Window 0.6 to 1.0 s round the cue, as before. |
| 8, 9 backdrops | `wide` on light and dark over the whole life, and `player` on the worse of the two for the hit phases. |
| 10 `repeatN = 5` | **Split in two.** Film **2 overlapping copies** (the worst overlap the game's cooldown allows; write the cooldown down), from `player` and from a spectator distance. Count instances and frame time with `VFXCapture.stress` at **5 copies** without filming (the trial: five casts 0.6 s apart). Report both and say that five were not filmed. |
| 11 `quality = 1` | `player` over the whole life; slow passes are not needed at quality 1. |
| added | `inside`: the camera of a player standing in the zone, from the first danger cue to the end. A cancel inside the telegraph (the trial: at 0.60 s). A late start (the trial: 0.30 s) if the game replicates casts to players who arrive late. |

Persistent phases inside the effect (a canopy, a charged floor) are judged like a persistent effect: `steady` cells
at real speed, not slow stills (section 2, "A loop cannot be frozen").

**What the variant costs (measured 2026-12-05, 1.1.0 pass 2a, `final_verify.rbxlx`, Play, 60 fps cap).** The
`SequenceEffect` starter with its stage table set to gather 0, release 2.5, sustain 2.56, finish 6.0, done 8.3 s;
`span` 8.7 for a whole life.

| Recording | Passes | `plan` total | `film` took |
|---|---|---|---|
| 1 | `wide`; `player` `dist = 30` | 19.6 s | 19.5 s |
| 2 | `wide` `dist = 60`; `side` | 19.6 | 19.1 |
| 3 | `top`; `low` | 19.6 | 19.1 |
| 4 | `close` `slow = 0.25` on the release template (`span` 0.8); the same on the finish template (`span` 1.0); `player` `quality = 1` | 18.7 | 18.3 |
| 5 | `wide` light; `wide` dark | 20.2 | 19.7 |
| 6 | `player` `repeatN = 2`, `interval = 4`; `player` light on the release and on the finish template (`span` 1.5 and 1.8); `player` with a cancel at 0.6 s (`span` 1.6) | 21.6 | 21.2 |
| 7 | `wide` `dist = 60` `repeatN = 2`, `interval = 4` | 14.3 | 13.8 |
| 8 | `inside` (`cam` 5 studs from the centre, field of view 70) | 10.3 | 9.8 |

- **8 recordings, 16 passes, 140 s of filming; 3 min 6 s by the clock** from the first recorder start to the last
  copy, each recording copied as it ended; 54 s to process all eight afterwards (36 sheets). The standard list for a
  2 s effect fits 3 recordings. `Capture.plan` was within 0.5 s of every `film` (it assumes 1 s of setup; measured
  0.52 to 0.91 s), and no pass was left out.
- **Two whole-life passes are all one recording holds** (2 x 9.3 s + setup = 19.6 s of 22). A two-copy pass 4 s
  apart needs 13.3 s and does not share a recording with another whole-life pass.
- **The 1x sheet of a whole life does skip the cues**, and by more than the 0.4 s written above: the 24 cells of the
  9.05 s `wide` pass put 13 cells in the first 0.42 s and the other 11 about 0.8 s apart
  (`evidence/tests/KIT11/long8_r1_wide.jpg`: the release at 2.5 s lies between the cells at 2.05 and 2.81 s, the
  finish at 6.0 s between 5.98 and 6.71 s). `-DenseAt "wide=2.5,player=6.0"` gave the cue sheets
  (`long8_r1_wide_dense.jpg`).
- **A slow pass per hit phase by playing the phase's own template** works without a `startAt` in the module:
  `Kit.spawn(template, cf, { speed = o.slow })` from the spec's `play` when the pass names a phase
  (`long8_r4_close_slow_finish.jpg`, 24 cells over 1.09 s of effect time). The log then carries a `NOTE residue`
  for the next pass that overstates: the note takes the longest template in `spec.template` (here the finish, 2.3 s,
  9.2 s at 0.25x) whichever template the pass played, and it does not know that `spec.reset` cancels hard. With a
  reset that cancels every handle, read those notes as void. Since pass 2b both can be said: `pass.template = <the
  phase's template>` makes the note count that template for the pass, and `spec.resetCancels = true` switches the
  notes off (`scripts/VFXCapture.luau`, header of `film`).
- **Two copies filmed, five counted** (`long8_r6_player_x2_4s_apart.jpg`): `VFXCapture.stress` with the effect's own
  folder as root, one cast: +43 instances at the peak, back to 0; five casts 0.6 s apart: +156 at 7.9 s (88
  emitters, 12 beams), back to 0, nothing left enabled; frame time p50 16.6 ms, p95 18.3, max 20.3 against a baseline
  of 16.6 / 17.8 at the 60 cap, `capChanged` false. Both runs took 23 s.
- Not run: the late start (the starter has no `from` / `startAt`; the trial's module had one).

## 4. Process (immediately: the recorder's temporary video is deleted)

"Immediately" means: **secure the recording at once, process it when the machine is idle.** Copy the recorder's
`.mp4` and save the log text to a folder of your own the moment `film` returns; that copy is a full input for
`process_capture.ps1` at any later time (`-Video <your copy> -Log <the saved text>`). Do not run ffmpeg or a board
script while a recording or a stress run is going: both want the CPU, and a starved recording is void (section 8).
The working order for a round is: Play, film, copy, stop Play; then process and read; then the next Play session.
Used that way for the 1.1.0 measurements (raw copies processed after the session, sheets in
`evidence/tests/KIT11/`) and by the blind trial's builder throughout.

```powershell
powershell -NoProfile -File testing\process_capture.ps1 -Batch <unique id> -Video "<path to .mp4>" -Log "<text returned by film>" -OutDir <folder>
```
Writes:
- `<OutDir>/<KEY>/<batch>_<label>.jpg`: contact sheet per pass (label sanitised: every run of non-word characters
  becomes `_`, e.g. "close slow 0.25x" -> `close_slow_0_25x`);
- `<OutDir>/<KEY>/<batch>_<label>_peak.jpg`: four large frames around the busiest moment (burst passes);
- `<OutDir>/<KEY>/<batch>_<label>_dense.jpg`: only with `-DenseAt` (below): consecutive frames around a late hit;
- `<OutDir>/_video/<batch>.mp4` (+ `.json` with the slate time and segments): compact copy of the recording;
- `<OutDir>/logs/<batch>.txt`: the log;
- `<OutDir>/index.jsonl`: one row per sheet (key, label, kind, times, `peakTime`, clock type). Re-using a batch id
  replaces that batch's rows and sheets: use a new id for every filming (prefix + round number).

The processor reads frames **sequentially**, finds the white slate, and reads the on-screen clock on every frame. It
prints the slate frame, how many frames had a readable clock, and the lag between the real clock and the recorder.
If it prints "slate not found", the recording missed the slate: film again.

**One `film` call per recording.** Each `film` call shows its own slate and returns its own log. Two calls inside one
recording gave a video with two slates and two logs, and the processing broke (explosion builder, round 4). Put every
pass of a batch into one `film` call; for more passes, stop the recording, process it, and start a new one.

`-Log` is the log **text** that `film` returned. A path to a file holding that text works too; a value with no
`KEY|label|...` line stops with an error.

**A hit that comes late: `-DenseAt`.** The standard burst sheet has its 12 consecutive frames at the trigger; after
them the cells of a 5 s pass are 0.4 s apart, so the hit of a charged effect falls between two cells (explosion
demo, hit at 1.03 s: cells at +0.78 and +1.18 s, none on the flash). Add `-DenseAt 1.03` to the
`process_capture.ps1` call (it hands `--dense-at 1.03` to `make_sheets.py`): every burst pass that reaches that
time gets one more sheet, `<batch>_<label>_dense.jpg`, with 12 consecutive frames around it (5 before, the frame
at that time, 6 after; their labels are yellow), the frame before the trigger, and the rest of the pass spread
before and after. The time counts as the cell labels count: effect seconds since the trigger of that pass. A pass
whose labels run differently (a `from` pass that starts late) gets its own time by its label:
`-DenseAt "close slow from 0.90=0.12,1.03"` (`label=time` pairs; a bare number is for every other burst pass). A
pass that ends before the time gets no dense sheet and the tool says so. Nothing else changes: the standard
sheets, the peak sheets and the index rows are the same as without the option (the row gains `denseSheet` and
`denseAt`). Tested 2026-12-05 on a recording of the explosion demo: 12 cells from +0.88 to +1.25 s, the white
flash on +1.016 and +1.055 s (`evidence/tests/KIT9/k9_sheets_standard_vs_dense_at_1p03.jpg`).

**Several hits in one pass: `-Cues`** (1.1.0 pass 2b). The peak sheet shows the one busiest moment of a pass; on an
effect with three strikes and a finisher over 8 s that is one hit, or none (on the 8.3 s test effect it picked the
end of the pass at 9.06 s). `-Cues "1.10,1.80,2.50,4.40"` (handed on as `--cues`) writes `<batch>_<label>_cues.jpg`
for every burst pass: one row per cue with the frame before it, the first frame at it, the busiest frame of the
0.3 s after it (yellow label) and the frame 0.35 s after it. Times count as the cell labels count; a pass with its
own clock gets its own list by label, times joined with `+`: `-Cues "1.10,4.40,close slow from 4.20=0.20+0.55"`.
A cue outside a pass gets no row and the tool says so; the index row gains `cueSheet`, `cues` and `cuePeaks`.
Nothing else changes (tested on the pass 2a recording `long8_r1`: busiest frames at +0.313, +2.512 and +6.081 s
for cues 0, 2.5 and 6.0, standard and peak sheets identical by hash; `evidence/tests/KIT11/long8_r1_wide_cues.jpg`).
Read the hit of a multi-hit effect from this sheet or from a phase board, never from `_peak`.

**A pair pass: when to start, and where the boxes are** (1.1.0 pass 2b; the sixth demo's builder worked both out by
hand). To put our hit and a reference's hit on one frame the reference is triggered at *our hit minus its own time
to its hit*, so the pass may start ours no later than that: `from <= our cue - the reference's own cue`. A
reference-only pass obeys the same rule, or its hit falls outside the pass. `VFXCapture.pairWindow({ ours = 4.40,
ref = 1.03, before = 0.3, after = 1.0 })` returns `{ from, oursAt, refAt, hit, span }` (here from 3.07, refAt 0.3,
hit at 1.33 s of the pass, span 2.33): start ours at `from`, trigger the reference `refAt` seconds after the pass's
trigger, give the pass `span`. And give `film` the two subjects, `spec.pair = { ours = { centre = ..., radius = ... },
ref = { centre = ..., radius = ... } }` (or `pass.pair`): the log then carries a line per pass,
`NOTE pair: pass 3 (pair close) ours at 0.352,0.561 ref at 0.648,0.561 half 0.118,0.209: --ours ... --ref ...`,
with one rectangle per subject, same size, ready for `pair_metrics.py`. They come from the centres and radii you
gave, not from the picture: check them on the bare frame as section 1b of `visual-review.md` says (`pair_boxes.py`
proposes boxes from the pixels instead). The line warns when the boxes overlap or are cut by the frame.

Where the time comes from: keep it with the effect's capture hint, beside `centre`, `radius` and `duration`, for
example `Fx.capture = { centre = ..., radius = ..., duration = 4.8, hit = 1.0 }` (seconds from the trigger to the
main hit; `film` does not read the field), and pass that number as `-DenseAt` when you process. The shipped
templates and demos do not carry the field yet: take the time from the effect's timing table (`HIT = 1.0` in
`DemoExplosion.luau`) or from the `peak@` time the processor prints for the 1x pass.

### Phase boards (`testing/phase_board.py`)

A contact sheet shows one effect over time. A phase board puts **our frame next to the reference's frame of the same
phase**, one row per phase, which is what the comparison step needs. It reads the compact video copy and the log that
`process_capture.ps1` saved, matches frames by the on-screen clock, and prints the times it found.

```powershell
# one recording with both effects in frame (ours on the left half, the reference to the camera's right, hits aligned)
python testing\phase_board.py --out board.jpg --a-video <OutDir>\_video\<batch>.mp4 --a-log <OutDir>\logs\<batch>.txt `
  --a-label "love sbs wide" --phases "beat 1=0.89,hit=1.74,bloom=2.00,tail=2.90,end=3.70" --a-name "ours" --b-name "Love"

# two recordings, each with its own phase times (ours filmed today, the reference from an earlier batch)
python testing\phase_board.py --out board.jpg --a-video ours.mp4 --a-log ours.txt --a-label "study 11 light" `
  --phases "contact=0.415,+0.1 s=0.515,+0.4 s=0.815" `
  --b-video ref.mp4 --b-log ref.txt --b-label "L5 all layers 1x light" --b-phases "contact=0.220,+0.1 s=0.320,+0.4 s=0.620"

# the reference side cut from a shipped sheet (the package has reference sheets, not reference videos): name the sheet,
# its grid as you count it on the sheet (columns x rows) and one cell per phase, counted from 1 in reading order
python testing\phase_board.py --out board.jpg --a-video ours.mp4 --a-log ours.txt --a-label "study 11 light" `
  --phases "contact=0.415,+0.1 s=0.515,+0.4 s=0.815" `
  --b-sheet evidence\ref\CHARA-COMBO\s05_L5_all_layers_1x_light.jpg --b-grid 4x4 --b-cells "6,7,9"
```
A sheet cell keeps its own time label, so the board shows which reference moment you picked: choose the cells by
reading the reference sheet first.
Phase times are the labels printed on the contact sheets (effect time of that pass). Read the times off the sheets
first (contact, hit, the frame 0.1 s later, the end), then build the board. A `!` after a row means the nearest frame
was more than 0.06 s from the time asked for. Tested on the slash and explosion demo recordings (all three forms).
Options: `--ycrop "0.12,0.92"` trims sky and floor, `--cols 1` stacks all rows in one column, `--b-shift S` reuses the
side A times S seconds later, `--a-crop` / `--b-crop` pick `left`, `right` or `full`.

For one exact moment, a still beats a board row: the compact video copy runs at about 30 fps, so a board row can sit
0.01 to 0.05 s off the time asked for. Play at `speed = 0.02` and take a still (slash demo, round 4:
`captures/demos/DEMO-SLASH/d1te_pose_*`).

### Line-up, before / after and pair boxes (`testing/lineup_board.py`, `before_after_board.py`, `pair_boxes.py`)

The review asks for three boards a phase board cannot make (`visual-review.md` section 1b). All three tools find
frames the way `phase_board.py` does (its clock reader, imported) and read the same video copy and log.

**A cue per pass.** Both board tools count times from each subject's own cue (its contact, its hit), so subjects
with different charge lengths show the same moment. Give the cue as `cue=` (effect seconds after the trigger: the
contact-sheet label) or log it while filming: in your `play` function take `os.clock()` when it is called and
again when the effect is spawned or lands, and write the difference as `pass label=seconds` lines into a text
file (`cues=`, real seconds; the slash and projectile demo builders did this).

```powershell
# line-up: columns = subjects, rows = phases after each subject's cue; x = "no such phase"; {key} fills the pass label
python testing\lineup_board.py --out lineup_light.jpg --title "Line-up, light backdrop, every subject alone at 56 studs" `
  --video <OutDir>\_video\<batch>.mp4 --log <OutDir>\logs\<batch>.txt --pass "lu light {key}" --cues <batch>_cues.txt `
  --crop 0.22,0.12,0.78,0.84 --phases "flight=-0.30,contact=0.03,+0.1 s=0.10,+0.5 s=0.50" `
  --subject "Glacier Lance (ours)|key=ours|ours" --subject "ours, scale-matched|key=ours3x|ours" `
  --subject "ICESHOT-1|key=ice1|times=x,0.03,0.10,0.50" --subject "FIREBALL|key=fireball|times=-0.45,-0.30,-0.15,-0.02"

# before / after ("pick" board): rows = builds, columns = the same moments, one block per camera
python testing\before_after_board.py --out pick_hit.jpg --title "Cut 2, hit, 0.25x: rev 6 / rev 12 / rev 13" `
  --video <OutDir>\_video\<batch>.mp4 --log <OutDir>\logs\<batch>.txt --cues <batch>_cues.txt `
  --times "0.02,0.06,0.10,0.14,0.20,0.28,0.36" `
  --camera "close 18|pass={key} hit close18 slow|crop=0,0.05,0.5,0.80" `
  --camera "player 30|pass={key} hit player30 slow|crop=0.5,0.05,1,0.80" `
  --build "rev 6 (approved)|key=r6" --build "rev 12|key=r12" --build "rev 13|key=r13"

# pair boxes: the same --video --t0 --dur --base you will give pair_metrics.py; prints --ours / --ref, draws them
python testing\pair_boxes.py --video <OutDir>\_video\<batch>.mp4 --t0 5.70 --dur 0.5 --base 8.55 --out boxes_check.jpg
```
- Line-up: several backdrops or distances go into one board as `--set "light, 18 studs|key=light close18|video=...|log=...|cues=..."`
  blocks with `--pass "lu {set} {key}"`. A reference without a clocked recording enters as `sheet=...|cells=10,11` or
  `stills=a.jpg,b.jpg`. The question is printed under the board; write your answer beside it.
- Before / after: builds from two recordings carry their own `video=`, `log=`, `cues=` in the `--build` entry;
  builds that only exist as sheets use `--cells "2,4,6" --grid 4x6` and `sheet@<build key>=<sheet.jpg>` in the
  `--camera` entry (each cell keeps its own time label; the tool cannot check it). Rows of a block whose pass
  label (without the build's key), camera distance, slow factor, crop or frame size differ are **refused**;
  `--allow-mismatch "reason"` prints the difference on the board instead.
- Both mark a cell `!` when its frame is more than 1.5 video frames from the asked time, or when the asked time
  lies outside the pass as the log gives it (the stage may be reset already), and print `NO SCREEN CLOCK` for a
  recording without the clock. Do not judge a marked cell.
- `pair_boxes.py` is a proposal from pixel differences (a moving rig and a shadow count, a faint glow may not):
  open its check picture, then check the boxes again on the picture `pair_metrics.py` writes. Give `--ours right`
  when ours stands on the right, `--split 0.5` when the two effects touch.
- **Write the boxes into a file beside the batch** (for example `<batch>_boxes.txt` with the `--ours` / `--ref`
  strings per window) and use the same file in every later round. `pair_metrics.py` does not save them: the sixth
  demo gave its boxes on the command line in round 2 and had to recover them from the result json in round 3
  (they now stand in `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r3/pm_run.py`). A comparison across rounds is
  only fair with the same boxes.

Tested 2026-12-05 by rebuilding the projectile and slash line-ups, a slash pick board and the burst template's
before / after board from the builders' recordings and sheets (`evidence/tests/KIT9/k9c_*`, beside the builders'
originals `k9c_*_builder_original.jpg`; the template board's original is `evidence/tests/TPL8/
t8_board_burst_before_after.jpg`), and by running `pair_boxes.py` on a slash and a projectile pair recording.
Each tool's header lists its fields and limits.

### Numbers for a still board (`testing/still_metrics.py`)

When ours and the reference are **not** in one recording (the reference is a shipped sheet, or stands in a place you
cannot film in yet), `pair_metrics.py` cannot run. `still_metrics.py` gives a smaller set of numbers from the cells
of a still board, so "is it white, is it ink, is it still a colour" is measured the same way every round:

```powershell
python testing\still_metrics.py --out stills.jpg --ours-name "ours" --ref-name "CHARA-SLASH2" `
  --pair "contact|board.jpg@0,0.774,0.247,0.866|board.jpg@0.25,0.774,0.497,0.866" `
  --pair "+0.06 s|board.jpg@0,0.892,0.247,0.984|board.jpg@0.25,0.892,0.497,0.984"
```
Each pair is `label|ours picture@rectangle|reference picture@rectangle` (rectangles in fractions of that picture; cut
the captions and time labels out of the cells). It prints cover, white_hot, colour, ink, contrast and hue for both
and flags WHITE-OUT, INK SHAPES, PALE OR SMALL, SMALL, SOFT, BUSY OR HARD. With no bare frame it guesses the backdrop
as the middle colour of each pixel row, which holds for a stage shot (sky and floor run across the picture) and not
in front of a wall or props.

Tested 2026-12-05 on `captures/demos/DEMO-SLASH/d1ul_board_three_way_close18_cut2.jpg`: the rejected round-4 slash
beside CHARA-SLASH2 gave INK SHAPES (1.3 % near-black against 0.0 %) and BUSY OR HARD (contrast 10.3 against 4.2);
the rebuilt round 5 gave WHITE-OUT on the contact cell (1.4 % against 0.0 %) and no flag 0.06 s later; hue 259 to
270 (violet) against 358 (red), so the backdrop guess kept the blue sky out. Limits: no motion, no bare frame, two
recordings. Scores resting on it stay provisional and cannot leave the middle band (rubric rule 5a); it does not
replace the pair shot.

Limits found on an ice effect (the tool was extended for them): stage props in a reference cell count as subject
(crop them out); `colour` wants strong saturation, so read `tint` for pale palettes, and a palette difference is
printed as a note, not as PALE OR SMALL; `ink` only sees near black, so read `darker` (darker than the row's
backdrop) for dark partners over a lit floor, and the flag NO DARK compares it; start a pair's label with `flash:`
when the cell is a designed two-or-three-frame white flash; a subject a few pixels wide cannot be measured, crop
both cells tighter by the same amount.

Limit found on the runtime templates (kit patch 8): at the same camera distance a subject that is physically
smaller than the reference always flags SMALL, and often PALE OR SMALL with it, whatever its colour does. Say the
physical sizes beside the flag, and add a scale-matched pair (ours filmed nearer, or cropped so both fill the same
share of their cells) before reading "pale": white area 0 with a coloured area that is merely small is a size
finding, not a colour finding.

**`--normalise` does that crop for you** (both tools; without the switch nothing changes). `still_metrics.py
--normalise` cuts each subject to its own box (the main body it finds in the cell, plus a tenth as margin), brings
both boxes to the same number of pixels and gives every row as a share of that box; the size goes into a row of
its own (`box` = share of the cell the subject's box takes) and a `size` note. PALE OR SMALL becomes PALE and
SMALL becomes SPARSE (the subject fills less of its own box), so a flag that stays is about the look. Run it
without the switch first, then with it, and write both beside the physical sizes. Tested 2026-12-05 on
`captures/demos/DEMO-PROJECTILE/d5r_lineup_stills_2.jpg` (ours a 7-stud root, the ICESHOT-1 orb about 25): "body d56 vs
ICESHOT-1" plain gave cover 10 % against 29 %, contrast 6.34 against 2.84 and SMALL, BUSY OR HARD, NO DARK;
normalised it gave box 9.4 % against 40.9 % of the cell, cover 36 % against 60 %, contrast 5.28 against 4.27 and
only NO DARK: the hard-edge flag was the size, the missing dark was not. "body d31 vs ARZIE-BLUE" plain flagged
PALE OR SMALL (colour 0.7 % against 4.5 %); normalised it is a "paler palette" note (colour 3.0 % against 11.1 %,
pale colour 17.9 % against 32.9 %). Boards and numbers: `evidence/tests/KIT9/k9_still_*`. Limits: look at the two
boxes on the board first; the box follows the main body, so loose sparks far from it and a halo wider than the
margin are outside, and a prop or a figure that touches the effect is inside; where the effect fills its cell the
backdrop guess takes it for the backdrop and the box lands on a patch (LOVE-SKILL impact cells did): no
`--normalise` there; a box under 1,600 pixels gets a "few pixels" note and its numbers are rough (a 7-stud shot
at 56 studs in a contact-sheet cell is 10 to 40 pixels wide).

`pair_metrics.py --normalise` is the same idea for a pair recording: the two rectangles may differ in size, the
tool prints the usual table for the rectangles as given and then an "own box" table (each subject's own box found
inside its rectangle, cut at the video's full resolution, both at the same pixel count; `--normalise given` takes
your rectangles as the boxes). There SMALL becomes SPARSE and SHORT and CHECK THE BOX are left out. Tested
2026-12-05 on the projectile demo beside ICESHOT-1 at one distance (batch `d5sf`): as given SMALL (9 % against
23 %), SHORT, NO HOT CORES (0.1 % against 0.9 %), HARD EDGES (4.77 against 2.76), NO SPARKLE; own box 3.3 %
against 6.6 % of the frame, cover 38 % against 50 %, and NO HOT CORES (0.6 % against 2.3 %), HARD EDGES (3.28
against 2.15) and NO SPARKLE (24.5 % against 54.6 %) stayed: those three are the look
(`evidence/tests/KIT9/k9_pair_lance_hit56_*`). It does not replace the scale-matched row filmed nearer: a subject
that is small in the frame has few pixels however it is cut.

Limits found on an explosion: `cover` and `white_hot` matched the eye and SMALL and NO DARK named the real gaps,
but a scale dummy and its shadow count as subject; thin needles add almost nothing to `cover` (a hit with longer
needles measures the same); the tool cannot tell airborne area from floor area; a flat additive whiteout gets a
good `contrast` although it has no inside (look at the frame); and the same frame moved by about 3 points
between boards with different crops, so keep the crops fixed and treat smaller differences as noise.

## 5. Read the sheets

- **Title bar:** `KEY | label | kind | dur <real seconds> | slow x<factor> | cam dist <studs> | labels = effect time (screen clock)`.
  "(screen clock)" = exact to about 0.02 s. "(recorder clock)" = the clock was not readable; times good to about 0.05 s.
- **Cell labels** = effect time since the trigger, already multiplied by the slow factor (a 0.25x pass shows effect
  seconds, not video seconds).
- **Burst sheets** (24 cells): the first cell is the frame before the trigger, then 11 consecutive recorded frames
  (every frame of the first ~0.37 s at 1x, ~0.09 s of effect time at 0.25x), then cells spread evenly to the end. The
  sheet tool takes only about 12 consecutive frames after the trigger (`-DenseAt`, section 4, writes a second sheet
  with those 12 frames around a later time). For a slow hit-pin pass, start the pass close
  to the cue: `from` within about 0.08 s before the hit (explosion builder, round 2). A pass has no start offset of
  its own, so the effect has to offer one: a `from` option that starts its schedule late (the explosion demo), or for
  a projectile a shorter flight for that one sheet (say so in the label). Pass keys the capture module reads are
  `view`, `cam`, `dist`, `fov`, `offset`, `backdrop`, `lead`, `slow`, `span`, `repeatN`, `interval`, `hold`, `label`,
  `kind`, `trigger`, `during`, `gap`; anything else is handed to your `play` untouched, so two passes meant to match must set the
  same `dist` and `fov` explicitly (projectile round 1 got two 100-stud sheets at different fields of view).
- **Peak sheet:** the frame that differs most from the pre-trigger frame, one step before, one and three steps after
  (step = one eighth of the pass). `index.jsonl` stores its `peakTime`. "Busiest" is a pixel-difference measure, not
  necessarily the visual peak: check it against the main sheet.
- **Steady sheets:** 8 consecutive frames starting a little into the pass (rhythm, flicker), then spread cells.
- **Startup / shutdown sheets:** 16 cells evenly spread.
- Read each sheet against the reference sheet of the same view and phase (`evidence/ref/<KEY>/`), and write what you see
  with cell times into the revision log or scorecard. Look at the image; do not infer appearance from the log.

## 6. Clocks and timing rules
- `VFXPreview.hud(text)` restarts the HUD timer (top bar, `t=+0.000s`) at each pass; the binary clock in the bottom-left
  corner counts real seconds since the slate and is what the processor reads.
- First-visible and peak times: use the slow pass; confirm the same order in the 1x pass.
- Under heavy load the recorder drops frames; the screen clock keeps labels true, but cells may be further apart.
  The processor prints the largest gap between frames; if it is above about 0.1 s, film the critical span again with
  fewer simultaneous effects or at 0.25x.
- Never cut sheets with a tool that seeks by frame index (`references/lessons-learned.md` L1).

## 7. Stills in Edit mode (optional)
For texture or mesh checks without playback, a still from a fixed camera is fine (in the lab: Studio MCP
`screen_capture` with `camera_position` / `look_at_position`). Wait until textures have loaded (L3). Stills prove
appearance at one moment only, never timing or motion.

## 7b. Board traps (found 2026-12-05)

- Put one `film` call in one recording. Two calls in one recording mix passes on a board without a warning.
- `phase_board.py` searches inside the film only (the longest run of rising screen clock). Before that fix the
  slate after the END mark, whose clock repeats values of the last pass, was sometimes picked: a board that shows
  the empty stage for the last pass of a recording was made with the old tool.
- Burst sheets sample the first 0.38 s densely and then every 0.4 s. An effect whose hit comes late (a charge of
  one second) needs a phase board for the hit every time; the standard sheet skips it. Or process the recording
  with `-DenseAt <hit time>` (section 4): the extra `_dense.jpg` sheet has consecutive frames around the hit.
- A recording without the screen clock (some early reference videos) can enter a board only as sheet cells.
- A gameplay radius under a large airborne mass can only be proven with a floor-layers-only pass from above with
  markers (play the effect with everything but the ground, edge and seal layers switched off).
- `Cancel` and timers use the real clock: a client frozen for a test skips timed steps such as a fizzle. That is
  correct behaviour, not a bug of the effect.
- A film call plays its passes back to back: residue of the pass before (impact mist, smoke, embers with a life
  of two seconds) is still alive in the first cells of the next sheet. Leave a gap as long as the longest residue
  between passes (`gap` on the pass, and `spec.template` so the log names the passes that need one: section 2,
  "Residue between passes"), or reset the effect and wait before the next pass, and do not read the first cells of
  a sheet as "our start" without checking.
- Cell times on a board are good to one or two video frames (0.03 to 0.07 s). Do not read a difference of one
  cell between two builds as a timing change; count frames at 0.25x for that.
- The white-hot share is noisy on a light backdrop (the floor itself sits near the threshold): compare it only
  between cells of one recording, and prefer the dark backdrop for it.

## 8. The machine can void a take (found 2026-12-05)

A recording is evidence only if the frames inside the judged window arrived on time. During one night of this
package's own demos a foreign process exhausted the PC's memory; for about 25 minutes every recorded pass of three
agents had stalls of 0.1 to 2.4 s, one recording held 59 frames in 30 s, and nothing in the recorder said so.

- Before a take: free RAM of a few GB (`Get-CimInstance Win32_OperatingSystem`, `FreePhysicalMemory`). Log frame
  times per pass (a `RunService.RenderStepped` list written beside the pass). A frame over 50 ms inside the judged
  window voids the take: shoot it again and say which batches are void. Never score from a void take.
- Several Play sessions on one PC are fine while memory is free. When it is short, the window that is not in front
  suffers first (about one frame in 3 s was seen); with memory free, covered Studio windows recorded normally.
- The first use of a template or a reference in a Play session stalls a frame, and the first recording of a
  session can show a dark 3D view: play everything once and make one throwaway recording before the takes.
- Under load a long client `execute_luau` call can answer "Target is not reachable" although the code ran: start
  the film in a detached task and poll an attribute for its end.
- **Confirm the recording before the next take.** Once (kit patch 8) a recording folder was gone before it was
  processed, and nothing had said so. Right after the recorder stops: check that the `.mp4` exists and is not
  empty (`Get-Item "<path>"`), process it at once, and read the processor's line `slate ends at frame ...; video
  <n> frames <s>s`: about 30 frames per second of recording, far fewer means stalls. Only then film the next take.
- Do not pipe `process_batch.ps1` (or any script that runs ffmpeg) through `Select-Object -First`: the pipe closes
  and the script dies with exit 255.
- With several Studio instances open, read the `studio_id` twice before `start_stop_play`.
- Do not run ffmpeg (or any board tool) while a stress or frame-time run is going: one slash stress result was
  spoiled that way and had to be run again with nothing else running.
- **The frame cap is not the same in every Play session.** One baseline of the explosion demo was filmed in a
  session that ran uncapped (4 ms frames) and every later session at 60 fps. Read a second of frame times at the
  start of each session, write the cap beside the batch, and compare frame times and frame counts ("three white
  frames") only between sessions with the same cap; a baseline and its build belong in one session. The cap was
  also seen to flip **inside** one session (60 fps to uncapped and back, four times in one slash round, cause
  unknown): take a baseline before and after every stress or frame-time run, and drop a run whose two baselines
  disagree or whose frame times jump between the two levels.
- A real-time recording keeps about every second rendered frame. A flash of three frames is one or two cells:
  judge it, and count its white frames, from the 0.25x pass.
- When the runtime is re-installed in the middle of a round, write the runtime revision beside every take in the
  scorecard, and film the final boards again on the last revision. Numbers from two revisions are not one series.
- Firing two or three variants of a layer side by side in one frame makes tuning cheap: one recording, one camera,
  no take-to-take noise between them.
- **The cheapest matched before / after is the previous build frozen as a second module** (a copy of the module
  with another `KEY` and, if it spawns props, another props name; the sixth demo's `DEMO-ULTIMATE-R6` and `-R7`).
  Play it beside the new build in the same frame (side by side, 56 studs apart) or as a second pass of the same
  recording, and freeze working states per fault the same way, so one Play session films several. With a shared
  props name the old build's idle clean-up destroyed the new build's dummies in the middle of a film. Also play
  the frozen build beside the reference in every pair recording as a control (`visual-review.md` section 1b).
- Comparing builds: load each build as a temporary module with its own template key in one Play session, so the
  rows of a board share camera, light and frame cap; and before filming, diff the properties of the built
  templates across the builds. The diff proves which layers changed (and that nothing else did) in seconds:
  `require(game.ReplicatedStorage.VFXSkill.Testing.TemplateFingerprint).diff(templateA, templateB)` lists every
  instance and property that differs, `.report()` prints one hash per built template. Note the hashes before a kit
  update and compare after it: the same hash means the update builds the same effect (measured 2026-12-05: slash,
  aura and orb templates hashed the same on two kit revisions and in two places; 25 ms for a 702-row template). It
  compares what was built, not how the kit plays it, and it rounds to 4 decimals because float noise made two
  identical builds differ ("-0.0000" against "0.0000" in a rotated attachment). Limits in the module's header.
  Compose the rows with `testing/before_after_board.py` (section 4): it refuses rows that do not share the pass
  label, camera distance, slow factor and crop.
