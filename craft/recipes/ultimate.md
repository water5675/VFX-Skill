# Recipe: ultimate (DEMO-ULTIMATE "Tempest Verdict", multi-stage storm ultimate over a zone, build 8)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** lead's score 76 (builder 77), target 90 not reached; the client has not judged it on its own. Use it for staging, pacing, the clock, the cloud, drawn bolts, reading from inside and the hit reaction. Do not copy its heart as a model of quality.

**What the demo still lacks (do not treat it as the ceiling):**
- The heart stays "a mottled white mass" at 60 studs: a drawn body in front of a white glow is swallowed at distance (sections 6 and 7).
- From the player at the zone the hit frames +0.03 and +0.12 s are still nearly all yellow-white: fine for one strong flash, too much for a long cutscene shot.
- NO SPARKLE in the hit window against LOVE-SKILL still counted as standing; quality 1's storm is thin with almost no sparkle.

Source of every number: `examples/DemoUltimate.luau` (BUILD 8, the shipped final; `L123` = line 123 of that
file). History: `examples/DemoUltimate.md`, `lab:demos/records/DemoUltimate.md`, scorecards
`evaluation/scorecards/DEMO-ULTIMATE.md` and `lab:demos/records/DEMO-ULTIMATE_scorecard.md`, `lab:trial/TRIAL_RESULT.md`
(A = what the skill alone produced, C1/C2/C2b = the three revision rounds). Boards named below are in
`evidence/demos/DEMO-ULTIMATE/`.

Honest status first: lead's score **76** (builder 77), target 90 **not reached**. The client has not judged this demo by
itself. It is the lab's only multi-stage cinematic: use it for **staging, pacing, the clock, the cloud, drawn bolts,
reading from inside, the hit reaction**. Do **not** copy its heart as a model of quality: the heart is the part that
stayed "a mottled white mass" at 60 studs (section 7). Where this recipe says "the look", it means what earned the
non-odd-one-out line-up from round 2 on.

---------------------------------------------------------------------------------------------------------------------

## 1. What it is and why it reads high-end (the decisions that made the difference)

An 8.2 s ultimate: call (0-1.0) -> lock (1.0) -> three marked strikes (1.80/2.50/3.20) -> urge (3.20-4.40) -> seal falls
(4.00-4.40) -> Verdict (4.40) -> charged ground r 12 (4.40-7.40) -> release (7.40) -> nothing left (8.20).

1. **A clock, not a sequence of reveals.** One table of times (`T`, L53-56) drives everything; every hit lands on its
   nominal time whatever arrives late (late starts compress the lead-up, never move a hit: L26-28, L1430-1435). Phases
   overlap on purpose: mark i+1 starts on the frame strike i lands, the urge starts on strike 3, the seal falls inside
   the urge. There is never a dead frame between phases.
2. **Teach a read small, then pay it off big.** The 0.70 s mark clock (a ring growing from the centre to r 5, meeting the
   edge on the strike frame, L555-556) is taught three times; the urge is the *same clock at zone scale* (r 20 in 1.2 s,
   L653-654). The audience knows when the Verdict lands before it lands.
3. **Darken before the hit.** LOCKED lays a slate disc at 80 % transparency over the zone (L505-506); the URGE fades a
   second slate disc to 70 % transparency over a full 1.0 s (L669-670); the seal brings a dark sheet down (L706-707).
   The Verdict's white then has a dark floor and a dark cloud to burn against. Gold = live, slate = spent, everywhere.
4. **Lightning is drawn light, never geometry.** The trial's rod Parts under a `Highlight` scored texture 5/15 and were
   the reason the effect was "the odd one out in every phase". Build 6 replaced them with camera-facing Beams on own
   strip textures (white core + baked gold falloff), **three different strip shapes in 0.2 s** (the path re-strikes),
   a 0.04 s pale flash on the first frame, a soft halo and a slate shade behind (`bolt()`, L198-230).
5. **Grade every repeated element.** Twelve side bolts in three grades of tint, width, brightness and life (L766-777),
   delays spread one every ~0.02 s over 0-0.22 s, uneven positions, three strip orders. Round 1's "every bolt the same
   lemon-gold line of the same weight" was a named fault.
6. **The body is a volume with three scales and its own light inside.** The cloud is six drifting sectors of
   photographic cumulus (sizes 5.5-10) + puffs + a dark heart, a rim of 4x4 blob highlights and fog wisps (third
   scale), gold glows and arcs *inside* it, a low belly deck in the player's frame, rain veils and forks hanging from
   it (L279-381). The light sits behind the cloud's own dark puffs so a lit patch never shows a whole outline
   (L346-364).
7. **The hit is many brief events, not one held picture.** Round 3 staggered 1-6-frame shapes round the hit: foot pops
   per side bolt, three spike bursts at 0 / 0.07 / 0.14 s, six circles of popping jagged stars, five far-ray bursts at
   0.02-0.20 s, drawn debris (L786-840, L900-907). "Every frame of the 60 fps strip differs" raised motion to 12.
8. **It reads from inside.** The heart's big soft layers live in two templates (`VHEART` / `VHEARTIN`) and each client
   picks one by its camera's distance to the heart (`Fx.INSIDE = 17`, L49, L1386-1391, L1610). A struck character is a
   dark slate figure with a pale outline for 0.085 s, then gold, then slate (`Highlight`, L1356-1381), so "I was hit"
   reads inside a white frame. The tail is never empty: five after-strikes, gold rain in three thinning windows, a late
   sparkle column, charged ground (L1028-1098).

---------------------------------------------------------------------------------------------------------------------

## 2. Final layer stack, exact (grouped by phase)

### 2.0 Conventions of this module (read before the tables)

- Kit spec keys (VFXKit L198-216): `Size` is the sprite **half-width** in studs; a triplet `{t, value, envelope}` is a
  NumberSequence key with envelope. `LE` = LightEmission, `LI` = LightInfluence (**default 0**: every layer below is
  unlit by the scene unless noted; only `Rocks` has `LI = 0.3`, L988). `Tier` = lowest quality that keeps the layer
  (1 = always, 2 = quality 2 and 3, 3 = quality 3 only). `Count` = burst, `Rate` = per second, `Delay`/`Duration` =
  emission window from the cue, `Loop` = held by a `Kit.loop` until stopped.
- Meshes and decals (`Kit.mesh`, `Kit.decal`): `Alpha` = **transparency** while shown (decal default 0, part default 1);
  `Emissive` = decal EmissiveStrength (5-20 reads as light); `Scale0 -> Scale1` multipliers with `Ease` (default
  `outCubic`), `Spin` deg/s, `Drift` studs/s, `FadeIn`/`FadeOut` seconds.
- `floorDecal(root, r, frac, y, mesh, decal)` (L155-163): a `disc_planar` mesh at `Scale = r / frac` carrying a Decal, so
  the texture's drawn line lands exactly on radius `r`. Fractions used (measured on the PNGs): `COURT_F 0.90`, `HAIR_F
  0.90`, `HALO_F 0.80`, `BAND_F 0.82` (kit `shockwave_ring`), `RING_F 0.65`, `LICHT_F 0.94`, `ARCRING_F 0.60`
  (L85-89, L121, L124, L138). **This is how every gameplay edge sits on its radius exactly.**
- Lights (`Kit.light`): `Peak` brightness, envelope `In / Hold / Out` seconds, `Range` studs.
- Gameplay radii (L47): zone `RZ = 20`, strike `RS = 5`, charged ground `RG = 12`, height `HGT = 30`; cloud centre
  `CY = 30` (L50). Heart attachment at y 4.5 (L805, L855).
- Palette `C` (L76-79): `core #fff3c2`, `pale #ffe39a`, `fill #ffc528`, `gold #ffb41e`, `hot #ffa300`, `neon #d98200`,
  `rod #c87800`, `amber #d08a00`, `slateL #8fa3c4`, `slate #45597a`, `slateD #1a2333`, `ash #9aa6b8`, `white #ffffff`,
  `storm #5c7196`.
- Textures: own `BOLT[1..4]` 81319443917107 / 127629943202242 / 134141722081413 / 71627011598740 (256x1024 strips),
  `LICHT_A` 135624894048909, `LICHT_B` 105294623440094, `COURT` 76840017848211, `HALO` 84735602704898, `HAIR`
  109516089251892; kit `BAND = A.T.shockwave_ring`, `ARCRING = A.T.arc_ring_4x4`. Place textures (L88-136):
  `RING` 16877946118, `SPINDLE` 12363816474, `FOGSTRIP` 12251461261, `SOFTBAND` 16892512753, `JAGPAIR` 113721094979137,
  `SPIKE` 13751934467, `DOT` 124005197513236, `SHARDS` 12043778355, `BURSTRING` 16892247104, `CLOUD` 8187308218,
  `CUMULUS` 619393574, `BLOBS` 14006773822 (4x4), `FOG` 89816655384560 (4x4), `SQUIG` 13390196434 (4x4), `WISPS`
  9732664178 (4x4), `ARCS8` 13622252312 (8x8), `PETIR` 12800312727 (4x4), `STAR4` 13903581452, `FLARE8`
  107202748597502, `GLOW` 5076152048, `BIGGLOW` 98046010009179, `IMPSTAR` 16151520120, `SOFTRING` 88437270828540,
  `STREAKS` 14379746490 (4x4), `SMOKE8` 11799607237 (8x8), `SMOKE4` 100250248354578 (4x4), `ROCKS` 12333067034 (2x2),
  `BROKEN` 14850595833, `CHIPS` 16010698693 (4x4), `RAY` 1053548563, `LENS` 13938110511, `SPARKLE8` 75538116305951
  (8x8), `DOTS5` 89763422289713, `DOT1` 13712002093, `FIREB` 16860226897 (4x4), `FIREC` 16860307403 (4x4), `SPIKYA`
  87962185594365 (4x4), `STARHOLE` 131918057982275 (4x4), `WSTREAK` 14817549232 (4x4), `STARBURST` 88146287569612,
  `JAGSTAR` 15500385775 (2x2), `BLOBS16` 15269497616 (4x4).
- `UPRIGHT = {90, 90}` (L140): rotation for vertical streak textures under `VelocityParallel`.

### 2.1 The drawn bolt (`bolt()`, L198-230): the core recipe, reused by every strike, the trunk, 12 side bolts, 5 after-strikes

Beams from `top` (in the cloud) to `foot` (on the floor), all `FaceCamera = true`, `Segments = 1`,
`TextureMode = "Stretch"`, `TextureLength = 1`. Defaults: `dur = 0.2`, `order = {1,2,3}`, `bright = 1`.

| Layer | Texture | Width | Timing | Transparency | Colour | LE / Br | ZOffset |
|---|---|---|---|---|---|---|---|
| Shade (dark partner, L206-210) | FOGSTRIP | w x 1.5 | delay, dur + 0.08, WidthIn 0.02, WidthOut 0.14 | 0.55 -> 0.35 | slateD | 0 / 1 | -1.2 |
| Halo (L211-215; off for the Verdict's bolts, moved to VHEART) | SOFTBAND | w x (haloW or 0.5) | dur x 0.8 (x1.15 if haloW given), WidthIn 0.015, WidthOut 0.1 / 0.16 | 0.82 / 0.72 / 0.6 | hot | 1 / 1.4 | -0.4 |
| Stroke 1, 2, 3 (L216-223) | BOLT[order[k]] (a different strip each) | w (stroke 3: 0.9 w) | windows 0-25 %, 25-55 %, 55-100 % of dur; WidthIn 0.008; WidthOut 0.012 (stroke 3: 0.06, or dur x 0.3 when cooling) | 0 (stroke 3: coolT or 0.25) | color or white; stroke 3 = `cool` | 0.3 / bright x 1.25 (stroke 1), x 1.15 | 0.3 |
| Flash (L224-228) | BOLT[order[1]] | w | 0.04 s, WidthIn 0.005, WidthOut 0.02 | 0.15 | flash or core | 1 / 1.3 | 0.5 |

Why `LE = 0.3` on the strokes: the strip has its colour ramp baked (white core, gold falloff), so near LE 0 it stays
gold; at LE 1 additive gold clips to lemon-white (the palette note, L73-75). The flash is the one LE 1 layer, for 0.04 s.

Side branch (`branch()`, L232-238): JAGPAIR beam, `Width0 = w`, `Width1 = 0.4 w`, 0.09 s, transparency
0.05 / 0.2 / 0.8, colour pale -> gold, LE 1, Br 3, ZOffset 0.2.

Warm-up (`warm()`, L243-250): eight hairline loop beams (one stud, width 0.3, transparency 0.97) holding BOLT 1-4,
FOGSTRIP, SOFTBAND, JAGPAIR, SPINDLE in every loop that runs before a bolt (CALL, PENDING, LOCKED). Cause measured
later (TRIAL B45): under a flood of other textures a strip no instance holds is dropped and draws as a solid quad in its
`Color` for 0.04-0.43 s. Cure: build beams with their texture and keep them, or `Kit.preload` right before the show.

### 2.2 Anticipation: CALL (loop at the caster, 0-1.0) and PENDING (loop on the zone, 0-1.0)

CALL (L387-427), thin on purpose ("from her own camera it covers a few pixels of her view of the zone", L384-386):

| Layer | Type, texture | Numbers |
|---|---|---|
| CallLineDark | Beam FOGSTRIP hand -> sky (y 6.4 -> 30) | Stretch, TextureSpeed 0.6, Width 3.4, transp 0.45 -> 0.75, slateD, LE 0, Z -0.5 |
| CallThread | Beam JAGPAIR | Wrap, TextureLength 12, **TextureSpeed -2.4** (crawls upward: "a live thread, not a pole"), Width 2.4, transp 0.05 / 0.3 / 0.75, core -> gold at 0.25, LE 1, Br 3 |
| CallCore | Beam SPINDLE | Width 0.9, transp 0.1 / 0.45 / 0.9, pale, LE 1, Br 2.5 |
| CallRule | Beam JAGPAIR sky -> above the zone centre (ArcEnd moved at start, L1573-1576) | Wrap 14, speed -3, Width 1.8, transp 0.35 -> 0.5, hot, LE 0.8, Br 2.5 |
| HandDark / HandGlow | GLOW, Locked | dark: Rate 6, life 0.3-0.4, size 2.6 -> 3.4, slateD LE 0, Z -0.6; glow: Rate 9, life 0.22-0.32, size 1.2 / 2.4 / 1.6, pale -> hot, LE 1, Br 2.2 |
| HandStar + HandStarIntro | STAR4 | loop Rate 7, size 1.2 / 2.6 / 1.4, Br 4; **intro: Count 1, size 3.6 -> 1.6, Br 5** ("a loop's first particle is late", L413) |
| HandArcs | SQUIG 4x4 Loop 10 fps random start | Rate 12, life 0.15-0.28, size 2.3 env 0.6, LE 0.6, Br 6 |
| DrawIn | DOT on a 9-stud sphere shell, Surface, **Inward** | Rate 30, life 0.26-0.36, size 0 / 0.55 / 0.15, speed 12-16, VelocityParallel, gold -> core, LE 1, Br 7 |
| DrawInDark | FOG 4x4 8 fps, same shell | Rate 8, size 2.4 -> 0.8, speed 10-13, slate, LE -0.5, Br 2.5 |
| CallLight | PointLight | gold, Range 14, Peak 1.6, In 0.1, Out 0.1 |

PENDING (L445-471): the true edge from frame one, quiet: EdgeBandP (BAND at r 20, slateD, Alpha 0.45, Spin 5 deg/s);
EdgeLineP (COURT at r 20, hot, **Emissive 2.5, Alpha 0.3**); EdgeInk (COURT pale Emissive 3 for 0.28 s: "the edge on the
first frame, bright for a few frames"); `canopy(r, 0.45, false)` (the storm at 45 % density, no rim / belly);
Gather (CLOUD born on a **disc of diameter 64** (RZ x 3.2) flying **inward** at speed 14-18, life 0.8-1.0, size 3 / 6 / 8,
LE -0.7, Br 3.5): the cloud is visibly pulled in; FirstArcs (SQUIG, Rate 4, size 4.5, Br 6, Z 3.5); EdgeSparks (DOT on
the edge ring, Rate 22, Accel +16 up, Br 6: "the ring is live, not painted").

### 2.3 Lock (burst, 1.0) and CALLEND (burst at the hand, 1.0)

LOCK (L474-498): LockRing COURT fill Emissive 3.5 for 0.34 s; **LockWave** BAND gold Emissive 2.5, `Scale0 0.72 -> 1`,
`outQuint`, 0.2 s ("the ring snaps shut"); SheetFlash GLOW x7 in a 28-stud box at the cloud, life 0.14-0.24, size
9 -> 13, LE 1, Br 2, **Z -3** (behind the cloud sprites); LockForks PETIR x5 size 9, Br 6; **Curtain**: 60 SPINDLE
streaks on the rim ring at y 29, **Accel -520**, life 0.3-0.38, size 2 / 4.5 / 2.5, hot -> pale, LE 1, Br 2.5 ("the walls
of the court, for a quarter second"); LockSparks DOT x44 outward on the edge; LockLight gold Range 32, Peak 2.2,
In 0.02, Hold 0.03, Out 0.25.
CALLEND (L430-441): `bolt` sky -> hand, width 3.2, order {4,2,4}, dur 0.16; ReleaseFlare FLARE8 size 6 -> 0, 0.12 s, Br 4;
ReleaseStar STAR4 size 5 -> 0.5; ReleaseDots x12 speed 14-26, drag 7; light Peak 3, In 0.02, Hold 0.03, Out 0.2.

### 2.4 Build: LOCKED (loop on the zone, 1.0-4.40): the court under the storm

Floor (L503-517): Shade disc mesh `Scale RZ`, SmoothPlastic slateD, **Alpha 0.8**, FadeIn 0.25; EdgeBand BAND slateD
Alpha 0.12 Spin 5; **EdgeLine COURT hot Emissive 4, Spin -3 deg/s** (the main tell); EdgeHalo HALO hot Emissive 2.5,
Alpha 0.6 (round 2: soft light under the hard line); FloorCharge LICHT_A amber Emissive 2, **Alpha 0.78**, Spin 2
(quiet: "the marks must stay the brightest thing"). Edge: EdgeSparks DOT Rate 30; EdgeArcs SQUIG Rate 9, size 2.2.
BellyLight: PointLight at y 16, gold, Range 30, Peak 0.55, In 0.3 (a steady storm glow on everyone in the court).

The storm, `canopy(r, 1, true)` (L279-381):

| Layer | Carrier / shape | Texture | Rate | Life | Size curve | Motion | Transparency | Colour | LE / Br | Z |
|---|---|---|---|---|---|---|---|---|---|---|
| Body x6 sectors | Box 17x3x17 at radius 12, y 30, facing the tangent (`sectorCF`, L254-260) | CUMULUS | 6.5 k | 1.9-2.5 | 5.5 / 8.5 / 10 | speed 2.2-3.6 along Front = the body turns; RotSpeed +-8 | 1 / 0.22 / 0.3 / 1 | slate -> storm -> slateL | -0.8 / 5 | 0 |
| Puff x6 | same | CLOUD | 4 k | 1.5-2.1 | 4.5 / 7 / 8.5 | 2.8-4.4, RotSpeed +-14 | 1 / 0.3 / 0.42 / 1 | slate -> slateL | -0.7 / 3.5 | 0.4 |
| Heart | Box 18x2x18 at y 31 | CUMULUS | 9 k | 1.8-2.4 | 6 / 9 / 10.5 | 0.3-0.9 down | 1 / 0.18 / 0.28 / 1 | slateD -> slate | -0.8 / 5 | -1 |
| Highlights (third scale) | Disc d 42 at y 28.5, Inward | BLOBS 4x4 1.6 fps | 10 | 1.2-1.8 | 4 -> 7.5 | 1-2.4 up | 1 / 0.45 / 1 | slate -> slateL | -0.25 / 6.5 | 0.8 |
| Wisps | same, Surface, Outward | FOG 4x4 6 fps | 12 | 1.3-1.8 | 5 -> 9.5 | 2-4.5 | 1 / 0.5 / 1 | slate -> slateL | -0.7 / 2.5 | 0 |
| InnerGlow (lit from inside) | Box 26x2x26 at y 30.5 | GLOW | 11 | 0.14-0.34 | 9 / 15 / 11 | still | 1 / 0.35 / 0.6 / 0.4 / 1 (a flicker) | pale -> hot | 1 / 2 | 1 |
| Arcs | same | SQUIG Loop 10 fps | 22 | 0.25-0.5 | 10 env 2 | 0.5-1 down | 1 / 0.05 / 0.35 / 1 | core -> gold | 0.5 / 9 | 3.5 |
| Forks | same | PETIR Random 14 fps | 6 | 0.12-0.24 | 14 env 3 | still | 0.1 / 0.2 / 1 | pale -> gold | 0.6 / 7 | 4 |
| Skirt | Disc d 38 at y 22.5, Surface Inward, Accel -1.2 | CLOUD | 26 | 1.6-2.2 | 5 / 8 / 9 | 0.4-1.4 | 1 / 0.4 / 0.52 / 1 | slateD -> slate | -0.7 / 3.5 | 0 |
| Rain | Disc rim at y 29, Inward | SPINDLE, VelocityParallel, UPRIGHT | 120 | 0.55-0.68 | 0.8 / 1.5 / 1.1 | **Accel -125** | 1 / 0.6 / 0.72 / 1 | slateL | 0 / 1 | 0 |
| RainGold | same | SPINDLE | 12 | 0.5-0.62 | 0.9 / 1.8 / 1 | Accel -150 | 1 / 0.25 / 0.5 / 1 | hot -> gold | 1 / 2.2 | 0 |
| Drizzle | Box 27 at y 29 | SPINDLE | 40 | 0.5-0.6 | 1 / 1.7 / 1.3 | speed 44-52 down | 1 / 0.55 / 0.68 / 1 | slateL | 0 / 1 | 0 |
| Belly (deck, round 2) | Disc d 31 at **y 23.5** | CUMULUS | 13 | 1.9-2.5 | 5 / 7.5 / 8.5 | 0.2-0.8 down | 1 / 0.22 / 0.32 / 1 | slateD -> slate | -0.8 / 5 | -0.5 |
| BellyGlow C / M / R (round 3) | Discs d 11 / 21 / 27 at y 22.6 | GLOW | 4 / 5 / 6 | 0.1-0.24 / 0.12-0.28 / 0.14-0.32 | 3.6->5.2 / 3.4->5 / 3->4.4 | still | peaks 0.45 / 0.55 / 0.6 | core->pale / fill->hot / hot->amber | 1 / 1.1, 1, 1 | 0.4 |
| BellyFront (in front of the light) | Disc d 27 at y 21 | CLOUD | 8 | 1.2-1.8 | 2.6 / 3.8 / 4.4 | 0.2-0.7 | 1 / 0.4 / 0.5 / 1 | slateD -> slate | -0.7 / 3.5 | **1.5** |
| Hang (forks under the belly, y 14-26) | same | PETIR | 4 | 0.1-0.2 | 6 env 1.5 | 3-7 down | 0.05 / 0.2 / 1 | core -> gold | 0.6 / 6 | 2.5 |
| VeilRain | deck | SPINDLE | 70 | 0.44-0.5 | 1.1 / 2.1 / 1.4 | Accel -108 (gone by y 10) | 1 / 0.5 / 0.64 / 1 | slateL | 0 / 1 | 0 |
| Veil 1-9 | Beams FOGSTRIP, radius 6.5 or 14.5, top y 24-25, foot y 9.5-11.9 | Wrap, TextureLength 24, TextureSpeed 0.5 | loop | - | Width0 8-11, Width1 x 1.3 | slow scroll down | 1 / 0.46 / 0.64 / 1 along the beam | slateD -> slate | 0 | -0.6 |

The negative LightEmission (-0.8 / -0.7 / -0.25) at Brightness 3.5-6.5 is VOIDSTORM's recipe for dense, dark cloud
that is not just grey. Nothing in the storm comes below y 9.5 before the Verdict ("the court at character height stays
clear", L336-339).

SEALWAIT (L532-536): COURT ring at y 30, hot Emissive 3, Alpha 0.2, Spin 8, both faces: the seal is visible waiting at the
top from 1.0 s.

### 2.5 Marks and strikes (bursts at each strike point)

MARK (L539-581, lives `T.fuse = 0.70 s`, played faster by `T.fuse / left` if the mark arrives late, L1434):
MarkShade disc r 5 slateD Alpha 0.66; MarkBand; **MarkCharge** LICHT_B hot Emissive 3.5 Alpha 0.15, `Scale0 0.45 -> 1
outCubic`, Spin 25, FadeIn 0.5 (the patch creeps out and brightens); MarkEdge RING hot Emissive 4 at r 5;
**MarkFill RING pale Emissive 2.2, `Scale0 0.04 -> 1` linear over 0.70 s** (the clock); MarkInk RING core Emissive 4 for
0.2 s (first-frame edge); Crawl DOT Rate 44 inward along the floor (speed 9-13, Br 8); PatchArcs SQUIG Rate 14, Br 7;
PatchDark FOG slateD; Thread JAGPAIR sky -> floor Wrap 13 speed 3, width 1.9; **Leader**: one SPINDLE size 3.6 falling at
`HGT / T.fuse` (constant speed, arrives on the strike frame) with LeaderGlow (GLOW 2.2 -> 3.6) and LeaderDark (SPINDLE
5.5 slateD); MarkLight Range 9, Peak 1.4, In 0.5 (light grows toward the strike).

STRIKE (L584-639, at 1.80 / 2.50 / 3.20):

| Layer | Numbers |
|---|---|
| Bolt | `bolt(top (1.5, 30, -1), foot (0, 0.1, 0), w 8.5, order {1,3,2}, dur 0.2)` + Branch1 (w 3.2, delay 0.01) + Branch2 (w 2.6, 0.04) |
| BellyFlash 1/2 + BellySkirt 1/2 (round 3) | GLOW at (1.2, 22.4, -0.8), delays 0 / 0.09, scale 1 / 0.8: flash life 0.09-0.13, size 4.5 -> 6.5, core -> pale, Br 1.5; skirt life 0.16-0.22, size 8 -> 11, hot -> amber, transp 0.55 / 0.75 / 1, Br 1 |
| HitEdge | RING pale Emissive 2.2 at r 5, 0.4 s |
| HitDisc | disc mesh r 5, **Neon**, colour neon #d98200, Alpha 0.4, **0.14 s** (the footprint = the gameplay radius) |
| HitFigure | LICHT_A hot Emissive 4, 0.38 s, `Scale0 0.6 -> 1 outQuint` |
| HitScorch / HitBurn | LICHT_A slateD Alpha 0.12 for 1.7 s (FadeOut 1.3); BURSTRING slateD Alpha 0.35 for 1.1 s: the floor keeps a dark mark |
| HitRays | SHARDS hot Emissive 5, 0.3 s, `0.5 -> 1 outQuint` |
| FootFlare | FLARE8 x1, life 0.1, size 7.5 -> 1, core -> fill, LE 1, Br 3.6, Z 1.5 |
| FootGlow | GLOW x1, life 0.24, size 4 -> 7, fill -> hot, Br 2 |
| FootDark | SMOKE4 x4, delay 0.04, life 0.7-1.1, size 1.6 / 3.2 / 4.6, slate, LE -0.3 |
| Spikes | SPIKE x9 outward, life 0.09-0.17, size 0 / 2.6 / 0, speed 38-58, drag 12 (stops inside r 5) |
| Dots / DotsDark | DOT x16 (Br 10) and x8 slateD, speed 16-32, drag 9, spread 65, Accel -20 |
| Wisps | WISPS x5, delay 0.05, size 2.4, Br 9 |
| Chips | CHIPS x8 slateD, speed 14-26, Accel -60, RotSpeed +-260 |
| StrikeLight | gold Range 18, Peak 3, In 0.015, Hold 0.04, Out 0.22 |

### 2.6 Urge (3.20-4.40) and seal (4.00-4.40)

URGE (L642-693, `D = 1.2`): **FillLine** HAIR core Emissive 3, `Scale0 0.02 -> 1` linear over 1.2 s (the clock meets r 20
on the Verdict frame); Fill COURT fill Emissive 2.4 Alpha 0.2, `0.02 -> 1`, **Spin 70 deg/s** (its teeth sweep),
FadeOut 0.42 (dissolves before the edge); three rising windows `{0, 0.45, 6}`, `{0.45, 0.4, 10}`, `{0.85, 0.35, 16}`
(start, length, rate) of BandArcs (ARCRING size 17.6 / 0.60, life 0.1-0.18, **Br 1.3**) and BandSparks (DOT, rate x 4,
inward, Br 8); **ShadeDeep** disc slateD Alpha 0.7, FadeIn 1.0 (the floor darkens for the whole urge); ChargeUp LICHT_B
hot Emissive 3, Alpha 0.35, FadeIn 1.05, Spin 6; sheet flashes and feelers in windows `{0, 0.3, 6}`, `{0.3, 0.3, 12}`,
`{0.6, 0.2, 22}` (rate doubles twice); RimRain two windows rate 30 then 70, `Accel = -2 x HGT / 0.35^2` (falls the full
30 studs in 0.35 s); UrgeLight Range 34, Peak 1.3, **In 0.75** (the light swells into the hit).

SEAL (L700-719), moved down the cylinder every frame by the runtime (L1535-1538): `y = 30 - 29.4 u^2`, `u` = 0..1 over
4.00-4.40 (L1530-1533): **ease-in quadratic, "the only accelerating thing in the effect"**, landing on the Verdict frame.
SealRing COURT hot Emissive 4 Spin 40; SealFigure LICHT_B fill Emissive 3 Alpha 0.1 Spin -60; SealSheet disc slateD
Alpha 0.7; Tail SPINDLE Rate 90, life 0.16-0.24, size 2.2 -> 4 ("the streaks ARE the fall"); TailCloud CLOUD Rate 40;
SealArcs ARCS8 Rate 40, Locked, life 0.08-0.16, Br 5.

### 2.7 Peak: VERDICT (burst, 4.40) + VHEART or VHEARTIN (picked per client)

Floor (L726-748): Disc mesh r 20 **Neon** neon-colour Alpha 0.5 for **0.16 s**; Figure LICHT_A hot Emissive 4, 0.55 s,
`0.5 -> 1 outQuint`; FigureCore LICHT_B at r 12, fill Emissive 3, 0.3 s, `0.4 -> 1`, turned 1.3 rad; ScorchFigure
LICHT_A slateD Alpha 0.08 for 2.6 s; Scorch BURSTRING slateD Alpha 0.45 for 2.2 s; Rays SHARDS hot Emissive 5, 0.45 s;
EdgeFlash COURT fill Emissive 3.5, 0.34 s; EdgeHalo HALO fill Emissive 4 Alpha 0.15, 0.5 s; **Shock** BAND pale Emissive
2.2, `0.3 -> 1 outQuint`, 0.22 s: "runs from the centre to the edge in 0.12 s and stops there".

Bolts (L756-798):
- Trunk: `bolt(top (1.5, 33, -1), foot (0, 0.1, 0), w 22, order {2,1,3}, dur 0.36, bright 1.35, cool pale -> fill,
  coolT 0.42, halo false)` + TrunkCore (SPINDLE beam, width 9, 0.2 s, transp 0.3 / 0.05 / 0, **white, LE 1, Br 4**, Z 0.8:
  "the white-hot column inside the trunk") + three branches (w 5 / 4 / 4.5 at 0.01 / 0.05 / 0.09 s).
- GRADE (L766-770): 1 = pale top -> white foot, bright 1.2, dur 0.28, flash pale; 2 = fill -> white, 1.05, 0.22, flash
  fill; 3 = gold -> fill -> core, 0.9, 0.17, no flash. All cool through `COOL = gold -> hot`.
- SIDE (L771-777), `{x, z, width, delay, strip order, tier, grade}`:
  `{-12.5,5.5,10,0.00}` g1, `{8.5,12,5.5,0.04}` g2, `{15,-6,8.5,0.02}` g1, `{-5,-15.5,4.5,0.07}` g3,
  `{4,6.5,7,0.12}` g2, `{-9.5,-5,3.8,0.05}` g3, `{11,2,4.2,0.17}` g3, `{-16,-4,6.5,0.11}` g2, `{-2,14,9,0.19}` g1,
  `{6,-11,5,0.09}` g2, `{-7,9.5,3.5,0.22}` g3, `{16.5,7,4,0.15}` g3. Tops at **half the foot's x/z** at y 30-32
  (L780): every bolt leans into the heart of the cell. Shade on every other bolt only.
- Per foot (L783-797): FootFlare (FLARE8, size 0.8 w -> 0.8, 0.09 s, white -> core -> fill, Br 3.5); **FootPop** (SPIKYA
  OneShot, life 0.24, size 0.4 w -> 0.85 w, core -> fill -> hot, LE 0.8, Br 4); **FootJag** (JAGSTAR 2x2 random frame,
  delay +0.03, life 0.07, size 0.9 w -> 0.35 w, white -> fill, Br 5, rotation +-20); FootGlow (GLOW 0.45 w -> 0.8 w,
  0.26-0.34 s, Br 1.6); FootDots x6.

The staggered hit window (round 3, L816-840, L900-907):

| Event | Time after the hit | Numbers |
|---|---|---|
| JagBurst 1/2/3 | 0.00 / 0.07 / 0.14 | SPIKE x14 / 11 / 9 from y 5.5, life 0.08-0.15, size 0 / 6.5 env 1.5 / 0, **speed 280-470, drag 12**, spread 105, VelocityParallel, core -> fill -> gold, Br 3 (tips reach ~28 studs) |
| PopStars 1-6 | first star 0.02-0.12, 0.24 s each | JAGSTAR on rim circles of diameter 30 / 38 / 34 / 46 / 24 / 42 at heights 3 / 8 / 22 / 13 / 14 / 4, Rate 46, life 0.06-0.1, size 0 / 5.8-7.4 / 0, white -> fill, Br 7 |
| RaysFar 1-5 (VHEART) | 0.02 / 0.06 / 0.10 / 0.15 / 0.20 | RAY x5/5/4/5/4, life 0.07-0.1, size 14 -> 36-44, Br 3 |
| StarBurst 1/2 (VHEART) | 0.05 / 0.16 | STARBURST size 0.4 x -> x -> 0.8 x, x = 30 / 22, life 0.1, Br 3 |
| DebrisOut / DebrisHot | 0 | BLOBS16 x22 slate (speed 62-112, drag 3, Accel -90, life 0.45-0.75, size 1.7 -> 0) and x12 gold (LE 0.7, Br 3) |
| side-bolt feet | 0.00 to 0.22 | one foot pop about every 0.02 s round the court |

Heart, outside camera (`soft(VHEART, false)`, L879-928):

| Layer | Texture | Count / life | Size | Transparency | Colour | LE / Br | Z |
|---|---|---|---|---|---|---|---|
| CoreWhite | GLOW | 3 / 0.22-0.26 | 8 / 12 / 13 | 0 / 0.1 / 0.55 / 1 | white, white, pale | 1 / 3 | 2.5 |
| CoreGold | BIGGLOW | 2 / 0.32 | 10 / 22 / 26 | 0.1 / 0.45 / 0.8 / 1 | pale -> fill -> hot | 1 / 2.2 | 1.5 |
| CoreAmber | BIGGLOW | 2 / 0.45 | 16 / 30 / 35 | 0.5 / 0.72 / 1 | hot -> neon | 1 / 1 | -3 |
| CoreFlare | FLARE8 | 1 / 0.18 | 21 -> 2 | 0 / 0.2 / 0.7 | white -> core -> fill | 1 / 6 | 3 |
| LensRing | LENS | 1 / 0.14 | 7 -> 17 | 0.1 / 0.3 / 1 | white -> pale | 1 / 4 | 3.2 |
| RaysAir | RAY | 14 / 0.08-0.13 | 8 -> 22 | 0.05 / 0.3 / 1 | white -> pale | 1 / 5 | 2.8 |
| HeartBody | FIREB OneShot | 1 / 0.4 | 5.5 / 9.5 / 12.5, RotSpeed +-25 | 0 / 0.05 / 0.45 / 1 | **#ff9a2e / #ff8c1f / #e87c0c** | **0.15 / 13** | 3.4 |
| HeartCurls | FIREC OneShot | 1 / 0.46 | 6 / 11 / 15.5 | 0.05 / 0.1 / 0.5 / 1 | #ffa836 / #ff9420 / #e88408 | 0.2 / 11 | 3.1 |
| HeartEdge | STARHOLE OneShot | 1 / 0.44 (content in 0.16 s) | 8 / 19 / 20 | 0 / 0.15 / 0.6 / 1 | #ffb648 / #ffa52e / hot | 0.4 / 10 | 3.6 |
| HeartStreaks (in VERDICT) | WSTREAK OneShot | 9 / 0.3-0.5 | 0 / 5.5 env 1.5 / 7.5 / 8 | 0 / 0.15 / 1 | core -> fill -> hot | 0.8 / 5 | 3.2 |
| ClusterGlow | BIGGLOW in a 22x16x22 box at y 13 | 7 / 0.22-0.36 | 10 -> 18 | 0.6 / 0.76 / 1 | fill -> hot -> neon | 1 / 0.9 | -4 |
| Pool (floor) | BIGGLOW VelocityPerpendicular | 2 / 0.55 | 26 / 40 / 42 (ends near r 24) | 0.3 / 0.6 / 1 | fill -> neon | 1 / 1.3 | 0.2 |
| TrunkHalo / TrunkAura | SOFTBAND beams | 0.414 s / 0.24 s | 15.4 / 22 wide | 0.8-0.6 / 0.84-0.56 | hot / hot -> pale | 1 / 1.4, 1.3 | -0.4 / -1.5 |
| Sky 1-12 Halo | SOFTBAND beams | g.dur x 1.15 | 0.9 w | 0.9 / 0.8 / 0.68 | hot | 1 / 1.4 | -0.4 |

`VHEARTIN` (L857-877): CoreWhite x2 size 4 / 6 / 7, transp from 0.15; CoreGold x1 size 6 / 11 / 13, transp from 0.45,
Z 0; CoreFlare 11 -> 2 at transp 0.2; RaysAir x7 size 5 -> 13; HeartBody 3.4 / 5.9 / 7.8 at Br 9; HeartCurls Br 7.5;
HeartEdge 5 -> 12 at Br 5.5; Pool x1 life 0.3 at transp from 0.6. **No** halos, far rays, star bursts, cluster glow;
lower ZOffsets (0-1.6) so the characters draw over it.

What fills 0.2-2 s after the hit (L932-1098), so the picture never thins:
- CoreDark SMOKE8 x6 slate, life 0.6-1.0, LE -0.3, Z -2 (the dark partner of the flash, born behind it).
- Streaks STREAKS x48 outward, speed 60-118, drag 8, size 1.6 / 5.4 / 0.8, Br 5; DustWave SMOKE8 x30 low, speed 55-88,
  slateL -> ash, LE -0.2.
- Glints STAR4 Rate 40 for 0.6 s low (size peak 2.7) and GlintsHigh Rate 36 for 0.7 s in a 26x20x26 box (size peak 3.8),
  life 0.14-0.26, Br 8; Sparkle SPARKLE8 x14 + SparkleLow x12 (life 0.7-1.6, size 2.2-4.8, Br 4); Motes DOT1 x40 size 9,
  life 1-2.4, **Br 22**, RotSpeed +-140 (one tiny dot in a large sprite wanders as it turns); DotField DOTS5 x18 Br 10;
  Sparks DOT x70 speed 26-58, Accel -34; UpSpikes x16; Crackle WISPS Rate 46 for 0.7 s.
- Chips CHIPS x30 slateD, Rocks x12 (LI 0.3), ChipsGold x16.
- Cloud: CanopyLit GLOW x12 in a 20-stud box inside the body (Br 1.6, Z -3); belly lit in three flickers
  `{0, 1, 0}`, `{0.13, 0.75, 0.2}`, `{0.24, 0.6, 0.35}` (delay, scale, extra transparency) on graded carriers
  (core / mid / rim, white -> pale, fill -> hot, hot -> amber) with BellyLitFront dark puffs in front (Z 1.5);
  CanopyHold CUMULUS x22 (the body stays for the hit frame); CanopyBreak CLOUD x34 thrown outward off the rim (speed
  14-26); DeckBreak CUMULUS x14; Thinning 1/2/3 at 0.1 / 0.8 / 1.5 s, rates 16 / 9 / 4, transparency 0.3 / 0.45 / 0.6
  (each sparser and paler) with DyingArcs.
- ShedRain (gold rain from the spent cloud) windows `{0.14, 0.5, 80}`, `{0.64, 0.6, 46}`, `{1.24, 0.6, 20}`, Accel
  -112, Br 3.4 - 0.5 k; SparkleLate (0.3-1.8 s, Rate 13) and GlintsLate (0.6-1.9 s) in a column over r 10.5.
- Embers CHIPS Rate 34 and EmberDots Rate 55 from y 29 (burn out above y 8); RimSmoke SMOKE8 x32 low at the rim; HangSmoke
  over the trunk's channel.
- AFTER (L1074-1095): five after-strikes `{-6,3,6.2,0.34}`, `{5,-5.5,5.2,0.58}`, `{2,7,5.6,0.86}`, `{-3.5,-6.5,4.4,1.2}`,
  `{7.5,1.5,3.8,1.6}` (inside r 12 only: "that ground is still live, so a bolt there tells the truth"), each a full
  small strike (graded bolt, halo, flare, glow, IMPSTAR on the floor, dots, glints, own light Peak 1.6).
- Afterglow BIGGLOW x2 size 19-20 (ends on r 12), delay 0.1, life 1.6-2.0, Br 1.2.
- VerdictLight y 5, Range 38, Peak 3, In 0.015, Hold 0.05, Out 0.28; VerdictSky y 22, Range 50, Peak 1.2, Hold 0.1,
  Out 0.7.

### 2.8 Residue: GROUND (4.40-7.40), GARCS (4.40-6.80), GEND (6.80), RELEASE (7.40)

GROUND (L1105-1127): GShade disc r 12 slateD Alpha 0.66; GBand; **GFigure LICHT_B hot Emissive 4 Alpha 0.1 Spin 9 and
GFigure2 LICHT_A at 0.92 r, amber Emissive 3 Alpha 0.45, Spin -14** ("two drawings turning against each other, so the
branches cross and flicker"); GEdge COURT hot Emissive 3.5 Spin 12; GHalo; GGlow BIGGLOW size 20 Rate 2.5 Br 0.8;
GroundLight Range 19.2, Peak 1.0.
GARCS (L1130-1166): Arcs SQUIG Rate 16 + ArcsDark slateD Rate 8; Standing PETIR Rate 10 (knee-high forks); Crawl WISPS
Rate 26 lying flat; EmbersUp DOT Rate 40 Accel +8; MotesUp DOT1 Rate 8 Br 20; SmokeLit SMOKE4 Rate 6 with SmokeGlow GLOW
Rate 9 behind it (Z -1.2: "the smoke is lit from inside by the arcs under it"); Mist (tier 3). Born in a disc of radius
10.5: "nothing gold lies outside r 12".
GEND (L1169-1180): Drain RING ash Emissive 6 `Scale0 1 -> 0.03` over 0.6 s ("the clock run backward"); LastArcs gold.
RELEASE (L1183-1194): Exhale COURT ash Alpha 0.25 **Drift 5 up**; Spent LICHT_B slateD (the figure, cold); ash motes and
fog. CANCEL / CANCELW (L1197-1223): everything ash, no light, no gold, gone by 0.8 s.

### 2.9 Per-target reaction (HIT / HITV, L1226-1260, and `_struck`, L1356-1381)

HIT (scale k 1) / HITV (k 1.5), welded to the root part: HitStar STAR4 4.2 k -> 1, Br 4; HitRing RING 1.2 / 3.2 k /
3.8 k; HitDots 8 k; HitCrawl WISPS Locked Rate 22 k for 0.3 s; **HitCrawlInk** (slateD WISPS, delay 0.02) and
**HitCrawlSpent** (slate, from 0.3 s): gold = live, slate = spent; HitLight Range 8 k, Peak 3.5. HITV adds HitLine
(BOLT[4] white width 3.2, 0.16 s), **HitLineInk** (BOLT[4] slateD width 5, 0.5 s, LE 0) and HitLineCool (BOLT[2] fill ->
hot from 0.16 s, 0.26 s).
`Highlight` per confirmed target (client only, DepthMode Occluded): frame 0 fill slateD transparency 0.1, outline core;
at 0.085 k s fill gold (fill) transparency 0.3 tweened to 1 over 0.24 k s (Quad Out), outline tweened gold -> slate over
0.36 k s (Sine In), outline out over 0.2 k s after a 0.36 k s delay (k = 1 Verdict, 0.7 strike). Nothing at all for a
target that was not hit.

---------------------------------------------------------------------------------------------------------------------

## 3. Timing and motion curves

### 3.1 The cue table (L53-71; measured on build 6 with `onCue`)

| Cue | t (s) | Observed | Overlaps with |
|---|---|---|---|
| call (CALL + PENDING loops) | 0.00 | | gesture anticipation 0-0.13, snap 0.25 |
| locked (LOCK, CALLEND bursts; LOCKED, SEALWAIT loops) | 1.00 | 1.004 | gesture dip-and-punch 0.94-1.04 |
| mark 1 / 2 / 3 | 1.10 / 1.80 / 2.50 | 1.101 / 1.804 / 2.503 | marks 2 and 3 start on strikes 1 and 2 |
| strike 1 / 2 / 3 | 1.80 / 2.50 / 3.20 | 1.805 / 2.504 / 3.202 | gesture chop on each |
| urge | 3.20 | 3.201 | starts on strike 3 |
| seal (falls 30 -> 0.6 studs) | 4.00 | 4.004 | inside the urge; gesture wind-up 3.9-4.3 |
| Verdict (VERDICT + VHEART/IN, GROUND, GARCS) | 4.40 | 4.403 | gesture release on the frame |
| endTell (GEND) | 6.80 | 6.801 | |
| safe (RELEASE) | 7.40 | 7.403 | |
| done (nothing left) | 8.20 | 8.204 | |

Pacing pattern: a 1.0 s gather, a steady 0.70 s beat (three strikes), a 1.2 s accelerating urge (rates 6 -> 10 -> 16
and 6 -> 12 -> 22 per second in windows of 0.45 / 0.4 / 0.35 and 0.3 / 0.3 / 0.2 s), a 0.4 s accelerating fall, one hit,
then a 3 s decay in windows that each get sparser (thinning 16 / 9 / 4, rain 80 / 46 / 20, after-strikes at 0.34, 0.58,
0.86, 1.2, 1.6 s with widths 6.2 down to 3.8) and an explicit end tell. **Escalation is done with rate and window length,
not with louder layers.**

### 3.2 Inside the Verdict (seconds after 4.40)

0.00 trunk, disc flash (0.16 s), shock band (0.22 s), floor star, first side bolt, JagBurst 1, Highlight dark figures;
0.02-0.22 side bolts one by one with foot pop + jag star (+0.03); 0.02 / 0.06 / 0.10 / 0.15 / 0.20 far rays; 0.05 / 0.16
star bursts; 0.07 / 0.14 JagBursts 2 and 3; 0.085 struck characters turn gold; 0.13 / 0.24 belly re-flickers;
0.22-0.26 white core ends; to 0.45 amber cooling; 0.14 / 0.64 / 1.24 gold rain windows; 0.34-1.6 after-strikes; 0.3-1.9
sparkle column; 2.2-2.6 scorch fades; 3.0 charged ground alone.

### 3.3 Easing actually used

| Motion | Curve | Where |
|---|---|---|
| ring snapping shut, shock band to the edge, floor figures burning out | `outQuint` scale 0.72 -> 1 (0.2 s), 0.3 -> 1 (0.22 s), 0.5 -> 1 / 0.6 -> 1 | L479, L747, L607, L732 |
| charged patch creeping out | `outCubic` 0.45 -> 1 over 0.70 s | L550 |
| every clock (mark fill, urge hairline, end drain) | **linear** on purpose: readable as a timer | L555, L653, L1173 |
| the seal | ease-in quadratic `30 - 29.4 u^2` | L1530-1533 |
| leaders | constant speed `HGT / fuse` | L574-579 |
| strike streaks, spikes, debris | speed + drag (12 for spikes, 8 streaks, 3 debris): fast out, hard stop | L625, L825, L940 |
| bolt strokes | hard cuts between three strip shapes at 25 % / 55 %; first frame flash 0.04 s | L216-228 |
| lights | In 0.015-0.02, Hold 0.03-0.05, Out 0.2-0.28 for hits; In 0.5 / 0.75 for build-ups | L638, L1100, L580, L692 |
| `Highlight` | Quad Out (fill), Sine In (outline colour), Quad In (outline out) | L1373-1375 |
| gesture | anticipation `Quint Out` to 0.13, snap `Sine Out` with overshoot to 0.25, settle; wind-up `Quint In` to 4.3; release `Sine Out` on 4.40; follow-through 4.52, settle 4.9, idle 5.7 | L1697-1726 |

### 3.4 Camera feel (and why so little)

- `Cast:_feel()` (L1398-1411), Verdict only, only for a local character within 30 studs of the centre and only at
  `speed >= 1`: `Kit.shake(0.22, 0.3, 20, 0.004)` (0.22 studs, 0.3 s, 20 Hz, roll 0.004 rad per stud, decaying as
  `(1 - t)^2`, VFXKit L1546) and `Kit.flash({ Brightness = 0.1, Tint = core, In = 0.02, Out = 0.1 })`: "a lift, not a
  white screen". No FOV punch, no hit-stop, no camera takeover (a limit in the use card).
- Strikes have no shake at all. The hit's weight comes from the picture: a 0.4 s accelerating fall into it, a dark floor
  under it, a 0.16 s Neon disc, a shock band that stops on the edge, and characters that turn to dark figures.
- The camera lessons that cost rounds were about **what the lens sees**, not about moving it:
  1. "In the player's view the storm is out of frame": a camera 16 back / 5 up / FOV 70 sees nothing above about 23
     degrees, so the storm was lowered (body y 30, skirt y 22.5, belly deck y 23.5) and veils hang to y 9.5 (L317,
     L336-339).
  2. "From inside the zone the frame is white for 0.1 s": camera-facing glows that look right at 60 studs fill the frame
     at 9-14 studs. Fix: per-client distance-picked template, 0.6 of the size, no halos, lower ZOffset.
  3. A side bolt or debris blob landing near the lens washes the frame gold or blots it (+0.25 s / +0.20 s): know where
     your lens is relative to every scripted strike point.
  4. Films: wide 62 studs, caster frame (16 back, 5 up, FOV 70), player at the zone, inside (8.8-14 studs), close 34
     studs on the heart, under the cloud (y 15.5, FOV 112, looking down) for edge checks.

---------------------------------------------------------------------------------------------------------------------

## 4. Colour script

| Phase | Highlights | Mid | Shadow | Notes |
|---|---|---|---|---|
| Call 0-1.0 | core #fff3c2 star, pale thread top | gold #ffb41e thread, hot #ffa300 rule | slateD #1a2333 dark partner behind hand and thread | small and thin |
| Pending | pale ink edge for 0.28 s | hot court line at Alpha 0.3, Emissive 2.5 | slateD band; cloud slate #45597a / slateD at LE -0.7 | quiet: still stoppable |
| Locked | arcs core -> gold at Br 9 inside the cloud | court line hot Emissive 4, amber figure at 78 % transparent | **floor slate disc 80 % transparent**, cloud slate -> storm #5c7196 -> slateL #8fa3c4 | the cloud's light sits behind dark puffs |
| Marks / strikes | core flash, white foot flare | hot edge, fill figure | slate scorch that stays 1.7 s | gold patch on a dark shade disc |
| Urge | core hairline at Emissive 3 | fill teeth at 20 % | **second slate disc fading to 70 % transparency over 1.0 s** | value drops into the hit |
| Seal | hot ring, pale streak tail | fill figure | slateD sheet Alpha 0.7 | |
| Verdict 0-0.26 | **white only in CoreWhite, TrunkCore, flashes, foot jags** | pale -> fill -> hot glows; heart body deep orange #ff9a2e -> #e87c0c at Br 13 (cells clip white, creases stay orange) | slate CoreDark smoke, slateD debris, slate struck figures (frame 0) | white confined to the trunk and the heart |
| Cooling 0.22-0.45 | pale | fill -> hot -> neon #d98200 | scorch slateD | every bolt cools gold -> hot |
| Tail 0.3-3 | sparkle core, motes Br 20-22 | gold rain pale -> gold -> amber #d08a00 | slate thinning cloud, rim smoke slate | |
| Release / cancel | - | - | ash #9aa6b8, slateD | no gold = nothing live |

Rules that kept it from flat or washed out:
- Gold `#ffc234` at Emissive 6+ clips red and green and reads lemon-white (trial measurement, L73-75): gold bodies stay at
  Emissive 2-4, glows use the deeper `hot`, only thin short cores use `core`. Round 1 had to bring flash and strokes
  down because "the Verdict had washed lemon-white".
- A bright additive layer always has a dark partner one ZOffset behind it (shade beam behind each bolt, HandDark,
  LeaderDark, FootDark, CoreDark, ArcsDark, HitCrawlInk, HitLineInk).
- Baked-colour strips at LE 0.3 keep their gold; the same strip at LE 1 goes white. One strip serves every grade by
  tinting the white core (`color` sequence top -> foot).
- A flipbook with grey shading (FIREB) tinted pale at Brightness 3.2 came out **olive mud**; Brightness 20 clipped it to
  white everywhere; deep orange at Brightness 13 / 11 gave cells and creases (record round 3, fault 1).
- A sheet whose frames carry their own soft glow, summed along a floor band at Brightness 5-7, makes a solid white band
  on a daylight floor; at 1.3 the arcs read as arcs (L663 comment, `d6c07_urge.jpg`). A ring texture with its own glow
  (16877946118) fills a floor band solid at Emissive 2 and above: use an own hairline without glow for thin lines.
- Light on a cloud: glows *behind or inside* the cloud sprites with dark puffs in front; a glow placed fully behind the
  deck was invisible, gold cloud sprites in front were flat yellow patches.

---------------------------------------------------------------------------------------------------------------------

## 5. Scale and context rules

### 5.1 Close vs far (measured on this demo)

- **60 studs (wide)**: the heart's drawn body does not read (mottled white mass); bolts, court, cloud silhouette, glints
  of size 2.7-3.8 and the tail read. Glint visibility is decided by size and count, not lifetime: at 60 studs star
  glints of Size 0.5 / 1 / 2 / 4 cover 1.3 / 5.7 / 26.6 / 53.6 % of a 12-stud cell (TRIAL B26); round 1's 100+ glints of
  size 1.9-2.3 did not register; white glints over daylight sky are nearly invisible.
- **34 studs on dark**: the heart body shows cells, creases and a gold edge from +0.07 s.
- **Inside (8.8-14 studs from the heart)**: everything camera-facing and large becomes the whole frame. Use the inside
  template; characters readable on the hit frame, floor from +0.10 to +0.17 s.
- **Player at the zone, default camera**: on `d6d16_fullcast.jpg` the hit frames +0.03 and +0.12 s are still nearly all
  yellow-white from the player camera. Fine for a one-strong-flash ultimate, too much for a long shot of a cutscene.

### 5.2 Scaling the whole effect by s (5x for a boss, 20x for a cinematic)

> **Unmeasured.** The demo was never filmed at 5x or 20x. These rules come from the module's structure and the kit's
> measured tables; treat them as a starting point and check every one on film at the real size.

The module ties every gameplay shape to `RZ / RS / RG / HGT` and every floor decal to `r / frac`; the particle numbers are
absolute. To scale by s with the camera pulled back by s (the same picture):

| Quantity | Rule | Why |
|---|---|---|
| radii, heights, carrier boxes, attachment positions, beam widths, Size curves, Speed, Accel | x s | same picture at s times the distance |
| Life, Delay, Duration, FlipFps, rates of the urge windows, light In / Hold / Out | **unchanged** | timing is what the eye reads; the 0.70 s fuse and 0.02 s bolt stagger are the rhythm |
| Drag | unchanged | drag is per second; with Speed x s the stop distance scales by s |
| Count, Rate | unchanged when Size scales | the same number of shapes on screen; add count only if sizes are NOT scaled |
| Brightness of additive sprites | lower as sprites grow: about 15 up to Size 6, 10 at 6-12, 5 at 12-25, 3 above (VFXKit L213-215) | big additive sprites sum to white |
| Beam `TextureLength` in Wrap mode (veils 24, threads 12-14) | x s | the pattern would compress otherwise |
| Decal `Emissive` | unchanged | strength per pixel, not per area |
| PointLight `Range` (here 8-50) | cannot follow past the engine's maximum of 60 studs | at 5x and above use several lights or rely on additive floor glows (Pool, Afterglow) |
| Glint and sparkle Size | scale with the camera distance, not with the effect | the 60-stud numbers above |
| Shake | scale magnitude with closeness to the camera, never with effect size; 0.22 studs is the gameplay value | |

At 20x a cinematic camera may go *inside* the effect: build the inside version (5.1) for every big soft layer, not only
the heart.

### 5.3 Quality 1 / 2 / 3

Tier 1 keeps primaries, dark supports, the clock, the heart, the trunk, every edge. Tier 2 adds secondary bolts (side
bolts 7-10), halos, most dots, gold rain windows 2-3, belly rim light. Tier 3 only the mist (L1163) and the last two side
bolts. Budget (`Kit.estimate`, peak particles / beams / emitters, q1 / q2 / q3): VERDICT 315 / 42 / 53, 756 / 76 / 135,
1084 / 83 / 145; VHEART 20/2/12, 45/12/18, 60/14/18; LOCKED 157/13/19, 352/17/31, 502/17/31; STRIKE 56/8/12 at q3;
URGE 104/0/14 at q3. Peak +1,927 instances for one cast with props; worst frame 25.5 ms one cast, 30.6 ms five
(busy PC). Quality 1's storm is thin (few belly puffs) and has almost no sparkle: a known gap.

---------------------------------------------------------------------------------------------------------------------

## 6. Revision history distilled (what raised quality, and the lesson)

| Build | Score (lead) | Change | Problem it fixed | Lesson |
|---|---|---|---|---|
| r5 trial | 58 | (skill alone) a gold ring sweep, posts, rod Parts under a `Highlight`, a flat lid of puffs, a flat gold disc | - | "A graphic diagram beside painterly references": correct timing and tells are not a look |
| r0 | | drawn bolts on own strips, six-sector storm cell, Lichtenberg floor, Verdict as trunk + 12 bolts | rods, posts, lid | Hero shapes are drawn textures on beams / sprites, never Parts |
| r1 | | Cylinder emitters replaced by Disc / Surface + radial motion + Accel; halos narrower, flash and strokes dimmer | sideways particles; lemon-white Verdict | Test a new emitter shape with five particles; gold over Emissive 6 goes white |
| r2 | | storm lowered into the player's frame | storm out of frame | Compose for the actual camera; measure its vertical view angle |
| r4 | | warm-up beams | first bolts drawn as solid white rectangles 0.04-0.06 s, seen only on the dark backdrop | Always film additive beams on dark first; light boards hid it for three revisions |
| r5 | | five after-strikes into the charged ground | from +0.3 s only the ground was left | The tail needs events, not just fading layers |
| r6 | **70** | soft white heart, brighter core glow, glints | pair flags DIM, NO HOT CORES, HARD EDGES, NO SPARKLE | |
| 7 | **74** | layered heart white -> pale -> amber cooling 0.22-0.45 s, graded bolts | "no hot heart, every bolt one colour and weight" | Grade repeated elements in tint, width, brightness and life |
| 7 | | cluster glow behind bolts, light pool, own `ring_halo` under hard lines | "hard shapes with no soft light" (contrast 3.51 -> 2.82) | Every hard edge gets a soft light companion |
| 7 | | fewer, larger, longer glints (size to 2.7-3.8), sparkle sheet, wandering motes | no sparkle at 60 studs (tail twinkle 22 -> 37 %) | Size decides whether a glint exists at distance |
| 7 | | gold rain in three thinning windows, late sparkle column, each after-strike a full small strike | picture thin 0.35 s after the hit (cover 32 -> 42 %) | Decay in windows that get sparser, with discrete events |
| 7 | | belly deck y 23.5, veils to y 9.5 | storm out of the player's frame | |
| 7 | | clock line + turning dissolving teeth + arcs + sparks; arcs Br 5-7 -> 1.3 | urge a flat fill ("reduced, not removed") | Summed glow sheets make bands; find the texture's own glow |
| 7 trim | | trunk halo narrower and shorter, heart layers more transparent | white frame from inside | Film from inside before scoring a hit |
| 8 | **76** | drawn heart body (MAINEXP books at Br 13 / 11, deep tint) | "heart is a soft white blob" (**partly**: reads at 34 studs, not at 60) | A drawn body in front of a white glow is swallowed at distance; the body must BE the heart |
| 8 | | foot pops, spike bursts 0 / 0.07 / 0.14, popping stars, far rays, drawn debris | "the first 0.25 s is one held picture" | Stagger 1-6-frame shapes every 1-3 frames through the hit |
| 8 | | VHEART / VHEARTIN by camera distance | white frame from inside | Big soft layers are a per-client, distance-picked template |
| 8 | | `Highlight` dark figure -> gold -> slate, struck-through ink bolt | "hit and no hit look the same" | Put the hit read on the character, in the shadow colour first |
| 8 | | own `hairline_ring`, no glow | urge band a broad glow (**partly**) | Thin lines need textures with no built-in glow |
| 8 | | graded belly glows behind dark puffs; strikes light the belly twice | "belly as flat yellow patches" | Light a volume from inside, never paint it in front |

Failed attempts (and why):
- 29 glints of 2-4 frames on the hit: no change (glints over a held white heart and over sky gain too little).
- Bat-wing spike sheet `JAGBAT`: "white cotton blobs and bird shapes" in daylight: undone.
- Heart body at pale tint Br 3.2: olive mud; at Br 9 in front: cream, white smaller; behind the glow: invisible; at Br 20:
  white everywhere.
- Belly light behind the deck: invisible.
- Urge clock on the reference ring at Emissive 1.4: still a glow band (the texture's own glow).
- First urge arcs at Br 5-7: summed into a white band, worse than before.
- LOVE-SKILL's glint sheet 18450033579: crescents and crossed rings, off-theme; view every frame of a borrowed sheet on
  dark before use.
- Trunk halo 1.1 wide: "a slab across the frame of a player inside the zone".

---------------------------------------------------------------------------------------------------------------------

## 7. Anti-patterns seen in this demo's history

| Looked | Cause | Fix |
|---|---|---|
| Cheap, diagram-like (trial) | rod Parts + `Highlight` outlines as bolts, a ring of posts, a flat gold disc, one size of detail | drawn strips on camera-facing beams; three sizes of detail per phase |
| Flat lid of cloud | one layer of puffs at the top of the zone, out of frame | sectors that drift, a dark heart, rim highlights and wisps, a low belly in frame, glow and arcs inside |
| PNG / white blob | a stack of soft white glows with nothing inside (build 7), and a drawn body *in front of* a big white glow (build 8: still a mottled mass at 60 studs) | not solved here; the record's untried answer: the drawn body as the heart with white confined to a small core, or an own drawn flipbook |
| One held picture | heart held 0.22 s with everything else synchronous | stagger brief shapes every 1-3 frames |
| Too uniform | 12 identical bolts, four in the first 0.03 s | three grades, delays spread over 0.22 s, uneven placement |
| Too symmetric | - | bolts at uneven places, tops at half the foot's x/z, three strip orders, every other bolt shaded |
| Washed out / lemon | additive gold at high Emissive or LE 1 | gold bodies Emissive 2-4, LE 0.3 on baked strips, white only in cores |
| Muddy | grey-shaded flipbook tinted pale at low Brightness | deep tint at high Brightness |
| Flat painted patches | gold cloud sprites in front of the cloud | graded glows behind dark puffs |
| Solid band | glow-carrying sheet summed on the floor | Brightness 1.3, own glow-free hairline |
| Slab | beam strip drawn before its texture loaded | build with texture, preload, warm-up hairlines, dark-backdrop check |
| Whiteout from inside | camera-facing halos sized for 60 studs | inside template; small, transparent, low ZOffset |
| Thin after the hit | only the ground decal left at +0.3 s | after-strikes, rain and sparkle in thinning windows, motes |
| Hit target unreadable | per-target sparkles swallowed by the heart | `Highlight` dark figure first |
| Blob on the lens | debris thrown at a close camera | keep debris paths away from scripted camera positions |

---------------------------------------------------------------------------------------------------------------------

## 8. Reusable recipe (Luau skeleton, the kit API exactly as the module uses it)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

Marks: **[LOOK]** carries the look (keep the ratio when you rescale), **[SAFE]** change freely, **[GAME]** a gameplay
promise.

```lua
local Kit = require(VFXSkill.VFXKit)
local A = require(VFXSkill.VFXAssets)
local function tex(id) return "rbxassetid://" .. id end

local S = 1                                   -- [SAFE] whole-effect scale (section 5.2)
local RZ, HGT = 20 * S, 30 * S                -- [GAME] zone radius, cloud height
local C = { core = "#fff3c2", pale = "#ffe39a", fill = "#ffc528", gold = "#ffb41e", hot = "#ffa300",
	neon = "#d98200", amber = "#d08a00", slateL = "#8fa3c4", slate = "#45597a", slateD = "#1a2333" } -- [SAFE] hue, [LOOK] the value split
local BOLT = { tex(81319443917107), tex(127629943202242), tex(134141722081413), tex(71627011598740) }
local COURT, COURT_F = tex(76840017848211), 0.90  -- [LOOK] fraction = where the drawn line sits
local BAND, BAND_F = A.T.shockwave_ring, 0.82
local FOGSTRIP, SOFTBAND, CUMULUS, CLOUD, GLOW = tex(12251461261), tex(16892512753), tex(619393574), tex(8187308218), tex(5076152048)
local SQUIG, FLARE8, SPIKYA, JAGSTAR = tex(13390196434), tex(107202748597502), tex(87962185594365), tex(15500385775)

local function floorDecal(root, r, frac, y, mesh, decal)  -- edge lands exactly on r
	mesh.Scale = r / frac
	mesh.CFrame = mesh.CFrame or CFrame.new(0, y, 0)
	local m = Kit.mesh(root, "disc_planar", mesh)
	Kit.decal(m, decal)
	return m
end

-- a drawn bolt: shade, halo, three strokes of different strips, a first-frame flash (module L198-230)
local function bolt(r, name, top, foot, w, o)
	o = o or {}
	local d0, dur, order = o.delay or 0, o.dur or 0.2, o.order or { 1, 2, 3 }  -- [LOOK] dur 0.17-0.36, 3 shapes
	local a0 = Kit.attachment(r.PrimaryPart, name .. "Top", CFrame.new(top))
	local a1 = Kit.attachment(r.PrimaryPart, name .. "Foot", CFrame.new(foot))
	local base = { TextureMode = "Stretch", TextureLength = 1, FaceCamera = true, Segments = 1 }
	local function beam(spec) for k, v in pairs(base) do if spec[k] == nil then spec[k] = v end end
		return Kit.beam(r.PrimaryPart, a0, a1, spec) end
	beam({ Name = name .. "Shade", Tier = 2, Texture = FOGSTRIP, Width = w * 1.5, Delay = d0, Duration = dur + 0.08,
		WidthIn = 0.02, WidthOut = 0.14, Transparency = { { 0, 0.55 }, { 1, 0.35 } }, Color = C.slateD, LE = 0, ZOffset = -1.2 })
	beam({ Name = name .. "Halo", Tier = 2, Texture = SOFTBAND, Width = w * 0.5, Delay = d0, Duration = dur * 0.8,
		WidthIn = 0.015, WidthOut = 0.1, Transparency = { { 0, 0.82 }, { 0.5, 0.72 }, { 1, 0.6 } }, Color = C.hot, LE = 1, Brightness = 1.4, ZOffset = -0.4 })
	local cuts = { 0, dur * 0.25, dur * 0.55, dur }                          -- [LOOK] re-strike windows
	for k = 1, 3 do
		beam({ Name = name .. "Stroke" .. k, Tier = o.tier or 1, Texture = BOLT[order[k]], Width = w * (k == 3 and 0.9 or 1),
			Delay = d0 + cuts[k], Duration = cuts[k + 1] - cuts[k], WidthIn = 0.008, WidthOut = k == 3 and dur * 0.3 or 0.012,
			Transparency = k == 3 and 0.25 or 0, Color = (k == 3 and o.cool) or o.color or C.white,
			LE = 0.3, Brightness = (o.bright or 1) * (k == 1 and 1.25 or 1.15), ZOffset = 0.3 })  -- [LOOK] LE 0.3 keeps the baked gold
	end
	beam({ Name = name .. "Flash", Tier = o.tier or 1, Texture = BOLT[order[1]], Width = w, Delay = d0, Duration = 0.04,
		WidthIn = 0.005, WidthOut = 0.02, Transparency = 0.15, Color = o.flash or C.core, LE = 1, Brightness = 1.3, ZOffset = 0.5 })
end

-- the storm body: sectors on a circle facing the tangent, so the whole mass turns (module L254-297)
local function canopy(r, k)
	for i = 1, 6 do
		local a = (i - 1) / 6 * math.pi * 2
		local p = Vector3.new(math.cos(a) * 12 * S, HGT, math.sin(a) * 12 * S)
		local sec = Kit.carrier(r, "Sector" .. i, CFrame.lookAt(p, p + Vector3.new(-math.sin(a), 0, math.cos(a))), Vector3.new(17, 3, 17) * S)
		Kit.emitter(sec, { Name = "Body", Tier = 1, Loop = true, Texture = CUMULUS, Rate = 6.5 * k, Life = { 1.9, 2.5 },
			Size = { { 0, 5.5 * S }, { 0.4, 8.5 * S }, { 1, 10 * S } }, Speed = { 2.2 * S, 3.6 * S }, Direction = "Front",
			Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, RotSpeed = { -8, 8 },
			Transparency = { { 0, 1 }, { 0.22, 0.22 }, { 0.75, 0.3 }, { 1, 1 } },
			Color = { { 0, C.slate }, { 0.5, "#5c7196" }, { 1, C.slateL } }, LE = -0.8, Brightness = 5 })  -- [LOOK] negative LE = dense dark cloud
	end
	local inner = Kit.carrier(r, "Inner", CFrame.new(0, HGT + 0.5 * S, 0), Vector3.new(26, 2, 26) * S)
	Kit.emitter(inner, { Name = "InnerGlow", Tier = 1, Loop = true, Texture = GLOW, Rate = 11, Life = { 0.14, 0.34 },
		Size = { { 0, 9 * S }, { 0.3, 15 * S }, { 1, 11 * S } }, Speed = 0.01, Shape = "Box", ShapeStyle = "Volume",
		Transparency = { { 0, 1 }, { 0.15, 0.35 }, { 0.5, 0.6 }, { 0.65, 0.4 }, { 1, 1 } },   -- [LOOK] the flicker
		Color = { { 0, C.pale }, { 1, C.hot } }, LE = 1, Brightness = 2, ZOffset = 1 })
	Kit.emitter(inner, { Name = "Arcs", Tier = 1, Loop = true, Texture = SQUIG, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 10,
		FlipRandomStart = true, Rate = 22, Life = { 0.25, 0.5 }, Size = { { 0, 10 * S, 2 * S } }, Speed = { 0.5, 1 }, Direction = "Bottom",
		Shape = "Box", ShapeStyle = "Volume", Rotation = { -180, 180 }, Transparency = { { 0, 1 }, { 0.2, 0.05 }, { 0.6, 0.35 }, { 1, 1 } },
		Color = { { 0, C.core }, { 1, C.gold } }, LE = 0.5, Brightness = 9, ZOffset = 3.5 })
end

-- the hit: dark floor already down; Neon footprint, shock band to the edge, trunk + graded staggered side bolts
local function verdict()
	local r = Kit.root("MY-VERDICT")
	Kit.mesh(r, "disc_planar", { Name = "Disc", Tier = 1, Scale = RZ, CFrame = CFrame.new(0, 0.2, 0),
		Material = "Neon", Color = C.neon, Alpha = 0.5, Duration = 0.16, FadeOut = 0.12 })    -- [GAME] edge = RZ
	floorDecal(r, RZ, BAND_F, 0.3, { Name = "Shock", Tier = 1, Duration = 0.22, FadeOut = 0.1, Scale0 = 0.3, Scale1 = 1, Ease = "outQuint" },
		{ Name = "Band", Texture = BAND, Color = C.pale, Emissive = 2.2 })                     -- [LOOK] stops ON the edge
	bolt(r, "Trunk", Vector3.new(1.5, HGT + 3 * S, -1), Vector3.new(0, 0.1, 0), 22 * S, { order = { 2, 1, 3 }, dur = 0.36, bright = 1.35,
		cool = { { 0, C.pale }, { 1, C.fill } } })
	local GRADE = { { C.pale, 1.2, 0.28 }, { C.fill, 1.05, 0.22 }, { C.gold, 0.9, 0.17 } }   -- [LOOK] three grades
	local SIDE = { { -12.5, 5.5, 10, 0.00, 1 }, { 8.5, 12, 5.5, 0.04, 2 }, { 15, -6, 8.5, 0.02, 1 }, { -5, -15.5, 4.5, 0.07, 3 },
		{ 4, 6.5, 7, 0.12, 2 }, { -9.5, -5, 3.8, 0.05, 3 } }  -- [SAFE] positions, [LOOK] uneven + one every ~0.02 s
	for i, s in ipairs(SIDE) do
		local g = GRADE[s[5]]
		local foot = Vector3.new(s[1], 0.1, s[2]) * S
		bolt(r, "Sky" .. i, Vector3.new(foot.X * 0.5, HGT + (i % 3) * S, foot.Z * 0.5), foot, s[3] * S,  -- tops lean into the heart
			{ delay = s[4], dur = g[3], bright = g[2], order = { (i % 4) + 1, ((i + 1) % 4) + 1, ((i + 2) % 4) + 1 },
			color = { { 0, g[1] }, { 0.8, g[1] }, { 1, C.white } }, cool = { { 0, C.gold }, { 1, C.hot } } })
		local f = Kit.attachment(r.PrimaryPart, "Foot" .. i, CFrame.new(foot + Vector3.new(0, 1.2 * S, 0)))
		Kit.emitter(f, { Name = "FootPop" .. i, Tier = 1, Texture = SPIKYA, Flipbook = "4x4", FlipMode = "OneShot", Count = 1, Delay = s[4],
			Life = 0.24, Size = { { 0, s[3] * 0.4 * S }, { 1, s[3] * 0.85 * S } }, Rotation = { -180, 180 },
			Transparency = { { 0, 0 }, { 0.6, 0.2 }, { 1, 1 } }, Color = { { 0, C.core }, { 0.4, C.fill }, { 1, C.hot } }, LE = 0.8, Brightness = 4, ZOffset = 1.8 })
		Kit.emitter(f, { Name = "FootJag" .. i, Tier = 2, Texture = JAGSTAR, Flipbook = "2x2", FlipMode = "Random", FlipFps = 0.1, FlipRandomStart = true,
			Count = 1, Delay = s[4] + 0.03, Life = 0.07, Size = { { 0, s[3] * 0.9 * S }, { 1, s[3] * 0.35 * S } }, Rotation = { -20, 20 },
			Transparency = { { 0, 0 }, { 0.7, 0.1 }, { 1, 1 } }, Color = { { 0, C.white }, { 1, C.fill } }, LE = 1, Brightness = 5, ZOffset = 2.2 })
	end
	Kit.light(Kit.attachment(r.PrimaryPart, "LightLow", CFrame.new(0, 5 * S, 0)),
		{ Name = "VerdictLight", Tier = 1, Color = C.gold, Range = math.min(38 * S, 60), Peak = 3, In = 0.015, Hold = 0.05, Out = 0.28 })
	return r
end
-- Then: the per-client heart template pair (module L852-931), the thinning tail windows (L1028-1098),
-- the Highlight reaction (L1356-1381), the clock (Cast:_at, L1298-1306; Cast:_step, L1535-1547).
```

Notes for the builder: templates are built once (`Fx.build`, stored under `VFXSkill.Effects` with a `Build`
attribute) and played with `Kit.loop` (held stages) and `Kit.spawn` (bursts, with `speed = self.speed * (fuse / left)`
for compressed late events, L1331-1337, L1434). Keep the clock pattern: one `t0`, a sorted event list, `late` arguments
so a late joiner skips one-shots but keeps state.

---------------------------------------------------------------------------------------------------------------------

## 9. For the next effect (a cutscene): what transfers, what does not

Transfers directly:
- **Build the cinematic on a cue clock** (L53-71, `Cast:_at`/`_step`): every beat a named time; camera cuts, effect
  stages and the character's keyed gesture hang off the same times (the gesture's markers `HandUp 0.25`, `CallEnd 1.0`,
  `Verdict 4.4`, L1730). This is the opposite of "a camera that stopped at every key": the camera should be *moving
  through* a beat when the next one starts, the same way phases here overlap.
- **Rhythm**: gather (1 s) -> regular beats (0.70 s) -> acceleration (windows with rising rate, shorter windows) ->
  an accelerating fall into the hit (ease-in) -> one big hit -> decay in sparser windows -> an explicit end. Each
  escalation step is visibly the *same motif* bigger (mark clock -> zone clock).
- **Value plan per shot**: darken the frame before the hit (shade discs, dark sheet, dark cloud), white only in the core
  for 0.2-0.26 s, cool through gold to amber by 0.45 s, slate for what is spent.
- **Per-shot camera checks**: the storm had to be moved into the player's frame and the heart shrunk for an inside lens.
  In a cutscene you know every camera: compose each shot's vertical angle so the hero layer is in frame, and give every
  close shot its own near template of the big soft layers (5.1).
- **Hit weight without shaking the camera**: anticipation in the character (crouch / wind-up 0.13 / 0.3 s, `Quint`
  ease), the seal's ease-in fall, a 0.16 s Neon floor flash, a shock that stops on a line, characters going to dark
  silhouettes on frame 0. This demo uses only a 0.22-stud, 0.3 s shake and a 0.1 colour lift.
- **Debris and stars**: drawn sheets (BLOBS16, JAGSTAR, SPIKYA) thrown hard with drag, not chips and dots only.

Does not transfer:
- The heart. At line-up size it lost to MAINEXP's one drawn fireball. For a close cinematic camera this is worse, not
  better: the camera will sit on it. Make the drawn body the main form (an own flipbook, or the reference book with white
  confined to a small core) and test it at the shot's real distance.
- The colour-inversion / white-frame tricks: not used here; the Hollow Purple brief says the client disliked colour-inversion
  frames on that effect, so treat them as a deliberate, approved exception only.
- Gameplay constraints (no camera takeover, nothing at character height before the hit) are use-card limits of an
  in-game ultimate; a cutscene may break them, but then the inside-template and lens-distance rules matter more.

---------------------------------------------------------------------------------------------------------------------

## 10. Self-review questions (answer from a real-time film, dark backdrop and place daylight, every camera you will use)

1. Is there a single cue table, and does every hit land on its time at speed 1, at 0.25x and after a 0.3 s late start?
2. Does each phase start while the previous one is still moving (no frame where nothing changes between beats)?
3. Is the payoff the same motif as the build-up, bigger (a clock taught small, then shown at full scale)?
4. Does the frame get darker in the 1 s before the hit, and is white confined to the core and gone by +0.26 s?
5. Pause on +0.03 / +0.07 / +0.12 / +0.17 / +0.23 s of a 0.5x film: is every frame different (staggered brief shapes),
   or is it one held picture?
6. Are repeated elements graded (at least three grades of size, tint, brightness, life) and placed unevenly?
7. Is every bolt a drawn strip that changes shape within 0.2 s, with a dark partner, and no Part used as a hero shape?
8. Does the big body (cloud, fireball) read as a volume with three scales, lit from inside, with dark pieces in front of
   its light, from the farthest camera you will use?
9. Does the hero form still read as a drawn shape (not a white mass) at the shot's real distance and in daylight?
10. From the closest / inside camera: is the frame readable (characters on the hit frame, floor by +0.17 s), and does
    nothing land on the lens?
11. Is the edge of every promised area on its stud marker (filmed from a camera under any canopy)?
12. From +0.3 to +2 s: are there discrete events (after-strikes, rain windows, sparkle) that thin out in steps, and an
    explicit end tell?
13. Can a hit and a miss be told apart on the hit frame, inside the brightest moment?
14. On a dark backdrop, first cast of a fresh session: does any beam draw as a solid slab for even one frame?
15. Gold stays gold (no lemon-white) on both backdrops; no floor band summed to a solid colour; no olive flipbooks?
