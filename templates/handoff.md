# Handoff: <EFFECT KEY>

Fill every section. Write "none", "untested" or "not established" rather than leaving a section out.

## 1. Playable effect and trigger
- Module(s) and location in the place (e.g. `ReplicatedStorage.VFXSkill.Demos.Demo<Name>`):
- How to trigger (exact code, client or server, Play or Edit):
```lua
-- example
local Fx = require(game.ReplicatedStorage.VFXSkill.Demos.Demo<Name>)
Fx.build()
local h = Fx.play({ speed = 1, quality = 3 })
```
- Replay: <code>; reset: <code>; cancel: `h:Cancel(true)`; persistent stop: `h:Stop()`.
- Capture spec used for review (`Demo.capture` or the `VFXCapture.film` spec), so the next reviewer can film the same views:
- Required place state (rig, stage, attachments, lighting):

## 2. Source package revision and inputs
- Skill package: SKILL v__, file manifest or revision id: __
- Runtime: `Kit.VERSION` __, runtime asset id __ (owner account / group: __)
- Brief: <path or text> (unchanged / changed: how)
- Asset ids used (textures, meshes, models) and where each is defined:
| Asset | Id | Source (own library / new / reference pack) | Verified loading how (sheet) |
|---|---|---|---|
| | | | |
- External dependencies (animations, sounds, plugins, other modules):
- Permissions or ownership limits found:

## 3. Design decisions
- Stated use (one sentence) and the use card (brief section 2b): which answer led to which design decision:
- Reaction inputs: `play(opts)` field, states, what changes, and the sheets that show both states:
| Input | States | What changes | Sheet state A | Sheet state B |
|---|---|---|---|---|
| | | | | |
- Read statement:
- Direction card (theme metaphor, shape language, palette, motion verbs, motif):
- Difference table against the nearest reference (3 of 5 axes differ? which):
- Primary reference and technique references (keys) and what was taken from each:
- Key choices and why (orientation, carriers, timing structure, quality tiers):
- Layer table: <path>; timing table: <path>

## 4. Before / after evidence
| Revision | What changed | Before (sheet, time) | After (sheet, time) |
|---|---|---|---|
| R0 primary-shape study | | | |
| R1 | | | |

## 5. Evaluation
- Scorecard: <path>; verified subtotal __ / __; unscored: __
- Required checks: <pass / fail list>
- Fit to use (scorecard block): <pass / fail / not verified per row>; what about the use could not be tested here
  (real game camera, real crowd, real cadence under gameplay):
- Where the reference is still better:
- Performance (from `testing/clean-place-and-performance.md`): estimate, stress results, conditions:
- Clean-place install result:

## 6. Not verified
- <each claim that has no capture or test behind it: other accounts, mobile, other lighting, server playback ...>

## 7. Guides and techniques used
List the package files you actually read and what each one decided. One line each; "read, not used" is a valid entry.
| Package file (guide, template, script, sheet) | Decision or technique it supported |
|---|---|
| | |

## 8. Guidance needed but not found, or ambiguous, in the package
| Step | What I needed | What I did instead | Suggested addition (file) |
|---|---|---|---|
| | | | |
