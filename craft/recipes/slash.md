# Recipe: slash (DEMO-SLASH "Violet Rend", katana combo, rev 13)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** approved by the client (rev 6: "i think it looks great"; rev 13: "rev 13 looks great"). One of the three demos the client named as the level to reach ("the orbs, slash, projectiles").

**What the demo still lacks (do not treat it as the ceiling):**
- From the player camera at 30 studs cut 1 is the weakest cell: 32-38 % of the box wide against CHARA-SLASH1's 48-52 % (section 5.2).
- The rend (the effect's own motif) reads only as a small second pop at 30 studs, not as a tear.
- Side-on at 40 studs (edge-on to the cut plane) it is "a narrow upright spray"; a shell mesh (`crescent_shell`) was proposed and never tried.
- Cost: about twice CHARA's 77 particles per hit at quality 3; quality 2 is the level to compare.

Source of truth: `examples/DemoSlash.luau` (`Demo.REV = 13`, `Demo.LIFECYCLE = 2`; archived as
`lab:demos/approved/DemoSlash_rev13.luau`). Record: `examples/DemoSlash.md` (sections 0-14 + Appendix A = round 4).
Scorecard: `evaluation/scorecards/DEMO-SLASH.md`. Final boards: `lab:captures/demos/DEMO-SLASH/pick_*.jpg`.
Line numbers below are `DemoSlash.luau` unless another file is named. "Derived" = computed by this recipe from the
module's formulas and the measured R / L; everything else is a value written in the module or measured in the record.

Note on the name: the brief calls it a three-cut combo. The shipped module is **two cuts** (cut 1 falling right to
left at 0.383 s, cut 2 = the rising finisher at 1.050 s) plus a held finisher pose and a chiburi flick / step back
(poses 1.26 to 2.40 s). There is no third VFX cut. The client's verdicts: rev 6 "whats wrong with the slash? i think it
looks great"; rev 13 "rev 13 looks great" (scorecard line 54: rev 13 ships).

---------------------------------------------------------------------------------------------------------------------

## 1. What it is and why it reads high-end

A two-cleave sword ability (6 s cooldown, cast 2.45 s). Each cut draws a crescent on the blade's real arc, a straight
cut line exactly as long as the damage (12 / 17 studs each side), and, only on a hit, a held line with a tear motif
and a burst of needles at each target. Every decision that lifted it from "ink stickers" (round 4) and "PNG glow mass"
(rev 5) to approved:

1. **It is drawn as light, not as objects.** Bodies are saturated violet at *negative* LightEmission (-0.5 to -1.75)
   with Brightness 4 to 6: the texture's core clips to white and the hue lives in the falloff (comment lines 55-58).
   Additive LE 1 is kept for thin cores only (ArcHot, LineHot, HoldCore, rift lips, glints). Round 4's opaque ink
   cut-outs "darker than the sky" were rejected on sight by the lead (scorecard 519-521).
2. **Every body has a dark partner.** Ink `#0a0314` copies at LE 0 / Brightness 1: behind the light on the crescent
   (CresDark ZOffset -0.6) and the line (LineDark -0.4), *in front of it* on the fan (FanDark ZOffset 1.7 vs fan 1.5).
   This took the darker-pixel share from 15 % to 43 % (CHARA 52 %) and contrast from 1.99 to 3.06 (record 12.3/12.5).
3. **The shapes come from the body, not from a guess.** The cue is the blade tip's fastest frame, measured from the
   clip (lines 550-557); the cut plane, swing centre and radius come from a circle through three tip positions
   (lines 564-577); crescents are sized to that radius and turned per spawn so their arc lies on the blade's path
   (`aimCrescents`, lines 1381-1400). Body and VFX share one clock (markers), also in slow motion.
4. **Needles you can count, not a glow ball.** The hit is a fan of thin VelocityParallel streaks (CHARA's "Downward
   Impact" 4x4 at Rotation 90, Squash 1.3 -> 2.4, LE -1.75; lines 1138-1146), 18 + 10 light and 6 + 3 ink on the
   finisher, plus 3-4 long speed lines. The round flare and the soft glow were shrunk or turned into a thin needle
   along the cut (rev 6: "solid white disc" -> `streakThin` flash, lines 1088-1093).
5. **Three scales at every moment.** Large (crescent, line, fan), medium (streaks, speed lines, dashes, curls),
   small (sparks with blinking size curves, flecks, glints, embers). No moment is one sprite.
6. **Range tellers end at the reach; hit flair may fly past it.** Everything that also shows on a miss ends exactly
   at +-REACH (`vReach`, lines 677-681); the hit-only burst keeps rev 6's long thrown lines (rev 13 rule, lines
   1126-1137). Cutting the flair to the reach (rev 12) "cost the hit moment for no gain in honesty" (lead, scorecard
   263-268).
7. **It reacts.** Swing on every cut, Hold once per cut that hit, Contact once per target (Lite for the 2nd+),
   hit-stop 0.05 / 0.09 s only on a hit, ONE camera event per cast (finisher hit only). A miss is clean and short.
8. **It leaves something.** 0.2 to 0.7 s after the hit: a lit smoke seam (Scar / ScarLit) narrows shut, curls lift
   off it, shards fall, embers drift up (rev 9; before it "an empty half second").
9. **No PointLight, no screen flash, no colour inversion.** Floor stays untouched (rev 9 removed the light that
   bleached a round patch).

---------------------------------------------------------------------------------------------------------------------

## 2. Final layer stack, exact (rev 13)

Conventions (from the module):
- Values "a / b" = cut 1 / cut 2 (`big` = cut 2). `R` = measured tip radius 5.62 / 4.80 studs (record line 439);
  `k` = 1 / 1.25 (`dims`, line 686); `L` = `Demo.REACH` = 12 / 17 (line 660); `vK = L / 12` = 1 / 1.417.
- Template root frame (every template): origin = contact on the tip circle, +X = cut direction, +Y = cut-plane normal,
  -Z = outward from swing centre (lines 588-589, 654-655). Spawned in world space, never welded (`Kit.spawn`).
- All particles: LightInfluence 0 (Kit default, `Kit.emitter` line 250), Orientation FacingCamera unless said.
  All beams: FaceCamera true (lineBeam line 694; arc beams explicit), LightInfluence 0.
- Kit keys: `Count` = burst (EmitCount), `Rate` + `Duration` = enabled window, `Delay` = EmitDelay, beam
  `Duration` = enabled window, `WidthIn` / `WidthOut` = seconds to open / close the width (VFXKit lines 12-26).
- `Size` entries are `{ time, value, envelope }`; Size = particle half-width in studs (VFXKit line 215).
- Tier 2 = skipped at quality 1. Counts and rates x `Kit.tierScale = { 0.45, 0.7, 1 }` (VFXKit line 57).

### 2.0 Textures (`Demo.TEX`, lines 59-96; all catalogue ids of the reference place)

| Key | Id | Source effect | Used by |
|---|---|---|---|
| cresBrush | 16445026823 | CARNAGE brush crescent with streaks | CresBody |
| cresCrisp | 126992743918388 | LOVE-SKILL crisp tapered crescent | CresEdge |
| cresThin | 122460061985642 | CARNAGE / MONARCH thin crescent, sparkly edge | CresThin |
| cresSoft | 12104767407 | CARNAGE / ICESHOT soft crescent | CresDark |
| stripHot | 1849531275 | LQ-SAFE thin hot strip (flows along image Y) | ArcHot, LineHot, HoldCore, RiftLip* |
| stripStreak | 6091474388 | LQ-SAFE scratchy streak tile | ArcStreak, LineStreak, HoldStreak |
| stripSoft | 16892512753 | AQUA-AURA soft band | ArcGlow, LineGlow, LineDark, HoldGlow, RiftDark |
| stripRag | 16892471050 | GALACTIC-AURA ragged band | LineRag, HoldRag |
| trailStreak | 18227822694 | TRAIL-2 / 9 streaky fade | TrailHot |
| trailFlame | 18734775448 | TRAIL-5 / 6 flame trail | TrailGlow |
| streakThin | 7994629137 | LOVE-SKILL thin horizontal streak (image X along velocity, Rotation 0) | StreaksF/B, WaveF/B, Flash, SnapPop |
| streakDash | 93070404761491 | LOVE-SKILL 4x4 dashes | Dashes |
| speedline | 93738574134166 | CHARA SpeedLine 4x4 (vertical: Rotation 90) | WaveLines, SpeedLines* |
| impactStreak | 13997926164 | CHARA "Downward Impact" 4x4 (vertical: Rotation 90) | HoldDash*, Fan* |
| flare | 107202748597502 | MAINEXP Flares8 | (declared; unused in rev 13: the round flare became a needle) |
| starburst | 88146287569612 | LOVE-SKILL spiky starburst | FlashStar |
| radial | 12043778355 | LOVE-SKILL radial thin streak burst | Radial |
| jag | 127136593142768 | ICESHOT jagged shard burst | Jag |
| ring | 133650067075481 | ICESHOT crisp ring, ragged fringe | Ring (cut 2) |
| glow | 6673021984 | CARNAGE / JOYBOY / MONARCH soft glow | Glow |
| spec | 10747986900 | MAINEXP Specs1 | LineSparks, Embers, SparksF/B |
| flecks | 82473136093916 | LOVE-SKILL 4x4 jagged flecks | LineFlecks, SnapSparks, Flecks |
| flares | 14379746490 | MAINEXP Flares1 4x4 | Splatter |
| star4 | 17062452122 | MAINEXP Star12 thin four-point star | HoldGlints, Twinkles, D1GlintStar |
| lens | 15615341722 | ICESHOT lens flare with long rays | D1Glint (wind-up) |
| scarSmoke | 6045867277 | LQ-SAFE vertical smoke-wisp tile | Scar, ScarLit |
| curl | 9732664178 | LOVE-SKILL / VOIDSTORM 4x4 thin curls | Curls, ScarCurls |
| wisp | 89816655384560 | LOVE-SKILL / VOIDSTORM 4x4 faint wisps | Wisps |
| shard | 16010698693 | LQ-RAINBFLAME 4x4 triangular shards | Shards, ShardsDark |

Crescent texture calibration at Rotation 0, seen from above (lines 60-61, record 3): arc middle at 135 (cresBrush),
165 (cresCrisp), 215 (cresThin), -30 (cresSoft) degrees, 0 = +X, 90 = -Z; outer radius / Size = 0.91, 0.83, 0.90, 0.96.
**Any new crescent texture needs these two numbers measured first** (`ArcCentre`, `rFrac`).

Palette (lines 118-121): ink `#0a0314`, deep `#3c1280`, violet `#7d2eff`, hot `#a877ff`, lilac `#d6bcff`, white
`#ffffff`, magenta `#ff9df0` (blade glint accent only).

### 2.1 Anticipation (blade, on the katana; `buildBlade`, lines 1287-1322)

| Layer | Type | Values |
|---|---|---|
| D1Glint | ParticleEmitter on BladeTip, `Locked = true` | lens 15615341722, Count 1, Life 0.22, Size {0,0} {0.25,3.4} {0.6,1.6} {1,0}, Rotation -15..15, LE 1, Brightness 10, Color magenta, ZOffset 1 (1313-1316) |
| D1GlintStar | same | star4 17062452122, Count 1, Life 0.26, Size {0,0} {0.2,2.2} {0.5,0.8} {0.7,1.5} {1,0} (double blink), RotSpeed 220..260, Rotation 0..45, LE 1, Brightness 10, lilac, ZOffset 1.1 (1317-1320) |
| TrailGlow | Trail BladeBase -> BladeTip | trailFlame 18734775448, Stretch, Lifetime 0.13, Color violet -> deep, Transparency {0,0.3} {0.6,0.6} {1,1}, LE 1, Brightness 3, WidthScale {0,1} {1,0.55}, MinLength 0.05, FaceCamera false, LightInfluence 0 (1290-1310) |
| TrailHot | Trail BladeMid -> BladeTip | trailStreak 18227822694, Lifetime 0.09, Color lilac (0) hot (0.4) violet (1), Transparency {0,0} {0.55,0.25} {1,1}, LE 0.7, Brightness 6, WidthScale {0,1} {1,0.4} (1311-1312) |

Timing: Glint markers at 0.19 s and 0.84 s (lines 600-601), i.e. 0.19 / 0.21 s before each cue (during the coil). Trails are enabled only
while the tip is faster than `TRAIL_SPEED = 70` studs/s (line 126; window search lines 558-563), markers
`TrailOn` = first fast frame - 1/60, `TrailOff` = last fast frame + 1/60. In slow motion the trail Lifetime is
divided by the speed (line 1670) so the trail length on screen stays the same.

### 2.2 Build / swing (`Cut<i>Swing`, every cut, hit or miss; `buildSwing`, lines 727-860)

**Crescents.** Four flat particles on attachment `Pivot` at `tilt * CFrame.new(0, 0, R)` (= the swing centre, line
733). Common (cres(), lines 744-758): Count 1, Speed 0.01, Direction Top or Bottom (whichever plane normal points up
in the world, line 736), Orientation **VelocityPerpendicular** (lies flat in the cut plane), Delay 1/120 (so
`aimCrescents` can set Rotation the frame before emission), Size `{0, 0.86 s} {0.3, s} {1, 1.08 s}` with
`s = R * heroK * K / rFrac`, `heroK` = 1.18 / 1.45 (line 731). Attributes `ArcCentre`, `ArcLead = 0.4 * sweep`,
`ArcRate = sweep / life`; `sweep` = 46 / 52 degrees (line 738) x the layer's `Sweep`. `aimCrescents` sets
`Rotation = ArcCentre - (theta - s * ArcLead)` and `RotSpeed = -s * ArcRate` (lines 1396-1397): the arc starts 40 % of
its sweep behind the contact and sweeps forward through it.

| Layer | Tex | Life | K / Sweep | Size s (derived, cut 1 / cut 2) | Transparency | Color | LE | Br | ZOff | Tier |
|---|---|---|---|---|---|---|---|---|---|---|
| CresDark (762-766) | cresSoft | 0.17 / 0.19 | 0.98 / 1 | 6.77 / 7.11 | {0,0.15} {0.5,0.3} {1,1} | ink | 0 | 1 | -0.6 | 1 |
| CresBody (767-771) | cresBrush | 0.17 / 0.2 | 1 / 1 | 7.29 / 7.65 | {0,0.15} {0.12,0} {0.5,0.1} {1,1} | hot (0) violet (0.35) deep (1) | **-1** | **5** | 0.2 | 1 |
| CresThin (772-776) | cresThin | 0.15 / 0.17 | 1.12 / 1.3 | 8.25 / 8.66 | {0,0.3} {0.25,0.1} {0.6,0.5} {1,1} | lilac -> violet | 0 | 6 | 0.3 | 2 |
| CresEdge (777-781) | cresCrisp | 0.12 / 0.14 | 1.05 / 0.8 | 8.39 / 8.80 | {0,0.05} {0.6,0.15} {1,1} | lilac (0) hot (0.3) violet (1) | 0.6 | 3.5 | 0.4 | 1 |

Derived ArcRate of CresBody: 46 / 0.17 = 271 deg/s (cut 1), 52 / 0.2 = 260 deg/s (cut 2). Each crescent is 0.12 to
0.2 s alive; the edge is shortest and the dark partner outlives the body slightly (rev 6: "+0.03 s").

**Arc beams** (same arc as camera-facing beams so an edge-on view still shows a curve; lines 784-809). Attachments on
the tip circle at `phi` = -65 deg -> +35 deg (cut 1) / -45 -> +60 (cut 2) (line 789), each oriented along the tangent;
Bezier handles `kArc = R * 4/3 * tan(span/4)` (line 791; derived 3.49 / 3.16 studs), Segments 20.

| Beam | Tex, mode | Width0 -> Width1 | Color | Transparency | LE | Br | ZOff | Duration / WidthIn / WidthOut |
|---|---|---|---|---|---|---|---|---|
| ArcGlow | stripSoft, Stretch | R*0.1 -> R*0.5*k | deep (0) violet (0.6, 1) | {0,1} {0.4,0.72} {1,0.6} | 1 | 1 | 0 | 0.13k / 0.015 / 0.07 |
| ArcStreak | stripStreak, Wrap, TextureLength R*1.5, TextureSpeed 5 | 0.1 -> R*0.42*k | violet (0, 0.7) hot (1) | {0,1} {0.35,0.3} {1,0.05} | -0.5 | 5 | 0.2 | 0.12k / 0.015 / 0.06 |
| ArcHot | stripHot, Stretch | 0.04 -> R*0.08*k | violet (0) hot (0.5) lilac (1) | {0,1} {0.3,0.2} {1,0} | 1 | 5 | 0.4 | 0.1k / 0.012 / 0.05 |

The width taper (thin at the tail, full at the head) plus the transparency ramp (invisible tail, solid head) makes a
comet-shaped arc that is brightest where the blade is.

**Cut line** (five bands, each = two beams meeting at the contact, widest there and tapering to `Width * Tip` at
`+-len`; transparency `{0,1} {0.12, a+(1-a)*0.4} {0.3,a} {1,a}` toward the tip, mirrored on the forward half;
`band()`, lines 700-715). All Segments 2, length L unless said.

| Band | Tex, mode | Width (at contact) | Color | Alpha (body transparency) | LE | Br | ZOff | Duration / In / Out | Tier |
|---|---|---|---|---|---|---|---|---|---|
| LineDark (812-815) | stripSoft, Stretch | 1.3k | ink | 0.2 | 0 | 1 | -0.4 | 0.14k / 0.02 / 0.08 | 1 |
| LineGlow (816-819) | stripSoft, Stretch | 1.6k | violet | 0.75 | 1 | 1 | 0 | 0.14k / 0.02 / 0.09 | 1 |
| LineStreak (820-823) | stripStreak, Wrap, TexLen 7, TexSpeed 7 | 1.5k | violet | 0.1 | -0.5 | 4 | 0.2 | 0.15k / 0.02 / 0.1 | 1 |
| LineRag (824-827), len 0.9L | stripRag, Wrap, TexLen 9, TexSpeed 4 | 1.0k | violet | 0.2 | -0.5 | 3 | 0.3 | 0.12k / 0.02 / 0.08 | 2 |
| LineHot (828-831), Tip 0.15 | stripHot, Stretch | 0.22k | lilac | 0 | 1 | 6 | 0.5 | 0.17k / 0.015 / 0.1 | 1 |

Default Tip (taper) 0.1 (line 701). Note the order: dark at the bottom, the hot core longest-lived and on top.

**Streaks along the cut** (lines 833-858). Carriers: `FwdCarrier` at x = -0.45L, box 0.6L x 0.3 x 1.4; `BackCarrier`
mirrored at +0.45L (837-838). So forward streaks are born 0.75L..0.15L behind the contact.

| Emitter | Values |
|---|---|
| StreaksF | streakThin, VelocityParallel, Count 12 / 14, Direction Right (+X), Speed {0.45 vThin, vThin}, Spread 5, Drag 6, Life 0.1-0.2, Size {0, 2.2k, env 0.9k} {1, 1.5k, env 0.6k}, Squash {0,-0.8} {1,-1.5}, Transparency {0,0} {0.7,0} {1,1}, Color hot (0) violet (0.3, 1), LE -0.5, Br 6, ZOffset 0.6 |
| StreaksB | same on BackCarrier, Count 5 / 6, Direction Left, Speed {0.4 vThin, 0.85 vThin} |
| Dashes (Tier 2) | streakDash 4x4 FlipMode Random, on FwdCarrier, Count 7 / 9, Right, Speed 25vK..70vK, Drag 5, Spread 8, Life 0.12-0.25, Size {0, 1.5k, 0.5} {1, 0.6}, VelocityParallel, Squash {0,-0.3} {1,-0.8}, lilac -> violet, LE 0, Br 10, ZOffset 0.7 |

`vThin = vReach(1.12 L, 3.1k * 1.8, drag 6, life 0.2)` (line 840): derived 57.9 / 88.9 studs/s.

### 2.3 Peak (contact, `Cut<i>Contact`, once per target hit; `buildContact`, lines 1061-1268)

On attachment `Hit` at the root (line 1066). `lifeK` = 0.75 / 1 (cut 1 shorter so it clears before cut 2, line 1067).
`n(count)` halves counts on the Lite variant (1071-1073). `flair = not lite`; `room` = 0.95L (lite 0.55L) (1133-1137).

**Hot centre (first 0.07-0.26 s)**

| Layer | Values |
|---|---|
| Glow (not lite; 1081-1087) | glow 6673021984, Count 1, Life 0.26, Size {0,3k} {0.2,5k} {1,6k}, Transparency {0,0.78} {0.3,0.86} {1,1}, violet, LE 1, Br 1, ZOffset -0.5 (a faint violet ground, nothing more) |
| Flash (1088-1093) | streakThin, Count 1, Life 0.07, Direction Right, Speed 1, VelocityParallel, Squash {0,-1} {1,-1.8}, Size {0, 0.55Rk} {0.3, 0.75Rk} {1, 0.8Rk}, Transparency {0,0} {0.5,0} {1,1}, lilac -> violet, LE 1, Br 6, ZOffset 2. **A thin hot needle along the cut, not a round flare.** |
| FlashStar (1097-1101) | starburst, Count 1, Delay 1/60, Life 0.06, Direction Right, Speed 1, VelocityParallel, Squash -0.6 (stretched along the cut), Size {0,4.5k} {0.3,6.5k} {1,7k}, violet, LE -0.5, Br 4.5, ZOffset 1.8 |
| Radial (not lite; 1103-1108) | radial, Count 1, Life 0.14, VelocityParallel, Squash -0.5, Size {0,4.5k} {0.25,8k} {1,10k}, Transparency {0,0.1} {0.5,0.2} {1,1}, violet, LE -0.5, Br 4, ZOffset 1.2 |
| Jag (not lite; 1109-1114) | jag, Count 1, Life 0.1, VelocityParallel, Squash -0.4, Size {0,3.5k} {0.3,6k} {1,7k}, Transparency {0,0} {0.6,0.1} {1,1}, violet, LE -1, Br 5, ZOffset 1 |
| Ring (cut 2 only, not lite, Tier 2; 1255-1263) | ring, on `RingPlane` = tilt, Count 1, Delay 1/60, Life 0.14, Direction Top, Speed 0.01, VelocityPerpendicular (lies in the cut plane), Size {0,0.3R} {0.35,0.75R} {1,0.9R}, Transparency {0,0.1} {0.5,0.3} {1,1}, hot -> violet, LE 0.5, Br 3, ZOffset 0.3 |

**The fan (hit-confirm flair; 1138-1161).** Common `fan`: impactStreak 4x4, VelocityParallel, **Rotation 90**, Drag 6,
Spread 26, Life 0.18..`fanLife` (= 0.42 lifeK + 0.1 = 0.415 / 0.52), Squash {0,1.3} {1,2.4}, Transparency {0,0}
{0.6,0} {1,1}, Color hot (0) violet (0.2, 1), **LE -1.75, Br 5**, ZOffset 1.5. Full contact Size {0, 1.5k, 0.5}
{1, 2.6k, 0.8}.

| Emitter | Count (full) | Direction | Speed (full contact) | Other |
|---|---|---|---|---|
| FanF | 15 / 18 | Right | 40vK..80vK (= 40-80 / 56.7-113.3) | |
| FanB | 8 / 10 | Left | 35vK..65vK | |
| FanDark | 5 / 6 | Right | 35vK..70vK | Size {0,1.2k,0.4} {1,2.0k,0.6}, ink, LE 0, Br 1, **ZOffset 1.7 (in front of the light fan)** |
| FanDarkB (Tier 2) | 3 | Left | 30vK..60vK | as FanDark |

Lite contact: Size `{0, 0.11 L sK, 0.03 L sK} {1, 0.14 L sK, 0.035 L sK}` (sK 0.6), speeds from `vReach(room, 0.6 L sK,
6, fanLife)` so the burst stays inside 0.55L (lines 1141-1142, 1148-1161).

**Speed lines (flair; 1166-1195).** speedline 4x4, VelocityParallel, Rotation 90, Life 0.115-0.2, Transparency {0,0}
{0.65,0} {1,1}, hot (0) violet (0.3, 1), LE -0.5, Br 6, ZOffset 1.6. Full contact: Spread 8, Size {0, 6k, 1.5}
{1, 9k, 2}, Squash {0,0.475} {1,2.11} (grows while it stretches). Counts / speeds: SpeedLines 3 / 4 at 20-60
(Right); SpeedLinesB 2 at 20-50 (Left, Tier 2); SpeedLinesDark 1 / 2 at 20-55 (ink, LE 0, Br 1, ZOffset 1.65).
Lite: Spread 11, Size {0, 0.48 L sK, 0.06 L sK} {1, 0.38 L sK, 0.05 L sK}, Squash 0.475 -> 1.0, Speed 2-8 (they stand
at the contact and shrink while they stretch, so their half-length never passes the reach).

**Small scale (1200-1218).** `blink` size curve: {0,0} {0.08,0.6k,0.2} {0.25,0.2} {0.4,0.5k,0.15} {0.6,0.15}
{0.78,0.4k,0.1} {1,0} (three blinks in one life). `spark`: spec, Drag 7, Life 0.4lifeK-0.8lifeK, Size blink,
Accel (0,-14,0), white (0) lilac (0.3) violet (1), LE 0.5, **Br 14**, ZOffset 1.7.
- SparksF: Count 9 / 12, Right, Speed 45-135, Spread 55.
- SparksB: Count 5 / 6, Left, Speed 35-100, Spread 60.
- Splatter: flares 4x4 Random, Count 6 / 8, Right, Speed 45vK-95vK, Drag 8, Spread 35, Life 0.3lifeK-0.6lifeK,
  Size {0,0.8k,0.3} {1,0.25}, VelocityParallel, Squash {0,-0.4} {1,-1}, lilac (0) hot (0.3) violet (1), LE 0.1,
  Br 10, ZOffset 1.4.

### 2.4 Release (the Hold, `Cut<i>Hold`, once per cut that hit; `buildHold`, lines 865-1054)

`holdDur` = 0.3 / 0.34 (line 869). Line fades (870-871): `lineFade` {0,1} {0.1,0.35} {0.3,0.05} {0.5,0} {0.7,0.05}
{0.9,0.35} {1,1} (solid in the middle, fading to both ends); `glowFade` {0,1} {0.15,0.75} {0.5,0.5} {0.85,0.75} {1,1}.

| Layer | Type, attach | Values |
|---|---|---|
| HoldGlow (872-876) | beam -L..+L | stripSoft Stretch, Width 1.1k, violet, LE 1, Br 1.1, glowFade, Delay 0.03, Duration holdDur, WidthIn 0.01, WidthOut 0.06, ZOffset 0.3 |
| HoldCore (879-884) | beam -L..+L | stripHot Stretch, Width 0.2k, Color along the length violet / hot (0.25) / **lilac** (0.5) / hot / violet, LE 1, Br 6, lineFade, Delay 0.03, Duration holdDur, In 0.01, Out 0.05, ZOffset 0.45 |
| HoldGlints (889-893) | `HoldCarrier` box L*1.7 x 0.1 x 0.1 | star4, Count 2 / 3, Delay 0.04, Life 0.18-0.3, Size twinkle {0,0} {0.12,0.85k} {0.28,0.2k} {0.45,0.7k} {0.62,0.15k} {0.8,0.55k} {1,0}, Rotation 0-90, RotSpeed +-120, white (0) lilac (0.5) violet (1), LE 1, Br 8, ZOffset 1.2 |
| HoldRag (897-901) | band, len 0.95L | stripRag Wrap TexLen 8 TexSpeed 6, Width 1.2k, violet, LE -0.5, Br 4, Alpha 0.2, Delay 0.05, Duration 0.2k, In 0.03, Out 0.14, ZOffset 0.25 |
| HoldStreak (902-906) | band, len L | stripStreak Wrap TexLen 6 TexSpeed 9, Width 0.95k, violet, LE -0.5, Br 5, Alpha 0.1, Delay 0.05, Duration 0.22k, In 0.03, Out 0.16, ZOffset 0.35 |
| WaveF (922-924) | `WaveCarrier` x=-0.4L, box 0.7L x 0.4 x 1.6 | streakThin VelocityParallel, **Rate 100 / 120**, Delay 0.07, Duration 0.15, Right, Speed {0.4 vWave, vWave}, Spread 6, Drag 5, Life 0.1-0.2, Size {0,1.9k,0.9k} {1,1.2k,0.5k}, Squash {0,-0.8} {1,-1.6}, Transparency {0,0} {0.7,0} {1,1}, hot (0) violet (0.3,1), LE -0.5, Br 6, ZOffset 0.6 |
| WaveB (925-927, Tier 2) | `WaveBackCarrier` x=+0.4L | as WaveF, Rate 60, Left, Speed {0.35, 0.85} x vWave |
| HoldDashF (934-936) | WaveCarrier | impactStreak 4x4 VelocityParallel Rotation 90, **ink**, LE 0, Br 1, Rate 45 / 55, Delay 0.04, Duration 0.17, Right, Speed {0.4 vDash, vDash}, Spread 7, Drag 5, Life 0.12-0.22, Size {0,1.0k,0.3} {1,1.6k,0.5}, Squash {0,1.2} {1,2.2}, Transparency {0,0} {0.6,0} {1,1}, ZOffset 0.75 |
| HoldDashB (937-939, Tier 2) | WaveBackCarrier | as HoldDashF, Rate 25, Left, Speed {0.35, 0.85} x vDash |
| WaveLines (944-950) | `LinesMid` at the contact | speedline 4x4 VelocityParallel Rotation 90, Count 5 / 6, Delay 0.08, Right, Speed 2-8, Spread 9, Life 0.14-0.2, Size {0,0.42L,0.05L} {1,0.34L,0.04L}, Squash {0,0.475} {1,1.0}, Transparency {0,0} {0.65,0} {1,1}, hot -> violet, LE -0.5, Br 6, ZOffset 0.8 |
| LineSparks (952-957) | `ResidueCarrier` box 1.1L x 0.3 x 0.3 | spec, Count 12 / 16, Delay 0.06, Life 0.3lifeK-0.55lifeK (lifeK 0.8 / 1), Speed 8-28, Spread 180, Drag 4, Accel (0,-20,0), Size blinking {0,0} {0.1,0.5k,0.15} {0.3,0.15} {0.5,0.42k,0.1} {0.7,0.1} {0.85,0.3k} {1,0}, white / lilac (0.3) / violet, LE 0.5, Br 15, ZOffset 1 |
| LineFlecks (958-964, Tier 2) | ResidueCarrier | flecks 4x4 Random, Count 6 / 8, Delay 0.08, Life 0.3-0.5 x lifeK, Speed 8-20, Spread 180, Drag 3, Accel (0,-26,0), Size {0,0.65k,0.2} {0.7,0.45k,0.15} {1,0}, Rotation 0-360, RotSpeed +-250, lilac / hot (0.25) / violet, LE 0.5, Br 6, ZOffset 0.9 |

Derived reach speeds: `vWave = vReach(1.02L, 2.8k*1.8, 5, 0.2)` = 49.9 / 76.5 studs/s; `vDash = vReach(1.02L,
(1.6k+0.5)*3.2, 5, 0.22)` = 35.9 / 60.7 studs/s (lines 911-912).

**The Rend (this effect's own motif; 1015-1052).** `riftLen` 10 / 13, `riftW` 1.8 / 2.4, opens at `riftOpen` 0.12 /
0.14 s, lasts `riftDur` 0.2 / 0.22 s.
- RiftDark: band, half-length riftLen/2, stripSoft Stretch, Width riftW, Tip 0.05, ink, LE 0, Br 1, Alpha 0 (fully
  dark), Delay riftOpen, Duration riftDur, In 0.07, Out 0.04, ZOffset 0.5.
- RiftLipUp / RiftLipDown: beams from -riftLen/2 to +riftLen/2, attachment X axes pointing +Y / -Y so `Curve0 = bowK`,
  `Curve1 = -bowK` bow them apart (`bowK = (riftW*0.5 + 0.1) / 0.75`: a cubic with both handles h bows 0.75h; line
  1024), stripHot Stretch, Width 0.26k, Segments 16, Color violet / hot (0.3) / lilac (0.5) / hot / violet, Transparency
  {0,1} {0.15,0.1} {0.5,0} {0.85,0.1} {1,1}, LE 1, Br 6, Delay riftOpen + 0.015, Duration riftDur - 0.015, In 0.05,
  Out 0.03, ZOffset 0.7.
- SnapPop (the close): streakThin at `Mid`, Count 1, Delay snap - 0.02 (= 0.30 / 0.34 s), Life 0.07, Right, Speed 1,
  VelocityParallel, Squash -1.6 (a needle along the line), Size `seqPop(riftLen*0.3, 0.3)` = {0,0} {0.3, 3 / 3.9} {1,0},
  lilac -> violet, LE 1, Br 6, ZOffset 1.4.
- SnapSparks: flecks 4x4 Random on `RiftCarrier` (riftLen*0.8 x 0.2 x 0.2), Delay snap - 0.02, Count 8 / 10, Life
  0.2-0.32 / 0.25-0.45, Speed 8-22, Spread 180, Drag 3, Accel (0,-18,0), Size {0,0.6k,0.2} {0.7,0.4k,0.15} {1,0},
  Rotation 0-360, RotSpeed +-300, lilac / hot / violet, LE 0.5, Br 6, ZOffset 0.9.

### 2.5 Residue (follow-through, 0.1 to ~0.9 s after the cue)

In the Hold (`resLife` = 0.72 / 1, line 972):

| Layer | Values |
|---|---|
| Scar (973-977) | band, len 0.85L, scarSmoke Wrap TexLen 7 TexSpeed 0.8 (slow drift), Width 0.9k, Tip 0.3, ink, LE 0, Br 1, Alpha 0.3, Delay 0.16, Duration 0.45 resLife, WidthIn 0.08, **WidthOut 0.3 resLife** (narrows shut slowly), ZOffset 0.1 |
| ScarLit (978-982) | band, len 0.8L, scarSmoke Wrap TexLen 5 TexSpeed 1.4, Width 1.7k, Tip 0.3, violet, LE -0.5, Br 5, Alpha 0.15, Delay 0.16, Duration 0.5 resLife, In 0.06, Out 0.34 resLife, ZOffset 0.2 |
| Curls (983-989) | ResidueCarrier, curl 4x4, Rate 80 / 100, Delay 0.12, Duration 0.18, Life 0.4-0.7 x resLife, Speed 1.5-6, Spread 180, Drag 2, Accel (0,+4,0) (rises), Size {0,2.0k,0.5} {1,3.4k,0.8}, Rotation +-40, RotSpeed +-50, Transparency {0,1} {0.12,0} {0.6,0.2} {1,1}, hot / violet (0.3) / violet, LE 0, Br 3, ZOffset 0.5 |
| Shards (990-999) | ResidueCarrier, shard 4x4, Count 9 / 12, Delay 0.1, Life 0.4-0.7 x resLife, Speed 4-13, Spread 180, Drag 1.5, Accel (0,-30,0) (falls), Size {0,1.6k,0.5} {1,1.2k,0.3}, Rotation 0-360, RotSpeed +-320, Transparency {0,0} {0.75,0} {1,1}, hot / violet (0.4) / violet, LE 0, Br 3, ZOffset 0.9 |
| ShardsDark (1000-1002, Tier 2) | as Shards, Count 3 / 4, ink, LE 0, Br 1, ZOffset 0.95 |
| Embers (1003-1010) | ResidueCarrier, spec, Count 9 / 12, Delay 0.12, Life 0.5-0.9 x resLife, Speed 1-6, Spread 180, Drag 1, Accel (0,+5,0), blinking size (peaks 0.5k / 0.42k / 0.3k), hot / violet, **LE 0.3, Br 3** (rev 10: added matter adds no white) |

In the Contact, on `Up` (attachment whose +Y is world up at the contact, lines 1221-1223):

| Layer | Values |
|---|---|
| Flecks (Tier 2; 1224-1230) | flecks 4x4 Random, Count 6 / 8, Top, Speed 12-30, Spread 65, Drag 2.5, Accel (0,-30,0), Life 0.35-0.65 x lifeK, Size {0,0.75k,0.25} {0.8,0.5k,0.2} {1,0}, RotSpeed +-200, lilac / hot / violet, LE 0.5, Br 6, ZOffset 0.8 |
| ScarCurls (1233-1239) | curl 4x4, Count 5 / 7, Delay 0.08, Top, Speed 3-10, Spread 70, Drag 2.5, Accel (0,+4,0), Life 0.45-0.75 x lifeK, Size {0,2.2k,0.5} {1,4.0k,0.8}, Transparency {0,1} {0.12,0} {0.6,0.2} {1,1}, hot / violet, LE 0, Br 3, ZOffset 0.6 |
| Wisps (Tier 2; 1240-1246) | wisp 4x4, Count 4, Delay 0.05, Top, Speed 2-6, Spread 80, Drag 3, Accel (0,+2,0), Life 0.4-0.7 x lifeK, Size {0,2k,0.4} {1,4.2k,0.8}, Transparency {0,1} {0.15,0.3} {1,1}, hot -> violet, LE 0, Br 1.6, ZOffset 0.2 |
| Twinkles (Tier 2; 1247-1254) | star4, Count 2 / 3, Top, Spread 85, Speed 16-38, Drag 3, Accel (0,-6,0), Life 0.4-0.75 x lifeK, Size with four blinks to 0.7k, RotSpeed +-200, white / lilac (0.4) / violet, LE 1, Br 10, ZOffset 0.9 |

**StepDust** (the only non-catalogue layers, own library; lines 1271-1282), spawned at the front foot at 0.355 and
1.03 s: Puff = `A.T.toon_smoke_4x4`, Count 5, Life 0.35-0.6, Size 0.6 -> 1.8, Transparency 0.25 -> 1, Speed 3-7,
Spread 80 x 20, Drag 4, Accel +1, **LE 0, LI 1** (lit by the scene), `#b0aaa0`; Grit (Tier 2) = `A.T.dust_specks`,
Count 5, Speed 6-12, Accel -14, LI 1, `#8a8478`.

### 2.6 Cost (record 14.4)

Particles at quality 1 / 2 / 3: Cut1Contact 31 / 58 / 79, Cut2Contact 39 / 71 / 99; a finisher that hits one target
(swing + hold + contact) 98 / 186 / 263; a miss (swing only, rev 5 table) 12 / 24 / 33. Lights 0. About twice
CHARA's 77 per hit at quality 3: quality 2 is the level to compare. Swing: 7 emitters + 13 beams; Hold: 14 beams
(counted from the builders: HoldGlow, HoldCore, and two each for HoldRag, HoldStreak, Scar, ScarLit, RiftDark, lips).
Stress (record 14.4): 20 hits every 0.25 s, leaked 0, avg frame 4.26 ms vs 4.25 baseline uncapped.

---------------------------------------------------------------------------------------------------------------------

## 3. Timing and motion curves

### 3.1 Body clip (hand keyed; `CASTER_POSES` lines 280-345, `CASTER_FEET` 348-360, length 2.45 s)

| t (s) | Pose | Ease into it |
|---|---|---|
| 0.00 | ready, side-on, blade forward at chest | Sine InOut |
| 0.07 | small dip (settle down before the wind-up) | Quad Out |
| 0.19 | **Glint1** (marker) | |
| 0.29 | cut 1 anticipation: coil right, weight back, blade behind the right shoulder | **Quad In** (accelerates into the coil) |
| 0.355 | Step1 (front foot lands; dust) | foot smoothstep, arc 0.45 |
| 0.383 | **Hit1** = fastest tip frame in window 0.30-0.47 (measured) | |
| 0.395 | cut 1 contact pose: arm and blade in one line | **Quad Out** (fast out of the cut) |
| 0.48 | follow-through: overshoot to the left | Sine InOut |
| 0.59 / 0.67 | settle and hold (residue reads against a stopped pose) | Sine / Quad InOut |
| 0.84 | **Glint2** | |
| 0.95 | cut 2 anticipation: drop low, coil left, blade low behind the left hip | Quad In |
| 1.03 | Step2 | |
| 1.045 / 1.050 | cut 2 contact pose / **Hit2** (measured cue) | Quad Out |
| 1.14 | follow-through: blade up over the right shoulder | Sine InOut |
| 1.26 -> 1.70 | finisher pose **held** 0.44 s | Sine InOut, then **Back In** into the flick |
| 1.84 | chiburi: blade flicked down-right | Quad Out |
| 2.02 -> 2.40 | three steps back to the ready stance | Sine InOut |

Legs: two-bone IK every 1/60 s from foot keys (smoothstep, `arc * sin(pi u)` lift; lines 167-226) so planted feet
never slide. Head aims 85 % at the target's chest on every pose (lines 521-525). Target flinch clips (lines 366-401):
hit 1 = 0.75 s lean away; hit 2 = 1.25 s, thrown back, one stagger step.

### 3.2 Effect cue table (relative to each cut's cue; real time at speed 1)

| t after cue | Swing | Hold (hit only) | Contact (hit only) |
|---|---|---|---|
| 0 | line bands open (WidthIn 0.015-0.02 s); arc beams open (0.012-0.015 s) | | Flash (0.07 s), Glow, Radial, Jag, fan, speed lines, sparks, splatter, Flecks, Twinkles |
| 1/120 | crescents emitted (aimed the frame before) | | |
| 1/60 | streaks / dashes in flight | | FlashStar (0.06 s), Ring (cut 2, 0.14 s) |
| 0.03 | | HoldGlow, HoldCore on (0.30 / 0.34 s) | |
| 0.04 | | HoldGlints, HoldDash stream (0.17 s) | |
| 0.05 | | HoldRag, HoldStreak | Wisps (Tier 2) |
| 0.06 | | LineSparks | |
| 0.07 | | WaveF/B stream (0.15 s) | Flash gone |
| 0.08 | | WaveLines, LineFlecks | ScarCurls |
| 0.10 | arc beams closing (0.1k-0.13k) | Shards | |
| 0.12 / 0.14 | crescents gone (0.12-0.2 s lives) | Rift opens (dark sliver + bowing lips), Curls stream, Embers | |
| 0.14k-0.17k | line bands closed (miss: empty by ~+0.25 s observed) | | |
| 0.16 | | Scar + ScarLit seam (to ~0.5 / 0.66) | |
| 0.30 / 0.34 | | SnapPop + SnapSparks (the rift snaps shut) | |
| 0.415 / 0.52 | | | fan's longest life ends |
| ~0.44 (cut 1) | everything of cut 1 except a few flecks gone; cut 2 cue is 0.667 s after cue 1 | | |
| 0.7-0.9 | | embers / curls / shards finish | curls / twinkles finish |

Measured (record section 4): first visible within one slow cell (0.008 s) of the cue; flash white for two slow cells;
target readable again by cue + 0.06 s; cast cleared at 1.92 s.

### 3.3 Hit-stop, shake, FOV (spawnCut, lines 1636-1657)

- Hit-stop on the caster's body clip only: `Anim.hitStop(body, 0.05)` on cut 1, **0.09** on cut 2 (line 1651); the
  body runs at 3 % speed during the hold (VFXAnim default `slow` 0.03). Effects are in world space and keep playing:
  the burst blooms while the body freezes. Markers ride the body clock, so cut 2 arrives later by the hold length.
- **One camera event per cast**, finisher hit only, caster's client only (`feel`, line 1616; 1653-1656):
  `Kit.shake(0.3, 0.3, 20)` = 0.3 studs, 0.3 s, 20 Hz noise, amplitude decaying as `(1 - t)^2` (VFXKit 1530-1562);
  `Kit.fovPunch(-5, 0.03, 0.28)` = FOV -5 degrees in 0.03 s, back over 0.28 s (both tweens Quad Out, VFXKit 1570-1593). Round 4 shook on both hits: removed as too heavy for a 6 s
  ability (record 0.3 #6). No `Kit.flash`, no colour inversion, no camera move to the keys.
- A miss: no hit-stop, no shake, no flinch.

### 3.4 Motion curves inside the effect

- Crescents: linear RotSpeed sweep (ArcRate), size grows 0.86 -> 1 (at 0.3) -> 1.08: they expand outward while they
  sweep. (Round 4's mesh used SpinEase outCubic; the particle version is linear and approved.)
- Beams: width opens in 0.01-0.02 s (a snap), closes over 0.05-0.1 s; scrolling textures (TextureSpeed 5-9) keep the
  line alive while it stands ("STILL" flag fixed by doubling scroll speed, rev 6).
- Thrown pieces: always Drag (3-8) so they shoot then decelerate; sparks and shards with gravity (-14 to -30); curls,
  wisps and embers with a small upward accel (+2 to +5).
- Blink curves (size going to near 0 and back 2-4 times in one life) for every spark, glint and ember.

---------------------------------------------------------------------------------------------------------------------

## 4. Colour script

Value ladder, darkest to brightest: **ink `#0a0314` -> deep `#3c1280` -> violet `#7d2eff` -> hot `#a877ff` -> lilac
`#d6bcff` -> white** (+ magenta `#ff9df0` only on the wind-up glint).

| Role | Colours | How it is lit |
|---|---|---|
| Highlights (thin cores) | lilac peak, hot either side; white only as the first key of sparks / glints / twinkles | LE 1 (additive), Br 5-8; LineHot / HoldCore / lips are 0.2-0.26k wide |
| Mid (bodies) | hot -> violet (fans, streaks, crescent body, bands) | **LE -0.5 to -1.75**, Br 4-6: saturated tint x high Brightness, core clips light, hue stays in the falloff |
| Glow (ground) | violet, deep at the tail | LE 1, Br 1, high transparency (0.6-0.86) |
| Shadow (partners) | ink | LE 0, Br 1, opaque-ish (alpha 0-0.3) |

Per phase:
- Anticipation: magenta lens glint + lilac star on the tip (the only magenta).
- Swing: crescent body hot -> violet -> deep over its life, ink partner just inside it, lilac-to-violet edge (rev 6
  took it off white), lilac hot core on the line over a violet glow and an ink edge.
- Peak: lilac needle flash (one 0.07 s needle, Br 6), violet star / radial / jag at negative LE, hot-to-violet fan with
  ink needles in front; white only at the start of sparks.
- Release: lilac-centred held line, violet scrolling bands, ink dashes flying among violet streaks, the ink rift
  between lilac lips.
- Residue: violet lit smoke + ink smoke seam, hot-to-violet curls, violet and ink shards, hot embers at Br 3.

What keeps it from flat or washed out (measured):
- White-hot share (all channels > 0.9) is the alarm: the approved build has 0.1-0.3 % on the place floor (CHARA
  0.0 %). Rev 3 / v1 had 7.5-9.4 % (a white-out) until bodies went to negative LE (record 6, revision 1).
- Darker pixels 43 % vs lighter 37 % at 30 studs (rev 6): the effect darkens as much as it brightens. Rev 5 was
  15 % / 47 % and read as a "soft magenta mass".
- Net gain about 0 (rev 6: -0.1; rev 5: +5.3 = brightened the whole scene).
- No PointLight: on a light floor it bleached a round patch (rev 6 -> 9).
- Every colour sequence moves down the ladder over life (hot -> violet, lilac -> violet): pieces cool as they die.
- On the light backdrop the ink partners carry the edge (record 0.4); on the dark one the violet does.

---------------------------------------------------------------------------------------------------------------------

## 5. Scale and context rules

### 5.1 What drives size here
Two measured numbers and one design number: `R` (tip circle radius, clamped 3.5-8, line 577), the plane tilt, and
`L` (reach). Crescent and arc sizes scale with R; every line, band, carrier and thrown speed scales with L (or
`vK = L/12`, `vReach`); `k` = 1.25 makes the finisher heavier (widths, sizes, counts +15-25 %, lives longer). So the
same builders make a 12-stud and a 17-stud cleave without new numbers.

### 5.2 Close vs far (evidence)
- Close 18: crescent, fan needles, ink dashes and the rift are all readable; the flair overshoots the frame for 0.1 s
  (approved).
- Player 30 (the real camera, behind the caster): reads as one bright diagonal line with a fan at the target. Cut 1
  is the weakest cell (32-38 % of the box wide vs CHARA-SLASH1 48-52 %). The rend reads only as a small second pop,
  not as a tear (known gap).
- Enemy 40, front: line and direction read; the flash is small.
- Side 40 (edge-on to the cut plane): "a narrow upright spray", the weakest view. Mitigations in the build:
  camera-facing arc beams; the finisher's swing group turned 40 degrees about the cut line toward the close and
  player views (`tilt`, line 686). A shell mesh (`crescent_shell`) was proposed and never tried.
- 60 studs, three casters at quality 2: three separate violet slashes, white only in the 3-frame flashes, no pile.

### 5.3 Making it 5x or 20x bigger (a cinematic version)

> **Unmeasured.** The demo was never filmed at 5x or 20x. These rules come from the module's structure and the kit's
> measured tables; treat them as a starting point and check every one on film at the real size.
What the module and kit give you (VFXKit `Kit.rescale`, lines 690-724): Size, Speed, Acceleration, beam widths /
CurveSize / TextureLength and attachment positions all x k; ZOffset only with `{ zoffset = true }` (do pass it, or
the layer order breaks at size). Carriers' box sizes are not rescaled (move / resize them yourself). Rules this demo
implies (not filmed at 5x or 20x; treat as the starting point and verify on film):
- Rebuild from the parameters rather than rescaling the result: set `L`, R and k and let `vReach` recompute every
  speed so tips still end at the reach. A rescaled template keeps the reach honest only if speeds, sizes and carrier
  offsets are all multiplied by the same k (travel and half-length are both linear in k).
- Brightness per sprite area (VFXKit line 213-215, `references/particle-systems.md`): additive sprites about Br 15 up
  to Size 6, 10 at 6-12, 5 at 12-25, 3 above. The crescents (Size 7-9) are already at 3.5-6. At 5x (Size 35-45)
  additive layers drop toward Br 3 and the negative-LE bodies keep their tint-times-brightness recipe; check white-hot
  share, not your eye.
- Counts: the look is "needles you can count". Keep the fan's count density per stud of line roughly, not the absolute
  count: 5x length with the same 18 needles becomes sparse; 5x with 5x needles becomes a mass. Raise counts and keep
  each needle thin (Size up, Squash kept so the length / width ratio is the same).
- Lifetimes: real time stays the gameplay rhythm. For a cinematic beat, `Kit.retime(root, k)` lengthens lives, delays,
  windows and beam fades together (VFXKit 663-688) and keeps the population constant. Keep the snap in: WidthIn 0.01-
  0.02 s openings and the 0.07 s flash should stay short even when the rest is retimed.
- Small-scale layer stays small: sparks / flecks / glints at 0.4-0.85 studs read as sparkle at 18-30 studs; at 5x do
  not scale them 5x (they become blobs). Add more of them and widen their spread instead.

### 5.4 Quality 1 / 2 / 3
`Kit.tierScale = { 0.45, 0.7, 1 }` on counts and rates; Tier-2 layers skip at quality 1:
- Swing: CresThin, LineRag, Dashes.
- Hold: WaveB, HoldDashB, LineFlecks, ShardsDark.
- Contact: FanDarkB, SpeedLinesB, Flecks, Wisps, Twinkles, Ring.
- StepDust: Grit.
Kept at quality 1 (the read): crescent body + edge + ink partner, arc beams, the five-band line minus Rag, the hot
held line, the rift, the fan + forward ink copies, the speed lines, sparks, splatter, the seam, curls, shards, embers.
Lite contact (second and later targets on one cut): about half the pieces, no Glow / Radial / Jag / Ring / dark speed
lines, every piece inside 0.55L (fixes "two full contacts 7 studs apart added up to a white-pink patch").

### 5.5 Context switches
- Hit vs miss per cut (`hits`); contacts per target (`Demo.contact(i, cutCF, worldPos, o, nth)`); `feel = false` for
  other players' casts; several casters run independently (state per caster).
- Clear time < time to next action: cut 1 must be gone before cue 2 (0.667 s): its contact lives x 0.75, residue x 0.72.

---------------------------------------------------------------------------------------------------------------------

## 6. Revision history distilled

| Step | Change | Problem it fixed | Lesson |
|---|---|---|---|
| Rounds 1-2 (68 -> 81) | Arm poses solved from directions; cut frame on the tip circle; camera-facing arc beams; negative Squash on VelocityParallel streaks; crescent start angle so the arc passes through the target | VFX not on the blade's path; edge-on cut vanished | Derive placement from the measured body, and always give a flat shape a camera-facing twin. |
| Round 3 (87) | Own torn textures (star, spikes, ink band); star 21 -> 14 studs, Squash -0.45; ink band at 20-50 % transparency WAS a pale blue-grey strip | Star filled the frame; a translucent ink layer read as fog | A semi-transparent dark layer over a bright sky turns grey: dark partners must be near opaque and thin. |
| Round 4 (91 / 90, later **void**) | Mesh crescent with SurfaceAppearance, own textures, spray of static streaks, shock ring | Score given on sheets of the effect alone, with **sideways strip textures** (Beam / Trail draw image X across the width) | Strips on Beams / Trails must flow along image Y; never score without the reference beside you. |
| Round 4 read by the lead | "black jagged cut-outs with a violet outline, darker than the sky": an object, not light | the whole look | Melee energy is light. Ink is a partner, never the body. |
| Rev 5 v1 | Whole VFX rebuilt on catalogue textures of the reference place; three templates per cut; crescents as flat particles | Look | Use the place's textures and the reference's particle numbers as the material. |
| v1 -> v2 | `aimCrescents`: Rotation / RotSpeed set per spawn from the world frame | Crescents lay 90 degrees off the blade arc | VelocityPerpendicular particles take their in-plane rotation from the WORLD (image X = world Y x velocity), not the attachment. Measure, then compute per spawn. |
| v2 -> v3 | Flash / bursts smaller and shorter; the 0.15-0.30 s window got its own Hold group | White-out +0.06 to +0.12 s; "the cut is one thin line" after the flash | Stacked additive bursts = a white blob that hides both bodies; fill the release window with its own layers. |
| v3 -> v4 (revision 1) | **Every body layer to negative LightEmission** with a saturated tint and Br 4-7; only thin cores additive | White-hot 7.5-9.4 % -> 0.6-2.3 % | The single biggest quality step: tint x brightness at negative LE gives a white-cored, saturated body without washing out. |
| v4 -> v5 | Ring 2R -> 0.9R and 0.14 s; flecks / twinkles smaller, fewer | "a 19-stud hoop round the caster"; white pieces "read as stickers" | Accents must be smaller than the primary and short. |
| v5 -> final (revision 3) | Streak carriers behind the contact, speeds x L/12; Flash 0.07 -> 0.05 s | Streaks 5-8 studs past the reach markers; first hit frame covered the target | Film a marker pass at the gameplay reach. |
| Phase A lead review | 64 provisional | Still "a magenta mass with a white middle" vs CHARA's countable needles; floor tinted | |
| **Rev 6** | Flash = thin needle; fan thinner (1.5-2.6k) and more (18 / 10), Squash 1.3 -> 2.4; ink fan copies in front (6 + 3); ink speed-line copies; sparks Br 20 -> 14; crescent edge off white (LE 0.6, Br 3.5); dark partner 0.98 of body; held line thinner, lilac centre; hold scroll 2x; wave rate up; ink hold dashes; light range / peak cut | Pair metrics: darker 15 % vs 52 %, contrast 1.99 vs 3.33, STILL flag, gain +5.3 | **Approved by the client: "whats wrong with the slash? i think it looks great".** Needles + ink copies + movement on the held line. |
| Rev 7 / 8 (withdrawn) | Redesign toward "no white": ink-outlined crescent, dark core, negative LE fan; then brighter cores | Flags OBJECT NOT LIGHT, DIM, NO SPARKLE; changed the approved character | Chasing a metric (0 % white) by darkening kills the energy. Do not redesign an approved look. |
| Rev 9 | Rev 6 + reach budget (`vReach`) + no PointLight + follow-through (Scar, ScarLit, Curls, Shards, Embers, ScarCurls, Wisps) | Lines 2-3 reaches past the hit area; "empty half second" after the hit; bleached floor | Every effect needs a residue phase with its own material; no lights on hits. |
| Rev 10 | Embers / shards to hot tint, Br 3, LE 0-0.3 | Added residue raised white-hot 0.2 -> 0.6 % | Residue is matter, not light: it adds no white. |
| Rev 11 / 12 | More speed lines over wider spread; Squash ends at 1.0 with larger Size | Reach fix collapsed the sheaf to one thin line | Honest length costs mass; win it back with count and thickness. |
| Lead correction | Two kinds of lines: range tellers vs hit-confirm flair | Rev 12 lost rev 6's hit moment | Only lines that also show on a miss must end at the reach. |
| **Rev 13** | Flair of the full contact back at rev 6 values (20 emitters) | Rev 12 "the short picture" at +0.06-0.14 s | **Approved: "rev 13 looks great".** Big hit, honest range, filled aftermath. |

Failed attempts worth remembering: round 4's own-texture mesh crescent (scored 90, void, looked like ink cut-outs);
rev 7 / 8 "no white" redesign (DIM, NO SPARKLE); round-3 translucent ink band (pale fog strip); round-4 shock ring
(never read as a shape); the round-5 PointLight (floor patch); rev 12 flair cut to the reach (lost the hit).

---------------------------------------------------------------------------------------------------------------------

## 7. Anti-patterns seen in this demo's history, and the fix

| Looked like | Cause | Fix used |
|---|---|---|
| "PNG" / sticker: black jagged cut-outs with an outline, darker than the sky | Opaque coloured textures at LE 0 as the main body | Light bodies at negative LE + high Brightness; ink only as a thin partner |
| White blob hiding both bodies for 3 frames | Flash 1.5R at Br 20 + starburst Br 10 + radial + jag stacked, additive | Flash as a thin needle (Br 6, 0.07 s), star / radial at negative LE and Br 4-4.5, sizes cut |
| Soft magenta mass with a solid white disc | Broad fan sprites, round flare, big additive glow | Thin needles (Size 1.5-2.6k, Squash 1.3 -> 2.4), more of them, ink copies in front; Glow 3-6k at transparency 0.78+ |
| Washed-out / bleached floor | PointLight under the hit; large additive glow | No light; glow faint |
| STILL (beam just standing) | Held line as a static thick beam | Thin core + two scrolling bands (TextureSpeed 6 / 9) + a stream of streaks and ink dashes along it |
| Empty after 0.3 s | Nothing designed for the follow-through | Seam (lit + ink smoke strip narrowing shut), curls up, shards down, embers drifting |
| Lines past the hit area | Travel counted but not the sprite's own half-length | `vReach`: far tip = birth + travel + Size x (1 + abs(Squash)) |
| One-line sheaf (too uniform) | Honest lengths with Spread 6 | More lines, Spread 11, thicker |
| A hoop round the caster | Ring 2R for 0.18 s | 0.9R, 0.14 s, Tier 2, finisher only |
| Crescent at 90 degrees to the blade | Rotation baked into the template | Aim per spawn from the world frame |
| Sideways streaks on beams / trails | X-flowing strip on a Beam / Trail | Y-flowing strips (catalogue Beam strips, `_v` twins) |
| Pale grey strip | Ink band at 20-50 % transparency | Dark partners near opaque (alpha 0-0.3) and thinner than the light |
| White sickle on a miss / light backdrop | Crescent edge white at LE 1 Br 8 | Edge lilac -> violet at LE 0.6, Br 3.5 |
| Too heavy for a 6 s ability | Hit-stop + shake on both hits, also on misses | Hit-stop only on hits (0.05 / 0.09), one shake + FOV punch per cast on the finisher |
| Hit = miss | One template with the contact inside | Swing / Hold / Contact templates |
| White-pink patch with two targets | Two full contacts close together | Lite contact for the 2nd+ target |
| Cut 1 running into cut 2 | Follow-through 0.6-1.05 s | Cut 1 lives x 0.72-0.75 |
| Rend reads as "a second small flash" at 30 | Tear too small, round white pop | Tear 1.6x wider, fully dark, lilac lips, needle snap (still a known gap) |

---------------------------------------------------------------------------------------------------------------------

## 8. Reusable recipe (Luau skeleton)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

Uses the kit exactly as the module does (`Kit.root`, `Kit.attachment`, `Kit.carrier`, `Kit.emitter`, `Kit.beam`,
`Kit.spawn`). Frame convention: origin = contact, +X = cut direction, +Y = cut-plane normal, -Z = outward. It rebuilds
the core look (crescent pair, line, needle fan, held core, seam); copy the rest from the tables above.

```lua
local Kit = require(game.ReplicatedStorage.VFXSkill.VFXKit)

-- [LOOK] value ladder: keep the five-step ladder; re-hue all five together for a new element
local C = { ink = "#0a0314", deep = "#3c1280", violet = "#7d2eff", hot = "#a877ff", lilac = "#d6bcff", white = "#ffffff" }
local T = { cresBrush = 16445026823, cresSoft = 12104767407, stripHot = 1849531275, stripSoft = 16892512753,
	stripStreak = 6091474388, impactStreak = 13997926164, scarSmoke = 6045867277, spec = 10747986900 }

-- [LOOK] reach budget: the speed at which the farthest tip ends `room` studs out (drag d, life t, half-length h)
local function vReach(room, half, drag, life)
	local travel = math.max(0.5, room - half)
	if drag <= 0 then return travel / life end
	return travel * drag * math.log(2) / (1 - 2 ^ (-drag * life))
end

local function lineBeam(c, name, p0, p1, s)
	s.Name, s.FaceCamera = name, true
	return Kit.beam(c, Kit.attachment(c, name .. "A", CFrame.new(p0)), Kit.attachment(c, name .. "B", CFrame.new(p1)), s)
end
-- two beams widest at the contact, tapering to Width*Tip at +-len (DemoSlash band(), lines 700-715)
local function band(c, name, len, s)
	local tip, al = s.Tip or 0.1, s.Alpha or 0
	local fade = { { 0, 1 }, { 0.12, al + (1 - al) * 0.4 }, { 0.3, al }, { 1, al } }
	local q = table.clone(s); q.Tip, q.Alpha, q.Width = nil, nil, nil
	q.Width0, q.Width1, q.Transparency = s.Width * tip, s.Width, fade
	lineBeam(c, name .. "B", Vector3.new(-len, 0, 0), Vector3.zero, q)
	local f = table.clone(q); f.Width0, f.Width1 = s.Width, s.Width * tip
	local rev = {}; for i = #fade, 1, -1 do table.insert(rev, { 1 - fade[i][1], fade[i][2] }) end
	f.Transparency = rev
	lineBeam(c, name .. "F", Vector3.zero, Vector3.new(len, 0, 0), f)
end

-- R = blade tip radius (measure it from your clip), L = gameplay reach each side, k = weight (1 normal, 1.25 finisher)
local function buildCut(name, R, L, k)
	local root = Kit.root(name)
	local c = root.PrimaryPart
	-- SWING ------------------------------------------------------------------------------------------
	local pivot = Kit.attachment(c, "Pivot", CFrame.new(0, 0, R))          -- swing centre
	local heroR = R * 1.18                                                -- [SAFE 1.1-1.45] arc radius / tip radius
	local function cres(nm, tex, rFrac, s)                                -- rFrac: MEASURE per texture
		local size = heroR * (s.K or 1) / rFrac
		s.Name, s.Texture, s.K = nm, tex, nil
		s.Count, s.Speed, s.Direction, s.Orientation, s.Delay = 1, 0.01, "Top", "VelocityPerpendicular", 1 / 120
		s.Size = { { 0, size * 0.86 }, { 0.3, size }, { 1, size * 1.08 } }
		return Kit.emitter(pivot, s)   -- then set Rotation / RotSpeed per spawn from the world frame (aimCrescents)
	end
	cres("CresDark", T.cresSoft, 0.96, { K = 0.98, Life = 0.17, Transparency = { { 0, 0.15 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = C.ink, LE = 0, Brightness = 1, ZOffset = -0.6 })                        -- [LOOK] ink partner behind
	cres("CresBody", T.cresBrush, 0.91, { Life = 0.17, Transparency = { { 0, 0.15 }, { 0.12, 0 }, { 0.5, 0.1 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.35, C.violet }, { 1, C.deep } }, LE = -1, Brightness = 5, ZOffset = 0.2 }) -- [LOOK] LE -1 x Br 5
	band(c, "LineDark", L, { Texture = T.stripSoft, TextureMode = "Stretch", Width = 1.3 * k, Segments = 2, Color = C.ink,
		LE = 0, Brightness = 1, Alpha = 0.2, Duration = 0.14 * k, WidthIn = 0.02, WidthOut = 0.08, ZOffset = -0.4 })
	band(c, "LineStreak", L, { Texture = T.stripStreak, TextureMode = "Wrap", TextureLength = 7, TextureSpeed = 7,
		Width = 1.5 * k, Segments = 2, Color = C.violet, LE = -0.5, Brightness = 4, Alpha = 0.1,
		Duration = 0.15 * k, WidthIn = 0.02, WidthOut = 0.1, ZOffset = 0.2 })
	band(c, "LineHot", L, { Texture = T.stripHot, TextureMode = "Stretch", Width = 0.22 * k, Tip = 0.15, Segments = 2,
		Color = C.lilac, LE = 1, Brightness = 6, Alpha = 0, Duration = 0.17 * k, WidthIn = 0.015, WidthOut = 0.1, ZOffset = 0.5 })
	-- CONTACT (hit only; a separate template in the real module) ------------------------------------------
	local hitA = Kit.attachment(c, "Hit", CFrame.identity)
	local vK = L / 12
	local fan = { Texture = T.impactStreak, Flipbook = "4x4", Orientation = "VelocityParallel", Rotation = 90, -- [LOOK]
		Drag = 6, Spread = { 26, 26 }, Life = { 0.18, 0.52 }, Size = { { 0, 1.5 * k, 0.5 }, { 1, 2.6 * k, 0.8 } },
		Squash = { { 0, 1.3 }, { 1, 2.4 } },                                   -- [LOOK] needle shape
		Transparency = { { 0, 0 }, { 0.6, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.2, C.violet }, { 1, C.violet } },
		LE = -1.75, Brightness = 5, ZOffset = 1.5 }
	local f1 = table.clone(fan); f1.Name, f1.Count, f1.Direction, f1.Speed = "FanF", 18, "Right", { 40 * vK, 80 * vK }
	Kit.emitter(hitA, f1)
	local f2 = table.clone(fan); f2.Name, f2.Count, f2.Direction, f2.Speed = "FanB", 10, "Left", { 35 * vK, 65 * vK }
	Kit.emitter(hitA, f2)
	local fd = table.clone(fan); fd.Name, fd.Count, fd.Direction, fd.Speed = "FanDark", 6, "Right", { 35 * vK, 70 * vK }
	fd.Size, fd.Color, fd.LE, fd.Brightness, fd.ZOffset = { { 0, 1.2 * k, 0.4 }, { 1, 2.0 * k, 0.6 } }, C.ink, 0, 1, 1.7 -- [LOOK] ink IN FRONT
	Kit.emitter(hitA, fd)
	Kit.emitter(hitA, { Name = "Flash", Texture = 7994629137, Count = 1, Life = 0.07, Direction = "Right", Speed = 1,
		Orientation = "VelocityParallel", Squash = { { 0, -1 }, { 1, -1.8 } },                  -- a needle, not a disc
		Size = { { 0, R * 0.55 * k }, { 0.3, R * 0.75 * k }, { 1, R * 0.8 * k } }, Transparency = { { 0, 0 }, { 0.5, 0 }, { 1, 1 } },
		Color = { { 0, C.lilac }, { 1, C.violet } }, LE = 1, Brightness = 6, ZOffset = 2 })
	Kit.emitter(hitA, { Name = "SparksF", Texture = T.spec, Count = 12, Direction = "Right", Speed = { 45, 135 },
		Spread = { 55, 55 }, Drag = 7, Life = { 0.4, 0.8 }, Accel = Vector3.new(0, -14, 0),
		Size = { { 0, 0 }, { 0.08, 0.6 * k, 0.2 }, { 0.25, 0.2 }, { 0.4, 0.5 * k, 0.15 }, { 0.6, 0.15 }, { 0.78, 0.4 * k, 0.1 }, { 1, 0 } },
		Color = { { 0, C.white }, { 0.3, C.lilac }, { 1, C.violet } }, LE = 0.5, Brightness = 14, ZOffset = 1.7 })
	-- HOLD + RESIDUE (hit only) ---------------------------------------------------------------------------
	lineBeam(c, "HoldCore", Vector3.new(-L, 0, 0), Vector3.new(L, 0, 0), { Texture = T.stripHot, TextureMode = "Stretch",
		Width = 0.2 * k, Segments = 2, LE = 1, Brightness = 6, Delay = 0.03, Duration = 0.3, WidthIn = 0.01, WidthOut = 0.05, ZOffset = 0.45,
		Color = { { 0, C.violet }, { 0.25, C.hot }, { 0.5, C.lilac }, { 0.75, C.hot }, { 1, C.violet } },
		Transparency = { { 0, 1 }, { 0.1, 0.35 }, { 0.3, 0.05 }, { 0.5, 0 }, { 0.7, 0.05 }, { 0.9, 0.35 }, { 1, 1 } } })
	band(c, "ScarLit", L * 0.8, { Texture = T.scarSmoke, TextureMode = "Wrap", TextureLength = 5, TextureSpeed = 1.4,
		Width = 1.7 * k, Tip = 0.3, Segments = 2, Color = C.violet, LE = -0.5, Brightness = 5, Alpha = 0.15,
		Delay = 0.16, Duration = 0.5, WidthIn = 0.06, WidthOut = 0.34, ZOffset = 0.2 })
	-- range-teller streaks: born behind the contact, speed from vReach so the tip stops at the reach
	local fwd = Kit.carrier(root, "FwdCarrier", CFrame.new(-0.45 * L, 0, 0), Vector3.new(0.6 * L, 0.3, 1.4))
	local vThin = vReach(1.12 * L, 3.1 * k * 1.8, 6, 0.2)
	Kit.emitter(fwd, { Name = "StreaksF", Texture = 7994629137, Orientation = "VelocityParallel", Count = 12,
		Direction = "Right", Speed = { 0.45 * vThin, vThin }, Spread = { 5, 5 }, Drag = 6, Life = { 0.1, 0.2 },
		Size = { { 0, 2.2 * k, 0.9 * k }, { 1, 1.5 * k, 0.6 * k } }, Squash = { { 0, -0.8 }, { 1, -1.5 } },
		Transparency = { { 0, 0 }, { 0.7, 0 }, { 1, 1 } }, Color = { { 0, C.hot }, { 0.3, C.violet }, { 1, C.violet } },
		LE = -0.5, Brightness = 6, ZOffset = 0.6 })
	return root
end
-- play: Kit.spawn(template, cutCF, { quality = q, speed = s })  (world space, never welded), then aim the crescents
```

Which numbers carry the look (change them only with a pair shot / board):
- The LE / Brightness pairs: bodies LE -0.5 to -1.75 with Br 4-6; thin cores LE 1 with Br 5-8; partners LE 0 / Br 1.
- Needle shape: Rotation 90 + Squash 1.3 -> 2.4 on the vertical streak textures; negative Squash on the horizontal
  ones (streakThin, starburst at Rotation 0). Half-length = Size x (1 + abs(Squash)).
- Width ratios on the line: dark 1.3k, glow 1.6k (alpha 0.75), streak 1.5k (alpha 0.1), hot core 0.22k; held core 0.2k.
- Life windows: crescents 0.12-0.2 s, flash 0.07 s, bands 0.12k-0.17k, hold 0.3 / 0.34 s, residue to ~0.9 s.
- Ink partner positions: behind on crescent and line, in front on the fan and speed lines.
- WidthIn 0.01-0.02 (snap open), WidthOut 0.05-0.1 (quick close), 0.3 on the seam (slow close).

Safe to change: hue (all ladder steps together, keep their value spacing), R / L / k (they drive everything), counts
+-30 % (watch the white-hot share), `heroK` 1.1-1.45 (the arc must clear the target), sweep 40-55 degrees, the
residue's textures (keep it matter: LE 0-0.3, Br 1-5), the motif (the rift is this effect's; give a new effect its own).

---------------------------------------------------------------------------------------------------------------------

## 9. Self-review questions (answer from a real-time film at the gameplay camera, then slow 0.25x; yes = good)

1. From the player camera at 20-30 studs, does the first frame of the effect land within one frame (0.033 s) of the
   blade's fastest frame, and does the crescent lie on the blade's actual path (not across it)?
2. Is every body layer saturated colour with a white-clipped core, i.e. does it read as **light**, and is nothing a
   flat opaque cut-out darker than the sky behind it?
3. Is white limited to hairline cores, the first frames of sparks and one short needle flash (white-hot share of the
   frame under ~0.5 %; no frame where a white blob hides the caster or target for more than 2 frames)?
4. At the hit, can you count individual needles in the fan, and are there dark needles between / in front of the light
   ones (darker pixels roughly as many as lighter pixels)?
5. Are there three scales on screen at the hit and at +0.2 s (large shape, medium streaks, small blinking sparks)?
6. Does every line that also shows on a miss end at the gameplay reach (marker posts at +-reach on the cut line)?
7. Does a miss read clearly different from a hit at 30 studs (no flash, no fan, no hold, no hit-stop, no shake), and
   is the miss clean and gone by ~0.25 s?
8. Is there something designed on screen from +0.2 s to +0.6 s after a hit (seam, curls up, shards down, embers), and
   is it matter (no new white), not a second flash?
9. Does the held line move (scrolling bands, streaks and dashes running along it), or does it just stand there?
10. Is the camera touched at most once per cast (one shake 0.3 studs / 0.3 s + one FOV punch on the finisher), with no
    screen flash, no colour inversion, no camera stop at each key?
11. Is there no PointLight, and is the floor under the hit the same colour as in a frame without the effect?
12. Edge-on and from the side (40 studs), does a curve of light still show (camera-facing arc beams), not nothing?
13. Does the first cut clear before the second cut's cue, and does the whole cast clear before the next cast?
14. With two targets on one cut, a light floor and three casters at quality 2 from 60 studs, is there still no white
    patch or pile?
15. Does the effect have one motif of its own that belongs to its use (here: the rend that opens and snaps shut), and
    would its swing / hold groups fail the swap test (they only fit this blade arc and reach)?
