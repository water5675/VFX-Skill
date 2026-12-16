# Cinematic sequences

**Start from (1.2.0):** `../craft/cinematics.md` and `../craft/recipes/ultimate.md` (the clock). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "make the finisher feel cinematic", "camera zoom and shake on the big hit", "hit-stop / freeze frame on contact", "slow motion on the last blow", "sync the VFX to my animation", "screen flash when the ultimate lands", "short cutscene for the boss intro".

This file owns **camera feel and the shared clock**: shake, FOV punch, screen flash, hit-stop, slow motion, scripted camera moves, and how effect cues stay locked to body animation. The effects themselves come from the other category files.

**No direct example exists.** No reference in the library moves the camera, uses hit-stop or plays a cutscene. The only effect timed against a body animation is CHARA-COMBO, and even there the cue times are reconstructed (the rig has no markers and nothing in the place plays the clip). LOVE-RIG has no animation at all. Everything about camera and cut timing below is a proposal; the animation-timing numbers are measured on CHARA-RIG.

## What the player must read
- **Gameplay need:** the moment of contact (who hit whom, when), without losing control or orientation. A cinematic beat must never hide an incoming attack from a player who can still act.
- **Camera distance:** the camera is the subject here. Two audiences: the player who triggered it (camera feel allowed) and everyone else (their camera is theirs; they see only the world-space effect).
- **The one thing:** contrast in time. Slow, readable anticipation; 2-3 frames of contact; a freeze or hold; then release. Camera feel punctuates the contact frame, it does not replace it.

## Reference evidence
| Key | What it shows for cinematics | Evidence |
|---|---|---|
| CHARA-RIG | body timing: ~0.35 s anticipation, contact over 2-3 frames (tip 178-219 studs/s), 2-frame brake, holds of 0.17 s and 0.25 s; torso yaw 120-220 degrees per swing; no markers | `evidence/ref/CHARA-COMBO/s06_body_only_side_slow_0_25x.jpg`, `s06_body_only_top_slow_0_25x.jpg`, `s06_pose_t_0_450_top.jpg`, `s06_pose_t_0_467_top.jpg`, `s06_pose_t_0_483_top.jpg` |
| CHARA-COMBO | cue on the fastest frame (0.467 s, 1.033 s; gap 0.567 s); no VFX before contact; residue plays in the hold; first VFX frame +0.474 / +1.050 at 0.25x | `evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg`, `s01_wide_1x.jpg`, `s04_L5_all_layers_slow_0_25x.jpg` |
| LOVE-SKILL | staging without a body: charge, dip, one-frame climax (whiteout 0.05-0.1 s) | `evidence/ref/LOVE-SKILL/s02b_impact_alone_wide_slow_0_25x_first_0_7s.jpg`, `r05_wide.jpg` |
| KIT-SELFTEST | `Kit.fovPunch(-8, 0.04, 0.2)` returns the FOV to its start value; `Kit.flash({Brightness = 0.3, In = 0.02, Out = 0.2})` returns to neutral; `Kit.shake` on a fixed camera moves it, stays bounded and returns exactly; `Kit.hitStop` slows particles and holds mesh elements, then restores; `Kit.resetFeel` puts field of view and flash back at once | `evidence/tests/KIT-SELFTEST/k01_wide.jpg` (the self-test sheet; the camera checks are console results, not pictures) |

Docs: `../references/effects/CHARA-RIG.md`, `../references/effects/CHARA-COMBO.md`, `../references/effects/LOVE-RIG.md`, `../references/studies/chara_study.md`, `../references/animation-and-timing.md`, `../references/scripting-and-runtime.md`.

## Construction principles
1. **One clock.** The body animation is the master clock. Fire effect cues from the track's time (`Kit.syncToTrack`) or its markers (`Kit.bindMarkers`), never from a separate `task.delay` chain started at the same moment; the two drift as soon as anything changes speed.
2. **Cue on the fastest frame, not the pose.** CHARA's hits land at peak tip speed (0.467 s, 1.033 s), not where the arm looks extended. Find the frame with `VFXAnim.partCFrameAt` (tip position per frame) or a 0.25x body-only capture.
3. **Anticipation is the body's job.** CHARA shows nothing before contact; the 0.35 s wind-up sells it. Add a charge effect only when the ability needs a warning (`charge-ups.md`), not to fill the wind-up.
4. **Feel stacks on the contact frame only.** Hit-stop, shake, FOV punch and flash all start on the same cue as the impact sprites. A second dose goes only on a later, bigger hit (finisher, climax).
5. **Scale feel to the hit.** Light hits: hit-stop alone or nothing. Heavy hits: hit-stop + small shake. Finisher or ultimate climax: all four. If every hit shakes, none reads as heavy.
6. **Hold after the hit.** CHARA holds 0.17-0.25 s after each swing; that is where residue and camera recovery happen. Do not cut or move the camera inside the hold.
7. **Camera feel is local.** `Kit.shake`, `fovPunch` and `flash` return at once on the server (they check `RunService:IsClient()`). Fire them only on clients that should feel the hit (attacker, victim, near bystanders); the world-space effect is the same for everyone.
8. **Slow motion is one number everywhere.** `Kit.spawn` / `Kit.play` `speed`, `Kit.timeline():play({speed})`, `VFXAnim.play{speed}` and the AnimationTrack speed must all change together. Camera feel is not slowed (`../testing/capture-workflow.md`).
9. **Never take the camera for long in multiplayer.** A scripted camera move longer than ~1 s, or during a fight others can still act in, belongs only to the attacker or to a true cutscene where everyone is safe (proposal).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | LOVE-SKILL |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | LOVE-SKILL |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | LOVE-SKILL |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | LOVE-SKILL |
| 87970239798298 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c3) | PE | none | 1.11 | 124.2 | 6.1 | VPar | LOVE-SKILL |
| 89816655384560 | smoke flipbook: 4x4 faint wisps (wall 01 r3 c4) | PE | 4x4 OneShot | -0.70 NEG(34) | 6.3 | 3.9 | VPar | LOVE-SKILL |
| 9732664178 | other: 4x4 thin curly wisps (wall 01 r3 c5) | PE | 4x4 OneShot | 0.32 | 20.7 | 3.2 | VPar | LOVE-SKILL |
| 110017652984281 | ring: 4x4 small dotted ring frames (wall 07 r1 c5) | PE | 4x4 OneShot | 0.50 | 3.1 | 20.0 | VPerp | LOVE-SKILL |
| 12758468376 | other: 4x4 heart flipbook, white (wall 07 r2 c4) | PE | 4x4 OneShot | 1 | 4 | 2.1 | FC | LOVE-SKILL |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Key numbers | Status |
|---|---|---|---|---|
| Master clock | AnimationTrack + `Kit.syncToTrack(track, cues)` (no markers needed; survives speed changes, hit-stop, looping) or `Kit.bindMarkers` | caster | cues from fastest frames (CHARA 0.467 / 1.033) | API in kit; CHARA cues reconstructed |
| Clock for unpublished clips | `VFXAnim.play(rig, clip, {onMarker})` (drives Motor6D.Transform; Pause, Seek, speed) | caster rig | clip markers at exact times | API in kit; for preview and lab, not shipped animations |
| Non-body cues | `Kit.timeline():at(t, fn):play({speed})` | world | absolute times | API in kit; not in KitSelfTest |
| Hit-stop | `Kit.hitStop(track, dur, {roots}, slow)` (track slowed; particles and running mesh elements under the roots at `slow`, default 0.05) or `VFXAnim.hitStop(h, dur, slow)` (follows the clip's speed; `dur` in normal-speed seconds) | track + listed effect roots | no reference; proposal 0.05-0.08 s light/heavy, up to 0.12 s finisher; the slash demo uses 0.07 and 0.09 s | mechanics tested (KitSelfTest, VFXAnim Play test); lengths are proposals |
| Camera shake | `Kit.shake(mag, dur, freq, rot)`; additive, decays as (1 - t)^2; RenderStep at Camera + 10 | client camera | kit defaults freq 22 Hz, rot 0.01 rad per stud; self-test call 0.6 studs / 0.25 s | tested on a fixed camera (bounded, returns exactly); magnitudes are proposals |
| FOV punch | `Kit.fovPunch(delta, tIn, tOut)`; negative = zoom in | client camera | kit doc example -6, 0.04, 0.3; self-test -8, 0.04, 0.2 returns to rest | tested (return) |
| Screen flash | `Kit.flash{Brightness, Contrast, Saturation, Tint, In, Out}` via one ColorCorrectionEffect in Lighting | client | kit doc example Brightness 0.25, Contrast 0.15, Tint "#ffe9d0", In 0.02, Out 0.3; self-test 0.3 / 0.02 / 0.2 returns to neutral | tested (return) |
| Scripted camera move | game code: `Camera.CameraType = Scriptable`, set `CFrame` every frame in a RenderStep below Camera + 10 | client | no reference; proposal | untested |
| Slow motion | same `speed` on spawn, timeline, animation | all | proposal 0.25-0.5 for a finisher, under 1 s real time | `speed 0.5` tested on `Kit.spawn` |

## Timing
Contact beat built on CHARA-RIG (clip times are CHARA's swing 1; feel values are proposals):
| Beat | Time | Content | Source |
|---|---|---|---|
| Anticipation | 0.083-0.45 s | body only; optional faint charge | CHARA-RIG |
| Contact | 0.45-0.483 s (2 frames) | cue at 0.467: impact sprites, hit-stop, shake, FOV punch, flash | CHARA-COMBO cue |
| Hit-stop | +0 to +0.06 s | track at speed 0.05 (`slow`, floor 0.02), impact particles at TimeScale x 0.05, running mesh elements held | length is a proposal; mechanics tested |
| Brake | 2 frames after release | body brakes; impact plays on | CHARA-RIG |
| Hold | 0.533-0.70 s | residue, shake decays, FOV returns (tOut 0.2-0.3) | CHARA-RIG hold 0.17 s |
| Next beat | 0.70 s | next anticipation | CHARA-RIG |

Feel lengths stay inside the hold: shake `dur` <= hold, FOV `tIn + tOut` <= hold + 0.1, flash `In + Out` <= 0.35 (proposal). A finisher can extend the hold to 0.4-0.6 s and use a 0.3 s slow-motion window (proposal).

## Worked authoring decision
- **Request:** "Make the third hit of my sword combo a cinematic finisher: freeze on contact, camera kick, slow residue."
- **Gameplay need:** the attacker feels the finisher land; the target and bystanders still see a clean world-space hit and keep control; the combo window after the finisher is unchanged.
- **Technique:** effects from `slashes.md` and `multi-hit-combat.md` (finisher variant); feel from this file: `Kit.hitStop` 0.08 s on the track and the finisher root, `Kit.shake` small, `Kit.fovPunch` negative, `Kit.flash` warm tint; no scripted camera (combo is in open play).
- **Anchor / space:** effect root at the HumanoidRootPart CFrame at the cue (world space, like CHARA); feel on the attacker's client only; the victim gets a smaller shake and no FOV change (proposal).
- **Cue timing:** `Kit.syncToTrack` cue on the fastest frame of the third swing; all feel calls in the same cue function; nothing on the wind-up.
- **What the player reads at 15 studs (attacker camera):** a heavy pause on the blade, a short zoom-in kick and shake, a warm flash, then residue drifting in the hold. Bystanders at 50 studs see the slash and residue only.
- **Inputs a future artist changes:** cue time (per animation), hit-stop length, shake magnitude and duration, FOV delta, flash tint and brightness, which clients get which feel, slow-motion factor for the residue.
- **When another technique fits better:** a full cutscene with the camera taken over (boss intro, ultimate in a safe arena) -> scripted camera (proposal below) plus `ultimates.md` for the stage list; only a warning -> `charge-ups.md`, no camera feel.

## Adaptations
- **Tested (kit):** `Kit.fovPunch` and `Kit.flash` return to rest; `Kit.shake` on a fixed camera stays bounded and returns exactly; `Kit.hitStop` slows particles, holds mesh elements and restores; `Kit.resetFeel` restores at once; `Kit.spawn` with `speed = 0.5` doubles duration and restores TimeScale (KitSelfTest). `VFXAnim.hitStop` follows the clip speed (Play test: a 0.2 s hold at speed 1 delays the next marker by 0.2 s).
- **Tested (reference):** cue-on-fastest-frame and hold timing (CHARA-COMBO reconstruction, filmed at 0.25x).
- **Proposed, untested:** hit-stop lengths; shake / FOV / flash values per hit weight; per-client feel split; slow-motion finisher.
- **No direct example:** camera moves and cuts. Nearest evidenced technique: none for the camera; for timing, CHARA's anticipation-contact-hold. What needs testing: a Scriptable camera driven per frame at a priority below Camera + 10 with `Kit.shake` on top, filmed at 1x (shake is not slowed in slow captures).

## Build sketch with VFXKit
Sketch, not yet run in Studio. Client LocalScript; `finisherTemplate` is a finished root from `slashes.md`.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)

Kit.prewarm(finisherTemplate, 1)
local track = animator:LoadAnimation(finisherAnim)
local CUE = 0.467                      -- the fastest frame of YOUR clip (CHARA's value shown)

Kit.syncToTrack(track, {
	{ t = CUE, fn = function(lateBy)
		local h = Kit.spawn(finisherTemplate, hrp.CFrame)
		Kit.hitStop(track, 0.08, { h.instance })                 -- proposal length
		Kit.shake(0.5, 0.25)                                     -- proposal; shorter than the hold
		Kit.fovPunch(-6, 0.04, 0.3)                              -- kit doc example values
		Kit.flash({ Brightness = 0.25, Contrast = 0.15, Tint = "#ffe9d0", In = 0.02, Out = 0.3 })
	end },
})
track:Play()

-- scripted camera for a cutscene (proposal): set the CFrame every frame below the shake's priority
local RunService = game:GetService("RunService")
local cam = workspace.CurrentCamera
local function cutsceneCamera(getCFrame, seconds)
	cam.CameraType = Enum.CameraType.Scriptable
	local t0 = os.clock()
	RunService:BindToRenderStep("Cutscene", Enum.RenderPriority.Camera.Value + 1, function()
		local a = math.clamp((os.clock() - t0) / seconds, 0, 1)
		cam.CFrame = getCFrame(a)                                -- fresh every frame, so the shake never accumulates
		if a >= 1 then
			RunService:UnbindFromRenderStep("Cutscene")
			cam.CameraType = Enum.CameraType.Custom
		end
	end)
end
```

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Effect cues on `task.delay` beside the animation | cues drift after any speed change or hit-stop; the slash lands before or after the blade |
| `Kit.timeline` used for cues after a hit-stop | timeline cues keep running during the freeze (they are `task.delay`), so later hits fire early relative to the body; use `syncToTrack`, or `VFXAnim` markers (they ride the clip clock, so each marker after a hold arrives later by the hold length) |
| Hit-stop expected to freeze everything | `Kit.hitStop` slows the track, the particles (`TimeScale`) and the running mesh elements under the listed roots. Beam and light tweens and layers still waiting in a `Kit.play` schedule keep their own time: with a 0.04 to 0.12 s stop they arrive that much early against the held layers |
| Shake on a Scriptable camera (fixed in the kit) | an earlier kit added the offsets up on a camera nobody rewrote, so it drifted. Now a camera that is set once is offset from its pose before the shake and returns exactly there (KitSelfTest "fixed camera returns exactly after the shake"). After a cancel, call `Kit.resetFeel()` |
| FOV changed by the game during a punch | `fovPunch` reads the base field of view when the first punch of a burst starts, returns to it, and forgets it when the last punch is back (KitSelfTest "fovPunch returns to the current field of view, not a stale one"). A game change while a punch is still active is overwritten by the return: do not punch while the game tweens the field of view |
| Shake and flash on every hit | the finisher feels no heavier than a jab; players get tired eyes |
| Flash too long or too bright | the whole screen washes; the target and the next attack vanish |
| Camera feel on all clients | bystanders' cameras jump for a hit they were not part of |
| Slow motion only on the particles | the body moves at full speed while the effect crawls, or the reverse |
| Camera moves during the hold | the residue, the part that explains the hit, is lost off frame |

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| First VFX frame within one frame of the fastest blade frame (0.25x capture, body visible) | Timing and impact |
| No effect before contact unless the ability needs a warning | Timing and impact |
| Hit-stop, shake, FOV and flash all start on the contact cue; all back to rest before the next beat | Timing and impact, Motion |
| Feel scales with hit weight across the combo (jab < heavy < finisher) | Artistic direction |
| Hold long enough for residue; camera steady during it | Layering and depth, Motion |
| Repeated triggers: FOV returns to the game's current FOV, Lighting has one `VFXKit_Flash`, no camera drift after 10 plays | Technical quality and optimisation |
| Bystander view (second client) shows the world effect without camera feel | Technical quality and optimisation |
| Slow-motion window: body, particles, meshes and cues share one speed | Motion |

## Combines with
| File | Hand-over |
|---|---|
| `slashes.md` | its animation-sync rule supplies the cue frame; this file adds the feel on that frame |
| `multi-hit-combat.md` | per-hit feel weights; the finisher gets the full stack |
| `ultimates.md` | stage list and climax; this file supplies camera and feel for the climax cue |
| `explosions.md`, `ground-impacts.md` | the climax frame that the shake and flash land on |
| `transformations.md` | the cover frame is the natural place for a flash and a short camera push |
| `charge-ups.md` | the warning during a long anticipation; camera stays still until contact |
| `combining-categories.md` | general rules for joining categories |
