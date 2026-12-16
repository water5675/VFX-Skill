# Four creator clips, frame by frame: what makes them read fast, fluid and powerful (2026-12-08)

The client asked for this study ("Study what makes these Roblox VFX work") of four TikTok clips by two Roblox VFX
creators. The client wanted the details that make the effects feel fluid, fast, readable or powerful, at 60 fps. Each detail
is turned into a Roblox technique with a with / without test. The rules distilled from it are in
`craft/frame-devices.md`. This page is the evidence behind them.

| Key | Clip | What it is | Length |
|---|---|---|---|
| c1 | @brookz34 7707128986375130382 | a fire tornado cast four times on a baseplate, real-time Studio play-test | 16.4 s, 984 frames |
| c2 | @vysdev 7690338692728147222 | a green power-up cutscene: black ink figure, dive, spike ring, orb, pillar | 10.5 s, about 20 cuts |
| c3 | @vysdev 7677375601623354627 | a witch charges a spell (15 fast cuts), then a 2.8 s violet explosion on a black sky | 7.3 s of content |
| c4 | @brookz34 7705409339472792846 | a 20-hit purple "void" combo on two dummies, follow camera | 12.4 s, 746 frames |

**Evidence.** The per-clip studies, with every number, are in the lab at
`lab:analysis/tiktok_2026-12-08/c1..c4/study.md`, next to annotated strips of consecutive frames and charts. The
scripts are in `lab:tools/refstudy/c1_*..c4_*`. The downloaded clips are in
`lab:incoming/tiktok_study_2026-12-08/`; they are untrusted data and were read only by ffmpeg and `python -I`.
- `fNNN` is the decode index, read with `-fps_mode passthrough`.
- Times are the real frame timestamps. For c1 and c4 (true 60 fps), f/60 is the time.
- **Observed** means measured on the frames. **Inferred** means how it was probably built: these are guesses, and
  each one comes with a way to tell the methods apart.

## 0. Facts true of all four clips

- **Everything happens in the engine.**
  - All four are raw Roblox Studio play-test captures.
  - The Studio ribbon, plugin bars and Roblox top bar never change on a flash, grade or cut: measured on every flash
    frame in each clip.
  - So every flash, colour change, blur, cut and camera move is made in the game, not in a video editor. Nothing
    here needs editing software.
- **There is no camera motion blur anywhere.**
  - Grid lines, the dummy and the character stay sharp on the fastest frames.
  - Every smear is geometry or a sprite built into the effect.
  - The only full-frame softness is c1's onset blur, which is a BlurEffect. It leaves the GUI sharp.
- **Repeated frames are the recorder, not hit-stop.**
  - The game ran at 55-58 fps (c4), 40-48 fps (c1), 38-46 fps (c3) and about 30 unique images per second (c2).
  - Repeats fall on spawn hitches as well as between hits, so none of the "holds" can be claimed as designed hit-stop.
  - They still add a 33-50 ms pause on the biggest spawns.

## 1. Findings, grouped by what they do

Each entry gives the clip and time, where to look, what changes from frame to frame, why it matters, and what gets
weaker without it.

### A. The world reacts on the hit frame, and it usually goes darker, not whiter (all four clips)

| Clip, time | Where | Frame by frame (observed) | Why it matters | Without it |
|---|---|---|---|---|
| c4 0.98 s (f59), 5.18 s (f311), 7.23 s (f434), 11.43 s (f686) | whole 3D view | Sky (159,184,207) → (78,91,206) and ground (45,50,63) → (9,12,44) in **one frame**. It holds 2 frames, then releases over 22-30 frames. Lighter hits get a lighter step: a light-blue tint (13-16 frames back), or a "contrast dip" where the ground loses 45-60 % and the sky 5-12 % (about 10 frames back). | Darkening the world makes the additive violet burst the brightest thing on screen without washing it out. The three strengths form a ladder of hit importance. | The violet (luma 100-140) sits on a mid-grey ground (luma about 50) and reads like a decal. |
| c2 0.633-0.667 s (f031-033) | whole 3D view | The ground goes from (61,114,78) to (106,106,106) exactly: **Saturation -1**. Colour returns over about 200 ms. The only bright thing in the grey frame is a white crackle swirl at the contact point. | The world "stops" at contact without freezing motion, and the eye goes to the one bright pixel group. | The dive has no single moment of contact. |
| c2 0.500 s (f024), 1.900 s (f093), 3.483 s (f167), 5.350 s (f260) | whole 3D view | One image of **flat green**, for example (3,250,64), with 0.00 % white pixels. It decays over 200-350 ms: either quickly and then flat (f093: -27 % in 33 ms), or linear (f167: -6 luma per 33 ms). | The background is erased for one beat, so only the black figure and its trail remain. The camera cut lands inside the flash and reads as an impact, not a jump. | Every cut reads as a jump cut. A green trail would vanish into the frame. |
| c1 0.52 s (f31), 4.43 s (f266), 8.90 s (f534), 13.02 s (f781) | whole 3D view, GUI sharp | A **world-only frame one frame before any fire**. The 3D view blurs: dummy sharpness falls to 1-17 % and recovers over 10-12 frames. The ground darkens 25-30 %, the sun side goes warm white, and the camera kicks about 43 px with one overshoot. The grade decays over about 23 frames. | The viewer feels the hit, then sees its source. The blur also hides the large effect's pop-in. | The tornado just appears. On a paused frame this beat looks like a mistake; at speed it reads as a punch. |
| c3 7.133-7.250 s (f340-344) | sky only | Over 4 frames the sky goes lavender (174,108,180) → (148,56,141) → (121,22,102) → (83,0,64) → **black (0,4,0)**. In the black frame the median luma is 2, but the 99th percentile is still 221: **the effects kept full brightness**. It stays black for the whole 2.7 s explosion. | The burst lands on the darkest frame of the clip, so even its dim violet rays read as bright. | The violet burst sits on a blue-grey sky of about the same luma and loses most of its pop. |

What the five have in common:
- The world changes on a cue frame: on the hit, or one frame before the effect.
- The change is a **snap** (one frame), a **short hold** (1-2 frames) and a **longer release** (0.2-0.45 s).
- Four of the five go darker, greyer or more saturated: c4 tint and dips, c2 grey, c1 darker ground, c3 black sky.
- c2's flat green is a hue, not white. No clip uses a full-screen white flash on a hit.

**How they were built (inferred), and how to tell the methods apart:**
- **ColorCorrection** tints everything in 3D, effects included. Highlights are drawn after it: we have measured this
  (`craft/cinematics.md`), and c2's green rims stay green in its grey frame, which fits. It cannot produce c3's
  result, because c3's effect pixels stayed at full brightness while the world went black.
- **c3 changes the world itself.** It tweens the sky or a backdrop, with the effects at LightInfluence 0. In a
  capture, a ColorCorrection lowers the brightest percentile too; a sky or backdrop change leaves it alone.

### B. Black and dark shapes do the reading; they are never left to chance

1. **The hit figure turns black (c4, c2).**
   - c4 f59-60: the target goes flat hot magenta (239,2,212) for 2 frames, before any effect exists.
   - f61-63: it is **pure black** (0,0,0) for 3-4 frames, and the full burst spawns on the same frame.
   - f64-69: it fades through navy (2,1,37) → (66,40,207) → body colours, about 0.1 s.
   - c2 f021-023: the figure switches from glowing hands and eyes to flat black 83 ms before the dash. It stays black
     (0-2 per channel) through every grade, with a 2-4 px coloured rim.
   - Why: the black body is the darkest, hardest-edged shape inside a huge bright burst, so the eye finds the contact
     point at once. The magenta frame is a one-beat warning, so the burst lands "on the beat".
   - Without it: the multicoloured parts get lost in the violet, and the hit point is unclear.
   - Inferred build: a Highlight (Fill black, FillTransparency 0, outline off or coloured). The black frames are
     perfectly flat, with no lit top faces.
2. **Black-core slash (c4 2.60-2.73 s, f156-164, centred on the target).**
   - Two crossing blades with a pure black core, a 1 px hard edge, a 10 px pale-pink rim and 15 px of saturated
     violet.
   - Each frame they get 80-90 px longer and about **half as thick**: median arm width 75 → 75 → 46 → 18 → 9 → 2 px.
   - They end as dotted lines at f163-164 and are gone at f165: 8 frames.
   - Why: a black core reads against both the pale sky and the dark ground, where a white core would vanish in the
     sky. Getting longer while thinner sells speed and keeps the weight even, and the dashes dissolve it instead of
     switching it off.
3. **Trails that die by thinning (c2 3.55-3.65 s, f171-175).**
   - Solid black jagged ribbons with 1-2 px edges.
   - Width 28-43 px → 10-13 px in 50 ms → gone by about 100-150 ms. The newest segment, near the figure, is the
     thickest.
   - Why: the line stays black to the end, so it never turns into a grey smudge, and the thick head points at the
     figure.
4. **Dark accents inside glow are normal-blended deep hues, not neutral black (c1, c4, c2, c3).**
   - c1 f626: dark blades (121,13,0) inside the fire. f470: torn shards (62,0,1) that are darker than the sky they
     cover, which proves they are not additive.
   - c4 f61: thin navy (3,19,105) arcs riding the outer edge of the burst as a wave front.
   - c2: black shards flying out radially (near-black pixels 7 % → 21 % in 7 frames, f152-159), and dark flecks
     (7,25,0) in the bright orb shot.
   - c3: cel shapes with a dark outline band, for example wind (53-89, 20-27, 40-74) darker than the sky (f144), and
     flames with a (102-160, 0-38, 0) halo (f358).
   - Why: they separate overlapping layers of one hue, show which is in front and give an additive mass a hard edge.
   - Without them: the body reads as one flat glow, and paused frames have no wave front.

### C. White is rationed, and it often comes second

1. **Black first, white later (c4).**
   - While the target is black (burst +0 to +3 frames), the burst box holds almost no white: 85-140 px above 245, out
     of about 900k.
   - A separate white star or cone flare rises at **+7 to +9 frames**, lasts 4-5 frames and is gone by +11.
   - It is the same in all three finishers (B3 f68, B12 f320, B20 f695; `c4/chart_finishers_grade_black_white.png`).
   - Why: the hit gets two peaks about 0.12 s apart. The first is dark: contrast, silhouette, saturated colour. The
     second is light, and makes the burst "release" instead of fading.
   - Without it: putting the white at onset, as c4's lighter hit B2 does, gives one peak and a paler burst.
2. **A white budget over the whole piece (c2).**
   - From 1.9 to 4.9 s the most saturated green of the clip has 0.00-0.06 % white pixels.
   - The orb climax (6.0-8.1 s) averages 8.8 % white, with a 15.4 % peak at f398.
   - Why: the climax is unmistakably the brightest moment without changing hue.
   - Without it: white spread evenly makes the orb "more of the same".
3. **White only in thin cores (c1).**
   - In the tornado's sustain only 15-30 % of the fire pixels reach yellow-white.
   - Each band has a 12-15 px white core in a band about 65 px wide, set **off-centre**: a long soft yellow fade on
     one side and a hard edge on the other (f626).
   - Red sits at 240-255 everywhere and the hue is carried by green: rim (251,67,27), orange (252,155,65), yellow
     (254,234,146).
   - Why: the hard bright edge gives each band a leading edge, so it reads as a moving blade, not a neon tube.
   - Without it: above about 30 % white the column becomes a blob and the swirl is lost.
4. **One shaped flash frame, wider than what follows.**
   - c1 f535-536: a white-hot ground "pancake" about 450 px wide with a thin pillar, about 30 % wider than the column
     that follows. It is gone by f537. The colour runs orange to white in about 50 px (G jumps).
   - c4 f176: a lens-shaped white flash about 1,100 px wide, with 87k white pixels, then 7.3k the next frame
     (**-92 %**). It follows a red needle (f174) and dark radial rays (f175). Afterwards it breaks into horizontal
     segments with dark smears along the launch.
   - c2 f434: a one-image white-green dome at the base of the pillar.
   - Why: it marks the footprint and gives the single peak-white moment. At 60 fps one frame reads as a hit, where
     four frames read as a lamp.
5. **Cool whites, one warm accent (c2).**
   - Stroke cores are mint white, with B 20-25 above R (f076, about 70 px plateau).
   - The final pillar alone has a lime-cream core (f449), which marks the finale as a different, heavier energy.

### D. Motion blur and smears: effect, camera or edit?

| Smear | Clip, frames | Source | How we know |
|---|---|---|---|
| Full-frame softness at each cast | c1 f31, f266, f534, f781 | engine BlurEffect | Same in all directions, hits static objects, GUI sharp, clears in 10-12 frames |
| Needles and stretched lens shapes | c4 f61-63, f176-182 | effect | Grid lines sharp in the same frames |
| Dark horizontal smear streaks | c4 f177-183, f665-668 | effect, normal-blended | Darker than the background; grid sharp |
| Black jagged ribbons | c2 f024, f169-186 | effect geometry | Hard 1-2 px edges on a flat background |
| Parallel diagonal or radial streaks | c2 f127, f142-150, f236-244 | speed-line geometry aligned to a real camera move | The small trail and the character stay sharp |
| Horizontal flame wall with black gaps | c3 f200-208 | effect sheets near the camera, during a camera whip | Staff and hat brim stay crisp inside the wall |
| Huge soft band | c2 f398 | a crescent passing very close to the lens | Its texture is magnified; no post blur |
| Speed ramps, zooms, edit shakes | none in any clip | - | Studio chrome never moves |

### E. Ripples and waves

- **Air-ring tunnel** (c4 11.08-11.40 s, f665-684, left half).
  - 4-5 frosted white crescents stand across the knockback path like the rings of a tunnel.
  - They form by f666-669, rise slightly and fade over about 18 frames.
  - They are normal-blended: grey-white against the light sky, never clipping.
  - They make the path readable after the body has stopped.
- **Dark wake arcs on the ground** (c1 f63-67, f572-590, around the base).
  - Navy crescents 25-30 % darker than the ground, in bands 40-60 px apart, each growing and fading over 6-10 frames.
  - A ripple in reverse: dark wakes show the spin spreading into the ground and keep the base from floating.
- **Rings that grow and break** (c3 f315-325).
  - A thin rainbow ribbon about 13-20 px wide grows 400 → 930 px in about 100 ms. Its stroke does not scale with the
    diameter.
  - It breaks into arcs over 2 frames (31k → 12k → 0.7k px) instead of fading, so the end is crisp.
- **Wave front from dark arcs** (c4 f61-67): see B4.
- **Ground ripple and decals** (c4 f15-32, f64-80).
  - Grey crescents lie flat and expand slowly.
  - Dark-red decals stay about 1 s, so the place stays marked after the glow is gone.

### F. Liquid-like motion

- **c2 vortex (f043-061, crop `c2/crops/vortex_liquid_f053_full.png`).**
  - Bright blobs with curling ends, **darker inner contour lines** following the blob shapes, and separate round
    droplets with dark outlines.
  - The contour lines show surface tension and fold direction; the droplets show the mass can break apart.
  - Without them the same shapes read as smoke or fire.
- **c3 ink drop (f321-325).**
  - A dark blob, core (50,15,22). At f324 it jumps about 250 px and stretches into a 2:1 teardrop along the move;
    at f325 it is round again.
  - Its rim heats up frame by frame: magenta → red → orange → pale yellow.
  - Stretch-and-recover is the liquid read.
- **c4 air spheres (f98-128, f220-245).**
  - A white translucent swirl sphere spins around the spinning or launched body, with red and violet blade trails
    orbiting on opposite sides of its rim.
  - It reads like water spinning in a bowl.
- **c2 pillar (f436-516).**
  - Flat liquid sheets swirl on the ground and sweep **between the camera and the beam** for 1-3 images.
  - This gives parallax and hides the loop.

### G. Colour shades and contrast

- **Hue carried by one channel (c1).** The fire keeps R clipped and moves only G: the whole column reads as one hot
  object, and its hue steps stay clean.
- **Additive over sky changes hue (c1 f45, f866).** The red halo reads lavender against blue sky, (233,122,134) next
  to (54,70,119), and plain red over the dark ground. It looks backlit.
- **Normal blend keeps complementary accents pure (c3).** A yellow ring stays (250,255,10) over magenta (239,97,233);
  additive would make it near white. The cel look (flat light core, saturated rim, dark outline) is what makes c3
  look drawn.
- **Warm specks in a cool mass (c4).** Orange embers of 8-12 px next to the violet burst (f36-40, f61-64) give depth
  and separate the foreground. Red moves use a full red palette and never mix with violet, so each colour is its own
  ability.
- **Background hue flow (c3 f215-249).** Two-tone background shapes sweep the hue wheel at 500-1200 degrees per
  second, which keeps static close-ups alive. They stay cool behind the warm character.

### H. Rhythm, anticipation and after-beats

- **The darkness inhale.**
  - Every big pop comes after a darker beat of 50-150 ms.
  - c2's pop-to-pre luma ratios are 2.1-2.9x (f024, f093, f167, f293).
  - c3 has dark dips at 3.73 s and 5.33 s before its earlier releases, and the black ramp before the explosion.
- **Direction first, size second (c4 f61-67, f313-319).**
  - For 2-3 frames the burst is a lens-shaped sheet along the strike diagonal, with needles running past it.
  - From the 4th frame it becomes a dome or vortex centred on the body.
  - The viewer reads which way the strike went before how big it was.
- **Converge to a point, then fire one line (c3).**
  - A sigil shrinks into the pupil with an accelerating ease-in: 520 → 60 px over about 167 ms after a 100 ms hold
    (f159-169).
  - The orb contracts to the staff tip (f327-339).
  - One line fires to the target (f344), a small red star appears there (f345), then the burst.
  - The burst's place is known one frame early.
- **A pulsing sustain (c3 7.28-9.90 s).**
  - The core re-pops every 0.10-0.13 s: 0 → 460 px in about 50 ms, then smaller, then again. Its peaks grow from
    about 460 to 620 px.
  - White puffs come every 0.30-0.36 s (about 3 Hz).
  - Crimson frames, plus one dark-red frame (f417).
  - The 2.7 s explosion never becomes a static ball.
- **Crackle by re-spawning (c2 orb f320-336).**
  - Crescent arcs at unrelated tilts each live 1-2 images.
  - The core flickers white / green every frame, then locks to white at f338 ("charging", then "full").
  - Many tilts read as a sphere; a spinning mesh would read as a disc.
- **Vanish, then reveal (c4 f659-668).**
  - The target is **gone for 4 frames**.
  - It then reappears far away as a dark silhouette, with a two-tone wedge trail (red under violet) pointing back
    along its path, a white flash and the air-ring tunnel.
  - The motion is never shown, only its result, so the reveal hits harder.
- **Staged dissipation (c1 f212-260, f450-485, f726-748).**
  - The fill and the ground glow switch off first, leaving a clean helix skeleton (6-10 frames).
  - The helix then unwinds, dark maroon torn shards are flung out, and a glowing ground ring is last.
  - Each stage removes one layer, so the end is an event, not a switch.
- **Cut fast, hold the payoff (c3, cinematics only).**
  - About 15 cuts in 4.45 s (shots of about 0.3 s), each hidden under an in-world wash: a 1-frame white blob, a
    violet wash or a sky-only hue flash.
  - Then one 2.8 s held shot for the explosion, with a slow ±25 px sway and no shake.

### I. Subtle on a paused frame, but they carry the clip at speed

- c1's world-only frame (f534): it looks like a mistake when paused.
- c4's 2-frame magenta body before the black: it is the beat that makes the burst land.
- c4's grade: on a still, the sky just looks "bluer". At 60 fps the one-frame snap and slow release are the main boom.
- c1's lavender halo against the sky, which makes the column look backlit.
- c2's coloured rim on the black figure. It is 2-4 px, and it keeps the "energy" read inside the grey frame.
- c4's navy wave-front arcs, 3-5 px wide.
- c3's 1-frame dark-red veil inside the sustain.

## 2. How the layers work together

| Role | c1 tornado | c2 cutscene | c3 explosion | c4 combo |
|---|---|---|---|---|
| Impact | world-only frame (blur, grade, kick), then a 1-frame pancake flash | flat-green frame on the cut; grey frame on contact | sky ramps to black over 4 frames; 1-frame washes on cuts | grade snap (dip, light or deep blue); 1-frame lens flash |
| Main shape | additive band stack, R clipped | black figure and trails; white-core spike ring; orb | violet needle dome, re-popping | directional sheet, then dome; black-core X |
| Eye leader | off-centre white cores | white crackle at contact; thick head of each trail | contracting point; one line; 4-point star | black body at the centre; late white star |
| Speed | tapered bands, 2-3-frame stroke turnover | thinning trails; speed lines matching the camera | first pop +220 px in 17 ms; rising puffs | stretch-and-thin X; needles; dark smears |
| Depth | maroon blades; lavender halo; ground wake | black shards; dark flecks; foreground sheets | dark ink drop; dark core with bright ray tips; edge crescents | navy wave-front arcs; orange embers |
| After-beat | skeleton → shards → ground ring | vortex peak 370 ms after contact | 3 Hz puffs; dim to black | air arcs, decals, air-ring tunnel |

In every clip, **the brightest and darkest layers have separate jobs**. White leads the eye, and it is rationed. Dark
draws the form: the figure, the cut, the wave front, the shards. Colour carries the energy between them.

## 3. Our own Studio test: the darkening grade on RoseMoon's finisher (measured 2026-12-08)

**Set-up.** The test place, Play client. We played RoseMoon rm1e's finisher at speed 0.25 with the "side" camera,
three times:
1. as built (no grade);
2. with a ColorCorrection snapped at the contact frame: TintColor (222,214,255), Brightness -0.2, Contrast 0.4,
   Saturation 0.15. It holds 0.033 game-s, then releases Quad In over 0.42 game-s;
3. an earlier take with a lilac tint (230,150,255), and one with a white flash (Brightness +0.35), both fired about
   0.15 game-s early.

**Evidence.** `lab:captures/study/grade_ab_2026-12-08/` (`none.mp4`, `dark2.mp4`, `dark.mp4`, `white.mp4`, the
`*_metrics.csv` files, `grade_ab2_sheet.png` and `grade_ab_sheet.png`). Scripts: `lab:tools/refstudy/grade_ab.py`
and `grade_ab_sheet.py`.

| Measure (540 x 276 frames) | No grade | Darkening grade |
|---|---|---|
| Ground luma at the burst | 109 | 44-46 |
| Sky luma | 147-153 | 93-98 |
| Saturated pixels (max-min > 120), burst frames +0 to +6 | 14-18k | 47-51k (**about x3**) |
| Pink pixels, same frames | 14-16k | 15-18k |
| White pixels (all > 240) | 4-9k | **0** for the hold and at least the first 0.35 game-s of the release |

**What it showed:**
- The burst became the brightest and most saturated thing on screen, and the pink and teal both held: the sheet
  shows deeper magenta strands and a darker blue world. This is c4's mechanism, reproduced.
- **The grade also removes white.** No pixel stayed above 240 while it was on, the effect's own cores included. So a
  ColorCorrection darken gives c4's "dark beat first, white second" order by itself: the whites come back as it
  releases.
- To keep a white star on the dark beat, darken the world instead, as c3 does (sky or backdrop, effects at
  LightInfluence 0). That route is **not tested** here.
- **The tint must lie in the effect's own hue family.** The lilac tint (230,150,255) turned RoseMoon's teal partner
  blue. A near-neutral cool tint (222,214,255) kept both hues. c4's violet effect under a blue tint works because
  they are one family.
- **The grade must snap on the contact frame.** The early takes darkened the swing instead, and the strike then
  arrived in a world that was already recovering.
- Not judged by the client. Rule-of-thumb numbers, not a locked recipe.

### 3b. The black-figure A/B on the same finisher (measured 2026-12-08)

**Set-up.** The same finisher, speed and camera. Four takes:
1. none;
2. **black**: fill black at contact;
3. **hue**: pink #ff4fb4 at FillTransparency 0.2 for 2 game frames before contact, then black;
4. **teal**: pink, then RoseMoon's deep teal #0f5c6b, for its "not black" brief.

**How it was built.**
- The fill drives RoseMoon's **own** target Highlight (`RM_TargetOutline`), so no second Highlight is added to the
  model.
- The black fill holds 4 game frames, then FillTransparency → 1 over 0.1 game-s while FillColor → wine #5e1040.
- It is triggered by the hit-3 contact event: the outline's OutlineTransparency snaps to 0 on every hit.
- The pink frame is scheduled from the hit-2 event, plus the measured gap (3.500 s real = 0.875 game-s, hit-stops
  included), minus 2 frames. It landed 0.129-0.132 s real (about 2 game frames) before contact.

**Evidence.** `lab:captures/study/fill_ab_2026-12-08/`:
- the takes;
- `*_fill_metrics.csv`;
- `fill_ab_crop.png` (2x crop on the target, aligned on the burst);
- `fill_ab_grid_preview.mp4` (2x2 grid: three loops at real speed, then one at quarter speed).

Script: `lab:tools/refstudy/fill_ab.py`.

| Measure (target box, 540 x 276 frames) | none | black | hue | teal |
|---|---|---|---|---|
| Near-black pixels, burst +0 to +3 | 0 | 1,038-1,403 | 1,151-1,395 | 0 (a teal figure of luma about 77 against a burst of about 200) |
| Flat pink fill before the burst (-3 to -1) | 0 | 0 | 950 | 951 |

**What it showed:**
- **Readability.** Without the fill, the dummy is a grey smudge behind white streaks from burst +1 to +7. With
  black or deep teal, the figure is a crisp silhouette from the burst's first frame, and the contact point is
  unmissable. Deep teal reads almost as strongly as black, so a "not black" brief can still use the device.
- **Cost.** The fill also covers every effect layer that crosses **in front of** the body. RoseMoon's cut line and
  white streaks through the target vanish over the body for those frames, so the figure reads as a cut-out laid on
  top. In c4 the burst sat around and behind the body, so nothing was lost. Place the hit's own layers around the
  body, or accept the cut-out look for 4 frames.
- **The pink frame** shows as a flat pink body 2 frames before the burst. Whether it makes the burst land "on the
  beat" needs judging at real speed (the grid preview). Not judged by the client.
- **Harness note.** Finding the Highlight by name in a re-run can hook the previous cast's copy, which is still
  waiting for its delayed destroy. Take the new instance (not present before `play`).

## 4. Roblox techniques for the strongest findings

For each technique: the layer, where it goes, when it appears, how it moves, when it fades, and how to tell the
possible methods apart. "Observed" numbers are from the clips; the build is inferred.

**T1. Hit grade ladder (A).**
- **Layer:** one ColorCorrectionEffect for hits, in Lighting, client only.
- **Appears:** snapped on the contact frame (In = 0), or 1-2 frames earlier with a body fill (T2).
- **Settings:**
  - Light hit: Contrast +0.3 to 0.35, Brightness -0.05, release 0.17 s.
  - Finisher: our tested values, Tint (222,214,255), Brightness -0.2, Contrast 0.4, Saturation 0.15. Or c4's
    deep tint (125,128,255) for a blue-violet effect. Hold 2 frames, release 0.40-0.45 s (Quad In for a held look,
    Quad Out for a quick one).
- **Fades:** by tween. `Kit.flash({ Brightness = -0.2, Contrast = 0.4, Saturation = 0.15, Tint = "#ded6ff", In = 0,
  Out = 0.42 })` does the snap and a Quad Out release, with no hold; use your own tween for the hold.
- **Telling methods apart:**
  - ColorCorrection dims everything: the effect's brightest percentile falls.
  - A sky or backdrop change keeps it.
  - A Saturation -1 frame gives exact R = G = B on the world, which no Part overlay can make.

**T2. Body fill sequence (B1).**
- **Layer:** a Highlight on the target.
- **Sequence:**
  - FillColor = the effect's hot hue, FillTransparency 0.2, for 2 frames, with no effect spawned yet.
  - Then FillColor black, FillTransparency 0, OutlineTransparency 1, for 3-4 frames. The burst spawns now.
  - Then tween FillTransparency to 1 over 0.1 s while FillColor moves toward a dark hue tone.
- **Caution:** a Highlight fill draws over every particle on the body (`craft/anti-patterns.md`). Put the burst
  emitters around or behind the body, never on it, and use the fill only for these few frames.
- **Telling methods apart:** a Highlight fill is flat (every face the same RGB). Recoloured parts keep lit top faces.

**T3. Black-core slash with a hue rim (B2).**
- **Layer:** two camera-facing blades crossing the target. Each is a hard black core (LightEmission 0,
  LightInfluence 0) with a 1.15x additive rim copy behind it (ZOffset -1).
- **Moves, per 60 fps frame:**
  - Length x1.3, x1.6, x1.9, x2.1.
  - Thickness x1.0, x0.6, x0.25, x0.12.
  - Life 8 frames, with the last 3 frames on a dashed texture or a line of dots.
- **With Beams:** the strip must be tall, because Beams draw X across the width. Tween the widths down while the
  attachments move apart.

**T4. Trails that die by thinning (B3).**
- **Layer:** a trail or Beam whose width falls x0.3 in 50 ms and is gone at 100-150 ms, with Transparency held.
- **c2's way (inferred):** chains of thin Parts under one Highlight, black fill with a coloured outline. That counts
  as one Highlight against the ~31 limit.
- **Telling methods apart:** a Roblox Trail cannot take an outline, and a grade tints it. A Highlight rim survives
  the grade.

**T5. White as a second beat (C1, C2).**
- **Layer:** a separate star or cone-flare emitter, white, LightEmission 1, Emit 3-4.
- **Appears:** at burst +7 to +9 frames (+0.12 s). Lifetime 0.08 s, Size 0 → peak at 0.02-0.05 s → 0.
- **Measure:** white pixels below 0.02 % of the burst area in its first 4 frames, peaking at +7 to +9.
- If T1's darken is on, the whites stay suppressed until it releases (section 3): time the flare to the release, or
  darken the world instead (T7).

**T6. One shaped flash frame (C4).**
- **Layer:** a flat squashed billboard: Squash -1.5 for a pancake, a 5:1 ellipse for a lens. White core, hue rim,
  Size about 1.3x the following shape's half-width.
- **Life:** **one frame** (Lifetime 0.017-0.03 s). Optional build: a 1-frame needle, then 1 frame of dark rays,
  before it.
- **Measure:** white pixels should fall by more than 90 % on the next frame.
- **Difference from the kit's whiteout row** (2-3 frames, `craft/README.md`): that is a full-screen or core whiteout;
  this is a shaped flash.

**T7. Darkness inhale / sky to black (A, H).**
- **Layer:** the sky or a backdrop (an inverted sphere MeshPart, or a Sky swap plus an Atmosphere tween), with every
  effect layer at LightInfluence 0.
- **Moves:** over 4 frames (about 0.07 s) through the effect's hue to black: lavender → magenta → plum → black for a
  violet effect. The burst fires on the first black frame.
- **Do not** use ColorCorrection or a ScreenGui for this. Both dim or cover the effect.
- Not yet built in this kit.

**T8. Normal-blended dark accents (B4).**
- **Layer:** thin crescent arcs at the burst's outer edge (c4: (5,20,105), about 0.6 % of the burst diameter, 6-8
  frames, scaling out with the burst), or torn shards (c1: (225,30,7) → (120,13,0) → (62,0,1), LightEmission 0,
  15-25 % of the bright band count).
- **Check:** if a "dark" layer comes out brighter than the sky behind it, it is blending additively and is wrong.

**T9. Off-centre core strip (C3).**
- **Layer:** a tall strip texture with a white line 20 % of the width, centred at 65-70 %. A long soft fade on one
  side, a hard drop on the other.
- **Use:** on curved Beams or band meshes, with the hard edge leading the motion.
- **Test:** against a symmetric glow strip, the spin direction should read on a still.

**T10. Pulsing sustain (H).**
- **Layer:** the core needle emitter fired with `:Emit` every 0.10 s (10 Hz) instead of a steady Rate.
  - Lifetime 0.06-0.1 s, with an ease-out size so about 60 % of the radius is reached in the first frame.
  - A puff emitter on a 0.33 s loop.
  - A colour-variant pop every 3-4 pops.
- **Measure:** the burst radius should oscillate (c3: 200 ↔ 460 px), with white peaks every 0.33 s.

**T11. Staged dissipation (H).**
- **Sequence:**
  - At the end time: emitters off and the ground glow off together.
  - 0-0.25 s: band radius x1.5 and fade, the top first.
  - +0.1 s: Emit 6-10 dark torn shards (Drag 3, Lifetime 0.5-0.8).
  - +0.2 s: one flat ground ellipse shrinks to 0.3x over 0.3 s.

**T12. Waves that hold the path (E).**
- **Layer:** 4-5 open-ring meshes along a knockback path, every 3-4 studs, facing along the path. Frosted white,
  **normal blend**, Transparency 0.45 → 1 over 0.3 s, size x1 → x1.3, rising 0.5 stud.
- **Ground wake:** flat dark crescents (LightEmission 0, Transparency 0.65, 25-30 % darker than the floor) spun
  outward.
- **Telling methods apart:** meshes keep perspective (they turn with the camera); billboards always face it.

## 5. Ranked shortlist, each with a with / without test

The rank combines visible contribution, how many of the four clips use it, and how well it carries over to effects
in this kit. Each test changes one thing on the same effect, from the same camera, filmed at 60 fps (or at half
speed, then sped up).

1. **The world darkens on the hit frame (T1, T7).** In all four clips; reproduced by us.
   - **Test:** RoseMoon's finisher with and without T1.
   - **Expected:** saturated pixels about x3, ground luma halved, and the burst the brightest thing on screen.
     Done (section 3).
2. **The hit figure goes black for 3-4 frames (T2).** c4, c2; reproduced by us.
   - **Test:** one finisher hit with and without the fill, then black-at-once vs hue-then-black.
   - **Look for:** can someone point to the contact point on the burst's second frame?
   - **Result:** yes with black or deep teal, no without (section 3b). The fill covers the layers in front of the
     body.
3. **White is held back (T5, C2).** c4, c2, c1.
   - **Test:** the same burst with its white flare at +0 vs +0.12 s.
   - **Measure:** white-pixel peaks per frame (one peak vs two), and the burst's saturation on frames +1 to +4.
4. **Speed as shape: longer and thinner each frame, die by thinning (T3, T4).** c4, c2, c1.
   - **Test:** the same slash at constant thickness and fading vs thinning to 12 % with dashes.
   - **Expected:** the thinning version reads faster and leaves no grey smudge.
5. **Dark accents in the glow, normal-blended, in the effect's hue (T8).** All four.
   - **Test:** the burst or column with and without its dark shards and arcs.
   - **Measure:** the share of pixels with luma under 40 inside the effect; check paused frames for a wave front.
6. **A darker beat before every pop (H, T7).** c2, c3.
   - **Test:** pop after 2-4 frames of Brightness -0.1 vs pop straight from normal.
   - **Target:** a pop-to-pre luma ratio of at least 2x.
7. **One shaped flash frame (T6).** c1, c4, c2.
   - **Test:** flash life 1 frame vs 4 frames.
   - **Expected:** 1 frame reads as a hit, 4 frames as a light source.
8. **Direction first, size second, and one line to the target (H).** c4, c3.
   - **Test:** a burst that is radial from frame 0 vs a 3-frame directional sheet, then the dome.
   - **Look for:** can a viewer say which way the strike went?
9. **A pulsing sustain and crackle by re-spawning (T10).** c3, c2.
   - **Test:** a steady Rate vs 10 Hz Emit bursts plus 3 Hz puffs.
   - **Measure:** the radius over time: flat after 0.2 s vs oscillating.
10. **Staged dissipation and path waves (T11, T12).** c1, c4.
    - **Test:** Enabled = false on everything vs the staged end.
    - **Look for:** the helix skeleton visible for 6-10 frames, and the last thing on screen being the ground ring.

**Cinematics only:** hide cuts under in-world washes, cut fast in the charge and hold the payoff (c2, c3).
- **Test:** a hard cut vs a 1-frame flash cut, watched at normal speed.
- **Look for:** does the flash cut still read as an edit?

## 6. Uncertainties

- Every build method above is inferred. The repeated frames may hide 1-frame details in c1 (its cast 1 flash frame
  was lost).
- Highlight vs recoloured parts for the black bodies is a judgement from flat shading, not proven.
- c3's sky-to-black method is not identified: sky swap, backdrop mesh or Atmosphere. We know only that the effects
  were not dimmed.
- c2's green frames could be a ColorCorrection or a camera-attached part. Its grey frame is certainly a saturation
  effect.
- Our grade test ran at speed 0.25 through `video_capture` (about 29 fps of capture, about 116 game-fps). The numbers
  are per capture frame. It is one effect, from one camera, in Baseplate lighting.
