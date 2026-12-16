# Animation and timing

Effects are sequences, not objects. This file gives the five phases with measured durations from the references, what
leads and what trails, the feel tools (hit-stop, shake, flash, FOV) with honest sources for their values, easing, how
to sync to body animation with this package, and how to verify timing to the frame.

Tags: **A** authored (layer data), **O** observed (sheet, screen clock +-0.02 s or recorder clock +-0.05 s), **I**
inferred. "Not established" = the audit has no evidence. Times are effect time from the cue unless stated.

## 1. The five phases

| Phase | Job | Reference behaviour |
|---|---|---|
| 1 Anticipation | gather, build tension, point the direction | LOVE: 1.6-1.8 s charge (swirl ring, heart, lightning, thrown chips), then a **dip**: windows close 0.3-0.4 s before the hit (A/O). CHARA: the **body** anticipates (>= 0.3 s wind-up); the slash VFX shows nothing before contact (O `evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg`) |
| 2 Activation | release, primary shape emerges | CHARA: visible within one frame of the fastest blade frame (+0.010 s, O). FIREBALL startup: first blob 0.15 s, full disc 0.28-0.30 s (O) |
| 3 Impact | focal point, flash, shock, secondary bursts | All impact layers on **one frame**; order from lifetimes and size curves. Whiteout 0.05-0.10 s (LOVE 3 frames at 30 fps; CHARA flashes 0.05-0.07 s life) (A/O) |
| 4 Follow-through | momentum continues, things expand, trails linger | CHARA band thins to one hot line by +0.21 s, glints hold the cut line to about +0.42 s (O `s04_L5`). LOVE pink mass from +0.2 s, spray 45-60 studs |
| 5 Dissipation | break up, decay, clean up | CHARA residue to +0.7-0.95 s; LOVE smoke to +2.6 s, clear by +2.8-2.9 s (O) |

Not every effect needs all five: the CHARA slash is phases 2-5 on the VFX side, with phase 1 carried by the body.
Phases overlap: LOVE's `glow2` halo is still alive under the flash (O `evidence/ref/LOVE-SKILL/s02b_impact_in_context_wide_1x.jpg`).

## 2. Measured durations per category

### Slash (CHARA-SLASH1/2, CHARA-COMBO; reconstructed preview)
| Item | Value | Tag |
|---|---|---|
| Body wind-up | 0.083-0.45 s (swing 1), 0.70-1.017 s (swing 2): >= 0.3 s | A (FK of the clip) |
| Contact | 2-3 frames above 150 studs/s (peak 219 studs/s); one slow frame before contact where the tip turns | A |
| Brake after contact | 113 -> 45 -> 14 studs/s within 0.05 s, then hold 0.15-0.25 s | A |
| Cue | first frame of peak tip speed: 0.467 s and 1.033 s (0.567 s apart) | reconstructed (no markers exist) |
| First visible | +0.010 s (hit 1), +0.017 s (hit 2) | O, screen clock |
| Peak | +0.043 to +0.08 s | O |
| Flash | white star 0.05 s, spiked impact 0.07 s lifetimes | A |
| Readable body | 0.15-0.2 s; thin line to about 0.3 s | O |
| Residue | to +0.71 .. +0.95 s | O |

### Explosion / multi-stage burst (LOVE-SKILL; reconstructed preview)
| Item | Value | Tag |
|---|---|---|
| First spark | 0.05-0.08 s after start | O |
| Charge readable | ring and heart by about 0.3 s; full 0.5-1.56 s | O |
| Dip | windows close 0.3-0.4 s before the hit | A/O |
| Build-up to hit | 1.6-1.8 s (first spark to peak 1.71-1.78 s) | O |
| Hit cue | 1.7 s; all 64 impact layers on one frame | A |
| Whiteout | white at +0.051 and +0.100, flare and dark-rimmed blobs at +0.151, pink mass from +0.199 | O `evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg` |
| Order inside the first 0.1 s | biggest at birth (Flash, needles `w`, `b`) -> next (`impat`, `a` at 0.04 s, `Impact` at 0.065 s) -> streaks, blobs, crescents | A (size curves, lifetimes) |
| Tail | spray +0.4..+1.1, dark smoke +1.0..+2.0, clear +2.8..+2.9 | O |

Smaller bursts: MAINEXP flash 0-0.15 s, fireball opaque to 55 % of a 0.5 s life, ring 0.15-0.25 s, smoke gone by
1.6-2.1 s (A/O, recorder clock). ICESHOT impact: flash +0.006 s, orb peak +0.1 s, shards +0.2..+0.4, glints to +1.3,
mist to about +2 s (O `evidence/ref/ICESHOT-1/r09_close_peak.jpg`).

### Orb (ORB; original playback)
| Item | Value | Tag |
|---|---|---|
| Entry | dark dot 0.15 s, dark blob and arcs 0.42 s, core and glare 0.55 s, ring complete 0.95 s, full about 1.05 s | O |
| Steady | **no global beat**; per-layer cycles 0.75 / 1 / 2 / 3 / 3-5 s overlapped; arcs change every frame; irregular glare flares | A/O |
| Holding a still image | rate x life >= 2 with transparency 1/0/1 (two copies always alive) | A/I |
| Exit | bright layers gone in < 1 s; halo and ray fan to about 2.35 s; rays to about 3 s; dark body last | O |

### Projectile (FIREBALL; reconstructed preview, scripted mover)
| Item | Value | Tag |
|---|---|---|
| Startup | nothing at 0.02 s, blob 0.15 s, disc 0.28-0.30 s, band 0.42 s, full about 0.55 s | O |
| Shutdown | unchanged to 0.23-0.25 s, band fades 0.25-0.36, bare disc 0.40-0.43, gone 0.49-0.50, empty 0.73-0.83 s | O |
| Visible tail | about speed x 0.15-0.3 s solid, up to speed x 0.5 s faint wisps | O/I |
| After a stop | tail gone in 0.15-0.2 s, nothing marks the stop (a weak point: target >= 0.3 s or hand off to an impact) | O |
| Hit-scan variant | ICESHOT: muzzle and impact flash on the same frame (+0.006 s) | O |

### Aura / persistent body (R6, KING, AQUA, GALACTIC, MONARCH; VOIDSTORM)
| Item | Value | Tag |
|---|---|---|
| Startup | particles are born invisible (transparency 1 -> 0 at mid-life -> 1), so a 0.3-0.7 s blank, then ramp | A/O (recorder clock) |
| Steady | body lifetimes 1-2 s, flashes 0.1-0.2 s, ground 1-1.6 s; **no period**, continuous overlap | A |
| Shutdown | beams switch off instantly; short slashes vanish in 0.15 s; ground 1.2-1.6 s and rays 3-5 s make the tail | A/O |
| Storm (VOIDSTORM) | ramp in and out each about the particle lifetime, 1.5-1.8 s; lightning flicker every 0.1-0.3 s | O |
| Tempo change | lifetime x k, flipbook rate / k, Rate / k keeps the population (`Kit.retime`) | A |

### Categories with no audited timing
Beams, lightning strikes, portals, healing, transformations, cinematic cameras: **not established**. Use the nearest
mechanism above (burst, persistent body, travel) and verify against your own authored action.

## 3. What leads and what trails

- **Leads:** body anticipation (wind-up, dip); in bursts the biggest-at-birth layers (flash, needles, core) whose size
  curves start at their maximum.
- **On the cue frame:** every impact layer fires together (`EmitDelay` 0). Do not stagger delays by a frame or two to
  fake order: order comes from lifetimes (needles < 0.2 s, body 0.5-0.9 s, residue 1-3.8 s on LOVE) and size curves.
- **Trails:** residue with drag (hangs), smoke (darkest, longest), glints that hold the line, mist.
- **Last to leave:** the dark body (ORB halo, LOVE smoke), not a bright speck.
- **Use EmitDelay** only for real stages (charge -> hit, a second hit, a delayed aftershock), as LOVE's 0 s / 0.1 s /
  1.7 s groups do.

## 4. Feel: hit-stop, shake, flash, FOV

The audited references contain **no camera or hit-stop scripts** (no drivers exist for ModelChara or Love). Their only
"flash" is the particle whiteout (0.05-0.10 s). Reference values for camera feel are therefore **not established**.

What the references do have that acts like feel:
- the authored body brake after contact (CHARA 113 -> 14 studs/s in 0.05 s, then a 0.15-0.25 s hold) reads as a built-in
  hit-stop;
- a one-frame whiteout plus a frame-wide streak (`s04_L2` +0.192) reads as a flash without touching the screen.

Package tools and their defaults (starting points, **not** reference-derived; tune and verify on captures):

| Tool | Call | Defaults in code | Note |
|---|---|---|---|
| Camera shake | `Kit.shake(mag, dur, freq?, rot?)` | freq 22 Hz, rot 0.01 rad per stud; decays as (1 - t)^2 | client only; bound after camera scripts |
| FOV kick | `Kit.fovPunch(delta, tIn?, tOut?)` | tIn 0.04, tOut 0.3 (doc example: -6) | restores the base FOV |
| Screen flash | `Kit.flash({ Brightness, Contrast, Saturation, Tint, In, Out })` | Brightness 0.2, In 0.02, Out 0.25 | ColorCorrection in Lighting; affects the whole screen |
| Hit-stop (AnimationTrack) | `Kit.hitStop(track, dur, roots?, slow?)` | track slowed; particles (TimeScale) and running mesh elements under roots at `slow` (default 0.05) | restores after dur; beam and light tweens and waiting cues are not held |
| Hit-stop (VFXAnim clip) | `Anim.hitStop(handle, dur, slow?)` | slow 0.03 x the clip's current speed; `dur` in normal-speed seconds (do not divide by speed) | markers ride the clip clock: each marker after a hold arrives later by the hold length |

Rules:
1. Feel fires on the impact cue, on the client of the player who caused or receives the hit only; never on a server.
2. Keep hit-stop shorter than the whiteout plus a few frames; measure it in a slow pass and in the 1x sheet. Values
   chosen for a demo go in the timing table as "authored", with the sheet that shows them.
3. Never use a screen flash to replace a missing impact shape; the shape must read with feel switched off.
4. Kit feel tools do not follow `opts.speed`; disable them in slow-motion review passes or scale them yourself.

## 5. Easing and curves

What the references use (A):
- **Biggest at birth** for flashes: LOVE `Flash` 29.4 studs shrinking over 0.2 s.
- **Fast growth, early peak** for bodies: LOVE `a` peaks at 0.04 s, `Impact` at 0.065 s; `b` 19 -> 72.7.
- **Opaque, then a fast fade**: MAINEXP fireball transparency 0 until 55 % of life, then fade.
- **Symmetric fade** for loops: transparency 1 -> 0 at mid-life -> 1 (auras, ORB sigil), rate x life >= 2.
- **Delayed reveal**: GALACTIC AuraPart transparency 0:1, 0.588:1, 0.691:0, 1:1.
- **Twinkle**: size curves that drop to 0 and return (MAINEXP Specs); multi-key flicker (ICE `Starts`, 18 keys).
- **Speed with drag** instead of a linear move: drag 3-9 on thrusts, flicks, sparks, residue.

Package helpers: `Kit.curve(fn, n, scale)` samples a function into a NumberSequence; `Kit.ease.outCubic`,
`outQuint`, `inCubic`, `inOutSine`, `pop` (fast up, slow down). Mesh elements: `Scale0` / `Scale1` with `Ease = "<name>"`.

**These five are all the keys there are (1.1.0).** Value at a quarter / half of the life: `outCubic` 0.58 / 0.88, `outQuint`
0.76 / 0.97, `inCubic` 0.02 / 0.13, `inOutSine` 0.15 / 0.5; `pop` rises to 1 at 0.43 of the life and is back at 0 at
0.87 (it does not end at 1: use it for a size or a flash, not for a move that must arrive). There is no linear key
(leave `Ease` out) and no overshoot or bounce key. A key of your own is one line before the first play,
`Kit.ease.outBack = function(t) ... end`, and is then valid as a mesh element's `Ease` (self-test "a key added to Kit.ease is used by a mesh element";
`SpinEase` with an added key was not tested). The same list is in the header of
`Kit.ease` in `scripts/VFXKit.luau`.
`VFXAnim` keys take Roblox easing styles per pose (`ease`, `dir`).

Rules:
1. Hero sizes ease out (fast start); never a two-key linear ramp on the primary.
2. Hero transparency holds near opaque for 40-60 % of life, then fades fast; avoid linear 0 -> 1 fades on shapes.
3. Loops: symmetric fades with overlap; no shared period across layers (pick cycle lengths that do not divide each
   other, as ORB's 0.75 / 1 / 2 / 3 / 3-5 s).
4. Twinkle with size dips, not with Rate pulses.

## 6. Sync to body animation

**Where the cue goes.** The fastest blade frame (CHARA: the first frame of peak tip speed), the foot plant, the hand
release; never the start of the clip. Place carriers where the weapon or hand is at that time:
`VFXAnim.partCFrameAt(rig, clip, t, partName)` returns the part's world CFrame at clip time `t` without moving the rig.

**Three ways to fire cues on time:**
| Situation | Use |
|---|---|
| Hand-keyed clip played by this package | `VFXAnim.clipFromPoses{ ..., markers = { { t = 0.467, name = "Hit1" } } }`, then `Anim.play(rig, clip, { onMarker = function(name) ... end, speed = s })`; markers fire at exact clip time, also in slow motion |
| Published AnimationTrack with markers | `Kit.bindMarkers(track, { Hit1 = function(param) ... end })` |
| Published AnimationTrack without markers | `Kit.syncToTrack(track, { { t = 0.467, fn = function(lateBy) ... end } })`: fires when `TimePosition` passes `t`; survives speed changes, hit-stop and loops; `lateBy` says how late (Heartbeat granularity) |

Rules:
1. Play the effect and the body from the same clock: in review passes give `Anim.play` the same `speed` as `Kit.play`
   (`opts.speed`). A slow-motion pass where only the particles slow down proves nothing.
2. Body: >= 0.3 s anticipation, 2-3 contact frames above 150 studs/s, 0.15-0.25 s hold (CHARA, A). A slash on a body
   without a wind-up and a brake reads weak no matter what the VFX does.
3. Multi-hit: one template per hit, each with its own cue and carrier placement; mirror orientation per swing (CHARA
   rotation -100 vs 60).
4. Gameplay sends the cue (a remote or a local input); the effect never waits for a server round trip to start on the
   attacker's client.

## 7. Frame-accurate verification

1. Film with `VFXCapture.film` (`testing/capture-workflow.md`): it draws the slate and the on-screen clock that the
   sheet tool reads, so sheet labels are real effect time (screen clock, about +-0.02 s).
2. Passes for timing: `close` at `slow = 0.25` with `span` = the first 0.6-1.0 s (shows each frame of the cue), plus the
   same view at 1x. At 0.25x, 30 fps video samples effect time every ~0.008 s.
3. Read the cells: first visible frame, peak frame (the `_peak.jpg` sheet marks the biggest change against the
   pre-trigger frame and states `peakTime`), when the primary thins, last residue, clear.
4. Fill the **observed** column of `templates/timing-table.md` next to **authored** and **reference**. Tolerance: first
   visible within one 30 fps frame (0.033 s) of the authored cue; other phase times within 0.05 s of the plan or the
   change is explained.
5. Check the sheet title: "(screen clock)" is exact; "(recorder clock)" is good to about 0.05 s; anything else means the
   clock was not read: refilm.
6. Never take times by seeking a video by frame index: the recorder writes variable-frame-rate video
   (`references/lessons-learned.md`).
7. Body sync: film the rig and effect together (`player` and `side` views) and confirm the first visible frame sits on
   the contact pose, not before the wind-up ends and not after the brake.
