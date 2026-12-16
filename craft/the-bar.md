# The bar: Storm Eye se5d

**Read this right after `craft/README.md`, before any layer is made.** It sets how high every effect aims before
anyone asks for more.

The client, 2026-12-07, after the se5d films: "i want this level of vfx without having to go much into detail, this
should be the bar for quality of vfx. I shouldnt have to make extra adjustments or prompts to get it to this level."

| What | Where |
|---|---|
| The module (se5d, filmed and approved) | `examples/DemoStormEye.luau` (working copy `lab:demos/src/StormEye.luau`) |
| The record: brief, every round's comment, versions, lessons | `examples/DemoStormEye.md` |
| The recipe: layer stack with numbers, timing, skeleton | `craft/recipes/storm-aura.md` |
| Contact sheets | `evidence/demos/STORMEYE/` (`sheet.jpg` wide orbit, `sheet_close.jpg` the wearer, `sheet_live.jpg` the live orbit, `eye_sharp_check.png` the eye at full size) |
| Films | `lab:captures/demos/STORMEYE/se5d/` (`StormEye_se5d_orbit_1080p60_HLG_TikTok_HQ.mov`, `StormEye_se5d_rig_closeup_1080p.mp4`) |
| Pack asset | 71351349155880 (`InsertService:LoadAsset`, module `StormEye_se5d`) |

The Storm Eye took five rounds and fifteen versions to reach that level. Each round answered a comment of the client's.
**Those comments are now defaults.** The first version shown to the user must already have everything the client had to ask
for. That is what "without extra prompts" means.

---

## 1. What changes for every request

- **A short brief is a full brief.** "Make an aura", "add VFX to my skill", "make this attack look better": the
  builder designs the rest at this level. The user's details refine the design. They never cap it. Do not ask the user
  to name features (an eye, body effects, a surge). Design them.
- **The bar scales with the kind of effect, the ambition does not.** A slash is not a 70-stud storm. It still has the
  seven qualities of section 2, at its own size and length.
- **Nothing below the bar is shown.** Run the checklist in section 4 before the first film goes to the user. A "no"
  means another internal round, not a question for the user and not a caveat in the report.
- **The level question has a new answer key.** Where `craft/self-review.md` asks "would the client call this the same
  level as the demos?", argue it against the Storm Eye. Play its module in the same place, or watch its film beside
  yours. The six demos scored about 75 in review; the Storm Eye is the level the client asked for.
- **Original, not cloned.** The bar is a level, not a look to copy. A new effect gets its own signature, motif, hue
  and rhythm. The Storm Eye's gyre, eye and hexagram belong to the Storm Eye. `SKILL.md` section 1, "Composed, not
  cloned", still holds.

## 2. The seven qualities, and the comment that taught each

| # | Quality | The client's comment | How the Storm Eye does it | The same quality on a small or one-shot effect |
|---|---|---|---|---|
| 1 | **A signature structure.** A big designed shape in motion that the category's references do not have | se1c: "it doesnt have anything CRAZY like the reference did with the like circles of vfx ... looks bland next to it ... I want this vfx to be GENERATIONAL" | The gyre: four giant tilted rings (radius 22-36, tilt 30-46 deg) precessing like a gyroscope. A funnel wall on four levels, each turning on its own period. Twelve helix wind ribbons. | Slash: a designed form beyond the crescent (a rend, a fan of afterimage blades, a ring of cuts). Projectile: a head with turning structure. Hit: a geometric burst (rings, sigil, star) that opens on the contact. |
| 2 | **Rhythm with escalation.** A beat, and a bigger event every few beats with an anticipation before it | se2b: "Push it further" | A heartbeat every 1.6 s (plus or minus 0.08 s): shock ring, gyre flares rippling 0.07 s apart, column surge (widths x2.4, decay exp -7t), a ground strike, the sky eye 0.12 s later. Every third beat a surge, with an inhale 0.42 s before it. | One-shot: tell, inhale, the hit frame, a second beat (aftershock), a designed tail. Combo: every hit a step bigger, the finisher biggest. Persistent: the same as the Storm Eye. |
| 3 | **A filled centre.** One bold focal object with a dark mass behind its bright lines | se3b: "it looks empty. theres like nothing to fill the center. Again be creative" and "i want sols rng type of cretivity and quality" | The Tempest Heart at 15 studs: a white-hot star core in front of a dark hurricane halo (smoke puffs at LE -1.2), three gyroscope rings with comet electrons, a hexagram of thunder orbs facing the camera, plasma tendrils. | The contact point, the projectile head or the orb core carries the brightest point of the effect, with a dark shape behind it. No zone of the frame is an empty gap. |
| 4 | **A crowning motif that acts.** Every column, beam or line ends in a designed shape; one motif made only of light reacts to the rhythm | se5: "at the top where the beam sits add like an eye made purely out of vfx" | The Storm's Eye at 46 studs: lids of Bezier Beams with lightning crawling along them, an iris, a slit pupil, a catchlight, a dark storm socket. It glances, squints on the inhale, stares on the surge, throws lashes on every beat. | Beam: a designed end (impact, crest, sigil). Slash: an end flourish. Projectile: a shaped impact. Aura: a crown. A motif with character fits most themes (an eye, a sigil, a mouth, a crest), drawn only in light. |
| 5 | **The wearer carries the power.** The body of the caster (and the target, on a hit) shows the effect | se5: "Make the rig in the middle have the vfx on too" | A ForceField-material shell on every limb (x1.1, welded, flashing on the beat), an outline-only Highlight, energy flames and crawling arcs on every limb, glowing eyes streaming light back, orbs in the hands, two small gyroscope rings round the body. | The weapon, arm or hands glow and wind up; the eyes glow on an ultimate; the body flashes on release; the target gets a hit reaction on its body. |
| 6 | **Polish proved, not assumed.** Each hero element is checked alone and at viewing distance before anyone sees it | se5: "the vfx could be polished and made a bit better" | An isolation still with every other emitter off showed the eye glows were there but lost in glare (moved, enlarged). A solid test Beam showed the lid strips lit only the middle fifth (widths x4). The Highlight fill hid every body particle (outline only). | The same three tests on every effect, plus a white-out frame count (section 4). |
| 7 | **A delivery film of the same quality.** The film is part of the effect | "why is the video low framerate and quality", "60 fps, and try to improve the resolution", "the quality looks horrible when uploaded", "also use hdr again", "why vertical? i want it landscape" | Landscape 1920 x 1080 at 60 fps from a half-speed take, an orbit camera, an HLG HDR copy for TikTok, sizes that fit a phone. | Every effect. Section 5. |

## 3. The composition, zone by zone

A bar effect has no undesigned part of the frame. For a persistent or big effect, design every zone below and give
each its own motion period (no two layers on one period, `craft/README.md` rule 6):

| Zone | Storm Eye | Job |
|---|---|---|
| Floor | a moving seal: see-through storm shadow, spiral arms at three speeds with dark partners, rings sucked inward, dust round the foot, a gale ring | ties the effect to the ground and shows its area (rule 14) |
| Body | the wearer's power (quality 5) | says who owns the effect |
| Near volume | wisps, arcs and sparks round the body | the small scale (rule 5) |
| Structure | the funnel wall, helix ribbons, the gyre | the signature (quality 1) and the large scale |
| Centre | the Tempest Heart | the focal point (quality 3) |
| Crown | the light column and the Storm's Eye | the terminus (quality 4) |
| Events | ground strikes, arcs between rings, the heartbeat, the surge | the rhythm (quality 2) |
| Start and stop | an inhale, the ignition flash at 0.55 s, the wall rising level by level, the eye opening from 1.3 s (fully open at 1.75 s); on Stop a collapse into the eye, a last flash, falling rocks | the effect arrives and leaves; it never pops |

For a one-shot effect the zones become phases: the tell, the inhale (anticipation), the hit frame (one focal shape and
a brief white, rule 10), a second shape (aftershock, the signature opening), and a designed tail and residue.

Value budget (what kept the Storm Eye from washing out): stagger flares (0.07 s apart, not all on one frame), keep
the swirls in the hue (cyan, not white), give thin bright lines a dark backdrop (smoke puffs at negative LE, not a dark
glowSoft), and keep the surge peak to a bright frame of about 0.15 s, not a white-out.

## 4. Before the first film goes to the user (every answer yes)

Answer from a real-time film at the gameplay camera, plus one orbit pass. Write the answers in the revision log.

1. Is there a signature structure no reference of the category has, readable at the gameplay camera?
2. Is there a beat, and a bigger event with an anticipation before it?
3. Is the centre (or the contact point) filled by one bold focal object, with a dark mass behind its bright lines?
4. Does every column, beam and line end in a designed terminus, and does one motif act on the rhythm?
5. Does the wearer's body carry the effect, and does a target react on its body?
6. Has each hero element been seen **alone** (every other emitter off) at the film's camera, and is it still visible
   with everything on?
7. Has every strip texture on a Beam been measured with a solid test Beam (Texture "", red), so no lid, line or ribbon
   is a hairline?
8. Is there no Highlight fill on a body that carries particles (outline only)?
9. Is the peak white 3 frames or less, are flares staggered, and does the colour stay in the hue?
10. Does every zone of section 3 have a designed layer, is nothing still, and is no period shared?
11. Are the start and the stop designed (inhale, ignition, collapse)?
12. Beside the Storm Eye (its module in the same place, or its film side by side), would the client call it the same
    level? Argue it from the films in two or three sentences.
13. Is the delivery film made to section 5?

## 5. The delivery film (default for every film sent to the user)

**Preview or final.** A preview or test effect (client review, 2026-12-08, on the RoseMoon test combo: "for previews like
this you dont need the best quality videos") gets ONE plain SDR film: `delivery_film.ps1 -Routes sdr`. The HQ master,
the HLG TikTok copies and the nits check below are for a final meant for posting, or when the client asks for them.

**Format.** Landscape 1920 x 1080 at 60 fps. Vertical only when asked. The gameplay camera, plus an orbit round the
effect (the Storm Eye's: radius 74, height 13, looking at the effect's centre plus 19 up, one turn in 26 s).

**60 fps from a 30 fps recorder.** `video_capture` records about 30 fps, with jittery frame spacing, at about 20 Mbps
and 2160 x 1104. So film at half speed and play the result back at double speed:
1. Give every effect module a `speed` option (the Storm Eye's `M.demo({ speed = 0.5 })`). It scales every module
   clock (`dt * speed`), every emitter `TimeScale`, Beam `TextureSpeed` and tween time. `Kit.loop` already slows loop
   emitters and loop beam scroll.
2. `Kit.play` sets its intro items' `TimeScale` back to 1 when the intro ends. After the intro (about 4 s real time),
   set `TimeScale = 0.5` on every non-loop emitter of the effect, and on the rig's emitters.
3. Drive the camera at half its angular rate from your own `RenderStepped` connection.
4. Record about 25 s. Find the first frame of the camera sweep with a difference scan of a floor patch.
5. Encode with `setpts=0.5*(PTS-STARTPTS)` and `-fps_mode passthrough`: every frame unique, about 60 fps. Never
   resample with `fps=`: on the variable-rate source it duplicated 18 % of the frames.

`testing/delivery_film.ps1` does steps 4-5's encode and the grades below. Review films stay real time; the half-speed
take is for the delivery film only.

**Picture.** Crop the take to 16:9, then lanczos to 1920 x 1080, then `cas=0.4` sharpening in 16-bit RGB.

**For TikTok: HDR as HLG, like an iPhone HDR clip.** HDR10 (PQ) came out flat on TikTok. HLG worked:
- BT.2020 primaries, `arib-std-b67` transfer, HEVC 10-bit, `hvc1` tag, `.mov`.
- Graded with `testing/delivery_luts.py`'s `bf_hlg_tiktok.cube`: SDR white x3, cores up to 1000 nits, knee at 0.65.
- Measure the result with `testing/hlg_nits.py`. The se5d film measured a median of 163-185 nits, p99 985, and 43-47 %
  of the frame above SDR white (203 nits).
- Tell the user to post from the phone app with the high-quality upload on. In the feed, landscape shows as about
  1080 x 608, smaller and softer than vertical.

**Sizes.** The client's phone takes 72 MB. The app sends files to the phone only up to 30 MiB. So make two:

| File | Settings | se5d, 10 s |
|---|---|---|
| `_HLG_TikTok_HQ.mov` (the master) | x265 CRF 14, preset slower, `no-sao`, `deblock=-1,-1`, `psy-rd=2`, `aq-mode=3` | 62 MB, 50 Mbps |
| `_HLG_TikTok_small.mov` (for the phone through the app) | x265 CRF 19.5, preset slow | 26 MiB |

Send the master (it shows in the desktop app) and the small copy (it reaches the phone). Busier effects make bigger
files at the same CRF: check both sizes, and raise the CRF in steps of 0.5 if one is over. Measured: the Ninefold
aura of light (nf1g, 12.85 s) fitted at CRF 15 / 20.5; its meshed fur version (nf2j, 13.7 s, fine strands on nine
tails) needed CRF 16.5 / 21.75 (65.8 MB and 28.0 MiB). Re-encode one route at a time with `-Routes`: a second run on
the same tag rewrites a file the first run is still probing.

## 6. How the Storm Eye was iterated quickly

- One change set per version, a new pack asset per version (POST, never PATCH), a version table with the verdict of
  each film (`examples/DemoStormEye.md`).
- In Play: the server loads the new asset into `VFXSkill.Demos` under a new name, and the client requires it. No
  stop and restart.
- When something does not show, prove why with one still: turn everything else off, or swap the texture for a solid
  colour. Three of the five rounds' problems were found that way.
- Every lesson goes into the record, then into this package: `craft/anti-patterns.md`, the recipe, and the measured
  facts in `references/lessons-learned.md`.
