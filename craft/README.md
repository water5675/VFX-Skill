# The craft: what every effect does by default

Read this page before any layer is made. It is what the six demo effects agree on, written as rules a builder
follows without being told. Each rule has one line, then **why** (the demo or the failure that taught it) and
**how** (the numbers). The numbers come from the shipped modules (`examples/Demo<Name>.luau`) through the six recipes
in `craft/recipes/`; follow the links there for the full layer tables.

Why this page exists: in 1.1.0 the workflow, kit, guides and rubric were all in the package, and a builder who read
them still built flat effects. The Hollow Purple cutscene was built by agents who read the skill; the client rated it
5/10, then "NOWHERE near the level of the vfx we have made, like the orbs, slash, projectiles". The craft that made
the demos good lived in records and code. It lives here now.

**The bar (1.3.0).** These rules are the floor. The level every effect must reach before it is shown, unprompted, is
the client's approved Storm Eye aura: `craft/the-bar.md`. It turns the five rounds of comments the client had to make into seven
default qualities and a checklist. Read it right after this page.

How to use it:
1. Read the rules below once, fully, then `craft/the-bar.md`.
2. Pick the recipe(s) with `craft/choose-a-recipe.md` and read the whole recipe.
3. Start the layer table from that recipe's textures and numbers, re-coloured, re-scaled and re-composed for the new
   use (never the demo's stack renamed: `SKILL.md` section 1, "Composed, not cloned").
4. Check against `craft/anti-patterns.md` while you build, and judge with `craft/self-review.md` (in motion, beside
   the closest demo and reference). Cinematics and cutscenes: `craft/cinematics.md` as well.

A rule here is broken only with a reason written in the layer table and a pair shot that shows the break is better.

---

## The rules

### 1. Build from the reference place's textures; never draw your own hero texture

- **Why.** Every demo that started on own textures was rejected on sight. The explosion's own "coloured-in drawings"
  (baked palette, hard outline, narrow value range) scored 90 on its own sheets and 56 beside LOVE-SKILL at LOVE-SKILL's
  cameras. The orb's code-made textures read as "an opaque toy object". The first aura's code-made leaves were
  "HORRIBLE". Hollow Purple BUILD 5's code-made trench, crater and sphere textures "look like pngs ... it looks drawn".
- **How.**
  - Hero layers carry catalogue textures of the reference place (`references/reference-textures.md`,
    `assets/reference_textures.json`). The approved demos: aura 19 place textures and zero of its own, orb 28,
    explosion 37 (its only own texture is the gameplay line), slash all catalogue except the step dust.
  - Start every layer from a reference layer's real numbers (`references/layers/<KEY>.md`), then tune by eye.
  - Own textures only for a shape the catalogue lacks, and only once a close pair sheet shows they hold up beside the
    place's textures. Examples that passed: the ultimate's drawn bolt strips, the glow-free `hairline_ring`.
  - Before a texture gets a job: look at every frame of it at the size you will use. Measure its drawn fraction
    (rule 6) and check that it is centred. Check `opaque_background`: 18 ids have no transparency and work only at
    `LightEmission = 1`. The pitfalls the demos hit:
    - 11448304274 and 7922645282 are drawn off-centre (dark blobs beside the projectile head; the orb's disc was
      dropped).
    - The catalogue "swirl" flipbooks are thin arcs: "at 2 to 3 studs they are specks".
    - Fire flipbooks are a quarter of the cell wide and empty after 6-8 of 16 frames: they make a cluster, never a
      body.

### 2. Drawn light, not geometry

- **Why.** The trial ultimate's lightning was rod Parts under a `Highlight`: texture 5/15, "the odd one out in every
  phase". The explosion's mesh dome read as "a smooth glass bell", and its SurfaceAppearance at partial transparency
  as "a milky glass tube". The orb's catalogue ids used as a SurfaceAppearance ColorMap gave opaque untextured balls.
  Hollow Purple BUILD 6's big Neon and ForceField spheres still sat "NOWHERE near" the demos.
- **How.**
  - Hero shapes are textures on particles and camera-facing beams. The orb's globe is a broken-arc outline, a thin
    ring and five flat latitude rings, not a sphere mesh.
  - Lightning is drawn strips on beams: three strip shapes in 0.2 s, a 0.04 s pale first frame, a soft halo and a dark
    shade behind (`craft/recipes/ultimate.md` 2.1).
  - Meshes only where a strip must follow a shape (`Kit.surface`), never as a lit body.

### 3. Big tinted shapes at negative LightEmission; additive only on small things

- **Why.** This was the slash's single biggest quality step: every body went to negative LE, and white-hot share fell
  from 7.5-9.4 % to 0.6-2.3 %. More failures taught the same thing:
  - The explosion's corona at LE 1 blew to white.
  - The orb's additive body, brighter with the charge, became a white disc at full (16.2 % white-hot; 4.8 % after).
  - The slash's round-4 opaque ink cut-outs at LE 0 read as "an object".
- **How.**
  - Bodies are a saturated tint at negative LE with high Brightness: the core of the texture clips to white and the
    hue lives in the falloff. Slash LE -0.5 to -1.75 at Br 4-6. Explosion -0.5 to -1.5 at Br 5-7. Orb tide -1.5 at
    Br 10, glass fill -1.5 at Br 6.
  - Additive (LE 1) only on thin cores (slash line core 0.22k wide, Br 5-8), sparks, needles, glints and the 2-3 frame
    flash.
  - An additive mass is allowed when it is many small, short-lived pieces. The aura flame is ~160 tongues a second at
    LE 1, lives 0.2-0.55 s, about 65 alive at once. Never one big additive sprite.
  - Mild negative LE adds saturation on a bright sky: aura BodyPuff -1.2 / Br 8, Cloud -1.5 / Br 9.
  - Not near zero: a lit cloud at LE ~0.2 goes muddy brown (explosion BUILD 28-30).
  - Additive hue drifts: green drifts to aqua on a bright sky, so author it past the target (aura hue 140-146).
    Gold above Emissive 6 clips to lemon-white (ultimate).

### 4. Every bright layer has a dark partner, kept behind or thin

- **Why.** The slash's ink partners raised the darker-pixel share from 15 % to 43 % (CHARA 52 %) and local contrast
  from 1.99 to 3.06. The explosion's charge stayed pale on light floors until its bodies got umber and maroon partners
  (BUILD 46). The projectile was "white on white" on a pale floor until it got a blue body and a dark blade.
- **How.**
  - The partner is LE 0 at Br 0-1, near opaque (alpha 0-0.3), one ZOffset step behind or a few percent larger.
    Slash: CresDark at ZOffset -0.6 behind the crescent, LineDark -0.4 behind the line.
  - In front only as thin, fast pieces: the slash's ink needles (FanDark ZOffset 1.7 against the fan's 1.5), the
    explosion's FlashInk.
  - Soft partners are the hue's own dark, never grey or black. The projectile's soft twins are shade `#1c3a9a`; ink
    `#0a102b` read as "grey soot" beside the ice references. Ink is for crisp shapes only.
  - Few and mild. A translucent ink band at 20-50 % transparency is a pale grey fog strip (slash round 3).
  - Stacking is a hole. Seven stacked copies of a negative-LE floor disc made a black hole: the aura cut the rate
    from 4 to 1.3, so 2-3 copies are alive. The orb's b6b darkened 72-81 % of its box and became a "black hole".
  - A reference's -4 / -5 belongs to its own colour and texture. Copied onto green, 38 % of the aura darkened the
    picture; -1.2 to -2 was clean.
  - A dark partner frames the shape, it does not fill it. Dark smoke and rocks in front of the fire are a lid
    (explosion BUILD 43): keep them behind (ZOffset -1 to -2.5) and transparent early.

### 5. Three scales on screen in every frame

- **Why.** These were all one-scale builds:
  - the rejected aura (big leaves only, 150-224 live particles);
  - the orb's BUILD 5 ("smooth glow, no fine scale", the PNG look);
  - the trial ultimate ("one size of detail");
  - Hollow Purple's thin volume ("theres no particles").
- **How.**
  - Large: soft glows and bodies, 4-9 studs on the aura.
  - Medium: tongues, rims, ribbons, streaks and rings, 1-5 studs.
  - Small and crisp: dots and glints of 0.1-0.4 studs at Brightness 14-18, sparks with blink curves (size to near 0
    and back 2-4 times in one life).
  - The fine scale made the orb stand beside ORB: dotted-arc flipbooks, motes of Size 0.16 at Br 18, sparkles on the
    glass surface.
  - Budget at the references' level: auras spend 400-900 live particles (this aura 483 at quality 3). Slash finisher
    hit 263. Explosion peak 611. Ultimate Verdict 1,084.
  - When an effect grows, the small scale stays small on screen. Raise its count and spawn volume, not its Size.

### 6. Nothing still, nothing on a shared period

- **Why.** Four things the demos fixed:
  - The rejected aura held one outline for seconds (motion 3.46 against LQ-SAIYAN's 6.89).
  - The slash's held line was flagged STILL until its scroll speed doubled.
  - The explosion's pillar hairline stood still for 0.2 s.
  - Equal lifetimes made the orb breathe visibly.
- **How.**
  - Every layer gets its own life. The aura's run from 0.08 to 3.2 s, and its outline swaps 12 times a second with
    FlipMode Random.
  - "Static" shapes are overlapping copies (rate x life about 2-3) with symmetric fades held at the top, so nothing
    pops.
  - Periods that share no small common multiple:
    - orb rings precess at 13.1 / -19.7 / 8.3 deg/s, and the bob uses sines of 2.31 and 1.37 rad/s;
    - aura crescents run on periods of 2.17 / 2.73 / 3.93 s;
    - the aura's guttering comes from three unrelated sines.
  - Strips on held beams scroll (TextureSpeed 5-9); a strip that stands reads as a static line.
  - Three speed classes in one body: orb crescents at 400-600 deg/s, latitudes at 20-150, rings at 29-47.

### 7. Size is the half-width, set from the measured drawn fraction

- **Why.** On the explosion, rings hung at about 2 R during the charge: "the area lied". The projectile's rim sat
  thick and outside the marker until the ring texture's line was measured at 0.87 of the half-width. The slash's
  streaks ran 5-8 studs past the reach markers.
- **How.**
  - Particle `Size` is the half-width in studs.
  - A ring sprite is sized `Size = radius / f`, with `f` measured on the sheet: 0.65 for 16877946118, 0.70 for
    15269685466, 0.88 for 14850595833 (orb card), 0.87 for the projectile's shock ring.
  - Floor decals: `Scale = r / frac` on `disc_planar` (ultimate `floorDecal`, `COURT_F 0.90`, `HALO_F 0.80`).
  - Crescent textures need their arc centre and outer-radius fraction measured first (slash `ArcCentre`, `rFrac`).
  - A thrown piece's far tip = birth + travel + Size x (1 + |Squash|). The slash's `vReach` solves the speed so the
    tip ends on the reach.
  - Lines that also show on a miss (range tellers) end on the gameplay reach; hit-only flair may fly past it (slash
    rev 13).
  - On the floor every bright layer ends on R. Extra mass goes up, not out: the explosion's bloom is about 1.1 R wide
    and 3 R tall, and the orb's payoff column is 17 studs high.

### 8. Events have anticipation, an exact hit frame and a designed follow-through

- **Why.** Each demo found a missing phase:
  - Projectile BUILD 5: "the hit has no peak" and "the 1.2 s hold is dead".
  - Slash rev 9: an "empty half second" after the hit.
  - Ultimate: from +0.3 s only the ground decal was left.
- **How.**
  - **Anticipation and a darker frame just before the hit:**
    - explosion: a dip at 0.92 s (80 ms of collapse, a black pinch, screen Brightness -0.18, Saturation -0.4);
    - projectile: a DIP frame one frame before contact, from a 2.1-stud look-ahead ray;
    - orb: a 0.34 s inhale;
    - ultimate: slate discs at 80 % then 70 % transparency over the zone in the last second.
  - Steps snap with overshoot, they do not tween. The explosion's sun holds, overshoots to 1.17-1.2x in 18 ms and
    settles in 37 ms.
  - **An exact hit frame.** The orb disables and clears every emitter and spawns the release in the same step. The
    ultimate lands every hit on its nominal time, even after a late start. The slash's cue is the blade tip's fastest
    frame, measured from the clip.
  - **The hit unpacks by lifetime.** Projectile ladder: flash 0.055-0.07 s < dip 0.06 < flash partners 0.11-0.18 <
    shells 0.2-0.5 < mass 0.4-0.7 < mist 0.5-1.9 < glints and dots 0.8-2.0. The explosion uses three bands: < 0.2 s,
    0.4-0.85 s and 1.1-2.8 s.
  - **Residue is matter, not light.** Slash seam, curls, shards and embers at LE 0-0.3, Br 1-5: residue adds no new
    white (rev 10).
  - The tail decays in sparser windows with discrete events: the ultimate's after-strikes at 0.34, 0.58, 0.86, 1.2 and
    1.6 s, and gold rain in windows of 80 / 46 / 20.
  - Every outcome is its own picture. A miss is clean and short. The orb's cancel has no flash, no accent colour and
    drains down.
  - The climax is a size class above the repeated event. The explosion's hit is 3.6x the last beat's near-white area.

### 9. A hit is many brief shapes, not one held picture

- **Why.** Three failures:
  - The explosion's hit was one round glow sprite held 0.16 s: "a flat white ball".
  - The ultimate's "first 0.25 s is one held picture".
  - The slash's stacked additive bursts made a white blob that hid both bodies for 3 frames.
- **How.**
  - The whiteout lasts 2-3 frames (0.045-0.07 s) and changes shape every frame. The explosion uses 16 torn sheets in
    random planes (`VelocityPerpendicular`, Speed 0.01, Spread 180), tinted lobes in front, dark shards across it and
    an additive coloured halo behind.
  - Stagger 1-6-frame shapes every 1-3 frames through the first 0.25 s. The ultimate fires spike bursts at 0 / 0.07 /
    0.14 s, far rays at 0.02-0.20 s and foot pops per side bolt: "every frame of the 60 fps strip differs".
  - Needles you can count, not a glow ball. The slash's fan is 18 + 10 light needles and 6 + 3 ink needles,
    VelocityParallel at Rotation 90, Squash 1.3 -> 2.4.
  - Thrown pieces leave and are gone within 0.1 s. Explosion blades: Drag 7, Spread 180, life 0.06-0.1 s.
  - Grade repeated elements, at least three grades of tint, width, brightness and life, placed unevenly. The
    ultimate's 12 side bolts come one every ~0.02 s over 0.22 s.
  - Count the white frames on the film, not in the layer table. The white on screen lasts as long as any white sprite
    covers the hit, and Bloom spreads it. Two things that do not show in the layer table:
    - Scaled white cores. The explosion's FireCore stays white for its whole 0.3-0.45 s life, which is fine at Size
      3-5 inside a 12-stud body. Scaled x 3.4 for Hollow Purple BUILD 8, it held the hit white for 6 frames.
    - A screen flash that also raises Bloom or exposure. `Kit.flash` changes only a ColorCorrectionEffect.
  - A full-screen white flash melts into the next phase; it does not cut to full colour. Over 2-4 frames the white
    card stays up as a fading haze while the next phase's first drawings come in white, then pale, then in their hue
    (measured on footage, frame by frame).
  - The demos were filmed under the stage's Bloom (Intensity 1, Size 24, Threshold 2).

### 10. White is brief and small; state is told by structure, never by exposure

- **Why.** The slash's v1 white-out (7.5-9.4 % white-hot) and the orb's white disc at full charge. The ultimate's
  Verdict "had washed lemon-white". The slash's PointLight bleached a round patch on the floor.
- **How.**
  - White lives in small cores (the orb's CoreDot is a constant Size 1.8), the first colour key of sparks and glints,
    and the 2-3 frame flash. From frame 4 the body is coloured (explosion).
  - The slash's approved white-hot share is 0.1-0.3 % of the frame on the place floor.
  - Every colour ramp ends 2-3 ladder steps darker than it starts (gold -> rust, hot -> violet): pieces cool as they
    die.
  - Reach the dark step late, in the last 30-40 % of the life, after the fade has begun. Gold's dark (deepRust
    `#7a2408`) is still a warm mid value, so the explosion can reach it at 0.4 of life. Violet's and blue's darks are
    near black. Hollow Purple BUILD 8's bodies at LE -1.25 to -1.5 with a violet -> deep ramp read as a dark ball. They
    were fixed with violet at 0.6 of life and deep only at the end.
  - Small pieces seen against the sky (embers, sparks) end on the hue's mid value, not its dark. Hollow Purple's
    embers ending in the dark read as "dark confetti" and now end lilac -> violet at LE -1. On a floor the dark end is
    fine.
  - Additive Brightness follows sprite area: about 15 up to Size 6, 10 at 6-12, 5 at 12-25, 3 above (kit header,
    `references/particle-systems.md`, "Brightness and sprite area").
  - Charge and states change rates, line counts, ring counts and radii, never Brightness. The orb shows 1 / 3 / 5
    latitudes, 1 / 2 / 3 rings and a seal of 3.5 -> 6 -> 9 studs.
  - No PointLight under a hit. Lights go ahead of the hand, never at it (projectile).
  - One accent colour, and only where it means something: the orb's orange means "about to release" or "it hit".

### 11. The camera is touched sparingly

- **Why.** The slash's round 4 shook on both hits: too heavy for a 6 s ability. Hollow Purple's camera eased to a stop
  at every key ("stuttery, not cinematic"). Its colour-inversion frames were rejected ("remove the color inversion").
- **How.**
  - At most one camera event per cast, on the payoff, on the client of the player who should feel it, and off in
    slow-motion review. What the demos use:

    | Demo | Camera event |
    |---|---|
    | Slash | finisher hit only: `Kit.shake(0.3, 0.3, 20)` + `Kit.fovPunch(-5, 0.03, 0.28)`, hit-stop 0.05 / 0.09 s on the body clip only |
    | Projectile | hit-stop 0.06 s at 0.05x + shake 0.32 for 0.28 s + FOV -3 |
    | Explosion | the dip flash, the hit flash and `Kit.shake(0.9, 0.6, 24, 0.012)` + `Kit.fovPunch(6, 0.04, 0.45)` |
    | Ultimate | `Kit.shake(0.22, 0.3, 20, 0.004)` and a 0.1 colour lift only, for players within 30 studs |
    | Aura, orb | none |

  - Weight comes from the picture: an accelerating fall into the hit, a dark floor under it, characters turned to
    dark figures on frame 0 (ultimate).
  - No colour inversion and no full-screen negative unless the user asks for it.
  - No camera easing to a stop at every key, and no pan faster than about 200 deg/s inside a shot: see
    `craft/cinematics.md` section 3.1.

### 12. Plan values for both backdrops, and check both

- **Why.**
  - The explosion's hit was still a white ball on black: negative-LE lobes and ink do not read there, so an additive
    gold halo was added.
  - The ultimate's first bolts drew as solid white slabs for 0.04-0.06 s, seen only on the dark backdrop, and three
    revisions on light boards missed it.
  - The projectile was a white star on a white floor.
  - The aura's hue went teal on a bright sky.
- **How.**
  - On light backdrops the ink partners carry the edge; on dark ones the coloured cores and rims do.
  - Additive layers on black need a coloured rim.
  - Film additive beams on the dark backdrop first, in the first take of a fresh Studio session.
  - Choose a wake's or a body's blend by the game's maps, and write the choice down. The projectile's dark blade makes
    it findable on a pale floor and costs DIM beside FIREBALL.

### 13. Design for the real camera and every reader

- **Why.**
  - The projectile was "a white dot" to the target head-on until 3/4 of the flight, and "a 30-pixel blob" to the
    caster 45-90 studs behind.
  - The ultimate's storm sat out of the player's frame, and its frame went white from inside the zone.
  - The slash's cut vanished edge-on.
- **How.**
  - Build across the travel line as well as along it. The projectile's head has a face disc at LE -1, a rim on the
    hit width, a turning corona and fins.
  - Give the far reader a tall needle: the projectile's Pillar is 8.5-10 studs for 0.2-0.27 s.
  - Give every flat shape a camera-facing twin: the slash's arc beams.
  - Compose for the actual lens. A camera 16 back, 5 up, at FOV 70 sees nothing above about 23 degrees, so the
    ultimate's storm came down to y 30 with a belly deck at y 23.5.
  - Big soft layers get a near version picked per client by camera distance (ultimate `VHEART` / `VHEARTIN`,
    `Fx.INSIDE = 17`).
  - Nothing flies at the affected player's camera. The projectile's chunks are born outside the view and thrown
    outward only.

### 14. The floor is a designed seal, never a drawn decal

- **Why.**
  - The projectile's drawn frost-patch decal read as "a magic circle".
  - The orb's single additive disc was a flat cyan tint, and its clean ring a "hula hoop".
  - The aura's stacked dark disc was a black hole.
  - Hollow Purple's ground decals looked "drawn".
- **How.**
  - A see-through dark disc under fine light lines that move. Aura: smoke at LE -2 with 2-3 copies alive, two thin
    rims, a counter-turning filigree, a swirl at 250-310 deg/s, ripples, rim flames.
  - Orb: a navy disc at LE -1, a broken-arc rim on the range, a swirl and inward ripples.
  - A ring texture must be hollow, or it is a plate (explosion BUILD 27 / 33).
  - Ring `ZOffset` stays near the floor (0.6). A huge ZOffset paints the ring over a character's legs.

### 15. Borrow the material, design the shape

- **Why.** The aura's tilted halo ring was R6-AURA's signature ring and "reads as 'R6 in green'". The client's note on
  the explosion: "the vfx shouldnt just be copies".
- **How.** Take textures and numbers from the references. Make the silhouette, the motif and the timing your own: the
  aura's own beam crescents, the slash's rend, the orb's latitude lines. No more than about a third of the layers from
  any one reference (`SKILL.md` section 1).

### 16. Judge in motion, beside the references and the demos, before any score

- **Why.** Every demo's self-scores ran ahead of what a viewer saw:
  - the first aura was self-scored 66, 73 and "about 80", then called "HORRIBLE";
  - the explosion scored 90 on its own sheets and 56 beside LOVE-SKILL;
  - Hollow Purple's boards said 72-75 while the client saw 5/10.
  Stills hid flat billboards, decals, held white frames and camera stutter.
- **How.** `craft/self-review.md`:
  - a real-time film first;
  - then a side-by-side, in one recording where possible, with the closest demo and the closest reference at matched
    camera and scale;
  - light and dark backdrops;
  - then the per-category yes / no questions.
  "Would the client call this the same level as the Storm Eye?" (`craft/the-bar.md`) is argued from the film. A "no"
  means another round, not a score.

---

## Numbers that recur across the demos

| Thing | Value | Source |
|---|---|---|
| Body LE / Brightness | -0.5 to -1.75 / 4-10 | slash, explosion, orb |
| Thin core LE / Brightness | 1 / 5-8 | slash |
| Dark partner LE / Brightness / alpha | 0 / 0-1 / 0-0.3 | slash, explosion |
| Tiny sparks and dots | Size 0.1-0.4 (orb motes 0.16), Br 14-18 | aura, orb |
| Additive Brightness by Size (half-width) | ~15 to 6, 10 at 6-12, 5 at 12-25, 3 above | kit, all demos |
| Whiteout | 2-3 frames, 0.045-0.07 s, counted on film (scaled white cores and Bloom stretch it) | explosion, projectile, slash flash 0.07, Hollow Purple BUILD 8 |
| Dark step of a ramp | last 30-40 % of the life; embers on a sky end on the mid value | Hollow Purple BUILD 8 |
| Camera pan inside a shot | peak about 200 deg/s, rising and falling (unjudged) | Hollow Purple BUILD 8 |
| Hit-stop | 0.05-0.12 s (gameplay 0.05-0.09; Hollow Purple 0.07 / 0.10 / 0.12) | slash, projectile, Hollow Purple |
| Beam snap open / close | WidthIn 0.01-0.02 s / WidthOut 0.05-0.1 s | slash |
| Scrolling strips | TextureSpeed 5-9 on held lines | slash, explosion |
| Overlapping copies | rate x life about 2-3 | orb |
| Thrown pieces | Drag 3-9; gravity -14 to -38; rise +2 to +5 for curls and embers | slash, aura, explosion |
| Live particles at the top quality | aura 483, slash finisher hit 263, explosion 611, ultimate Verdict 1,084 | recipes, section 5 |

## Where to go next

| Need | Page |
|---|---|
| The level every effect reaches unprompted, its checklist, the delivery film | `craft/the-bar.md` |
| Which recipe for this request | `craft/choose-a-recipe.md` |
| The bar's own recipe (big domain aura, Storm Eye se5d) | `craft/recipes/storm-aura.md` |
| The six recipes | `craft/recipes/slash.md`, `craft/recipes/explosion.md`, `craft/recipes/aura.md`, `craft/recipes/orb.md`, `craft/recipes/projectile.md`, `craft/recipes/ultimate.md` |
| Every rejected look, its cause and fix | `craft/anti-patterns.md` |
| Cutscenes and multi-stage ultimates | `craft/cinematics.md` |
| The frames around a hit or release (world darkening, black figure, white second, speed as shape) | `craft/frame-devices.md` |
| Hand-keyed R6 fight animation (footwork, strike readability, the gameplay camera's blind side) | `craft/fight-animation.md` |
| How to judge before scoring | `craft/self-review.md` |
| The playable demos | `examples/README.md`, `examples/Demo<Name>.luau` |
