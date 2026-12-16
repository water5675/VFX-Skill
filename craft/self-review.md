# Self-review in motion

This protocol comes before any score. Stills and contact sheets are evidence for details; they are not how an effect
is judged. Every demo's self-score ran ahead of what a viewer saw:
- the first aura was self-scored 66, 73 and "about 80", then called "HORRIBLE";
- the explosion scored 90 on its own sheets and 56 beside LOVE-SKILL at LOVE-SKILL's cameras;
- Hollow Purple's boards said 72-75 while the client saw 5/10.
Stills hide flat billboards, decals, held white frames, still lines and camera stutter.

The tools are the package's own: `VFXCapture.film` (`testing/capture-workflow.md`), `testing/lineup_board.py`,
`testing/pair_metrics.py`, `testing/visual-review.md`. The closest demo is playable in the place: the modules are
installed as `VFXSkill.Demos`, and `examples/client/DemoRunner.luau` triggers them by key (`examples/README.md`).

---

## 1. The protocol (in this order)

0. **Ready the subject.**
   - Force a rebuild of every template after the last edit (a stale template films the old look).
   - Keep the subject on screen 2-3 s before any judged frame: an emitter outside the view holds no particles, and the
     orb's halo took 1-3 s to rebuild.
   - Film additive beams in the first take of a fresh Studio session, on the dark backdrop.
1. **Real-time film first.**
   - Film at speed 1, at the gameplay camera and distance from the brief: the player view, plus the other readers (the
     target head-on, the far caster, the wearer).
   - For a cinematic, film every camera of the cut.
   - Watch it at 1x several times, as a player would. Before you look at any number, write one sentence: what a viewer
     sees, and what looks wrong.
2. **Side by side in motion.** Put ours beside the closest demo and the closest reference of the category. Use
   `craft/choose-a-recipe.md` for the demo and the category file for the reference.
   - Best: **one recording** with all of them in the same shot, at the same camera and scale.
     - Put the reference to the camera's right at the same depth, and align the hits, not the starts
       (`testing/capture-workflow.md`, "A reference next to yours").
     - `VFXCapture.pairWindow` and `spec.pair` give the pass window and both subjects' boxes.
   - **Matched scale.** When the use makes ours smaller, also film a scale-matched view. The projectile's 7-stud hit
     was judged at a third of the references' distance.
   - When one recording is impossible, film the same `spec` twice and set the two films next to each other. Mark the
     result "two takes". One way is ffmpeg's `hstack` filter on two videos of equal height (not tested in this package).
   - **Align on the demo's hit time.** Start the demo so that its hit lands on ours, or trim its film by the offset
     below. The times come from the modules' cue tables, at speed 1, from the play call. A film adds its own latency:
     Hollow Purple's builder read Solar Bloom's hit at about 1.07 s after the call against the module's 1.00. Find
     the first white frame in each film and align on that.

     | Demo (recipe) | Hit time(s) from the play call | Source |
     |---|---|---|
     | Violet Rend (`slash.md`) | cut 1 at 0.383 s, cut 2 at 1.050 s on the body clip's clock (the fastest blade frames, measured). In real time cut 2 comes about 0.05 s later after cut 1's hit-stop (derived) | `slash.md` 3.1-3.3 |
     | Solar Bloom (`explosion.md`) | beats 0.14 / 0.40 / 0.62, dip 0.92, hit 1.00 s | `DemoExplosion.luau` `HIT`, `SNAP`; `explosion.md` 3 |
     | Glacier Lance (`projectile.md`) | release 0.20 s, contact 0.99 s on the default stage shot (47.5 studs at 60 studs/s; other distances 0.20 + d / 60), break at contact + 1.2 s | `projectile.md` 3 |
     | Tidal Core (`orb.md`) | summon pop 0.46-0.48 s after the spawn. The release has no fixed time: its hit frame is 0.34 s after `Dismiss()` (`RELEASE_HIT`), so call both at the same offset | `DemoOrb.luau` `RELEASE_HIT`; `orb.md` 3 |
     | Tempest Verdict (`ultimate.md`) | strikes 1.80 / 2.50 / 3.20, seal 4.00, Verdict 4.40 s | `DemoUltimate.luau` `T`; `ultimate.md` 3.1 |
     | Jadefire (`aura.md`) | no hit; steady by about 1.3 s. Compare steady states from 2-3 s, and start-ups from 0 | `aura.md` 3.1 |
3. **Both backdrops and the place's daylight.**
   - On the light backdrop, check that the dark partners carry the edge. On the dark backdrop, check that the cores and
     coloured rims do.
   - Check that the hue holds on a bright sky (additive green drifts to aqua, gold to lemon-white).
4. **Slow passes for the hit frames.** Use 0.25x or 0.5x, or a 60 fps strip.
   - Does every hit frame change shape?
   - Is the white phase 2-3 frames?
   - Are there staggered brief shapes?
   - Do thrown pieces leave within 0.1 s?
5. **Metrics as support, never instead.** `pair_metrics.py` flags (DIM, OBJECT NOT LIGHT, NO HOT CORES, STILL, NO
   SPARKLE, HARD EDGES, SMALL), the line-up board (`lineup_board.py`), white-hot share. Check every crop box on the
   bare frame first: a reference cut in half "proved" the aura better for several rounds.
   - **When something goes white, find it on film, not in stills** (film renders brighter: Ninefold nf6-7). Hold one
     fixed camera, film one take that switches layer groups (by emitter name, Beams by name pattern) on and off on a
     timer, and measure white per segment in one crop: **solo** (everything off but the group, 1.5 s each) shows what
     a layer alone does; **knock-out** (only the group off) shows what it adds to the sum. Open with an all-off
     segment: its drop in luma syncs the log to the video. Scripted `Emit()` bursts still fire on disabled emitters
     and the beat spikes white: use medians, and segments of 1.5 s or more. A take stops at 30 s (`video_capture`).
     If no single group explains the white, the bodies overlap with nothing dark between them: give each one a dark
     partner (`craft/anti-patterns.md`, "Glowing bodies merge to white in film only").
6. **The level question, argued from the film.** Write down: "Would the client call this the same level as the Storm
   Eye (`craft/the-bar.md`: the bar since 2026-12-07; play its module in the same place or put its film beside ours)?
   Yes / no, because ...". The demos the client named earlier (`craft/recipes/slash.md`, `orb.md`, `projectile.md`) are below
   that bar. Each because must point at something on the film: a time, a camera, a layer. Then answer the bar's
   checklist (`craft/the-bar.md` section 4); every answer must be yes.
   - **A "no" means another round, not a score.** Name the frames that fail, find the cause in
     `craft/anti-patterns.md`, fix, refilm the same passes.
   - Only on a "yes" do you go on to the rubric (`evaluation/rubric.md`). The line-up gate still applies: if ours is
     the odd one out for quality, the total cannot exceed 70.

---

## 2. Questions for every effect (yes = good)

1. Is every texture a viewer looks at a catalogue texture (or an own texture proven in a close pair), and is no hero
   shape a Part, Neon ball, ForceField shell or mesh body?
2. Is every big tinted shape at negative LightEmission (or many small additive pieces), with white only in small cores,
   the first key of sparks and a 2-3 frame flash?
3. Does every bright layer have a dark partner, behind or thin, in the hue's own dark, with no black hole, grey fog or
   lid?
4. Are there three scales on screen in every frame (large soft, medium shapes, small crisp dots at Br 14-18)?
5. Does nothing stand still, and is there no common period in a 15 s watch?
6. Do the gameplay edges land on their radius and reach (marker pass from above), with Size set from the measured
   drawn fraction?
7. Does every event have anticipation, an exact hit frame and a designed follow-through of matter (no new white), and
   does every outcome look different?
8. Is the hit many brief shapes that change every frame, not one held picture?
9. Is the camera touched at most once per cast, on the payoff, with no colour inversion and no stop at every key?
10. Does it read on light and dark backdrops and in daylight, from every reader's camera?
11. Is the floor a designed seal (see-through dark disc, fine moving lines), not a drawn decal, a tint or a hoop?
12. Is the motif our own (no reference's signature shape), with no more than about a third of the layers from any one
    reference?
13. Beside the closest demo and the closest reference in motion, is ours **not** the odd one out for quality?
14. Does it have the bar's seven qualities at its own size (`craft/the-bar.md` section 2): a signature structure, a
    rhythm with escalation, a filled centre, a crowning motif that acts, the wearer's body carrying the power, polish
    proved by isolation, coverage and Highlight tests, and a delivery film?

## 3. Questions per kind

The full lists, with the numbers each question checks, are section 9 of each recipe (section 10 of the ultimate's).
These are the questions that caught real failures.

### Slashes and melee
- Does the first visible frame land within one frame (0.033 s) of the blade's fastest frame, with the crescent on the
  blade's actual path?
- At the hit, can you count needles, with dark needles in front of the light ones?
- Does every line that also shows on a miss end at the reach, and is a miss clean and gone by about 0.25 s?
- Does the held line move (scrolling bands, streams along it)?
- Edge-on at 40 studs, does a curve of light still show?
- Does cut 1 clear before cut 2's cue?

### Explosions, ground impacts, charge-ups
- At 0.25x, does the hit change shape on every frame, with colour inside the white on dark and a dark piece across it
  on light?
- Is the white gone by about 0.06 s, with a coloured body on frame 4?
- Is the hit at least 3x the last charge beat in near-white area?
- Does each charge beat add something new, with a snap (overshoot), readable from 65 studs and from the side?
- Does the body have inner structure (three hues at three depths, a white core about a third of its width)? ZOffset
  moves only the draw order, and it does so the same way from every camera, so a side camera does not show the order.
  To check it, film one false-colour take at the hit: front layer pure green, mid red, back blue. The visible order of
  green over red over blue is the depth order. Revert the colours after the take. This method has not been used on a
  demo yet.
- Does the body stay lit to the end? Dark ramp steps arrive only in the last 30-40 % of a life, and embers against a
  sky end on the hue's mid value (`craft/README.md` rule 10).
- If the effect pulls in at the end (collapse, erasure): at 0.5x, is there no dark disc or ball between the start of
  the implosion and 0.2 s after the pop (`craft/cinematics.md` 4.1)?
- Is the +0.3 to +1.0 s window more than one dense column (haze, grain, glints, thrown mid pieces)?
- Can every layer be found on a frame?
- Does the floor edge sit on R from the readers' own cameras, behind a character's legs?

### Auras and persistent bodies
- Is the body inside the effect (limbs, volume, floor, orbit) in every steady frame, with the torso and face still
  readable at 8 studs?
- Is the view ahead clear from the wearer's camera?
- Does the silhouette change every frame?
- Beside the nearest reference of the same kind, are STILL and NO SPARKLE absent?
- Does the start-up arrive in layers over about 1-1.3 s, and is the timed end a designed phase to the last frame?
- At 30 and 60 studs, can a viewer tell who wears it and how much is left?
- Big domain auras (`craft/recipes/storm-aura.md`): does every zone (floor, body, near volume, structure, centre,
  crown, events) have a designed layer on its own period? Does the centre hold one bold focal object in front of a
  dark mass? Does the body glow through a shell or particles, not a Highlight fill?

### Orbs and held objects
- At the weakest state, does the body read as lit (the box gains light, not a dark ball with light inside)?
- At the strongest state, is the white a small core, not a disc?
- Are states told apart by structure from 40 and 120 studs, with the value range unchanged?
- Is every static shape built from overlapping copies (no pop)?
- Edge-on and at eye height, does no ring draw a bright bar through the core?
- During a surge, does the silhouette stay visible?

### Projectiles and impacts
- Does the default shot fly 45 studs or more, filmed as its own phase?
- From the target's eye on a pale floor, is the shot a coloured shape with a hot centre at 0.25, 0.5 and 0.75 of the
  flight?
- Does it grow out of the hand, with nothing crossing the caster's head?
- Is there a dark frame before contact, and 2-3 white frames inside larger coloured and dark shapes?
- At +0.1 s, is there a turning coloured volume?
- From behind the caster at 45-90 studs, does the hit read in 0.2 s?
- In the affected player's first person, does nothing fly at the camera or hang in view after about 0.2 s?

### Ultimates and cinematics (with `craft/cinematics.md`)
- Is there one cue table, and does every hit land on its time at 1x, at 0.25x and after a 0.3 s late start?
- Does each phase start while the previous one still moves?
- Is the payoff the same motif as the build-up, bigger?
- Does the frame darken in the second before the hit, with white confined to the core and gone by +0.26 s?
- Pause at +0.03 / +0.07 / +0.12 / +0.17 / +0.23 s of a 0.5x film: is every frame different?
- Does the hero form read as a drawn shape (not a white mass) at each shot's real distance, in daylight?
- From the closest or inside camera, is the frame readable (characters on the hit frame), and does nothing land on the
  lens?
- **Camera:** does a speed-against-time graph of every shot show no near-zero samples inside a shot (no stop-start)?
  Does a turn-rate graph (angle between successive LookVectors / dt) stay under about 200 deg/s inside a shot, as a
  bell rather than a spike, with the shake frames marked (`craft/cinematics.md` 3.1)? Is every cut deliberate? Does
  the camera run after the default camera every frame (`BindToRenderStep`)?
- **Acting:** filmed alone at 1x and 0.5x, does the body have anticipation, a held contact, overshoot and planted
  feet?
- **Robustness:** is the first play of a fresh Play session free of hitches (worst frame far under 40 ms)? A replay
  does not count: Hollow Purple's first play hit 79 ms where the second hit 25 ms (`craft/cinematics.md` 9). Do end,
  cancel, reset and death restore every lighting, camera and UI property?
