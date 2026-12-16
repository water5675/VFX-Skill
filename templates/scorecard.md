# Scorecard: <EFFECT KEY>, round <n>

Rubric: `evaluation/rubric.md`. Score only what the cited captures show. An unsupported criterion stays **unscored**
(write "unscored" and why). Apply automatic caps before writing the score.

- Package revision: SKILL v__ / VFXKit `Kit.VERSION` __
- Primary comparison reference: <KEY>, playback status: <original playback | reconstructed preview>
- Secondary references: <KEY, status>
- Our capture batches: <ids>; conditions: lighting <place / Baseplate default>, quality <1-3>, speed 1x unless stated

| Criterion | Weight | Score | Cap applied (rule, value) | Our evidence (sheet, cell time) | Reference evidence (sheet, cell time) | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | | | | | |
| Shape language and silhouette | 10 | | | | | |
| Motion and animation quality | 15 | | | | | |
| Timing and impact | 15 | | | | | |
| Texture and mesh quality | 15 | | | | | |
| Layering and spatial depth | 10 | | | | | |
| Colour composition and lighting | 10 | | | | | |
| Technical functionality and optimisation | 10 | | | | | |

- **Verified subtotal:** __ / __ (sum of weights of scored criteria)
- **Unscored:** <criteria, weight, what evidence is missing>
- **Pass (90+ with all criteria scored):** yes / no / pending

## Required checks (any "fail" blocks the pass)
| Check | Result | Evidence |
|---|---|---|
| Release / impact aligned with the action (first visible <= 0.033 s from cue) | | |
| Silhouette readable from two gameplay views and distances | | |
| Readable on light and dark backdrops | | |
| All assets resolve (no missing textures or meshes) | | |
| Cleanup: `Kit.activeMeshes() == 0`, `VFXKit_Live` empty, no enabled emitters left | | |
| Repeat / overlap / cancel / quality 1 survive | | |
| Prohibited shortcuts (SKILL.md section 6): none ticked | | |
| Fit to use: every row of the block below is "pass" or has a stated reason | | |

## Fit to use (`references/use-and-context.md` section 7)
Stated use (one sentence from the use card): ...

| Check | Result (pass / fail / not verified) | Evidence (sheet, cell time) | Note |
|---|---|---|---|
| Use card filled, every answer has a design consequence | | brief section 2b | |
| Real cadence: plays as the game will, last repeat reads like the first | | | |
| Real camera (use card) holds the read statement | | | |
| Second reader (target / ally) learns what they must, in time | | | |
| Honest extent: edge on the gameplay shape at the hit frame (marker pass) | | | |
| Reactions: each input filmed in both states, states told apart at gameplay distance | | | |
| Swap test: would not fit another ability / weapon / character unchanged | | | |
| Clear time shorter than the time to the next action | | | |

## Where the reference is still better
1.
2.

## What to revise next (feeds the revision log)
1.
