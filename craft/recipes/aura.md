# Recipe: aura (DEMO-AURA "Jadefire", worn spirit-flame aura, BUILD 20)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** the client: "the aura looks great" (after rejecting the first concept as "HORRIBLE"). Honest score after approval 75 (builder and lead agree). An approved look is not a finished effect.

**What the demo still lacks (do not treat it as the ceiling):**
- Motion and sparkle beside the nearest flame reference (STILL / NO SPARKLE beside LQ-SAIYAN: motion 2.61 vs 5.50, twinkle 8.3 % vs 23.2 %).
- The timed end is the weakest phase (a dull haze round the torso from +0.69 to +1.09 s).
- The surge whites out the wearer for two cells at 12 studs.
- Crescents thin at 24 studs and gone at 60; four wearers close together merge into one wall.
- Cost: 76 emitters and 62 beams per wearer. Full list: section 6.3.

Sources (all read-only): module `examples/DemoAura.luau` (1523 lines, the shipped final; line numbers below are
this file's), record `examples/DemoAura.md`, scorecard `evaluation/scorecards/DEMO-AURA.md` (rebuild on
top, the rejected "Verdant Crown" rounds below it), brief `lab:briefs/demo3_aura_rebuild.md`, `lab:LAB_STATE.md` (02:45 entry
and the "aura was rejected" section), `references/lessons-learned.md` L60, L62, L69, L70,
`categories/auras.md`, pair-metric files `lab:captures/demos/DEMO-AURA/d3x_*_metrics*.json`, boards
`d3x_rev0.jpg`, `d3x_rev4.jpg`, `d3x_show_rev2_*.jpg`, `d3x_lineup_v4_10_dark.jpg`,
`lab:captures/tests/PAIR/old_aura_vs_R6_close8.jpg`. Where the record and the module disagree, the module is quoted.

Verdicts: the client on the first aura (Verdant Crown, BUILD 10, self-scored 66 / 73 / "about 80"): **"im sorry but the
aura looks HORRIBLE, nothing like the auras in the studio place."** and **"remember you can use the textures extracted
from the place."** On the rebuild's v4 line-up boards (BUILD 20): **"the aura looks great"**. Honest score after
approval: 75 / 100 (builder and lead agree). An approved look is not a finished effect; section 7 lists what is
still weak.

---

## 0. The turnaround in one page (read this first)

The same use card, the same state machine (meter, last 3 s, surge, timed end, break, movement, viewer), the same
builder kit. Only the look was rebuilt, from zero, in one session. What separated "HORRIBLE" from "looks great":

| | Verdant Crown (rejected, BUILD 10) | Jadefire (approved, BUILD 20) |
|---|---|---|
| Material | opaque mid-green leaf shapes with hard edges and painted highlights: "a plastic headdress" | additive light everywhere; white / mint cores, colour only in the falloff; floor and body visible through it |
| Textures | code-made leaf / vine / rosette sheets on every hero layer | 19 catalogue textures of the reference place (`TX`, lines 89-110); zero code-made or uploaded |
| Where it sits | behind the head and shoulders (a backpiece) plus a rosette at the feet; nothing on the body (its change map over the body was black) | six tiers wrapping the body: skin on every limb, flame volume round it, floor disc, orbiting crescents, sparkle, light |
| Scales per frame | one (big leaves) | three in every frame: soft glows 4-9 studs wide, tongues / rims / ribbons 1-5 studs, dots and glints 0.1-0.4 studs |
| Motion | one outline held for seconds (motion 3.46 against SAIYAN's 6.89) | ~65 short tongues alive at once (lives 0.2-0.55 s), outline swapped 12 times a second, three crescents on three periods, a floor turning at 250-310 deg/s |
| Particle budget | 150-224 live | 483 live at quality 3 (`Kit.liveCurve`), 76 emitters + 62 beams |
| Brightness | cautious; no layer near the references' 15-60 | dots 14-18, glints 7-12, ripples 8, flame 1.5-3.4, cloud 9 at LE -1.5 |
| Near-white area (pair metric, close 8 beside R6) | 1.4 % against R6's 5.8 % (flag NO HOT CORES) | 5.5 % against R6's 4.3 % |
| Local contrast | 5.06 against R6's 3.43 = hard cut-out edges (L62) | 2.52 against 2.46 = soft light |
| Process | three rounds polishing the leaf idea; scored from sheets of the effect alone | five tiers each filmed beside the reference that does it best; pair metrics with a bare frame; a five-aura line-up after the first complete build and after every round |

The eight decisions a builder must copy (each is in section 1 or 6 with numbers):
1. **Light, not object.** Every layer a viewer looks at is LightEmission 1 (or a mild negative LE on a saturated
   tint); no opaque shapes, no painted highlights.
2. **Use the place's textures and start every layer from a reference layer's real numbers**, then tune by eye.
3. **The body is inside the effect.** Skin + volume + floor + orbit + sparkle in every steady frame.
4. **Three scales, constant restarts.** Many small short-lived sprites summing to a steady mass with a moving edge.
5. **Solve use constraints inside the genre's look** (see-through layers, front flames kept below the waist, torso at
   half light), never by moving the effect off the body or dimming it.
6. **Dark partners are few and mild.** -1.2 / -1.5 / -2 LightEmission, two or three copies alive; never -4 / -5 in
   green, never seven stacked copies.
7. **Borrow textures and numbers, never a reference's signature shape** (R6's diamond ring in green read as "R6 in
   green"; replaced by our own beam crescents).
8. **Show a line-up early.** The concept is judged beside the place's effects after the first complete build, before
   any polish. Being the odd one out caps the score at 70 whatever the parts add up to (rubric rule 5a).

---

## 1. What it is and why it reads high-end

A living spirit flame made of light with the wearer inside it: white / pale mint cores, a jade-emerald flame body,
deep emerald only as grounding on the floor. Worn up to 45 s while a meter drains; others must pick the wearer out
at 30-60 studs; the wearer plays from about 10 studs behind the shoulder. No hit area.

The decisions that make it read high-end, in builder terms:
1. **The flame is ~160 tongue sprites per second, not one sprite.** Four tongue emitters share one single-image
   tongue texture (8133845150): Tongues 52/s in front (ZOffset +0.7, low), TonguesBack 56/s behind (ZOffset -0.9,
   tall), TonguesHot 26/s pale (Br 3.4), Lick 26/s leaping past the outline; all `VelocityParallel`, Rotation 90, lives
   0.2-0.55 s, Speed 9-40, upward Accel 30-64, Drag 5-6 (lines 325-360). About 65 are alive at once; their sum holds a
   steady brightness while the edge changes every frame.
2. **A flickering silhouette sprite carries the far read.** One 2x2 "flame outline" flipbook (116213970344441,
   FlipMode Random) at Size 4.25 -> 4.95 (half-width, so 8.5-9.9 studs tall), life 0.15-0.21 s, 12 per second,
   `FacingCameraWorldUp`, plus a pale "Flare" copy 4 per second at life 0.08-0.12 (lines 389-401). This is SAIYAN's
   method recoloured; it is what makes the flame read as one shape at 22-60 studs.
3. **Light on the limbs themselves.** 40 Beams lie flat on the four faces of each limb (`FaceCamera` off,
   attachments built with `CFrame.fromMatrix` so Z is the face normal), scrolling a strand texture (1246346065)
   upward at TextureSpeed 1.1, brightest at the bottom of each part and gone above it; 16 Beams of steam rise past
   the top edge of each limb's front and back face (lines 196-266). The torso gets Brightness 1.2 instead of 1.9 and
   no steam so the shirt and face read.
4. **A floor of fine line work, not a decal.** A see-through deep-emerald disc (smoke 7216852031 at LE -2, only
   ~2.4 copies alive), a wide emerald pool, two thin rims at 3.5 and ~3.0 studs, a counter-turning filigree seal, an
   outer ring of sparkling arcs, a swirl spinning 250-310 deg/s, ripples, 60/s flames licking up from the rim, and at
   a full meter flame spikes shooting out along the ground to about 6 studs (lines 427-493).
5. **Our own orbit design: three beam crescents.** Each is a half circle drawn by one Beam (CurveSize 4/3 r, 24
   segments, FaceCamera) on a carrier spun round the vertical at its own rate (2.3, -1.6, 2.9 rad/s), at knee, chest
   and crown height, tilted 7-20 deg, with a hard glint at the leading head and glitter shed behind it (lines
   499-559, 1024-1028, 1244-1250). The crescent count is the meter readout (3 / 2 / 1).
6. **Sparkle at the smallest scale, bright.** Embers 60/s at Brightness 18, leaping spindle sparks 30/s at 14 under
   gravity -38, thin fast lines, twinkles, pops, and dust shed from the crescent heads and motes at 14-16 (lines
   544-629).
7. **Mild, few dark partners.** BodyPuff LE -1.2 Br 8, Cloud LE -1.5 Br 9, floor Shade LE -2 Br 2.2: saturation
   that survives a bright sky, without the black blots that -4 / -5 and stacked copies made.
8. **Emerald authored at hue 140-146** because additive green drifts toward aqua on a bright sky (palette comment,
   lines 116-121).

---

## 2. Final layer stack, exact

Conventions: `Size` is the particle's HALF-width in studs; tuples `{t, v, env}` give a keypoint with envelope; `LE`
= LightEmission; LightInfluence is 0 on every layer (kit default, `Kit.emitter` line 250); `Locked` = LockedToPart
(the module's `loopE` defaults it to true, line 164). Tier = quality level at which a layer first plays (`Kit.tierScale
= {0.45, 0.7, 1}` multiplies rates). `StartAt` = seconds after `start()` when the layer switches on (the module
staggers layers itself because `Kit.loop` ignores `Delay` on loop layers). `flat()` (lines 169-175) = Orientation
`VelocityPerpendicular`, Speed 0.01, Direction Top, Locked: a sprite lying on the floor.

Template geometry (relative to the HumanoidRootPart): `FLOOR_Y = -3.0`, `HEAD_Y = 2.3`, `DISC_R = 3.5` (lines
123-126). Every part / attachment tagged `Ground` is moved to the wearer's real floor (raycast) at start; `Head`
attachments to the real head height (lines 954-970).

### 2.1 Textures (lines 89-110; all catalogue ids of the reference place)

| Key | Id | What it is | Layout | Place effect it came from |
|---|---|---|---|---|
| strands | 1246346065 | bright braided vertical strands (beam strip) | strip | AQUA-AURA |
| steam | 107728113301604 | wide tile of vertical wavy streaks | strip | R6-AURA |
| tongue | 8133845150 | one pointed flame tongue; **opaque black background: LE 1 only** | single | LQ-SAIYAN |
| crackle | 17006181290 | thin jagged energy streaks | 4x4 | LQ-SAIYAN, CARNAGE |
| outline | 116213970344441 | hollow flame outline | 2x2 | LQ-SAIYAN |
| puff | 13013256540 | white wispy puffs | 4x4 | KING-AURA, LQ-SAIYAN |
| wisp | 135579750139927 | grey wisps that dissolve | 4x4 | KING-AURA |
| blob | 100867778640864 | white flame-like blobs | 4x4 | AQUA-PART |
| smoke | 7216852031 | textured dark smoke puff | single | R6-AURA, ORB, CARNAGE |
| glow | 6673021984 | wide soft glow | single | JOYBOY, CARNAGE, MONARCH |
| ring | 16877946118 | clean bright thin ring (drawn at 0.65 of the sprite's half-width) | single | LQ-FLAMECROWN |
| seal | 71046177668087 | ornate filigree ring | single | LQ-FLAMECROWN |
| arcRing | 133073163609304 | ring made of sparkling arcs | single | LQ-FLAMECROWN |
| swirl | 13367229656 | two-crescent swirl | single | KING-AURA, ARZIE |
| ripple | 16877839414 | ring outlines growing | 4x4 | KING-AURA |
| dot | 8030760338 | small bright dot | single | R6-AURA |
| spindle | 106048361727685 | thin pointed spindle with a bright core | single | GALACTIC-AURA, AQUA-PART |
| sparkle | 89272816038619 | four-point sparkles | 4x4 | GALACTIC-AURA |
| glint | 73245886600206 | four-point glint | single | KING-AURA |

Note: `categories/auras.md` labels 17006181290 "pointed flame tongues" and 8133845150 "thin vertical streak shards";
the module (which was filmed) uses 8133845150 as the tongue and 17006181290 as crackle. Look at the contact sheet
before trusting either label. Recipe origins over the 45 steady layer kinds: SAIYAN 8, GALACTIC 7, R6 5, KING 5,
FLAMECROWN 4, own 16; largest share from one reference 18 %.

### 2.2 Palette (lines 116-121)
white `#f4fff6`, mint `#c2ffd2`, jade `#35ee7e`, emerald `#10c458`, deep `#078a42`, teal `#04443a`, ink `#021c18`,
ash `#9cc4ba`, ashDeep `#3f6a62`. Off-palette: Cloud `#58f59a -> #1ec870`, floor Shade `#0c8a50 -> #06553c`, light
`#45ff8c`, surge light `#c8ffe4`, ending colour sequence `#dcefe9 -> ash -> ashDeep` (line 906).

### 2.3 Tier 1, SKIN (anticipation layer: first on at 0.00-0.15 s; lines 181-321)

Skin cells: one invisible carrier per body part (`CELLS`, lines 181-193: Torso, Hips, Head, upper / lower arms and
legs; R6 names as fallback), welded to its limb and resized to the limb at start (`fitCell`). Each non-head cell gets
two attachments per face (F, B, L, R): `a0` at the bottom edge, `a1` at the top edge plus `Over` (0.4 on limbs, 0.55
on the torso), 0.035 studs off the surface, X along the limb, Z = face normal (lines 203-212). Beam width = face width
x `WK` + `WAdd` (line 215).

| Layer | Class / count | Key numbers (module) | Lines |
|---|---|---|---|
| **Vein** | Beam, 4 per cell x 10 cells = 40 | strands, Wrap, TextureLength 1.6, TextureSpeed 1.1; Color white@0 -> jade@0.3 -> emerald@1; Transparency {0,1},{0.06,0.1 (torso 0.45)},{0.25,0.55 (torso 0.75)},{0.5,0.88},{1,1} (bright at the bottom of each part, gone by mid-height); LE 0.45; Brightness 1.9 (torso and hips 1.2); Segments 6; ZOffset 0.02; width = face x 1.15 + 0.15; WidthIn 0.25, WidthOut 0.3; Tier = the cell's tier (1 on torso, upper arms, upper legs; 2 on hips, lower limbs) | 242-251 |
| **Steam** | Beam, F and B faces of the 8 limb cells = 16 | steam strip, Wrap, TextureLength 0.6, TextureSpeed 0.55; Color mint -> emerald; Transparency {0,1},{0.12,0.62},{0.6,0.85},{1,1}; LE 1; Br 1.0; ZOffset 0.05; width = face x 1.55 + 0.35, Width1 x 1.25 (flares out at the top); Tier 2; none on torso / hips | 252-265 |
| **SkinWisp** | Emitter per cell (11) | wisp 4x4 OneShot; Box Surface, Direction Top; Life 0.35-0.6; Rate 7 (head 5); Speed 2.5-5; Spread 20; Rotation -20..20; Size {0,0.25},{0.5,0.75},{1,1.0}; Transparency {0,1},{0.2,0.3},{1,1}; white -> jade@0.4 -> emerald; LE 0.5; Br 1.6; ZOffset 0.35; Tier 3 (head 2); Locked; StartAt 0.05 | 269-275 |
| **SkinSpark** | Emitter per cell (11) | sparkle 4x4 OneShot; Box Surface; Life 0.3-0.5; Rate 3; Speed 0.2; Size {0,0},{0.5,0.42,0.12},{1,0}; Transparency 0; white -> mint; LE 1; **Br 10**; ZOffset 0.4; Tier 2; StartAt 0.1 | 277-282 |
| **EyeGlint** | Emitter x2 (attachment per eye at +-0.19 x head width, 0.1 up, just in front of the face) | glint; Rate 9; Life 0.14-0.26; RotSpeed -90..90; Size {0,0.22},{0.4,0.4,0.1},{1,0.12}; Transparency {0,0.2},{0.3,0},{1,1}; white -> mint; LE 1; Br 7; ZOffset 0.5; Tier 1 | 287-291 |
| **EyeFlame** | Emitter x2 | wisp 4x4; Rate 9; not locked; Life 0.3-0.5; Speed 2-4; Accel (0,6,0); Spread 14; Size {0,0.18},{0.5,0.5},{1,0.7}; Transparency {0,0.6},{0.2,0.1},{1,1}; white -> jade -> emerald; LE 1; Br 4; ZOffset 0.45; Tier 2 | 292-297 |
| **SkinRim** | Highlight on the character | DepthMode Occluded; Fill jade at transparency 0.97, Outline mint at 0.25; tweened in over 0.3 s at start; Quad In fade-out 0.5 s on Stop | 310-321, 1158-1162, 1323-1331 |

### 2.4 Tier 2, VOLUME (build layer: core 0.18 s, flame 0.28-0.36 s, outline 0.40 s, cloud 0.45 s; lines 323-424)

Carriers: `FlameBase` = Box 2.7 x 0.4 x 1.9 at the floor +0.3 (ground-fitted), `LickBox` = 3.1 x 2.6 x 1.4 at y
+0.2, z +0.25; attachments `Heart` (0, 0.45, 0), `Spine` (0, floor+1.5, 0.45 = behind), `OutlineAt` (floor + 3.9;
its height follows the outline's size, `Footed` 0.86), `Crown` (head + 0.2). Shared tongue spec `tongueBase` (lines
325-328): tongue texture, `VelocityParallel`, Box Volume, Direction Top, Life 0.3-0.55, Speed 15-28, Accel (0,64,0),
Drag 5, Spread 13x13, Rotation 90.

| Layer | Role | Numbers | Lines |
|---|---|---|---|
| **Tongues** | low flames IN FRONT of the legs, die at the waist | Rate 52; Speed 9-17; Accel (0,34,0); Size {0,0},{0.18,1.45,0.35},{0.65,0.95,0.25},{1,0}; Transparency {0,1},{0.1,0.3},{0.6,0.5},{1,1}; jade -> emerald@0.5 -> deep; LE 1; Br 1.5; **ZOffset +0.7**; Tier 1; StartAt 0.28 | 330-336 |
| **TonguesBack** | the tall mass BEHIND the body | Rate 56; Speed 19-34; Spread 17x17; Size {0,0},{0.18,1.95,0.5},{0.65,1.25,0.35},{1,0}; Transparency {0,1},{0.1,0.2},{0.6,0.45},{1,1}; jade -> emerald@0.4 -> deep; LE 1; Br 2.1; **ZOffset -0.9**; Tier 1; StartAt 0.28 | 338-343 |
| **Lick** | single tall tongues leaping past the outline from waist and shoulders | LickBox, Box **Surface**; Rate 26; Life 0.2-0.36; Speed 22-40; Accel (0,30,0); Drag 6; Spread 26x26; Size {0,0},{0.2,1.7,0.6},{0.6,1.0,0.4},{1,0}; Transparency {0,1},{0.1,0.05},{0.55,0.3},{1,1}; mint -> jade@0.35 -> emerald; LE 1; Br 2.6; ZOffset -0.6; Tier 1; StartAt 0.36 | 346-353 |
| **TonguesHot** | the same tongues as pale light | Rate 26; Spread 9x9; Size {0,0},{0.2,0.95,0.25},{0.6,0.55,0.2},{1,0}; Transparency {0,1},{0.1,0.05},{0.5,0.3},{1,1}; white -> mint@0.4 -> jade; LE 1; Br 3.4; ZOffset -0.35; Tier 1; StartAt 0.3 | 355-360 |
| **Crackle** | thin jagged streaks shooting up | crackle 4x4 OneShot; Rate 24; Life 0.2-0.4; Speed 18-34; Size {0,0},{0.25,1.3,0.4},{1,0.15}; Transparency {0,1},{0.1,0},{0.7,0.2},{1,1}; white -> mint; LE 1; Br 5; ZOffset -0.2; Tier 2; group `core` | 362-367 |
| **BodyPuff** | saturated mass hugging legs and torso (the dark partner of the flame) | puff 4x4 OneShot; Box Volume on FlameBase; Rate 34; Life 0.3-0.55; Speed 7-13; Accel (0,42,0); Spread 12; Rotation -25..25; Size {0,0.5},{0.35,2.4,0.3},{1,3.4,0.4}; Transparency {0,1},{0.12,0.1},{0.55,0.35},{1,1}; jade -> emerald@0.4 -> deep; **LE -1.2, Br 8**; ZOffset -0.7; Tier 1 (started from SAIYAN's LE -5 Br 60) | 369-375 |
| **Core** | white-hot column behind the spine | blob 4x4 OneShot on `Spine`; Rate 24; Life 0.35-0.5; Speed 8-13; Spread 6; Rotation -12..12; Size {0,0.5},{0.4,1.9,0.3},{1,0.6}; Transparency {0,1},{0.15,0.05},{0.6,0.3},{1,1}; white -> mint@0.6 -> jade; LE 1; Br 6; ZOffset -0.35; Tier 1; StartAt 0.18 | 380-385 |
| **Outline** | the flame's silhouette, never the same twice | outline 2x2 **Random**; `FacingCameraWorldUp`; Rate 12; Life 0.15-0.21; Rotation -5..5; Size {0,4.25,0.35},{1,4.95,0.45}; Transparency {0,1},{0.3,0.2},{0.7,0.28},{1,1}; jade -> emerald; LE 0.4; Br 2.6; ZOffset -0.4; Tier 1; StartAt 0.4 (SAIYAN: size 4.9, life 0.2, rate 10, LE 0.5, Br 5) | 387-394 |
| **Flare** | one outline frame burns pale for ~0.1 s now and then: the whole flame flickers | same texture; Rate 4; Life 0.08-0.12; Rotation -6..6; Size {0,4.25,0.4},{1,4.95,0.4}; Transparency {0,0.35},{1,1}; white -> mint; LE 1; Br 3.2; ZOffset -0.45; Tier 2; StartAt 0.5 | 396-401 |
| **Cloud** | saturated jade cloud behind: the far-read mass | smoke on `Heart`; Rate 7; Life 1.3-1.6; Speed 0.6-1.4; Rotation -180..180, RotSpeed -30..30; Size {0,2.2},{0.5,4.2},{1,5.0}; Transparency {0,1},{0.2,0.5},{0.7,0.7},{1,1}; `#58f59a -> #1ec870`; **LE -1.5, Br 9**; **ZOffset -2.4**; Tier 1; StartAt 0.45 (started from R6's LE -4 Br 20) | 403-410 |
| **Glow** | soft glow behind | glow; Rate 1.6; Life 1.5-1.8; Size {0,5.2},{1,6.2}; Transparency {0,1},{0.3,0.74},{0.7,0.74},{1,1}; jade; LE 1; Br 1.5; ZOffset -3; Tier 2 | 411-415 |
| **TopWisps** | wisps tearing off above the head, trailing when running | wisp 4x4 on `Crown`; not locked; Rate 10; Life 0.5-0.8; Speed 6-12; Accel (0,14,0); Drag 5; Spread 24; Rotation -30..30; Size {0,0.6},{0.5,1.7,0.3},{1,2.3}; Transparency {0,1},{0.2,0.25},{0.6,0.6},{1,1}; mint -> jade -> emerald; LE 1; Br 2.2; ZOffset -0.2; Tier 2; StartAt 0.5 | 417-424 |

Depth ladder of the volume (ZOffset): Tongues +0.7 (in front, low) / Crackle -0.2 / TonguesHot and Core -0.35 /
Outline -0.4 / Flare -0.45 / Lick -0.6 / BodyPuff -0.7 / TonguesBack -0.9 / Cloud -2.4 / Glow -3.

### 2.5 Tier 3, FLOOR (lines 427-493; starts 0.50-0.80 s)
`Floor` attachment at floor + 0.07, ground-fitted. Radii below are where the ring is drawn, not the sprite size.

| Layer | Numbers | Lines |
|---|---|---|
| **Shade** (see-through deep emerald disc) | flat smoke; Rate **1.3**, Life 1.7-2.0 (2-3 copies alive; Rate 4 = seven copies = black hole); Rotation random, RotSpeed -24..24; Size {0,3.4},{0.3,5.0},{1,5.39}; Transparency {0,1},{0.25,0.3},{0.75,0.3},{1,1}; `#0c8a50 -> #06553c`; **LE -2, Br 2.2**; ZOffset -0.02; Tier 1; StartAt 0.5 | 428-434 |
| **Pool** (emerald light pool) | flat glow; Rate 1.4; Life 2-2.3; Size {0,8.05},{1,8.75}; Transparency {0,1},{0.3,0.5},{0.7,0.5},{1,1}; emerald; LE 1; Br 2; ZOffset -0.01; Tier 1 (moved to tier 1 after approval: "without it the disc is only its shade") | 435-439 |
| **Rim** | flat thin ring; Rate 3; Life 1.4; Size {0,5.29},{1,5.50} (ring at ~3.5 studs); Transparency {0,1},{0.2,0.05},{0.8,0.05},{1,1}; mint -> jade; LE 1; Br 1.3; ZOffset 0.02; Tier 1 | 440-445 |
| **RimFine** | flat thin ring; Rate 3; Life 1.4; Size {0,4.55},{1,4.66} (ring at ~3.0); Transparency {0,1},{0.2,0.35},{0.8,0.35},{1,1}; jade -> emerald; LE 1; Br 1.2; Tier 2 | 447-451 |
| **Swirl** | flat swirl; Rate 6; Life 0.8-1.0; Rotation random; **RotSpeed 250-310**; Size {0,2.2},{0.4,3.6},{1,4.0}; Transparency {0,1},{0.25,0.2},{0.7,0.4},{1,1}; mint -> emerald; LE 1; Br 5; ZOffset 0.01; Tier 1; group `floorfx` | 452-456 |
| **Ripple** | flat ripple 4x4 OneShot; Rate 3; Life 0.75-0.9; Size {0,1.2},{1,5.6}; Transparency {0,1},{0.15,0.15},{0.7,0.5},{1,1}; white -> jade; LE 1; **Br 8**; ZOffset 0.015; Tier 2 | 457-462 |
| **Seal** (slow counter-turn) | flat seal; Rate 0.6; Life 3.2; Rotation 0; **RotSpeed -38**; Size 3.29 constant; Transparency {0,1},{0.12,0.1},{0.88,0.1},{1,1}; mint -> jade; LE 1; **Br 7**; ZOffset 0.012; Tier 2 | 463-467 |
| **Outer** (ring of sparkling arcs) | flat arcRing; Rate 1.2; Life 1.6-1.8; RotSpeed 46; Size {0,4.55},{1,4.97}; Transparency {0,1},{0.3,0.3},{0.7,0.3},{1,1}; mint -> jade; LE 1; Br 4; ZOffset 0.018; Tier 2 | 469-473 |
| **RimFlame** | carrier 7 x 0.2 x 7 at floor + 0.15; **Disc Surface, ShapePartial 0.86** (a ring); tongue, VelocityParallel; Rate 60; Life 0.28-0.5; Speed 5-11; Accel (0,10,0); Drag 3; Spread 10x10; Size {0,0},{0.25,1.0,0.3},{1,0.1}; Transparency {0,1},{0.12,0.1},{0.6,0.35},{1,1}; white -> jade -> emerald; LE 1; Br 3; Tier 2 | 475-482 |
| **Spikes** (full meter only, group `ring3`) | carrier 7.21 x 0.1 x 7.21 at floor + 0.16; **Shape Sphere, Surface, Outward** on a flat part = radial, flat on the ground; tongue, VelocityParallel; Rate 44; Life 0.2-0.34; Speed 11-19; Drag 5; Size {0,0},{0.2,1.25,0.4},{1,0}; Transparency {0,1},{0.1,0},{0.6,0.25},{1,1}; white -> mint@0.3 -> emerald; LE 1; Br 3.4; Tier 2; StartAt 0.8 | 486-493 |

Floor ZOffset stack: Shade -0.02 < Pool -0.01 < Swirl 0.01 < Seal 0.012 < Ripple 0.015 < Outer 0.018 < Rim / RimFine
0.02 (IgniteRing / CloseRim 0.03): distinct steps, no coplanar flicker.

### 2.6 Tier 4, ORBIT (lines 499-591; crescents open at 0.80 / 0.95 / 1.10 s)

`crescentDefs` (line 500-504): name, height, radius r, tilt, turn sign, StartAt, head width.

| Crescent | Height (root-relative) | r | Tilt (X, Z deg) | Spin w (rad/s, lines 1028) | Period | StartAt | Head width |
|---|---|---|---|---|---|---|---|
| Ring1 (chest) | +0.35 | 2.55 | 16, 8 | +2.3 | 2.73 s | 0.80 | 0.62 |
| Ring2 (knee) | -1.45 | 3.05 | -10, -7 | -1.6 | 3.93 s | 0.95 | 0.72 |
| Ring3 (crown, full meter only) | head + 0.55 | 1.65 | 20, -11 | +2.9 | 2.17 s | 1.10 | 0.50 |

Construction (lines 509-537): a 0.3-stud free carrier per crescent (not welded; `start()` sets its CFrame every
rendered frame: root position x yaw `a + clock x w`, line 1249). Tail attachment at `-r x turn` with its X axis
pointing +Z, head attachment at `+r x turn` with X pointing -Z; `CurveSize0 = CurveSize1 = 4/3 r`, Segments 24,
FaceCamera on: one Beam draws a half circle bulging toward +Z.

| Layer | Numbers | Lines |
|---|---|---|
| **Crescent** (ribbon) | strands, Wrap, TextureLength 2.6, **TextureSpeed 1.7** (flows tail to head); Color emerald@0 -> jade@0.55 -> mint@1; Transparency {0,1},{0.18,0.6},{0.6,0.2},{0.95,0},{1,0.6} (thin tail, bright head); LE 1; Br 3.2; Width0 0.1 -> Width1 = head width; Tier 1. Opened by a 0.3 s Quad Out width tween, closed by 0.2 s | 527-531, 1112 |
| **CrescentCore** (white-hot line) | no texture; jade -> mint@0.6 -> white; Transparency {0,1},{0.35,0.7},{0.85,0.05},{1,0}; Br 5; ZOffset 0.02; Width0 0.02 -> head width x 0.24; Tier 2 | 533-537 |
| **CrescentHead** (leading glint) | glint on the head attachment; Rate 14; Life 0.14-0.24; RotSpeed -200..200; Size {0, head x 0.95},{1,0.1}; Transparency {0,0},{1,1}; white -> mint; LE 1; Br 8; ZOffset 0.3; Tier 1 | 539-543 |
| **CrescentDust** | dot; not locked, **VelInherit 0.2** (dust keeps a share of the head's speed and swirls round); Rate 26; Life 0.45-0.85; Speed 0.3-1.4; Spread 180; Accel (0,4,0); Drag 1.2; Size {0,0.15},{0.5,0.09},{1,0}; Transparency {0,0},{0.7,0.2},{1,1}; white -> mint -> jade; LE 1; **Br 14**; Tier 2 | 544-549 |
| **RingClose** (manual Emit 1 when a crescent leaves) | flat thin ring on the crescent's tilted plane; Life 0.34; RotSpeed 260; Size {0, r/0.65},{1,0.25} (from the ribbon's radius into the body); Transparency {0,0.1},{0.7,0.1},{1,1}; white -> mint; Br 7 | 552-558, 1139-1144, 1311-1314 |
| **Motes** x2 | free carriers on tilted orbits: r 2.95 / 3.3, w 3.7 / -2.75 rad/s (periods 1.70 / 2.28 s), tilts (28, 16) / (-22, -34) deg, at y +0.4; on from 1.1 s while the meter is above 1/3 | 561-585, 1029-1036, 1253-1258 |
| MoteTrail | Trail, no texture, Life 0.42, Width {0,1},{1,0}, white -> mint -> emerald, Transparency {0,0.05},{0.6,0.5},{1,1}, LE 1, Br 5, FaceCamera, Tier 2 (attachments 0.22 apart) | 567-571 |
| MoteGlint | glint, Rate 12, Life 0.18-0.28, Size {0,0.55},{1,0.1}, Br 8, Tier 2 | 573-577 |
| MoteDust | dot, not locked, VelInherit 0.3, Rate 34, Life 0.5-0.95, Size {0,0.16},{0.5,0.1},{1,0}, Br 16, Tier 2 | 579-584 |
| **Pulse** | thin ring behind the chest (camera-facing); Rate 0.77 (one per 1.3 s); Life 1.3; Size {0,1.1},{1,3.9}; Transparency {0,1},{0.15,0.5},{1,1}; white -> jade; Br 3; ZOffset -1.2; Tier 3 | 587-591 |

### 2.7 Tier 5, SPARKLE (lines 594-641; on at 0.50-0.60 s)
Carriers: `EmberDisc` 5.95 x 0.2 x 5.95 at floor + 0.2 (ground-fitted); `TwinkleBox` 5.2 x 6.6 x 5.2 at y +0.5.

| Layer | Numbers | Lines |
|---|---|---|
| **Embers** | dot; Disc Volume, Top; not locked; Rate **60**; Life 0.8-1.5; Speed 4-10; Accel (0,4,0); Drag 0.6; Spread 16; Size {0,0.2,0.06},{0.6,0.14,0.04},{1,0}; Transparency {0,0},{0.8,0.1},{1,1}; mint -> jade -> emerald; LE 1; **Br 18**; Tier 1 | 595-600 |
| **Lines** | spindle, VelocityParallel; Disc Volume; Rate 16; Life 0.35-0.55; Speed 13-20; Drag 3; Spread 5; Size {0,0.08},{0.5,0.32},{1,0.05}; Transparency {0,1},{0.15,0},{0.7,0.2},{1,1}; white -> mint; Br 8; Tier 2 | 601-607 |
| **Leap** (sparks that leap and fall back) | spindle, VelocityParallel; not locked; Rate 30; Life 0.4-0.7; Speed 11-19; **Accel (0,-38,0)**; Spread 34; Size {0,0.1},{0.2,0.36,0.08},{1,0.06}; Transparency {0,0},{0.75,0.1},{1,1}; white -> mint -> jade; Br 14; Tier 1 | 609-615 |
| **Pop** (hard glints in the flame) | glint; Box Volume in TwinkleBox; Rate 5; Life 0.09-0.15; Size {0,0.3},{0.35,1.5,0.5},{1,0.2}; Transparency {0,0},{1,0.5}; Br 9; ZOffset 0.8; Tier 2 | 618-623 |
| **Twinkle** | sparkle 4x4 OneShot; Box Volume; Rate 30; Life 0.45-0.8; Speed 0.2-0.8; Size {0,0},{0.5,0.7,0.2},{1,0}; Transparency 0; Br 12; ZOffset 0.5; Tier 3 | 624-629 |
| **Ash** (last 3 s only) | dot; Box Volume, Direction **Bottom**; not locked; Rate 18; Life 0.8-1.2; Speed 0.5-2; Accel (0,-9,0); Size {0,0.11},{1,0.03}; ash -> ashDeep; LE 0.5; Br 3; Tier 1 | 631-636 |
| **Sputter** (last 3 s only) | glint on Heart; Rate 2.6; Life 0.1-0.16; Size {0,0.6},{0.3,1.9},{1,0.3}; white -> ash; Br 5; ZOffset 0.8; Tier 1 | 637-641 |

### 2.8 Tier 6, LIGHT (line 644)
One PointLight on `Heart`: `#45ff8c`, Range 10, Peak 1.1 (x meter factor `glow` 0.65-1.0; x0.4 x gutter in the last
3 s), In 0.5, Out 0.35, Delay 0.2, Loop. One small light per wearer, range 10 (the first aura's round 1 showed four
wearers' lights turning the whole floor between them green; keep lights small and few).

### 2.9 One-shots: start-up, timed end, surge, break (lines 648-763)

| Phase | Layer | Numbers | Lines |
|---|---|---|---|
| start-up | IgniteCore | blob 4x4 on Spine; Count 9 over 0.1 s at Delay 0.18; Life 0.3-0.42; Speed 14-26; Size {0,0.5},{0.35,2.1},{1,0.5}; white -> mint; Br 7; ZOffset 0.4 | 648-653 |
| start-up | IgniteGlint | glint on Heart; Count 1 at 0.2; Life 0.3; Size {0,0.6},{0.22,4.2},{1,0.4}; Br 9; ZOffset 1 | 654-658 |
| start-up | IgniteRing | flat ring; Count 1 at 0.5; Life 0.45; Size {0,0.4},{0.6,6.65},{1,7.35}; white -> jade; Br 4; ZOffset 0.03 | 659-663 |
| timed end | CloseRim | flat ring, Outro; Life 0.46; Size 5.39 -> 0.2 (the rim closes onto the feet); mint -> white; Br 4 | 666-670 |
| timed end | CloseShade | flat smoke, Outro; Life 0.5; Size 5.25 -> 0.4; LE -2, Br 2.2 (emerald after approval; it had read as a black disc) | 671-675 |
| timed end | CloseGlint | glint at the feet; Outro, Delay 0.4; Life 0.3; Size {0,0.1},{0.3,1.7},{1,0}; Br 9 | 677-681 |
| timed end | LastWisp | wisp 4x4; Count 3 at 0.44; Life 0.55-0.75; Speed 4-7; Size 0.5 -> 1.5; LE 0.8; Br 2 | 682-687 |
| surge (template -SURGE) | SurgeColumn | tongue, Box Volume; Count 30 over 0.1 s; Life 0.28-0.45; Speed 28-46; Accel (0,40,0); Drag 5; Size {0,0},{0.2,2.1,0.5},{1,0}; white -> mint -> jade; Br 8; ZOffset 1 | 698-703 |
| surge | SurgeLines | spindle; Count 14 over 0.08 s; Speed 30-44; Size peak 0.42; Br 10; Tier 2 | 704-709 |
| surge | SurgeRipple | flat ripple 4x4; Count 2; Life 0.36-0.44; Size 1.4 -> 6.48; Br 9 | 711-715 |
| surge | SurgeFlash | glint at y 3.45; Count 1; Life 0.24; Size {0,1},{0.25,5.2},{1,0.5}; Br 10; ZOffset 1.2 | 717-721 |
| surge | SurgeLight | `#c8ffe4`, Range 16, Peak 4.5, In 0.03, Hold 0.05, Out 0.3, Tier 2 | 722 |
| break (template -BREAK) | SnuffSmoke | smoke; Count 8; Life 0.6-0.95; Speed 2-6; Spread 180; Drag 3; Size 1.3 -> 3.6; teal -> ink; **LE -3, Br 1.2** | 732-737 |
| break | Shards | wisp 4x4 Random; Count 9; Sphere Surface; Speed 7-13; Accel (0,-36,0); RotSpeed -320..320; Size 1.1 -> 0.5; ash; LE 0.4; Br 2 | 738-744 |
| break | DeadEmbers | dot; Count 24; Speed 3-9; Accel (0,-30,0); ash; Br 3; Tier 2 | 745-749 |
| break | RimGone / ShadeGone | flat ring 0.22 s growing 5.39 -> 6.3 in ash; flat smoke 0.55 s, LE -6, Br 0.5, teal -> ink | 751-760 |

Budget, quality 3 (rate x mean life, my arithmetic; the module's `Kit.liveCurve` says 483): volume ~117 live,
floor ~61, orbit ~115 (crescent and mote dust alone ~100), sparkle ~112 (embers ~69), skin ~57. Instances: 76
emitters, 62 beams, 2 trails, 1 light, 1 Highlight; 285 instances per start.

---

## 3. Timing and motion curves

### 3.1 Cue table (start-up "in layers", record line 100 and the StartAt attributes)

| t (s) | What switches on |
|---|---|
| 0.00 | SkinRim Highlight tweens in over 0.3 s; Veins and Steam (Kit loop beams, WidthIn 0.25-0.3) |
| 0.05 / 0.10 / 0.15 | SkinWisp / SkinSpark, EyeGlint / EyeFlame |
| 0.18 | Core column; IgniteCore burst (9 blobs over 0.1 s) |
| 0.20 | IgniteGlint (one 4.2-stud glint at the chest); light starts its 0.5 s fade-in |
| 0.28 | Tongues, TonguesBack, BodyPuff |
| 0.30 | TonguesHot, Crackle |
| 0.36 | Lick |
| 0.40 | Outline (the flame now has a silhouette) |
| 0.45 | Cloud, Glow |
| 0.50 | Floor Shade; Flare; TopWisps; Embers, Lines; IgniteRing pops outward to ~4.8 studs (ring at 0.65 x 7.35) |
| 0.55-0.80 | Pool 0.55, Leap 0.55, Rim 0.60, RimFine 0.62, Swirl 0.65, Pop and Twinkle 0.60, Ripple and Seal 0.70, Outer and RimFlame 0.75, Spikes 0.80 |
| 0.80 / 0.95 / 1.10 | crescents 1 / 2 / 3 open (0.3 s Quad Out width tween); Pulse 0.90; motes 1.10 |
| ~1.2-1.3 | steady (record: "steady by 1.3 s") |

Order rule (it matches the references: GALACTIC skin 0.15, core 0.55, floor 1.6 s; R6 ~0.4 / ~1.0 s): skin first,
core second, flame, outline, floor, orbit last. Nothing pops on together; each group arrives within ~0.05-0.15 s of
the next.

### 3.2 Steady-state motion (all continuous; no global beat)
- Flame tongues: Speed 9-40 against Accel 30-64 and Drag 5-6, Rotation 90 with `VelocityParallel` (the tongue points
  along its velocity). Size curves rise in the first 18-20 % of life to a peak, shrink by 60-65 %, end at 0: each
  tongue swells fast and tapers. Transparency in at 10 %, holds, out at the end.
- Outline: 12 swaps per second, FlipMode Random, size growing 4.25 -> 4.95 in its 0.15-0.21 s life.
- Crescents: three periods 2.17 / 2.73 / 3.93 s, the knee one counter-rotating; ribbon texture flows 1.7 per second
  tail to head; the leading glint re-emits 14 per second.
- Floor: Swirl 250-310 deg/s, Seal -38 deg/s (counter), Outer +46 deg/s, Shade -24..24 deg/s; ripples every 1/3 s.
- Sparkle: embers rise slowly (Speed 4-10, Drag 0.6) for 0.8-1.5 s; Leap sparks arc up and fall under -38 in
  0.4-0.7 s; pops last 0.09-0.15 s.
- No period: lifetimes are all different (0.08 to 3.2 s) and the three crescent periods share no small common
  multiple.

### 3.3 Reactions (`factors`, lines 912-929; per-frame logic lines 1194-1259)

| Input | Exact behaviour |
|---|---|
| Meter m (`SetIntensity`) | flame size x (0.42 + 0.58 m); rise (speed and accel) x (0.62 + 0.38 m); flame rate x (0.65 + 0.35 m); spark rate x (0.4 + 0.6 m); light x (0.65 + 0.35 m); haze size x (0.72 + 0.28 flame); crescents 3 if m > 2/3, 2 if m > 1/3, else 1; motes need 2+ crescents; Spikes only with 3. A crescent that leaves fires its RingClose (a ring contracting into the body in 0.34 s) |
| Last 3 s (m <= 3/45 or `Ending(true)`) | flame 0.36, rise 0.5, rate 0.6, glow 0.4, one crescent; off: ring2, ring3, motes, haze, sparks, pulse, core, floorfx; on: Ash and Sputter; all colours swap to the ASH sequence, beams x0.6 brightness; Highlight to ash. Guttering every Heartbeat: n = 0.5 + 0.24 sin(13.1 t) + 0.2 sin(7.3 t + 1.7) + 0.12 sin(23.9 t + 0.4), k = 0.2 + 0.8 clamp(n): flame, ring1 and floor Brightness x k, light x 0.4 k (three unrelated sines: irregular dips, never a beat) |
| Surge (`Surge()`, a landed hit) | spawns DEMO-AURA-SURGE welded to the root; for 0.35 s flame rate x2.2 (surge = 1.2 added) and tongue size x1.25; crescent spin x7 ("whip round") |
| Movement | velocity smoothed (lerp dt x 6); lean = clamp((speed - 2) / 14, 0, 1); flame groups get an extra acceleration of 30 x lean against the motion, and their rate x (1 - 0.25 lean); the unlocked layers (TopWisps, EyeFlame, Embers, Leap, crescent and mote dust, Ash) trail in world space |
| Viewer "self" | flame x0.82; Cloud and Glow off; Outline Brightness x0.6 |
| Timed end (`Stop()`) | t 0: RingClose on every shown crescent, crescent / pulse emitters cleared, Highlight Quad In fade 0.5 s; t 0-0.42: the flame sinks (wind = 1 - 0.8 u, u over 0.42 s: size and rise shrink); t 0.42: floor emitters cleared, loop layers off, outro fires (CloseRim 0.46 s, CloseShade 0.5 s, CloseGlint at +0.4, LastWisp at +0.44); closing glint at ~0.9 s after Stop; last visible pixel 1.65-1.84 s; instances gone 2.28 s (quality 2-3) |
| Break (`Break()`) | hard stop on that frame (everything gone), BREAK template spawned unwelded at the floor: dark puff, ash shards and dead embers falling, rim in ash; no light |

Easing used: crescent width Quad Out 0.3 s open / 0.2 s close; Highlight fade-in linear 0.3 s, fade-out Quad In 0.5
s; flame wind-down linear over 0.42 s. Hit-stop, camera shake and FOV: none (a worn state; the module has no camera
code). The surge's only "impact" devices are the SurgeFlash glint, SurgeLight Peak 4.5 and the x7 crescent whip.

---

## 4. Colour script

| Value band | Hex | Layers |
|---|---|---|
| Highlight (white-hot) | `#f4fff6` white, `#c2ffd2` mint | birth colour of Veins, SkinWisp, Core, TonguesHot, Crackle, Lick (mint), Flare, Ripple, RimFlame, Spikes, CrescentCore head, every glint, dust and spark; Highlight outline |
| Mid (the hue) | `#35ee7e` jade, `#10c458` emerald | flame body (Tongues, TonguesBack start jade and pass emerald), Outline, Crescent ribbon, Pool, rims, Highlight fill, light `#45ff8c` |
| Shadow (grounding, saturation) | `#078a42` deep; `#0c8a50 -> #06553c` floor shade; `#58f59a -> #1ec870` cloud at LE -1.5 | the last third of every flame tongue's life; BodyPuff and Cloud (negative LE); floor Shade |
| Dark (break only) | `#04443a` teal, `#021c18` ink | SnuffSmoke, ShadeGone |
| Ending (desaturated) | `#dcefe9 -> #9cc4ba -> #3f6a62` | every layer in the last 3 s, Ash, Shards |

Per phase: start-up is white-first (IgniteCore, IgniteGlint white -> mint) so the ignition reads as heat; steady holds
the three bands in every frame; surge is white (column, lines, flash, `#c8ffe4` light); the timed end closes with
mint -> white rings and a white glint; the last 3 s drain to grey-teal; the break is the only near-black.

What keeps it from looking flat or washed out:
- **Colour lives in the falloff, white in the cores.** Every gradient runs white / mint -> jade -> emerald / deep
  over the particle's life or the beam's length, so each sprite carries three values.
- **Hue placed at 140-146**, greener than the target, because additive green drifts toward aqua on a bright sky
  (authored at ~153 it read teal everywhere: lead's rev2 note "the hue is teal, the brief asked for jade").
- **Saturation from mild negative LE, not from opaque colour.** BodyPuff -1.2 / Br 8 and Cloud -1.5 / Br 9 deepen the
  green behind the additive layers; at -4 a green layer fringed dark teal on the sky.
- **Pair numbers of the final build:** gain +22.4 (R6 +13.5), darker 6 % (R6 13 %), white_hot 5.5 % (R6 4.3 %), close
  8; at 22 studs gain +23.0, white_hot 4.5 % (SAIYAN 0.5 %, R6 2.0 %).
- Known limit: on a bright blue sky the additive flame still leans mint / aqua; on dark it is true emerald
  (`d3x_lineup_v4_10_dark.jpg`).

---

## 5. Scale and context rules

### 5.1 Distance (measured on the boards)

| Distance | What reads | Evidence |
|---|---|---|
| 8 studs | torso and face through the light (torso veins Br 1.2, no torso steam, front flames below the waist); crescent heads, glints, filigree seal | `d3x_rev4.jpg` close row |
| 10 studs, wearer | view ahead clear (flame x0.82, no cloud / glow, outline x0.6) | `d3x_state_move.jpg` row 1 |
| 22-24 studs | one tall tapering flame on a ringed disc; crescents thin | `d3x_lineup_v4_24_dark.jpg`, `d3x_rev4.jpg` wide row |
| 30 studs | who is awakened; full / half / last 3 s by flame height plus crescent count; half against a quarter only one crescent apart | `d3x_state_meter30.jpg` |
| 60 studs | the flame height only; crescents gone | `d3x_state_group.jpg` |
| four wearers close together | merge into one wall of flame (open weakness) | `d3x_state_group.jpg` |

### 5.2 Quality 1 / 2 / 3
Rates x 0.45 / 0.7 / 1; modelled steady particles 103 / 301 / 483 (peak 135 / 386 / 616); textures 12 / 20 / 20.
Quality 1 keeps: torso / upper-limb Veins, EyeGlint, all four tongue layers, Outline, BodyPuff, Core, Cloud, Shade,
Pool, Rim, Swirl, Crescent ribbons and heads, Embers, Leap, Ash, Sputter, the light, the Highlight. Quality 2 adds:
lower-limb / hip Veins, Steam, SkinSpark, EyeFlame, head SkinWisp, Crackle, Flare, Glow, TopWisps, RimFine, Ripple,
Seal, Outer, RimFlame, Spikes, CrescentCore, CrescentDust, motes, Lines, Pop. Quality 3 adds limb SkinWisp, Pulse,
Twinkle. The rule behind the split: quality 1 still has all six tiers and all three scales (glow + tongues + embers),
it loses fine line work and secondary sparkle first.

### 5.3 Scaling the look to 5x or 20x (proposals: the demo was never scaled; rules come from the package's measured
tables, label them untested on this effect)

> **Unmeasured.** The demo was never filmed at 5x or 20x. These rules come from the module's structure and the kit's
> measured tables; treat them as a starting point and check every one on film at the real size.
- **Geometry:** every Size, carrier size, attachment offset, `DISC_R`, crescent radius and height x k; beam widths x k.
- **Speed and acceleration x k** with lifetimes kept, so a tongue still crosses the same fraction of the flame in the
  same time. For a giant (k >= 5) consider lifetimes x sqrt(k) on the flame only, so it reads heavier (larger
  flames flicker slower); keep sparkle lifetimes as they are.
- **Brightness by sprite size, not copied** (`particle-systems.md`, "Brightness and sprite area", from 2,262 emitters:
  additive median ~15 up to 6 studs half-width, 10 at 6-12, 5 at 12-25, 3 above). At 5x the Outline (24 studs) moves
  from 2.6 toward the 3-5 band, the Glow (31 studs) from 1.5 down; the Cloud and Pool need a Transparency floor
  rather than more Brightness. Large additive layers at high rate stack: lower Brightness first.
- **The small scale must stay small on screen.** Do not multiply ember, dust, glint and sparkle sizes by k; multiply
  their spawn volume by k and their rate by roughly the area ratio, capped by the budget. Three scales means three
  screen sizes, not three world sizes.
- **Edge detail:** the flame's look is "many small tongues with a moving edge". At 5x keep the tongue count up (rates
  at least as now, sizes x k) and add a second, smaller tongue layer at the old size along the edge, or the flame
  turns into a few big soft cards (the "PNG" failure).
- **Thin rings get fat.** A ring texture's line width scales with the sprite; a 20x Rim draws a thick band. Use the
  finer textures (RimFine, seal, arcRing) or a Beam circle for big floors.
- **Budget:** the references spend 400-900 live particles per aura; a cinematic hero may spend more once, but check
  `Kit.estimate(...).peakParticles` and the frame time.

---

## 6. Revision history distilled

### 6.1 The rejected concept (Verdant Crown, BUILDs 4-10, self-scores 66 / 73 / ~80)
| What was built | Why it failed (lead's reading of the pair sheets, then L60) |
|---|---|
| Leaf-blade flame, vine climbing the body, leaf crown, rosette seal, code-made textures | **An object, not light**: opaque mid-green shapes with hard edges and painted highlights, "a plastic headdress" |
| Mass moved behind the head by negative ZOffset ("keep the wearer's view clear") | **A backpiece, not an aura**: nothing on the body, the figure looked dressed up, not charged |
| Floor kept small ("no hit-area look"); aura dimmed ("the attack stays brightest") | use constraints stripped the genre's look; the floor and the cores were the casualties |
| 150-224 live particles; no layer near SAIYAN's Brightness 15-60 or 200 / s | **Still and thin**: one outline for seconds, one scale |
| Three polishing rounds scored from sheets of the effect alone | nobody asked "which of these two is light?"; the pair sheet had shown it all along |
| Pair metrics on the rejected build, beside R6 at 8 studs | near-white 1.4 % vs 5.8 %, cover 58 % vs 88 %, contrast 5.06 vs 3.43 (hard edges, L62) |

**Lesson:** a sound state machine and a high self-score do not rescue a look that is not in the place's rendering
language. Test the concept in a line-up after the first complete build.

### 6.2 The rebuild, step by step (BUILD 20; boards `d3x_*`)

| Step | Change | Problem it fixed (evidence) | Lesson |
|---|---|---|---|
| Study | each reference taken apart on clones, tier by tier (`d3x_study_R6 / GALACTIC / KING / SAIYAN.jpg`) | the builder knew which textures and numbers carry each tier before building | take references apart before building |
| Tier 1 skin, first try | strand beams on the limbs | pair flags beside R6: DIM (+8.3 vs +14.2), NO HOT CORES (0.0 % vs 0.7 %), STILL (0.31 vs 0.66), SHORT (54 % vs 79 % of height) | a skin layer needs white at its bright end, motion (scroll) and height past the part |
| Tier 1 skin, after the fix (`d3x_tier1_skin_b.jpg`) | the record does not list the exact change; the final skin answers each flag: white-to-emerald veins bright at each part's bottom (hot cores), scrolling at 1.1 (motion), steam rising past the top edge with Width1 x1.25 and `Over` 0.4-0.55 (height), glints at Br 10 | gain +11.4, motion 0.81 vs R6 0.82, no flag beside GALACTIC | |
| Tier 2 volume, first try | dark partners started from the references' numbers (record: BodyPuff from SAIYAN puffs LE -5 Br 60, Cloud from R6 cloud LE -4 Br 20) | pair flags beside SAIYAN: **OBJECT, NOT LIGHT: 38 % of ours darkens the picture (reference 2 %)**, DIM +5.6 vs +21.8 | most likely cause (the record names the starting values, round 1 "lighter cloud", and `particle-systems.md`: -4 in green fringes dark teal, -1.5 is clean): a reference's negative-LE number belongs to its colour and texture. Final BodyPuff -1.2 Br 8, Cloud -1.5 Br 9 |
| Tier 3 floor | disc, rims, seal, swirl, ripples, rim flames | beside KING contrast 6.00 vs 3.07; later "a heavy opaque black disc" (lead, rev2) | see 6.2 rev4 |
| Tier 5 sparkle, first try | | STILL (1.40 vs 3.23), NO SPARKLE (19.8 % vs 57 %), SMALL (2 % vs 4 %) | sparkle needs many bright tiny events, not a few |
| Tier 5 sparkle, after the fix (`d3x_tier5_sparkle_b.jpg`) | (change not itemised in the record) | twinkle 32 % vs 59 %, NO SPARKLE and SMALL gone beside R6; STILL remained (1.59 vs 3.49); no flag beside KING | round 2 then added Leap, Pop and Flare |
| v0, first complete version (`d3x_rev0.jpg`, line-up v0) | all tiers | concept passed: light, wraps the body. But: teal hue, wearer washed white, black floor disc, R6-style tilted halo ring; close pair motion 3.98 vs R6 2.95, darker 17 % vs 11 % | test the concept first; it passed |
| Round 1 (`d3x_rev1.jpg`) | **licks, back tongues, lighter cloud** | the silhouette held one outline; the cloud darkened | flames read as flames at 20+ studs when single tongues leap past the outline (Lick, Box Surface, life 0.2-0.36); TonguesBack (ZOffset -0.9) carries height without covering the body |
| Round 2 (`d3x_rev2.jpg`) | **leaping sparks, pops, flare** | sparkle and flicker still behind SAIYAN | Leap (gravity -38), Pop (0.09-0.15 s, Br 9), Flare (outline frame pale for ~0.1 s, 4/s) |
| Lead's look at round 2 (sent to the client as `d3x_show_rev2_*.jpg`) | notes: "the tilted halo ring is R6's signature ring (reads as 'R6 in green'); the wearer is washed out to white; the floor is a heavy opaque black disc; the hue is teal, the brief asked for jade" | | a signature shape is not a material; the body must read inside the light |
| Round 3 (`d3x_rev3.jpg`) | **ground spikes to 6 studs** (full meter only) | the floor stopped at the rim; R6 has spikes to ~6 studs | the floor's reach is part of the meter readout (Sphere Surface Outward on a flat part = radial streaks) |
| Round 4 = v4, approved (`d3x_rev4.jpg`, line-ups v4) | **crescents** (three beam half circles replace the R6-style ring), **skin pulled back** (torso Br 1.2, no torso steam, front flames below the waist), **see-through emerald floor** (Shade Rate 4 -> 1.3, colour emerald, LE -2), **greener hue** (140-146) | all four lead notes answered; close pair darker 17 % -> 6 %, gain +12.7 -> +22.4; not the odd one out on any of the four line-up boards; at 10 studs on light it holds value better than R6, GALACTIC, KING | The client: **"the aura looks great"** |
| Trial after approval (not kept, `d3x_v4_vs_trial.jpg`) | 25 % shorter lives, 27 % higher rates, Flare 4 -> 7/s, Pop 5 -> 9/s | aimed at STILL / NO SPARKLE beside SAIYAN | motion 2.61 -> 2.58, twinkle 8.3 % -> 6.7 %: inside take-to-take noise, nothing on film. Revert a change that moves neither the numbers nor the film |
| After approval, not touching the q3 look | Pool to tier 1; CloseShade emerald; LIFECYCLE 2 (instances gone 2.28 s after Stop instead of 3.70 s; crescent beams disabled at width 0; Highlight disabled after fade) | the timed end's floor flipped to a black disc; leak-check timing | lock an approved look; fix only what the checks show |

Pair numbers by round (close 8 beside R6, batch per board): motion 3.98 / 4.74 / 4.58 / 5.04 / 4.66 (R6 2.5-3.0);
twinkle 25 % / 30 % / 30 % / 32 % / 37 % (R6 20-24 %); white_hot 5.6 / 5.0 / 6.1 / 6.5 / 5.5 % (R6 3.9-7.0 %); darker
17 / 17 / 16 / 12 / 6 % (R6 10-13 %). The SAIYAN wide numbers of rev0-rev3 used crop boxes that cut the reference in
half (SAIYAN cover 15 % in rev0, rev1, rev2 and rev4; rev3 was paired with KING); only the corrected final pair counts: motion 2.61 vs 5.50, twinkle 8.3 % vs 23.2 %.

### 6.3 Open after approval (lead's review; a later round must keep palette, composition and crescents)
1. Motion against the nearest flame reference (STILL / NO SPARKLE beside SAIYAN). Proposed: two or three large flame
   sprites swapping behind the small tongues (SAIYAN's own method), fewer and larger glints for distance; show v4
   against the result in a matched pair.
2. The timed end is the weakest phase: at +0.54 s the floor flipped to a black disc with a white ring (CloseShade
   since made emerald) and from +0.69 to +1.09 s a dull green haze hangs round the torso with nothing in it.
3. The surge whites out the wearer for two cells (+0.20, +0.25 s) at 12 studs.
4. Crescents thin at 24 studs and gone at 60; a tight group of four merges into one wall.
5. Cost: 76 emitters and 62 beams per wearer.

---

## 7. Anti-patterns seen in this demo's history

| Anti-pattern | What it looked like | Fix |
|---|---|---|
| Opaque shapes with painted highlights | plastic headdress; NO HOT CORES; high local contrast with few near-white pixels | additive textures at LE 1, white in the cores, colour in the falloff |
| Code-made textures on hero layers | cheap beside the place's painted flipbooks | catalogue ids first; a code-made texture only for a shape the catalogue lacks, proven in the close pair |
| Effect moved off the body to keep the view clear | backpiece; the change map over the body was black | body inside the light: veins on the limbs, front flames below the waist, torso at half light, see-through everything; a separate "self" viewer copy |
| One scale | big leaves only | glow 4-9 studs + tongues / rims / ribbons 1-5 + dots 0.1-0.4 in every frame |
| One outline held for seconds | STILL | many tongues at lives 0.2-0.55 s, Outline swapped 12/s at random, Licks, Flare |
| Budget far below the references | thin, decorated, not powerful | 400-900 live; this demo 483 at q3 |
| Reference negative LE copied onto green | 38 % of the effect darkened the picture; dark teal fringe on the sky | LE -1.2 to -2 on saturated tints, Brightness 2-9; film it alone on a light backdrop |
| Negative-LE floor disc at Rate 4 / life ~1.85 | seven copies stacked into an opaque black hole | Rate 1.3: two or three copies; depth from Brightness, not copies |
| Texture with an opaque black background below LE 1 | every particle a black square (8133845150) | the 18 `opaque_background` textures are LE 1 only |
| A reference's signature shape recoloured | "R6 in green" | take its textures and numbers, design the shape (beam crescents) |
| Hue authored at the target on additive layers | teal / aqua on a bright sky | author greener (140-146) and check sky and dark |
| Wearer washed out to white | rev2: the figure became a white blob | fewer additive layers over the torso; Veins brightest at each part's bottom and transparent by mid-height |
| Floor flipping to black on the timed end | CloseShade at LE -2 in a dark tint read as a black disc with a white ring | emerald tint; the floor's long-lived sprites cleared when the outro fires |
| Ending as a fade | a dull haze for 0.8 s | design the end as a phase (rings contract, flame sinks, rim closes, glint) and keep something with structure until the last frame (still open) |
| Meter told only by small things | crescents gone at 60 studs | a second carrier for distance: flame height (and floor spikes at full) |
| Same rate / life everywhere | visible breathing | every layer its own life; three crescent periods; gutter from three unrelated sines |
| A risky tuning kept because it "should" help | no change in numbers or film | matched-pair trial against the approved build, revert |
| Wrong crop boxes in pair metrics | a reference cut in half "proved" ours better for several rounds | check every box on the bare frame; the tool flags a filled box (CHECK THE BOX) |
| Polishing before the line-up | three rounds on a failed concept | line-up after the first complete version and after every round |

---

## 8. Reusable recipe (Luau skeleton, kit API as the module uses it)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

Rebuilds the core look: skin veins, the four-layer flame with outline, the saturated puff and cloud, the see-through
floor with rim and swirl, one crescent, embers and leaping sparks, one light. For a new aura: re-colour `C`, keep
the structure. `LOOK` = carries the look (change only with a pair shot); `SAFE` = tune freely.

```lua
local VFX = game:GetService("ReplicatedStorage"):WaitForChild("VFXSkill")
local Kit = require(VFX.VFXKit)
local RunService = game:GetService("RunService")

-- place textures (catalogue ids; LOOK: the rendering language)
local T = {
	strands = "rbxassetid://1246346065", tongue = "rbxassetid://8133845150", -- tongue: opaque bg, LE 1 only
	outline = "rbxassetid://116213970344441", puff = "rbxassetid://13013256540", blob = "rbxassetid://100867778640864",
	smoke = "rbxassetid://7216852031", glow = "rbxassetid://6673021984", ring = "rbxassetid://16877946118",
	swirl = "rbxassetid://13367229656", dot = "rbxassetid://8030760338", spindle = "rbxassetid://106048361727685",
	glint = "rbxassetid://73245886600206",
}
-- palette (SAFE to re-hue; LOOK: keep three values per gradient, white -> hue -> deep)
local C = { white = "#f4fff6", mint = "#c2ffd2", jade = "#35ee7e", emerald = "#10c458", deep = "#078a42" }
local FLOOR_Y, R = -3.0, 3.5 -- SAFE: fit to the rig (the module raycasts the real floor)

local function loopE(parent, s) s.Loop = true; if s.Locked == nil then s.Locked = true end; return Kit.emitter(parent, s) end
local function flat(s) s.Orientation = "VelocityPerpendicular"; s.Speed = 0.01; s.Direction = "Top"; return s end

local fx = Kit.root("MyAura", CFrame.identity)
local root = fx.PrimaryPart

-- SKIN: one flat beam per limb face (module lines 196-251). Shown for one face of one limb cell.
local cell = Kit.carrier(fx, "SkinArm", CFrame.new(1.5, 0.45, 0), Vector3.new(1, 1.25, 1)) -- weld to the limb at start
local n = Vector3.new(0, 0, -1) -- face normal (front)
local X, Z = Vector3.yAxis, n
local a0 = Kit.attachment(cell, "F0", CFrame.fromMatrix(n * 0.535 + Vector3.new(0, -0.675, 0), X, Z:Cross(X), Z))
local a1 = Kit.attachment(cell, "F1", CFrame.fromMatrix(n * 0.535 + Vector3.new(0, 1.025, 0), X, Z:Cross(X), Z))
Kit.beam(cell, a0, a1, { Name = "Vein", Texture = T.strands, TextureMode = "Wrap", TextureLength = 1.6, TextureSpeed = 1.1,
	Color = { { 0, C.white }, { 0.3, C.jade }, { 1, C.emerald } },
	Transparency = { { 0, 1 }, { 0.06, 0.1 }, { 0.25, 0.55 }, { 0.5, 0.88 }, { 1, 1 } }, -- LOOK: bright at the bottom, gone by mid
	LE = 0.45, Brightness = 1.9, Width = 1.3, Segments = 6, ZOffset = 0.02, Loop = true, WidthIn = 0.25, WidthOut = 0.3 })
	-- torso: Brightness 1.2 and its first two transparency keys 0.45 / 0.75 (LOOK: the face and shirt must read)

-- VOLUME: four tongue layers from one base (module lines 324-360)
local base = Kit.carrier(fx, "FlameBase", CFrame.new(0, FLOOR_Y + 0.3, 0.1), Vector3.new(2.7, 0.4, 1.9))
local tongue = { Texture = T.tongue, Orientation = "VelocityParallel", Shape = "Box", ShapeStyle = "Volume", Direction = "Top",
	Life = { 0.3, 0.55 }, Speed = { 15, 28 }, Accel = Vector3.new(0, 64, 0), Drag = 5, Spread = { 13, 13 }, Rotation = 90, LE = 1 }
local function with(over) local s = table.clone(tongue); for k, v in pairs(over) do s[k] = v end; return s end
loopE(base, with({ Name = "Tongues", Rate = 52, Speed = { 9, 17 }, Accel = Vector3.new(0, 34, 0), -- in front, dies at the waist
	Size = { { 0, 0 }, { 0.18, 1.45, 0.35 }, { 0.65, 0.95, 0.25 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.3 }, { 0.6, 0.5 }, { 1, 1 } },
	Color = { { 0, C.jade }, { 0.5, C.emerald }, { 1, C.deep } }, Brightness = 1.5, ZOffset = 0.7 }))   -- LOOK: +ZOffset, low
loopE(base, with({ Name = "TonguesBack", Rate = 56, Speed = { 19, 34 }, Spread = { 17, 17 },        -- the tall mass behind
	Size = { { 0, 0 }, { 0.18, 1.95, 0.5 }, { 0.65, 1.25, 0.35 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.2 }, { 0.6, 0.45 }, { 1, 1 } },
	Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, Brightness = 2.1, ZOffset = -0.9 }))
loopE(base, with({ Name = "TonguesHot", Rate = 26, Spread = { 9, 9 },
	Size = { { 0, 0 }, { 0.2, 0.95, 0.25 }, { 0.6, 0.55, 0.2 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
	Color = { { 0, C.white }, { 0.4, C.mint }, { 1, C.jade } }, Brightness = 3.4, ZOffset = -0.35 }))
local lickBox = Kit.carrier(fx, "LickBox", CFrame.new(0, 0.2, 0.25), Vector3.new(3.1, 2.6, 1.4))
loopE(lickBox, with({ Name = "Lick", ShapeStyle = "Surface", Rate = 26, Life = { 0.2, 0.36 }, Speed = { 22, 40 },
	Accel = Vector3.new(0, 30, 0), Drag = 6, Spread = { 26, 26 }, -- LOOK: the moving silhouette at 20+ studs
	Size = { { 0, 0 }, { 0.2, 1.7, 0.6 }, { 0.6, 1.0, 0.4 }, { 1, 0 } }, Transparency = { { 0, 1 }, { 0.1, 0.05 }, { 0.55, 0.3 }, { 1, 1 } },
	Color = { { 0, C.mint }, { 0.35, C.jade }, { 1, C.emerald } }, Brightness = 2.6, ZOffset = -0.6 }))
-- saturated partner: mild negative LE (LOOK: -1.2, not the reference's -5)
loopE(base, { Name = "BodyPuff", Texture = T.puff, Flipbook = "4x4", FlipMode = "OneShot", Rate = 34, Shape = "Box", ShapeStyle = "Volume",
	Direction = "Top", Life = { 0.3, 0.55 }, Speed = { 7, 13 }, Accel = Vector3.new(0, 42, 0), Spread = 12, Rotation = { -25, 25 },
	Size = { { 0, 0.5 }, { 0.35, 2.4, 0.3 }, { 1, 3.4, 0.4 } }, Transparency = { { 0, 1 }, { 0.12, 0.1 }, { 0.55, 0.35 }, { 1, 1 } },
	Color = { { 0, C.jade }, { 0.4, C.emerald }, { 1, C.deep } }, LE = -1.2, Brightness = 8, ZOffset = -0.7 })
local spine = Kit.attachment(root, "Spine", CFrame.new(0, FLOOR_Y + 1.5, 0.45))
loopE(spine, { Name = "Core", Texture = T.blob, Flipbook = "4x4", FlipMode = "OneShot", Rate = 24, Life = { 0.35, 0.5 },
	Speed = { 8, 13 }, Spread = 6, Size = { { 0, 0.5 }, { 0.4, 1.9, 0.3 }, { 1, 0.6 } },
	Transparency = { { 0, 1 }, { 0.15, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = { { 0, C.white }, { 0.6, C.mint }, { 1, C.jade } },
	LE = 1, Brightness = 6, ZOffset = -0.35 })
local outlineAt = Kit.attachment(root, "OutlineAt", CFrame.new(0, FLOOR_Y + 3.9, 0.1))
loopE(outlineAt, { Name = "Outline", Texture = T.outline, Flipbook = "2x2", FlipMode = "Random", Rate = 12, -- LOOK: 12/s, Random
	Orientation = "FacingCameraWorldUp", Life = { 0.15, 0.21 }, Rotation = { -5, 5 },
	Size = { { 0, 4.25, 0.35 }, { 1, 4.95, 0.45 } }, Transparency = { { 0, 1 }, { 0.3, 0.2 }, { 0.7, 0.28 }, { 1, 1 } },
	Color = { { 0, C.jade }, { 1, C.emerald } }, LE = 0.4, Brightness = 2.6, ZOffset = -0.4 })
local heart = Kit.attachment(root, "Heart", CFrame.new(0, 0.45, 0))
loopE(heart, { Name = "Cloud", Texture = T.smoke, Rate = 7, Life = { 1.3, 1.6 }, Speed = { 0.6, 1.4 }, Rotation = { -180, 180 },
	RotSpeed = { -30, 30 }, Size = { { 0, 2.2 }, { 0.5, 4.2 }, { 1, 5.0 } }, Transparency = { { 0, 1 }, { 0.2, 0.5 }, { 0.7, 0.7 }, { 1, 1 } },
	Color = { { 0, "#58f59a" }, { 1, "#1ec870" } }, LE = -1.5, Brightness = 9, ZOffset = -2.4 }) -- skip on the wearer's own copy

-- FLOOR (module lines 427-456)
local floor = Kit.attachment(root, "Floor", CFrame.new(0, FLOOR_Y + 0.07, 0))
loopE(floor, flat({ Name = "Shade", Texture = T.smoke, Rate = 1.3, Life = { 1.7, 2.0 }, -- LOOK: 2-3 copies alive, never 7
	Rotation = { -180, 180 }, RotSpeed = { -24, 24 }, Size = { { 0, 3.4 }, { 0.3, R * 1.43 }, { 1, R * 1.54 } },
	Transparency = { { 0, 1 }, { 0.25, 0.3 }, { 0.75, 0.3 }, { 1, 1 } }, Color = { { 0, "#0c8a50" }, { 1, "#06553c" } },
	LE = -2, Brightness = 2.2, ZOffset = -0.02 }))
loopE(floor, flat({ Name = "Pool", Texture = T.glow, Rate = 1.4, Life = { 2, 2.3 }, Size = { { 0, R * 2.3 }, { 1, R * 2.5 } },
	Transparency = { { 0, 1 }, { 0.3, 0.5 }, { 0.7, 0.5 }, { 1, 1 } }, Color = C.emerald, LE = 1, Brightness = 2, ZOffset = -0.01 }))
loopE(floor, flat({ Name = "Rim", Texture = T.ring, Rate = 3, Life = 1.4, -- ring drawn at 0.65 x half-width: Size R*1.51 = ring at R
	Size = { { 0, R * 1.51 }, { 1, R * 1.57 } }, Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 0.8, 0.05 }, { 1, 1 } },
	Color = { { 0, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 1.3, ZOffset = 0.02 }))
loopE(floor, flat({ Name = "Swirl", Texture = T.swirl, Rate = 6, Life = { 0.8, 1.0 }, Rotation = { -180, 180 }, RotSpeed = { 250, 310 },
	Size = { { 0, 2.2 }, { 0.4, 3.6 }, { 1, 4.0 } }, Transparency = { { 0, 1 }, { 0.25, 0.2 }, { 0.7, 0.4 }, { 1, 1 } },
	Color = { { 0, C.mint }, { 1, C.emerald } }, LE = 1, Brightness = 5, ZOffset = 0.01 }))

-- ORBIT: one crescent (module lines 499-543); spin its carrier every frame (lines 1244-1250)
local r, tilt = 2.55, CFrame.Angles(math.rad(16), 0, math.rad(8))
local car = Kit.carrier(fx, "Ring1", CFrame.new(0, 0.35, 0), Vector3.new(0.3, 0.3, 0.3)) -- free: not welded
local tail = Kit.attachment(car, "Tail", tilt * CFrame.fromMatrix(Vector3.new(-r, 0, 0), Vector3.zAxis, Vector3.yAxis, -Vector3.xAxis))
local head = Kit.attachment(car, "Head", tilt * CFrame.fromMatrix(Vector3.new(r, 0, 0), -Vector3.zAxis, Vector3.yAxis, Vector3.xAxis))
Kit.beam(car, tail, head, { Name = "Crescent", Texture = T.strands, TextureMode = "Wrap", TextureLength = 2.6, TextureSpeed = 1.7,
	Curve0 = r * 4 / 3, Curve1 = r * 4 / 3, Segments = 24, FaceCamera = true, LE = 1, Brightness = 3.2, -- LOOK: 4/3 r = half circle
	Width0 = 0.1, Width1 = 0.62, Color = { { 0, C.emerald }, { 0.55, C.jade }, { 1, C.mint } },
	Transparency = { { 0, 1 }, { 0.18, 0.6 }, { 0.6, 0.2 }, { 0.95, 0 }, { 1, 0.6 } }, Enabled = true })
	-- the module keeps it disabled at width 0 and opens it with a 0.3 s Quad Out width tween at its StartAt (0.8 s)
loopE(head, { Name = "CrescentHead", Texture = T.glint, Rate = 14, Life = { 0.14, 0.24 }, RotSpeed = { -200, 200 },
	Size = { { 0, 0.59 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.mint } },
	LE = 1, Brightness = 8, ZOffset = 0.3 })

-- SPARKLE (module lines 594-615)
local discCar = Kit.carrier(fx, "EmberDisc", CFrame.new(0, FLOOR_Y + 0.2, 0), Vector3.new(R * 1.7, 0.2, R * 1.7))
loopE(discCar, { Name = "Embers", Texture = T.dot, Rate = 60, Locked = false, Shape = "Disc", ShapeStyle = "Volume",
	Life = { 0.8, 1.5 }, Speed = { 4, 10 }, Accel = Vector3.new(0, 4, 0), Drag = 0.6, Spread = 16,
	Size = { { 0, 0.2, 0.06 }, { 0.6, 0.14, 0.04 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 0.8, 0.1 }, { 1, 1 } },
	Color = { { 0, C.mint }, { 0.4, C.jade }, { 1, C.emerald } }, LE = 1, Brightness = 18 }) -- LOOK: tiny and very bright
loopE(discCar, { Name = "Leap", Texture = T.spindle, Orientation = "VelocityParallel", Rate = 30, Locked = false,
	Shape = "Disc", ShapeStyle = "Volume", Life = { 0.4, 0.7 }, Speed = { 11, 19 }, Accel = Vector3.new(0, -38, 0), Spread = 34,
	Size = { { 0, 0.1 }, { 0.2, 0.36, 0.08 }, { 1, 0.06 } }, Transparency = { { 0, 0 }, { 0.75, 0.1 }, { 1, 1 } },
	Color = { { 0, C.white }, { 0.5, C.mint }, { 1, C.jade } }, LE = 1, Brightness = 14 })

Kit.light(heart, { Name = "Glow", Color = "#45ff8c", Range = 10, Peak = 1.1, In = 0.5, Out = 0.35, Loop = true, Delay = 0.2 })

-- wearing it: clone, pivot on the HumanoidRootPart, weld carriers (limb cells to limbs), then Kit.loop
local function wear(character)
	local hrp = character:FindFirstChild("HumanoidRootPart")
	local inst = fx:Clone()
	inst.Parent = Kit.container()
	inst:PivotTo(hrp.CFrame)
	for _, p in ipairs(inst:GetDescendants()) do
		if p:IsA("BasePart") and p.Name ~= "Ring1" then
			local w = Instance.new("WeldConstraint"); w.Part0, w.Part1 = hrp, p; w.Parent = p; p.Anchored = false
		end
	end
	local spinCar, a = inst:FindFirstChild("Ring1"), 0
	local conn = RunService.RenderStepped:Connect(function(dt) -- LOOK: each crescent its own rate (2.3 / -1.6 / 2.9)
		a += dt * 2.3
		spinCar.CFrame = CFrame.new(hrp.Position) * (hrp.CFrame - hrp.Position) * CFrame.new(0, 0.35, 0) * CFrame.Angles(0, a, 0)
	end)
	local h = Kit.loop(inst, { onDone = function() conn:Disconnect(); inst:Destroy() end })
	return h -- h:Stop() for a timed end; stagger layer starts yourself (Kit.loop ignores Delay on loop layers)
end
```
Not shown (take from the module when needed): the 11 skin cells and `fitCell` (196-222), steam beams (252-265), the
staged start (`StartAt`, lines 1148-1156), `factors` and `apply` (912-1146), lean / gutter (1194-1238), outro and
`outroTail` (1261-1352), surge and break templates (694-763).

Which numbers carry the look (change only with a pair shot): every texture id and its LE (tongue LE 1); the
white -> hue -> deep gradient shape; tongue lives 0.2-0.55 and the Speed / Accel / Drag set; Outline rate 12 with
Random flip and life 0.15-0.21; ZOffset signs (front tongues +, mass -, cloud -2.4); negative LE magnitudes (-1.2,
-1.5, -2) and the floor shade's 2-3 alive copies; small-scale sizes 0.1-0.4 with Brightness 8-18; the 4/3 r crescent
curve; Vein transparency (bright at the bottom, gone by mid). Safe to change: hue (keep three values and author the
hue a little past the target on additive layers), crescent count / heights / periods (keep them unequal), disc
radius, rates within +-25 % (the trial showed no visible effect), the meter mapping.

---

## 9. Self-review questions (answer from a real-time film, beside a reference aura in one shot, with a bare frame)

1. On the line-up (yours beside the place's auras, same distance, front and three-quarter, light and dark backdrop),
   is yours **not** the odd one out for quality? If you cannot say no at once, stop polishing and fix the concept.
2. Is every layer a viewer looks at light (additive, see-through), with white in the cores and the hue in the
   falloff? Is anything opaque, hard-edged or painted? (pair metric: near-white at least the reference's; contrast not
   far above it)
3. Is the body inside the effect: something on the limbs, something around the body, a floor, something in orbit,
   in every steady frame?
4. At 8 studs, do the torso and face still read through it? From the wearer's camera at 10 studs, is the view ahead
   clear?
5. Are there three scales in every frame (a soft mass, mid shapes, tiny crisp sparks)?
6. Does the silhouette change every frame (no outline held), and does nothing breathe on a period over 10 s?
7. Beside the nearest reference of the same kind (a flame aura beside a flame aura), is your motion and twinkle
   within reach (pair flags STILL / NO SPARKLE absent)?
8. Is every texture a catalogue texture, every layer started from a reference layer's numbers, and no single
   reference more than about a third of the recipes? Did you avoid copying any reference's signature shape?
9. Does the hue hold on a bright sky and on a dark backdrop (no teal drift, no dark fringe from negative LE, no
   black blot where copies stack)?
10. Does the floor read as a designed disc (fine rims, something turning, see-through) rather than a decal or a
    black hole?
11. At 30 and 60 studs, can a viewer tell who wears it and roughly how much is left? Does the readout survive at 60
    (not only small things)?
12. Does the start-up arrive in layers (skin, core, flame, outline, floor, orbit) in about 1-1.3 s, with nothing
    popping on together?
13. Is the timed end a designed phase with structure to the last visible frame, and does a break look sudden and
    darker than a timed end?
14. Does the surge read as a beat without whiting out the wearer?
15. Live particles inside 400-900 at the highest quality, and does quality 1 still show all tiers and three scales?

## 10. A rare-tier collectible aura (Sol's RNG style, 1 in hundreds of millions)

When the brief names a roll game's top tier ("an aura Sol's RNG would use at 1 in hundreds of millions"), the aura
is a collectible that must be named in one word and shown off. A study of nine such auras (Gargantua, Abyssal
Hunter, Bloodlust, Archangel, Sovereign, Aegis, Equinox, Luminosity, Overture; `lab:analysis/solsrng_2026-12-08/`,
not shipped) found six things every one has. Design them in from the first build, on top of this recipe and
`craft/the-bar.md`:

1. **One nameable icon** a player can say in one word (a crown, a clock, wings, a mask). It acts on the rhythm.
2. **Scale that dwarfs the wearer** (a floor about six character heights across; a structure several body heights
   tall) while the wearer stays readable.
3. **One strict colour rule**, white rationed against a dark partner. A second theme colour reads as a second aura.
4. **A beat every few seconds**, and a bigger event with an inhale before it.
5. **The aura changes the character** (eyes, ears, skin, wings), not only the space round it.
6. **A roll cutscene** as the start-up: the world darkens, a build-up, the reveal, the icon forms last.

Never take a studied aura's name, motif set or look ("Composed, not cloned"): pick an icon none of them has. Worked
example: the Ninefold aura (nine foxfire fur tails, a foxfire fireball as the main piece, a night pond with a
foxfire shore, a burning wearer, a beat and a surge; `examples/DemoNinefold.luau` and its page
`examples/DemoNinefold.md`). Its rejected looks (a kitsune mask, a star jewel, rings on the floor) are rows of
`craft/anti-patterns.md` (source "Ninefold").
