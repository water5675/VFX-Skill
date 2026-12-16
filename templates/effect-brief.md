# Effect brief

What a requester supplies. The artist fills gaps marked "artist decides" in step 1 and records assumptions.
Construction choices (textures, layers, meshes) are the artist's; a brief that dictates them is a spec, not a brief.

## 1. Identity
- Effect name / key (capture key, e.g. `DEMO-SLASH`):
- One-line description:
- Game and context (genre, art style of the game, camera type: third person / first person / top-down):

## 2. Gameplay purpose
- What the ability does in play (damage, buff, area denial, movement, finisher):
- Who sees it: the caster, enemies, allies, spectators:
- Trigger: input / animation / server event; how often it can fire (cooldown, can it overlap itself?):
- Duration in play: instant / channel (s) / persistent until cancelled:
- Gameplay shape that the visuals must match (hit box, radius, range, travel speed, target point):
- Must the effect telegraph anything (wind-up warning, area marker, danger timing)? For whom, and how long before
  the hit?
- What the wielder is (character, weapon, creature, object) and what the effect should say about them:

## 2b. Use card: reactions and context (see `references/use-and-context.md`)

The look, the reactions and the playback are designed from these answers. "Artist decides" is allowed; "not
relevant" needs a reason.

| Question | Answer | Design consequence (artist fills in) |
|---|---|---|
| The one verb (cut, detonate, shield, mark, travel, ...) | | |
| How often it plays, and whether copies overlap | | |
| Who must read it, and what each must learn (caster / target / allies / spectators) | | |
| Camera and distance it is really seen from | | |
| Where it lives (on a moving body / fixed / travelling / on the target) | | |
| Gameplay shape and the moment the hit counts | | |
| What else is on screen (other players' effects, UI, place lighting, art style) | | |

Reactions: what can differ from one use to the next, and what the effect does about it. At least one row.

| Varies | States or range | What changes in the effect | What stays the same | `play(opts)` input |
|---|---|---|---|---|
| e.g. hit / miss | | | | |
| e.g. charge level, radius, surface, wearer's movement, team, interrupt | | | | |

## 3. Theme and feeling
- Theme / element / fantasy (e.g. "frozen time", "blood oath", "solar judgement"):
- Words for how it should feel (2-4):
- Palette constraints from the game (team colours, rarity colours, colours to avoid):
- References the requester likes (links or keys) and what they like about them:
- Things it must not look like:

## 4. Readable phase cues (what a player must recognise)
| Phase | Must be readable as | From where (distance, view) | Timing constraint |
|---|---|---|---|
| Anticipation | | | |
| Release / impact | | | |
| Follow-through | | | |
| End / cleanup | | | |

Read statement (artist writes it in step 1, requester confirms): "A player at __ studs can tell ________ by ________."

## 5. Body and attachment
- Rig type (R6 / R15 / custom / none), weapon or prop:
- Animation: published AnimationTrack (id, markers?) / hand-keyed in this package / none (artist decides):
- Attachment points (hand, weapon tip, root, ground under the feet, target):
- Must it follow a moving character or projectile?

## 6. Practical constraints
- Platforms: desktop / mobile / console; lowest device to support:
- Budget: max simultaneous copies; particle or instance budget if known (else artist decides from `references/performance.md`):
- Quality levels required (1-3) and what may drop at low quality:
- Lighting of the target place (Bloom, time of day, indoor / outdoor); typical backgrounds (sky, dark caves, bright sand):
- Sound: provided / not part of this task:
- Network: who triggers, which client plays it (cosmetic only; never authoritative):
- Deadline and acceptance (rubric 90+ verified, side by side with reference ____):

## 7. Assumptions recorded by the artist
| Question | Assumption | Confirmed by requester? |
|---|---|---|
| | | |
