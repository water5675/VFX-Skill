# Performance and production readiness

Answers BRIEF section 12. Reference budgets come from the inventory (`inventory/<KEY>.json`, `particle_budget`) as tabled
by the census of the reference dumps (lab scripts `tools/census_budget.py` -> `analysis/census_budget.txt`, and
`tools/census_overdraw.py` -> `analysis/census_overdraw.txt`). The procedure for measuring and the exact meaning of each
tool's numbers are in `../testing/clean-place-and-performance.md`; this file gives budgets, techniques and decisions.
The only frame-time numbers so far are the round-2 capture numbers in section 10, taken on one machine in Studio Play;
no GPU or device measurement exists. Every other such number below is marked "to be filled from demo tests" or "not
established".

## 1. Reference budgets by category (authored data)

| Category | Key | Emitters / beams / trails / lights | Burst particles | Steady (Rate x life) | Notes |
|---|---|---|---|---|---|
| Slash (one hit) | CHARA-SLASH1, CHARA-SLASH2 | 48 / 0 / 0 / 0 | 77 | 0 | two-hit combo CHARA-COMBO: 96 layers, 154 particles |
| Explosion, hero | LOVE-SKILL | 292 / 0 / 0 / 0 | 824 | window-emitted ~7,600; ~3,400 alive at the charge peak (`love-analysis.md`) | inventory steady figure 0 counts only Enabled layers |
| Explosion, small | MAINEXP | 20 / 0 / 0 / 0 | 134 | 0 | |
| Explosion, small | ARZIE-PURPLE, ARZIE-BLUE | 35 / 0 / 0 / 0 | 313 | 0 | |
| Projectile + hit | ICESHOT-1..6 | 64 each | 568 | 20 | ICE-BARRAGE = six shots: 384 layers, 3,408 burst |
| Projectile, travel | FIREBALL | 9 / 0 / 1 / 0 | 0 | 89 | |
| Orb | ORB | 19 / 2 / 0 / 1 | 3 | 227 | |
| Environmental | VOIDSTORM | 206 / 6 / 0 / 0 | 0 | 3,373 | |
| Aura, typical | R6-AURA, KING-AURA, AQUA-PART, AQUA-AURA, MONARCH-*, GALACTIC-AURA | 9-56 emitters, up to 160 beams | 0-46 | 385 / 459 / 500 / 580 / 591 / 870 | 400-900 alive whatever the layer count |
| Aura, heavy | CARNAGE | 171 / 0 / 0 / 1 | 429 | 3,364 | scripted bursts of 200 every 5-8 s on top |
| Aura, outlier | LQ-POWER-DROP | 9 / 0 / 0 / 0 | 0 | 5,443 | highest steady count with 9 layers: tiny particles (area proxy 5,229 studs^2) |
| Trail demo | TRAIL-2 | 15 / 0 / 5 / 0 | 0 | 767 | |

Reading (I): layer count is not cost. LQ-POWER-DROP has 9 layers and the most live particles; GALACTIC-AURA spends 160
beams and few particles; LOVE-SKILL spends 292 layers but its burst is 824 particles. Budget by live particles and by
screen area, not by the number of emitters.

## 2. Overdraw

Overdraw (pixels blended per frame) follows sprite area on screen, not coverage inside the texture: the GPU blends the
whole quad, so a thin needle on a 76-stud sprite costs like a 76-stud blob (`texture-design.md` section 1).

Proxy: particles x (peak size + envelope)^2, studs^2, every layer alive at once (the same formula as
`Kit.estimate().screenArea`; census of the reference dumps, `tools/census_overdraw.py`):

| Key | Particles (upper bound) | Area proxy (studs^2) | Largest layer (area) |
|---|---|---|---|
| CARNAGE | 3,413 | 2,370,658 | `Particle_4` (248,497) |
| ICE-BARRAGE | 3,510 | 748,946 | `HIT EFFECTS 2` (24,611) |
| LOVE-SKILL | 4,503 | 578,923 | `w` needle pair (175,508) |
| MONARCH-FLAMES | 599 | 206,251 | `1` (29,789) |
| ICESHOT-1 | 585 | 124,824 | `HIT EFFECTS 2` (24,611) |
| FIREBALL | 111 | 115,581 | `Spec19` (42,792) |
| VOIDSTORM | 3,369 | 110,367 | `glow2` (14,334) |
| ARZIE-PURPLE | 313 | 49,677 | `darker one` (5,866) |
| KING-AURA | 554 | 40,338 | `Circular Smack` (10,332) |
| MAINEXP | 134 | 37,031 | `Crescent1` (6,055) |
| ORB | 244 | 24,167 | `ray` (18,526) |
| GALACTIC-AURA | 870 | 21,383 | `Blurred Spec 1` (6,049) |
| CHARA-SLASH1 | 77 | 2,833 | `ShardsFlipbook` (400) |
| LQ-POWER-DROP | 5,443 | 5,229 | `in` (729) |

Rules (I, from the table):
1. One or two huge layers dominate: FIREBALL's `Spec19` (size about 92 studs) is 37 % of its area; ORB's `ray` 77 %;
   LOVE's `w` needles (30 particles at 76.5 studs) 30 %. Check the biggest layer first when cutting cost.
2. Thin textures on big sprites inflate the proxy without filling the screen visibly; still treat them as real fill.
   Prefer a beam or a squashed small sprite for a long thin streak.
3. The proxy ignores distance and transparency: a faint 29-stud ground disc (KING-AURA) costs like an opaque one.
4. Particle count alone misleads: LQ-POWER-DROP has the most live particles of any key (5,443) but an area proxy of
   5,229, below ORB's 24,167 with 244 particles; CARNAGE's 3,413 particles carry 2.37 million.

Not established: pixel overdraw and GPU time per effect (the package has no GPU measurement; the MicroProfiler's use is
not documented here). Test: same camera, `VFXCapture.baseline(3)` then `stress(play, 10, 0.05, dur + 0.5)` on a low-end
device client, compare `frameMsP95`.

## 3. Budgets to start from (inferred from the references; adjust after measuring)

| Effect type | Live particles at peak | Area proxy target | Beams / trails / meshes | Basis |
|---|---|---|---|---|
| Single melee hit | 50-150 | under 10,000 | 0-2 mesh elements optional | CHARA-SLASH1 77 / 2,833 |
| Combo (3 hits) | 150-450 over 1.5 s | under 30,000 | | CHARA-COMBO x 1.5 |
| Small explosion | 100-350 | 40,000-60,000 | 1-2 mesh elements | MAINEXP, ARZIE |
| Ultimate | 800-3,500 | up to 600,000, once per minute or rarer | 3-6 mesh elements | LOVE-SKILL |
| Projectile travel | 50-120 alive | under 120,000 | 1-2 trails | FIREBALL |
| Persistent aura per character | 300-900 alive | under 40,000 | beams for skins | aura family |
| Orb / idle loop | 200-300 alive | under 25,000 | 2 beams | ORB |

Several players at once multiply these: a 10-player server with an aura each at 600 alive is 6,000 particles before any
attack. Keep auras at Tier-scaled counts and cut their ground layers at distance (section 6).

## 4. Mesh complexity, instance counts, texture memory

- **Mesh**: kit templates 8-960 triangles (`mesh-vfx.md` section 5); the sword prop 2,138. The references spend no
  triangles on VFX meshes. A mesh element costs one MeshPart plus its Decals; keep 1-6 per effect and prefer `ring_flat`
  (128) or `crescent_flat` (252) over `sphere` (960) when the camera does not circle the shape.
- **Instances**: `Kit.estimate(root)` counts emitters, beams, trails, lights, meshes, decals and distinct textures.
  Every concurrent `Kit.spawn` is a full clone (the self test confirms 5 overlapping spawns use 5 instances); the pool
  keeps at most `Kit.poolMax = 12` idle clones per template, extra clones are destroyed on return.
- **Two estimates of live particles.** `Kit.estimate(root, q).peakParticles` is an upper bound: it adds every burst as
  if they were alive together. `Kit.liveCurve(root, quality?, dt?)` returns `{ peak, peakTime, curve, loopSteady,
  quality }`: the expected number of live particles over time from the cue data (bursts, windows and loop emitters
  with their lifetimes), a tighter number. It is a model, not a measurement. Self-test: "liveCurve peak lies between
  the biggest burst and the estimate bound". On the explosion demo it gives 199 / 589 / 1,913 at quality 1 / 2 / 3.
- **A staged effect: one table** (1.1.0 pass 2b). `Kit.estimateTable({ { "Gather", gatherTemplate }, { "Finisher",
  finisherTemplate }, ... })` runs `Kit.estimate` for every stage at quality 3, 2 and 1 and returns `{ text, rows,
  notes }`; `print(t.text)` gives one line per stage with beams / emitters / peak particles per quality, then mesh
  elements, lights and textures at quality 3. A stage's root is whatever `Kit.estimate` takes (a list such as
  `{ template, { shard, 12 } }` too). A stage whose layers the module drives itself is marked `*` and its note is
  printed: its numbers are not its cost. Stages are counted one by one, so a texture two stages share counts in
  each. Self-test: "estimateTable gives one row per stage and one estimate per quality". A filled table:
  `categories/ultimates.md`, "Cost".
- **Textures**: count distinct ids per effect (`Kit.estimate().textures`). The references reuse a small kit per effect
  (LOVE-SKILL one 12-texture kit on 17 carriers) and share 86 ids across roots. Our library is 1024 x 1024 for flipbooks;
  1024 x 256 for strips. GPU memory per texture after Roblox's compression: not established (no measurement tool in the
  package). Rule: reuse textures across layers and effects; use 512 singles for small sprites.

## 5. Client playback, network, gameplay separation

- Play every cosmetic effect on clients. The server sends a cue (effect name, CFrame or attachment owner, seed, quality
  hint) through one RemoteEvent; it never parents effect instances into the Workspace (server-created instances replicate
  to every client, that is the expensive path). Sketch: `scripting-and-runtime.md` section 2.7.
- Damage and hit detection stay in gameplay code; the effect never decides a hit. `Kit.projectile` raycasts for visuals
  only; the server runs its own check.
- One message per cast, not per layer: the template already holds the timing.
- Feel (`Kit.shake`, `Kit.fovPunch`, `Kit.flash`, `Kit.hitStop`) only on the client of the player involved.

## 6. Quality levels and distance

- `Kit.quality` (global) or `opts.quality` per play, 1..3. A layer with `Tier = t` fires only when quality >= t; counts and
  rates scale by `Kit.tierScale = {0.45, 0.7, 1}`. `Kit.estimate(root, q)` gives the static cost of a profile.
- **Tiers keep instances (measured, 1.1.0).** A tier decides whether a layer fires, not whether it exists: the kit
  clones the whole template at every quality. One cast of each demo peaks at the same instance count at quality 2
  and 3 (slash +213 / +207 to +212, explosion +222 / +222, aura +285 / +285, orb +186 / +177 to +186, projectile
  +290 / +290: `evidence/tests/KIT11/README.md`, "Quality and instances"), and the blind trial's ultimate held 320
  live instances at quality 1 against 324 at 3 for two casts. So a quality level lowers particles, overdraw and
  enabled emitters; it does **not** lower instance count, clone time or memory. Report instance counts as "equal at
  every quality" and take the saving from `Kit.estimate(root, q)`. Where the clone itself is the cost (many copies
  in one frame: 8 auras started together cost one 53 to 68 ms frame, `examples/DemoAura.md`), the tools are
  `Kit.prewarm`, pooling, spreading the starts over frames, or a separate smaller template for the low profile that
  the module picks itself; the last one is a pattern, not tested in this package.
- A `Tier` above 3 is never fired by `Kit.play` / `Kit.loop`: use it only on layers the module drives itself, and
  give that module an estimate of its own (`testing/clean-place-and-performance.md` section 2, "Module-driven
  templates").
- Assign tiers so the low profile keeps the read:

| Tier | Keep | Examples |
|---|---|---|
| 1 | primary silhouette, its dark partner, the impact flash or contact frame, the action cue | CHARA `Slash` crescent + ink, Impact524; LOVE heart, Flash, shock ring |
| 2 | secondary shapes and motion lines | speedlines, shards, second ring, beams |
| 3 | residue and sparkle | specks, drag smoke, dust sheets, extra trails |

- Test at quality 1: film the 1x sheet; pass = silhouette, cue and impact still read (`../testing/clean-place-and-performance.md`
  section 4). If not, move the missing layer to Tier 1 and cut elsewhere.
- Distance (proposal, untested in the kit): the ORB's detail layers stop reading from 60 studs and only the core and dark
  ring remain at 120 (O, `evidence/ref/ORB/s10_gameplay_distance_30.jpg`, `s10_gameplay_distance_60.jpg`,
  `s10_gameplay_distance_120.jpg`). Pass `quality = 2` beyond about 60 studs and `quality = 1` beyond about 120 studs;
  skip purely cosmetic effects of other players beyond the distance where they are a few pixels.

## 7. Pooling, cleanup, simultaneous effects

- `Kit.spawn` takes a pooled clone or makes one, places it, plays it and returns it after `Kit.duration` (soft cancel:
  after the plan duration; hard cancel: at once). `Kit.prewarm(template, n)` before the first cast avoids a clone hitch
  on the first hit (expected benefit; not measured).
- **Preload content, then measure the first play of a fresh session.** In the demo place (lead, 2026-12-05), the
  Hollow Purple cutscene's first play after a fresh Play start had a 79 ms frame (texture streaming). The second play
  had 25 ms. Its `preload()` had already run first, and it covered:
  - `Kit.preload`, which runs `ContentProvider:PreloadAsync` over every texture id;
  - `Kit.prewarm`;
  - `PreloadAsync` on its meshes and the title font.
  So:
  - Preload every content id the effect uses (textures, MeshPart / SpecialMesh meshes, SurfaceAppearance maps through
    `Kit.preload`, fonts, sounds), and call `PreloadAsync` on the template instances too.
  - Measure the worst frame on the first play after stopping and starting Play. A replay hides the hitch.
  - If it still hitches, draw each template once before it matters (behind a loading screen; untested).
  Details: `../craft/cinematics.md` section 9.
- Clean state after any run: `workspace.VFXKit_Live` empty, `Kit.activeMeshes() == 0`, no emitter left enabled. The
  self test checks all three; `VFXCapture.stress` reports `leakedInstances` and `leftEnabled`.
- Persistent effects: `Kit.loop` + `Stop()`; the outro fires and `onDone` waits for the tail.
- The references have no pooling and no cleanup: their emitters stay in the Workspace and loop forever (CARNAGE's
  scripts emit every 5-8 s indefinitely, `scripting-and-runtime.md` section 1.2). Do not ship reference roots as they are.
- Simultaneous effects: test a single cast, a repeated burst (5 casts spaced by the duration), an overlapping burst (5
  casts 0.25 s apart) and many at once (10 casts 0.05 s apart), exactly as in the measurement plan of
  `../testing/clean-place-and-performance.md` section 3.

## 8. Safe cancellation, respawn, missing attachments

- Interrupt: keep the handle; `Cancel(false)` lets living particles finish (use when a combo is interrupted), `Cancel(true)`
  clears everything (use on death, teleport, cutscene).
- Respawn: on `Humanoid.Died` hard-cancel every handle tied to that character and stop its loops; restart auras from
  `CharacterAdded` with fresh attachments. The kit has no built-in respawn handling (confirmed by reading the source).
- Missing attachments: the kit does not check that a weld target or an attachment still exists (confirmed by reading the
  source). Guard before spawning (sketch, untested):

```lua
local function spawnOn(template, part, opts)
	if not (part and part:IsDescendantOf(workspace)) then return nil end -- owner gone: skip the cosmetic effect
	opts = opts or {}
	opts.weldTo = part
	return Kit.spawn(template, part.CFrame, opts)
end
```

- Behaviour when a `weldTo` part is destroyed mid-effect: not established (test in `scripting-and-runtime.md` section 2.5).

## 9. Reusable effect modules

- One ModuleScript per effect family with `build()` returning a template and optional `play(cf, opts)`; variants come from
  `Kit.retime`, `Kit.rescale`, `Kit.retint` on a clone of the template, built once at load, never per cast.
- Templates live in ReplicatedStorage (or are built on the client at load); clones live in `VFXKit_Live`.
- Keep the layer table (`../templates/layer-table.md`) beside the module so tiers and roles stay visible.

## 10. Measurements (to be filled from demo tests)

Conditions to record per row: Studio version, machine, window size, graphics quality, place (clean or authoring), quality
level, simultaneous count. Compare frame times with `VFXCapture.baseline(3)` taken just before.

| Effect | `Kit.estimate` (emitters / peakParticles / screenArea) | Case | Instances before / peak / after | frame ms avg / p95 / max vs baseline | leakedInstances / leftEnabled |
|---|---|---|---|---|---|
| Demo 1 slash | to be filled from demo tests | single / repeated / overlapping / many | to be filled from demo tests | to be filled from demo tests | to be filled from demo tests |
| Demo 2 explosion | to be filled from demo tests | same | to be filled from demo tests | to be filled from demo tests | to be filled from demo tests |
| Demo 3 aura | to be filled from demo tests | persistent x N | to be filled from demo tests | to be filled from demo tests | to be filled from demo tests |
| Demo 4 orb | to be filled from demo tests | persistent | to be filled from demo tests | to be filled from demo tests | to be filled from demo tests |
| Demo 5 projectile | to be filled from demo tests | single / volley | to be filled from demo tests | to be filled from demo tests | to be filled from demo tests |

**Only same-session differences count.** Frame-time numbers depend on the session's frame rate: round 3 of the slash ran
at about 240 fps (baseline P95 5.44 ms), round 2 at about 60 fps (baseline 17.84 ms). The explosion's frame times moved by
several ms between sessions with an unchanged effect. Always give the baseline of the same session and state the
frame-rate cap next to a measurement, and compare differences, not absolute values. Stress runs from different sessions
cannot be compared unless the cap is known.

Capture numbers (rounds 2 to 4; each row carries the baseline of its own session):

| Demo | Quality | Modelled peak live particles (`Kit.liveCurve`) | 20 plays in a row, frame time P95 | Baseline P95 (same session) | Leaks |
|---|---|---|---|---|---|
| Solar Bloom (explosion, BUILD 23), round 2, 2026-12-04 | 3 | 1,913 | 24.32 ms | 18.09 ms | none |
| Solar Bloom, round 2 | 1 | 199 | 18.34 ms | 17.98 ms | none |
| Violet Rend (slash, REV 2), round 2 (about 60 fps) | 3 | 38 to 52 per cut | 18.16 ms | 17.84 ms | none |
| Slash, round 3 (about 240 fps): 20 overlapping cuts | not stated | not stated | 5.60 ms | 5.44 ms | not stated |
| Slash, round 3 (about 240 fps): 20 replays | not stated | not stated | 6.06 ms | 5.44 ms | not stated |
| Solar Bloom (explosion, BUILD 27), round 3: quality 3 | 3 | 1,709 (at 1.62 s) | +3.9 to +4.0 ms over baseline | 18.03 ms | not stated |
| Solar Bloom, round 3: quality 2 | 2 | 648 (at 1.62 s) | +2.8 ms over baseline | 18.03 ms | not stated |
| Solar Bloom, round 3: quality 1 | 1 | 224 (at 1.40 s) | +0.0 ms over baseline | 18.03 ms | not stated |
| Slash, REV 4, round 4 (capped at 60 fps): 20 x both cuts every 0.25 s | 3 | 74 / 77 per hit (cut 1 / cut 2) | 17.85 ms (average 16.67 ms) | 18.19 ms (average 16.66 ms) | none |
| Slash, round 4: 20 x `D.play` | 3 | as above | 17.93 ms (average 16.66 ms) | 18.19 ms (average 16.66 ms) | none |

Round 3 explosion (20 plays in a row, recorder off): modelled peak live particles 224 / 648 / 1,709 at quality
1 / 2 / 3 (`examples/DemoExplosion.md`, section on robustness; BUILD 23 had 199 / 589 / 1,913). Where the quality-3 cost
sat: switching layers off put about 1.8 ms on the 29 mesh elements and about 1.1 ms on the tail ring.

Round 4 slash particles per hit, cut 1 / cut 2: 74 / 77 at quality 3, 50 / 54 at quality 2, 30 / 30 at quality 1.

Kit change after round 3: mesh elements now skip property writes whose value did not change since the last frame (size
and pivot offset while the scale holds, the pose while nothing moved, transparency while the fade holds). With many
elements alive the writes were the cost. The effect on the explosion's quality-3 number is being measured in round 4;
until then the gain is not quantified.

Measured in Studio Play on the lab PC with the recorder off; one machine, so read them as relative costs. The particle
column is modelled, not counted.

Not established, with the test that would settle it:
- Mobile cost: run the stress cases on a phone client (Studio's device emulator changes the screen, not the GPU, and does
  not count).
- Roblox graphics-quality setting interaction with our tiers: run the same stress case at graphics quality 1 and 10.
- Texture memory per effect: read the memory categories in Studio's Stats panel before and after `Kit.prewarm`.
- Network cost of the cue message: measure Remote traffic with 10 casts per second in a 2-player test server.

Related: `../testing/clean-place-and-performance.md`, `scripting-and-runtime.md`, `particle-systems.md`,
`mesh-vfx.md`, `texture-design.md`, `cross-reference-studies.md`.
