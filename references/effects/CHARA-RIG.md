# CHARA-RIG (ModelChara/Rig)

Coverage: Structure inspected (data container; its animation is seen only through the CHARA-COMBO harness sheets).

## Read
An R6 rig (all parts unanchored, HumanoidRootPart at identity rotation) holding a red sword MeshPart `SwordHandleChara/default` (2.934 x 0.639 x 0.101 studs) on a Motor6D `default` from the Right Arm. `AnimSaves/Chara Slashes` is a KeyframeSequence of 80 keyframes over 0-1.35 s, Loop true, Priority Action, every pose Linear (a baked curve), no markers, no events. Nothing in the place plays it.

## Timing
Authored (forward kinematics, `lab:analysis/chara_sword_path.json`, tip speed per 1/60 s):
- Swing 1: hold 0-0.083 s; lift over the left shoulder 0.083-0.15 (28-37 studs/s); slow carry 0.15-0.383 (10-36); drop 0.40-0.433 (60-94); one slow frame at 0.45 (35, the tip turns from moving left to moving right); contact 0.45-0.483 (178, 219); brake 0.483-0.533 (113, 45, 14); hold 0.533-0.70 with a dead stop at 0.65-0.683.
- Swing 2: lift over the right shoulder 0.70-0.85; wind behind 0.90-1.0 (44-152); contact 1.017-1.067 (151, 201, 178); brake 1.067-1.10 (77, 5); hold 1.10-1.35 (< 4).
- Torso yaw: -36 to +87 degrees across swing 1 (0.40-0.65 s), +88 to -132 degrees across swing 2 (0.83-1.08 s).
Observed (s06 body-only, 0.25x): cock, fast cross, hold, cock over the other shoulder, cross, held end pose; no popping.

## Techniques worth keeping
- Long anticipation (about 0.35 s) against 2-3 frames of contact and a 2-frame brake: the speed contrast is what sells the hit.
- A real hold after each swing (0.17 s and 0.25 s) gives the VFX residue room to read.
- Body yaw of 120-220 degrees per swing makes the swing whole-body.

## Weak points
No markers: the effect timing has to be reconstructed. Loop=true on a clip that ends in a held pose.
