# LOVE-RIG (Workspace/Love)

Coverage: Structure inspected (data container; no sheet of its own).

## Read
A plain R6 dummy (about 5 studs tall, HumanoidRootPart at y 4) that stands in the centre of every LOVE-SKILL sheet. It gives the effect its scale: the charge ring sits round its feet and the heart floats about 7 studs above the LoveSkill pivot.

## What it holds
- R6 parts: Head (SpecialMesh head + face Decal), Torso, two arms, two legs, HumanoidRootPart (anchored, transparent, no collision), six Motor6D, Humanoid (R6), HumanoidDescription with six BodyPartDescription.
- LoveSkill (the effect, see LOVE-SKILL): unanchored, not welded to the rig.
- No emitters, beams, trails, lights, sounds, scripts, Animator or animations outside LoveSkill. The `references/layers/LOVE-RIG.md` table repeats the 292 LoveSkill emitters because it scans the whole model, plus one SpecialMesh.

## Playable content
Nothing that LOVE-SKILL does not already cover. No animation exists to time the cues against (unlike ModelChara), so the 1.7 s hit cue cannot be tied to a body action; any pose or wind-up would have to be authored new.
