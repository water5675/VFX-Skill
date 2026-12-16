# Recipe: storm aura (Storm Eye se5d, big domain aura, THE BAR)

> **Status.** Approved by the client as the quality bar for every VFX on 2026-12-07. Module
> `examples/DemoStormEye.luau` (2114 lines, `M.VERSION = "se5d"`, line 48); record `examples/DemoStormEye.md`.
> Size: about 50-73 studs across (Carnage's size, the brief) and 46 studs tall (the eye's centre). What the code
> spans: funnel 34 studs across at the foot and 51 at the lip (27.2 up); gyre rings to 72 across; gale lines to about
> 90 across; the Storm's Eye centred at 46, its upper lid at 52.2.
>
> **How to use it.** Read `craft/README.md` first. This page teaches a *domain* aura: a field tens of studs across
> round one character. Rebuild the level, not the storm: **re-compose** (your own zones and motif), **re-colour**
> (move the whole value ladder of section 4 together) and **re-scale** (section 5). Shipping this stack renamed is the
> prohibited shortcut (`SKILL.md` section 1, "Composed, not cloned").
>
> "Line N" is a line of `examples/DemoStormEye.luau`. Where the record and the module disagree, the module is quoted
> and the record's version is noted. Numbers marked *derived* are arithmetic on the code; *estimated* means from the
> code, not measured on film.

---

## 0. The turnaround in one page (read this first)

Brief (record lines 3-6, module lines 5-6): "create a great high quality big aura like the one in studio ... I want
it like that size, but be unique on how it will look" and "be creative and unique, it should look very cool". The
reference was Carnage: flat discs, fog curtains and falling sparks in one red (line 9).

| Round | What the client said / saw | What it exposed | The change that answered it |
|---|---|---|---|
| se1a | first film | a dark cloud blob filled the funnel: wall emitters at ShapePartial 0.8 filled 80 % of the disc, puffs up to 18 studs | se1b: ShapePartial 0.08-0.2 (a rim band), smaller puffs, milder dark (LE -1.3), needles locked and short |
| se1c | "it doesnt have anything CRAZY like the reference did with the like circles of vfx ... looks bland next to it ... I want this vfx to be GENERATIONAL" | a clean funnel with no signature motif and no rhythm | se2a: the gyre (four giant precessing rings), the sky eye, the floor whirlpool, a 1.6 s heartbeat |
| se2a | washed out to white | four swirl stacks plus flares at Br 9 on one frame | se2b: swirl sprites on two rings only, cyan not white, darker ink rings, flares rippling instead of together |
| se2b | "Push it further" | one clock only; bolts were straight pale bars | se3a: a surge every third beat with a 0.42 s inhale, the gale, a heart on the body, spin warp, arcs between gyre rings. se3b: every bolt a polyline re-rolled 30 times a second |
| se3b | "it looks empty. theres like nothing to fill the center. Again be creative" and "i want sols rng type of cretivity and quality" | the eye of the storm had nothing at its focal point | se4a-d, the Tempest Heart at 15 studs: star core, dark hurricane halo, gyroscope with electrons, a hexagram sigil that faces the camera, plasma tendrils, a helix spine |
| se4a-c | (filming) | thin lines lost behind the outer gyre; the hexagram edge-on to a low camera; the dark eye did not show (glowSoft draws only a small blob) | hexagram turned to the camera per frame; dark eye built from smoke puffs at LE -1.2; outer gyre a step quieter; star core at Br 8 (se4d) |
| se5a-c | after se4d: "at the top where the beam sits add like an eye made purely out of vfx. also the vfx could be polished and made a bit better ... Make the rig in the middle have the vfx on too" | the column ended in nothing; the wearer carried no FX of its own; once added (se5a-b), they were invisible under the Highlight fill | the Storm's Eye at the top of the column; the wearer's power (ForceField shell, flames, arcs, glowing eyes, hand orbs, body rings); Highlight to outline only |
| se5d | delivered (orbit film 18.4 s; rig close-up 12.4 s), approved as the bar | lids and sclera drew as hairlines: strip textures light only the middle of a Beam | lid and sclera widths about x4, lid strands on `energy_strip_v` |

**What a first build must already contain, so that no comment is needed:**
1. **A big signature motif of our own.** Rings of effect round the whole field (the gyre), not a bigger copy of the
   reference's shapes (rule 15).
2. **A filled centre.** One bold focal object at mid-height with a dark backdrop behind it and the aura's brightest
   point in it. Not more thin lines.
3. **A terminus at the top.** The column ends in something you read (the Storm's Eye).
4. **The wearer is the source.** Shell, flames, arcs, eyes, hands and orbiting rings on the body; Highlight outline only.
5. **Three clocks.** Everything turns on its own period; a heartbeat ripples through every zone; a bigger surge comes
   every third beat, after an inhale.
6. **Lightning as polylines** with an ink stroke behind, ground strikes with a fork and a cloud flash.
7. **A value budget.** A dark partner for every bright family, flares staggered, Brightness by sprite area, white only
   in small cores (rules 4, 10).
8. **Flat motifs face the camera,** rebuilt every frame on the client.
9. **Measured strip widths** (a solid test Beam) before a Beam gets a width.
10. **A staged start-up and a designed outro.**
11. **Three scales in every frame** (rule 5).
12. **A real-time film in Play,** whole field and a close-up of the wearer, before anyone is shown it (rule 16).

---

## 1. What it is and why it reads high-end

The wearer floats in the eye of a cyan-indigo storm. Ice-white cores, cyan, azure and cobalt light; deep indigo and ink
as the dark partners (palette, lines 111-115). Zones, from the floor up:

| Zone | What it is | Why it reads |
|---|---|---|
| **Floor seal** | see-through shadow, spiral arms at three speeds with ink partners, rings sucked inward, a whirlpool, rolling dust, wind lines spiralling in | a moving seal, never a decal (rule 14); it moves *inward*, Carnage's moves outward |
| **Wall / funnel** | four turning ring carriers (radius 17.4-23.9) emitting locked cloud, hue, gusts, rocks and needles; a crown at the lip (27.2 up) | every particle orbits while it rises |
| **Ribbons** | 12 helix arcs of the funnel as Beams, 4 of them ink | comets: faint thin tail, wide bright head shedding glints |
| **Light column** | four Beams from 6.4 to 44.5 up, climbing rings, streaks | a vertical read for the far viewer; it surges on every beat |
| **Gyre** | four giant tilted rings (radius 22-36) precessing like gyroscopes | the "circles of vfx" the client asked for, as our own motif |
| **Sky eye** | a horizontal vortex at 46 | caps the column |
| **Storm's Eye** | an eye of light at 46, turned to the viewer, in a dark socket | the signature image: it opens, glances, squints and stares |
| **Tempest Heart** | star core at 15, dark halo, gyroscope with electrons, hexagram with chain lightning, tendrils, helix spine, updraft | fills the centre: one dark mass plus the brightest point |
| **Wearer's power** | ForceField shell, flames and arcs on every limb, glowing eyes, hand orbs, two body rings, ice outline | the body is the source and reads from the orbit camera |
| **Lightning** | ten polyline bolt sets: wall arcs, ground strikes with forks, gyre arcs, eyelid lashes | jagged, and it ties the zones together |
| **Gale** | a dust ring (radius 42) and eight wind lines at radius 39-45 | the outer edge moves fastest |

**The three clocks.**
1. **Continuous motion.** 34 carriers turned by the module every frame (section 3.2), each on its own rate; particle
   RotSpeeds are ranges; Beam strips scroll at 2.2-9; wall arcs every 0.18-0.55 s; the eye glances every 0.7-1.8 s.
2. **Heartbeat.** Every 1.6 s (plus or minus 0.08): one pulse that ripples through every zone in a fixed order (3.3).
3. **Surge.** Every third beat, after a 0.42 s inhale: the whole storm releases (3.4).

---

## 2. Final layer stack, exact

**Conventions.**
- `Size` is the half-width in studs. "a > b" = keys at 0 and 1; "a > .4:b > c" adds a key at 0.4; "(e)" is an envelope.
- Transparency uses the same notation. Colours are palette names (2.2): "white > .35:ice > cyan".
- "Rate / Life" = per second at quality 3 (Kit.loop multiplies Rate by 0.45 / 0.7 / 1) / seconds.
- "LE / Br" = LightEmission / Brightness. LightInfluence is 0 everywhere (kit default). "Z" = ZOffset.
- "D" = Delay in seconds after `start()`; Kit 1.1.0 starts a Loop layer that long after the call (VFXKit line 1300).
  Tier 1 unless "T2" (off at quality 1). There are no Tier-3 layers.
- Emitters are Locked unless marked "free" (`loopE`, line 145). `manual()` layers (lines 157-161) get Tier 9, so the
  cue player never fires them; the module calls `:Emit` or `.Enabled` itself. They default to free.
- `flat` = `flatS()` (lines 149-155): VelocityPerpendicular, Speed 0.01, Direction Top, Locked. The sprite lies in
  its carrier's plane.

### 2.1 Textures (TX, lines 72-108)

30 catalogue ids of the reference place, 5 own kit textures for shapes the catalogue lacks (rule 1).

| Key | Id | What it is | Used by |
|---|---|---|---|
| smoke | 7216852031 | textured dark smoke puff | every dark mass: Shade, clouds, HaloDark, EyeHaze |
| swirlSmoke | 7451746284 | bright swirled smoke | wall and crown Hue, EyeCloudLit |
| cloud | 8187308218 | single white cloud puff | declared, **not used** |
| swoosh / swooshSmall | 13743483729 / 91804963265247 | 4x4 white / small diagonal swooshes | Gust / GustSmall |
| spindle | 106048361727685 | thin spindle, bright core | needles, streaks, sparks |
| dot | 8030760338 | small bright dot | Grit, HeadDust, Mote, CoreMote |
| sparkle | 89272816038619 | 4x4 four-point sparkles | Twinkle |
| glint | 73245886600206 | four-point glint | glints, white flashes, electron heads |
| glowSoft | 16879789169 | round soft blob | soft glows, BoltCloud |
| glowCore | 12386378844 | small dot with soft halo | hot cores, orbs, electron tails |
| crescent | 12104767407 | large crescent streak | floor arms, HaloArm |
| ringSwirl | 139071870446239 | thin swirling ring | InRing, CrownRing, every ink ring, InhaleRing, Collapse |
| ringArcs | 14850595833 | broken ring arcs (line at 0.88) | FootRing, MidRing |
| ringBeaded | 13463779259 | beaded ring, four spikes | EyeRing, Climb |
| ringFringe | 12402897209 | soft ring, radial fringe | every shock ring, HeartRing, HaloRim |
| ringCrisp | 133650067075481 | crisp ring, ragged fringe | crisp shocks, IrisRim, BoltRing |
| starburst | 16892247104 | spiky starburst ring | IrisFiber, IgniteStar, SurgeStar |
| dust | 15828867903 | 4x4 faint dust puffs | every dust layer |
| wisp | 13013256540 | 4x4 white wisps | BodyWisp, SE_Flame |
| stripRibbon / stripSmoke | 125283151882051 / 6045867277 | twisting ribbon / vertical smoke strip | 4 ribbons / InkRibbon |
| stripStrands | 1246346065 | braided strands | 2 ribbons, every Beam circle, SpineBeam |
| stripRagged | 16892471050 | tall ragged band | 2 ribbons, ColInk, ColBand |
| stripSoft | 16892512753 | soft band (**lights only the middle** of a Beam) | every glow Beam |
| stripThin | 1849531275 | thin streak (**lights only the middle**) | every core Beam, GaleLine |
| swirlRing4 | 73249515680342 | 4x4 swirl ring frames | gyre, sky, iris, halo, whirlpool swirls |
| swirlRingSmall4 | 92158933214414 | 4x4 small swirl rings | inner swirls, orbs, hands |
| dotRing4 | 110017652984281 | 4x4 dotted rings | Sky / Iris / Halo / Vortex dots |
| ringThin | 15269685466 | thin broken ring | GyroLine, CoreRingLine, VortexThin |
| energyV (own) | `A.T.energy_strip_v` | flowing streaks, bright core line | LidStrand |
| rocks (own) | `A.T.debris_chunks_4x4` | 16 lit rock chunks (FlipFps 0, random start) | all rocks and shards |
| bolt (own) | `A.T.lightning_strip_v` | tileable bolt along a Beam | every bolt-like core |
| inkBolt (own) | `A.T.ink_bolt_a` | black ink bolt stroke | BoltInk |
| arcs (own) | `A.T.energy_arc_4x4` | 16 short crawling arcs | BodyArc, CoreArc, TendTip, SE_Arc |

### 2.2 Palette (P, lines 111-115)

Value ladder, light to dark: **white** `#f2fdff` > **ice** `#bdf6ff` > **cyan** `#4fe0ff` > **azure** `#2a95ff` >
**cobalt** `#2f5fe8` > **indigo** `#3a2bb0` > **deep** `#211a6a` > **deeper** `#140f45` > **ink** `#0a0724`. Matter:
dust `#c3cde8`, dustDeep `#6a78a8`, rock `#8b96c2`.

- **Light family** (LE 1): white, ice, cyan, azure; cobalt only as the far end of a ramp.
- **Dark partners:** deeper (every ink ring, arm inks, ink ribbons, ColInk, SurgeDomeInk), deep (SkyInk, HaloInk,
  EyeHaze), ink (Grit, BoltInk, PupilDark), indigo > deep > deeper (wall and crown cloud), deeper > ink (EyeCloud,
  HaloDark).
- **Off-palette:** Shade `#1c1658 > #0e0a30` (line 200); light `#6fd8ff` (line 1383); shell RGB (70, 190, 255) >
  hot (200, 245, 255) (line 1284).

### 2.3 Geometry and carriers

Origin = the floor point under the wearer (raycast 30 studs down, line 1195; fallback root - 3). Funnel:
`rAt(h) = 17.2 + 0.31 h` (lines 119-120).

| Thing | Numbers | Lines |
|---|---|---|
| Wall levels (h / rad/s / D) | 0.6 / 1.55 / 0.62; 7.6 / 1.31 / 0.80; 14.6 / 1.09 / 0.97; 21.6 / 0.92 / 1.14; radii 17.4 / 19.6 / 21.7 / 23.9 (*derived*); puff scale k = 1, 1.12, 1.24, 1.36 | 122-127, 267 |
| Crown | h 27.2, carrier radius rAt + 0.5 = 26.1 (*derived*), 0.62 rad/s, a0 2.2 | 128, 328 |
| Column | ColBase 6.4, ColTop 44.5, CrownAt 6.8, Feet 0.3, Heart 3 | 121, 401-429, 1047 |
| Tempest Heart | `M.CORE_H` 15 | 51 |
| Sky eye / Storm's Eye | `SKY_H` 46 (local, line 515) and `M.EYE_H` 46 (line 56): two constants, keep them equal | 515, 56 |
| Gale | disc radius 42 at 0.3, 2.4 rad/s; lines at R 39-45 | 745, 753 |

**Turning carriers.** `spin(part, w, a0)` stores `SpinW` / `SpinA0` (lines 137-141). `place()` sets every carrier
each frame to `origin * Angles(0, a0 + w * spinT, 0) * off` (line 1257). A locked emitter on a disc carrier
(`Shape Disc`, `ShapeStyle Surface`, low `ShapePartial`) therefore births on a rim band that orbits.

**Bezier arcs with Beams.** A circle is four quarter Beams between attachments whose X axis is the tangent, with
`CurveSize = 4/3 tan(pi/8) r` (lines 494-510; also the sky, core and body rings). An arc of span `s` on the funnel
uses `4/3 tan(s/4) |dp/da|` (line 368). The spine uses `0.3515 |dp/du|`, the same rule for a quarter turn per step
(line 969).

### 2.4 Floor seal

Fixed carrier `Floor` at 0.08, 4 x 0.2 x 4 (line 195). All flat.

| Layer | Tex | Rate / Life | Size; motion | Transparency | Colour | LE / Br | Z | D | Lines |
|---|---|---|---|---|---|---|---|---|---|
| Shade | smoke | 1.1 / 2.2-2.6 (2.6 copies alive) | 24 > .3:29 > 31; RotSpeed -12..12 | 1 > .3:.42 > .7:.42 > 1 | `#1c1658 > #0e0a30` | -1.6 / 2 | -0.05 | 0 | 197-200 |
| Pool | glowSoft | 1 / 2-2.4 | 11 > 12.5 | 1 > .3:.55 > .7:.55 > 1 | cyan | 1 / 1.4 | -0.04 | 0.55 | 201-203 |
| ArmInner / Mid / Outer | crescent | 5 / 0.6-0.8; 4 / 0.9-1.2; 3 / 1.3-1.6 | base 7 / 13.5 / 21: base x .82 > .5:1 > 1.06; RotSpeed 250-310 / 135-165 / 68-88 | 1 > .25:.22 > .7:.45 > 1 | white > .35:ice > .7:cyan > azure | 1 / 4.2, 3, 2.2 | 0.014 / 0.018 / 0.022 | 0.6 / 0.65 / 0.7 (Outer T2) | 205-216 |
| Arm*Ink (x3) | crescent | 0.6 x the arm's rate / same life | base x .88 > .5:1.07 > 1.12; same spin | 1 > .25:.4 > .7:.55 > 1 | deeper | 0 / 0.7 | -0.008 / -0.006 / -0.004 | as arm | 217-221 |
| InRing | ringSwirl | 0.85 / 1.5 | 21 > 1.5 (sucked inward); 50-70 | 1 > .2:.35 > .85:.2 > 1 | azure > .6:cyan > white | 1 / 2.6 | 0.03 | 0.05 | 224-227 |
| FootRing | ringArcs | 0.7 / 2.3-2.6 | R0/0.88 x .97 > x1.03 (on the wall's foot, rule 7); 30-40 | 1 > .25:.25 > .75:.25 > 1 | ice > cyan | 1 / 2.2 | 0.035 | 0.8 | 229-232 |
| MidRing | ringArcs | 0.6 / 2.6-3 | 11.5/0.88 > 12/0.88; -55..-45 | 1 > .25:.35 > .75:.35 > 1 | white > cyan | 1 / 2.4 | 0.04 | 0.9 T2 | 233-236 |
| EyeRing | ringBeaded | 1.2 / 1.4-1.7 | 5.6 > 6.4; 80-100 | 1 > .2:.15 > .8:.3 > 1 | white > ice | 1 / 3.4 | 0.05 | 0.6 | 237-240 |

Turning carrier `FloorSpin` (disc radius 18 at 0.25, 1.6 rad/s, line 243):

| Layer | Tex | Rate / Life | Size; motion | Transparency | Colour | LE / Br | Z | D | Lines |
|---|---|---|---|---|---|---|---|---|---|
| FootDust | dust 4x4 OneShot | 20 / 1.1-1.7 | 2.2 > .5:4.2 > 5.4; Disc Surface, ShapePartial 0.3, Speed 0.8-2.6, Acc 0.8 up, Drag 0.6, Spread 25 | 1 > .2:.5 > .7:.62 > 1 | dust > dustDeep | 0 / 1.1 | -0.4 | 0.6 | 244-249 |
| FloorLine x8 | spindle, VelocityParallel | 4 / 0.2-0.35 | 0.12 > .3:1.1 > 0.15; Speed 18-28, Drag 2, Spread 4; aimed along tangent - 0.45 radial (spirals in), at r 10 / 12.6 / 15.2 | 0.1 > .7:.3 > 1 | white > cyan | 1 / 6 | 0.2 | 0.7 (odd j T2) | 250-262 |

Whirlpool on attachment `VortexC` (line 692). All flat, D 0.75, Size `start > .55:start x 0.62 > end`, Transparency
1 > .2:.3 > .8:.2 > 1, azure > .5:cyan > white, LE 1, flipbooks Loop 14 fps random start (lines 693-711):

| Layer | Tex | Rate / Life | Size start > end | RotSpeed | Br | Z |
|---|---|---|---|---|---|---|
| VortexSwirl | swirlRing4 | 1.5 / 1.7 | 42 > 3 | 130-170 | 3.2 | 0.06 |
| VortexSmall | swirlRingSmall4 | 2 / 1.2 | 30 > 2 | 220-280 | 3.6 | 0.065 |
| VortexDots | dotRing4 | 1.2 / 1.9 | 46 > 5 | -95..-70 | 2.4 | 0.055 |
| VortexThin | ringThin (single image) | 1.4 / 1.5 | 40 > 2.5 | 60-90 | 4 | 0.07 |
| VortexInk (T2) | ringSwirl | 1.1 / 1.7 | 44 > .55:27 > 3; T 1 > .25:.5 > .8:.45 > 1; deeper, LE 0 | 100-140 | 0.8 | 0.045 |

Beat pulses (manual, flat, on VortexC, lines 717-725): **PulseRing** ringFringe 0.55 s, 3 > 50, T 0 > .5:.25 > 1,
white > cyan, Br 4.5, Z 0.09; **PulseCrisp** ringCrisp 0.4 s, 2 > 40, Br 4, Z 0.095; **PulseSwirl** swirlRing4 24
fps, 0.5 s, RotSpeed 300, 4 > 34, Br 5, Z 0.1.

### 2.5 Wall / funnel

Per level `Wall1..4` (disc of radius rAt(h), line 268). All Disc Surface, Direction Top, Locked, D = level `at` + offset:

| Layer | Tex | Rate / Life | Size (k per level); motion | Transparency | Colour | LE / Br | Z | D / tier | Lines |
|---|---|---|---|---|---|---|---|---|---|
| Cloud | smoke | 11 (level 1), 15 / 1.8-2.5 | 1.8k > .4:3.6k > 4.6k; ShapePartial 0.14; Speed 2.5-6, Acc 2.5, Drag 0.4, Spread 10, RotSpeed -22..22 | 1 > .2:.58 > .7:.7 > 1 | indigo > .5:deep > deeper | -1.3 / 2.4 | -2 | +0 | 270-276 |
| Hue | swirlSmoke | 13 / 0.9-1.4 | 1.4k > .4:3k > 3.6k; SP 0.16; Speed 4-8, Acc 3, Drag 0.5, Spread 12 | 1 > .25:.5 > .7:.68 > 1 | azure > .5:cobalt > indigo | -1 / 6 | -1.6 | +0.05 | 278-284 |
| Gust | swoosh 4x4 OneShot | 20 / 0.28-0.46 | 2.2k > .5:3.9k > 4.5k; SP 0.08; Speed 1-4, Spread 15 | 0.25 > .6:.35 > 1 | white > .5:ice > cyan | 1 / 3 | 0.2 | +0.04 | 286-291 |
| GustSmall | swooshSmall 4x4 | 18 / 0.25-0.4 | 1 > .5:1.8 > 2.1; SP 0.2; Speed 2-6, Spread 20 | 0.2 > .6:.3 > 1 | white > cyan | 1 / 5 | 0.25 | +0.1 T2 | 292-296 |
| Rocks (levels 1-2) | rocks | 9 / 5, life 3-4.4 | 0 > .08:0.7(.35) > .85:0.6(.3) > 0; SP 0.35; Speed 2.5-6, Acc 1.2, Drag 0.3, RotSpeed -150..150 | 0 | rock | 0 / 1.3 | 0.1 | +0.2 | 299-304 |
| Grit (levels 1-2) | dot | 26 / 1.4-2.4 | 0.16 > 0.1; SP 0.35; Speed 3-8, Acc 1, Spread 18 | 0 > .8:.2 > 1 | ink | 0 / 1 | 0.1 | +0.15 T2 | 305-309 |
| Needle x6 (levels 1-3) | spindle, VelocityParallel | 6 / 0.18-0.3 | 0.15 > .3:1.5 > 0.2; Speed 20-30, Drag 2.5, Spread 6; at r, 1.5 up, aimed along the tangent + 0.22 up | 0.1 > .7:.25 > 1 | white > .5:ice > cyan | 1 / 7 | 0.3 | +0.1 (level 3 T2) | 312-323 |

The needles are **Locked** (line 319); the comment on line 311 says "not locked" but the code wins.

Crown `Crown` (lines 328-347):

| Layer | Tex | Rate / Life | Size; motion | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| CrownCloud | smoke | 12 / 2.2-3 | 3 > .4:5 > 6; SP 0.1; Speed 0.4-1.6, Spread 30 | 1 > .25:.58 > .7:.7 > 1 | indigo > .5:deep > deeper | -1.3 / 2.2 | -2.2 | 1.3 |
| CrownHue | swirlSmoke | 9 / 1.2-1.7 | 2.2 > .4:4 > 4.8; SP 0.12 | 1 > .25:.55 > .7:.7 > 1 | azure > indigo | -1 / 6 | -1.8 | 1.35 |
| CrownRing (flat, on attachment CrownC) | ringSwirl | 0.5 / 3-3.4 | rAt(27.2)/0.85 x .97 > x1.03; 18-24 | 1 > .25:.3 > .75:.3 > 1 | ice > cyan | 1 / 1.8 | 0.05 | 1.3 |
| CrownGlint | glint | 6 / 0.18-0.3 | 1.6 > 0.1; SP 0.05; RotSpeed -200..200 | 0 | white > ice | 1 / 7 | 0.3 | 1.4 T2 |

### 2.6 Ribbons (Beams, lines 349-397)

12 carriers `Rib1..12`, seed `Random.new(20261207)`. Per ribbon: start height 1-22, rise 4-9, span 95-160 degrees,
radius offset -1.5..1.5 (+0.8 for ink), own spin 1.75-2.65 rad/s (ink 1.3-2.2). Tail and Head attachments on the
funnel with X along the tangent. Segments 28, FaceCamera. D = 0.7 + 0.06 (i - 1) (0.70-1.36). Ink = i 3, 6, 9, 12.
The bright strips cycle (line 351): stripRibbon x4, stripStrands x2, stripRagged x2.

| Layer | Texture | Width0 > Width1 | Colour | Transparency | LE / Br | Z | Notes |
|---|---|---|---|---|---|---|---|
| InkRibbon (4) | stripSmoke, Wrap 9, speed 2.2 | 2.8 > 4.2 | deeper | 1 > .2:.5 > .6:.38 > .9:.45 > 1 | 0 / 0.9 | -0.8 | WidthIn 0.35 / Out 0.3 |
| Ribbon (8) | cycle, Wrap 10, speed 3.5 | 0.35 > 2.4 | azure > .5:cyan > .85:ice > white | 1 > .18:.55 > .6:.18 > .94:0 > .7 | 1 / 3.6 | 0 | comet: faint thin tail, opaque wide head |
| RibbonCore (8, T2) | none (solid), Stretch | 0.04 > 0.5 | cyan > .6:ice > white | 1 > .4:.7 > .88:.05 > .3 | 1 / 6 | 0.05 | D +0.05 |
| HeadGlint (on Head) | glint | Rate 9 / 0.15-0.25, 1.2 > 0.1, RotSpeed -200..200 | white > ice | 0 | 1 / 7 | 0.3 | D +0.2 |
| HeadDust (free, T2) | dot | Rate 16 / 0.5-0.9, 0.15 > .5:0.1 > 0, Speed 0.5-2, Spread 180, Drag 1, Acc 2 | white > cyan | 0 > .7:.2 > 1 | 1 / 14 | 0.3 | D +0.2 |

### 2.7 Light column and the eye's floor (lines 399-455)

Carrier `Column` never turns. Four Beams ColBase > ColTop (38.1 long), Segments 2, FaceCamera:

| Beam | Texture | Width | Colour | Transparency | LE / Br | Z | D; In / Out |
|---|---|---|---|---|---|---|---|
| ColGlow | stripSoft, Stretch | 8 | cyan | 1 > .05:.5 > .85:.55 > .8 | 1 / 1.3 | -0.5 | 0.55; 0.12 / 0.35 |
| ColInk (T2) | stripRagged, Wrap 18, speed 4 | 6.5 | deeper | 1 > .05:.55 > .85:.6 > .85 | 0 / 0.8 | -0.7 | 0.58; 0.15 / 0.35 |
| ColBand | stripRagged, Wrap 14, speed 7 | 4.2 | ice > .3:cyan > azure | 1 > .04:.15 > .85:.2 > .45 | 1 / 2.2 | -0.2 | 0.55; 0.08 / 0.3 |
| ColCore | stripThin, Wrap 22, speed 9 | 1.5 | white > .5:ice > cyan | same as ColBand | 1 / 4 | 0 | 0.55; 0.06 / 0.25 |

From t 1.2 the module sets ColCore / ColBand / ColGlow widths to `w (1 + 1.4 e^(-7 dt_beat) + 2.6 e^(-4 dt_surge))`
(lines 1432-1436, 2005-2012).

| Layer | Tex | Rate / Life | Size; motion | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| ColRoot (CrownAt) | glowCore | 8 / 0.22-0.32 | 2 > .5:2.6 > 2.2 | 0.3 > 1 | white > ice | 1 / 5 | 0.4 | 0.6 |
| ColStreak (CrownAt, free) | spindle, VelocityParallel | 34 / 0.35-0.6 | 0.2 > .25:1.3 > 0.3; Speed 30-52 up, Spread 4 | 0.1 > .7:.3 > 1 | white > cyan | 1 / 9 | 0.2 | 0.6 |
| Climb (Feet, free) | ringBeaded, VelocityPerpendicular | 1.5 / 1.7-2.1 | 2.4 > .15:3.4 > 5.5; Speed 24-30 up, Drag 0.25, RotSpeed 80-120 | 1 > .08:.1 > .7:.45 > 1 | white > .5:ice > cyan | 1 / 3.6 | 0.3 | 0.65 |
| Mote (disc r 15, 0.72 rad/s) | dot, Disc Volume | 40 / 2.2-3.4 | 0.18 > .5:0.13 > 0; Speed 3-7, Acc 1 | 0 > .8:.2 > 1 | white > .5:ice > cyan | 1 / **16** | 0 | 0.7 |
| Twinkle (T2) | sparkle 4x4 | 12 / 0.5-0.9 | 0 > .5:0.6(.2) > 0; Speed 2-9 | 0 | white > ice | 1 / 11 | 0 | 0.8 |
| FloatRock (disc r 11, 0.55 rad/s) | rocks | 3 / 4.5-6 | 0 > .1:1.2(.5) > .85:1.1(.4) > 0; SP 0.55, Speed 1.2-2.6, Drag 0.1 | 0 | rock | 0 / 1.3 | 0.1 | 0.9 |
| RockGlow (T2) | glowSoft | 2 / 1.2-1.6 | 1 > .5:2.4 > 2.8 | 1 > .3:.6 > 1 | cyan | 1 / 1.2 | -0.3 | 0.95 |

### 2.8 Gyre (lines 457-512)

| Ring | r | h | tilt | rad/s (period, *derived*) | a0 | sprite RotSpeed | D | swirl | Beam circle |
|---|---|---|---|---|---|---|---|---|---|
| Gyro1 | 31 | 21 | 38 | 0.85 (7.4 s) | 0.3 | 70-95 | 1.0 | yes | yes |
| Gyro2 | 26 | 19 | -42 | -1.25 (5.0 s) | 2.1 | -130..-100 | 1.08 | | yes |
| Gyro3 | 36 | 22 | 30 | 0.55 (11.4 s) | 4.0 | 40-55 | 1.16 | yes | |
| Gyro4 | 22 | 17 | 46 | -1.7 (3.7 s) | 5.2 | -190..-160 | 1.22 | | |

**Precession.** Each carrier is `CFrame.new(0, h, 0) * Angles(tilt, 0, 0)` (line 468); `place()` yaws it about the
vertical, so the ring's high point travels round the storm. Its sprites are flat in the ring plane and spin in it.
Lowest points clear the floor (1.2-4 studs, *derived*). Sprite `s = r / 0.86` (line 471).

| Layer | Tex | Rate / Life | Size | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| GyroSwirl (rings 1, 3) | swirlRing4 Loop 14 | 2.5 / 0.7-0.9 | s x .96 > 1.02; RotSpeed = ring's | 1 > .25:.4 > .7:.5 > 1 | ice > .4:cyan > azure | 1 / 2.2 | 0.4 | at |
| GyroLine | ringThin | 3 / 0.8-1 | s x .99 > 1.01; RotSpeed -0.6 x ring's (counter) | 1 > .2:.15 > .75:.25 > 1 | ice > cyan | 1 / 3 | 0.45 | at + 0.05 |
| GyroInk | ringSwirl | 2 / 0.9-1.2 | s x 1.03 > 1.07 | 1 > .3:.28 > .7:.36 > 1 | deeper | 0 / 1 | 0.3 | at |
| GyroFlare (manual) | swirlRing4 Loop 20 | beat / 0.35 | s x .92 > 1.08 | 0.1 > 1 | white > .4:ice > cyan | 1 / 2.8 | 0.5 | beat +0.12 to +0.33 |
| GyroBeam x4 (rings 1, 2) | stripStrands, Wrap 12, speed +-3 | Beam | Width 1.6, Segs 18, CurveSize 0.552 r | 0.3 | cyan > azure | 1 / 2.3 | 0.35 | at + 0.05k |
| GyroBeamCore x4 (T2) | stripThin, Wrap 11, speed +-6 | Beam | Width 0.35, Segs 18 | 0 | white | 1 / 4.5 | 0.4 | at + 0.05k |

Strip scroll direction follows the ring's spin sign (lines 503, 507).

### 2.9 Sky eye (lines 514-553)

Disc `SkyEye` at 46, 0.45 rad/s (14 s, *derived*), a0 0.8. Flat on attachment SkyC unless noted.

| Layer | Tex | Rate / Life | Size; RotSpeed | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| SkyInk | ringSwirl | 1.2 / 2.2-2.6 | 30 > 34; 25-35 | 1 > .3:.35 > .7:.45 > 1 | deep | 0 / 1 | -0.2 | 1.25 |
| SkySwirl | swirlRing4 Loop 10 | 2.5 / 1.2-1.5 | 26 > 29; 40-60 | 1 > .25:.4 > .7:.5 > 1 | ice > .5:cyan > azure | 1 / 2.4 | 0.1 | 1.3 |
| SkyInner | swirlRingSmall4 Loop 14 | 3 / 0.8-1 | 14 > 12; -120..-90 | 1 > .3:.2 > .7:.3 > 1 | white > ice | 1 / 5 | 0.15 | 1.35 |
| SkyDots (T2) | dotRing4 Loop 12 | 1.5 / 1.4-1.8 | 36 > 40; 60-80 | 1 > .3:.35 > .7:.45 > 1 | ice > cyan | 1 / 2.5 | 0.05 | 1.4 |
| SkyGlow (billboard) | glowSoft | 2 / 0.8-1 | 10 > 12 | 1 > .3:.4 > 1 | cyan | 1 / 2 | 0 | 1.3 |
| SkyBeam x4 | stripStrands, Wrap 12, speed 4 | Beam | R 24, Width 1.8, Segs 18 | 0.2 | ice > cyan | 1 / 3 | 0.3 | 1.3 + 0.04k |
| SkyPulse (manual, beat + 0.12) | ringFringe | 0.6 s | 12 > 50 | 0 > 1 | white > cyan | 1 / 4 | 0.2 | |
| SkyFlash (manual, surge) | glowCore, billboard | 0.22 s | 10 > 24 | 0 > 1 | white | 1 / 4 | 0 | |

### 2.10 The Storm's Eye (lines 555-689, driver 1782-1930)

Carrier `EyeRig` 30 x 12 x 1 at 46, attribute `Facing`. `place()` turns it to the camera every frame: full yaw, half
the pitch (lines 1243-1255); upright on the server. Geometry: half-width `EYE_W` 14, upper lid `EYE_UP` 6.2, lower
`EYE_LO` 5.2, corner angle 40 degrees, corner handle `EYE_C1` 8.5, middle handle `EYE_C2` 6, 8 lid-bolt segments
(lines 56-62).

**Socket.** **EyeCloud** smoke, Box Volume, Spread 180, 14 / 1.4-1.9, 6 > .5:10 > 11, T 1 > .25:.12 > .75:.22 > 1,
deeper > ink, **LE -1.2**, Br 1, Z -4, D 1.2. **EyeCloudLit** (T2) swirlSmoke 6 / 1.2-1.6, 5 > .5:8 > 9, T 1 > .3:.6 >
.75:.7 > 1, azure > cobalt, LE 0.5, Br 1.6, Z -3.8 (lines 564-571).

**Lids.** Each lid = two Beam halves, corner > middle attachment; the middle attachment and the corner CurveSize are
moved by the module (open / squint). Three Beams per half, Segments 20, FaceCamera, D 1.3, WidthIn / Out 0.3:

| Beam | Texture | Width middle > corner | Colour | Transp. | LE / Br | Z |
|---|---|---|---|---|---|---|
| LidGlow | stripSoft, Stretch | 15 > 1.6 | cyan > azure | 0.3 | 1 / 2.2 | 0.2 |
| LidStrand | energyV, Wrap 8, speed +-6 | 3 > 0.3 | ice > cyan | 0.15 | 1 / 2.8 | 0.25 |
| LidCore | stripThin, Stretch | 4 > 0.4 | white | 0 | 1 / 6 | 0.3 |

**The x4 correction (lines 586-587, record lesson).** `stripSoft` and `stripThin` light only the middle of a Beam's
width (the image's X runs across it). se5c's lids at 3.8 / 1.9 / 0.75 drew as hairlines. Now 15 / 3 / 4: about x4 on
the glow; the strand also moved to `energy_strip_v`, which fills more of the width. Measure any strip with a solid test
Beam (Texture "", red) before you set a width.

**Sclera** (lines 606-619): four stripSoft Beams across x = -14, -7, 0, 7, 14 with width factors 0, 0.82, 1, 0.82, 0
x 27; ice > azure, T 0.5, Br 1.1, Z -0.4, D 1.4. From t 1.8 the module scales the widths by the eye's openness.

**Lid lightning** (manual, lines 620-631; driver 1881-1910): per lid 8 segments of LidBoltGlow (stripSoft, W 1.2,
cyan, T 0.45, Br 2, Z 0.35) and LidBoltCore (bolt, Wrap 3, W 0.3, ice > .5:white > ice, Br 5, Z 0.4). Points sit on
the lid curve, bowed out (upper +0.6, lower -0.5 x sin(pi k / 8)), with a jag of +-0.5 x / +-0.6 y re-rolled 20 times
a second. Widths: glow 1.2 (1 + env + se), core 0.3 x flicker 0.75-1.25 x (1 + 0.6 env).

**Iris** (billboards on EyeC, which the module moves as the gaze):

| Layer | Tex | Rate / Life | Size; RotSpeed | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| IrisGlow | glowSoft | 3 / 0.7-0.9 | 13 > 14 | 1 > .3:.5 > 1 | azure | 1 / 1.2 | -0.5 | 1.5 |
| IrisSwirl | swirlRing4 Loop 12 | 3 / 0.8-1 | 9.5 > 10.3; 60-90 | 1 > .25:.2 > .7:.3 > 1 | ice > .45:cyan > cobalt | 1 / 2.6 | 0 | 1.5 |
| IrisFiber | starburst | 3 / 0.6-0.8 | 8.6 > 9; -20..20 | 1 > .3:.35 > .7:.45 > 1 | white > cyan | 1 / 2 | 0.05 | 1.5 |
| IrisInner | swirlRingSmall4 Loop 16 | 4 / 0.5-0.7 | 6.5 > 5.5; -170..-130 | 1 > .25:.2 > .7:.3 > 1 | white > ice | 1 / 3.4 | 0.1 | 1.55 |
| IrisRim | ringCrisp | 3 / 0.5-0.7 | 10.6 > 11; 40-70 | 1 > .25:.2 > .75:.3 > 1 | white > ice | 1 / 3 | 0.15 | 1.55 |
| IrisDots (T2) | dotRing4 Loop 12 | 1.5 / 1-1.3 | 12.5 > 13; -60..-40 | 1 > .3:.35 > .7:.45 > 1 | ice > cyan | 1 / 2 | 0.12 | 1.6 |
| Catchlight (at -1.7, 1.7) | glowCore | 10 / 0.15-0.2 | 1.1 > 1.3 | 0 > 1 | white | 1 / 7 | 0.9 | 1.7 |
| CatchGlint (T2) | glint | 4 / 0.3-0.4 | 1.8 > .5:2.6 > 1.8 | 1 > .3:.2 > 1 | white | 1 / 4 | 0.85 | 1.7 |

Manual: **IrisPulse** ringFringe 0.4 s, 9 > 22, Br 3, Z 0.5 (beat); **EyeFlash** glint 0.2 s, 4 > .25:36 > 2,
white, Br 6, Z 1 (surge); **EyeShock** ringFringe 0.5 s, 10 > 64, T 0 > .6:.35 > 1, Br 3, Z 0.8 (surge) (lines
657-663).

**Pupil** (lines 664-683): a slit between PupilT (+3.9), PupilC and PupilB (-3.9), two halves each of PupilRim
(stripSoft, width 0.4 tip > 3.4 middle, ice > cyan, T 0.1, Br 3, Z 0.6) and PupilDark (stripSoft, 0.12 > 2.1, ink,
LE 0, Br 1, Z 0.7), D 1.6. The middle widths are multiplied by the dilation (3.1).

### 2.11 Tempest Heart (lines 778-998)

Fixed carrier `Core` 6 x 6 x 6 at 15; attachment CoreC. Billboards unless noted:

| Layer | Tex | Rate / Life | Size; RotSpeed | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| CoreGlow | glowSoft | 4 / 0.6-0.8 | 7 > .5:8 > 7.5 | 1 > .3:.55 > 1 | ice > azure | 1 / 1 | -1 | 0.75 |
| CoreInk | ringSwirl | 2.2 / 0.9-1.1 | 9.5 > 10.5; -150..-110 | 1 > .3:.25 > .7:.35 > 1 | deeper | 0 / 1 | -0.6 | 0.75 |
| CoreSwirl | swirlRingSmall4 Loop 16 | 4 / 0.5-0.7 | 8.5 > 6.5; 220-300 | 1 > .25:.15 > .7:.3 > 1 | white > .5:ice > cyan | 1 / 4.5 | 0 | 0.78 |
| **CoreHot** | glowCore | 9 / 0.2-0.3 | 5 > .5:6 > 5.4 | 0.05 > 1 | white > ice | 1 / **8** | 0.3 | 0.78 |
| CoreStar | glint | 6 / 0.3-0.4 | 9 > .5:12 > 10; -60..60 | 1 > .3:.2 > 1 | white > ice | 1 / 4 | 0.35 | 0.8 |
| CoreArc (Core part, Sphere Surface) | arcs 4x4 Random | 22 / 0.08-0.14 | 1.4 > 2.2 | 0 | white > ice | 1 / 7 | 0.5 | 0.8 |
| CoreMote (free, T2) | dot | 24 / 0.6-1 | 0.2 > 0; Speed 4-9, Spread 180, Drag 1.5 | 0 | white > cyan | 1 / 12 | 0 | 0.8 |
| **HaloDark** | smoke | 11 / 1-1.3 | 14 > .5:17 > 18.5; -30..30 | 1 > .25:.06 > .75:.15 > 1 | deeper > ink | **-1.2** / 1 | **-5** | 0.8 |
| HaloInk | ringSwirl | 2 / 1.1-1.4 | 24 > 26; 70-90 | 1 > .3:.3 > .7:.4 > 1 | deep | -0.8 / 1 | -4.6 | 0.8 |
| HaloArm | crescent | 7 / 0.9-1.1 | 15 > .5:19 > 21; 120-150 | 1 > .2:.3 > .75:.45 > 1 | ice > .5:cyan > azure | 1 / 2.4 | -4.2 | 0.82 |
| HaloSwirl | swirlRing4 Loop 12 | 3 / 0.8-1 | 16 > 17.5; 80-110 | 1 > .25:.35 > .7:.45 > 1 | ice > .5:cyan > cobalt | 1 / 2.2 | -4 | 0.84 |
| HaloRim | ringFringe | 2.5 / 0.7-0.9 | 22 > 23.5; -40..-20 | 1 > .3:.35 > .7:.45 > 1 | ice > cyan | 1 / 2 | -3.8 | 0.86 |
| HaloDots (T2) | dotRing4 Loop 12 | 1.5 / 1.2-1.5 | 27 > 29; -70..-50 | same | ice > cyan | 1 / 2.2 | -3.6 | 0.9 |

Manual: **CorePulse** ringFringe 0.45 s, 3 > 22, Br 3.5, Z 0.6; **CoreFlash** glowCore 0.16 s, 5 > 11, white, Br 5,
Z 0.8 (1 per beat, 2 on a surge) (lines 812-816). The halo layers sit at Z -3.6 to -5: a dark disc with bright bands
*behind* everything else in the centre.

**Gyroscope** (lines 844-891), three rings at 15, sprite `s = r / 0.86`:

| Ring | r | tilt | rad/s | a0 | RotSpeed | D | electron rad/s, count |
|---|---|---|---|---|---|---|---|
| CoreRing1 | 5.6 | 58 | 3.0 | 0.4 | 200-260 | 0.85 | 6.5, 1 |
| CoreRing2 | 7.6 | -64 | -2.3 | 2.2 | -170..-130 | 0.9 | -5.2, 1 |
| CoreRing3 | 9.6 | 66 | 1.7 | 4.4 | 110-150 | 0.95 | 4.2, 2 |

Per ring: CoreRingLine (ringThin flat, 3 / 0.6-0.8, s x .99 > 1.01, ice > cyan, Br 3, Z 0.5); CoreRingInk (T2,
ringSwirl flat, 2 / 0.8-1, s x 1.05 > 1.09, deeper, LE 0, Br 1, Z 0.3); four CoreRingBeam (stripStrands Wrap 6, speed
+-5, W 1.25, Segs 14, ice > cyan, T 0.2, Br 2.6, Z 0.55) and four CoreRingCore (stripThin Wrap 5, speed +-9, W 0.32,
white, Br 6, Z 0.6). Electrons (moved by the module round the ring, line 1706): ElecTail glowCore, free, **Rate 80** /
0.26-0.34, 1.2 > 0, white > .35:ice > cyan, Br 5, Z 0.7 (a comet tail from 80 short sprites a second); ElecHead glint
24 / 0.07-0.11, 2.2 > 3, Br 8, Z 0.8. From t 1.4 the ring Beams swell to `w (1 + 1.6 env + 2 se)` (line 1777).

**Hexagram sigil** (lines 893-927; driver 1728-1753). Six orbs on Column attachments, D 1.0 + 0.05 i: OrbGlow
glowSoft 5 / 0.35-0.5, 5.5 > 7, T 0.4 > 1, Br 2; OrbCore glowCore 10 / 0.12-0.18, 2.6 > 3.2, Br 7; OrbSwirl
swirlRingSmall4 18 fps, 4 / 0.35-0.45, 4 > 3, RotSpeed 260-340, Br 3; OrbTrail (free, T2) glowCore 40 / 0.3-0.4,
0.6 > 0, Br 3. Links `M.LINKS` (lines 63-65): six hexagon edges (i to i+1) and six star edges (i to i+2), each a chain of
3 segments: ConGlow stripSoft (W 1.4 hex / 1.1 star, cyan / azure, T 0.45 / 0.55, Br 2) + ConCore bolt Wrap 4 (W
0.42 / 0.28, Br 5.5 / 4). The module sets glow (3 / 2.4) x lw and core (0.9 / 0.65) x lw, Br x (1 + env), with
`lw = k0 (1 + 1.2 env + 1.6 se)`. The sigil plane is built from the camera each frame (8.4); orbs sit at
`R = (13 + 0.7 sin 1.3t)(1 - 0.45 pull)(1 + 0.35 se) k0`, pushed 2.5 + 1.2 sin(2 ph + t) *behind* the core, turning
at 0.55 rad/s of `spinT`.

**Tendrils** (lines 929-950; driver 1754-1773). Six chains of 6 segments: TendGlow stripSoft W 1.6, colour by
segment white > ice > ice > cyan > cyan > azure > azure, T 0.4 + 0.3 f, Br 2; TendCore bolt Wrap 4, W 0.35, T 0.1 f,
Br 5. Tips: TendTip arcs 12 / 0.08-0.14, 1.2 > 2, Br 6; TendTipGlow glowCore 8 / 0.15-0.22, 1.6 > 2.2, Br 4; D 1.0.
Tendril 1 runs from 1.8 below the core to the top of the body box (+0.42 of its height). Tendrils 2-6 reach for the
funnel wall at `a0 + 0.42 t + 0.5 sin(0.7 t + ph)`, height `13 + 10 sin(0.41 t + 1.3 ph)`, reach x (1 - 0.62 pull)
(0.85 + 0.15 sin(3.1 t + ph)). Widths glow 2.2 tw, core 0.5 tw x flicker 0.8-1.2, tapering 45 % to the tip;
`tw = k0 (1 + 1.3 env + 2.2 se)`.

**Chain method** (lines 1672-1688): `point = lerp + bend + jag`. Bend = two sines (2.3 and 1.7 rad/s) x amplitude x
sin(pi f) (zero at the ends); jag = a random perpendicular offset x length x 0.055-0.07, re-rolled 22 times a second.

**Spine** (lines 952-980): carrier at 2.1 rad/s; two strands of 9 Beams from 0.6 to 12.8 up, radius 4.4 shrinking to
1.8 (`4.4 - 2.6 (u/9)^1.3`), a quarter turn per segment (2.25 turns). SpineBeam stripStrands Wrap 7 speed 5, W 1.3 >
0.7 up the helix, Segs 12, cyan > ice, T 0.25, Br 2.4, Z 0.2, D 0.7 + 0.035 k; SpineCore stripThin Wrap 6 speed 9,
W 0.22, white, T 0.05, Br 5, Z 0.25.

**Updraft and haze** (lines 982-998): disc r 12 at 0.5, 1.3 rad/s: UpStreak spindle VelocityParallel, Disc Volume,
26 / 0.55-0.85, 0.1 > .3:0.75 > 0.12, Speed 20-34, Spread 2, T 0.3 > .7:.4 > 1, Br 4.5, D 0.85; LiftShard rocks 3 /
2.6-3.4, SP 0.5, Speed 4.5-7, Drag 0.15, D 1.0. Disc r 7 at 4, 0.8 rad/s: EyeHaze smoke, Disc Volume, 5 / 2.6-3.4,
4.5 > .5:7.5 > 9, T 1 > .25:.74 > .75:.8 > 1, deep > deeper, LE 0, Br 1, Z -3, D 0.9.

### 2.12 The wearer (lines 726-777, 1000-1030, 1264-1378)

**Body box** `Body` (default 2.6 x 5 x 1.6; on a rig resized to 0.8 x the bounding box in X and Z, 0.95 in Y, and
moved with the root every frame; lines 1223-1230, 1240):

| Layer | Tex | Rate / Life | Size; motion | Transparency | Colour | LE / Br | Z | D |
|---|---|---|---|---|---|---|---|---|
| BodyWisp (free) | wisp 4x4 OneShot, Box Volume | 22 / 0.4-0.7 | 0.5 > .5:1.5 > 2; Speed 3-6, Acc 8, Spread 18 | 1 > .2:.35 > 1 | white > .4:ice > cyan | 1 / 2 | 0.4 | 0.1 |
| BodyArc | arcs 4x4 Random, Box Surface | 10 / 0.08-0.16 | 0.8 > 1.3 | 0 | white > ice | 1 / 7 | 0.6 | 0.3 |
| BodySpark (free, T2) | spindle, VelocityParallel | 14 / 0.3-0.55 | 0.1 > .2:0.42 > 0.08; Speed 8-16, Acc -20, Spread 55 | 0 > .8:.2 > 1 | white > cyan | 1 / 12 | 0.6 | 0.35 |
| HeartGlow | glowSoft | 5 / 0.5-0.7 | 4.5 > .5:5.5 > 5 | 1 > .3:.5 > 1 | ice > azure | 1 / 1.4 | -1.5 | 0.6 |
| HeartRing | ringFringe | 2.5 / 0.6-0.8 | 3.6 > 5.2; RotSpeed 80-120 | 1 > .3:.35 > 1 | white > cyan | 1 / 2.4 | 0.5 | 0.65 |

**Body rings** (lines 1000-1030): r 2.5, tilt 64, 4.2 rad/s, electron 9 rad/s; r 3.2, tilt -58, -3.4 rad/s, electron
-7.5 rad/s. Attribute `OnBody`: `place()` centres them on the body box (line 1242). Per ring four BodyRingBeam
(stripStrands Wrap 3, speed +-6, W 0.4, ice > cyan, T 0.15, Br 2.6) and four BodyRingCore (stripThin, W 0.1, white,
Br 5), D 0.7 + 0.03 k; one electron: ElecTail glowCore 90 / 0.18-0.24, 0.45 > 0, Br 5; ElecHead glint 24 /
0.07-0.11, 0.9 > 1.2, Br 7; D 0.8.

**Rig FX** (made in `start()` on the rig's own parts, all `manual`, disabled until t 0.6, off on Stop, destroyed
with the effect; lines 1283-1378, 1943-1947). Not scaled by quality.

| Layer | Where | Tex | Rate / Life | Size; motion | Colour | LE / Br | Z |
|---|---|---|---|---|---|---|---|
| SE_Flame (free) | every visible part except the root | wisp 4x4 OneShot | 14 (head 4) / 0.35-0.6 | 0.4 > .4:1.3 (head 0.75) > 0.25; Speed 2-4.5, Acc 14, Spread 25; T 1 > .15:.25 > 1 | white > .4:ice > cyan | 1 / 2.8 | 0.3 |
| SE_Arc (Locked, Surface) | same | arcs 4x4 Random | 9 (head 5) / 0.07-0.13 | 0.8 > 1.3 | white > ice | 1 / 7 | 0.5 |
| SE_EyeGlow (Locked) | two head attachments at x +-0.105, y +0.13, z -0.6 of the head size | glowCore | 30 / 0.06-0.1 | 0.24 > 0.3 | white > cyan | 1 / 12 | 1.5 |
| SE_EyeFlare (Locked) | same | glint | 10 / 0.2-0.3 | 0.5 > .5:0.85 > 0.5; T 0.2 > 1 | white > cyan | 1 / 6 | 1.4 |
| SE_EyeTrail (free) | same | glowCore, Direction Back | 55 / 0.3-0.45 | 0.16 > 0.02; Speed 1.4-2.2, Acc 1.2 up, Spread 6 | white > .3:ice > cyan | 1 / 6 | 1.3 |
| SE_HandOrb (Locked) | R6 arm end (-half height - 0.15) or R15 hand | glowCore | 14 / 0.1-0.15 | 0.9 > 1.1 | white > ice | 1 / 6 | 0.6 |
| SE_HandSwirl (Locked) | same | swirlRingSmall4 18 fps | 6 / 0.25-0.35 | 1.7 > 1.3; RotSpeed 280-360 | white > cyan | 1 / 3 | 0.55 |
| SE_HandSpark (free) | same | spindle, VelocityParallel | 9 / 0.2-0.32 | 0.08 > .2:0.3 > 0.05; Speed 5-11, Spread 180, Drag 2 | white > cyan | 1 / 10 | 0.6 |

**ForceField shell** (lines 1315-1341, 1948-1957): a clone of every Head / Torso / Arm / Leg / Hand / Foot part,
children cleared, Size x 1.1, Material ForceField, colour (70, 190, 255), MeshPart TextureID "", non-colliding,
massless, welded to its limb. Transparency `1 - 0.92 k` (k fades in over 0.6-1.1 s, out over 0.4 s after Stop).
Colour lerps to (200, 245, 255) by `hot = min(1, e^(-6 dt_beat) + e^(-3 dt_surge))`. This breaks rule 2 ("never as a
lit body") on purpose: the record's reason is that the shell reads from the orbit camera, where flames are a few
pixels.

**Highlight** `StormEyeRim` (lines 1264-1278, 2013): DepthMode Occluded, **FillTransparency 1** (a fill draws over
every particle on the body, se5b), outline ice tweened in over 0.3 s, lerped to white by `e^(-7 dt_beat)` from t 0.9.

### 2.13 Lightning (polyline method; lines 1131-1172, driver 1438-1601)

**Pool.** Ten bolt sets on `Column` (it never turns, so points are in the storm's frame). Each set: points A, 4 inner
points, B; 5 segments of three Beams (Segments 2, FaceCamera, CurveSize 0):

| Beam | Texture | Authored width | Colour | Transp. | LE / Br | Z |
|---|---|---|---|---|---|---|
| BoltInk | inkBolt, Stretch | 1.2 | ink | 0.15 | 0 / 1 | -0.3 |
| BoltGlow | stripSoft, Stretch | 1.8 | cyan | 0.5 | 1 / 2 | 0.1 |
| BoltCore | bolt, Wrap 5, speed 0 | 0.75 | ice > .5:white > ice | 0 | 1 / 6 | 0.2 |

End emitters on B: BoltSpark spindle 0.2-0.4 s, Speed 16-32, Spread 70, Acc -40, Drag 1, 0.15 > .2:0.7 > 0.1, Br 12;
BoltFlash glowCore 0.1 s, 3 > 4.5, Br 6; BoltRing ringCrisp flat 0.3 s, 0.5 > 6, Br 3; BoltDust dust 0.6-0.9 s,
Speed 4-9, Spread 80, 1.2 > 3.4, LE 0. On A: BoltCloud glowSoft 0.2 s, 7 > 11, ice > cyan, Br 2.2.

**Drawing a bolt** (`fire`, lines 1439-1470; `boltFrame`, 1558-1601):
- End points stay put (the emitters sit on them).
- About 30 times a second the 4 inner points move to `lerp + random perpendicular x 0.12 length`.
- Width scale by kind `wk`: ground 1.7, branch 0.85, arc 1.15.
- First 22 % of the life: core 2.2 wk at Br 9, glow 5 wk. Then core 1.1 wk at Br 6, glow 3 wk. Ink 1.9 wk throughout.
- Fades over the last 30 % of the life. Ground bolts taper to 76 % at the floor end (*derived*).
- On fire: sparks 18 (ground) or 6 (3 at quality 1), a flash, a cloud flash (not on forks), a ring and dust 8 (4) where
  it hits ground. Light kick 4 (ground) or 1.8.

**Kinds** (`strike`, `gyroArc`, `lash`; lines 1471-1516, 1913-1918):

| Kind | From > to | Life |
|---|---|---|
| ground | funnel point at 20-27 up (radius +0.5) > floor at 0.15, 0.1-0.3 rad further round (radius +1.5) | 0.32 s |
| branch (fork) | 40-60 % along the ground bolt > floor within +-0.45 rad (radius -2..+4) | 0.24 s |
| wall arc | funnel at 3-23 up > 0.5-1 rad round, height +-9 (clamped 1-27) | 0.14-0.22 s |
| gyre arc | a random point on one gyre ring > the nearest of 10 random points on the next ring (more than 4, less than 26 studs away) | 0.12-0.2 s |
| lash | upper lid point (+0.4 up) > outward x1.3 and 5-8 up (surge 7-11) | 0.22 s |

### 2.14 Gale (lines 744-767)

Disc r 42 at 0.3, 2.4 rad/s (2.6 s, *derived*). **GaleDust** dust 4x4, Disc Surface, ShapePartial 0.12, 14 / 1.2-1.8,
Speed 0.6-2, Acc 0.6, Spread 20, 2.6 > .5:5.2 > 6.4, T 1 > .25:.6 > .7:.7 > 1, dust > dustDeep, LE 0, Br 1.1, Z
-0.5, D 0.9. **GaleLine x8** (seed `Random.new(7)`): radius 39-45, 0.8-5.3 up, span 50-85 degrees, end height -1..+1.5,
stripThin Stretch, Width 0.1 > 0.7, Segs 20, CurveSize `4/3 tan(span/4) R`, cyan > white, T 1 > .3:.5 > .9:.1 > 1,
Br 3, D 0.9 + 0.03 i, even i T2.

### 2.15 Light (lines 1380-1388, 1958-1962)

PointLight `StormLight` on CrownAt (6.8 up, above the head), `#6fd8ff`, Range 40, Shadows off.
`Brightness = 1.3 ramp(0.5..0.9 s) + kick + 0.12 sin 7.3t + 0.08 sin(13.1t + 1)`. Kicks: beat 4.5, ground bolt 4,
other bolt 1.8, surge 9; the kick falls 14 per second.

---

## 3. Timing and motion

### 3.1 Start-up cue table (t = seconds after `start()`)

| t | What happens |
|---|---|
| 0.00 | **Inhale:** InhaleNeedle window 0.45 s at Rate 160 (spindles born on the Sphere surface of a 50 x 0.1 x 50 carrier at 0.4 up, ShapeInOut Inward, Speed 38-52) and InhaleDust (Rate 50); storm Shade; outline tweens in over 0.3 s |
| 0.05 | InhaleRing (ringSwirl 26 > 0.6 in 0.5 s, Br 3); InRing loop |
| 0.10 / 0.30 / 0.35 | BodyWisp / BodyArc / BodySpark |
| 0.50 | light starts its 0.4 s ramp; a demo rig starts to levitate (0.9 s, ease-out) |
| **0.55** | **Ignition:** IgniteFlash (glint 1 > 20 in 0.12 s, Br 10), IgniteCore (0.07 s); Pool; column ColGlow / ColBand / ColCore open (WidthIn 0.06-0.12) |
| 0.56-0.58 | IgniteStar (3 > 30, 0.22 s); ColBurst (30 spindles up at 80-120); Shock (2 > 44, 0.42 s) and ShockCrisp; IgniteNeedle (40 out); IgniteDust (24); ColInk |
| 0.60 | ArmInner, EyeRing, FootDust, ColRoot, ColStreak, HeartGlow; **rig FX on**, shells fade in over 0.5 s |
| 0.62 / 0.80 / 0.97 / 1.14 | **wall levels 1-4** (cloud; hue +0.05, gust +0.04, small gust +0.1, needles +0.1, grit +0.15, rocks +0.2) |
| 0.65 / 0.70 | ArmMid, Climb, HeartRing / ArmOuter, FloorLines, Motes, **ribbons begin** (one every 0.06 s to 1.36), spine (to 1.02), body rings |
| 0.75-0.95 | whirlpool 0.75; Tempest Heart core 0.75-0.8, halo 0.8-0.9; core rings 0.85 / 0.9 / 0.95; updraft 0.85; gale 0.9-1.14; haze 0.9; links and tendrils fade in from 0.9 over 0.5 s |
| 1.00-1.30 | **gyre** 1.0 / 1.08 / 1.16 / 1.22; orbs 1.05-1.30; eye socket 1.2; sky ink 1.25; **first wall arc 1.25** |
| **1.30** | **crown**, sky eye, lids; **the eye starts to open** (ease-out cubic over 0.45 s, open at 1.75) |
| 1.35-1.70 | sky inner, crown hue 1.35; sclera, sky dots, crown glints 1.4; iris 1.5-1.6; pupil 1.6; catchlight 1.7 |
| **1.60** | **first heartbeat** |
| 2.0 | first glance |
| ~4.4 / ~4.8 | first inhale (0.42 s before beat 3) / **first surge** (beat 3) |

The record says the eye opens "1.3 s after the ignition". The code opens it at t 1.3, which is 0.75 s after the ignition.

Order rule: floor and body first, ignition, wall from the bottom up, then ribbons and centre, gyre, crown, sky eye and
the Storm's Eye last. No group pops on alone: each arrives 0.02-0.2 s after the one before.

### 3.2 Steady state: every period (all *derived* as 2 pi / rate)

| Thing | rad/s | Period (s) | Lines |
|---|---|---|---|
| Body rings / their electrons | 4.2, -3.4 / 9, -7.5 | 1.50, 1.85 / 0.70, 0.84 | 1001 |
| Core ring electrons | 6.5, -5.2, 4.2 | 0.97, 1.21, 1.50 | 846-848 |
| Core rings | 3.0, -2.3, 1.7 | 2.09, 2.73, 3.70 | 846-848 |
| Gale / spine / floor spin | 2.4 / 2.1 / 1.6 | 2.62 / 2.99 / 3.93 | 745, 953, 243 |
| Ribbons (12, random) | 1.3-2.65 | 2.4-4.8 | 362 |
| Wall levels | 1.55, 1.31, 1.09, 0.92 | 4.05, 4.80, 5.76, 6.83 | 122-127 |
| Updraft / haze | 1.3 / 0.8 | 4.83 / 7.85 | 983, 993 |
| Gyre | 0.85, -1.25, 0.55, -1.7 | 7.39, 5.03, 11.42, 3.70 | 462-465 |
| Motes / inner rocks / crown / sky eye | 0.72 / 0.55 / 0.62 / 0.45 | 8.73 / 11.42 / 10.13 / 13.96 | 436, 445, 328, 516 |
| Hexagram turn / breath | 0.55 / 1.3 | 11.42 / 4.83 | 1744, 1730 |
| Tendril sweep, wobble, height, reach | 0.42, 0.7, 0.41, 3.1 | 14.96, 8.98, 15.3, 2.03 | 1763-1768 |
| Chain bend | 2.3, 1.7 | 2.73, 3.70 | 1685 |
| Eye breath / light flicker | 1.7 / 7.3, 13.1 | 3.70 / 0.86, 0.48 | 1845, 1962 |

Most rates share no small common multiple. **A few repeat:** 0.55 (Gyro3, inner rocks, hexagram turn), 1.3
(updraft, hexagram breath), 1.7 (Gyro4 counter-turning, CoreRing3, chain bend, eye breath) and 2.3 (CoreRing2 and
chain bend). They sit in different zones, often turn in opposite directions and drive different kinds of motion, so
nothing on screen visibly locks. A new build should still avoid repeats (rule 6). Particle RotSpeeds are random
ranges, no two layers share a life range, and jag rolls run at 30 (bolts), 22 (chains) and 20 (lid bolts) a second.

A surge speeds `spinT`, which drives every turning carrier and electron, not only the gyre (the record says "the
gyre spin"): `spinT += dt (1 + 1.8 e^(-2.2 dt_surge))`, so x2.8 at the peak (line 1941).

### 3.3 Heartbeat (`BEAT = 1.6`, lines 1412-1417, 1969-2012)

Next beat = now + 1.6 + random(-0.08, 0.08). On each beat, in this order:

| Offset | What fires |
|---|---|
| 0 | floor PulseRing, PulseCrisp, PulseSwirl; PulseNeedle x36 (18 at quality 1) out from the floor; CorePulse + CoreFlash; IrisPulse + 2 lid lashes (if the eye is half open); a ground strike with a fork; light kick 4.5 |
| +0.12, +0.19, +0.26, +0.33 | GyroFlare on rings 1, 2, 3, 4 (`0.05 + 0.07 i`, line 1986): a ripple, never one white frame |
| +0.12 | SkyPulse (12 > 50) |

**Decays after a beat** (exp of the time since the beat): column widths +1.4 e^(-7t); outline to white e^(-7t);
links, tendrils, ring Beams, lid glow, pupil, shell colour e^(-6t).

### 3.4 Surge (every third beat) and inhale

- **Inhale.** On the beat before a surge, `inhaleAt = nextBeat - 0.42` (line 1977). It fires InhaleNeedle x70 (35),
  InhaleDust x20 (10) and InhaleRing (lines 1551-1557).
- **Pull.** `pull = clamp((t - inT) / 0.38)^2`: the hexagram shrinks to 55 %, tendrils pull back 62 %, the eye
  squints (-0.15) and the pupil narrows (-0.45). The surge resets pull to 0.
- **Surge** (lines 1532-1549, 1925-1930; the normal beat fires on the same frame too):
  - SurgeFlash (glint 2 > .2:26 > 1, 0.16 s, Br 10, Z 3);
  - SurgeStar (starburst 4 > 56, 0.32 s, Br 4);
  - SurgeDome (ringFringe 6 > 72, 0.5 s, Br 3) and SurgeDomeInk (ringSwirl 8 > 78, 0.6 s, deeper, LE 0). These Sizes
    are half-widths: the record's "about 75 studs";
  - SurgeDust x36 (18), Speed 40-62; SurgeRocks x18 (9), Speed 30-50, Acc -60; ColBurst x30; CoreFlash x2; SkyFlash;
  - four ground strikes at 90 degree steps (each with a fork) and two gyre arcs;
  - EyeFlash, EyeShock, four lashes; the eye opens +0.3 and stares straight out while `se > 0.3`;
  - light kick 9; spin x2.8.
- **Surge decays:** spin e^(-2.2t), eye e^(-2.5t), centre and shell e^(-3t), column e^(-4t).
- **Many brief shapes, not one held picture (rule 9):** flash 0.16 s, star 0.32 s, dome 0.5 s, ink dome 0.6 s,
  eight bolts of 0.24-0.32 s, dust and rocks for 1.1-1.7 s.
- **No camera event (rule 11).** The module has no shake, FOV or grade code; the only "impact" device besides the
  sprites is the light kick. `M.shot` and `M.orbit` are review cameras only.
- **The record's measured peak:** "a bright frame of about 0.15 s (funnel mean luma 155 to 190), not a white-out".

**Bolt-pool limit (found in the code, not checked on film).** A surge beat asks for 18 bolts: 8 for the four ground
strikes and forks, 2 gyre arcs, 4 surge lashes, 2 beat lashes and 2 for the beat's ground strike. Only 10 sets exist,
so `fire()` silently drops the lashes and the beat strike on that frame. Size the pool for the busiest frame.

### 3.5 Stop and outro

`Stop()` sets `stopT` and calls `loop:Stop()` (lines 2020-2031):
- Loop emitters stop and loop Beams close over their WidthOut (0.25-0.35 s).
- No new lightning starts. Rig FX switch off. Shells fade over 0.4 s, links and tendrils over 0.4 s, the eye closes
  over 0.35 s, the light over 0.5 s, and a levitating rig sinks over 0.45 s.
- The Outro cues fire:
  - 0: Collapse (ringSwirl 28 > 0.5 in 0.45 s, RotSpeed 200, Br 4) and CollapseNeedle (60 inward);
  - 0.05: FallingRock (22 from a 30 x 14 x 30 box at 12 up, Acc -60);
  - 0.44: EndFlash (glint 1 > .25:10 > 0.5, 0.14 s, Br 10);
  - 0.46: EndShock (2 > 30, 0.5 s) and EndDust (26).
- The instances are destroyed when Kit.loop's tail ends. The tail is the longest loop life: FloatRock, 6 s (VFXKit
  line 857), so destruction comes about 6.05 s after Stop (*derived*). The Highlight outline stays on until then
  (`finish`, line 1609).
- `Stop(true)` removes everything at once.

---

## 4. Colour script and value budget

| Band | Colours | Where |
|---|---|---|
| White-hot (small only) | white | CoreHot (Br 8), electron heads (Br 8), lid core, bolt cores (Br 9 for their first 22 %), motes (Size 0.18, Br 16), HeadDust (Br 14), eye glows (Br 12), sparks (Br 10-12), and the birth colour of needles, glints and arcs |
| Flash (2-10 frames) | white | IgniteFlash 0.12 s, SurgeFlash 0.16 s, EndFlash 0.14 s (all Br 10); EyeFlash 0.2 s at Br 6; CoreFlash 0.16 s |
| Light body | ice > cyan > azure | rings, swirls, ribbons, column, lids, iris, halo; big sprites at Br 1-3.6 |
| Saturated mid | azure > cobalt > indigo, LE -1 / Br 6 | wall Hue, CrownHue: the storm's colour lives here (rule 3) |
| Dark body | indigo > deep > deeper, LE -1.3 / Br 2.2-2.4 | wall and crown cloud, Z -2 to -2.2, behind the gusts (rule 3) |
| Dark backdrop | deeper > ink, LE -1.2, near opaque | HaloDark (Z -5, 12-13 copies alive) and EyeCloud (Z -4, about 23 alive): the *intended* dark masses behind the two focal points |
| Ink partners | deeper / ink, LE 0, Br 0.7-1 | arm inks, gyre ink, ColInk, ink ribbons, bolt ink, pupil, surge ink dome |
| Matter | dust, rock, LE 0, Br 1.1-1.3 | dust, rocks, shards: residue adds no light (rule 8) |

How the budget is kept:
- **Brightness follows sprite area (rule 10).** Size 36-50 sprites run at Br 2.4-4.5 (SkyDots 2.5, VortexSwirl 3.2,
  PulseRing 4.5 for 0.55 s); Size 5.5-14 iris layers at Br 1.2-3.4; small dots at Br 12-16.
- **Flares are staggered.** Gyre flares 0.07 s apart at Br 2.8 (se2a's Br 9 flares on one frame washed the storm
  white). The sky answers 0.12 s late. Ripples happen in space as well as time: floor first, gyre next, sky last.
- **Cyan, not white,** for swirl stacks; animated swirl sprites only on the two widest gyre rings.
- **A dark backdrop makes thin lines read** (record lessons):
  - A dark glowSoft shows only its small bright middle. Overlapping smoke puffs at negative LE make a real mass
    (HaloDark, EyeCloud), and the hexagram links, core rings and lid bolts read in front of it.
  - This is a deliberate break of rule 4's "stacking is a hole": the stack *is* the hole, behind the focal point,
    and nowhere else. The floor shade stays at 2.6 copies.
- **Every bright family has a partner:** arms and arm inks, gyre lines and gyre ink, column and ColInk, ribbons and ink
  ribbons, bolts and ink bolts, core swirl and CoreInk, pupil rim and pupil dark, SurgeDome and SurgeDomeInk.
- **Ramps cool as they die:** white > ice > cyan > azure on most light layers; wall cloud ends deeper; dust ends
  dustDeep.

---

## 5. Scale, quality levels and cost

### 5.1 What `quality` 1-3 changes (code, not measured)

- **Loop layers** (Kit.loop, VFXKit lines 1306-1370): Rate x 0.45 / 0.7 / 1; Tier-2 layers do not start at quality 1.
  No layer is Tier 3, so quality 2 and 3 play the same layers.
- **Tier-2 layers:** ArmOuter and its ink, MidRing, 4 FloorLines, GustSmall, Grit, level-3 needles, CrownGlint,
  HeadDust, Twinkle, RockGlow, SkyDots, EyeCloudLit, IrisDots, CatchGlint, VortexInk, BodySpark, CoreMote, HaloDots,
  CoreRingInk, OrbTrail, ShockCrisp. Tier-2 Beams: RibbonCore x8, ColInk, GyroBeamCore x8, GaleLine x4.
- **Intro and outro bursts:** Count x tierScale, rounded, at least 1 (VFXKit line 1034).
- **Module counts** (quality 2-3 / 1): arc and fork sparks 6 / 3, bolt dust 8 / 4, beat needles 36 / 18, surge dust 36
  / 18, surge rocks 18 / 9, inhale needles 70 / 35, inhale dust 20 / 10.
- **Unchanged at every quality:** ground-bolt sparks 18, the surge's ColBurst 30, single flash sprites, all 326
  module-driven Beams (bolts 150, links 72, tendrils 72, lid bolts 32), the rig FX, the shells and the light.

### 5.2 Live particles: an ESTIMATE from the code

Sum of Rate x mean Life for every loop emitter (not measured; `M.estimate(q)` gives the kit's static count; the
module-driven layers are outside it).

| Group (quality 3) | Live | Group | Live |
|---|---|---|---|
| Wall (cloud 120, grit 99, hue 60, rocks 52, gusts 53, needles 26) | ~410 | Tempest centre (electrons 105, orbs 115 of which trails 84, core and halo 62, rings 12, tendril tips 17) | ~311 |
| Ribbons (head dust 90, glints 14) | ~104 | Motes and twinkles | ~120 |
| Crown | ~47 | Storm's Eye | ~48 |
| Floor (fixed 31, turning 37, whirlpool 11) | ~79 | Updraft, shards, haze | ~42 |
| Body box, heart, body rings | ~66 | Gyre / sky eye / column / gale / inner rocks | 23 / 13 / 21 / 21 / 19 |

- **Template total, quality 3: about 1,320 live.** Quality 2 about 930 (x 0.7). Quality 1 about 425 (Tier-1 layers
  only, about 945, x 0.45).
- **Rig FX on an R6 rig** (6 visible parts): about 100 more at every quality (eye trails 41, flames 35, hands 12).
  An R15 rig has more parts and more.
- **Surge frame:** roughly 300 more for under a second (dust 36, rocks 18, ColBurst 30, needles 36, about 108 bolt
  sparks, 64 bolt dust).
- **For scale:** rule 5's demo budgets are auras 400-900 and the ultimate's Verdict peak 1,084. The Storm Eye's steady
  state (about 1,420 with an R6 rig) is about 30 % above that peak. The template holds about 280 emitters and 474
  Beams (counted from the code). Its cost has not been measured (section 10).

### 5.3 Scaling the recipe (PROPOSALS: the module was only ever filmed at this size)

The module has **no single scale parameter**. Geometry lives in many constants:
- R0, SLOPE, COL_*, LEVELS, CROWN_H, GYRO, `SKY_H` *and* `M.EYE_H`, M.CORE_H, CORE_RINGS, M.EYE_*;
- the gale 42 / 39-45, motes 15, inner rocks 11, updraft 12, haze 7, the VORTEX sizes, the pulse and surge sizes;
- the strike heights 20-27 / 3-23 / clamp 1-27, the gyre-arc limit 26, the hexagram 13, the tendril heights 13 +- 10.

To re-scale, first lift them into one factor S.
- **Keep the small scale small (rule 5).** Dots, glints, needles, sparks and arcs keep their Size. Raise their Rate
  with the area (about S squared) and the spawn volume instead.
- **Brightness by area (rule 10).** A sprite that grows past Size 12 or 25 drops to Br 5 or 3.
- **Smaller worn aura (radius about 4-8).** Keep the floor seal, two wall levels, 4-6 ribbons, the body rings, the
  wearer's power and the heartbeat. Make the Tempest Heart the body heart. Drop the gale, the sky eye, the Storm's Eye
  and three gyre rings. Read `craft/recipes/aura.md` for worn-aura rules (a meter, the wearer's own camera).
- **Bigger domain (100+ studs).** Add wall levels and gyre rings instead of stretching puffs, size the bolt pool for
  the busiest frame (3.4), and keep the top terminus inside the camera the game really uses (rule 13): a camera 16
  back and 5 up at FOV 70 sees nothing above about 23 degrees, so an eye 46 up is outside the wearer's own frame.
- **Re-colour.** Move the whole ladder of 2.2 together (nine steps, light to ink) and keep each layer's step.

---

## 6. Revision history distilled (record lines 77-95)

Asset ids per version are in the record. The table in section 0 gives the client's words; this one gives each change.

| Tag | Change | Why |
|---|---|---|
| se1a | four turning wall levels, ribbons, column, floor, lightning, start-up, outro | the brief |
| se1b | wall ShapePartial 0.08-0.2, smaller puffs, LE -1.3, needles locked and short | dark blob; sprinkler arcs |
| se1c | lip-to-floor lightning with forks and a cloud flash; bigger ignite; CrownRing on an attachment | flat rings scattered on a big carrier |
| se2a | gyre, sky eye, whirlpool, heartbeat | "bland" |
| se2b | swirls on two rings, cyan; darker ink rings; rippling flares; strands on Beam circles | white-out |
| se3a | surge, inhale, gale, heart, spin warp, gyre arcs, ten bolt sets | "Push it further" |
| se3b | polyline bolts, 5 segments, re-rolled 30 / s | straight pale bars |
| se4a | Tempest Heart | "it looks empty" |
| se4b | hurricane halo; bolder heart, rings, orbs, links | lines lost behind the outer gyre |
| se4c | dark eye from smoke at LE -1.2; hexagram faces the camera; outer gyre quieter | white mass; edge-on sigil |
| se4d | star core (Br 8); thicker links, bigger orbs | heart dim |
| se5a | the Storm's Eye; flames, arcs, eyes, hand orbs on the wearer | column ended in nothing |
| se5b | bigger body FX, body rings, bolder lids, sclera | body FX invisible |
| se5c | Highlight fill off; ForceField shell; eye glows stream back | the fill hid the body FX |
| se5d | lid and sclera widths about x4; strands on energy_strip_v | hairline lids |

---

## 7. Anti-patterns seen in this effect

| Look | Cause | Fix (version) |
|---|---|---|
| A dark blob fills the funnel | Disc ShapePartial 0.8 fills from the rim inward over 80 % of the disc | 0.08-0.2 for a rim band (se1b) |
| Flat rings scattered sideways | a flat emitter on a big carrier: Box births over the part's width | put flat rings on an Attachment (se1c) |
| Faint sprinkler arcs across the sky | unlocked tangent needles on a turning carrier | Locked, life 0.18-0.3 s (se1b) |
| "Bland next to the reference" | a clean build with no signature motif and no rhythm | a big own motif (gyre) and a heartbeat (se2a) |
| White-out on the beat | four additive swirl stacks plus Br 9 flares on one frame | swirls on two rings, cyan, flares Br 2.8 staggered 0.07 s (se2b, later) |
| Lightning as smooth pale bars | one curved Beam per bolt | polyline of straight Beams, inner points re-rolled (se3b) |
| A burst that reads as noise | no anticipation | a 0.42 s inhale before every surge (se3) |
| "Empty", nothing in the centre | thin lines round a hollow eye | one bold focal object: dark mass plus the brightest point (se4) |
| A sigil invisible to a low camera | a flat horizontal hexagram | rebuild its plane from the camera every frame (se4c) |
| A dark backdrop that does not show | a dark glowSoft shows only its small middle | overlapping smoke puffs at LE -1.2 (se4c) |
| Body FX invisible | a Highlight fill draws over every particle on the body | outline only; colour the body with a shell (se5c) |
| Wide Beams drawn as hairlines | stripSoft and stripThin light only the middle of the width | measure with a solid test Beam, widths about x4 (se5d) |
| Eye glows lost | glare round the head | test with every other emitter off; one still proves it (record) |
| Lashes missing on a surge (code) | 18 bolt requests for a 10-set pool | size the pool for the busiest frame (open) |

---

## 8. Reusable skeleton

> **Excerpts, not a module.** They are copied from the shipped module (line numbers given). The module is the
> tested source; run the compile sweep (`SKILL.md` section 3) and film any rebuild.

How the module is organised:
1. **Constants** (lines 47-66, 118-128) and the **TX / P tables** (72-116).
2. **Helpers** (133-185): `disc`, `spin`, `loopE`, `flatS`, `manual`, `helixP` / `helixT` (a point and its tangent
   on the funnel), `axisCF` (an attachment whose X is a direction: Beam curves), `aimCF` (an attachment whose +Y is a
   direction: emitter Direction Top).
3. **`M.build()`** (190-1176): one template, zone by zone. Turning carriers carry `SpinW` / `SpinA0`. Body pieces
   carry `Body` / `OnBody`, the eye rig `Facing`. Module-driven pieces have predictable names (`BoltA3`,
   `ConP7_2`, ...).
4. **`getTemplate()`** (1181-1187) caches the template and rebuilds when `M.VERSION` changes.
5. **`M.start()`** (1199-2034): clone; collect carriers; size the body box; `place(0)`; Highlight; rig FX and shells;
   light; bolt pool; beat, surge and inhale functions; `Kit.loop(fx, { onDone = finish })`; centre and eye drivers;
   one per-frame connection (RenderStepped on the client, Heartbeat on the server); `Stop`.
6. **Review helpers** (2044-2112): `demo`, `shot`, `orbit`, `reset`, `estimate`.

### 8.1 Carriers turned in `place()` (lines 1237-1260)

```lua
local function place(tt)
  for _, c in ipairs(carriers) do
    if c.body then
      c.part.CFrame = hrp.CFrame * bodyOff
    elseif c.onBody then
      c.part.CFrame = CFrame.new((hrp.CFrame * bodyOff).Position) * CFrame.Angles(0, c.a0 + c.w * tt, 0) * c.off
    elseif c.facing then
      -- turned toward the viewer: full yaw, half the pitch (upright on the server)
      local pos = (origin * c.off).Position
      local cf = CFrame.new(pos)
      local cam = RunService:IsClient() and workspace.CurrentCamera
      if cam then
        local d = cam.CFrame.Position - pos
        local flat = Vector3.new(d.X, 0, d.Z)
        if flat.Magnitude > 1e-3 then
          cf = CFrame.lookAt(pos, pos + flat) * CFrame.Angles(math.atan2(d.Y, flat.Magnitude) * 0.5, 0, 0)
        end
      end
      c.part.CFrame = cf
    else
      c.part.CFrame = origin * CFrame.Angles(0, c.a0 + c.w * tt, 0) * c.off
    end
  end
end
```

`tt` is `spinT`, not `t`: the surge warps one clock and every carrier follows (line 1941).

### 8.2 Polyline lightning re-roll (lines 1569-1583)

```lua
local u = (t - set.t0) / set.dur
-- a new jagged shape about 30 times a second (in effect time): inner points pushed off the line at random
local slot = math.floor((t - set.t0) * 30)
if slot ~= set.lastRoll then
  set.lastRoll = slot
  local n = #set.segs
  local d = set.p1 - set.p0
  local du = d.Unit
  local amp = set.len * 0.12
  for k = 1, n - 1 do
    local r = Vector3.new(rng:NextNumber(-1, 1), rng:NextNumber(-1, 1), rng:NextNumber(-1, 1))
    r -= du * r:Dot(du)
    set.pts[k + 1].CFrame = CFrame.new(set.p0 + d * (k / n) + r * amp)
  end
end
```

The widths, brightness and fade per frame follow in lines 1584-1600 (2.13).

### 8.3 Beat and surge scheduler (lines 1969-2004)

```lua
if t >= nextBeat then
  beatT = t
  beatN += 1
  nextBeat = t + BEAT + rng:NextNumber(-0.08, 0.08)
  if beatN % 3 == 0 then
      surge()
      eyeSurge()
    end
  if (beatN + 1) % 3 == 0 then inhaleAt = nextBeat - 0.42 end
  local q = math.clamp(opts.quality or Kit.quality or 3, 1, 3)
  pulse.ring:Emit(1)
  pulse.crisp:Emit(1)
  pulse.swirl:Emit(1)
  pulse.needle:Emit(q >= 2 and 36 or 18)
  emit(surgeFx.corePulse, 1)
  emit(surgeFx.coreFlash, 1)
  eyeBeat()
  for gi, e in ipairs(pulse.gyro) do gyroAt[gi] = t + 0.05 + 0.07 * gi end
  skyAt = t + 0.12
  strike(true)
  lightKick = math.max(lightKick, 4.5)
end
for gi, at in pairs(gyroAt) do
  if t >= at then
    gyroAt[gi] = nil
    pulse.gyro[gi]:Emit(1)
  end
end
if inhaleAt and t >= inhaleAt then
  inhaleAt = nil
  inhale()
end
if skyAt and t >= skyAt then
  skyAt = nil
  pulse.sky:Emit(1)
end
```

Everything else reads `beatT` and `surgeT` and decays on its own constant (3.3, 3.4). One clock, many responses.

### 8.4 A flat motif that faces the camera, built per frame (lines 1728-1748)

```lua
local R = (13 + 0.7 * math.sin(t * 1.3)) * (1 - 0.45 * pull) * (1 + 0.35 * se) * k0
local right, upv, look = Vector3.xAxis, Vector3.yAxis, Vector3.zAxis
local cam = RunService:IsClient() and workspace.CurrentCamera
if cam then
  local lk = corePos - colPart.CFrame:PointToObjectSpace(cam.CFrame.Position)
  local rt = lk:Cross(Vector3.yAxis)
  if lk.Magnitude > 1e-3 and rt.Magnitude > 1e-3 then
    look = lk.Unit
    right = rt.Unit
    upv = right:Cross(look).Unit
  end
end
local opos = {}
for i = 1, 6 do
  local ph = (i - 1) * math.pi / 3 + spinT * 0.55
  local p = corePos + look * (2.5 + 1.2 * math.sin(ph * 2 + t)) + (right * math.cos(ph) + upv * math.sin(ph)) * R
  opos[i] = p
  orbs[i].Position = p
end
```

### 8.5 Body FX and shells switched on and off (lines 1943-1957)

```lua
local wantBody = t > 0.6 and not stopT
if wantBody ~= bodyOn then
  bodyOn = wantBody
  for _, e in ipairs(bodyFx) do e.Enabled = wantBody end
end
if #bodyShells > 0 then
  local k = math.clamp((t - 0.6) / 0.5, 0, 1)
  if stopT then k *= math.clamp(1 - (t - stopT) / 0.4, 0, 1) end
  local hot = math.min(1, (beatT and math.exp(-(t - beatT) * 6) or 0) + (surgeT and math.exp(-(t - surgeT) * 3) or 0))
  local col = SHELL_C:Lerp(SHELL_HOT, hot)
  for _, sh in ipairs(bodyShells) do
    sh.Transparency = 1 - 0.92 * k
    sh.Color = col
  end
end
```

Every instance made on the rig goes into `bodyInst` (emitters, attachments, the shell folder; lines 1286-1300, 1341).

### 8.6 Cleanup (lines 1605-1618)

```lua
local function finish()
  if finished then return end
  finished = true
  if conn then conn:Disconnect() conn = nil end
  if hl then
    local th = hl
    TweenService:Create(th, TweenInfo.new(0.4 / speed), { FillTransparency = 1, OutlineTransparency = 1 }):Play()
    task.delay(0.45 / speed, function() th:Destroy() end)
  end
  if rig and lev > 0 and levHome then rig:PivotTo(levHome) end
  fx:Destroy()
  for _, i in ipairs(bodyInst) do i:Destroy() end
  if active[target] == h then active[target] = nil end
end
```

`finish` is Kit.loop's `onDone`, so it runs after the outro and the longest loop life. Starting an effect on a target
that already has one hard-stops the old one first (line 1205).

---

## 9. Self-review questions for a domain aura (yes = good)

Answer them from a real-time film in Play (whole field on an orbit, plus a close-up of the wearer), then from a line-up
beside the closest reference at a matched camera (rule 16).

1. Is there a **signature motif** of our own that fills the frame's width, and is it not the reference's shape scaled up?
2. Is the **centre filled** by one bold object: a dark backdrop plus the brightest point?
3. Does the **top end in a terminus**, and is it inside the frame of the camera the game really uses?
4. Is the **wearer the source**, readable from the orbit camera, with no Highlight fill over the body particles?
5. Do you see **three clocks**: continuous turning, a heartbeat rippling zone by zone, and a surge after an inhale?
6. Do **no two neighbouring layers move together**? List the rates and avoid repeats.
7. Is the lightning **jagged**, with an ink stroke behind it, and does every bolt draw on the busiest frame?
8. Is the **surge peak a bright frame of about 0.15 s**, not a white-out? Count the white frames on the film.
9. Does **every bright family have a dark partner**, and is the only stacked dark mass behind a focal point?
10. Do **flat motifs face a low camera**, and do they hold up in the server's upright fallback?
11. Were **strip Beams measured** with a solid test Beam, so that no band draws as a hairline?
12. Are there **three scales in every frame** at the orbit distance?
13. Is the **start-up** staged (floor, ignition, wall bottom-up, centre, gyre, eye), and does the **outro** collapse
    inward, then blow out?
14. Does it read on a **light and a dark backdrop**?
15. Is the **cost** estimated at every quality and measured on a low device?
16. Would the client call it the same level as the Storm Eye? Argue it from the film. A "no" means another round.

---

## 10. Open points

- **No line-up with Carnage** at a matched camera and scale (record, "Open").
- **The Edit-mode copy in the lab's test place is still se1a.** Install se5d in Edit mode and save once the client
  has finished with the live Play session (record).
- **Performance not measured.** No frame time, no device test. Section 5.2 is an estimate from the code (about 1,420
  live at quality 3 on an R6 rig).
- **One backdrop only.** Every version was filmed in the test place in Play from one side. The record names no light-backdrop
  film (rule 12) and no film at quality 1 or 2.
- **The gameplay camera** (16 back, 5 up) cannot see the eye at 46 up (rule 13, *derived*); not filmed.
- **Found in the code, not checked on film:**
  - Surge lashes and the surge beat's ground strike are dropped: the 10-set bolt pool is full (3.4).
  - The Highlight outline stays on for about 6 s after a soft Stop, until Kit.loop's tail ends (3.5).
  - The gyre and core-ring sprites are sized `r / 0.86` (lines 471, 855). Rule 7 measured ringThin
    (15269685466) at 0.70, so GyroLine and CoreRingLine may draw at about 0.81 r, inside their Beam circles. 0.86
    (gyre) and 0.85 (CrownRing) are not in rule 7's table.
  - At `speed` below 1 (review), only Kit.loop layers get TimeScale. The module's `:Emit` bursts and the rig FX play
    at real speed while the schedule runs slowed.
  - `TX.cloud` is declared and never used; `SKY_H` (line 515) duplicates `M.EYE_H`.
