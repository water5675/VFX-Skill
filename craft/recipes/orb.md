# Recipe: orb (DEMO-ORB "Tidal Core", charging orb objective, BUILD 6)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** 75 / 100 (lead agrees). The client named "the orbs" as the level to reach but has not judged this orb on its own.

**What the demo still lacks (do not treat it as the ceiling):**
- At low and mid charge it reads as a dark glass ball with light inside, where ORB is a lit body with a dark fringe (pair flags OBJECT NOT LIGHT, DIM, NO HOT CORES): the globe darkens 56-79 % of its box where ORB darkens 39-47 %. Beat this (section 9, question 3).
- Small at range at low charge: 30 % of the 26-stud box against ORB's 50 %.

Source of truth: `examples/DemoOrb.luau` (marker `DEMOORB-B6`, LIFECYCLE 2; line numbers below refer to it).
Also read: `examples/DemoOrb.md` (record), `evaluation/scorecards/DEMO-ORB.md` (round 2: 75 / 100, lead
agrees), `categories/energy-orbs.md` (round-2 list), `references/lessons-learned.md` L63, L64, L72.
Boards looked at for this recipe: `lab:captures/demos/DEMO-ORB/d4xs_final_pair_board.jpg` (final beside ORB, 10 and 26
studs, low / mid / full), `d4xa_b5_pair_board.jpg` (BUILD 5 beside ORB, the "before"), `d4x_ba3_release.jpg` and
`d4x_ba3_surge.jpg` (0.25x, b6c above, final b6d below).

Honest status: 75 / 100, not 90. The client named "the orbs" as the level to reach but has not judged this orb on its
own. The lead's one open gap: at low and mid charge it reads as a dark glass ball with light inside, where ORB is a
lit body with a dark fringe (pair flags OBJECT NOT LIGHT, DIM, NO HOT CORES). Build to this recipe's level, then go
past it on that one point (section 7, last rows; section 9, Q3).

---------------------------------------------------------------------------------------------------------------------

## 1. What it is and why it reads high-end

A charge objective that floats 6 studs above an arena floor for tens of seconds: a **glass globe drawn in thin lines
of light that fills with a tide of saturated blue**. Charge 0..1 is the water level. At 1 it releases (climax), or it
is cancelled (quiet drain). The decisions that lift it above a "glow ball":

1. **No mesh, no code-made texture, no billboard hero.** 94 driven layers, all particles / beams / trails on 28 of the
   place's own reference textures (`PT`, l.55-84), each started from a named reference layer's numbers. The globe
   is not a sphere mesh: it is a broken-arc outline (`Rim`) + a crisp thin ring outline (`RimFine`) + five flat
   latitude rings at y = -0.78 / -0.42 / 0 / 0.42 / 0.78 of the radius (l.94-100, 195-210).
2. **A body that cannot bloom white.** The tide and the glass fill are a smoke texture (7216852031) at **negative
   LightEmission with high Brightness** (TideBody LE -1.5 Br 10 `#2f9cff`; GlassFill LE -1.5 Br 6 `#2463ea`): a
   saturated colour that never adds up to white. Around it a navy halo at LE -1 / -4. Inside it a **small white-hot
   core of constant size** (CoreDot Size 1.8 Br 16, CoreStar glint Size 1.2-1.7). Value ladder at every charge:
   white core -> saturated blue body -> navy halo.
3. **State told by structure, never by exposure.** Charge changes rates, how many latitude lines are lit
   (1 / 3 / 5), ring count (1 / 2 / 3), floor seal radius (3.5 -> 6 -> 9), intake streams (2 / 4 / 6), and at 1 an
   orange ring + lens streak. Nothing is multiplied by the charge in Brightness (record, "Brightness against sprite
   size"). This is what killed BUILD 5's white disc at full (white-hot 16.2 % -> 4.8 % at 10 studs).
4. **Three scales in every frame.** Large (halo, smoke body, haze), mid (rings, latitudes, crescents, waterline),
   tiny and crisp (dotted-arc flipbooks, motes Size 0.16 Br 18, sparkles and glints *on the glass surface*, ring
   bead sparks, intake specks). The fine scale is what made it stand beside ORB.
5. **Line work is thin and dim; dots are small and hot.** Ring = 4 quarter-circle beams, a strands ribbon Width 0.42
   Br 0.7 + a ragged hot line Width 0.11 Br 1.9 (l.156-161). Solid lines sit at Br 0.8-3; dotted flipbooks at 8-10;
   sub-0.3-stud specks at 14-18. Brightness belongs to sprite area.
6. **Nothing shares a period.** Ring precession 13.1 / -19.7 / 8.3 deg/s with nutation at 0.071 / 0.053 / 0.089 Hz,
   latitude rings turning at different rates and signs, bob from two unrelated sines (2.31 and 1.37 rad/s), core
   breathe from two more (2.7, 4.3), random flipbook starts, overlapping copies (rate x life ~2-3) for every
   "static" shape so nothing pops.
7. **Events are designed, not pulses.** Summon (spirals + converging streaks + point + pop with back-out overshoot),
   surge (core flare, ring, a lash that snaps across *the local camera's* view in 0.07 s and lands a small hit),
   release (0.34 s inhale dip, hit frame, 17-stud column, floor wave to the channel range, falling glitter),
   cancel (no flash, no orange: the tide drains out of the bottom).
8. **The floor is a designed seal, not a tint.** Navy disc (LE -1) + broken-arc rim at the channel range + turning
   swirl + inward ripple flipbooks + intake beams curving up into the globe's bottom; re-raycast every frame.

---------------------------------------------------------------------------------------------------------------------

## 2. Final layer stack, exact

Conventions (module):
- `fade(peak, hold=0.25)` (l.132-135) = Transparency `{0,1},{0.5-hold,peak},{0.5+hold,peak},{1,1}`. Every looping
  layer is born and dies invisible: `fade(0.05, 0.2)` = `{0,1},{0.3,0.05},{0.7,0.05},{1,1}`.
- `flat(s)` (l.138-142) = `Orientation "VelocityPerpendicular", Direction "Top", Speed 0.01, Locked true`: a sprite
  lying flat in the attachment's XZ plane.
- `own(inst, tier)` (l.125-129): `DTier = tier`, `Tier = 9` (the cue player never touches it; the driver does).
  Tier = lowest quality that keeps the layer. The driver multiplies every rate by `Kit.tierScale = {0.45, 0.7, 1}`
  (l.826) and every scripted `Emit` count too (l.842).
- Particle `Size` = half-width of the quad. A ring texture whose ring sits at fraction `f` of the half-width is
  sized `Size = radius / f` (0.65 for 16877946118, 0.70 for 15269685466 and 13367229656, 0.72 for 139071870446239,
  0.88 for 14850595833). Measure `f` on the contact sheet before sizing anything to anything.
- Constants: `R_TIDE 2.86`, `R_SHELL 3.1` (globe 6.2 studs across), `RINGS` l.101-105, `ORANGE {r 4.7, spin 23}`,
  `THRESH {1/3, 2/3, 1}`, `RELEASE_HIT 0.34`.
- LightInfluence is 0 on every layer (kit default, never set). All emitters here are `Locked = true` unless marked
  "world".
- Colour names: `ink #050a1f` (unused), `navy #0b1c4f`, `deep #1745b0`, `blue #1f6bff`, `cyan #3fe0ff`,
  `ice #c4f7ff`, `white #ffffff`, `orange #ff8a2a`, `orangeW #ffd29a`.

### 2a. Main template `DEMO-ORB` (steady / build phase; the driver sets rates and sizes)

Root PrimaryPart `P`; attachment `Core` at the centre. Rate column = template rate; "driver" = what `step()` sets.

**Dark partner and glass fill (back of the stack)**

| Layer (line) | Texture | Rate / Life | Size | Transparency | Colour | LE / Br | Motion | ZOffset | Tier | Driver |
|---|---|---|---|---|---|---|---|---|---|---|
| DarkHalo (178) | darkGlow 448862775 | 3 / 3 | 5.2 | fade(0, 0.2) | navy | -1 / 0.3 | Rotation 0-360, RotSpeed 100-125 | -1.5 | 1 | rate 3 while glass on; size x shellK (1019-1020) |
| DarkSmoke (181) | darkSmoke 7216852031 | 3 / 1.0 | 2.6 -> 6.2 | fade(0.5, 0.2) | navy | -4 / 0.6 | Rot +-180, RotSpeed +-30 | -1.4 | 2 | rate 3, size x shellK |
| GlassFill (187) | darkSmoke | 2 / 1.2 | R_SHELL/0.78 = 3.97 | fade(0.3) | `#2463ea` | -1.5 / 6 | Rot +-180, RotSpeed +-20 | -0.8 | 1 | rate 2, size x shellK |
| Haze (191) | dot 12386378844 | 2 / 1.4 | 8.5 | fade(0.5) | `#2a6cff` | +1 / 1.2 | none | -2.4 | 2 | rate 2, size x shellK |

Why: the navy halo is the silhouette on a bright sky (ORB "Dark" numbers: LE -1, Br 0.3, rate 3 x life 3). The
fill keeps the empty glass deep blue instead of a black hole (b6c fix). Haze is soft light *behind* the halo to
soften the edge at range (it is barely visible; the scorecard asks for a texture whose core fills its quad).

**The glass: outline and latitude lines**

| Layer (line) | Texture | Rate / Life | Size | Transparency | Colour | LE / Br | Motion | ZOffset | Tier |
|---|---|---|---|---|---|---|---|---|---|
| Rim (195) | ringArcs 14850595833 | 2.2 / 1.0-1.3 | R_SHELL/0.88 = 3.52 | fade(0.05, 0.2) | ice | 1 / 1.0 | Rot +-180, RotSpeed +-40, camera-facing | 0.2 | 1 |
| RimFine (199) | ringThin 16877946118 | 2 / 1 | R_SHELL/0.65 = 4.77 | fade(0.1, 0.2) | cyan | 1 / 0.8 | camera-facing, still | 0.15 | 2 |
| Lat1..5 (204-210) | ringThin / ringBroken / ringArcs / ringBroken / ringThin | 2 / 1 | `R_SHELL*sqrt(1-y^2)/frac` | fade(0.05, 0.2) | blue (template) | 1 / 1.6 (template) | flat; RotSpeed {20,40}, {110,150}, {-40,-20}, {-150,-110}, {20,40} | 0 | 1,2,1,2,1 |

Latitude attachments `LatAt1..5` sit at `y * R_SHELL` (y = -0.78, -0.42, 0, 0.42, 0.78). The driver (l.1000-1018)
moves them with the shell scale and recolours each when it crosses the waterline: **lit** `#8fe6ff` Br 2.8 when
`y*sh <= level + 0.2`, **unlit** `#3d8dff` Br 2.0 (l.655-656). The template's blue Br 1.6 is never shown in play.
The equator uses the arcs texture (ring at 0.88) because a ring with a glow skirt seen edge-on draws a bright bar.

**The tide (primary: the charge level).** Attachments `Tide` and `Surface`, moved every frame (l.968-993).

| Layer (line) | Texture | Rate / Life | Size | Transparency | Colour | LE / Br | Motion | ZOffset | Tier | Driver |
|---|---|---|---|---|---|---|---|---|---|---|
| TideBody (217) | darkSmoke | 3 / 1.0 | R_TIDE/0.78 = 3.67 | fade(0.1, 0.2) | `#2f9cff` | **-1.5 / 10** | Rot +-180, RotSpeed +-25 | -0.6 | 1 | size x rb/R_TIDE |
| TideGlow (220) | dot | 3 / 0.9-1.2 | R_TIDE/0.7 = 4.09 | fade(0.25) | `#1f6bff` | 1 / 2.6 | still | -0.5 | 2 | size x rb/R_TIDE |
| Motes (224) | speck 8030760338 | 20 / 0.5-0.9 | `{0,0},{0.2,0.16},{1,0}` | 0 | ice | 1 / 18 | Speed 1.2-3.2 Top, Spread 70, Drag 1, Shape Sphere Volume | 0.5 | 2 | rate (14 + 30 cs) x thin |
| SurfaceRing (228) | ringSoft 139071870446239 | 3 / 0.8-1.0 | R_TIDE/0.72 | fade(0.05) | cyan | 1 / 3 | flat, RotSpeed 60-90 | 0 | 1 | size x chord a/R_TIDE |
| SurfaceLine (231) | ringArcs | 3 / 0.6-0.8 | R_TIDE/0.88 | fade(0) | ice | 1 / 2.6 | flat, RotSpeed 60-90 | 0 | 1 | same |
| SurfaceRipple (235) | ripple 16877839414 4x4 OneShot | 3 / 0.7-0.9 | 0.4 -> R_TIDE/0.8 | `{0,0.2},{1,1}` | ice | 1 / 2.5 | flat | 0 | 2 | rate 3 x thin |

Tide geometry (l.973-993): `Rt = R_TIDE*tideK*sh`, depth `d = 2*Rt*fill`, waterline `level = -Rt + d`, chord
radius `a = sqrt(Rt^2 - level^2)`, body radius `rb = max(d/2, 0.72a)`, body centre at `-Rt + min(rb, d/2 + 0.25rb)`.
The surface shows only when `a > 0.4 and fill < 0.96` (no waterline when full). Both attachments are tilted by the
slosh and the surface turns at `17 + 10*cs` deg/s.

**The heart and the inner motion** (all on `Core`)

| Layer (line) | Texture | Rate / Life | Size | Transparency | Colour | LE / Br | Motion | ZOffset | Tier | Driver |
|---|---|---|---|---|---|---|---|---|---|---|
| CoreDot (240) | dot | 7 / 0.55-0.75 | 1.8 | fade(0) | `#ffffff` | 1 / **16** | Rot +-180, RotSpeed +-25 | 1.2 | 1 | rate 7(1+flare); size x coreK |
| CoreStar (244) | glint 73245886600206 | 3 / 0.75 | 1.2 -> 1.7 -> 1.2 | fade(0.05, 0.15) | ice | 1 / 6 | Rot +-12, RotSpeed +-20 | 1.3 | 1 | size x coreK |
| Swirl (248) | crescent 12713358087 | 6 / 0.45-0.6 | 1.9 -> 3.0 | `{0,1},{0.3,0},{1,1}` | ice | 1 / 2.4 | VelocityPerpendicular, Speed 0.01, Spread 180, RotSpeed **400-600** | 0.3 | 1 | rate (4 + 8cs)(1+boost); size x sh |
| DotArcs (253) | arcSegs 16877853821 4x4 OneShot | 5 / 1 | 0.6 -> 3.4 | fade(0, 0.2) | cyan | 1 / 10 | VPerp, Spread 180, RotSpeed +-20 | 0.3 | 2 | rate (4 + 6cs)(1+flare) x thin |
| DotRings (258) | dotRings 13712002536 4x4 OneShot @20 fps | 4 / 0.5-0.7 | 0.4 -> 3.4 | `{0,1},{0.2,0},{1,1}` | cyan | 1 / 8 | VPerp, Spread 180 | 0.3 | 2 | same |
| Glare (263) | glare 3052949762 | 0 / 0.75 | 3.2, Squash -0.5 -> 0.5 | fade(0.3, 0.1) | cyan | 1 / 1.0 | none | 1.5 | 1 | rate 2*orangeOn + 2.5*flare, never while dismissing |
| DipRing (267) | ringArcs | 0 (Emit 1 on Dismiss) / 0.3 | **9 -> 1.5** | `{0,1},{0.25,0.1},{1,0}` | ice | 1 / 2.6 | RotSpeed 200-320 | 0.6 | 1 | release inhale |

`coreK = (0.92 + 0.08*cs) * breathe * (1 + 0.7*flare) * coreEnd` (l.1061): the core is nearly the same size at
every charge. Glare is ORB's (Br 20, Size 7.12) cut to Size 3.2 Br 1.0 and shown only at full.

**Sparkle on the glass surface** (carrier `GlassBall`, a 6.2-stud part at the centre, l.272-281)

| Layer | Texture | Rate / Life | Size | Colour | LE / Br | Shape | ZOffset | Tier | Driver |
|---|---|---|---|---|---|---|---|---|---|
| Twinkle | sparkle 89272816038619 4x4 Loop @1 fps, random start | 30 / 0.25-0.55 | `{0,0},{0.3,1.5},{1,0}` | ice | 1 / 8 | Sphere Surface, Speed 0 | 0.4 | 2 | rate (22 + 34cs) x thin; **not scaled by the flare** |
| Glint | glint | 5 / 0.18-0.3 | `{0,0},{0.4,0.65},{1,0}` | white | 1 / 6 | Sphere Surface, Rot +-20 | 0.5 | 2 | rate (4 + 6cs)(1 + 2 flare) x thin |

**Gyro rings and the orange release ring** (`lightRing`, l.148-169; driver `setRing` l.757-789)

Each ring = an invisible carrier with four attachments `Q1..Q4` at 90 deg on a circle of radius r, X along the
tangent; four beams between neighbours with `CurveSize0 = CurveSize1 = 0.5523 * r` (a quarter circle as one cubic).
Per quarter:

| Beam | Texture | Mode / Length / Speed | Width | Segments | LE / Br | Transp. | FaceCamera | ZOffset |
|---|---|---|---|---|---|---|---|---|
| `<name>GlowK` | strands 1246346065 | Wrap / 5 / 1.3 | 0.42 | 12 | 1 / 0.7 | 0.25 | yes | 0 |
| `<name>LineK` | bandRagged 16892471050 | Wrap / 1.6 / 2.2 | 0.11 | 12 | 1 / 1.9 | 0 | yes | 0.05 |

Plus a `Bead` attachment at (0, 0, r) shedding world-space sparks: speck, Life 0.3-0.55, Size 0.3 -> 0,
Transparency 0 -> 0.4, LE 1 Br 14, Speed 0-0.6, Spread 180, `Locked false`, rate `26 * widthK`.
Colours: Ring1-3 glow cyan / line ice; OrangeRing glow orange / line orangeW. Tiers: Ring1 1, Ring2 2, Ring3 2,
OrangeRing 1.

| Ring | r | tilt | precession deg/s | spin deg/s | nutation deg, Hz | phase |
|---|---|---|---|---|---|---|
| 1 | 3.55 | 64 | 13.1 | 47 | 7, 0.071 | 0.3 |
| 2 | 3.9 | 31 | -19.7 | -36 | 9, 0.053 | 2.2 |
| 3 | 4.25 | 79 | 8.3 | 29 | 5, 0.089 | 4.1 |
| Orange | 4.7 | 13 (fixed) | 0.35 rad/s = 20 deg/s | 23 | none | - |

Ring frame (l.1041): `O * (0,-ringDrop,0) * yaw(prec) * pitch(tilt + nut*sin(2*pi*nhz*t + ph)) * yaw(spin)`.
Orange (l.1053): `O * (0, 1.2*lock, 0) * yaw(0.35 t) * pitch(13 deg) * yaw(spin)`; it drops in from 1.2 studs above.
OrangeShed (l.287): spindle 106048361727685, Life 0.35-0.6, Size 0.7 -> 0.15, Speed 2-5, Spread 50, Drag 2,
Accel (0,-6,0), VelocityParallel, orange, LE 1 Br 8, ZOffset 0.2, tier 2; `Emit(2)` from a random point on the
orange ring every 0.08-0.22 s while full (l.1183-1192).

**Crawling arcs and the surge lash** (beams on `P`, attachments moved by the driver)

| Layer (line) | Texture | Mode / Length / Speed | Width0 -> Width1 | Segments | Colour | LE / Br | Transp. | ZOffset | Tier |
|---|---|---|---|---|---|---|---|---|---|
| Arc1-3 (293) | jagged 113721094979137 | Wrap / 2.4 / 3 | 1.0 -> 1.0 | 12 | ice | 1 / 6 | 0 | 0 | 2 |
| Lash (303) | jagged | Wrap / 3 / 6 | 4.4 -> 2.2 | 16 | ice | 1 / 10 | 0 | 0 | 1 |
| LashGlow (306) | strands | Wrap / 4 / 7 | 1.7 -> 0.8 | 16 | cyan | 1 / 2.2 | 0.15 | -0.05 | 1 |
| LashCore (309) | bandRagged | Wrap / 2 / 8 | 0.5 -> 0.22 | 16 | white | 1 / 8 | 0 | 0.1 | 1 |

All FaceCamera. Arcs: both ends on a sphere of radius 3.25 (bias: `y` in -0.75..0.95, fewer below the equator),
2.2-4.4 studs apart; live 0.1-0.24 s; the far end crawls over the shell at 9 studs/s; CurveSize re-rolled +-1.2 at
~18 Hz; next arc after `lerp(0.9,0.12,cs)..lerp(1.8,0.45,cs)` s; arcs on = band count (1 / 2 / 3) (l.1115-1142).

**Floor seal** (carrier `Floor` at the raycast floor point under the orb; sizes authored for seal radius 6, scaled
by `pr/6`; `pr = poolRadius(cs) * poolK * smooth((t-0.45)/0.5)`, poolRadius 3.5 -> 6 at 0.5 -> 9 at 1, l.624-627)

| Layer (line) | Texture | Rate / Life | Size | Transparency | Colour | LE / Br | Motion | ZOffset | Tier |
|---|---|---|---|---|---|---|---|---|---|
| FloorShade (319) | darkGlow | 1.3 / 2 | 6/0.7 = 8.57 | fade(0.6, 0.2) | deep | -1 / 0.3 | flat, RotSpeed 10-20 | 0 | 1 |
| FloorRim (324) | ringArcs | 3 / 1 | 6/0.88 | fade(0.05, 0.2) | cyan | 1 / 0.9 | flat, RotSpeed 25-40 | 0 | 1 |
| FloorSwirl (328) | swirl 13367229656 | 4 / 0.8-1.0 | 6.86 -> 3.0 (closes in) | fade(0.3, 0.2) | cyan | 1 / 1.0 | flat, RotSpeed 160-220 | 0 | 1 |
| PoolLight (332) | PointLight at +1.3 | - | Range pr*1.05 + 1 | - | cyan | Br (0.2 + 0.15cs + 0.5 flare) x lightK | - | - | 2 |
| FloorRipple (336), world | ripple 4x4 OneShot | 2 / 1.1 | **7.5 -> 1.2 (inward)** | `{0,1},{0.2,0.1},{1,0.3}` | ice | 1 / 1.6 | VPerp Top, Speed 0.01, `Locked false` | 0.05 | 2 |
| Stream1-6 (340) | wavy 107728113301604 beam floor -> globe bottom | Wrap / 4 / **-1.4** | 0.55 -> 0.22 | `{0,1},{0.15,0.25},{0.85,0.15},{1,0.6}` | cyan | 1 / 1.4 | 16 segments, FaceCamera | 0 | 2 |

Attachment heights: `PoolPoint` +0.08, `RipplePoint` +0.14, `LightPoint` +1.3. Driver rates: FloorShade 1.3,
FloorRim 3, FloorSwirl `(2.5 + 2.5cs)(1+boost)`, FloorRipple `(1.2 + 1.6cs)` (x2.5 during the release dip).
Streams (l.1091-1113): count 2 / 4 / 6 by band, foot at `0.92*pr` on the floor at angle
`(i-1)*60deg (+0.35 rad on even) + t*(11 + 6cs) deg/s`, top at radius 1.2 under the globe (`-0.93*R_SHELL*sh`),
0.9 rad further round (a swirl), `CurveSize0 = 0.35 * height`, `CurveSize1 = 1.6`, width eased in over 0.35 s.

**Intake specks** (carrier `SpeckBox` 15 x 9.6 x 15, l.350-354, tier 3, world space): speck, Sphere Surface Inward,
Life 1.0-1.2, Speed 3.4-4.2, Size `{0,0},{0.2,0.2},{0.85,0.15},{1,0}`, Transparency `{0,1},{0.2,0},{1,0.2}`, ice,
LE 1 Br 14, `Locked false`; rate `4 + 14cs`, 40 during the release dip.

**Summon spirals** (3 carriers, l.357-364, tier 2): trail between attachments +-0.22, bandSoft 16892512753,
Life 0.22, Width `{0,1.6},{1,0.1}`, Transparency 0 -> 1, ice, LE 1 Br 5, FaceCamera.

### 2b. One-shots (all spawned with `Kit.spawn`, layers start on the spawn frame unless `Delay`)

`glow(att, over)` (l.370-375) defaults: softGlow 16879789169, Count 1, Life 0.25, Size 4 -> 8, Transparency
0.3 -> 1, cyan, LE 1, Br 2.5, ZOffset 2.

**Anticipation / summon `-SUMMON`** (l.378-402), welded to the root:

| Layer | Delay | Texture | Count / Life | Size | Other |
|---|---|---|---|---|---|
| Streaks | 0 | spindle, box 15 x 9.6 x 15, Sphere Surface Inward | 18 / 0.38-0.44 | 1.3 -> 0.7 | Speed 15-18, VelocityParallel, T `{0,1},{0.25,0},{0.85,0.1},{1,1}`, cyan Br 8 |
| Point | 0.36 | star 13903581452 | 1 / 0.3 | `{0,0},{0.4,3.4},{1,0.8}` | ice Br 8, ZOffset 4 |
| PointDot | 0.36 | dot | 1 / 0.2 | 1 -> 3 | white Br 10, ZOffset 4 |
| PopFlash | 0.48 | softGlow (glow) | 1 / 0.2 | 4 -> 9 | ice Br 2.5, T 0.3 -> 1 |
| PopRing | 0.48 | shock 133650067075481 | 1 / 0.3 | 3.5 -> 7.4 | cyan Br 6, T 0 -> 1 |
| PopSparkle | 0.48 | sparkle 4x4 Loop | 16 / 0.3-0.6 | `{0,0},{0.3,2.4},{1,0}` | Speed 4-10, Spread 180, Drag 3, Br 10 |
| PopLight | 0.48 | PointLight | - | Range 12 | Peak 1.2, In 0.04, Out 0.3 |

**Surge `-SURGE`** (l.404-423), welded: SurgeFlash (glow, Life 0.18, Size 1.4 -> 3, Br 1.4, T 0.4 -> 1);
SurgeStar (star, Life 0.25, Size `{0,1.2},{0.3,3.4},{1,1.6}`, Rot +-20, Br 6, ZOffset 3); SurgeRing (ringThin,
Life 0.36, Size 4.6 -> 9.5, T 0.2 -> 1, cyan Br 1.6); SurgeArcs (ringArcs, Life 0.42, Size 3.6 -> 8, RotSpeed
120-200, ice Br 2.2); SurgeSparkle (sparkle, Count 10, Life 0.25-0.5, Speed 5-12, Drag 4, peak Size 1.4, Br 10);
SurgeLight (Range 11, Peak 0.9, In 0.03, Out 0.3).

**Lash hit `-LASHHIT`** (l.426-446), at the lash's end: HitDark (darkGlow, LE -1 Br 0.3, navy, Life 0.4, Size
1.6 -> 2.8, ZOffset -0.3); HitStar (star, Life 0.22, Size `{0,1},{0.25,3},{1,1}`, Br 8); HitRing (ringThin, Life 0.3,
Size `{0,0.6},{0.4,2.0},{1,2.6}`, cyan Br 6); HitSparks (spindle, 12, Life 0.3-0.5, Size 1.0 -> 0.2, Speed 8-15,
Spread 180, Drag 3, Accel (0,-14,0), VelocityParallel, **orange** Br 10); HitSpecks (speck, 14, Life 0.35-0.7,
Size 0.22 -> 0, Speed 3-9, Drag 2, Accel (0,-10,0), ice Br 14); HitLight (Range 6, Peak 0.8, In 0.02, Out 0.2).

**Peak / release `-RELEASE`** (l.451-518), spawned on the hit frame at the orb's centre; `Floor` attachment moved
to the floor point + 0.12:

| Layer | Texture | Count / Life | Size | Transparency | Colour / LE / Br | Motion |
|---|---|---|---|---|---|---|
| ReleaseFlash | softGlow | 1 / **0.12** | 5 -> 11 | `{0,0},{0.6,0.2},{1,1}` | white / 1 / 4 | ZOffset 2 |
| Star | star | 1 / 0.32 | `{0,3},{0.25,12},{1,5}` | `{0,0},{0.5,0.1},{1,1}` | ice / 1 / 8 | Rot +-15, ZOffset 3 |
| Burst | starburst 16892247104 | 1 / 0.3 | 3 -> 9 | 0 -> 1 | ice / 1 / 6 | Rot +-180, ZOffset 2 |
| ShockRing | shock | 1 / 0.4 | `{0,3.5},{0.4,9},{1,11.5}` | `{0,0},{0.5,0.5},{1,1}` | cyan / 1 / 6 | |
| Jet | spindle | 30 / 0.3-0.55 | 2.4 -> 0.3 | `{0,0},{0.7,0.1},{1,1}` | ice / 1 / 9 | Speed **44-84** Top, Spread 8, Drag 3.2, VelocityParallel |
| JetColumn (beam c -> +17) | wavy | Duration 0.36 | Width 3.6 -> 0.9, WidthIn 0.04, WidthOut 0.26 | `{0,0.1},{0.7,0.3},{1,1}` | cyan / 1 / 3 | Wrap 6, TextureSpeed -5, 8 seg |
| JetLine (beam) | bandRagged | Duration 0.3 | 0.7 -> 0.2, In 0.03, Out 0.22 | `{0,0},{0.8,0.2},{1,1}` | white / 1 / 5 | Wrap 3, TextureSpeed -9, ZOffset 0.1 |
| JetGlow (at +5) | softGlow | 2 / 0.45 | 3 -> 5, Squash 1.6 -> 2.4 | 0.35 -> 1 | blue / 1 / 2 | ZOffset 0 |
| Sparks | spindle | 34 / 0.5-0.85 | 1.6 -> 0.3 | 0 | **orange** / 1 / 10 | Speed 14-26, Spread 180, Drag 3, Accel (0,-12,0), VPar |
| Shards | shards 16010698693 4x4 Random | 16 / 0.3-0.5 | 1.2 -> 0.3 | 0 | cyan / 1 / 6 | Speed 18-28, Drag 4, RotSpeed +-300 |
| Glitter | speck | **70** / 0.8-1.5 | `{0,0.26},{0.7,0.2},{1,0}` | 0 | ice / 1 / 14 | Speed 5-20, Spread 180, Drag 2.4, Accel (0,-9,0) |
| Afterglow | sparkle 4x4 Loop | 26 / 0.5-1.2 | `{0,0},{0.3,2.6},{1,0}` | 0 | ice / 1 / 10 | Speed 2-9, Drag 3 |
| DarkCloud | darkSmoke | 3 / 0.9-1.1 | 3 -> 6.5 | **`{0,1},{0.2,0.45},{0.5,0.6},{1,1}`** (late) | navy / **-3** / 0.6 | RotSpeed +-30, ZOffset -1 |
| WaveRim (floor, flat) | ringThin | 2 / 0.42-0.55 | `{0,3},{0.35,11.5},{1,15.4}` | `{0,0},{0.6,0.15},{1,1}` | ice / 1 / 7 | world |
| WaveFoam (floor, flat) | ripple 4x4 | 4 / 0.5-0.85 | `{0,1.5},{0.4,8},{1,11.5}` | 0 -> 0.6 | cyan / 1 / 6 | world |
| WaveOrange (floor, flat) | shock | 1 / 0.45 | `{0,4},{0.4,10},{1,12.5}` | 0 -> 1 | **orange** / 1 / 6 | world |
| WaveShade (floor, flat) | darkSmoke | 2 / 1.0-1.3 | `{0,4},{0.3,10},{1,12}` | `{0,1},{0.2,0.35},{0.6,0.55},{1,1}` | deep / -2 / 2.2 | world (wet floor) |
| Spray (floor) | speck, Disc | 40 / 0.4-0.8 | 0.24 -> 0 | 0 | ice / 1 / 14 | Speed 14-24 Top, Spread 80, Drag 3, Accel (0,-16,0) |
| ReleaseLight | PointLight | - | Range 14 | - | ice, Peak 2.2, In 0.03, Out 0.5 | |

Note the shape of the sizes: every expanding ring jumps most of its size in the first 35-40 % of its life
(`{0.35, 11.5}` of 15.4; `{0.4, 9}` of 11.5) and then creeps: fast-out without an easing function, built into the
NumberSequence.

**Residue / cancel `-CANCEL`** (l.521-545): Puff (puff 8187308218, 6, Life 0.7-0.9, Size 2.6 -> 5.2, Speed 1-2
Bottom, Spread 40, T `{0,0.1},{0.5,0.35},{1,1}`, navy, LE -0.5, Br 2, ZOffset 0.5); Drain (spindle at y -2.7, 22,
Life 0.26-0.3, Size 1.2 -> 0.7, Speed 3-5 Bottom, Spread 18, Accel (0,-26,0), VPar, cyan Br 7, T 0 -> 0.5);
DimSparks (speck, 14, Life 0.3-0.5, Speed 2-5 Bottom, Spread 70, Drag 2, Accel (0,-12,0), **blue** Br 8); Splash on
the floor (ripple 4x4, Delay 0.3, 3, Life 0.5-0.7, Size 1 -> 4.5, cyan Br 5, flat). No flash, no orange, no light.

---------------------------------------------------------------------------------------------------------------------

## 3. Timing and motion curves

Easing functions used (l.615-627): `smooth(x) = x^2 (3 - 2x)` (clamped smoothstep); `backOut(u)` with s = 2.2
(overshoot ~8 %); exponential approach `x += (target - x) * (1 - exp(-dt / tau))`; linear ease
`x += (want - x) * clamp(dt / 0.3)`. **No camera shake, no FOV punch, no hit-stop** anywhere in the module (an
objective that many players watch from 10-120 studs; the "hit-stop" role is played by the release dip).

| Event | t (s) | What happens | Curve / numbers |
|---|---|---|---|
| Summon start | 0 | `-SUMMON` spawned; spirals start | spiral radius `7(1-u)^1.2 + 0.15`, angle `th0 + 2.6 pi u^0.8`, height `y0 (1-u)`, u = t / 0.48 (l.1196-1207) |
| Streaks converge | 0-0.44 | 18 spindles at 15-18 studs/s from the 15 x 9.6 x 15 box | |
| Core appears | 0.36-0.40 | star point + dot; core layers on at t > 0.4 | |
| Pop | 0.46-0.76 | shell scale `smooth((t-0.46)/0.05) * backOut((t-0.46)/0.3)` = 0 -> 1.08 -> 1 | PopFlash / Ring / Sparkle at 0.48 |
| Rings lock on | 0.57 / 0.64 / 0.71 | ring i wanted at t > 0.5 + 0.07 i (if i <= band) | ease dt/0.3; while locking: radius x (1 + 0.4 lock), spin x (1 + 5 lock), lock = (1 - o)^2 |
| Tide fills | from 0.55, 0.45 s | `tidePop` ramp, fill = cs x smooth(tidePop) | |
| Floor seal grows | 0.45-0.95 | `smooth((t-0.45)/0.5)` | |
| Charge follows input | always | tau 0.2 s | snaps when within 1e-3 |
| Threshold crossed (1/3, 2/3, 1) | any | `Surge()` | not before t = 0.7 |
| Surge | +0 | boost = flare = 1; clampK = 1 if orange on | decay tau: boost 0.55, flare 0.3, clampK 0.35 |
| Lash out | +0 -> +0.07 | end point lerps from the shell (r 3.1) to 7-8.5 studs, linear | across the camera view, alternating side, pitch -6..26 deg |
| Lash hit | +0.07 | `-LASHHIT` at the end point | |
| Lash thins | +0.07 -> +0.45 | Width0 x (1 - u^2), Width1 x (1 - u), u over 0.38 s | CurveSize re-rolled +-2.2 at ~22 Hz, same on all 3 beams |
| Full warning | while at 1 | surge every 2.0-3.2 s (random), shed sparks every 0.08-0.22 s | orange ring on when cs >= 0.985 and target >= 0.98; eases in over 0.3 s from 1.2 studs above |
| Release dip | 0 -> 0.34 | rings radius x (1 - 0.42 s), spin x (1 + 5 u^2), shell x (1 - 0.4 s), tide x (1 - 0.4 s), sparkle rates x (1 - s), light x (1 - 0.8 s), seal x (1 - 0.7 s), core x (1 - 0.35 s); DipRing 9 -> 1.5 in 0.3 s; floor ripples x2.5 and specks 40 / s drawn inward | u = td / 0.34, s = smooth(u) |
| Hit frame | 0.34 | every emitter disabled **and cleared**, beams off, lights 0, `-RELEASE` spawned in the same step, orb destroyed | the frame is exact: nothing of the orb survives into the burst |
| Release peak | +0 to +0.12 | flash 0.12 s; star peaks at +0.08 (0.25 of 0.32) | |
| Column | +0 to +0.36 | beam width in 0.04 s, out 0.26 s | jet spindles 44-84 studs/s, Drag 3.2 |
| Wave | +0 to +0.55 | crest to 11.5 at 35 % of life, then 15.4 | foam, orange break ring to 12.5 |
| Follow-through | to ~+1.3 | glitter falls (Accel -9), afterglow sparkles, dark cloud fades in at 20 % of its life | |
| Cancel | 0 -> 0.62 | fill x (1 - smooth(td/0.35)); shell folds 0.22-0.55; tide 0.25-0.55; rings radius x (1 - 0.45 smooth u), drop 2u^2 studs, spin to 0; core off at 0.15; sparkle off by 0.2; seal and light gone by 0.4 | u = td / 0.5; splash lands at +0.3; puff gone by 0.9 |

Continuous motion (the "alive" part, l.864-876, 1058, 969):
- Bob: `0.14 sin(2.31 t) + 0.07 sin(1.37 t + 1.1)` studs.
- Core breathe: `1 + 0.07 sin(2.7 t) + 0.04 sin(4.3 t + 1.1)`.
- Slosh when carried: target tilt `-acc * 0.018 - vel * 0.02` (horizontal), capped 0.35 rad, followed at rate 5/s;
  velocity smoothed at 8/s. The tide and its waterline tilt; locked layers follow rigidly; specks, floor ripples
  and bead sparks are world space and lag.
- Seal turn `16 + 14cs` deg/s x (1 + boost); stream sweep `11 + 6cs` deg/s; tide turn `17 + 10cs` deg/s.
- Swirl crescents spin 400-600 deg/s (the fastest thing; ORB "Lines" numbers) against latitude rings at 20-150 deg/s
  and gyro rings at 29-47 deg/s: three speed classes.

---------------------------------------------------------------------------------------------------------------------

## 4. Colour script

| Value band | Hex | Where | Blend |
|---|---|---|---|
| Highlight (white-hot) | `#ffffff` | CoreDot (Br 16), Glint, LashCore, JetLine, ReleaseFlash, PointDot | additive, small area only |
| Upper highlight | ice `#c4f7ff` | Rim, CoreStar, Swirl, SurfaceLine, SurfaceRipple, Motes, Twinkle, ring lines, specks, glitter, Star | additive, thin or tiny |
| Lit line | `#8fe6ff` (Br 2.8) | latitude lines under the waterline | additive |
| Mid-high | cyan `#3fe0ff` | RimFine, SurfaceRing, DotArcs, DotRings, Glare, ring ribbons, floor rim / swirl, streams, ShockRing | additive |
| Unlit line | `#3d8dff` (Br 2.0) | latitude lines above the waterline | additive |
| Body (mid) | `#2f9cff` TideBody, `#2463ea` GlassFill | the tide and the empty glass | **negative LE (-1.5), Br 10 / 6** |
| Soft light | `#1f6bff` TideGlow, `#2a6cff` Haze, blue JetGlow | inner glow, haze behind the halo | additive, low Br (2.6 / 1.2 / 2) |
| Shadow | navy `#0b1c4f`, deep `#1745b0` | DarkHalo, DarkSmoke, FloorShade, HitDark, DarkCloud, WaveShade, Puff | negative LE (-1 to -4), Br 0.3-2.2 |
| Accent (one) | orange `#ff8a2a`, `#ffd29a` | orange ring (full only), shed sparks, lash-hit sparks, release sparks, WaveOrange | additive |

By phase: low / mid = blue body, cyan / ice lines, navy halo, no orange. Full = the same plus the orange ring, its
shed sparks and the cyan lens streak. Surge = more ice and white (star, glints) for 0.3-0.5 s, body unchanged.
Release = white flash 0.12 s, then ice and cyan rings with orange sparks and an orange floor break ring, then a navy
cloud and deep wet floor as the last thing seen. Cancel = navy and plain blue only (failure has no warm colour and
no white).

What keeps it from looking flat or washed out:
1. The body is negative LE, so it adds saturation, not light. Every white pixel comes from a small sprite.
2. Brightness is set per sprite area (record's table): <= 0.3 studs Br 14-18; 0.6-1.8 Br 6-16; thin lines 2-4
   studs Br 0.8-3; dotted flipbooks 8-10 (low coverage); soft 4+ stud glows 1.2-2.6.
3. Hue steps within one family (ice -> cyan -> blue -> navy) plus exactly one complementary accent that means
   something (orange = about to release / it hit).
4. The halo is navy, not black: on a bright sky it frames the globe; it never reads as a hole as long as the glass
   fill and tide sit inside it.
5. During a surge only the core star, dotted arcs and glints scale with the flare (l.1028, 1062, 1066-1067); the
   sparkle layer does not (it hid the halo for 0.3 s in b6c).

Open colour gap (scorecard): the globe darkens 56-79 % of its box where ORB darkens 39-47 %; average gain -6 to -20
where ORB is about 0. Too much navy for the lit area inside it at low and mid.

---------------------------------------------------------------------------------------------------------------------

## 5. Scale and context rules

Measured reads (record, `d4xw_final_distance.jpg`, `d4xx_final_use.jpg`):
- 10 studs: latitude lines, crescents, dotted arcs, sparkles on the glass, ring beads all read.
- 26-40 studs: white core in a blue body in a navy halo, rings, the floor seal; latitude count still readable.
- 80-120 studs: halo + body + core + rings; states told apart by ring count, body and the orange ring; low vs mid
  tide difference small, ring count carries it.
- Footprint: globe 6.2 studs, rings to 8.5, orange ring 9.4, seal radius 3.5-9 (the assumed channel range), release
  column 17 high, floor wave stops at 15.4 / 12.5 (the range). "The payoff's size goes up, not out": a gameplay
  radius limits the floor, height is free.
- Fit beside a fighting rig: does not cover a rig standing 8.5 studs beside it.

Quality (1 / 2 / 3): every rate x `Kit.tierScale = {0.45, 0.7, 1}`.
- Quality 1 keeps (tier 1): DarkHalo, GlassFill, Rim, Lat1/3/5, TideBody, SurfaceRing, SurfaceLine, CoreDot,
  CoreStar, Swirl, Glare, DipRing, Ring1, OrangeRing, Lash x3, FloorShade, FloorRim, FloorSwirl. That is the whole
  read (halo, fill, tide, core, outline, three latitudes, one ring, orange ring, seal, lash).
- Quality 2 adds DarkSmoke, Haze, RimFine, Lat2/4, TideGlow, Motes, SurfaceRipple, DotArcs, DotRings, Twinkle,
  Glint, Ring2/3, OrangeShed, Arc1-3, PoolLight, FloorRipple, Streams, Spirals.
- Quality 3 adds the intake Specks.
- Measured steady cost at charge 1 (`Demo.estimate`): q1 16 emitters / 16 beams / 36 particles; q2 30 / 40 / 152;
  q3 31 / 38 / 239 + 1 light. Charge 0, q3: 24 / 10 / 90. With 9 orbs alive p95 36.6 ms against 25.2 baseline.

Scaling to 5x or 20x (derived from the module's structure and the Brightness-vs-size rule; **not filmed**):
- Everything geometric is in studs keyed to `R_SHELL`: multiply `R_TIDE`, `R_SHELL`, `RINGS[].r`, `ORANGE.r`,
  `poolRadius`, every Size keypoint, beam Width, attachment position, CurveSize, lash length, Speed, Accel and the
  spawn box by the factor k. Drag is per second: keep it (the spread then scales with Speed).
- **Additive Brightness must come down as sprites grow** (pack medians: ~15 up to Size 6, 10 at 6-12, 5 at 12-25,
  3 above). At 5x the core dot becomes Size 9: drop Br 16 -> ~10; the 3.5-stud rims become 17.6: Br 1.0 is already
  low, keep. Negative-LE bodies keep their LE / Br.
- **Do not scale the fine scale up with it.** Motes, specks, glitter and sparkles must stay small on screen; at 5x
  keep their Size near 1-2x and raise their rate by roughly the surface ratio (k^2) within budget, or the big orb
  loses its filigree and turns into a smooth glow (the BUILD 5 failure).
- Overlapping-copy rates (rate x life ~2-3 for halo, rims, latitudes, tide) do not change with scale.
- Slow the big motions: a 20x globe spinning at 600 deg/s reads as a strobe; scale RotSpeed of large sprites by
  about 1 / sqrt(k) and lengthen lifetimes of large shapes, keep the tiny layers fast.
- For a cinematic, the release column and wave can grow with the shot; the 0.34 s dip should lengthen with the
  camera distance and the shot length (an inhale must be seen), but keep the hit frame exact.

---------------------------------------------------------------------------------------------------------------------

## 6. Revision history distilled

Round 1 (BUILD 2-5, provisional 67):

| Rev | Problem seen | Change | Lesson (one line) |
|---|---|---|---|
| 1 (B2 -> B4) | tide level weak at 80 studs, orange ring a hairline at 40 | shell / rim dimmer, tide brighter, orange band wider | the state carrier must win the value contest at range |
| 2 (B3 -> B4) | surge lash a hairline; release sparks and cancel puff invisible; summon offset | lash, sparks, puff, drain bigger; place the root before welding the summon | size one-shots for the far camera; place first, weld second |
| 3 (B5) | lead: "an opaque toy object, code-made textures" beside ORB (`d4e_full_close_10` vs `b12_close_steady`) | every particle and beam layer moved to the place's textures with ORB's numbers; dark partner added; opaque meshes replaced by light | materials and rendering language first, design behaviour on top (L63) |
| 4-7 (B5) | ring bands too wide, waterline vague, disc texture off-centre | ring widths down, DarkCore, a waterline line, the off-centre disc 7922645282 removed, sparkle motes, wider lash, rings capped above the floor | check a texture's centring before rotating it; measure ring fractions |

Round 2 (BUILD 6, 75):

| Step | Problem seen (board) | Change | Lesson |
|---|---|---|---|
| step 1 | BUILD 5 beside ORB in one recording (`d4xa_b5_pair_board.jpg`): smooth glow, **white tube rings**, a **white disc at full**, no fine scale; flags STILL, NO SPARKLE, DIM, NO HOT CORES. "The odd one out for finish, not as a kind of thing" | test before changing | film it beside the reference first; the concept survived, the finish did not |
| b6a | the above | rebuilt with no mesh and no own map: latitude lines, negative-LE tide, small white core, thin ring beams, sparkle layers, designed floor seal, lash with a hit, dip-and-release with a column | a full re-materialisation beats incremental polish |
| b6b | over-corrected: **black hole** globe, 72-81 % of the box darkened (`d4xd`); floor arcs noisy; release small | lighter tide colour, glass fill, floor arcs removed, seal lines thinner, wave and column larger | too many dark layers make a black ball; the dark partner frames, it does not fill |
| b6c | glass fill invisible (it was additive); hard edges at 26 (contrast 6.5 vs ORB 3.1); a clean floor ring read as a **"hula hoop"** | fill to negative LE + Br 6; Haze behind the halo; equator on the arcs texture; floor ring back to broken arcs; orange ring tilted 13 deg and wider | an additive soft glow cannot fill a body; broken arcs read as a seal, a clean ring as a toy |
| method fix | an emitter outside the camera view holds no particles; halo (life 3 s) takes 1-3 s to rebuild after a cut, 4x at 0.25x (`d4x_cull_check.jpg`) | every subject on screen 2-3 s before a judged frame | two rounds were steered by half-built frames (L72) |
| b6d (final) | the surge's sparkle burst hid the halo for 0.3 s (`d4xr`) | Twinkle no longer scales with the flare; SurgeSparkle smaller | a burst that scales a body-covering layer erases the silhouette |

Other single fixes recorded in code comments:
- Glass ring with a glow skirt (16877946118) seen edge-on = a bright bar; 14850595833 stays a line (l.97, record).
- A level orange ring seen from eye height = a bar through the core; tilted 13 deg on a slow precession (l.1052).
- Floor: the aura's smoke disc 7216852031 showed cloud blotches on the light floor; the clean ring 16877946118 became
  a thick white band at seal size; both replaced (l.317-326).
- Release dark cloud showed as a dark ring under the flash; faded in late, `{0,1},{0.2,0.45}` (l.493).
- ORB's Glare (Size 7.12, Br 20) and Circle1 (Br 30) were cut to Size 3.2 Br 1.0 and Br 10: reference numbers are a
  start, then fitted to this composition's coverage.
- BUILD 5's soft-band ring ribbons read as white tubes; now a dim strands ribbon Width 0.42 Br 0.7 (l.154-155).
- Lash direction is chosen per client from its camera (side-on to whoever looks), alternating sides; a lash pointing
  away from the camera was invisible in round 1.
- Failed attempt that stayed failed: catalogue ids as SurfaceAppearance ColorMap (18824145778, 107728113301604,
  16892471050) gave opaque untextured balls (L64); the mesh shells were dropped instead.

Lead's verdict (round 2): "BUILD 6 is the shipped orb for now." One gap: lighten the body at low and mid (less
black, more lit line work) and DIM, OBJECT NOT LIGHT and SMALL should move together; keep full charge as it is.

---------------------------------------------------------------------------------------------------------------------

## 7. Anti-patterns seen in this demo's history

| Looked like | Cause | Fix used |
|---|---|---|
| Opaque toy gyroscope (B4) | mesh bowl, thick ring bands, 13 code-made textures | particles / beams on the place's textures; rings as 4 beams (dim ribbon + hot thin line) |
| White disc at full (B5, 16.2 % white-hot) | additive body whose Brightness / rate grew with the charge | negative-LE body; constant small white core; charge adds structure, not exposure |
| White tubes for rings | soft band texture at width ~0.4+ with high Br | strands ribbon Br 0.7 + ragged line Width 0.11 Br 1.9 |
| Smooth glow, no fine scale ("PNG" look) | only large soft sprites | dotted-arc flipbooks, crescents at 400-600 deg/s, sparkles and glints on a sphere surface, motes, bead sparks |
| Black ball / black hole (b6a, 72-81 % darker) | too many stacked negative-LE layers, empty glass | glass fill (neg LE, Br 6, mid blue), lighter tide colour; still the open gap at low / mid |
| Invisible fill | additive soft glow (16879789169 / 12386378844) as a body: small core in a big quad | smoke texture at negative LE with high Brightness |
| Bright bar through the globe | flat ring with glow skirt edge-on; level ring at eye height | arcs texture for the equator; tilt the orange ring 13 deg |
| Hula hoop on the floor | clean thin ring at seal size | broken arcs + navy disc + swirl + inward ripples |
| Flat cyan floor tint (B5) | one additive disc | designed seal; dark disc under light lines |
| Blotchy floor | smoke texture laid flat on a light floor | the smooth dark glow texture 448862775 |
| Halo erased during surge | sparkle rate x (1 + flare) | only small hot layers scale with the flare |
| Dark ring under the release flash | negative-LE cloud at full opacity from frame 0 | fade it in from 20 % of its life |
| Visible loop / breathing | equal lifetimes, one size pulse | unrelated periods everywhere; no global pulse |
| Popping static shapes | one long-lived particle per shape | rate x life ~2-3 with symmetric fades held at the top |
| Hairline lash / pointing away | fixed direction, thin beam | lash chosen across the camera view, Width 4.4 -> 2.2, a hit at its end |
| Judged half-built | subject not on screen before the frame | 2-3 s warm-up in view |
| Still too dark beside ORB (final, open) | body dark relative to its lit area | lead: add a lighter negative-LE layer or dense additive line layer across the whole globe until the box gains instead of darkens; widen the halo at full |
| Small at range at low charge (open) | low state covers 30 % of the 26-stud box vs ORB 50 % | wider halo or seal at low (scorecard) |

---------------------------------------------------------------------------------------------------------------------

## 8. Reusable recipe (Luau skeleton)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

Uses the kit exactly as the module does. `[LOOK]` = carries the look, change only with a reason and a pair shot;
`[SAFE]` = re-colour / re-scale / retune freely. Builds the core of the orb (halo, fill, outline, latitudes, tide,
core, inner motion, sparkle shell, rings, floor seal) and a minimal driver; summon / surge / release one-shots copy
section 2b.

```lua
local Kit = require(game.ReplicatedStorage.VFXSkill.VFXKit)

local PT = { -- the place's textures (keep the families; swap within a family only after a contact-sheet check)
	darkGlow = "rbxassetid://448862775", darkSmoke = "rbxassetid://7216852031", dot = "rbxassetid://12386378844",
	speck = "rbxassetid://8030760338", ringThin = "rbxassetid://16877946118", ringBroken = "rbxassetid://15269685466",
	ringArcs = "rbxassetid://14850595833", ringSoft = "rbxassetid://139071870446239", arcSegs = "rbxassetid://16877853821",
	dotRings = "rbxassetid://13712002536", ripple = "rbxassetid://16877839414", swirl = "rbxassetid://13367229656",
	crescent = "rbxassetid://12713358087", glint = "rbxassetid://73245886600206", sparkle = "rbxassetid://89272816038619",
	strands = "rbxassetid://1246346065", bandRagged = "rbxassetid://16892471050",
}
-- [SAFE] palette: keep the ladder white > ice > cyan > body > navy, one accent
local C = { navy = "#0b1c4f", deep = "#1745b0", body = "#2f9cff", fill = "#2463ea", blue = "#1f6bff",
	cyan = "#3fe0ff", ice = "#c4f7ff", white = "#ffffff", accent = "#ff8a2a", accentW = "#ffd29a" }
local R = 3.1 -- [SAFE] globe radius; every size below is a ratio of it (sprite fractions: [LOOK])

local function fade(peak, hold) hold = hold or 0.25
	return { { 0, 1 }, { 0.5 - hold, peak }, { 0.5 + hold, peak }, { 1, 1 } } end -- [LOOK] born and dies invisible
local function flat(s) s.Orientation, s.Direction, s.Speed = "VelocityPerpendicular", "Top", 0.01
	if s.Locked == nil then s.Locked = true end return s end
local function own(i, tier) i:SetAttribute("DTier", tier) i:SetAttribute("Tier", 9) return i end

local function lightRing(fx, name, tier, glowC, lineC)
	local car = own(Kit.carrier(fx, name, CFrame.identity, Vector3.new(0.2, 0.2, 0.2)), tier)
	local a = {} for k = 1, 4 do a[k] = Kit.attachment(car, "Q" .. k) end
	for k = 1, 4 do
		own(Kit.beam(car, a[k], a[k % 4 + 1], { Name = name .. "Glow" .. k, Texture = PT.strands, TextureLength = 5,
			TextureSpeed = 1.3, Width = 0.42, Segments = 12, Color = glowC, LE = 1, Brightness = 0.7, -- [LOOK] dim ribbon
			Transparency = 0.25, FaceCamera = true }), tier)
		own(Kit.beam(car, a[k], a[k % 4 + 1], { Name = name .. "Line" .. k, Texture = PT.bandRagged, TextureLength = 1.6,
			TextureSpeed = 2.2, Width = 0.11, Segments = 12, Color = lineC, LE = 1, Brightness = 1.9, -- [LOOK] thin hot line
			FaceCamera = true, ZOffset = 0.05 }), tier)
	end
	own(Kit.emitter(Kit.attachment(car, "Bead"), { Name = name .. "Bead", Texture = PT.speck, Rate = 0, Life = { 0.3, 0.55 },
		Size = { { 0, 0.3 }, { 1, 0 } }, Transparency = { { 0, 0 }, { 1, 0.4 } }, Color = lineC, LE = 1, Brightness = 14,
		Speed = { 0, 0.6 }, Spread = 180, Locked = false }), tier)
	return car
end
-- place a ring (call every frame): attachments on the circle, quarter-circle curves
local function placeRing(car, cf, r)
	car.CFrame = cf
	for k = 1, 4 do
		local phi = (k - 1) * math.pi / 2
		local p = Vector3.new(math.cos(phi) * r, 0, math.sin(phi) * r)
		car["Q" .. k].CFrame = CFrame.fromMatrix(p, Vector3.new(-math.sin(phi), 0, math.cos(phi)), Vector3.yAxis)
	end
	for _, b in ipairs(car:GetChildren()) do
		if b:IsA("Beam") then b.CurveSize0, b.CurveSize1 = 0.5523 * r, 0.5523 * r end
	end
end

local function build(key)
	local fx = Kit.root(key, CFrame.identity)
	local P = fx.PrimaryPart
	local core = Kit.attachment(P, "Core")
	-- dark partner + fill [LOOK: negative LE; the fill keeps the glass from going black]
	own(Kit.emitter(core, { Name = "DarkHalo", Texture = PT.darkGlow, Rate = 3, Life = 3, Size = R * 1.68, Rotation = { 0, 360 },
		RotSpeed = { 100, 125 }, Transparency = fade(0, 0.2), Color = C.navy, LE = -1, Brightness = 0.3, Locked = true, ZOffset = -1.5 }), 1)
	own(Kit.emitter(core, { Name = "GlassFill", Texture = PT.darkSmoke, Rate = 2, Life = 1.2, Size = R / 0.78,
		Rotation = { -180, 180 }, RotSpeed = { -20, 20 }, Transparency = fade(0.3), Color = C.fill, LE = -1.5, Brightness = 6,
		Locked = true, ZOffset = -0.8 }), 1)
	-- outline: broken arcs + crisp ring, sized radius / fraction
	own(Kit.emitter(core, { Name = "Rim", Texture = PT.ringArcs, Rate = 2.2, Life = { 1, 1.3 }, Size = R / 0.88,
		Rotation = { -180, 180 }, RotSpeed = { -40, 40 }, Transparency = fade(0.05, 0.2), Color = C.ice, LE = 1, Brightness = 1.0,
		Locked = true, ZOffset = 0.2 }), 1)
	-- latitudes [LOOK: 5 flat rings, different textures and turn rates; equator on ringArcs]
	for i, la in ipairs({ { -0.78, "ringThin", 0.65, { 20, 40 } }, { -0.42, "ringBroken", 0.70, { 110, 150 } },
		{ 0, "ringArcs", 0.88, { -40, -20 } }, { 0.42, "ringBroken", 0.70, { -150, -110 } }, { 0.78, "ringThin", 0.65, { 20, 40 } } }) do
		local att = Kit.attachment(P, "LatAt" .. i, CFrame.new(0, la[1] * R, 0))
		own(Kit.emitter(att, flat({ Name = "Lat" .. i, Texture = PT[la[2]], Rate = 2, Life = 1, Size = R * math.sqrt(1 - la[1] ^ 2) / la[3],
			Rotation = { -180, 180 }, RotSpeed = la[4], Transparency = fade(0.05, 0.2), Color = "#3d8dff", LE = 1, Brightness = 2.0 })), i % 2 == 1 and 1 or 2)
	end
	-- the state body [LOOK: smoke at LE -1.5, Br 10: saturated, cannot bloom]
	local tide = Kit.attachment(P, "Tide")
	own(Kit.emitter(tide, { Name = "TideBody", Texture = PT.darkSmoke, Rate = 3, Life = 1, Size = R * 0.92 / 0.78,
		Rotation = { -180, 180 }, RotSpeed = { -25, 25 }, Transparency = fade(0.1, 0.2), Color = C.body, LE = -1.5, Brightness = 10,
		Locked = true, ZOffset = -0.6 }), 1)
	own(Kit.emitter(tide, { Name = "Motes", Texture = PT.speck, Rate = 20, Life = { 0.5, 0.9 }, Size = { { 0, 0 }, { 0.2, 0.16 }, { 1, 0 } },
		Speed = { 1.2, 3.2 }, Spread = 70, Direction = "Top", Drag = 1, Color = C.ice, LE = 1, Brightness = 18, Locked = true,
		ZOffset = 0.5, Shape = "Sphere", ShapeStyle = "Volume" }), 2)
	local surf = Kit.attachment(P, "Surface")
	own(Kit.emitter(surf, flat({ Name = "SurfaceLine", Texture = PT.ringArcs, Rate = 3, Life = { 0.6, 0.8 }, Size = R * 0.92 / 0.88,
		Rotation = { -180, 180 }, RotSpeed = { 60, 90 }, Transparency = fade(0), Color = C.ice, LE = 1, Brightness = 2.6 })), 1)
	-- the heart [LOOK: small, white, constant size]
	own(Kit.emitter(core, { Name = "CoreDot", Texture = PT.dot, Rate = 7, Life = { 0.55, 0.75 }, Size = R * 0.58,
		Rotation = { -180, 180 }, RotSpeed = { -25, 25 }, Transparency = fade(0), Color = C.white, LE = 1, Brightness = 16,
		Locked = true, ZOffset = 1.2 }), 1)
	own(Kit.emitter(core, { Name = "CoreStar", Texture = PT.glint, Rate = 3, Life = 0.75, Size = { { 0, 1.2 }, { 0.5, 1.7 }, { 1, 1.2 } },
		Rotation = { -12, 12 }, RotSpeed = { -20, 20 }, Transparency = fade(0.05, 0.15), Color = C.ice, LE = 1, Brightness = 6,
		Locked = true, ZOffset = 1.3 }), 1)
	-- inner motion and fine scale [LOOK: crescents 400-600 deg/s; dotted flipbooks in random planes]
	own(Kit.emitter(core, { Name = "Swirl", Texture = PT.crescent, Rate = 6, Life = { 0.45, 0.6 }, Size = { { 0, 1.9 }, { 1, 3.0 } },
		Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Rotation = { -180, 180 }, RotSpeed = { 400, 600 },
		Transparency = { { 0, 1 }, { 0.3, 0 }, { 1, 1 } }, Color = C.ice, LE = 1, Brightness = 2.4, Locked = true, ZOffset = 0.3 }), 1)
	own(Kit.emitter(core, { Name = "DotArcs", Texture = PT.arcSegs, Flipbook = "4x4", FlipMode = "OneShot", Rate = 5, Life = 1,
		Size = { { 0, 0.6 }, { 1, 3.4 } }, Orientation = "VelocityPerpendicular", Speed = 0.01, Spread = 180, Rotation = { -180, 180 },
		RotSpeed = { -20, 20 }, Transparency = fade(0, 0.2), Color = C.cyan, LE = 1, Brightness = 10, Locked = true, ZOffset = 0.3 }), 2)
	-- sparkle ON the glass surface [LOOK: Sphere Surface carrier the size of the globe]
	local ball = own(Kit.carrier(fx, "GlassBall", CFrame.identity, Vector3.one * 2 * R), 2)
	own(Kit.emitter(ball, { Name = "Twinkle", Texture = PT.sparkle, Flipbook = "4x4", FlipMode = "Loop", FlipFps = 1,
		FlipRandomStart = true, Shape = "Sphere", ShapeStyle = "Surface", Rate = 30, Life = { 0.25, 0.55 },
		Size = { { 0, 0 }, { 0.3, 1.5 }, { 1, 0 } }, Speed = 0, Rotation = { -180, 180 }, Color = C.ice, LE = 1, Brightness = 8,
		Locked = true, ZOffset = 0.4 }), 2)
	-- rings [SAFE: count, radii 1.15-1.37 R, tilts; LOOK: unrelated precession / nutation]
	for i = 1, 3 do lightRing(fx, "Ring" .. i, i == 1 and 1 or 2, C.cyan, C.ice) end
	lightRing(fx, "AccentRing", 1, C.accent, C.accentW)
	-- floor seal [LOOK: dark disc under light lines; SAFE: radius = the gameplay radius]
	local floor = own(Kit.carrier(fx, "Floor", CFrame.new(0, -6, 0), Vector3.new(0.2, 0.2, 0.2)), 1)
	local pool = Kit.attachment(floor, "PoolPoint", CFrame.new(0, 0.08, 0))
	own(Kit.emitter(pool, flat({ Name = "FloorShade", Texture = PT.darkGlow, Rate = 1.3, Life = 2, Size = 6 / 0.7,
		Rotation = { -180, 180 }, RotSpeed = { 10, 20 }, Transparency = fade(0.6, 0.2), Color = C.deep, LE = -1, Brightness = 0.3 })), 1)
	own(Kit.emitter(pool, flat({ Name = "FloorRim", Texture = PT.ringArcs, Rate = 3, Life = 1, Size = 6 / 0.88,
		Rotation = { -180, 180 }, RotSpeed = { 25, 40 }, Transparency = fade(0.05, 0.2), Color = C.cyan, LE = 1, Brightness = 0.9 })), 1)
	own(Kit.emitter(pool, flat({ Name = "FloorSwirl", Texture = PT.swirl, Rate = 4, Life = { 0.8, 1 },
		Size = { { 0, 6 * 0.8 / 0.7 }, { 1, 6 * 0.35 / 0.7 } }, Rotation = { -180, 180 }, RotSpeed = { 160, 220 },
		Transparency = fade(0.3, 0.2), Color = C.cyan, LE = 1, Brightness = 1.0 })), 1)
	return fx
end

-- minimal driver: per frame, rates x tierScale, state by structure (DemoOrb.start l.853-1214 is the full version)
local RINGS = { { r = 3.55, tilt = 64, prec = 13.1, spin = 47, nut = 7, nhz = 0.071, ph = 0.3 },
	{ r = 3.9, tilt = 31, prec = -19.7, spin = -36, nut = 9, nhz = 0.053, ph = 2.2 },
	{ r = 4.25, tilt = 79, prec = 8.3, spin = 29, nut = 5, nhz = 0.089, ph = 4.1 } } -- [LOOK: no shared period]
local function drive(inst, quality, getCharge, baseCF)
	local E = {} for _, d in ipairs(inst:GetDescendants()) do
		if d:IsA("ParticleEmitter") then E[d.Name] = d d.Enabled = false
		elseif d:IsA("Beam") then d.Enabled = false end end
	local function rate(n, r) local e = E[n] if not e or (e:GetAttribute("DTier") or 1) > quality then return end
		r *= Kit.tierScale[quality] e.Enabled = r > 0.001 if r > 0.001 then e.Rate = r end end
	local t, cs, spin = 0, 0, { 0, 0, 0 }
	return game:GetService("RunService").RenderStepped:Connect(function(dt)
		t += dt
		cs += (getCharge() - cs) * (1 - math.exp(-dt / 0.2)) -- [SAFE] smoothing tau
		local O = baseCF * CFrame.new(0, 0.14 * math.sin(t * 2.31) + 0.07 * math.sin(t * 1.37 + 1.1), 0)
		inst.PrimaryPart.CFrame = O
		inst.GlassBall.CFrame = O
		local band = 1 + (cs >= 1 / 3 and 1 or 0) + (cs >= 2 / 3 and 1 or 0)
		for _, n in ipairs({ "DarkHalo", "GlassFill", "Rim", "TideBody", "SurfaceLine", "CoreStar" }) do
			rate(n, ({ DarkHalo = 3, GlassFill = 2, Rim = 2.2, TideBody = 3, SurfaceLine = 3, CoreStar = 3 })[n]) end
		rate("CoreDot", 7)
		rate("Motes", 14 + 30 * cs) rate("Twinkle", 22 + 34 * cs)        -- [SAFE] the "more" of a fuller state
		rate("DotArcs", 4 + 6 * cs) rate("Swirl", 4 + 8 * cs)
		for i = 1, 5 do rate("Lat" .. i, 2) end -- recolour lit (#8fe6ff Br 2.8) / unlit (#3d8dff Br 2.0) by the waterline
		for i, rg in ipairs(RINGS) do
			local car = inst["Ring" .. i]
			local on = i <= band and (i == 1 or quality >= 2)
			for _, b in ipairs(car:GetChildren()) do if b:IsA("Beam") then b.Enabled = on end end
			if on then
				spin[i] += dt * math.rad(rg.spin)
				placeRing(car, O * CFrame.Angles(0, math.rad(rg.ph * 57.3 + rg.prec * t), 0)
					* CFrame.Angles(math.rad(rg.tilt + rg.nut * math.sin(t * rg.nhz * 2 * math.pi + rg.ph)), 0, 0)
					* CFrame.Angles(0, spin[i], 0), rg.r)
			end
		end
		-- tide: move "Tide" / "Surface" to the fill level and scale TideBody by the filled depth (l.973-993)
		-- floor: raycast down, put inst.Floor there, scale the seal by poolRadius(cs) / 6 (l.1072-1081)
	end)
end
```

What is [LOOK] in one list: negative-LE smoke body with Br 6-10; navy LE -1 halo at Br 0.3, rate 3 x life 3;
constant small white core (Size ~0.58 R, Br 16) + glint star; ring = dim strands ribbon + thin ragged hot line;
sprite sizes as radius / ring fraction; symmetric fades held at the top; overlapping copies (rate x life 2-3);
dotted flipbooks at Br 8-10; specks <= 0.3 studs at Br 14-18; crescents at 400-600 deg/s; sparkles on a sphere
surface; unrelated periods; floor dark disc under light lines; one accent colour only at the climax state.
What is [SAFE]: hue family (via the palette, keeping the value ladder), radius, ring count and radii, which state
lights how many lines, seal radius = gameplay range, rate ramps against charge, the smoothing time.

---------------------------------------------------------------------------------------------------------------------

## 9. Self-review questions (answer yes / no from a real-time film, subject on screen 2-3 s first)

1. Beside the nearest place reference in one recording at 10 and 26 studs, is ours **not** the odd one out for
   finish (same family: white core, saturated body, dark fringe, crisp line work, sparkle)?
2. At full charge / the strongest state, is the white-hot area a small core and not a disc (white-hot % at 10 studs
   near the reference's, ~5-12 %), with the dark halo still visible on a bright sky?
3. At the weakest state, does the body read as **lit** (the box gains light on average, not a black ball with light
   inside)? This is the one check the demo itself fails; beat it.
4. Are there three scales in every frame: large soft (halo, body), mid lines (rings, latitudes, crescents), tiny
   crisp (dots, specks, sparkles, glints) — and can you name the texture of each?
5. Is every "static" shape built from overlapping copies (no pop, no blink), and in a 15 s idle is there no visible
   common period (no breathing of the whole)?
6. Can a viewer at 40 and 120 studs tell each state apart by **structure** (ring count, lit lines, seal size,
   accent ring) with the value range unchanged?
7. Seen edge-on and from eye height, does no flat ring draw a bright bar through the core?
8. Does the floor contact read as a designed seal (dark disc under light lines that move) and not a flat tint, a
   blotchy cloud or a hula hoop?
9. Does every event have anticipation and follow-through: summon converges then pops with overshoot; release has a
   visible inhale (~0.3 s) before an exact hit frame where nothing of the steady orb survives; glitter / dark cloud
   carry ~1 s after?
10. Is the climax a size class above the repeated event (column, shock ring ~2x the globe, floor wave to the
    gameplay range) and does it stay inside the gameplay radius on the floor?
11. During a surge / flare, does the silhouette (halo) stay visible, i.e. only small hot layers scale with the flare?
12. Does the failure ending look different from success at a glance (no flash, no accent colour, it drains down)?
13. When carried, do rigid layers hold shape while world-space specks and ripples lag, and does the body slosh?
14. Is the directional event (lash) seen side-on from the viewer's camera and does it land a hit?
15. At quality 1, is the whole read still there (halo, fill, body, core, outline, one ring, accent ring, seal)?
