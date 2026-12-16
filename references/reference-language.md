# The reference-language rule (one page; cite it from briefs, templates and scorecards)

Marks: **(D)** found on the package's own demos, with the board that shows it. Everything else is the rule itself.

The client who supplied the reference library rejected an effect of this package in one look: it ran, it scored 73 by its
builder, and it looked "nothing like" the library's effects of the same category. The cause was in the method: own
textures first, a deliberately different look, a restrained build, and scores given from sheets of the effect alone.
This page is what replaced that.

**The library's effects are the look and the quality bar. Their textures and particle recipes are yours to use. What
you compose from them is a new effect with its own behaviour for its own use.** "Original" describes what the effect
does and how it is composed. It never means a different, cheaper look.

## What every effect must pass

1. **Light, not object.** See-through layers with the colour in the falloff and a small white-hot core. Opaque,
   hard-edged, mid-value shapes read as props. Dark elements ground and contrast; they are never the body.
   - A body that must stay a colour when its layers stack is built at **negative LightEmission** (-0.5 to -1.75,
     saturated tint, Brightness 4 to 10); additive (LightEmission 1) is for thin cores, glints, sparks and a flash
     of two or three frames. All-additive bodies add up to white (`particle-systems.md`, LightEmission). (D: slash
     round 5, orb round 2.)
   - The opposite mistake is as easy: too many dark layers and the effect is a black ball with light inside (D: orb
     round 2, `captures/demos/DEMO-ORB/d4xd_b6a_pair_board.jpg`). Measure both in the pair shot.
2. **Owns its subject.** An aura wraps the figure and the floor; a slash fills its arc with streaks and a hot edge;
   an explosion owns its radius and the air above it; a projectile has a head, a body and a wake.
3. **Three scales in every frame:** a large soft shape, mid shapes, tiny crisp sparkles and lines.
4. **Never still, never slow.** The references restart constantly (hundreds of particles a second that live tenths
   of a second) and move fast.
5. **The library's textures on every layer a viewer looks at.** Catalogue: `reference-textures.md`,
   `assets/reference_textures.json` (layout, usage numbers and `opaque_background` per id), sheets
   `evidence/textures/wall_*.jpg`, per-category tables in each `categories/<name>.md` ("Place textures first").
   Use ids by `"rbxassetid://<id>"`; catalogue ids only. The package's own library is for neutral helpers; a
   code-made texture only for a shape the catalogue lacks, and only if it holds up in a close pair sheet.
6. **Reference numbers.** Start each layer from a reference layer's real numbers (`references/layers/<KEY>.md`):
   rate, lifetime, size, speed, acceleration, drag, Brightness, LightEmission, ZOffset. They are far stronger than
   cautious guesses. Brightness belongs to the sprite size it was written for (`particle-systems.md`, "Brightness
   and sprite area").
7. **Composed, not cloned.** No more than about a third of the layers from any single reference effect. A
   reference's signature shape reads as that reference even recoloured (`use-and-context.md` section 8).
   Composition, colour script, timing and reactions are yours and come from the use (`use-and-context.md`).

## How it is checked, before any score

- **Pair shot:** yours and the nearest reference in the same shot, same distance, close and wide, with about 0.3 s
  of bare frame. On clones; never move or change an original.
- **Pair numbers:** `testing/pair_metrics.py`; check its two boxes on the bare frame. Every flag is a revision or a
  written reason with the close sheet that shows it is harmless.
- **Line-up:** yours in a row with three or four references of the category, same distance, close and wide, light
  and dark backdrop. The question under the board: **which one is the odd one out for quality?** While the honest
  answer is yours, the effect is not finished and the total is capped at 70 (`evaluation/rubric.md` rule 5a).
- **When the reference place cannot be filmed in:** still boards against the references' evidence sheets
  (`testing/phase_board.py`) measured with `testing/still_metrics.py`. Scores from stills are provisional and stay
  in the middle band.
- Every looping subject must have been in the camera's view for 2 to 3 s before a frame that is judged: an emitter
  that is off screen holds no particles (`testing/capture-workflow.md`, section 2).
- Details: `testing/visual-review.md`, section 1b.

## Process

- **Show the line-up early.** Build one complete version, make the line-up board, and show it to whoever asked for
  the effect before polishing. A look that fails the line-up is changed, not refined. (D: the aura was rejected at
  73, rebuilt in the library's language, and approved on its round-4 line-up board at an honest 75.)
- **A score from sheets of the effect alone is a claim.** The slash scored 91 from its own sheets; rebuilt and
  measured against the reference it was a provisional 64 and looked far better (D:
  `captures/demos/DEMO-SLASH/d1ul_board_three_way_close18_cut2.jpg`).
- **Lock an approved look.** After approval, fix only what the checks show, and try a risky change as a trial
  against the approved build in a matched pair.
- Use constraints (a clear view of the character, an honest hit area, an attack that reads over an aura) are solved
  inside the genre's look, never by stripping the effect (`use-and-context.md` section 3).
- Report where each reference is still better, with the board that shows it.
