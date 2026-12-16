# Lightning

**Start from (1.2.0):** `../craft/recipes/ultimate.md` (`bolt()`, side bolts, after-strikes). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "electric aura / crackle on the body", "stun or shock on hit", "lightning inside a storm or charge", "red / black lightning (haki style)", "chain lightning", "thunder strike from the sky", "electric shield".

Not this file: a continuous energy beam between two points (`beams.md`), the swirling storm body that holds the lightning (`vortexes.md`, `dark-energy.md`), the charge ring around it (`charge-ups.md`).

## What the player must read
- **Gameplay need:** "electrified": a target is stunned, a charge is dangerous, an area is live. Lightning is a status read more than a shape read.
- **Camera distance:** body crackle at 9-25 studs (JOYBOY close 9, wide), storms at 36 studs (VOIDSTORM r13), a charge at 30-60 studs (LOVE r05/r06).
- **The one thing:** a jagged line that changes shape every frame. The flicker rate is the identity; a smooth or slow line reads as a wisp (see LQ-THUND).

## Reference evidence
| Key | What it shows for lightning | Evidence |
|---|---|---|
| JOYBOY | body crackle: dark-core lightning flipbooks, life 0.05 s, rate 20, size 3-5, LE 0, Br 10, #ff5558, VelocityPerpendicular, random spread and rotation; first bolt +0.045 s; reads as black line with red halo on sky and floor | `evidence/ref/JOYBOY/b03_close_slow.jpg`, `b03_close_slow_peak.jpg`, `b03_wide.jpg` |
| LOVE-SKILL | charge lightning (VFX2 Lightning1/2): rate 200 for a 1.3 s window from 0.1 s, LE 1, Br 50, life 0.05-0.4, size spike 14.3 at 0.097 of life then 1.4, visible only between 0.196 and 0.23 of life; plus ring "lightning spark sprite sheet" with brown-black first key | `evidence/ref/LOVE-SKILL/s03_VFX2_only_wide.jpg`, `r05_close.jpg`, `s03_charge_ring_centre_VFX2_wide.jpg` |
| VOIDSTORM | persistent storm lightning: 4x4 Loop flipbook 10 fps, random start, life 1.6, size 4.46, LE 0.5, Br 25, rate 2.4 per carrier, colour starting #000000; flickers at random points every 0.1-0.3 s; appears about 1.0 s after startup | `evidence/ref/VOIDSTORM/r13_wide_steady.jpg`, `r13_close_steady.jpg`, `r14_side_bg_dark_steady.jpg` |
| LQ-KURAMA | 4 lightning layers (16-32 fps, life 0.1-0.3, size 5-12, one LE -3, one #000000 copy launched at accel 1000 / drag 160), beam tendrils width 6.1 -> 0 with 100 segments; failure: muddy, glitchy stars | `evidence/ref/LQ-KURAMA/b30_close_steady.jpg` |
| KING-AURA | small lightning flash, life 0.1, transparency 1 -> 0 at 0.5 -> 1, rate 15, size 2.8, on every body part (gold) | `evidence/ref/KING-AURA/b14_close_steady.jpg` |
| LQ-SUSANOOARMS | thin lightning flipbook at rate 3, small, over black smoke for detail | `evidence/ref/LQ-SUSANOOARMS/b25_close_steady.jpg` |
| LQ-THUND | counter-example: named "thunder", but 2-7 s lifetimes, Brightness 1, LightInfluence 1: reads as white curly wisps, not lightning | `evidence/ref/LQ-THUND/b27_close_steady.jpg` |

No reference shows a bolt from the sky to the ground or chain lightning between targets. Full numbers: `../references/layers/JOYBOY.md`, `../references/layers/LOVE-SKILL.md` (VFX2 rows), `../references/layers/VOIDSTORM.md`, `../references/studies/voidstorm_vs_love.md`.

## What the trial showed (1.1.0)
A builder with package 1.0.0 and no other help had to draw three strikes from a storm to the ground and a nine-bolt
finisher in a flat, inked style (blind trial, 2026-12-05; account `lab:trial/work_original/05_revision_log.md` R0b,
the lead's reading `lab:trial/TRIAL_RESULT.md` A3). Four constructions were tried. None reached the references:

| Tried | What happened | Why |
|---|---|---|
| A place bolt strip (ref pack `113721094979137`) on a `FaceCamera` beam | read as photographic, branching lightning inside a flat graphic effect | the texture's style is not the effect's; one texture cannot be restyled by colour |
| Three untextured `FaceCamera` beams: outline, body, core | at close range the outline was drawn in front of the body; `ZOffset` moved the layers sideways against each other | beams give no control of their order (`references/beams-and-trails.md` section 4) |
| Opaque Neon rods | the shape was right, the colour was not: lemon bloom, sun-lit faces | a Neon part lands where Emissive 10 lands (`references/artistic-direction.md`, "Hue against strength") |
| Rod Parts in a Model under a `Highlight` (shipped by the trial) | a clean stepped bar with an outline. Beside ARZIE-PURPLE and the place's arcs it is "a flat sign of a bolt: no core, no glow falloff, no branching, no light on the target" (`evidence/trial/REF_phase_ARZIE_strike.jpg`, `evidence/trial/REF_lineup.jpg`, `evidence/trial/h1_player_d16.jpg`) | Parts are still Parts: rubric criterion 5 caps it at 6 (`references/mesh-vfx.md` section 9) |

What that tells a builder before the first bolt:

- **The place never draws lightning as one line from A to B.** Every reference above is many short-lived flipbook
  sprites at random points on a host: VOIDSTORM's 4x4 loop at 10 fps with random start (id `13390196434`, life 1.6 s,
  size 4.46, LightEmission 0.5, Brightness 25, 2.4 per second on each of 17 carriers) plus the "lightning spark
  sprite sheet" (`9732664178`) in the 12-emitter kit of every carrier, faster on `Debris90`
  (`../references/layers/VOIDSTORM.md`, rows `MainDebris3/Debris90`; `../references/studies/voidstorm_vs_love.md`);
  LOVE-SKILL's same kit on its ring and its VFX2 `Lightning1/2` window (`../references/layers/LOVE-SKILL.md`);
  JOYBOY's one sprite per frame. LQ-THUND is in the table as the counter-example. Read those rows before building.
- **A bolt has four parts the rod lacked:** a hot core, a falloff round it, branching or at least a changing shape,
  and a mark on what it hits (flash, light or tint on the target). Check each one on the close sheet.
- **A strike from the sky to a point is not in the references** (line above). Build it from what is: a host the
  bolt comes out of, sprites with a short visible window along the path, a hit from `projectile-impacts.md` or
  `ground-impacts.md` at the foot. The construction that the revision of the sixth demo built and filmed is the
  next section.
- **A flat, inked bolt** (hard edge, outline) has the outline in the texture: `ink_bolt_a`, `ink_bolt_b`,
  `ink_bolt_c`, `ink_bolt_tip` (pass 2c). Measured: one such strip on one beam holds its outline in every view; the
  section "Flat, inked bolt" below has the recipe and what a corner between two beams shows. `bolt_a` to `bolt_d`
  (pass 2b) carry a white core and a baked gold falloff, not an ink outline; they are the strips of "Drawn strike".
  Do not stand in for an inked strip with rods.

## Flat, inked bolt (pass 2c: measured in a test place, not yet used in a demo)
Source: `final_verify.rbxlx`, Play, 2026-12-05, fixture `lab:tools/skill11/Skill11Fixture2c.luau` (`F.ink`), 16
states filmed on the place backdrop and on dark, gold tint, a green wall behind. Boards
`evidence/tests/KIT11/ink_strip_stepped_path.jpg`, `evidence/tests/KIT11/ink_strip_stepped_path_dark.jpg`, beside pass 2a's
stacked beams `evidence/tests/KIT11/ink_strip_vs_stacked_beams.jpg`, tints `evidence/tests/KIT11/ink_strip_tints.jpg`.
It answers the question pass 2a left open (stacked `FaceCamera` beams lose their order on a path with corners).

**What was measured.**

| Construction | 60, 16, 6 studs straight on; 8 studs oblique; steep along the bolt | At the corners |
|---|---|---|
| One `ink_bolt_a` on one beam from top to foot (24.7 studs, Width 6.2); the corners are painted inside the strip | outline on both sides in all five views (measured where a sample point was in frame: 60 and 16 studs and the steep view; fill 0.60 to 0.64 of the stroke, outline 0.14 to 0.19 on each side, design 0.62 / 0.19); nothing changes from frame to frame | **clean**: every jog is closed and inked |
| `ink_bolt_a`, `_b`, `_c`, one strip per segment of a 3-segment path (segments 24 studs, corners of 36 and 38 degrees), open ends meeting on the joint | outline on both sides along every segment, fill 0.60 to 0.62, outline 0.16 to 0.19 | **a see-through notch on the outside of each joint**: about 0.45 studs open at the edge and 0.66 studs deep on a 1.38-stud stroke (through the outline and half the fill), and a 0.1-stud nick in the inner outline (read off the 6-stud frame, 197 pixels per stud). Seen at 16 and 6 studs and oblique; at 60 studs a nick of a pixel or two |
| `ink_seg`, one strip per segment of pass 2a's stepped path (segments 4.7 and 6.4 studs, stroke 1.4, corners of 83 degrees), fill caps sharing the joints | outline on both sides along every segment, fill 0.59 to 0.61, outline 0.17 to 0.19 | **closed, but not inked**: the outer corner is a round fill cap with no outline round it (the two outer outlines end square at the joint; the cap's arc, 83 degrees of a 0.43-stud radius, has none), and the upper beam's inner outline runs on as a dark tick of about 0.65 x 0.27 studs across the lower beam's fill. The free ends of the path are round and un-inked |

So: **one inked strip per beam holds its outline everywhere; there is nothing to sort, so nothing jumps in front**
(pass 2a's failure does not occur in any of the 15 views). **A corner between two beams always leaves a mark**,
because each beam is drawn whole over the other: the outline of the one cannot run round the fill of both. The mark
is small at 36 degrees and at range, plain at 83 degrees and close. Put the corners inside the strip.

**Recipe.**

- **One beam from the host to the foot** with `ink_bolt_a`, `ink_bolt_b` or `ink_bolt_c`: `FaceCamera = true`,
  `Segments = 1`, `TextureMode = Stretch`, `TextureLength = 1`, **`TextureSpeed = 0`**, **`LightEmission = 0`**,
  `LightInfluence = 0`, `Transparency = 0`, `Width = length / 4` (the strips are drawn for that shape; the stroke is
  then 0.227 of the Width: a 24-stud bolt has a 1.36-stud stroke with a 0.26-stud outline). `Kit.beam` sets
  `TextureSpeed = 0` unless told otherwise; a raw `Instance.new("Beam")` has `TextureSpeed = 1` and the strip
  scrolls (the first film of this test showed the strip's ends wandering along the beam).
- **Colour** by the Beam's `Color`: the fill takes it, the ink stays dark. `LightEmission = 1` removes the outline;
  0.3 keeps it but lighter; `Brightness` above 1 blooms the fill and keeps the outline
  (`references/texture-design.md`, "Inked set").
- **Three shapes inside 0.2 s**, as in "Drawn strike": three beams on the same two attachments, one strip each,
  shown one after the other (`Delay` / `Duration`). Build them with their texture; do not swap `Beam.Texture` on
  the show frame (the defect paragraph of "Drawn strike": a texture set on the frame it is shown was a slab for
  0.43 s in a place with 648 other textures on screen).
- **A longer or shorter bolt**: keep `Width = length / 4`. Another aspect thins or thickens the outline of the
  slanted runs against the jogs. For a long strike chain two or three beams **in a straight line** (the strips
  enter and leave vertical at the centre: no joint mark), each `length / 4` wide, and end with `ink_bolt_tip` if the
  foot is in the open.
- **A path that must bend between beams** (a bolt that follows targets): accept the notch (under 40 degrees, seen
  from 16 studs or more it is a nick) or hide the joint under the hit, a flare or the host. `ink_seg` is for short
  straight runs with fill-only joints, for example a zig-zag whose corners sit under sparks.
- **Readability:** the outline reads on bright and mid backdrops; on a dark one it cannot be seen, there the fill
  carries the bolt alone. Soft partners (halo, shade) may still sit behind it in any order.

Not measured: curved beams (`CurveSize`), an inked strip in a demo against the references, more than three
segments, widths other than `length / 4`.

## Drawn strike from a host to a point (tested, not at reference level; written from build 6 in pass 2b, brought to the final build 8 in pass 2c)
Source: the sixth demo, "Tempest Verdict" (function `bolt` and stage `STRIKE` in `examples/DemoUltimate.luau`, build 8;
build 6 as it was: `lab:captures/demos/DEMO-ULTIMATE/_tools_d6/r6_frozen.luau`). Page with every board:
`examples/DemoUltimate.md`. Numbers below are the module's unless marked; the six-beam table is unchanged since build 6.

**What it reached, plainly.** The trial's rod bolt was the odd one out in every phase. With this construction the
strike is not the odd one out at the hit (+0.03 s and +0.12 s) in a five-effect line-up on light and dark
(`evidence/demos/DEMO-ULTIMATE/d6b14_lineup_light.jpg`, `evidence/demos/DEMO-ULTIMATE/d6b15_lineup_dark.jpg`; before and after:
`evidence/demos/DEMO-ULTIMATE/d6b_before_after_hit.jpg`). Build 6 scored 70 in the lead's review with three pair flags
against LOVE-SKILL (builder's `pair_metrics`, hit window 0 to 0.25 s, ours / reference): white-hot 2.8 % / 13.8 %
(**no hot cores**), contrast 3.43 / 2.43 (**hard edges**), twinkle 6.5 % / 41.1 % (**no sparkle**)
(`evidence/demos/DEMO-ULTIMATE/d6b13_pm_pair_love_hit.jpg`). Two more rounds took the whole ultimate to **76 in the lead's
review (build 8; target 90 not reached)**: hot cores and hard edges are gone since build 7 (white-hot 8.3 % / 16.8 %,
contrast 2.82 / 2.30), **no sparkle in the hit window still counts as standing** on build 8 (twinkle 14.0 % against a
reference that measured 15.3 to 43.0 % in four passes; `evidence/demos/DEMO-ULTIMATE/d6d10_pm_pair_love_hit025_low.jpg`).
The tail is no longer thin (line-up of build 8: `evidence/demos/DEMO-ULTIMATE/d6d14_lineup_light.jpg`). Use the recipe
as a tested start and run the checks at the end of this section against it.

**Graded bolts (build 7).** Bolts of one colour and weight read as one picture repeated. `bolt()` takes `color` (tint
of the strokes; the strip's white core takes it), `cool` (tint of the last stroke: the bolt cools through gold to
amber, its fade then lasts 0.3 dur), `coolT`, `bright` (multiplier), `flash` (`false` or a colour), `haloW` (halo width
as a multiple of `w`, default 0.5) and `haloT`; build 8 adds `halo = false` (the Verdict moved its soft halos into a
distance-aware template, `categories/ultimates.md`). In the finisher the trunk is the hottest (white core, wide soft
aura), the side bolts near it pale and thick with a long hot time, the outer ones gold to amber, thin and quick
(before / after: `evidence/demos/DEMO-ULTIMATE/d6c01_duo_r6.jpg`, `evidence/demos/DEMO-ULTIMATE/d6c18_duo.jpg`).
Soft light round the hard strokes that a camera at 60 studs sees came from a cluster glow behind the bolts and the
cloud's belly lit from below, not from wider halos (contrast 3.51 -> 2.82, `evidence/demos/DEMO-ULTIMATE/d6c04_halo.jpg`).
A strike also lights the cloud above it (build 8: twice, a pale heart and an amber skirt, drawn just in front of the
cloud's deck with dark puffs in front of them; a light placed behind the deck did not show:
`evidence/demos/DEMO-ULTIMATE/d6d13_f6_belly.jpg`).

**Why strips with the core painted in.** Stacked `FaceCamera` beams keep their order only on one straight run; on a
path with corners the order fails at close range (pass 2a, `references/beams-and-trails.md` section 4,
`evidence/tests/KIT11/beam_order_stepped_path.jpg`). So the bolt's core, falloff and dark edge live in one texture
and one beam draws them; the other beams of the bolt are soft partners that may land in any order.

**The bolt: six beams between two attachments** (top on the host, foot on the ground; all `FaceCamera`,
`Segments = 1`, `TextureMode = Stretch`, `TextureLength = 1`; `w` = drawn width in studs, `dur` = 0.2 s by default):

| Beam | Texture | Width | Window | Look |
|---|---|---|---|---|
| Shade (dark partner) | soft fog strip (ref pack `12251461261`) | 1.5 w | 0 to dur + 0.08, WidthIn 0.02, WidthOut 0.14 | #1a2333, Transparency 0.55 -> 0.35, LE 0, ZOffset -1.2 |
| Halo | soft band (ref pack `16892512753`) | 0.5 w | 0 to 0.8 dur | hot hue, Transparency 0.82 -> 0.72 -> 0.6, LE 1, Brightness 1.4, ZOffset -0.4 |
| Stroke 1 | one of `bolt_a` to `bolt_d` | w | 0 to 0.25 dur, WidthIn 0.008, WidthOut 0.012 | white, Transparency 0, LE 0.3, Brightness 1.25, ZOffset 0.3 |
| Stroke 2 | a different strip | w | 0.25 dur to 0.55 dur, same in / out | Brightness 1.15 |
| Stroke 3 | a third strip | 0.9 w | 0.55 dur to dur, WidthOut 0.06 | Transparency 0.25, Brightness 1.15 |
| Flash | stroke 1's strip | w | 0 to 0.04, WidthIn 0.005, WidthOut 0.02 | core colour, Transparency 0.15, LE 1, Brightness 1.3, ZOffset 0.5 |

- **Three shapes inside 0.2 s** is what makes it a bolt and not a bar: each stroke window shows another drawn
  shape (25 %, 30 %, 45 % of `dur`). Give each bolt its own order of strips (`order = { 1, 3, 2 }`), or two bolts
  side by side flicker in step.
- **Hot first frame:** the flash beam and the first stroke start together; the foot's flare is one particle of
  life 0.1 s on the same cue.
- **Strip colour stays white.** The strips carry their own gold falloff; a tint multiplies it away. Colour the
  halo and the foot instead.
- **Strip width.** The strips are 256 x 1024 with the stroke wandering across the width; `Width` is the strip, not
  the stroke. The builder used 8.5 studs for a 30-stud strike and 16 for the finisher's trunk; the drawn core is
  the fraction in `references/texture-design.md` (the `bolt_*` rows).
- **Branches:** one short beam each from a point on the trunk to a point beside it, a forked strip (ref pack
  `113721094979137`), `Width0 = w` to `Width1 = 0.4 w` (w 2.6 to 3.2 on the 8.5 trunk), visible 0.09 s, delays
  0.01 and 0.04 s after the trunk, pale -> gold, LE 1, Brightness 3.
- **The foot** (all on the trunk's cue): flare, one particle, Size 7.5 -> 1 in 0.1 s, LE 1, Brightness 3.6, ZOffset 1.5;
  a glow of life 0.24 s; a Neon disc (`disc_planar`, Alpha 0.4, 0.14 s); a floor figure (`lichtenberg_a` on a
  `disc_planar`, Emissive 4, Scale 0.6 -> 1, 0.38 s) that leaves a dark copy for 1.7 s; 9 spikes (life 0.09 to
  0.17 s, speed 38 to 58, drag 12), 16 dots (life 0.4 to 0.8 s) with 8 dark ones; 4 dark smoke puffs; a
  `PointLight` Range 18, peak 3, In 0.015, Hold 0.04, Out 0.22.
- **Leader before the strike** (0.70 s in the demo): a mark on the floor that grows (figure Scale 0.45 -> 1, an
  edge ring, a clock ring closing over the fuse), dots crawling inward, and one thin spindle falling from the host
  to the mark over the whole fuse with a glow and a dark partner. The strike then lands where the player was
  already looking.

**Defect to expect: a strip drawn as a solid slab.** A `Beam` whose texture is not loaded yet is drawn as a filled
quad in its `Color` until the texture arrives; a sprite in the same state is not drawn at all. Measured in
`final_verify` (6 beams enabled one frame apart, dark backdrop, 30 fps film): first use of a strip in a Studio
process, no preload: all six beams solid from the first frame to +0.18 s, textured from +0.22 s, all at the same
moment (`evidence/tests/KIT11/beam_strip_first_use_cold.jpg`, trial 1); after `Kit.preload` (returned in 0.25 s)
or any earlier draw: textured on the first frame, also after 4, 7 and 49 s without the strip on screen
(`evidence/tests/KIT11/beam_strip_after_49s_idle.jpg`). The texture stays loaded into the next Play session of the
same Studio process (`evidence/tests/KIT11/beam_strip_first_use_second_session.jpg`), so a second take hides the
defect. Do this: `Kit.preload` every template that carries a strip before the first cue, and hold the cue until it
returns. The builder also saw slabs of 0.04 to 0.06 s in the reference place although the strips had been
preloaded (`evidence/demos/DEMO-ULTIMATE/d6b03_dbg.jpg`) and removed them by keeping every strip on screen on a hairline
`Loop` beam from the first stage on (eight beams, 1 stud long, Width 0.3, Transparency 0.97, LE 0; function `warm`;
after: `evidence/demos/DEMO-ULTIMATE/d6b07_dbg.jpg`, `evidence/demos/DEMO-ULTIMATE/d6b08_dbg.jpg`). That second case did not reproduce in a
place with few textures. **Pass 2c reproduced it with a flood** (`final_verify`, six beams as above, other textures
as Decals on screen between the strip's load and its draw; `evidence/tests/KIT11/README.md`, "A beam strip under a
flood of other textures"):

- 200 other textures on screen: no slab in any of six trials (`evidence/tests/KIT11/beam_strip_flood_200.jpg`).
- 648 other textures on screen: a strip that had been preloaded on an instance which was then destroyed, and strips
  drawn earlier in the same Studio process, came up as **slabs for the whole 0.37 s** they were shown when their
  `Texture` was set on the show frame, and again for 0.24 s when shown a second time about 2 s later, also after the
  flood had been removed (`evidence/tests/KIT11/beam_strip_flood_648.jpg`). So a texture that no instance holds is
  dropped under load, and a preload long before the cue does not protect it.
- What kept the strip textured on its first frame under the same flood, in a new Play session
  (`evidence/tests/KIT11/beam_strip_flood_648_cure.jpg`): a Beam in the Workspace that has had the `Texture` since it
  was built, **enabled or not, drawn before or never**; such a Beam plus a hairline beam (no better than without);
  and `Kit.preload` **right before the show, waited for** (it took 2.5 s under the flood, against 0.02 s in an idle
  place). The control with the `Texture` set on the show frame and no preload was a slab for 0.43 s.

Do this: build every strip beam with its texture before the busy moment and keep it (a kit template spawned from the
has its textures from the build; a texture swapped in at run time has not), `Kit.preload` before the first cue and hold the cue until it
returns, and in a heavy place call `Kit.preload` on the template again just before a long-awaited strike if a hold
of that length is acceptable. The hairline `Loop` beam is not needed once the beam itself carries the texture. Not
measured: a template that sits only in `ReplicatedStorage` during the flood, and what number of textures between
200 and 648 starts it (it will depend on their sizes and the device's memory). A white or gold slab in a debug
frame is this defect, not a width or colour mistake.

**Checks for a drawn strike** (each on a named sheet):

| Check | Pass |
|---|---|
| Dark backdrop before any score | the bolt filmed on black shows a drawn shape, not a slab, in every frame of the first 0.1 s (`../testing/visual-review.md` section 3) |
| Three shapes | a 30 fps strip of the strike shows at least two different bolt shapes |
| Hot core | in the pair against the reference at the hit, white-hot share within half of the reference's (build 6: 2.8 % against 13.8 %, fail; build 7: 8.3 % against 16.8 %, pass) |
| Soft round hard | no `HARD EDGES` flag; a hard drawn stroke needs a soft light round it that the camera at 60 studs still sees (build 6 fail, build 7 pass: 2.82 against 2.30) |
| Sparkle | twinkle within half of the reference's over several passes (build 6: 6.5 % against 41.1 %, fail; build 8: 14.0 % against 15.3 to 43.0 %, counted as fail); sizes that register: `../testing/visual-review.md` section 1b, "What the twinkle number sees". Inside a held white heart the number cannot see glints: the hit's first 0.25 s has to be many brief shapes (`categories/ultimates.md`, "The finisher") |
| After the hit | at +0.35 s and +0.9 s the strike still owns a mark, smoke or embers; not the thinnest picture of the line-up (build 6 fail; build 7 and 8 pass) |
| Hit and miss | on the hit frame a struck character is told from a missed one (build 7 fail: the heart swallowed it; build 8 pass with a `Highlight` per target, `categories/ultimates.md`) |

## Construction principles
1. **Flicker comes from lifetime or flipbook, never from script.** Either one sprite per frame (life 0.05 s at rate 20, random rotation, JOYBOY) or a longer life whose flipbook plays Random / Loop at 10-32 fps with random start (VOIDSTORM 10 fps over 1.6 s; KURAMA 16-32 fps over 0.1-0.3 s).
2. **The visible window is shorter than the life.** LOVE's bolts spike to 14.3 studs at 0.097 of life, collapse to 1.4 by 0.2, and are only opaque between 0.196 and 0.23: a strike flash then a small remnant. Use transparency keys to cut a bright sprite down to 1-3 frames.
3. **Dark core or dark partner.** JOYBOY's texture has a dark core tinted #ff5558 at LE 0, so the darkest and most saturated values sit together and hold on sky and floor. VOIDSTORM starts every colour key at #000000; KURAMA adds LE -3 and a #000000 copy. Our `lightning_4x4` has a bright core: pair it with a #000000 twin (same texture, LE 0, Br 1, slightly larger, ZOffset just behind) (proposal).
4. **Randomise placement, rotation and frame.** Rotation -360..360, very wide spread (JOYBOY), `FlipRandomStart`, VelocityPerpendicular on the body part so bolts lie on its surface.
5. **Sparse in time.** VOIDSTORM: 2.4 per s per carrier (about 41/s on 17 carriers) is enough for a 35-40 stud storm. Dense rates (LOVE 200/s) only inside a short charge window with a tiny visible window per particle.
6. **Brightness 10-50, LightEmission 0-1.** LE 0 with Br 10 keeps the hue (JOYBOY); LE 1 with Br 50 goes white and needs the short window (LOVE).
7. **Size from the host.** Body bolts 3-5 studs on a 5-stud character (JOYBOY); storm bolts 4.46 studs in a 35-stud ring; strike spike 14.3 studs (LOVE).
8. **Hue:** saturated primaries keep colour under Brightness (trails_cross_study rule 2: #ff0000 survives, #ff1100 washes). Electric blue / white bolts need the dark twin or a dark host (storm cloud, smoke) to read on the sky.

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL, VOIDSTORM |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | LOVE-SKILL, VOIDSTORM |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | LOVE-SKILL, VOIDSTORM |
| 87970239798298 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c3) | PE | none | 1.11 | 124.2 | 6.1 | VPar | LOVE-SKILL, VOIDSTORM |
| 89816655384560 | smoke flipbook: 4x4 faint wisps (wall 01 r3 c4) | PE | 4x4 OneShot | -0.70 NEG(34) | 6.3 | 3.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 9732664178 | other: 4x4 thin curly wisps (wall 01 r3 c5) | PE | 4x4 OneShot | 0.32 | 20.7 | 3.2 | VPar | LOVE-SKILL, VOIDSTORM |
| 98046010009179 | soft glow: round soft glow (wall 09 r3 c2) | PE | none | 1 | 2.8 | 47.6 | FC | LOVE-SKILL, VOIDSTORM |
| 13013256540 | smoke flipbook: 4x4 white wispy puffs (wall 01 r4 c3) | PE | 4x4 OneShot | 0 NEG(12) | 5 | 2.8 | FC VPar | KING-AURA |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Crackle | emitter, VelocityPerpendicular, not locked | each body-part attachment or a Box carrier around the host | `lightning_4x4` FlipMode Random | life 0.05, rate 20, size 3-5, LE 0, Br 10, rot +-360 (JOYBOY) | 1 |
| Dark twin | same emitter, #000000 | same | `lightning_4x4` | LE 0, Br 1, size 1.15x, ZOffset -0.01 (proposal for our bright-core texture) | 1 |
| Torso flash | soft glow, life 0.05 | torso | `soft_glow` | LE 1, Br 10, size 4, rate 25, fade in and out (JOYBOY Glow) | 2 |
| Strike bolt | emitter burst with size spike and 1-3 frame window | strike point | `lightning_4x4` | size 0 -> 14.3 at 0.1 -> 1.4 at 0.2; transparency 1, 0 at 0.196, 1 at 0.23; LE 1, Br 50, speed 60-179, drag 12, ZOffset 14 (LOVE Lightning1) | 1 |
| Storm bolts | long-life flipbook Loop 10 fps random start | ring carriers inside a dark body | `lightning_4x4` or `energy_arc_4x4` | life 1.6, size 4.46, LE 0.5, Br 25, rate 2.4 per carrier, first key #000000 (VOIDSTORM) | 1 |
| Arc ring | flipbook on a ring | shield / stun ring | `arc_ring_4x4` | proposal (no reference) | 2 |
| Path bolt | Beam, Wrap, fast TextureSpeed | two attachments (caster, target) | `lightning_strip` | proposal; nearest evidence KURAMA tendril beams width 6.1 -> 0, 100 segments, Br 5, speed 0.5-2 | 2 |
| Sparks | small streaks thrown out | strike point | `sparks_sheet_4x4` Random | speed 60-180, drag 12 (LOVE bolt motion); proposal for counts | 3 |
| Light flicker | several cued PointLights at different delays | strike point | none | proposal: `Kit.light` In 0.02, Hold 0, Out 0.1 per flash | 2 |
| Screen | `Kit.flash`, small `Kit.shake` | camera | none | proposal for a sky strike only | 3 |

## Timing
| Use | Values (source) |
|---|---|
| Body crackle | first bolt +0.045 s after the cue, new shape every frame until the 1 s window closes; ghost aura joins at about 0.5 s; empty by 1.72 s (JOYBOY) |
| Charge lightning | starts 0.1 s after the charge cue, rate 200 for 1.3 s, ends with the charge windows 0.3-0.4 s before the hit (LOVE, love_study "withdrawal") |
| Storm lightning | appears about 1.0 s after startup (needs the carrier lifetimes to fill), flickers every 0.1-0.3 s at random points, gone with the clouds by 1.83 s after shutdown (VOIDSTORM) |
| Flash sprite | 0.05-0.1 s (JOYBOY glow 0.05, KING flash 0.1) |
| Sky strike | built (sixth demo, build 6): leader 0.70 s; bolt 0.2 s in three shapes (0.05 / 0.06 / 0.09 s); flash beam 0.04 s; foot flare 0.1 s; light In 0.015, Hold 0.04, Out 0.22; floor figure 0.38 s, scorch 1.7 s |

## Worked authoring decision
**Request:** "when the shock skill hits, the target is stunned for 1.5 s and everyone should see it."
- **Gameplay need:** a status read: target is electrified, from 20-40 studs, without hiding the target's body.
- **Technique:** JOYBOY crackle. One emitter set (crackle + dark twin + torso flash) per body part, life 0.05 s, rate 20, random rotation; no beams, no persistent glow, so the body stays visible.
- **Anchor / space:** attachments on the target's parts (pose-following, like JOYBOY's per-limb copies). If the target's rig is unknown, one Box carrier welded to the HumanoidRootPart with `Shape = "Box"`, `ShapeStyle = "Surface"` (proposal).
- **Cue timing:** one window `Duration = 1.5` on every layer, `Delay = 0` so the first bolt appears within 0.05 s of the hit; the hit flash itself belongs to `projectile-impacts.md`.
- **What the player reads:** a red or blue scribble jumping over the body every frame; at 40 studs the 3-5 stud bolts still read as jagged lines because of the dark twin.
- **Inputs:** Rate (density; 20 per part is the reference), Life (0.05 = per-frame flicker; 0.1-0.3 with a 16-32 fps flipbook = slightly calmer), Size (keep 0.6-1x the limb length), hue (saturated primary), dark twin size (thicker = stronger read on the sky).
- **When another technique fits better:** a bolt that travels between two targets is a Beam with `lightning_strip` (`beams.md`); a long-lasting electric zone uses the VOIDSTORM pattern (sparse long-life flipbooks inside a dark body); a charge uses LOVE's 200/s window with a tiny visible window per bolt.

## Adaptations
- **Tested (reference): burst charge -> persistent storm.** LOVE's ring "lightning spark sprite sheet" became VOIDSTORM's persistent layer by retiming: life 0.696 -> 1.85 s, flipbook 1.65 -> 0.623 fps, rate / 2.2-4, Brightness 24.6 -> 16.9, first key brown #31230f -> black (voidstorm_vs_love). Observed: LOVE crackles during a 1.3 s charge (`evidence/ref/LOVE-SKILL/s03_VFX2_only_wide.jpg`), VOIDSTORM flickers continuously with no pulse (`evidence/ref/VOIDSTORM/r13_wide_steady.jpg`). In the kit: `Kit.retime(root, 2.66)`.
- **Proposed (untested): chain lightning** with `lightning_strip` Beams between attachments on each target, enabled for 0.1-0.2 s per jump with `Delay` steps; nearest evidence KURAMA's tendril beams. Test: does a Wrap texture with high TextureSpeed read as a bolt, or does it need two beams with different Curve0 / Curve1 swapped each 0.05 s?
- **Sky strike (tested in pass 2b, not at reference level):** "Drawn strike from a host to a point" above. A 30-stud strike is six beams on drawn strips, not a sprite; the foot is a `ground-impacts.md` hit.
- **Proposed (untested): blue electric aura** by recolouring the JOYBOY set with saturated #0055ff-style keys (MONARCH-DAGGER blues); blue on sky loses hue contrast, so keep the dark twin.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)
local T = require(VFX.VFXAssets).T

-- stun crackle template: one attachment set, cloned per body part at hit time
local function addCrackle(att: Attachment, dur: number, hue: string)
	Kit.emitter(att, { Name = "Bolt", Texture = T.lightning_4x4, Flipbook = "4x4", FlipMode = "Random",
		Life = 0.05, Rate = 20, Duration = dur, Size = { { 0, 4, 1 } }, Rotation = { -360, 360 },
		Spread = 180, Speed = 0.001, Orientation = "VelocityPerpendicular", Color = hue, LE = 0, Brightness = 10, Role = "primary" })
	Kit.emitter(att, { Name = "BoltDark", Texture = T.lightning_4x4, Flipbook = "4x4", FlipMode = "Random",
		Life = 0.05, Rate = 20, Duration = dur, Size = { { 0, 4.6, 1 } }, Rotation = { -360, 360 },
		Spread = 180, Speed = 0.001, Orientation = "VelocityPerpendicular", Color = "#000000", Brightness = 1, ZOffset = -0.01 })
	Kit.emitter(att, { Name = "Flash", Texture = T.soft_glow, Life = 0.05, Rate = 25, Duration = dur, Tier = 2,
		Size = 4, Transparency = { { 0, 1 }, { 0.5, 0.3 }, { 1, 1 } }, Color = hue, LE = 1, Brightness = 10 })
end

-- strike bolt (LOVE Lightning1 curves): bright for 1-3 frames, then a small remnant
local function addStrike(att: Attachment)
	Kit.emitter(att, { Name = "Strike", Texture = T.lightning_4x4, Flipbook = "4x4", FlipMode = "Random", Count = 6,
		Life = { 0.05, 0.4 }, Speed = { 60, 179 }, Drag = 12, Spread = 90, Rotation = { -360, 360 },
		Size = { { 0, 0 }, { 0.097, 14.3, 3.6 }, { 0.2, 1.4 }, { 0.53, 3.3 }, { 1, 0 } },
		Transparency = { { 0, 1 }, { 0.196, 0 }, { 0.23, 1 }, { 1, 1 } },
		Orientation = "VelocityParallel", Color = { { 0, "#ff35eb" }, { 1, "#a620ff" } }, LE = 1, Brightness = 50, ZOffset = 14 })
end

local stun = Kit.root("StunCrackle")
addCrackle(Kit.attachment(stun.PrimaryPart, "Body"), 1.5, "#ff5558")
-- per hit: Kit.spawn(stun, target.HumanoidRootPart.CFrame, { weldTo = target.HumanoidRootPart })
```
The weld keeps the crackle on the root only; per-limb coverage needs one clone per limb attachment (JOYBOY copies its set onto every limb).

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Long lifetimes, low Brightness, LightInfluence 1 | soft white curls, nothing electric (LQ-THUND) | life <= 0.3 s, Br 10-50, LI 0 |
| Bright additive bolts with no dark | white scribbles vanish on the sky | dark-core texture or #000000 twin |
| LE 1 / Br 50 with a full-life visible window | whiteout cloud instead of bolts | cut visibility to 0.196-0.23 of life (LOVE) |
| Big random four-point stars as "lightning" | glitchy flicker, muddy core (KURAMA) | stars only as rare accents; bolts carry the read |
| Fixed beam tendrils | the same bends every frame, repetitive (KURAMA) | randomise flipbook frames, use Random mode |
| Thin-line texture alone | barely visible at 30 studs (`energy_arc_4x4` is a known weak spot) | `lightning_4x4` + dark twin, size 3-5 on a body |
| Constant dense bolts in a persistent effect | busy, tiring, no rhythm | VOIDSTORM density: 2-3 per s per carrier, random points |
| Smooth curves | reads as wind or slashes | jagged, forked textures only |
| Strike flash longer than the bolt | a white blob hides the bolt shape | flash life <= the bolt's visible window (0.05-0.1 s) |
| Bolt hue different from the effect it sits in | crackle looks pasted on | keep bolts in the host's hue family (LOVE magenta bolts in a magenta charge) |
| Crackle welded to the root only | arms and legs stay clean while the torso fizzes | one clone per limb attachment (JOYBOY copies its set onto every limb) |
| A bolt built from rod Parts, outlined with a `Highlight` (blind trial) | a flat bar: no core, no falloff, no branching; at the end of a shrink only the outline is left | sprites on a host, as the place does ("What the trial showed"); criterion 5 stays capped at 6 while Parts are the bolt |
| A photographic bolt strip in a flat, inked effect (blind trial) | the bolt looks pasted in from another game | match the texture's style to the effect's before anything else; a missing style is a missing texture, say so |
| Stacked `FaceCamera` beams as outline / body / core (blind trial) | the outline jumps in front at close range, layers slide apart | one strip with core and falloff painted in (`bolt_a` to `bolt_d`), soft partners only beside it; or sprites with `ZOffset` |
| A strip beam fired before its texture is loaded (sixth demo) | a solid white or gold slab for up to 0.2 s where the bolt should be (0.4 s and more with 648 other textures on screen, pass 2c) | `Kit.preload` before the first cue; build each strip beam with its texture and keep it, never set `Beam.Texture` on the show frame ("Drawn strike", defect) |
| Inked strips chained round a corner, one beam per segment (pass 2c test) | a see-through notch on the outside of the joint, or a round corner with no outline and a dark tick inside | corners inside the strip: one `ink_bolt_*` beam from host to foot; chain only in a straight line ("Flat, inked bolt") |
| An inked strip on a raw `Beam` with the default `TextureSpeed` (pass 2c test), or with `LightEmission = 1` | the strip scrolls and its ends wander along the beam; additive: the outline is gone | `TextureSpeed = 0` (`Kit.beam`'s default), `LightEmission = 0` |
| One strip for the whole life of a bolt (sixth demo, r1) | a drawn line that fades: a sign of a bolt | three strips in three windows inside 0.2 s, another order per bolt |
| A tint on a strip that carries its own falloff | the baked gold goes flat or muddy | strip `Color` white; colour the halo and the foot |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Per-frame change | in a 0.25x slow sheet, consecutive frames show different bolt shapes | Motion |
| First frame | first bolt within 0.05 s of the cue (JOYBOY 0.045) | Timing and impact |
| Sky and floor | bolts readable as dark-cored lines on sky, grey floor and black | Colour and lighting |
| Host visible | the stunned body stays readable through the crackle | Shape and silhouette |
| Flash restraint | full white <= 0.1 s per strike | Timing and impact |
| Sparse persistence | a persistent storm shows bolts at random points every 0.1-0.3 s, not a constant mesh | Artistic direction |
| Texture | jagged forked bolts, no soft blobs | Texture and mesh quality |
| Hue | bolts share the host effect's hue family | Artistic direction |
| Depth | dark twin just behind, strike flash in front (high ZOffset) | Layering and depth |
| Quality 1 | bolts and their dark twins still read with Tier 2-3 layers off | Technical quality and optimisation |
| Cost | crackle <= 20 per s per part; window closes and the clone returns to the pool | Technical quality and optimisation |
| Bolt anatomy (1.1.0) | on the close sheet every strike shows a hot core, a falloff, a shape that changes between frames, and a mark on the target | Texture and mesh quality, Timing and impact |
| Beside the place's lightning (1.1.0) | in a phase board against `evidence/ref/VOIDSTORM/r13_close_steady.jpg` or `evidence/ref/JOYBOY/b03_close_slow.jpg` the bolt is not the simpler picture | Texture and mesh quality |
| No Parts as the bolt (1.1.0) | the bolt's body is sprites, a textured beam or a textured mesh; a `Highlight` only on the struck character | Texture and mesh quality |

## Combines with
| Category | Hand-over |
|---|---|
| `charge-ups.md` | lightning runs inside the charge window and stops with it, 0.3-0.4 s before the release (LOVE) |
| `projectile-impacts.md` | the hit flash fires on the contact frame; the stun crackle window starts on the same cue |
| `vortexes.md`, `dark-energy.md` | storm lightning lives inside a dark rotating body (VOIDSTORM); bolts are the only bright points |
| `auras.md` | electric aura = crackle set per limb plus a slower aura shape that joins at about 0.5 s (JOYBOY ghost flame) |
| `beams.md` | chain lightning and any bolt longer than a sprite |
| `ground-impacts.md` | a sky strike hands its contact frame to a ground ring and dust (proposal) |
| `combining-categories.md` | lightning is usually the support category: in the hero's hue, Tier 2, gone before the hit |
| `environmental.md` | a storm hazard keeps VOIDSTORM-density bolts at random points |
| `holy-energy.md` | JOYBOY pairs red crackle with a tall white ghost-flame silhouette |
