# Fight animation: hand-keyed R6 combat seen from a gameplay camera

What a hand-keyed R6 fight clip must do so that it reads from the camera players actually use. Learned on the r8
triple combo (jab, rear overhand, jumping two-fist slam; lab brief 3, films CB10 to CB16, 2026-12-06/07) under the client's
notes. The bar is The Strongest Battlegrounds or better. Copy the references' motion **style** (timing, weight,
spacing), never their moves. Keys are hand-made: no generated or catalog animations, and no subagent keys the clip.

Tools and act files live in the lab, not in this package: `lab:tools/fistfight/` (`ff_r6_keys.py` builds the keys
into the module, `mv2_act1.py` is the combo). Read this page with `craft/README.md` rules 8 (anticipation, exact hit
frame, follow-through) and 13 (design for the real camera).

## 1. The R6 rig: what it can and cannot do

- Limbs are rigid boxes. Arm: 1 x 2 x 1, pivot 0.5 below its top, so its end face is **1.5 studs** from the pivot.
  Leg: 2 studs from the hip joint to the foot. Nothing bends: a rigid arm can only swing on a sphere around its
  shoulder, it cannot "pull back" along its own line.
- Arms hang **beside** the torso (centre line 1.5 from the torso centre), not under it. With the chest tipped flat,
  they cannot reach across under the chest: 1.5 studs is not enough.
- Two planted rigid legs of equal length always put the hips midway between the feet. For weight on one leg, plant
  that one and put the other **on its toe** (a world target at foot height, which may hover a hair): the weight leg
  then sets the hip height.
- Limb specs in the act files: `A(raise, swing, out)` angles **turn with the torso's yaw** (at yaw -116 "out to the
  side" still points at the opponent); `W(x, y, z)` aims at a world point (the end falls short if the point is out
  of reach, overshoots into the floor if it is closer); `T(part, offset)` aims at the other fighter. Use `W` for any
  path that must stay on one side of the world, such as "out to the camera side".
- Pin a planted hand or foot through a hold with a `W` target on the limb's own line, beyond the end:
  `target = centre + M @ (0, -1.375, 0)` (arm). The hand then stays put while the body shifts.
- **Keys store Euler angles (pitch, then a swing about the torso's vertical), and they are interpolated as angles.**
  Near straight up or straight down the swing is undefined: a target that passes there, or two keys with very
  different swings, spin the block about its own long axis. CB12's jab carry aimed the arm almost vertical
  (`W(-0.4, 4.7, -0.7)`): the swing jumped from 10 to 119 deg in one key and the arm rolled 70-80 deg per frame,
  which the client saw at once ("a sudden roll"). Keep a striking arm in ONE plane (constant swing, torso-relative) from
  the chamber through contact and back; let it turn only with the shoulder. Measure with `roll_probe.py` (twist rate
  about the long axis; anything over about 40 deg per frame reads as a roll).
- **A planted leg is not pinned between keys.** Leg angles are interpolated, so a foot planted on two keys while the
  hips travel far between them slides (0.53 on a long lunge). Add a key in between with the same spot.
- **Reach decides where a foot can be.** With the hips 2 studs high a 2-stud leg reaches only about 1 stud
  horizontally. A trailing toe aimed farther back than that floats off the floor (0.3-0.4 up), and a replant spot out
  of reach makes the foot drift forward then come back (0.5). Put the replant spot where the leg can reach when it
  lands.
- **A dragging toe goes ON the reach circle.** A `W` aim at a floor point inside the leg's reach pushes the end
  through the floor (CB13 jab: -0.28); one beyond it leaves the toe floating (0.15 through the hit-stop). Put the
  toe's edge exactly where the rigid leg meets the floor on the line toward the wanted spot (`trail()` in
  `mv2_act1.py`): horizontal reach `sqrt(4.25 - (joint height)^2)` from the hip joint.
- **A ball-of-the-foot pivot on a square leg** (the client on CB13: "show a heel lift and a pivot around the ball of the
  foot so the rotation visibly drives the cross"). The only readable pivot of a rigid box leg: one bottom EDGE stays
  level on one floor spot while the hip joint passes **over** it and then orbits it; the toe heading is the direction
  from that edge to the hip joint, and the heel rises as the joint moves past (0.5 at 0.55 past). The `BALL(x, z,
  head)` leg spec pins the edge and is re-solved every quarter frame between keys. A heading different from that lean
  rolls the box onto a corner (-0.23); a joint that passes **beside** the ball flips the heading 180 deg. So key the
  hip joint's path over the ball (`jpath(r, phi)`) with explicit headings along it (CB14: ball still within 0.01,
  edge level, heel 0.03 -> 0.54, toe 30 -> -48 deg with the hips).
- **The pivot leads the turn** (the client on CB14: "Give it a clear heel lift and pivot as the cross loads so the turn
  feels driven by the leg"). A toe that sweeps round WITH the hips reads as the leg being carried. Turn the toe while
  the joint passes right over the ball (r near 0, where the heading costs no hip travel), a key ahead of the torso's
  big turn, and end the joint farther past the ball for a higher heel (CB15: r 0.70, heel 0.60 at contact, toe 30 ->
  -56 deg, half the pivot done when the torso has turned 43%). Ease the heading through ALL the keys with one monotone
  cubic (Fritsch-Carlson): a smoothstep per segment stopped the toe at every key (43 -> 9 -> 43 deg/f, a stutter);
  one curve gave 15 -> 33 -> 14 deg/f.
- **Use a ball spec only for a leg that leans along its toe.** The rear leg of a wide stance leans sideways too (its
  foot 0.6 out to the side): a `BALL` with the torso's heading rolled the edge 0.17 into the floor. Keep such a foot
  flat on a spot (its centre 0.28 up absorbs the tilt) and push off by sliding the toe instead.
- **Two planted rigid legs fix the hip height, so solve the pose backwards.** With the lead foot planted under the
  hips, the hips sit too high for the rear heel to come up at all; the two-pin solver then slid the cross hips 0.73
  back. Solve the contact first (lead-foot direction, contact hips, pitch, roll: `cross_geo2.py`), derive the pivot
  spot from it, and on the way there solve the torso ROLL per key so both legs reach (`rear_key()`): CB14 came out
  +5 at the load (the rear side dips) to -15 at contact (the rear shoulder over the top), with no slide.

## 2. Weight: the feet drive the punch

The client's first note on CB10: "give the legs a clear job; plant the lead foot, let the hips travel over it, show the
rear foot pivot as the cross comes through".

- **Lead punch:** step the lead foot in, plant it, then carry the hips forward **over** it while the rear foot trails
  on its toe, the hips LEVEL. The client on CB14: "orange drops into a wide split stance, then rises sharply as the fist
  extends". Measured: the lead foot landed with its hip joint 1.63 from it, the hips fell 0.64 and rose 0.58 in the
  last half frame. A rigid leg holds the hips level only while its hip joint keeps its distance from the planted
  foot, so: land the foot with the joint about 1.2 from it, drive the joint on a straight line to its contact place,
  and let the lead side come up (torso roll 2 -> 16) as that distance shrinks. CB15: level within 0.07 from the plant
  to contact, 0.57 forward over the planted foot, the fist slowing a little on the plant and then speeding up to 2.7
  st/f into contact (step, plant, drive). Measure with `hips_probe.py`.
- **Rear power punch:** the rear foot plants, the weight rocks back over it (load), then the hips turn while the rear
  foot **pivots in place** (drift under 0.05 stud) and finally releases **in place** (lifts, then kicks back). A
  release keyed as a straight interpolation dragged 1.5 studs through the floor; key a lift in place first.
- **Steps hover, then plant.** One key before a foot lands, aim it about 0.95 above its spot, so it comes straight
  down. Without that the landing skidded 1.1 to 1.2 studs. After a body turn in the air the same trick stops the legs
  swinging through the floor on the landing (CB12: a 0.6 sink gone).
- The low wide stance is a pose to pass through, not a place to live: both fighters "spend much of the exchange in a
  wide, low stance" was a note against CB10.
- **Every foot has one job on every frame** (the client on CB12): supporting (contact point still; any pivot follows
  the hip turn), or stepping (unload, lift slightly, travel one way, replant), never in between. CB13's rear foot:
  planted through the load, unloads as the hips drive over the lead foot, lifts 0.1-0.4, travels forward only, replants
  just after the jab lands, holds within 0.04 through the load, pivots with the hips through the cross drive
  (toe heading +111 -> +164 deg), then releases.

## 3. Strikes that read

- **Separate the strikes by line and height.** The jab is straight and level, the cross is a wide overhand from above
  (the far-side rear arm only reads above the head, section 4). The client used the cross's shoulder turn and arm
  spacing as the standard for every hit.
- **Give the fist distance to travel:** chamber it higher and further back than feels needed, and start the attacker
  a little farther away; a fist that starts close to the target is buried between the bodies.
- **A punch is three readable poses:** load (weight back, fist cocked), extension at contact (front foot planted,
  chest forward, the arm past the front of the attacker's silhouette), retraction (the fist back up its own line to
  the chamber while the rear shoulder loads the next hit).
- **Build a straight strike backwards from ONE contact point** (the client on CB13: the jab "reads like a shove", the
  arm "angled between the two bodies"; measured: 24 deg up, 45 deg on screen, the fist slowing into the face). Measure
  the point on the defender's pose, put the striking shoulder exactly an arm (1.5) behind it on a near-level line
  angled a little toward the camera (`hips_for()`), aim the arm at that point from the load on (`W`), and let the
  body drive it in. CB14: 4 deg up, 8 deg on screen, 1.5 st/f and still speeding up at contact, torsos 28 px apart on
  screen. A torso roll that raises the lead shoulder (chin behind it) lowers the hips, so the rear toe can trail.
  Measure with `strike_probe.py` (aim, elevation, screen length and angle, gap, body gap on screen, speed, path).
- **The defender leans INTO the strike** (hunched, chin forward) so a level arm meets the jaw, and his recoil flings
  the arms OUT to the sides, never forward at the attacker. An overhand from the far side drives the head down and
  toward the camera, and the body spins with it.
- **The target reacts ON the contact frame: not before, not after.** Before: a recoil key placed shortly after
  contact is interpolated INTO the contact frame, so the head was already moving away and the jab fell 0.19 short.
  After: with both fighters frozen through a 2-frame hit-stop, the client saw "clear contact before purple's head
  visibly snaps back" (CB14). Key the contact pose on the contact frame, then the head alone half a frame later (a
  hard pow-8 snap, 0.18 off the fist), the chest and arms starting by the end of the hold, the hips and feet after
  that, eased, not snapped. "Start the recoil on the contact beat, then let the chest and legs follow a moment later."
- **The free arm sits on another level** than the striking arm (low and out, never at the striking height).
- **After contact the hand leaves the target's silhouette.** Rigid arms swing on a sphere: dropping the fist straight
  down after a jab to the jaw swept it through the opponent's chest (-0.30). Up and out clears it by the next frame.
- **Between strikes the free arm never passes forward at shoulder height.** In CB11 the lead arm came down from its
  carry through the front and hung level at the opponent for four frames: it read as a held second jab. Bring it
  down out to the camera side (world `W` targets), then keep it low through the next windup.

## 4. The gameplay camera hides the far side

The films use one fixed gameplay camera (r8: pos (-5.5, 7, -12.5), look (0.8, 2.2, 0), FOV 70; on screen +x is to
the left). Its right axis is (-0.89, 0, 0.45). Two consequences:

- Points side by side in z separate on screen by only **0.45 stud per stud**. Two fists 2 studs apart across the
  body landed 47 px apart at 1280 x 720 and read as one heap.
- Everything low on the far side of a fighter who faces his opponent is **behind his own torso**. The slam's far fist
  was 0% visible for the whole hold in CB11, whatever the arms did (sweeps over yaw, pitch, hip height and fist
  targets: torso in every case). The rear overhand only reads above the head for the same reason.

Fix it by composition, not by moving the fist around: at the slam the descent **whips the chest toward the camera**
(yaw -92 -> -25 over three frames, a 3/4 front view), the shoulder line crosses the screen, and the fists land as two
columns with the head between them (near fist 100% visible, far 45-75%, 95-103 px apart). The head then turns to
watch the opponent fly (check the neck-yaw sign: one sign turns the face away).

**Measure visibility; do not eyeball box renders.** `lab:tools/fistfight/vis_check.py` casts rays from the gameplay
camera to the end of each limb and reports the visible share, the screen points, the gap between two ends and what
hides them. The flat-shaded box renders of `gp_sheet.py` are fine for blocking but too crude to judge a crouched
pose; the Studio frame decided both times.

## 5. Air, impact, hold

- **Hit-stop belongs in the keys** (the client on CB13: "the hits look really weak"). Measured: the combo had none. The
  runtime's freeze frames are an effect (off in review films) and power-1 hits got no strike hold. Key it
  (`hitstop(f, H)` in `mv2_act1.py`, applied last contact first): the STRIKER holds the contact pose for H frames
  (jab 2, cross 3 at 30 fps); the receiver's head snaps on the beat inside that hold (`extraB` keys, section 3) and
  his chest has started by its end. Every later key, cue, window and the clip length shift by H. A freeze of BOTH
  fighters (CB14) delayed the reaction until after the hold.
- **No hit-stop where the attacker's motion is the impact.** The slam's 4-frame hold left the receiver "hanging in a
  lean before launching" while the attacker was "already low" (CB14). CB15: no hold; the contact key eases out
  (style `XS`, not `X`, whose flat out-tangent stopped the hips dead) so the hips keep sinking 1.18 -> 1.0 over the
  next 0.8 frame; the receiver's launch starts on the plant frame with a kick-start (style `R`: flat in, out at 1.5x
  the next slope), slowing to the top like a thrown body. "The launch should feel like the result of the ground hit."

- **The air pose evolves.** Hang time is several keys, not one: the trailing leg catches up, one shoulder comes
  through, the chest starts tipping forward before the drop, and the overhead pose stays readable at the top.
- **Two contact points on one beat** for a two-fist slam (section 4 for how to make them visible).
- **Compress after contact through the hips, not the pitch:** the hips and chest sink over the next frames while the
  fists stay pinned. Angled arms dip their box corners into the floor: raise the hips a little to compensate (lowest
  fist corner about -0.05 at contact, -0.25 at the deepest).
- **The hold absorbs force:** small weight shifts through the shoulders and the supporting leg (yaw and roll of a few
  degrees each way), the head comes up, nothing frozen.

## 6. Checks before any film

All in `lab:tools/fistfight/`, run with the build's environment (`FF_ACTS`, `FF_SRC`):

| Check | Tool | Pass |
|---|---|---|
| Fist to target per frame of each strike | `fist_gaps.py --nohold` | contact within -0.2 of the surface; clear of the target's body within about a frame after |
| Feet: skates on the floor, sinks through it | `foot_scan.py f0 f1` | no SINK; skids only where intended (a toe drag, a landing slide) |
| Limb ends and lows in a window | `mv_check.py f0 f1 step A` | planted ends still, lows near 0 |
| One value or pose in the act namespace | `geo.py "<expr>"` | (for probing) |
| Is a limb end seen from the gameplay camera | `vis_check.py f0 f1 step A RA,LA` | every contact point clearly visible, two-hand contacts well apart |
| Strike path into a contact | `strike_probe.py A LA B head <contact f> f0 f1 0.25` | aim within ~6 deg of the contact line, near level, fastest on the contact frame |
| Hip height and travel around a step | `hips_probe.py A f0 f1 0.25` (torso centre per step with its vertical speed, both feet's ends and lowest corners) | no drop-and-rise around a plant (level within ~0.1 from the plant to contact); forward travel continuous; planted lows near 0 |
| Limb roll and foot direction | `roll_probe.py A LA f0 f1 0.5` (legs add toe heading, sole tilt, PLANT, ball point and heading, heel height) | twist under about 40 deg per frame; a planted foot's end still; a pivoting ball still, its low corner near 0 |
| Torso-relative spacing (section 9) | `spacing_probe.py A f0 f1 0.5` (each limb's height above rest and forward reach in torso space, the leg tops, the joint offsets, the head's nod and tilt against the chest, the forehead-to-fist distance on screen) | tucks and separations where the pose calls for them; fists well clear of the forehead on screen |
| The same terms in a reference clip | `orinate_series.py 04_heavy_punch 4` | (reference numbers) |
| Ours vs a reference clip, aligned on the contact | `jab_compare.py <clip> <contact> t0 t1 0.5 RA <kc>` (`JC_SHORT=1`), `swing_probe.py <contact> t0 t1 0.25 RA` | chest heading within a few deg per key; feet, torso height and travel on the ref's curves (x0.7) |
| Arm path in torso space | `aim_probe.py A RA f0 f1` | r and azimuth move one way into the contact (no reversal the frame before) |
| A reference's torso pitch, roll and lean | `ref_euler.py <clip> <contact> <kc> t0 t1 [step]` (ref and ours per step: yaw, pitch, roll, lean along the line to the target and across it) | lean and roll on the ref's curve, not only the heading |
| Limb shapes in torso space | `limb_offsets.py who f0 f1 [step]` (each limb's torso-space offset, swing, out, tilt and height; left limbs mirrored) | the lead shin tucked into the torso, the trailing shin out at a visibly different angle |
| Two builds of the same keys | `pose_dump.py out.npz [--core mod]`, then `pose_dump.py --cmp a.npz b.npz` | 0 difference where nothing was meant to change |
| Blocking by eye | `gp_sheet.py f0 f1 step out.jpg gp|side|both` (`GP_TILE=640` for big tiles) | for blocking only |

## 7. Film and review

- Film from the **same fixed gameplay camera** at gameplay speed and at half speed, with flashes, afterimages, trails
  and shake **off** (the module's `review=true`), so the motion is judged on its own.
- The gameplay-speed export repeats near-identical frames in pairs (the capture runs at about 30 fps): judge
  readability there, but limb motion and smoothness on the half-speed take re-timed to real time (the 60 fps film).
  At speed 1, film second t is about animation frame 30 t.
- Crop and tile frames with ffmpeg `select` + `crop` + `tile` to compare versions side by side (ffmpeg's `drawtext`
  fails here without a fontconfig file; know the start frame instead).
- Keep a copy of the act file per version (`mv2_act1_v5.py`, `_v6`, ...) before each round.

## 8. Cutscene knockback: the launch, the bounce, the floor (Black Flash rounds 10-12)

A cutscene owns its camera, so the hit can carry a body far and the floor can take it. The client's notes on this cut:
"the wind up is great, but the speed and follow through of the punch isnt really that great", "when the guys on the
floor ... hes floating", and the flight "should be like those animes, where they hit the floor, stay in the air for
like a second, and hit the ground and jump up again".

**The strike accelerates into contact and keeps going.**
- Space the keys so the gaps shrink toward the contact: an ease-in key to start the drive, then linear segments, each
  covering more distance per frame than the last (round 12: 94.6 coil, 96.2 "I", 97.8 "L", 99.1 "L", contact 100
  "O8"). Even spacing reads as "the same linear speed" however fast it is.
- The follow-through drives past the contact: the arm goes on up and through, the body rises onto the lead foot, the
  rear leg kicks back, then the whole body settles over 10 frames or more with the head and arms lagging behind the
  hips (overlap). A strike that stops dead on the contact frame looks stiff.

**The anime knockback, in four beats.**
1. Launch: fast and short (about 31 studs in 7.5 frames), a tumble keyed densely (a key every half frame) so the
   spin cannot shortcut.
2. First hit and the hang: a "B" contact key on the floor, then one arc of about 1 second (30 frames) whose time is
   warped, t + 0.14 sin(2 pi t) for t in 0-1: it leaves the floor fast, hangs at the top and drops fast. A plain
   parabola in keyed time reads as slow motion, not as a hang. Shoot the hang from below.
3. Second hit and a small, fast bounce (about 0.3 s, a third of the height): it sells the weight of the first.
4. The roll and the stop: a log roll that slows, e = 1 - (1 - u)^2.2, into a slide, then a struggle on the floor.

**Lying flat with an R6 rig.** Limb angles interpolate per component (raise, swing, out), and the depth of a hand into
the floor when the body lies face down is cos(out) x sin(raise):
- to sweep an arm round on the floor, keep raise 180 and change out (out 0 = overhead, 90 = out to the side);
- raise past 180 lifts the hand off the floor (a reach or a claw);
- at out 90 the raise only turns the arm about its own length (the hands stay flat; a 1 x 1 arm's corner still dips
  0.2 at 45 degrees);
- anything else between two flat poses passes through the floor (round 12's first claws: 0.7 studs) or props the chest
  up off the floor (raise 30-150 holds the torso 0.5-1.1 up: the "floating" that the client saw).
Put every key that touches the floor on it (the act's b_rest: the lowest corner at a set clearance), add a key in
the middle of any fast change of support (push-up, collapse), and run the floor check after every re-key.

**A planted foot in a fast transition.** When the root eases on one curve and the planted leg's angles on another
(an "O4" snap from the hold into the follow-through), the foot dips through the floor or lifts off for a frame. Give
the leg the root's ease (per-group style, e.g. "O4 LL:S") and probe the lowest corner every 0.1 frame across it.

## 9. Torso-relative spacing: blocks tuck in and swing out (combo v11, CB16)

The client's notes on CB15, when the jab and the cross already read: "The biggest difference from Orinate is where each
block sits relative to the torso as the pose changes": a limb pulls up into the body on one pose, swings far out on
the next, then settles back in. "A brief overlap at the hip or shoulder, or a gap at full reach, can be the right
pose. Judge it by the silhouette and how the block gets there and leaves."

**Measured in the Orinate clips** (`lab:tools/fistfight/orinate_series.py`, `orinate_pivot_fit.py`; the clips are
references only, never copied): their limbs are NOT fixed at the joints. Arms slide 0.1-0.5 stud off the shoulder
(up to 0.9), a kicking leg 0.2-0.4; the head stays fixed. In 04_heavy_punch the striking shoulder drops about 0.6 and
back on the windup, the arm slides up to 1.2 forward on the strike while the other arm pulls back 0.37, and the rear
leg lifts with its top tucked 0.65 up into the hip. In 09_hit_stagger the head leads the chest by 40-60 deg of nod.

- **Joint offsets.** A per-limb shift of the pivot in torso space (`off={"RL": (x, y, z)}` on a key; track groups
  `RAo`, `LAo`, `RLo`, `LLo`, each lagging with its limb). With every offset at 0 the keys come out identical to the
  build before (`pose_dump.py --cmp`: 0.0000), so it can be added to a finished clip without re-keying.
- **On a rigid leg the tuck is the knee bend.** Sliding a planted leg's top up into the hip (+ world y) lowers the
  hips over the same foot, which is what a knee would do. The planted-leg solver must take the offset into the hip
  height (`hy_for(..., off)`) and the bakes must re-aim from the shifted joint, or the foot skates. Jab: the lead leg's
  top 1.05 up into the hip at the drop (CB15: 0.68) while the rear leg reaches 0.69 back at contact (0.47).
- **Tight, then wide.** Cross: the rear leg tucks (top 0.53 into the hip) as the hips load and is straight again by
  the hit; the striking shoulder pulls back and down at the load, then the arm separates 0.16 forward at contact and
  0.33 in the follow-through while the free arm pulls back 0.26. Jump: on the way up one leg tucks until its top
  overlaps the lower torso (1.8), the other trails 1.0 back; near the top the legs open at different heights.
- **Arms out of the head's silhouette.** On the gameplay camera a side-to-side V of the arms lies along the view, so
  the far fist sat 48-61 px from the forehead at 1280 x 720. A front/back V (one arm forward and up, one back) put both
  fists 64-79 px clear. Then draw the head down toward the chest (nod +21 to +29) as the arms start to drive down.
- **The receiver's head goes first.** Nod and snap on the contact beat, the chest and the legs catching up through
  the hold (09_hit_stagger), on top of section 3's reaction timing.
- **A two-fist slam: fists in front of the shoulders, landed exactly.** Put both fists ahead of the shoulders, solve
  each arm's vertical offset so its end lands on its floor spot (`crouch()` in `mv2_act1.py`), then let the hips keep
  sinking after the plant (1.18 -> 0.98 -> 0.86) with one leg tucked under the body and the other out to the side,
  the arms sliding back in 0.15 after contact, and the head dipping about a frame and a half later. Moving the far
  fist off the head's line on screen took it from 37-89% to 78-100% visible (`vis_check.py`).
- **How to work it:** block the tight and the wide version of each pose from the gameplay camera, then scrub the
  transitions from the side. Compare with the reference in the same torso-relative terms (height above rest, forward
  reach, leg top, offset): `spacing_probe.py` for ours, `orinate_series.py` for theirs.

## 10. Copying a reference strike: the whole body, key for key (jab v13, cross v15)

The client, choosing a new reference after v13: "the lower body contributes much more to the punch ... Rebuild that
continuous movement before polishing the contact pose." The cross was rebuilt from `14_punch_best` (a rear-hand
step-through overhand: the rear forearm chambers back, the torso unwinds 155 deg and pitches ~50 deg over, the rear
shin swings forward under the body and lands with the hit, the lead shin trails up behind). Films: `lab:captures/
demos/FIST-FIGHT/r8/punch14/SBS_v15_*.mp4` (ref left, ours right, same camera, aligned on the strike).

**Measure the reference, then copy its curves, not its poses.**
- Align the clips on the contact: ref frame kc <-> our contact, 60 fps ref = 2 ref frames per our frame
  (`ref_clip_build.py <clip> <contact> RA <kc>` places the ref on our A at that alignment for playback;
  `jab_compare.py <clip> <contact> t0 t1 step RA <kc>` prints both per step, `JC_SHORT=1` for one line each).
- The chest heading must match KEY FOR KEY, not only in total: v15a unwound the ref's 133 deg but started 10 deg late
  and read lagging; shifting every key from the coil to the follow-through by the same 9 deg put each of 13 samples
  within 3 deg of the ref.
- Read the limbs as the brief puts them: each arm block a forearm (elbow to wrist), each leg block a shin (knee to
  ankle). Take the ref's per-limb offsets and angles in torso space and key them (`ref_offsets`: RA chambered at
  A(-41, 0, 72) with its block slid back 0.83; the rear shin's knee tucked +0.2 -> +0.8 through the swing).
- Scale distances (ours x0.7: the rear foot swings 3.9 studs, the torso travels 1.5); keep angles and timing.
  Where the target forces a change, say so (our pitch 40, not 50: the ref punches a low target, ours is a head).
- After contact the ref decelerates hard too (chest 54 -> 18 deg per our frame): match that, do not invent a carry.

**Author the torso centre, not the root.** `stand()` takes the ROOT on the hip line; every probe reports the TORSO
CENTRE = root + R(yaw, pitch, roll) (0, 1, 0). At pitch 40 they sit 0.64 apart, so a contact pose authored as a
centre landed 0.55 off. `RT()` / `xk()` in `mv2_act1.py` take the centre; `reach_hips()` solves the centre that puts
the fist on a contact point at a given arm elevation and azimuth.

**Feet on the floor at any lean.**
- A planted foot on its edge: `BALL(x, z)` with head None. The core turns the edge along the real lean (ball -> hip
  joint), so it lies level. An explicit heading, or one aimed at the torso centre (0.5 off the joint), tipped a corner
  0.08-0.18 into the floor. `ball_spot()` solves where the edge lands for a given root and leg offset.
- Flat `(x, z)` spots assume a ~34 deg leg slant (FOOT_Y 0.28): a wider stance sank purple's corners 0.18-0.29, a
  near-vertical leg floats up to 0.26. `bstand()` re-plants flat spots as level edges and tucks each knee by exactly
  what keeps the old hip height (the poses do not change, only the sunken corners come out).
- A `W` or `BALL(.., y)` aim on a LIFTED foot gives a direction only: a target inside the leg's reach drives the end
  below the floor. Lift a foot with the knee tuck (+y offset), not a higher target. A shin swinging forward passes
  under its hip at its lowest: tuck it 0.7-0.9 as it passes (ref: up to 0.8), and keep a lifting lead leg tucked
  until its foot is clear.
- A landing that tucks too deep cannot reach the floor (the leg's reach drops below the hip height) and lands under
  the body: the step-through lost 1.5 studs at tuck 0.4. Tuck before and after the plant, not on it.
- A tuck on the supporting leg lowers the hips: torso height into contact comes from it. v15 lowered the lead leg's
  tuck at 42.1 (0.25 -> 0.17) to remove a 0.07 bump up into the hit (the ref holds level, 2.57, k34-k37).

**The striking arm through an overhand.** `aim_probe.py A RA f0 f1` prints the arm in torso space (r from straight
down, azimuth). A W aim placed out at the far side "so the fist comes from there" swung the arm BACK in torso space
(az -68 -> -112 -> -73) one frame before the hit: the fist slowed 4.5 -> 2.4 -> 4.6 st/f and the block rolled
96 deg/f. Key the arm at a steady torso-space aim (`AIM(L, r, az)`; A() angles are taken before the torso pitch, so
a sideways arm measures r ~ key r + pitch) and let the unwinding chest carry the fist round: the speed peaks a frame
before contact (4.5) and carries in (3.3), as in the ref, with no roll over 32 deg/f.

**Clear the target after an overhand.** The defender's head goes back and turns away on the snap (neck pitch 14, yaw
-46, roll 30, torso 0.14 back), not forward into the fist (pitch 32 tipped the face 0.3 into the forearm); the
forearm block springs back off the face (its slide goes from -0.45 forward to +0.08 in half a frame). Measured with
the fist's last 0.6 stud and the block's corners: -0.07 at contact, -0.14 at worst a quarter frame after, clear by
the next frame.

**The jab lessons that carried over (v13).** No hit-stop: the contact flows and the target reacts on the beat. The
reach comes from the turn (`hips_for_off`), not a lunge. The head counterturns onto the target with no neck lag (a
lagged neck spiked 15 deg off). The striking shoulder's offset is held back until the last 0.4 frame so the fist
accelerates into contact. Swings that end on W aims are keyed with `AW()` (an A(.., 0, abduction) key blending into a
W aim spun the block 74-85 deg/f). The follow-through turn of one strike is the load of the next.

## 11. The follow-through is the next move's load (cross -> jump, combo v16)

The client on the v15 cross: let the chest pitch down and forward more as the forearm comes through, the head steadier than
the chest, the free forearm open behind; carry the ref's shin shapes further through the hit (lead shin tucked into the
torso silhouette, trailing shin out at a visibly different angle, then swung back under as the body loads); and "use
that low, wide follow-through as the first part of the jump load", since the ref holds its finish only because it is a
standalone punch. Films: `lab:captures/demos/FIST-FIGHT/r8/punch14/SBS_v16_*.mp4` (ref left, ours right, frames 14 to
58: the cross through the take-off; the ref holds its last pose from 53.6).

**Measure the reference torso's roll and lean, not only its heading.** `ref_euler.py` showed the ref's chest pitched
44-51 deg and rolling from -15 (coil) to +26 at contact and +37 in the hold, its torso leaning ~52 deg along the line
to the target; ours leaned 15-27 deg, tipped toward the camera instead. v16 rolls ours -8 -> 8 -> 24 from contact into
the follow-through: lean along the line 27 -> 36 -> 45, the chest heading unchanged (roll in `rootR(yaw, p, roll)` is
right side down and does not turn the chest).

**Copy limb shapes in world terms when the torsos differ.** The ref's trailing shin copied in torso-space angles onto a
torso that rolls 36 deg less put the foot on the far side of the body and 0.33 into the floor. Place a free foot
relative to the torso centre, back along the line and out across it (`TRL(c, back, side, y)` in `mv2_act1.py`), then
read the shapes back with `limb_offsets.py`.

**A roll lifts the hips through every planted leg.** At roll 24 the same knee tuck raised the hips 0.23. Solve the tuck
for the hip height you want instead (`tuck_for` / `tuck_root`: bisect the planted leg's y offset until its ball holds
the hips there): v16's torso centre falls in one line from contact into the crouch, 2.57 -> 2.51 -> 2.48 -> 2.46 ->
2.43 -> 2.40 -> 2.37 -> 2.30, then the push-off. No rise between the follow-through and the load.

**The two shins.**
- The lead (landed) foot stays on its ball with heading None (`ballj`), so its edge stays level while the hips travel
  and turn over it; it pivots 0.64 on the ball through the turn into the load, like a real pivot. A fixed heading (150)
  sank a corner 0.10-0.14 once the lean changed. Its knee tuck is solved (above), which draws the shin into the
  torso's silhouette.
- The trailing foot extends out behind (TRL back 1.7 -> 2.6 studs, its end 0.2-0.3 off the floor), then hangs over its
  spot (`hover_off`: the tuck that puts the end at a point, `|E - joint| = LEN`) and sets down at 48.8 for the deepest
  part of the load. Planted earlier with the hips still behind it, its edge sank 0.13 or the ball pivoted 90 deg.

**Keep the twist continuous between key forms.** Every limb key is one Euler triple yxz(raise, twist, out); a `W` aim
stores (raise, azimuth, 0), a planted ball (raise, heading twist, out). Keyed in different forms the twist jumps: the
trailing shin went 0 -> -134 in 0.7 frame and its foot looped 0.6 on the way down. `legA(.., twist)` re-expresses a
lifted leg's direction with a twist between its neighbours (-73 -> -95 -> -124 -> -157). Do not unwind a large twist
across keys at a high raise: re-expressing the knee-drive keys (raise ~100) at twist -120 / -75 drove the
decomposition into gimbal (raise -98 -> -198 -> -306) and the shin rolled 60-80 deg/f.

**An R6 limb is a square box: a quarter or half turn about its own axis is invisible.** The feet left their balls with
their plant's heading twist (RL -461, LL -162) into jump keys authored with twist 0, so both shins spun 101 and 162
deg in 1.8 frames (`roll_probe.py`: 44-57 deg/f). `LIMB_TURN = {(who, group): [(t0, t1, k)]}` in the act makes the core
re-express every key of that limb in the window as the same block turned k x 90 deg (the Euler branch nearest the key
before): RL k -1 and LL k 2 from the first jump key on, and the take-off twist is under 5 and 25 deg/f. Valid only
while nothing on the limb shows which way it faces (no Shirt or Pants, trail attachments on the axis; the
guide-clothed rig shows it).

**Film a combo strike through into the next move.** The preview of a strike that loads the next one runs to that
move's take-off, beside the reference holding its finish, so the carry of momentum can be judged.

## 12. Landing from a jump: legs that split in the air, spots from the landing pose (combo v17)

The client on v16: "i just dont like how the legs are, and how he lands from the jump". Measured on the box renders
and `foot_scan.py` / `roll_probe.py`, frames 55 to 90:
- near the top both legs opened SIDEWAYS (out 56-62 deg each): a star, then hung straight down together like pegs;
- the two landing spots CROSSED (right foot behind-left of the hips, left foot in front-right), kept from the
  stance the move ends in, so with the hips low both legs needed deep knee tucks and stood beside the torso like posts;
- the hovering feet swung 0.22-0.26 through the floor into the plant, and a shin spun 80-126 deg/f as it landed.

**In the air, split the legs front to back, at two heights.** Lead leg forward and low, the other back and high
(`A(40, -10, 16)` / `A(-46, 0, 16)` at the top), the body a drawn bow under the overhead arms. On the way down they
split toward their landing spots: the plant leg reaches down, out and forward, the kneel leg swings back. From the
gameplay camera a front/back split reads as a stride in the air; a sideways split reads as a star.

**Take the landing spots from the landing pose's own hips, never from the stance after it.** A three-point landing
facing the camera: the plant foot out to its own side and a little forward (1.15 out, 0.3 forward: the leg ~38 deg
off vertical), the kneel leg long and straight behind its own hip (1.45 back, ~48 deg), both fists on the beat. The
stance comes back by stepping during the rise (the kneel foot steps under, then the plant foot steps into place).

**Plant one foot first.** The plant foot touches down half a frame early and takes the weight; the knee and the fists
land together on the beat; the hips keep dropping THROUGH the beat (1.18 -> 1.06 -> 0.98) while the plant foot skids
out 0.2 and stops.

**At a steep pitch, tuck along world up.** `tuck_root` slides the hip joint along the torso's y, which at a 70 deg
pitch points mostly forward: the leg is shoved forward, not shortened. `lift_root` bisects a world-up lift of the joint
(`lift_off`) until the ball sits on its spot at the chosen hip height; `land()` keys a pose with the root exactly
where it is authored, the planted legs solved that way and the fists pinned by arm slides.

**Hover a free foot by its end point.** A `W` aim fixes only the direction, so the leg runs its full length and the
hovering feet went 0.35 through the floor. `hoverA` = `hover_off` (the tuck that makes |end - joint| the leg length)
+ `legA` (the direction with a chosen twist): the end sits exactly where it is put.

**Lift before travel.** The kneeling knee comes straight up off the floor before the foot travels (a key 1 frame after
the release); a step lifts, travels on a line at a low height and sets down. Left to interpolate from the plant to a
far hover, the foot dragged 0.13 through the floor and skidded 0.25 onto its spot. Do not switch forms on a planted
foot: a ball spot and a flat spot at the same (x, z) put the foot 0.3 apart; keep the ball until the foot leaves.

**Quarter turns by nearest key.** `LIMB_TURN` windows take `"auto"`: each key becomes whichever quarter turn of the
block sits nearest the key before it. A kneel (ball form, its own heading) and the hover keys after it (twist 0) were
140 deg apart: the shin spun 125-200 deg/f as the knee came up; with `auto` the worst left is 43 deg/f, and a sweep of
the hover keys' twist values against `roll_probe.py` (a few values each, the worst rate per window) took the knee lift
to 16 deg/f.

**Lift the head after the impact.** v16 kept the head buried between the fists through the whole hold: from the
gameplay camera only the top of the head showed. Head down on the beat, then up and turned to watch the target fly
(neck raise -34 -> -62 with the turn, the chest easing 73 -> 65 deg). A round head turned up toward the camera can catch
the sun as a bright spot; check the film, not only the box renders.

Films: `lab:captures/demos/FIST-FIGHT/r8/punch14/v17/V17B_LAND_*.mp4` (frames 46 to 95: the load, the jump, the landing
and the rise; review takes with no effects, `_FX` takes with them; `_60fps` = gameplay speed, `_half` = half speed).

## 13. A whole fight: exchanges, spacing, footwork, hits with force (fist fight v18)

The client, after v17: "just make the fist fight", "make sure the hits actually follow through and look like theyre hit
with force", "remember the thing about the legs". Three exchanges in front of the v17 combo (a slipped jab, a blocked
cross and a liver hook; a spinning sweep that is hopped and punished with an uppercut; a fist clash that blows both
apart), then the combo as the finisher: 214 frames at 30 fps, about 7 s. What it took:

**A key's frame number is a 30 fps frame.** The first draft keyed the hop and the sweep over about 3 frames (0.1 s).
A hop of 1.3 studs is airborne about 6 frames (2 sqrt(2h/g) with Roblox's g of 196 studs/s/s), a spinning sweep about
10. Time every move in real seconds before keying it.

**Check the yaw sense on one key first.** Here a higher yaw turns the fighter to his LEFT; a fighter facing +x coils a
right-hand power shot by LOWERING the yaw (orange coils at -112, contacts at -62). The draft had the coil backwards for a
whole exchange.

**R6 spacing.** With the guards out, the roots need 4.4+ studs between them; a pitched crouch puts the head 1.1-1.2 in
front of the root. Almost every overlap `overlap_scan.py` found in the trades was heads and forearms, not the punches.
Fix the receiver's arms (hanging while he sweeps, low when he rises: the chin is open) and land the attacker OUT of
reach, then close the distance WITH the strike.

**Step in with the strike.** Orange lands from the hop 0.5 back; on the drive the lead foot steps in, the rear foot
drags after it on its ball (dust at the drag), and the fist arrives as the lead foot plants. A strike thrown from a
stance that is already in range reads as arm-only.

**Solve the root from the contact.** `root_at(target, dir, hy, yaw, pitch, roll, arm, off)` returns the root that puts
the fist exactly on the target (under the jaw for the uppercut, the meeting point of a clash); the feet follow from
that root (`fsp`). An uppercut needs the receiver tall and the striker low: 49 deg of arm rise instead of a flat 31.

**Hits with force.** The fist drives THROUGH the target (the follow-through key is 1.5 studs past the chin), the
striker rises with it, the receiver's head snaps on the contact frame (snap style), the body follows up and back off
both feet with the legs split (the rear one tucked lower), lands lead foot first, knees give, two stumble steps, guard
up. A clash knocks BOTH fighters back: arms thrown up, feet skidding 1.1 studs with dust, then a reset. The opposite
hand is yanked back to the hip on the contact: more turn, and it clears the camera's view of the strike.

**The far-side arm and the camera.** From a side camera a fighter's rear (power) hand is on the far side of his body:
the uppercut read as a flash with no fist. The camera swings 42 deg round toward the striker's front for that hit (in
over 7 frames, held 3, back over 11), and pushes in on every landed hit (0.68 of the follow offset down to about 0.52,
in over the 6 frames before contact, out over 10) with the shake on the contact frame.

**A full spin never unwinds.** Key the spin's yaw past 360 (100 -> 446) and add 360 to every later key of that fighter
(a post-pass); a cut key back to 86 baked a one-frame jump that put a leg 0.21 through the floor.

**Steps by helper.** `stepk(fn, leg, times4, k0, k1, from, to, other, N, RA, LA)`: lift (u 0.22, clear 0.12), travel
(0.7, 0.14), set-down hover (0.95, 0.1), plant, the hips eased between two keys. The hover target is moved 0.45
outward to the ball's edge, because a planted ball spot puts the EDGE on the spot: without it every landing skidded
about 0.45 as the foot set down.

**Footwork order.** The hips never pass over a planted ball foot: its heading flips and it spins. Step the foot that
keeps the hips behind the planted one. Closing 2 studs after a skid takes three steps (rear foot up short, lead foot out
to its spot, rear foot to its spot); two steps left a 2.9-stud lunge whose lead leg sank 0.14 into the floor.

**Floor check.** `overlap_scan.py` now also reports every part below the floor (FLOOR rows). An R6 leg is a box: a
planted leg 40 deg off vertical sinks its corner 0.14 even with the foot flat. The fix is a shorter stance, not a
higher hip.

**A ModuleScript holds under 200,000 characters.** A whole fight is about 260k per fighter: the writer cuts each
fighter's track groups into parts under 180k (`KeysA`, `KeysA2`, ...) and the main module merges them.

Films: `lab:captures/demos/FIST-FIGHT/r8/fight_v18/` (`FF_v18_fight_*`: cinematic camera with effects;
`FF_v18_review_*`: the fixed gameplay camera, no effects; `_60fps` = gameplay speed, `_half` = half speed).

## 14. Robotic motion: one limb at a time, many small dead steps (fist fight v19)

The client, after v18: the small steps "look weird and robotic", "its like theyre just moving one limb at a time".
Research (14 tutorial videos and about 12 written pages, with sources: `lab:briefs/robotic_motion_research.md`) and a
profiler run on our keys and on the reference clips found four causes. All four were in how the keys were built, not
in the poses.

**Measure it first: `motion_profile.py`.** `python motion_profile.py ours f0 f1 AB` profiles the keyed fight;
`python motion_profile.py orinate` profiles the reference clips. It samples at 60 fps and measures six groups (torso,
head, both arms, both legs; limbs relative to the torso):
- still %
- parked/s (a group still for 2+ frames while another moves fast)
- full stops/s (fast, then dead, then fast within 0.5 s)
- active groups
- torso share (torso speed against arm speed)
- every foot lift-off, with its travel and air time

| | reference clips | v18 | v19 |
|---|---|---|---|
| arm groups still | about 4 % | 30-33 % | 3-5 % |
| arm full stops per second | 0.2-0.3 | 2.6-2.9 | 0.6-1.2 |
| orange's steps, exchanges (3.5 s) | | 12, mean 0.63 studs | 5, mean 0.80 |
| purple's steps, exchanges | | 17 | 13, mean 1.38 (incl. flights) |

**Cause 1: dense full-pose keys with monotone tangents.**
- The interpolator's monotone (Fritsch-Carlson) tangent is 0 wherever a channel reverses or repeats a value.
- A full-pose key every frame or two, where most channels repeat, makes every limb sit flat between the keys that
  change it. Each change then starts and ends at zero speed.
- Limbs fire in turn from dead stops: that is the "one limb at a time" look.
- Fix:
  - Key only what changes, and let the rest interpolate across.
  - The hips lead; the head and arms trail 0.5-1.5 frames per link (`lag`), and the whole chain spreads over 3-5 frames.
  - Keep speed into contacts and plants: no ease into a strike or a foot contact.

**Cause 2: steps keyed with the upper body frozen.**
- The step helper held head and arms constant for its four keys, so every step was the legs alone.
- Fix: `stepk` takes `TO(start, end)` values for the head, the arms and the other foot, and blends them across the
  step on the same eased weight as the hips. On a step, the chest and arms counter the hips.

**Cause 3: many tiny repositioning steps.**
- In v18 the fighters took 3.5-4.9 steps a second, 0.6-0.9 studs each, and each one was its own stop-start event.
- Research and the boxing sources agree: small steps are not what reads as robotic. Isolated dead-stop steps with the
  body frozen are.
- Fix: steps belong to actions:
  - the step-jab (the fist lands as the lead foot plants)
  - the step-in hook
  - the drop-step under a sweep
  - one stumble after a hit
  - the charge
- Dodges are hips and ball pivots with the feet planted.
- Between exchanges there is one committed reposition: a merged step-drag (the second foot lifts before the first
  plants, the hips moving the whole time), a dash of 10-12 frames, or a pivot.

**Cause 4: the drift layer was off in the exchanges.**
- Fix: drift on for both fighters through the whole fight.
- Mute it on the striking arm about 0.7 frames either side of each contact, so contacts stay exact.
- No group sits dead for 4+ frames while the fight is on.

**Pitfalls of the rework.**
- **Removing a step moves every later spot.** Orange stood 0.57 studs closer once the slip steps were gone, which put
  purple's sweep feet out of reach. Re-run the build with `FIGHT_DEBUG=1` after every footwork change and clear every
  "knee tuck out of range" line.
- **A trailing foot must stay within reach at every key of a step.** v19 dragged the rear foot in during the step
  (`other = TO(from, nearer spot)`). Section 15 replaced that: a dragged planted foot reads as a foot carried by the
  body. Lock it, let the hips wait a beat over it, or give it one real step.
- **A merged step-drag.** Solve both legs at each key from the same hip blend with `hv()`:
  - the lead foot is in the air from w 0 to 0.7;
  - the rear foot lifts at w of about 0.4, while the lead foot is still in the air, and sets down by w 0.95;
  - the hips rise about 0.08 × sin(π w).
- **Raised guards pass through the attacker's arm.** A guard thrown up after a hit went 0.5 studs through the hooking
  arm. Throw it up and outward (more swing and abduction), cave the torso in less, and mute the drift there.

**Not done yet (next rounds):**
- overshoot and settle on arrivals (1 frame past, then back);
- left and right arms staggered 2-4 frames;
- a root that keeps translating at the lift and the plant of `stepk` (it is eased to rest at both).

Films: `lab:captures/demos/FIST-FIGHT/r8/fight_v19/` (`FF_v19_fight_60fps.mp4` gameplay speed, `_half` half speed).

## 15. Legs that hang, feet that stay (fist fight v20)

The client, after v19: "still robotic, i dont like how the feet are attached to the torso". Earlier notes from the
same client say what they want instead:
- "the feet is like kinda detached from the body but not really";
- the feet "jitter instead of staying in place";
- treat each leg block as a shin, from knee to ankle, that can tuck its top into the torso or pull away from it.

Two things made the feet read as attached. Neither was the leg speed: relative to the torso, our leg tops already moved
as fast as the reference clips' (`leg_float.py`: ours 2.2-5 studs/s, references 0.4-4.6).

**Tell 1: the legs hinged at the chest.**
- The R6 leg joints sit in the torso, so every chest pitch, roll and twist swung both legs with it. A real pelvis
  turns much less than the chest.
- Our knee tuck (the joint offset) slid the leg top straight up into the body, like a piston. The reference clips' leg
  tops go forward and up.
- Measure it with `leg_detach.py refs` and `leg_detach.py ours f0 f1 AB`: the leg-top offset from its socket in torso
  space (mean, p90, x/y/z means and ranges, thigh pitch). `ref_sheet.py <clip> f0 f1 step out.jpg side` draws a
  reference clip as boxes, to compare with `fight_sheet.py ... side`.

| leg-top offset, exchanges | reference clips | v19 | v20 |
|---|---|---|---|
| mean size | 0.37-0.45 | mostly +y | 0.45-0.64 |
| direction | forward (z -) and up | up, z about +0.1 | z -0.13 to -0.20, y +0.3 to +0.6 |

**Fix 1: the knee pass (a pelvis model).** This pass runs after all the keys of an act are built. For each key:
- The pelvis yaw is the fighter's yaw smoothed over plus or minus 8 frames, plus 25 % of the key's own deviation from
  it. The pelvis takes 12 % of the chest's pitch and 15 % of its roll.
- Each leg top sits 0.3 forward and 0.06 out from the pelvis socket.
- The pass solves the smallest world-up lift of that point that keeps the foot where it is:
  - for a planted foot, the same floor point at the same leg length;
  - for a lifted foot, the same end.
- The result is written back as the joint offset in torso space.
- The pass fades out above 60 degrees of chest pitch (dives and flips keep the rigid legs).
- It leaves a key alone when the tuck would fall outside -0.3 to 1.35. Count the left keys with `FIGHT_DEBUG=1`
  ("knee pass ... left rigid").
- A flat (W) foot can tip a corner into the floor once the joint moves. Scale the offset back (1, 0.66, 0.33, 0) until
  no corner sinks.

**Tell 2: planted feet dragged with the body.** v18 and v19 used drags in place of steps: the step-jab's rear foot, the
cross's lead and rear feet, the hook's rear foot, the stagger, the drop-step, the uppercut and the clash. A planted
foot that slides with the hips is a foot carried by the torso, whatever the direction and the stop.
- `slide_scan.py f0 f1` follows each foot's contact patch (the corners within 0.06 of the lowest, while the lowest is
  under 0.05) and sums its floor travel per run.
- `foot_scan.py f0 f1` follows the foot's end centre. A foot rolling onto its toe moves its contact patch but not its
  end. Confirm every slide_scan run with foot_scan before you "fix" it.

**Fix 2: lock the foot, let the hips wait, or take one real step.**
- A planted foot stays planted until it lifts. Slides stay only for hit reactions (knock-back skids, the clash skid,
  a skid along a body hook, a stumble after a landing) and for a sweep, where the sliding leg is the move.
- Locking a foot can put a key out of reach. The first lock in v20 gave 27 "knee tuck out of range" lines. For each:
  - If the hips travel only a little past reach, the hips wait a beat over the planted foot. The foot peels from its
    toe (an air key with u about 0.04 and 0.1 clearance) as the hips go past.
  - If the hips travel far, give the foot one real step: lift, travel, set down. Not a drag and not two small steps.

**Fix 3: the step pass.** `hv()` aims the leg's END centre, but a planted ball stands on its edge, and a tilted block's
lowest corner is not under its end. Without this pass, the contact patch jumped 0.4-0.9 studs between the last air key
and the plant. For every step (a lifted run of 5 frames or less between two planted keys of one leg):
- The end goes on the straight path between the two prints, at the key's own fraction of the step. The last air key is
  at least 97 % of the way.
- The arc grows with the step: extra clearance of 0.24 × sin(π u) × step length (up to 1.5 studs). v19's 1.7-stud steps
  skimmed 0.05-0.13 over the floor and read as slides.
- A foot far behind (or ahead of) the hips cannot lift high: its block would lie flat with the knee on the floor.
  - Cap the end's height so the joint stays near its keyed place.
  - Never start from `hv`'s dropped hip (offset y -0.6); allow at most -0.35, a small pull-away (the shin model).
- A foot the hips have left out of reach moves further along its path (it is in the air) until it is within 1.9
  studs of the joint.
- Each air key's block clears the floor by 0.08 or more. If it can't, the key keeps its old leg.

**Check in motion before Studio.** `box_preview.py f0 f1 outdir side 2` renders the box rig every half frame. Render the
old and new builds and stack them with ffmpeg. A strip of the step frames shows a flat leg, a heel kick or a sinking
corner at once.

**Result (exchanges, frames 0-104).**
- Purple's contact-patch travel: 24.2 studs in v19, 16.0 in v20. Of that, 5.9 is the sweep and 2.5 the clash.
- Orange's: 7.0 to 6.6 (all knock-back, clash and steps).
- Foot-centre skates of 0.15+ studs that are not hit reactions or the sweep:
  - v19: the step-jab drag (1.72), the cross drags (0.51, 0.40), the hook drag (0.27, 0.23), the uppercut drag (0.51)
    and more;
  - v20: three, of 0.19, 0.19 and 0.32.

**Not done yet:**
- The finisher combo (frames 104-214) keeps its older floor contacts: orange's rear foot sinks 0.11-0.13 for long
  stretches, and purple's head 0.35 while he lies on the floor.
- One step-jab key is still out of reach at full extension (knee tuck +1.0 at frame 10).

Films: `lab:captures/demos/FIST-FIGHT/r8/fight_v20/` (`FF_v20_fight_60fps.mp4` gameplay speed, `_half` half speed,
`FF_v19_vs_v20_half.mp4` v19 above v20).

## 16. A longer, harder fight in a reference's rhythm (fist fight v21)

The client: "make the fight more intense and longer like that red vs yellow fight". The answer was a new exchange of
88 frames between the clash and the finisher combo, built on that clip's measured rhythm. It was not faster keys and
not more hits in the old exchanges. The fight grew from 214 to 301 frames (7.1 to 10.0 s at gameplay speed).

**What the reference does, measured frame by frame:**
- Approach : strike : hold of about 10 : 1 : 0.2. Long, readable moves into a hit; the hit is one or two frames; the
  hold after it is short.
- A big knock-back covers about 8 studs in a flash (2-3 frames), then slides while the body folds past 90 degrees,
  then rises. The reaction has two stages: the blow, then the slide and fold.
- A flurry from different sides: the attacker moves round the receiver between hits (front, back, over the head),
  while the camera stays locked on the receiver.
- A chase: the attacker sprints after the knocked-back body, and the camera pans with the pair.
- Cameras: a static wide for knock-backs, close on the receiver in a flurry, a hard cut on a hit.

**The exchange (frames 88-176):** a reset after the clash; a jab ducked under and a body blow; a double palm that
blows the receiver 8 studs; a sprint of five strides; a flurry of a left hook from the front, a right hook from
behind and a hammer from above; a back kick that throws the receiver into a backward flip, landing on hands and feet,
skidding and standing up. Seven hits (one a whiff) at four strengths.

**Travel with a world shift.** The new exchange ends 19.5 studs from where the old combo started.
- Do not rekey the combo. After a cut frame, add the same offset to every later key's root and to every world-aimed
  spec (world points, ball plants), and to every later cue row (dust, slam).
- The new stand-off feet are the old ones plus the same offset, so the combo starts exactly as before.
- A field of 2048 studs with a grid every 8 studs makes travel read; a set sized to the old fight would end at a wall.
- Ground damage stays: a crater rock from an early slam is in the background of the new wide shots. Look at every new
  camera angle for earlier debris in frame.

**Whole turns carry over.** The keys are interpolated number by number, so a flip from pitch 0 to -290 and back to 68
spins the body the long way round.
- Give every key after a full turn the turn (pitch - 360 here, as the yaw of a spin already did). Never unwind it with
  a hold key followed by a copy 0.05 frames later: that is a visible 360 in one frame.
- Passes that read the pitch (the knee pass's fade above 60 degrees) must wrap it to -180..180 first.

**Contacts come from the posed receiver.** Key the receiver first, then aim the strike at his posed limb on the hit
frame.
- A hook aimed at a point guessed from the receiver's torso went 1.08 studs through his guard arm.
- Aimed at his posed forearm's end plus a small outside offset, it lands on the outside of the forearm.
- In a flurry from behind and above, the near hand changes: the hammer from above-front lands with the lead hand. Keep
  the contact limb's mute window on the hand that actually hits.

**Sprints need a passing key.** Two keys per stride (the plant and the push-off) are not enough.
- Between them, the swing leg's angles interpolate to straight under the hips, and the foot cuts 0.1-0.15 into the
  floor (one scrape travelled 1.5 studs).
- Add a passing key per stride: the swing foot tucked high under the hips (about 0.9 off the floor, 0.3 behind), and
  the planted foot keyed again as the hips pass over it. Both the scrape and the plant sinks went away.

**Camera segments over the follow camera.**
- The follow camera (a five-sample midpoint average) stays the base.
- Each segment (a fixed wide, or a camera rotating with the receiver) blends in over 5 frames and out over 7, except
  at a cut, which is instant.
- A cut needs a hold key 0.04 frames before it, holding the pose from half a frame earlier; otherwise the camera's
  interpolation smears across the cut.

**Small checks that caught real faults:**
- A planted foot whose spot is the same in every key still slides if one key in the run has another spot. A missed
  text replacement left one key with old foot offsets: a 0.46 stud slide. `foot_scan.py` found it.
- Overlap scans over the whole fight after a shift: compare a changed range with the old build. The combo's palm
  drive-through (0.8-0.9) was the same in v20, so the shift added nothing.

**The finisher combo's floor (after section 15's "not done yet"):**
- A head check against the box model in the floor pass searches the head's pitch (3 to 60 degrees) and roll (0, 10,
  20) for the smallest sink. The receiver's head on the floor sank 0.35; now 0.10.
- A breakdown key before the slam (lifted 0.6, pitched 8 degrees) stops the slam from passing through the floor.
- The lifted foot of a swing-through keeps its keyed tuck in the knee pass, and the step pass skips the combo's air
  keys: the swing foot no longer drags along the floor.

**Result:**
- Contact overlaps on the hit frames 0.17-0.27 (the fist pressing in), floor sinks 0.16 or less.
- Foot slides of more than 0.2 studs outside hit reactions: the sprint's toe-offs (0.5-0.7) and three in the
  combo (0.56-0.85), kept from v20.

**Not done yet:**
- The combo's three skates above.
- One step-jab key is still out of reach at full extension (knee tuck +1.0 at frame 10).
- The double palm uses the finisher's strongest hit effect (flash frame and freeze). If the finisher should stand
  alone, give the palm power 2.

Films: `lab:captures/demos/FIST-FIGHT/r8/fight_v21/` (`FF_v21_fight_60fps.mp4` gameplay speed, `_half` half speed).

## 17. Force, shuffles and pace, measured and fixed in passes (fist fight v22)

The client on v21: "not intense at all, they move really weird, again taking those small steps, their legs stay the
same, almost no body movement, they punch with almost no force, pacing is slow". Each complaint had a number behind it.

**No force: the fist slowed into the target.** `force_probe.py` prints, per hit, the fist's speed at contact against
its peak in the 3 f before it, the chest's turn and the hips' travel over the last 2 f, and how far the receiver moves.
`_fistspeed.py` prints the fist's speed every quarter frame up to contact.
- On v21 most fists arrived at 27-57 % of their peak. Two causes:
  - a smooth (auto-tangent) contact key is an extreme, so its tangent is flat: every punch eased to a stop on the target;
  - the keys in the last 1-1.5 f held the fist at 90-95 % of its reach, so it peaked early and crept the last stretch.
- Fixes:
  - the contact key arrives at speed: in-tangent 1.5 x the incoming slope, out-tangent flat (the target stops the fist),
    on every group, so planted feet stay matched to the hips;
  - retime the striker's approach by the fist's distance to its contact point, after the build: from the last moment
    the fist is farthest from the contact (at most 5 f back), progress = u ^ 2.2, so the fist is fastest AT contact.
    Every key and its values are kept; only their times move, all groups together. The near-contact keys often carry a
    step that lands with the hit, so they cannot simply be deleted.
- Result: the fist arrives at 78-99 % of its peak on 12 of 15 hits, at 2-9 studs per frame.

**Almost no body movement in the strike.** The chest turned 10-20 deg into half the strikes (the reference: about 90 deg
in one frame).
- The striker's keys 2-6 f before contact turn away (to 50 deg of turn in all, at most 32 more) and load back (0.38 studs
  along the line to the receiver, 0.07 lower). It fades out over the last 1.5 f, so the turn and lunge happen in the
  final frames. The head keeps its look by turning against the chest.
- The first key after contact turns on 10 deg more (the body goes through).
- Leave out strikes thrown on the move round the receiver (a flurry, a hammer from a leap): there the dash is the wind-up,
  and an extra twist sent the hooks through his guard (0.65) and body (0.45).
- A double palm gets the load but no twist.

**The receiver hardly moved** (0.1-0.6 studs in the 2 f after most hits). His keys in the 3.5 f after the contact are
pushed along the strike (0.4 for a light hit, 0.7 for a heavy one, half for a blocked one; full for 2 f, then easing as
he recovers over planted feet). His chest is thrown back 9-15 deg and his head 10-16 deg. Now 0.6-2.7 studs.

**Shuffles.** A step under 0.9 studs that is not a hop, a kick or a long flight either goes (the hips moved under 0.5
over it: the foot stays planted) or becomes a real 1.35-stud step along the hips' travel. Where the step pass does not
re-lay the air keys, only removal is allowed. v22: 3 removed, 10 made real. Foot rolls under hit reactions still show
up as short "lift-offs" in `motion_profile.py`; they are not steps.

**Slow pacing.** `pace_probe.py` scores activity per frame (hip speed + chest turn + limb turn) and lists the stretches
where both fighters are nearly still. v21: 68 slack frames of 300. Among them, purple stood dead still for 22 frames at
the combo's opening.
- An act lists slack windows with a factor, `PACE = [(f0, f1, factor)]`.
- After the build, one time map moves everything: both fighters' track keys, the key rows (footstep cues), hits, camera
  keys, shakes, hand-placed cues, visibility keys and the length.
- v22: 301 to 261 frames. Slack 24 frames, of which 21 are the finisher's end hold.

**Order of the passes:**
1. Before the build: shuffles, then force (contact style, wind-up, drive, receiver), then the knee, step and floor passes.
2. After the build: the strike retime, then pace.

Films: `lab:captures/demos/FIST-FIGHT/r8/fight_v22/` (`FF_v22_fight_60fps.mp4`, `_half`, and
`FF_v21_vs_v22_half_opening.mp4` side by side).

**Not done yet:** the body blow, the hammer and the second flurry hook still arrive at 21-45 % of peak. Their fist
paths swing past the contact point first. The idle guard stances still breathe only through the drift layer.

## 18. Body life between the blows (fist fight v23)

After v22 the next note was about stances and body life: between exchanges the fighters stood still on their prints,
and only the slow drift layer moved them (head and hands a few degrees). Drift reads as "alive" in a still, not in a
fight. The references never stand: they bounce, roll their weight from foot to foot and pump the guard.

**The pass** (`_life_pass` in the act; LIFE dict), before the knee pass:
- Find runs of keys where both feet are planted (two prints) and the torso is roughly upright (pitch within 35 deg,
  WRAPPED: a fighter who flipped carries pitch -360, and the unwrapped test skipped all of purple's combo holds).
- Skip the 7 f before the fighter's own strike and the 2 f before to 4 f after he is hit, so the life never blurs a
  wind-up or a reaction.
- Every key in a run takes a rhythm, faded in and out over 2.5 f at the run's ends, and a key is added at each bounce
  extreme with no key within 1 f. The rhythm:
  - DOWN beat: hips drop 0.26, chest leans in 8 deg, head nods 7, lead hand pumps forward 16, rear hand tucks;
  - side to side at half the beat: roll 6 deg, shoulder twist 11 (the head turns back against it to keep its look);
  - the hips travel 0.42 studs along the line between the two prints, so the weight sits over one foot and then the
    other. This is what changes the LEG SHAPES (one leg near vertical, the other splayed), not just the height.
- Give each fighter his own period (11 f and 12.4 f) and phase, so they never bob in step.
- The prints stay; the knee pass re-solves the legs on every moved or added key, so the knees flex under the bounce.
  Foot scan: no new slides (the same list with and without the pass).

**How much.** The first amplitudes (drop 0.14, lean 5, twist 6) changed the root by a few hundredths and a few degrees.
Side by side they could not be told apart from no pass at all. A life layer has to be large enough to see at gameplay
distance: about a quarter stud of drop and ten degrees of turn.

**Measure it.** Compare the root channels (`vec_at(tracks[w], t)`) with and without the pass (NO_LIFE=1) over a hold,
and film the same seconds side by side.

## 19. A new scene at a reference's intensity (fist fight 2)

After v23 the client asked for a brand-new fight as intense as the reference duel (ref 7), with the old scene left
untouched. What made it work:

**A separate scene, shared tools.**
- Pull every helper the old acts define (key makers, contact solvers, step keys, the passes) into a library file with
  an AST pass over the old act files. The new acts start from tested code and the old scene's files never change.
- The new runtime is a copy with its own key, set position and instance names, installed as its own module. The
  builder reads the act prefix and the runtime path from the environment.

**Ref 7's beat structure** (seven beats in about 8 s):
1. a held clinch that BLASTS one fighter 12 studs (arch, fold, rise);
2. a rush with afterimages, a duck under the jab, a liver hook, an uppercut LAUNCH;
3. air: the attacker leaps after him, a double hammer at the apex, the slam, a bounce, a backward roll;
4. the counter: a leaping knee into a crossed guard (skid back), a slipped straight, a hook that lands, a push kick;
5. void: the attacker TELEPORTS round the receiver and strikes from three sides; the third strike is caught and
   answered with a headbutt;
6. the clash: both charge, the rear fists meet, both are blown apart;
7. the finish: a charge, a duck under the big hook, a rising palm, a 25-stud knock-back, slam, bounce, tumble.

Every beat ends with a change of distance, and the distances are large (3, 7, 12 and 25 studs).

**Teleports, not dashes.**
- In the first take the flurry attacker dashed round the receiver with afterimages. From every camera the copies
  piled into one smear of colour over the receiver.
- Visibility keys read at once: vanish over 1 f, gone 2.6 f, appear 0.8 f before the plant, each with its void
  burst. Every strike comes from a new side.

**The shot list is part of the animation** (the cameras of section 9, applied):
- **The opening clinch:** close, with a slow pull-out. The power-3 freeze must fall INSIDE the close shot. Cut to the
  wide half a frame after the freeze, not on the hit frame. Cut on the hit frame, the freeze showed two small fighters
  in the wide.
- **Each knock-back:** a static wide, set before the hit, so the gap opens inside the frame.
- **A rush:** a side-on pan. Filmed from behind, the runner's afterimages stacked into a blob; from the side they
  become a streak.
- **Flurries:** close shots locked on the receiver, from the side that sees the strikes side-on.
  - A camera in front of the receiver sees the strikes from his left and right side-on.
  - Cut to a side camera when the attacker comes in from the front.
- **The air beat:** a long lens (fov 28, 30 studs out). A low angle on the slam.
- **Screen direction:** keep one side of the line for the whole fight. A close shot from the other side swapped who
  was left and who was right.
- **The end:** over the winner's shoulder, at 8 studs and off to the side so he does not cover the loser, with a slow
  zoom (fov 38 to 32) on the fighter down in the distance.
  - At 4.5 studs directly behind him, his back filled the frame.
  - Before filming, check the angles: body width over distance against half the field of view.

**Effects that hide the fight.**
- The blast smoke left on the palm line lived 1.2-1.8 s and covered the receiver through the next rush. At
  0.75-1.05 s it keeps its shape and clears in time.
- A long anticipation is free with the pace map: the opening clinch plays twice as long. The map must move the
  afterimage windows and the specials too.

**Probe each beat as it is keyed** (build, side sheet), and film once all the beats exist. The first film found the
camera problems; the keys were sound.

## 20. More action, harder hits, one continuous camera (fist fight 2, v2)

The client on the first take of the new scene: more intense, more action like the reference, polish the legs and the
contacts, and "I can see visible animation cuts".

**Read "visible cuts" as the camera cuts.** Ref 7 cuts on impacts, but in a box-rig fight every hard cut read as a
glitch in the animation. Every change of angle is now a camera MOVE from one framing to the next (smootherstep over
3-8 f; keys every 0.5 f inside the move, every 1.5 f outside it), so the fight plays as one take.
- A move that a freeze interrupts finishes in under one frame after it and reads as a cut again: start it after the
  freeze (a 4 f whip-zoom out as the receiver flies).
- A big change (30 studs back at fov 28 to 9 studs low at fov 56) needs about 6 f; in 3 f it read as a cut.
- Moves may run through impact frames; that adds to the hit.

**A trading beat for "more action".** The reference's middle never rests. 30 f were inserted between the clash and the
finish: the receiver vanishes out of his skid, lands inside the portal fade right in front of the other, and they
trade six blows in about a second, each answered (straight parried, cross into crossed forearms, hook ducked, a
JUMPING uppercut lands, a body hook catches him as he lands, a left hook spins the receiver 4.4 studs back to where
the trade began). To insert a beat, note the lengths of every list (keys, hits, ghosts, specials, visibility, dust,
slams) before the later beat, shift everything added after that mark by the gap, and move that beat's shakes and shot
times by hand.

**Lanes (R6 geometry).** R6 shoulders sit 1.5 studs off the centre line, so a straight blow puts the striker's root
1.0-1.3 studs to one side of its target: right hand one side, left hand the other. A trade aimed at the centres walked
the fighters 2-3 studs sideways in 1.5 f. Aim each blow at the side of the target that keeps both in their lanes (a
right hand to the near ribs, a left hook to the near cheek); search the strike root over body turn and line angle and
take a root within about 0.5 stud of the lane.

**Impact frames without a freeze.** On the power-2 hit that ENDS an exchange (no other contact in the next 6.5 f, so a
flurry never strobes): a two-step burst of 0.7 f each, two kinds that swap order from hit to hit.
- B/W silhouettes: world grey, receiver white, striker black.
- A dark negative: grade saturation -1, contrast 1, brightness -0.45, tinted the striker's colour; both fighters white.
- With them: a 10 % lens punch and the radial speed lines. Six bursts in a 9 s fight plus the two power-3 freezes;
  shakes 1.3 times stronger.
- Checking: a 6 fps sheet misses them. A per-frame signal scan (mean saturation under 12, or mean luma under 90) finds
  the grey and the dark steps; a tinted dark step stays saturated, so look at a 30 fps strip as well.

**Legs.**
- A block is not a hit reaction. The reach pass's no-step window after a contact depends on power (block 3 f, power 2
  10 f, power 3 14 f); a 14 f window after a parry froze every step of the trade and its prints slid 1.7-4.6 studs.
- A straight R6 leg 55 deg behind low hips (torso pitched 40 deg) goes 0.2-0.45 through the floor. Swing legs in a run
  are hovers between that leg's last print and its next plant (about 0.45 of the way at the push-off, 0.85 in the
  flight).
- A torso-relative leg angle must be given the key's real pitch: written for a 45 deg pitch on a key pitched 18 deg,
  the "lifted" leg hung 15 deg forward and dragged 4 studs along the floor.
- A teleport landing: land one frame before the fade-in ends, so the feet are planted when he becomes visible.
- Overlaps nobody sees do not matter (the client: "collisions don't really matter that much, if it's not really
  visible"). Fix the ones the film camera shows, a head inside a head in a close shot; check them on film-camera
  sheets, not on side sheets.

**The end shot.** A 5-stud figure 8.7 studs from a 38 deg lens fills most of the frame. An over-the-shoulder end shot
needs about 11 studs, aimed from his own lane, so the fighter down in the distance stays in the open.

## 21. An air fight and a finisher into the floor (fist fight 3)

A 19 s scene: a ground exchange, a launch, a fight in the sky, and one fighter driving the other down into a crater.

**Getting them into the air.** A power-3 uppercut launches the receiver about 17 studs up with a back flip (pitch
-332 over 20 f). The striker answers with a super jump: a crouch, a floor-crack special and a slam at take-off. The
striker arrives just after the receiver stops rising. Pace the apex slow (x2.5) so the meeting in the sky reads. Film
the launch side-on from about 12.5 studs, aimed 1 stud above the midpoint, so the rising receiver stays in frame.

**Air steps are what make an air fight believable.** Every stop, turn or dash in the air pushes off a flat ring of
light under the foot (a special at the foot with the push direction as its normal). Without them, fighters who float
and turn look like a bug. Each step has:
- a ring flat in the step's plane, plus a camera-facing echo so it still reads edge-on;
- a hot core blink, 9 puffs thrown out in the plane, 5 sparks and a short point light;
- the fighter's colour.
On a step, one leg pushes (extended down and back) and the other tucks. Airborne legs never hang together.

**The air beats** (each one a different kind of action, so the sky never repeats):
- an air trade (blocked jab, cross lands, blocked kick, heel kick lands);
- a clash that blows them apart, then air steps to stop;
- a teleport flurry (behind, below, above: an uppercut, an axe kick caught, the swing and the throw);
- an orbit rush (blows on a circle of radius 1.75), seen from above with the floor far below for height;
- a climb (alternating air steps upward), tracked from just below so the horizon drops away;
- the top: both charge, a fire punch whiffs into empty sky, and the winner appears above.

**The finisher into the floor.**
- The hammer from above; the loser tumbles onto their back.
- The catch: the winner's knee on the chest, hands on the shoulders.
- The dive together: height eases as u^1.75, so they accelerate. Streaks rush UP past the pair (they fall through
  them), with afterimages on both.
- The impact: a power-3 freeze on the contact pose, then the crater.

**The crater: scars built under the floor and raised at their cue.**
- Three dark discs, darkest at the centre. Two discs read as a raised grey platform.
- 13 cracks with forks.
- A rim of 18 broken slabs tilted outward that rise out of the floor with an overshoot over 3 f.
- Around them: a ground shock disc, 30 dust puffs as a dome, rocks raining back (acceleration -48), streaks, smoke, a
  point light, and dust that keeps drifting for 2 s.

The super jump's crack also stays for the rest of the scene: when the dive camera looks down, the old damage is still
there.

**Cameras and the sky.**
- Air shots go wide (lens 42-46, 12-17 studs). A fighter swung around the other at radius 4 passes through a close
  lens: give the swing and throw their own wider shot.
- Hide the sun disc (`Sky.SunAngularSize = 0`) when shots look up. A white disc in frame fights the hits.

**Smoke in a close exchange.** Automatic foot-landing slams (cues from fast-falling feet) smoked out the whole
exchange. Give the act a quiet window for them, written in paced frames, because that cue pass runs after the pace.

**Filming past 30 s.** Studio's video capture stops at 30 s, so at speed 0.5 a 20 s scene needs two takes:
1. Pick a splice frame F where nothing short-lived is on screen.
2. Film part 1 from 0 to F + 7, and part 2 from F - 48. The lead makes the particles alive at F exist in both takes.
3. Find the offset by the mean absolute difference of frames around F; it should be smallest at 0 (about 0.7 of 255).
4. Join the takes. The frame count given to the film script must include the freezes (13.5 frames each at 30 fps).
