# Cinematics: cutscenes and multi-stage ultimates

For an effect that owns the camera or plays in stages: a cutscene ultimate, a boss special, a domain, a showcase
moment. Read `craft/README.md` first. Every layer of a cinematic still follows the rules there, and the camera makes
weak layers more visible, not less. Sources:
- `craft/recipes/ultimate.md`: the lab's only multi-stage demo (lead 76). Use it for the clock, staging, pacing,
  reading from inside and the hit reaction, not for its heart.
- The Hollow Purple cutscene: lab module `lab:demos/src/CutsceneHollowPurple.luau`, record
  `lab:demos/records/CutsceneHollowPurple.md`, not shipped. Rated 5/10 by the client at BUILD 5. BUILD 6 got "better,
  but still NOWHERE near the level of the vfx we have made". Its camera, robustness and restore work is the part
  worth copying; its layers are not.

Marks: **measured** = filmed or timed in a demo or in Hollow Purple; **unmeasured** = derived, never filmed at that
size; **unjudged** = built and filmed, but the client has not said whether it works.

---

## 1. One clock

- One table of named times drives everything: effect stages, camera shots and cuts, the character's keyed poses, the
  title, the lighting changes. The ultimate's table is `T` (`examples/DemoUltimate.luau` L53-71). Its playback is
  `Cast:_at` and `Cast:_step` (L1298-1306, L1535-1547).
- Every hit lands on its nominal time, whatever arrives late. A late start compresses the lead-up and never moves a
  hit: the ultimate spawns late events with `speed = self.speed * (fuse / left)` (L1331-1337). Measured on build 6
  with `onCue`: every cue within 0.004 s of its time.
- A late joiner skips one-shots and keeps state (the `late` argument).
- The camera, the VFX and the body read the same clock. Hollow Purple bound its camera with
  `RunService:BindToRenderStep(name, Enum.RenderPriority.Camera.Value + 2, frame)`, so it runs after the default
  camera every frame.
- Phases overlap on purpose. In the ultimate, mark i+1 starts on the frame strike i lands, the urge starts on strike
  3, and the seal falls inside the urge. There is never a dead frame between beats. The camera should be moving
  through a beat when the next one starts.

## 2. Staging and pacing

The ultimate's rhythm (measured, `craft/recipes/ultimate.md` section 3):

| Part | Length | How it escalates |
|---|---|---|
| Gather | 1.0 s | the call: small and thin, still stoppable |
| Regular beats | three strikes 0.70 s apart | each beat teaches the read (a ring that meets the edge on the strike frame) |
| Acceleration | 1.2 s urge | rate and window length, not louder layers: rates 6 -> 10 -> 16 and 6 -> 12 -> 22 per second in windows of 0.45 / 0.4 / 0.35 and 0.3 / 0.3 / 0.2 s |
| Fall into the hit | 0.4 s | ease-in quadratic (`30 - 29.4 u^2`) |
| One hit | 0.2-0.26 s of white | staggered brief shapes (section 4) |
| Decay | 3 s | sparser windows with events: after-strikes at 0.34, 0.58, 0.86, 1.2, 1.6 s; rain 80 / 46 / 20 |
| Explicit end | at 6.8 s and 7.4 s | an end tell, then "safe"; nothing left at 8.2 s |

Rules:
- **Teach a read small, then pay it off big.** The payoff is the same motif at full scale: the 0.70 s mark clock
  returns as the zone clock, r 20 in 1.2 s.
- **Escalation by rate and window length, not by louder layers.**
- **Save the strongest frames for the climax.** In Hollow Purple BUILD 4 nearly all the impact frames went on the
  release instead of the climax.
- Hollow Purple BUILD 6, for reference (unjudged on pacing; the client found BUILD 5's pacing "a bit off"): 9.7 s in
  total. Red 0.62 s, blue 1.98 s, fusion 2.72-3.78 s (title at 2.88 s), release 4.10 s, travel to 5.70 s, impact
  5.70-8.20 s, aftermath to 9.7 s.

## 3. Camera

### 3.1 Paths: continuous speed

- **The failure.** Hollow Purple BUILD 5's camera eased in and out of every key. It slowed to zero at each one and
  read as "stuttery not cinematic or fluid".
- **What worked (BUILD 6, measured):**
  - Hermite splines with time tangents, so the curve is C1 and the speed is continuous through every key.
  - Easing only at the true start and end of a shot. Catmull-Rom or Bezier paths with continuous speed do the same
    job.
  - Look targets that follow moving subjects on critically damped springs, so procedural pulses never jerk the
    camera.
  - Handheld noise on top (an earlier build's shot list used 0.08 studs of drift and no roll).
- **Check it with a graph, not by eye.** Plot camera speed against time. BUILD 6's graph had no near-zero speed
  samples inside a shot.
- **Cuts are deliberate.** BUILD 6 had four cuts (4.10, 5.00, 5.50, 8.20 s). A whip pan is a choice, not a way to
  get from one key to the next.
- **Keep the camera's turn rate under about 200 deg/s inside a shot.** Builder's limit, unjudged by the client.
  - **Why.** Hollow Purple BUILD 6-7's whip at the red reveal peaked at 355-358 deg/s, and the builders flagged it
    as the likely jerk in the film. BUILD 8 re-aimed the SHOT_A yaw keys at 0.40-1.62 s (6 / 22 / 45 / 73 / 95 / 113 /
    135 / 160 deg). The peak fell to 188 deg/s (a middle take: 296), and the speed graph became a bell (rises, peaks
    once, falls).
  - **How to measure.** Log the camera's CFrame every rendered frame (`RenderStepped`, after your camera step). Turn
    rate = `math.deg(math.acos(math.clamp(prev.LookVector:Dot(cf.LookVector), -1, 1))) / dt`, which counts yaw and
    pitch together. Yaw alone = `math.deg(math.atan2(-look.X, -look.Z))`, unwrapped across +-180.
  - Plot both against time next to the camera-speed graph. Judge a pan with shake off, or mark the shake frames:
    BUILD 8's other peak, 208 deg/s at the hit, is the shake.
  - **Spread a big turn over more keys and time.** For a whip that must read as fast, peak once, ease in and out of
    it, and add motion blur only above the limit. Hollow Purple drives a BlurEffect with
    `Size = clamp((turn rate - 160) / 35, 0, 9)` (unjudged).

### 3.2 Compose for the lens of every shot

- **Know the vertical view angle.** A gameplay camera 16 back, 5 up, at FOV 70 sees nothing above about 23 degrees,
  so the ultimate's storm was lowered into frame (body y 30, belly deck y 23.5, veils to y 9.5). In a cutscene you
  know every camera: put each shot's hero layer in frame.
- **Close shots need near versions of large soft layers.** Camera-facing glows that look right at 60 studs fill the
  frame at 9-14 studs. The ultimate picks `VHEART` or `VHEARTIN` per client by camera distance (`Fx.INSIDE = 17`):
  the inside version is 0.6 of the size, has no halos and sits at a lower ZOffset. A cinematic that goes inside an
  effect needs this for every big soft layer, not only the heart.
- **Know where the lens is** relative to every scripted strike point and debris path. A bolt or debris blob near the
  lens washes the frame or blots it.
- **The hero form must read at the shot's real distance.** The ultimate's drawn heart reads at 34 studs and is a
  mottled white mass at 60. For a close cinematic this gets worse: the camera sits on it.

### 3.3 Feel: shake, FOV, hit-stop

| Tool | What the demos and Hollow Purple used |
|---|---|
| Hit-stop | gameplay 0.05-0.09 s (slash 0.05 / 0.09 on the body clip only, projectile 0.06 s at 0.05x). Hollow Purple: merge 0.07, release 0.10, impact 0.12 s. `Kit.hitStop(track, dur, roots, slow)` slows particle TimeScale and mesh clocks. On the slash the body freezes while the world-space burst keeps blooming. |
| Shake | layered noise with `(1 - t)^2` decay (`Kit.shake(mag, dur, freq, rot)`). Gameplay: 0.22-0.32 studs for 0.28-0.3 s; the explosion's 0.9 studs for 0.6 s is the heaviest. Hollow Purple added a directional kick and ran the shake on a real-time clock, so it keeps moving through hit-stops. Scale the magnitude with closeness to the camera, never with the effect's size. |
| FOV punch | `Kit.fovPunch(delta, in, out)`, Quad Out: slash -5 in 0.03 s back over 0.28 s; explosion +6 in 0.04 s back over 0.45 s. Hollow Purple: release +14, impact -7. |
| Screen flash | a lift, not a white screen: the ultimate uses `Kit.flash({ Brightness = 0.1 })`; the explosion's dip flash darkens (Brightness -0.18, Saturation -0.4) before the hit flash (0.45). Never a full white-out. |
| Colour inversion | **not used.** ColorCorrection Contrast -2 is an exact negative (measured), Highlights draw after ColorCorrection, and screen effects are always full-screen. The client rejected it on Hollow Purple: "remove the color inversion". Only if the user asks. |

Hollow Purple BUILD 5 delayed the impact shake to 7.38 s, after the flash, for a camera about 105 studs from the
blast. That idea is unjudged: the client said of BUILD 5 "the shakes and impact frames arent great" without naming which. Camera feel is off
in slow-motion review: give a slowed cinematic its own camera work.

## 4. The hit inside a cinematic

The cinematic hit follows `craft/README.md` rules 8 and 9. In a long shot they matter more.
- Darken before it (section 5), then a 2-3 frame white phase that changes shape every frame. Stagger 1-6-frame
  shapes every 1-3 frames through 0.25 s (ultimate: spike bursts at 0 / 0.07 / 0.14 s, far rays at 0.02-0.20 s).
- Put the hit read on the character. The ultimate turns struck characters into dark slate figures with a pale outline
  for 0.085 s, then gold, then slate (`Highlight`), so "I was hit" reads inside a white frame.
- Volume is construction, not count. Hollow Purple BUILD 6 had 2,631 peak particles and was still "NOWHERE near"
  the demos, because its own layer recipes and big Neon / ForceField spheres replaced the demos' construction (dark
  partner, three scales, negative-LE tint, catalogue textures). Start the explosion from
  `craft/recipes/explosion.md`, not from scratch.

### 4.1 An implosion finish: a collapse that stays light

The explosion recipe ends outward (bloom, climb, tail). Some payoffs pull in: an erasure, a void, a black-hole
attack, a seal that closes. Hollow Purple BUILD 8 built one on top of the explosion recipe. It is unjudged by the client.
Its builder found the shrinking ball the dimmest moment of the hit and the place where it still fell short of Solar
Bloom. Times are seconds after the hit, K = 3.4 (lab module, `Fx.IMPACT_COLLAPSE = { 0.74, 1.05 }`).

- **Rule: as the mass contracts, it gets lighter, not darker.** Pieces pulled into a point heat up.
  - **Why.** In BUILD 8's first take the contracting wave kept a deep-violet back layer, and it read as a dark ball.
  - **How.** The contracting body is the two lit depths only, with no back layer:
    - mid cloud pale -> lilac -> violet;
    - front ring hot -> pale -> lilac;
    - transparency 0.1 -> 0.05 @0.6 -> 1.
    A small constant white core (Size 2.4 K -> 0.8 K, LE 1) holds the centre through the contraction.
- **The contraction is a wave of its own.** It starts at IMP - 0.12 = 0.62 s, at 0.9 of the first wave's size.
  - Size `{0, a} {0.3, 0.9 b} {1, 0.22 b}`: it grows briefly, then shrinks to about a fifth.
  - Do not shrink the outward layers. Let them finish, and lay the inward wave on top.
- **Streaks pull in before the pop.** From IMP (0.74 s) to POP - 0.02:
  - 260 spindles a second from the surface of a 3 R sphere, inward (`ShapeInOut = Inward`), `VelocityParallel`;
  - Speed 150-175, life 0.3, Size 0.5 -> 2 -> 0.3 (fine tier x sqrt K);
  - LE 1, Br 9, hot colour.
  This is the orb's inhale and the explosion's DipFlecks at cinematic scale.
- **A breath, then a smaller second hit.**
  - Pinch: blackBurst 0.7 R -> 0.12 R in the 0.08 s before the pop, transparency 0.55 -> 0.1, the hue's near-black,
    LE 0. It is thin and brief: the only dark moment.
  - The pop at 1.05 s:
    - 6 torn sheets for 2 frames (0.04-0.055 s; Size about a third of the first whiteout's);
    - a star (4 K -> 16 K -> 0 in 0.16 s);
    - a corona torn loose (UP card, 0.2 R -> 0.7 R -> 0.8 R in 0.5 s, pale -> lilac -> deep at LE -1);
    - 36 fine flecks;
    - a needle of light up the column (beam, 0.16 s, TextureSpeed 9 K);
    - a floor ring to 0.8 of the edge, with an ink twin 2 % larger.
  - Camera: one shake (1.3, 0.6 s) and a small flash (0.35). The first hit stays the bigger one: the climax is a size
    class above.
- **The tail after an implosion is light matter.** Embers start at the pop and end on the hue's mid value. Smoke is
  lit and pale. No dark column. BUILD 7's dark SmokeColumn / SmokeRoll after the collapse read as "a dark purple
  pillar".
- **Check.** At 0.5x, the frames from IMP to POP + 0.2 must not hold a dark disc or ball. Check on both backdrops:
  the pinch should be visible as a flicker, not as a shape.

## 5. Light and dark, planned per shot

- **Value plan.** Darken the frame before the hit, keep white in the core for 0.2-0.26 s, cool through gold to amber
  by 0.45 s, and use the shadow colour for what is spent. In the ultimate: gold = live, slate = spent, everywhere.
- **Darkening devices:**
  - ultimate: a slate disc at 80 % transparency over the zone, a second one fading to 70 % over 1.0 s, a dark sheet
    brought down by the seal;
  - Hollow Purple: the world drained at the start (saturation -0.32, cool tint) and the sky darkened during the
    fusion (exposure -0.7);
  - explosion: the dip flash.
- **Per shot, write down the backdrop behind the hero layer** (sky, floor, dark cloud) and check it on film. Additive
  layers on black need a coloured rim. Ink partners carry the edge on light. Film additive beams on dark first, in
  the first take of a fresh session (the ultimate's bolts drew as white slabs only there).
- Light a volume from inside, behind its own dark puffs; never paint gold sprites in front of a cloud (they read as
  flat yellow patches).

## 6. Scaling effects 5x to 20x for a cinematic (unmeasured)

None of the six demos was filmed at 5x or 20x. The explosion is proven only at radius x 0.57 to 1.71. The rules
below come from the recipes' section 5 and the kit's measured tables. Check every one on film at the real size.

| Quantity | Rule | From |
|---|---|---|
| Radii, heights, carrier boxes, attachment positions, beam widths, Size curves, Speed, Accel | x s | ultimate 5.2, `Kit.rescale` |
| ZOffset | x s too: `Kit.rescale(root, k, { zoffset = true })`, or the layer order breaks | slash 5.3, projectile 5 |
| Carrier part sizes, emitter boxes | resize yourself (`Kit.rescale` does not) | slash 5.3 |
| Life, Delay, Duration, FlipFps, light In / Hold / Out | unchanged for the same rhythm. For a slower beat use `Kit.retime(root, k)`, but keep the snaps: WidthIn 0.01-0.02 s, the 2-3 frame flash | ultimate 5.2, slash 5.3 |
| Drag | unchanged (per second; the stop distance follows Speed) | ultimate 5.2, orb 5 |
| Big bodies' count | unchanged; Size grows. A body is 2-3 full-cell sprites at any size | explosion 5 |
| Fine tiers (sparks, glints, dots, embers, needles) | do **not** grow by s. Count up by about s^0.5 to s, or by the area ratio within budget; Size up by about s^0.5 at most; keep Squash | explosion 5, aura 5.3, orb 5 |
| Glint size | set by the camera distance, not the effect. At 60 studs star glints of Size 0.5 / 1 / 2 / 4 cover 1.3 / 5.7 / 26.6 / 53.6 % of a 12-stud cell | ultimate 5.1 |
| Additive Brightness | lower as sprites grow: ~15 up to Size 6, 10 at 6-12, 5 at 12-25, 3 above. Negative-LE bodies keep their LE / Br | all recipes |
| Beam `TextureLength` (Wrap) | x s | ultimate 5.2 |
| Decal `Emissive` | unchanged (per pixel) | ultimate 5.2 |
| PointLight `Range` | cannot pass 60 studs: use several lights or additive floor glows | ultimate 5.2 |
| Large rotations | RotSpeed of large sprites x about 1 / sqrt(s), or a big spinning sprite strobes | orb 5 |
| Flame flicker | consider flame lifetimes x sqrt(s) at s >= 5 (larger flames flicker slower); sparkle lives unchanged | aura 5.3 |
| Thin rings | get fat when scaled: use the finer ring textures or a Beam circle | aura 5.3 |
| Anticipation | an inhale must be seen: lengthen the dip with the camera distance and shot length, keep the hit frame exact | orb 5 |

## 7. The character's acting

The effect is judged with the body that casts it. "The cutscene and animations itself also dont look good" was half
of the client's BUILD 5 verdict.
- **Hand-keyed clips**, with `VFXAnim` keys and markers on the same clock as the effect. The bar is the slash's body
  clip (`craft/recipes/slash.md` 3.1):
  - a small settle before the wind-up;
  - Quad In into the coil (it accelerates into it);
  - the contact pose on the measured cue with Quad Out (fast out of the cut);
  - overshoot on the follow-through;
  - a held pose (0.44 s) so the residue reads against stillness;
  - Back In into a flick.
- **Weight:**
  - feet planted by two-bone IK from foot keys (no sliding);
  - the head aimed at the target on every pose (85 %);
  - targets flinch per hit (0.75 s lean away; 1.25 s thrown back with a stagger step).
- **Overlap.** Hollow Purple's LAG table delays the hands 0.06 s and the forearms 0.035 s behind the arm.
- **Big gestures.** The ultimate: anticipation Quint Out to 0.13 s, snap Sine Out with overshoot to 0.25 s,
  wind-up Quint In, release Sine Out on the hit frame, then follow-through and settle.
- **A pitfall that cost a round.** Hollow Purple's `buildClip` sampler eased the segment after key i with key i's
  style, so every style was shifted one key. Film the body alone at 1x and 0.5x before adding effects.

## 8. Titles

Hollow Purple BUILD 6 (unjudged):
- UI TextLabels in a rough brush font (Creepster, chosen from a candidate sheet of six), two lines: a small one
  above the name.
- White with a gradient in the effect's hue, a dark stroke, a wipe-gradient ink layer, a stamp and a small shake.
- Shown for about 1 s (2.88-3.9 s), and hidden on end, cancel, reset and death.
- Keep the title on the clock, inside a beat, never on a dead frame.

## 9. Preload, restore, robustness

- **Preload and pre-warm everything before the first frame.**
  - Hollow Purple BUILD 5 hitched 40-60 ms on its first run.
  - BUILD 6's `Fx.preload()` takes 0.25 s: it builds every template, calls `Kit.preload` and `Kit.prewarm`, and fills
    a part pool (rock 250, slab 140, ...) parented in batches. Measured first run after preload at quality 3: worst
    frame 15.4 ms, p99 9.9 ms.
  - A beam whose texture is not loaded draws as a solid quad.
- **Preload content, not only instances, and measure the first play of a fresh session.**
  - **Why (lead, 2026-12-05, the demo place).** The cutscene's first play after a fresh Play start had a 79 ms frame
    (texture streaming). The second play's worst frame was 25 ms. The module's `preload()` had run first, and it did
    all of the following:
    - built every template;
    - called `Kit.preload` (every texture id, through `ContentProvider:PreloadAsync` on temporary Decals);
    - called `Kit.prewarm`;
    - ran `PreloadAsync` on the rock, sphere and ring meshes and the title font.
    BUILD 6's "worst frame 15.4 ms after preload" was measured on a later play, so the hitch went unnoticed.
  - **How.**
    - Load every content id the cut uses before the first frame: textures, MeshPart / SpecialMesh meshes,
      SurfaceAppearance maps, fonts and sounds. Call `ContentProvider:PreloadAsync` on the template instances
      themselves as well as on the ids, and wait for it.
    - Then measure on the first play of a fresh Play session (stop Play and start it again; a replay does not count).
      Pass: worst frame far under 40 ms.
    - If it still hitches, the content was fetched but not yet drawn. Draw each template once before the show: behind
      a loading screen, or as a play at quality 1 hidden behind the letterbox. This is untested: measure it the same
      way. `categories/charge-ups.md` reports the same first-play gap for `Kit.surface` meshes.
- **Force a rebuild after every edit.** Templates that rebuild only when a build number changes film the old look.
- **Restore everything you touch, on end, cancel, reset and death.** Hollow Purple's list:
  - Lighting, Atmosphere and Lighting children (including ColorCorrection values), Bloom and other post effects;
  - camera type, subject, FOV and CFrame;
  - the root part's Anchored and the Animate script;
  - PlayerGui and CoreGui state, letterbox and title;
  - every Highlight.
- **Verify the restore with numbers.** Hollow Purple counted workspace descendants against a baseline (8362) and
  checked that `VFXKit_Live` was empty. It passed two replays, cancels at 1.0 / 4.9 / 7.2 s, `reset()` at 3 s, no
  camera, qualities 1 and 2, the player's death at 2 s (stopped at once, all restored) and no character (falls back
  to a stage caster).
- **Letterbox in and out, and a world tint, as part of the clock**, restored on every exit path.

## 10. Hollow Purple: what to learn

| Build | Builder / lead | The client | What went wrong | Lesson |
|---|---|---|---|---|
| 4 | 65 / ~60 | | impact core a soft white blob with no texture (the odd one out in the line-up); the red orb on the fire flipbook with a black smoke ring read as the FIREBALL reference, not "red: pull"; a heavy black ring round the travelling sphere; nearly all impact frames spent on the release | the hero core needs a texture and structure; a colour's meaning needs its own design, not a borrowed reference look; save the strongest frames for the climax |
| 5 | 75 / ~72 | **5/10**: "The explosion is horrible, theres no particles, the shakes and impact frames arent great, and most of the vfx just look like pngs. especially the orbs and the vfx on the ground, it looks drawn. ... the camera is like stuttery not cinematic or fluid, i also feel the pacing is a bit off ... also remove the color inversion." | big textured billboards and ground decals (code-made textures); thin particle volume; camera eased to zero at every key; 40-60 ms first-run hitches; colour-inversion impact frames | rules 1, 2, 5 and 14 of `craft/README.md`; section 3.1; section 9; no inversion |
| 6 | 74 | "better, but still NOWHERE near the level of the vfx we have made" | no inversion, 2,631 peak particles, layered 3D sphere cores with ForceField shells, spline camera, noise shakes, a title. But it was the builder's own approach: own layer recipes instead of the place's textures and the demos' numbers; big Neon / ForceField spheres; volume by count, not by the dark-partner, three-scale, negative-LE construction | start every layer from a recipe (`craft/choose-a-recipe.md`); count is not construction |
| 8 | no score: the impact is still below Solar Bloom beside it; the builder guesses the client would say "close, but Bloom hits harder" | not yet judged | built from 1.2.0's explosion recipe at K 3.4. Its first take was white for 6 frames: the scaled white core plus a flash that pumped Bloom. A violet -> deep body read as a dark ball, embers as dark confetti, and the whip ran at 355 deg/s | the dark step comes late; white cores cool when scaled; count white frames on film; the camera turn limit (3.1); the implosion finish (4.1); measure the first play of a fresh session (9) |

**The process lesson.** The builders' boards scored 72-75 and said "near the references" while the client saw 5/10.
Contact sheets of stills hide flat billboards, decals and camera stutter. A cinematic is judged in real-time video,
side by side with the demos and the references, before any score: `craft/self-review.md`, with the cinematic
questions in its section 3.
