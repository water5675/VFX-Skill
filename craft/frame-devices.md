# Frame devices: what the frames around a hit do

These are the frame-level choices that make a hit, cast or burst read as fast and powerful. Each one is a few frames
long, and none adds a layer to the effect's look. They are measured frame by frame in four creator clips
(`references/studies/creator_clips_2026-12.md`). The first two were reproduced in this kit on RoseMoon's finisher
(devices 1 and 2).

Use this page for any effect with a contact or release moment: slashes, hits, bursts, casts and explosions. Read it
after the recipe, when the timing table is made (workflow step 6). Cutscene-only devices are in `craft/cinematics.md`.

**What all four clips share.**
- On the hit frame the world reacts.
- Dark shapes carry the read: the figure, the cut, the wave front.
- White is rationed, and it often comes as a second beat.
- Every smear is built into the effect.
- Everything happens in the engine; nothing was added in a video editor.

## The ten devices, ranked

Ranked by visible contribution, by how many of the clips use it, and by how well it carries over to this kit. Each
one ends with its with / without test.

### 1. The world darkens on the hit frame

**What it is.**
- A grade that **snaps in one frame**, holds 1-2 frames, and releases over 0.2-0.45 s.
- It goes darker, greyer or deeper, not white.
- The step size grades the hit:
  - normal hit: a contrast dip;
  - second hit: a light tint;
  - finisher: a deep tint.
- On the cast frame, a world reaction one frame **before** the effect exists works too: blur, a darker ground and a
  camera kick, with the fire one frame later.

**Numbers.**
- Normal hit: Contrast +0.3 to 0.35, Brightness -0.05, release 0.17 s.
- Finisher (tested here): Tint (222,214,255), Brightness -0.2, Contrast 0.4, Saturation 0.15, hold 0.033 s,
  release 0.42 s Quad In.
- A deep tint works only in the effect's own hue family. The reference's violet effect used (125,128,255).
- `Kit.flash({ Brightness = -0.2, Contrast = 0.4, Saturation = 0.15, Tint = "#ded6ff", In = 0, Out = 0.42 })` gives
  the snap and a Quad Out release, with no hold.

**Measured on RoseMoon** (rm1e finisher, speed 0.25, `lab:captures/study/grade_ab_2026-12-08/`):
- ground luma 109 → 45;
- saturated pixels about x3;
- pink and teal both kept;
- the burst became the brightest thing on screen.

**Watch for these.**
- **ColorCorrection tints the effect as well as the world.**
  - The tint must sit in the effect's hue family: a lilac tint turned RoseMoon's teal partner blue.
  - It also **removes white**: no pixel stayed above 240 while it was on. That gives "dark beat first, white
    second" by itself (device 3).
- **To darken the world but keep the effect's whites,** change the world instead. Tween the sky or a backdrop to
  black, with every effect layer at LightInfluence 0. One clip ramped its sky through the effect's hue to black over
  4 frames and kept the effect at full brightness. Not built in this kit yet.
- Snap on the contact frame. A grade one beat early darkens the wind-up, and the strike lands in a world that is
  already recovering.
- No colour inversion unless asked (`craft/anti-patterns.md`). A Saturation -1 frame (exact grey, colour back over
  0.2 s) is a different device, and it is allowed.

**Test.** The finisher with and without the grade, aligned on the burst frame. Compare the ground luma, the
saturated-pixel count and the white count per frame (`lab:tools/refstudy/grade_ab.py`).

### 2. The hit figure goes black for 3-4 frames

**What it is.**
- A Highlight on the **target**:
  - fill in the effect's hot hue at FillTransparency 0.2 for 2 frames, with no effect spawned yet;
  - then fill black, FillTransparency 0, outline off, for 3-4 frames, with the burst spawning on the first black
    frame;
  - then FillTransparency to 1 over 0.1 s, colour moving through a dark hue tone.
- A variant keeps the figure black for a whole move, with a 2-4 px coloured outline. The outline survives a grade,
  because Highlights draw after ColorCorrection.

**Why.** The black body is the darkest, hardest shape inside the burst, so the eye finds the contact point on the
burst's first frame.

**Measured on RoseMoon** (finisher, speed 0.25, `lab:captures/study/fill_ab_2026-12-08/`):
- Without the fill, the target is a grey smudge behind white streaks from burst +1 to +7.
- With it, a crisp silhouette from the first burst frame: 1,000-1,400 near-black pixels in the target box against 0.
- Deep teal #0f5c6b read almost as strongly as black.

**Watch for these.**
- **The fill covers every effect layer in front of the body,** not only the particles on it. RoseMoon's cut line and
  streaks vanished over the target for those 4 frames, so the figure read as a cut-out laid on top. Put the hit's own
  layers around or behind the body, and never use a fill on the wearer of an aura.
- Drive the effect's own target Highlight (for example the outline-flash Highlight) rather than adding a second one
  to the same model.
- Trigger the fill from the contact event, not a timer (L128). For the hue frame before it, schedule from the
  previous hit's event plus the measured gap, hit-stops included.
- On a "no black" brief, use the palette's darkest mid-dark instead (L121). Measured: it works.

**Test.** The hit with and without the fill, then black-at-once vs hue-then-black. Can someone point to the contact
point on the burst's second frame?

### 3. White comes second, and in small doses

**What it is.**
- While the figure is black, the burst holds no white: under 0.02 % of its area in its first 4 frames.
- A separate white star or cone flare rises at **+7 to +9 frames** (+0.12 s): Emit 3-4, LightEmission 1, Lifetime
  0.08 s.
- Over a whole piece: hardly any white through the build-up (0.00-0.06 % of pixels), with the climax at 8.8 %
  (15.4 % at its peak).
- In a sustained body, only 15-30 % of the bright pixels reach yellow-white, and only in thin cores.

**Why.** The hit gets two peaks about 0.12 s apart, a dark one and then a light one, and the colour stays saturated
on the first. Spread evenly, white makes the climax "more of the same".

**Test.** The flare at +0 vs at +0.12 s. Count white pixels per frame: one peak or two?

### 4. Speed is shape: longer and thinner each frame, gone by thinning

**What it is.**
- A slash or trail grows and thins every frame. On a 60 fps frame base: length x1.3, x1.6, x1.9, x2.1 and thickness
  x1.0, x0.6, x0.25, x0.12.
- It lives about 8 frames and ends as dashes or dots.
- Trails lose width (x0.3 in 50 ms, gone at 100-150 ms) while their opacity holds.
- A black core with a 1 px edge and a hue rim reads on both a pale sky and a dark floor; a white core vanishes in the
  sky.
- No clip had camera motion blur. Every smear is geometry or a sprite: needles, stretched lens shapes, dark streaks
  along the launch, and speed lines aligned with a real camera move.

**Test.** The same slash at constant thickness and fading vs thinning with dashes. The thinning one reads faster and
leaves no grey smudge.

### 5. Dark accents inside the glow, normal-blended, in the effect's hue

**What it is.**
- Thin dark arcs riding the burst's outer edge as a wave front: 3-5 px, about 0.6 % of the burst diameter, 6-8
  frames, scaling out with the burst.
- Torn shards in the effect's darkest hue: (225,30,7) → (120,13,0) → (62,0,1) for fire, at 15-25 % of the bright
  band count.
- Black shards against a bright field.
- A cel outline band around flat shapes.
- These extend the skill's dark-partner rule (`craft/README.md`) to the moment of contact.

**Check.** A dark layer that comes out brighter than the sky behind it is blending additively.

**Test.** The effect with and without its dark accents. Does a paused frame still show a wave front and which layer
is in front?

### 6. A darker beat before every pop

**What it is.** 50-150 ms of lower luma before a big pop: a dip, a push-in into shadow, or a sky ramp to black.
Pop-to-pre luma ratios were 2.1-2.9x.

**Test.** The pop after 2-4 frames of Brightness -0.1 vs straight from normal. Aim for a ratio of 2x or more.

### 7. One shaped flash frame

**What it is.**
- A single frame of a flat shape: a ground "pancake" (Squash about -1.5), a 5:1 lens or a dome. White core, hue rim,
  about 1.3x the width of what follows.
- White pixels fall by more than 90 % on the next frame.
- An optional build of a 1-frame needle and then 1 frame of dark rays comes before it.
- This is a shaped flash, not a whiteout. The whiteout row of `craft/README.md` (2-3 frames) still holds for
  full-core whiteouts.

**Test.** Flash life 1 frame vs 4 frames. One reads as a hit, four read as a lamp.

### 8. Direction first, size second, and one line to the target

**What it is.**
- For its first 2-3 frames a burst is a sheet along the strike line, with needles running past it. From the 4th
  frame it is a dome or vortex on the body.
- For a cast, the charge converges to one point: a sigil shrinking into the eye with an ease-in after a 0.1 s hold,
  or an orb contracting to the staff tip. Then one line fires to the target, with a small mark there one frame
  before the burst.

**Test.** A burst that is radial from frame 0 vs a 3-frame sheet, then the dome. Can a viewer say which way the
strike went?

### 9. A sustain that keeps detonating

**What it is.**
- The core is fired with `:Emit` every 0.10 s instead of a steady Rate, with an ease-out size (about 60 % of the
  radius in the first frame).
- A slower white beat every 0.33 s.
- A colour-variant pop every 3-4 pops.
- Crackle by re-spawning: arcs at unrelated tilts that live 1-2 frames read as a sphere, where a spinning mesh reads
  as a disc.
- A flickering core that locks to white reads as "charging", then "full".

**Test.** A steady Rate vs 10 Hz bursts plus 3 Hz puffs. Plot the radius per frame: flat after 0.2 s, or
oscillating?

### 10. An end that is an event

**What it is.**
- Staged dissipation:
  - fill and ground glow off together, leaving the structure (a helix skeleton) for 6-10 frames;
  - the structure unwinds;
  - dark torn shards fling out (Drag 3, Lifetime 0.5-0.8);
  - a ground ring or ellipse is the last thing on screen.
- Path waves:
  - 4-5 frosted, normal-blended open rings along a knockback path, fading over 0.3 s;
  - flat dark wake crescents spun out from a base;
  - ground decals that stay about 1 s.
- A ring breaks into arcs over 2 frames instead of fading.

**Test.** Enabled = false on everything vs the staged end. Is the skeleton visible for 6-10 frames, with the ground
ring last?

## Where each device fits the recipes

| Recipe | Devices to add |
|---|---|
| slash | 1 (finisher only, a dip on earlier cuts), 2, 3, 4, 5 (wave-front arcs), 8 (direction first) |
| explosion | 1, 3, 5, 6, 7, 9, 10 |
| projectile | 4 (trail by thinning), 7 (impact), 2 on the struck body |
| aura | 9 (crackle by re-spawning), 10 (the end); no Highlight fill on the wearer |
| ultimate and cutscenes | 1, 6 (sky to black), 8 (converge, then one line); in-world washes over cuts (`craft/cinematics.md`) |

## What is still open

- Devices 1 and 2 were measured on one effect, from one camera, in Baseplate lighting. The client has not judged them.
  Whether device 2's hue frame makes the burst land on the beat needs the client's eye at real speed
  (`fill_ab_grid_preview.mp4`).
- Devices 3-10 are observed in the clips, and their builds are inferred. Each carries a with / without test above.
  Record what each test shows in `references/lessons-learned.md`.
- The world-darkening that keeps the effect's whites (sky or backdrop to black, effects at LightInfluence 0) is not
  built in this kit yet. One build outside the kit found:
  - A skybox swap or an ImageLabel showed about 8 frames late (the image loads). A plain Frame with a UIGradient, in
    a SurfaceGui at LightInfluence 0 on a far backdrop part, shows on the frame it is enabled: switch it on under a
    white frame.
  - Darken the sky only. Lighting Brightness 0 also turned the ground and the caster black; leave it, lower the
    environment light scales, and put a small fill light on the caster's back.
  - A backdrop hundreds of studs away is lifted by the Atmosphere haze. Keep Atmosphere Density at 0 while it is up,
    and bring the real sky back through the backdrop's Transparency before restoring the lighting.
