# Recipe: projectile (DEMO-PROJECTILE "Glacier Lance", rooting ice skill shot, BUILD 17)

> **How to use this recipe.** Read `craft/README.md` first. Then start the new effect's layer table from the numbers
> and textures below and change three things for the new use: **re-colour** (move the whole value ladder together,
> keep its spacing), **re-scale** (through the parameters section 5 names, never by hand per layer) and
> **re-compose** (a new motif, timing and reactions for the new job). Shipping this stack renamed or recoloured is a
> prohibited shortcut (`SKILL.md` section 6).
>
> Paths are relative to the package root. `lab:` paths are files of the lab that built the demos; they are not
> shipped. "Lines" / "L123" are lines of the module named in the source line. **Untested** = never run or filmed in
> this form. **Unmeasured** = derived from the module and the kit, not filmed at that size.

**Status:** 75 / 100 (builder, lead-confirmed). One of the three demos the client named as the level to reach ("the orbs, slash, projectiles").

**What the demo still lacks (do not treat it as the ceiling):**
- At the references' distance the hit stays SMALL, SHORT, HARD EDGES, NO HOT CORES (0.4 % near-white against 1.2-1.6 %); no fine inner line work in the shell.
- Glints leave the ring by a few studs only (twinkle 27-30 against 48-54).
- On a dark map the flight is still a small blue-white dot with a short streak at 56 studs; the dark blade that makes it findable on a pale floor flags DIM / OBJECT, NOT LIGHT beside FIREBALL (a stated trade-off).
- Three long frames (49-71 ms) at contact +0.4 to +0.6 s, unexplained; 302 live instances per shot.

Source of every number: `examples/DemoProjectile.luau` (BUILD 17, LIFECYCLE 2; "L123" = line 123 of that file).
Record: `examples/DemoProjectile.md`. Scorecard: `evaluation/scorecards/DEMO-PROJECTILE.md` (75 / 100 by
the builder, lead-confirmed; target 90 not reached). Boards looked at for this recipe: `lab:captures/demos/DEMO-PROJECTILE/
d5tv_lineup_final_dark.jpg`, `d5t_fault1_flight_light.jpg`, `d5to_b17_hits_board.jpg`. The client named "the orbs, slash,
projectiles" as the level a new effect must reach; this is the "projectiles" one.

Use (binding, L66-80): cooldown 6 s, range 90 studs, 60 studs/s (90 studs = 1.5 s, dodgeable), root 1.2 s inside a
7-stud radius, tell 0.2 s, cracks at +0.88 s. Seen by the caster from behind (15-25 studs), by the target head-on,
by everyone else side-on up to ~100 studs. Default stage shot flies 47.5 studs = 0.79 s.

---------------------------------------------------------------------------------------------------------------------

## 1. What it is and why it reads high-end

A charge-flight-hit-hold-break effect with FIVE separate pictures that share one palette: a frost gather at the hand,
a lance of light with a designed head, a 2-3 frame angular flash out of a dark frame, a crown of lit crystal on a
7-stud ring that counts down, and a break on the root's last frame. The decisions that carry the level:

1. **Every phase is its own template, spawned on a real event** (TELL, LAUNCH, BODY, DIP, BURST, ROOT, SURFACE, STUB,
   FIZZLE, WAKE; L929-957). Nothing is one big emitter stack; the hit is spawned by the swept-ray `onHit` on the
   contact frame, and a DARK frame (DIP) is spawned one frame earlier from a 2.1-stud look-ahead ray (L1184-1193).
2. **The flying head is built ACROSS the travel line, not only along it.** Head-on (the target's view) a thin lance is
   a dot, so the head has a saturated blue face disc (FrontFace, LE -1), a crisp shade-blue rim on the hit width
   (FrontRim), a turning spike corona, a spiked bow ring every 0.18 s, and three crystal fins that roll with the shot
   (L302-318, L342-376). The white is SMALL (TipStar 0.95, TipCore 0.8) and sits in the middle of blue.
3. **Light with a coloured body and a dark twin.** Additive white cores (Brightness 12-30) are tiny; the colour mass is
   alpha-blended deep blue (`LE = 0` or negative `LE = -1 / -0.5`) so it stays blue on a pale floor; every bright layer
   has a darker partner drawn behind it (`shade` #1c3a9a for soft matter, `ink` #0a102b for crisp shapes).
4. **The wake is one closed tapered shape plus a hard-edged dark blade**, not a hairline: WakeBody (soft, deep blue,
   3.8 studs wide), WakeCore (hot line inside), WakeWisp (ragged edge), WakeDark (`trail_tapered_toon_v`, Stretch,
   constant width: the TEXTURE gives the taper; L384-420). That blade is what makes the shot findable on a pale floor.
5. **The hit is a volume of light AND an object that lasts.** Burst = white flash (0.055-0.07 s) inside a larger blue
   snowflake star and a shade-blue jagged burst; then turning cloud mass, a nova shell that opens to the root radius
   in ~0.1 s, 90 sparkle dots that drift out to ~13 studs, lingering star glints to 1.8 s (L511-624). The crystal
   crown (UV-mapped meshes with own textures) carries the hold.
6. **Gameplay drawn honestly and alive.** Shock ring lands on the 7-stud line (ring texture line measured at 0.87 of the
   half-width, L141), rim shimmers for the whole root, a noose ring closes from 6.5 to 1.3 studs over 1.1 s and
   brightens, cracks whiten at +0.88 s, the break fires at exactly +1.2 s (L640-693, L800-831). The hold always has
   something moving (glints, dust, rolling ground mist, climbing streaks, shackles creeping in at eye height).
7. **Motion is snap-and-hold with overshoot**: stakes up in 6 % of their life with 14 % overshoot, settled by 14 %, then
   held (`glStake`, L145-154); pieces hold full size for 35 % of life then shrink as x² while falling with gravity 46
   (`glFall`, L155-159). Eruption is ordered centre-outward (clamps 0.004 s, mid 0.04, crown 0.08-0.12).
8. **Designed per viewer**: open toward the caster, tallest behind the target; an upright needle of light (Pillar) for
   the caster 45-90 studs away; an eye-height cue (shackles + halo) for the rooted player; chunks born OUTSIDE the
   rooted player's view and thrown outward only; a floor spot under the tip that gives lane and distance.

---------------------------------------------------------------------------------------------------------------------

## 2. Final layer stack, exact

Conventions. `E` = `Kit.emitter` (L165). Kit defaults when a key is absent (VFXKit.luau L217-267): LightInfluence 0
(no layer here sets LI), Transparency 0, Speed 0, Direction "Top", Orientation "FacingCamera", not Locked, Brightness 1,
LE 0, ZOffset 0. Size values are as written in code (the kit documents particle Size as the half-width). Curves are
written `a -> b@t -> c` (keypoints at time fractions). "t2/t3" = Tier 2/3 (fires at quality >= 2 / only at 3); no mark
= Tier 1. Palette `C` (L137): pale #b0d1ff, mid #719cff, deep #3271ff, navy #252f59, ink #0a102b, hot #dcebff,
shade #1c3a9a. Texture names are module keys `TX.*` (L97-131), ids below.

Texture ids used (L83-131, kit strips from `assets/asset_ids.json`):
spindle 16879840263, teardrop 15268229875, hit2 10198439352 (4x4), darkBurst 127136593142768, ringBroken 15269685466,
ringCrisp 133650067075481, ringSoft 88437270828540, ringThin 139071870446239, fringe 12402897209, snowStar 16504055084
(2x2), glint 7922645282, flare4 15615341722, dot 17334135713, smokeA 16867447521 (4x4), smokeB 16867387523 (4x4),
puff 96092264894202, trailWisp 12823611043, spec 16879789169 (soft glow), wind 120150903567427, spikeRing 16892247104,
streakDot 124005197513236, trailFlame 16892453445, star4 13903581452, rays4 17391818367, burstCore 7216852934,
shards 16010698693 (4x4), swirlB 104922764134050 (4x4), arcs 13622252312 (8x8), smokeRoll 138231890129613 (4x4),
chunk 85403020583447 (2x2), swoosh 92176991886542 (4x4). Kit strips: `trail_soft_v` 119510624181363,
`trail_tapered_toon_v` 124480285398384. Own: crystal strip 70592925900339 (mask 72178956792182), cracked
130333839598095 (mask 121848093427324), cluster x4 78749381557559 (mask 99992684788936), cracked x4 96958537610713
(mask 125147602808752), crack star 134026415224156 (mask 105675419888362). Meshes (mesh kit v3): `crystal_lance`,
`crystal_shard`, `crystal_spike`, `crystal_cluster`, `disc_planar`. NOT used: 11448304274 (drawn off-centre).

Crystal surface helper `crystal()` (L172-189): `Kit.mesh` + `Kit.surface{Texture, Mask, Emissive, EmissiveTint}`;
normal Emissive 2.4 tint #93c2ff, cracked 3.8 tint #e6f1ff (per-call overrides below). Material: kit default Neon
under a SurfaceAppearance.

### 2.1 ANTICIPATION: TELL (0 to 0.2 s, welded at `hand.CFrame * (0,-0.75,0)`, L238-257, spawned L1069-1077)

| Layer | Inst / tex | Count / rate | Life | Size | Transp | Colour, LE, Br, Z | Motion | Timing |
|---|---|---|---|---|---|---|---|---|
| GatherStreaks L242 | PE on 4.2-stud cube carrier, streakDot | Rate 120, Duration 0.15 | 0.12-0.16 | 0.12 -> 0.42@0.6 -> 0.1 | 0.5 -> 0@0.5 -> 0.2 | mid -> pale, LE 1, Br 8 | Speed 12-15, Sphere Surface **Inward**, VelocityParallel | 0-0.15 |
| GatherRing L246 | ringBroken, Locked | Count 1 | 0.2 | 1.9 -> 0.25 (closes) | 0.6 -> 0.1@0.6 -> 0 | mid, LE 1, Br 6 | Rot 0-360, RotSpeed 420 | 0-0.2 |
| GatherCore L249 | spec, Locked | 1 | 0.22 | 0.15 -> 0.75@0.8 -> 0.95 (grows) | 0.5 -> 0@0.6 -> 0 | deep -> pale, LE 1, Br 12, Z 0.5 | - | 0-0.22 |
| GatherDark L252 | spec, Locked | 1 | 0.2 | 0.5 -> 1.5 | 0.75 -> 0.45 | ink, LE 0, Z -0.5 | - | dark twin |
| GatherGlint L254 t2 | star4, Locked | 1, Delay 0.11 | 0.09 | 0 -> 1.1@0.4 -> 0.3 | - | pale, LE 1, Br 12, Z 1 | Rot 0-45 | 0.11-0.2 |

Read: things converge (inward streaks, closing ring) while the core grows and brightens: a 0.2 s squash before the
release key of the cast clip (release at t = 0.2, L1352-1355).

### 2.2 RELEASE: LAUNCH (at `from`, -Z = shot, Muzzle 0.6 ahead, L260-290)

Everything leaves FORWARD (Direction "Front"); nothing crosses the caster's head.

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Br, Z | Motion |
|---|---|---|---|---|---|---|---|
| MuzzleFlash L263 | hit2 4x4, Locked | 1 | 0.09 | 2.6 -> 1.2 | - | pale, 1, 14, Z 1 | Rot +-180 |
| MuzzleStar L265 | rays4, Locked | 1 | 0.1 | 2.8 -> 0.5 | - | pale, 1, 10, Z 1.2 | Rot 35-55 |
| MuzzleDark L267 | darkBurst, Locked | 1 | 0.1 | 2.2 -> 3.0 (grows past the flash) | 0.3 -> 1 | ink, 0, Z -0.5 | Rot +-180 |
| MuzzleRing L271 | ringCrisp | 1 | 0.2 | 0.25 -> 1.1@0.5 -> 1.5 | 0 -> 0.2@0.6 -> 1 | mid, 1, 6 | Speed 26, Drag 7, Front, VelocityPerpendicular (thrown ahead along the line) |
| MuzzleRing2 L274 t2 | spikeRing | 1, Delay 0.03 | 0.16 | 0.3 -> 1.7 | 0 -> 1 | pale, 1, 8 | Speed 30, Drag 7, Front, VelPerp |
| ShotStreaks L277 t2 | streakDot | 10 | 0.1-0.18 | 0.5 -> 0.08 | - | pale -> mid, 1, 10 | Speed 34-60, Drag 6, Spread 14, Front, VelParallel |
| MuzzleGlints L280 t2 | flare4 | 6 | 0.25-0.5 | 0 -> 0.3@0.2 -> 0.12@0.5 -> 0.26@0.75 -> 0 (twinkle) | - | pale, 1, 15 | Speed 6-16, Drag 5, Spread 50, Front, Accel (0,-8,0), Rot 0-45 |
| MuzzleMist L283 t2 | smokeB 4x4 | 3 | 0.3-0.45 | 0.5 -> 1.5 | 0.55 -> 1 | pale, 0, 1 | Speed 6-12, Drag 5, Spread 30, Front, Rot +-180 |
| ReleaseLight L288 t2 | PointLight at (0,0,-3) | - | In 0.02, Out 0.14 | Range 5 | Peak 1.1 | deep | 3 studs AHEAD of the hand (round 1 lit the caster blue) |

### 2.3 FLIGHT: BODY (loop on the carrier `Kit.projectile` moves; pivot = lance TIP, -Z = travel; L293-467)

`k` = 1 (BODY) or 1.25 (BODY-CHARGED, L943-944). L = 7k, ws = 2.3k. Attachments: Tip (0,0,-0.1), Head (0,0,L*0.22 =
1.54k), Mid (0,0,L*0.5), Back (0,0,L*0.85) (L319-322). All head layers are `Loop = true, Locked = true`; their
Rate x Life gives 2-3 live copies each (the comment at L331 says "3 copies alive each"), which gives a living flicker
without smearing.

Meshes driven by `fire()` (Tier 9 = the cue player never fires them, L297-318, posed in L1120-1129, L1164-1169):

| Mesh | Scale / place | Surface | Motion |
|---|---|---|---|
| Lance `crystal_lance` L298 | Scale (ws, L/2, ws), base L behind the tip | strip tex, Glow 3.2, Tint #c4e1ff | length = min(L, distance travelled) (drawn out of the hand, never pops), roll 12 rad/s (~2 turns/s) |
| Fin1-3 `crystal_shard` L306-318 | 120 deg apart (+0.5 rad), swept back 54 deg, root at radial 0.12k, 0.7k behind the tip; Scale (1.5k, 1.05k, 1.5k) = 2.1 studs long, 2.8 studs across (inside HEAD_W 3) | Glow 2.2, Tint #86b6ff | roll with the lance; grow out over the first 3 studs (`clamp(travelled/3, 0.05, 1)`) |

Head (colour body around a small white core):

| Layer | Att | Tex | Rate | Life | Size | Transp | Colour, LE, Br, Z | Orientation / motion |
|---|---|---|---|---|---|---|---|---|
| Spindle L326 | Mid | spindle | 30 | 0.09 | L*0.6 = 4.2k, Squash -0.6, Rotation 90 | 0.2 -> 0.35 | pale, 1, 12 | Speed 0.02 Front, VelocityParallel |
| Teardrop L334 | Mid | teardrop | 20 | 0.15 | 4.2k, Squash -0.4, **Rotation -90** (fat end leads) | 0.1 -> 0.3 | deep, **LE -1**, 8, Z -0.4 | Speed 0.02 Front, VelParallel |
| BodyFill L337 | Head | spec | 18 | 0.16 | 3.6k | 0.15 -> 0.3 | deep, **LE -1**, 7, Z -0.6 | - |
| BodyTurn L339 | Head | smokeB 4x4 | 12 | 0.22-0.3 | 1.9k -> 2.6k | 0.15 -> 0.35@0.6 -> 1 | deep -> shade, 0, 2, Z 0.2 | Rot +-180, RotSpeed +-320 (turning inner layer) |
| FrontFace L344 | Head | spec | 16 | 0.16 | 4.4k | 0.15 -> 0.3 | deep, **LE -1**, 7, Z -0.3 | Speed 0.02 Front, **VelocityPerpendicular** (lies across the travel line) |
| TipStar L349 | Tip | star4 | 30 | 0.07 | 0.95k -> 0.7k | - | pale, 1, 14, Z 1 | Rot 0-90, RotSpeed +-260 |
| FrontRim L355 | Tip | ringCrisp | 14 | 0.16 | HEAD_W/2/0.87*k = 1.72k (line on the 1.5-stud radius) | 0 -> 0.15 | shade, 0, 1, Z 0.8 | Speed 0.02 Front, VelPerp, Rot 0-360 |
| FrontCorona L358 | Tip | spikeRing | 14 | 0.22 | 2.1k -> 2.6k | 0.1 -> 0.3@0.7 -> 1 | shade, 0, 1, Z 0.8 | VelPerp, Rot 0-360, RotSpeed 180-260 |
| TipRays L362 | Tip | rays4 | 1/0.18 (5.6) | 0.17 | 0.5k -> 2.7k@0.35 -> 0.6k | 0 -> 0.1@0.5 -> 0.7 | pale, 1, 6, Z 0.8 | Rot 30-60 (one flare per 0.18 s pulse) |
| TipCore L365 | Tip | burstCore | 24 | 0.08 | 0.8k | - | pale, 1, **20**, Z 1.2 | - |
| Aura L367 t2 | Head | spec | 16 | 0.14 | 4.2k | 0.8 -> 0.88 | deep, 1, 2 | faint additive halo |
| HeadDark L369 | Head | spec | 16 | 0.14 | 3.2k | 0.25 -> 0.4 | shade, 0, Z -1.5 | dark twin behind everything |

Secondary motion with its own period (0.18 s):

| Layer | Att | Tex | Rate | Life | Size | Transp | Colour, LE, Br | Motion |
|---|---|---|---|---|---|---|---|---|
| BowPulse L374 (Locked) | Tip | spikeRing | 1/0.18 | 0.2 | 0.6k -> 3.0k@0.6 -> 3.5k | 0.05 -> 0.3@0.6 -> 1 | mid, 1, 5 | VelPerp, Rot 0-360, RotSpeed 140 |
| Hoops L377 t2 (**not** Locked: left standing in the air) | Head | ringCrisp | 8 | 0.34 | 0.9k -> 2.4k | 0.2 -> 1 | mid, 1, 5 | Speed 0.5 Front, VelPerp |
| Swirl L380 t2 (Locked) | Mid | ringThin | 7 | 0.3 | 0.9k -> 1.7k | 0.15 -> 1 | pale, 1, 5 | VelPerp, Rot 0-360, RotSpeed 320-520 |

Wake: four Trails, attachment pairs at z = tz = 1.2k behind the tip, +-w across (L384-420). Each trail is Enabled only
once `travelled >= TrailZ + 0.2` (L1180-1182: no streak from the hand). Trail length on screen = speed x life (at 60
studs/s: WakeBody 25 studs, WakeCore 19, WakeWisp 36, WakeDark 30).

| Trail | Pair half-width | Tex, mode | Life | WidthScale | Transp | Colour | LE, Br | FaceCamera |
|---|---|---|---|---|---|---|---|---|
| WakeBody L397 | 1.9k (3.8 wide) | trail_soft_v, Stretch, len 1 | 0.42 | 1 -> 0.62@0.4 -> 0.05 | 0 -> 0.25@0.5 -> 1 | deep -> deep@0.5 -> shade | 0, 1.5 | yes |
| WakeCore L403 | 0.5k | trailFlame, Stretch | 0.32 | 1 -> 0.55@0.35 -> 0.1 | 0 -> 0.25@0.3 -> 0.6@0.7 -> 1 | hot -> pale@0.2 -> mid | 1, 4 | yes |
| WakeWisp L409 | 1.5k | trailWisp, **Wrap, TextureLength 9** | 0.6 | 0.7 -> 1@0.3 -> 0.4 | 0.15 -> 0.45@0.6 -> 1 | mid -> deep | 0.3, 3 | yes |
| WakeDark L417 | 1.6k (3.2 wide) | **trail_tapered_toon_v, Stretch, len 1, constant width** | 0.5 (cut to 0.2 at a character hit, L1215-1217) | 1 -> 1 | 0.05 -> 0.3@0.5 -> 1 | shade -> navy | 0, 1 | yes |

Shed into the world (not Locked; "rates at or above speed / 3", L422). Carrier "Shed" at (0,0,L*0.6), box
(1.4k, 1.4k, L*0.7); carrier "Streaks" at (0,0,L*0.4), box (3.2k, 3.2k, L*0.7):

| Layer | Att | Tex | Rate | Life | Size | Transp | Colour, LE, Br, Z | Motion |
|---|---|---|---|---|---|---|---|---|
| Glitter L425 | Shed | dot | 46 | 0.55-1.1 | 0.16 -> 0.07@0.3 -> 0.15@0.5 -> 0.06@0.75 -> 0 | - | pale, 1, 15 | Speed 0.5-3, Spread 180, Drag 1.5, Accel -7 Y, Box |
| StarGlints L428 t2 | Shed | flare4 | 14 | 0.45-0.9 | 0 -> 0.42@0.15 -> 0.16@0.4 -> 0.36@0.6 -> 0.12@0.8 -> 0 | - | pale, 1, 15 | Speed 0.5-2.5, Spread 180, Accel -5, Rot 0-45 |
| Chips L431 t2 | Shed | shards 4x4 Random | 16 | 0.4-0.7 | 0.34k -> 0.1 | - | pale, 0.6, 4 | Speed 2-6, Spread 70, **Back**, Drag 2, Accel -26, Rot +-180, RotSpeed +-360 |
| ColdMist L435 | Back | puff | 24 | 0.35-0.6 | 0.6k -> 1.5k | 0.45 -> 0.68@0.5 -> 1 | #8fb4ff -> mid, 0.3, 1.6 | Speed 0.5-2.2, Spread 180, Drag 3, Accel -4 (sinks), RotSpeed +-40 |
| ColdMistDark L441 t2 | Back | puff | 10 | 0.45-0.8 | 0.55k -> 1.7k | 0.55 -> 0.72@0.5 -> 1 | shade, 0, 1.5, Z -0.5 | Speed 0.5-2, Spread 180, Drag 3, RotSpeed +-40 |
| Wisps L445 t3 | Back | wind | 9 | 0.25-0.38 | 0.8k -> 1.8k | 0.3 -> 1 | pale, 0.6, 3 | Speed 0.3 Front, VelPerp, RotSpeed 260-420 |
| Speedlines L450 t3 | Streaks | streakDot | 30 | 0.12-0.2 | 0.5 -> 0.14 | 0.2 -> 1 | pale, 1, 8 | Speed 5-10 Back, Box Surface, VelParallel |
| TravelLight L453 t2 | Head | PointLight, Loop | - | In 0.05 / Out 0.1 | Range 9 | Peak 1.0 | deep | - |

Floor cue (L454-465): carrier "FloorCue" that `fire()` re-places every step on the floor straight under the tip
(ray 12 studs down, only if `Normal.Y > 0.7`, +0.08 up; else parked 600 below; L1172-1179). Under and behind the shot,
never ahead of it.

| Layer | Tex | Rate | Life | Size | Transp | Colour, LE, Br | Motion |
|---|---|---|---|---|---|---|---|
| FloorShade L460 (Locked) | spec | 14 | 0.16 | 3.4k | 0.3 -> 0.45 | shade, 0, 1 | Speed 0.02 Top, VelPerp (flat on the floor) |
| FloorFrost L463 t2 | puff | 44 | 0.4-0.55 | 0.8k -> 1.5k | 0.35 -> 0.6@0.6 -> 1 | mid -> deep, 0.15, 1.5 | Top, VelPerp, Rot +-180 (a track that fades in ~0.5 s) |

### 2.4 CHARGED ONLY: WAKE (every 4.5 studs once the tail has left 1.5 studs, random roll; L470-495, L1194-1201)

Three `crystal_shard` blades 120 deg apart (+-0.2 rad jitter), swept back 46-60 deg, 1.9-2.5 studs long (Scale
(1.2, len/2, 1.2)), at radial 0.22: Duration 0.47, Scale0 (0.5, 0.05, 0.5) -> 1, Ease glStake, Glow 3. Fall twins:
Delay 0.47, Duration 0.5, Scale 1 -> 0.08, glFall, Drift (+-1, 1.5, +-1), Gravity 40, Spin (+-240, 0, +-240), Cracked.
WakeGlint t2: star4, Count 1, Delay 0.04, Locked, Life 0.16, Size 0 -> 1.2@0.3 -> 0, Rot 0-45, pale LE 1 Br 12.
WakeFrost t2: smokeB 4x4, Count 2, Life 0.4-0.6, Size 0.6 -> 1.6, Transp 0.6 -> 1, Speed 0.5-2, Spread 180, pale LE 0 Br 1.

### 2.5 PRE-CONTACT: DIP (one frame before contact, at hit + normal*0.3, L499-508)

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Z |
|---|---|---|---|---|---|---|
| DipBurst | darkBurst | 1 | 0.06 | 4.6 -> 2.6 | 0.15 -> 0.2@0.7 -> 1 | ink, 0, Z 1.5, Rot +-180 |
| DipDisc | spec | 1 | 0.06 | 4.2 -> 2.4 | 0.4 -> 0.7 | ink, 0, Z 1 |

Plus, with feel on a character: `Kit.flash{ Brightness = -0.08, Contrast = 0.08, In = 0.01, Out = 0.04 }` (L1189-1191).
Trigger: `workspace:Raycast(pos, look * (SPEED * 0.035))` = 2.1 studs ahead (L1185).

### 2.6 PEAK: BURST (character hit, at pos + normal*0.25, -Z = normal toward the shooter; L511-624)

BURST k = 1; BURST-CHARGED = the same then `Kit.rescale(m, 1.35)` (L622: sizes, speeds, accel, light range and
attachment positions x1.35; ZOffset and carrier sizes untouched). Charged shots also spawn with `scale = 1.4` (counts
x1.4, L1040, L1056).

Flash (2-3 frames white, blue and dark LARGER behind it):

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Br, Z |
|---|---|---|---|---|---|---|
| FlashStar L515 | snowStar 2x2 Random | 1 | 0.055 | 4.6 -> 6.2 | - | pale, 1, 12, Z 2.5 |
| FlashCore L517 | hit2 4x4 | 1 | 0.07 | 4.4 -> 3.0 | - | pale, 1, **20**, Z 3 |
| FlashSpikes L519 | spikeRing | 1 | 0.11 | 2.2 -> 5.6@0.5 -> 6.6 | 0 -> 0.1@0.5 -> 1 | mid, 1, 10, Z 2 |
| FlashBlue L526 | snowStar 2x2 Random | 1 | 0.15 | **6.4 -> 9.4** | 0 -> 0.1@0.5 -> 1 | deep, **0**, 2, Z 2.2 |
| FlashDark L529 | darkBurst | 1 | 0.18 | **5.8 -> 9.0** | 0.05 -> 0.3@0.6 -> 1 | shade, 0, 1, Z 1.4 |
| FlashRays L532 t2 | rays4 | 1, Delay 0.04 | 0.16 | 3.4 -> 0.6 | - | pale, 1, 10, Z 2.6, Rot 30-60 |

Cold mass (Delay 0.02-0.03; drawn IN FRONT of the crystal by ZOffset 2.2-3.8):

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Br, Z | Motion |
|---|---|---|---|---|---|---|---|
| ColdMass L541 | smokeB 4x4 | 4 | 0.45-0.7 | 3.2 -> 5.6@0.25 -> 7.0 | 0.1 -> 0.35@0.4 -> 1 | mid -> deep, 0, 3, Z 3 | RotSpeed +-220, Speed 1-4, Spread 180, Drag 3 |
| ColdMassDeep L544 | smokeRoll 4x4 | 3 | 0.4-0.6 | 3.0 -> 5.0@0.3 -> 6.0 | 0.1 -> 0.35@0.5 -> 1 | deep, **-0.5**, 5, Z 2.6 | RotSpeed +-280 |
| ColdMassDark L547 | smokeB 4x4 | 3 | 0.4-0.65 | 3.4 -> 6.0@0.4 -> 7.4 | 0.1 -> 0.35@0.5 -> 1 | shade, 0, 1.5, Z 2.2 | RotSpeed +-200, Speed 1-5, Spread 180, Drag 3 |
| SwooshesDark L550 | swoosh 4x4 | 4 | 0.35-0.5 | 3.6 -> 6.4@0.4 -> 7.6 | 0.05 -> 0.3@0.5 -> 1 | navy, 0, 1, Z 3.1 | RotSpeed +-380 |
| Swooshes L553 t2 | swoosh 4x4 | 3 | 0.3-0.45 | 3.0 -> 5.5@0.4 -> 6.5 | 0.05 -> 0.3@0.5 -> 1 | pale, 1, 6, Z 3.3 | RotSpeed +-420 |
| CoreGlow L556 | spec | 1 | 0.26 | 2.2 -> 0.8 | 0.1 -> 0.35@0.6 -> 1 | pale, 1, 8, Z 3.6 | (kept small: a big bright spec became a flat disc) |
| CoreSpikes L558 | burstCore | 2 | 0.24-0.3 | 3.6 -> 1.6 | 0 -> 0.2@0.7 -> 1 | hot, 1, **30**, Z 3.8 | RotSpeed +-120 |

Nova (volume of light as wide as the root for ~0.1-0.3 s):

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Br, Z | Motion |
|---|---|---|---|---|---|---|---|
| NovaShell L564 | swirlB 4x4 | 4 | 0.34-0.5 | 2.6 -> 7.2@0.3 -> 8.6 | 0.05 -> 0.4@0.4 -> 1 | hot -> mid, 1, 6, Z 2.8 | RotSpeed +-200 |
| NovaShellDeep L567 | swirlB 4x4 | 3 | 0.34-0.5 | 2.6 -> 7.0@0.3 -> 8.4 | 0.1 -> 0.45@0.4 -> 1 | deep -> shade, 0, 3, Z 2.6 | RotSpeed +-200 |
| NovaGlow L570 t2 | spec | 1 | 0.4 | 4 -> 11@0.3 -> 13 | 0.55 -> 0.7@0.3 -> 1 | mid, 1, 3, Z 1 | - |
| SwirlRing L574 t2 | ringThin | 2, Delay 0.03 | 0.2-0.27 | 1.5 -> 5.2@0.4 -> 7.2 | 0.1 -> 0.5@0.5 -> 1 | pale, 1, 10, Z 1.6 | RotSpeed 240-420 |

Far read (attachment "Pillar" at (0, 3.4, 0)):

| Layer | Tex | Count | Life | Size | Transp | Colour, LE, Br, Z | Orientation |
|---|---|---|---|---|---|---|---|
| Pillar L580 | spindle | 1, Delay 0.02 | 0.2 | 3 -> 7.5@0.25 -> 8.5 | 0 -> 0.2@0.45 -> 1 | hot -> mid, 1, 9, Z 2.2 | FacingCameraWorldUp (upright needle) |
| PillarDark L583 t2 | spindle | 1, Delay 0.02 | 0.27 | 3.6 -> 9@0.25 -> 10 | 0.25 -> 0.45@0.5 -> 1 | navy, 0, 1, Z 0.6 | FacingCameraWorldUp |

Thrown (three scales of matter: chips, streaks, glints / dots):

| Layer | Tex | Count | Life | Size | Colour, LE, Br, Z | Motion |
|---|---|---|---|---|---|---|
| ChipsDark L586 t2 | shards 4x4 Random | 10 | 0.45-0.8 | 0.6 -> 0.2 | ink, 0, 1, Z 0.8 | Speed 14-30, **Back** (on past the target), Spread 80, Drag 3.5, Accel -42, RotSpeed +-420 |
| Chips L592 | shards 4x4 Random | 20 | 0.45-0.8 | 0.5 -> 0.16 | pale, 0.6, 4, Z 1 | Speed 16-34, Spread 180, Drag 3.5, Accel -42, RotSpeed +-420 |
| Streaks L595 | glint | 26 | 0.3-0.7 | 0.7 -> 0.18 | pale, 1, 20 | Speed 22-70, Spread 180, Drag 5.2, VelParallel |
| Lingering L598 t2 | flare4 | 26 | 0.8-1.8 | 0 -> 0.72@0.1 -> 0.26@0.3 -> 0.6@0.5 -> 0.2@0.75 -> 0 | pale, 1, 15 | Speed 16-60, Spread 180, Drag 5.2, Accel -4 |
| SparkField L603 | dot | **90** | 0.9-2.0 | 0.42 -> 0.14@0.15 -> 0.36@0.3 -> 0.12@0.5 -> 0.3@0.7 -> 0.1@0.85 -> 0 | pale, 1, 15 | Speed 26-82, Spread 180, Drag 6.2, Accel -2.5 (speed/drag = 4-13 studs of travel) |
| MistOut L615 t2 | smokeB 4x4 on a 1.6 sphere carrier | 12 | 0.5-0.9 | 1.6 -> 5.0 | pale, 0.4, 2.5; Transp 0.5 -> 0.72@0.5 -> 1 | Speed 14-28, Drag 6, Sphere Surface **Outward** |
| MistOutDark L618 t2 | smokeB 4x4 | 7 | 0.5-0.85 | 1.4 -> 4.4 | shade, 0, 1.5, Z -0.5; Transp 0.45 -> 0.7@0.5 -> 1 | Speed 12-24, Drag 6, Sphere Surface Outward |
| BurstLight L621 t2 | PointLight | - | In 0.02 / Out 0.22 | Range 11 | mid, Peak 2.6 | - |

26 emitters in BURST. The size-over-life curves of every glint and dot have TWO OR THREE humps (0.42 -> 0.14 -> 0.36
-> 0.12 -> 0.3 ...): that is the twinkle; a single-hump curve reads as a fading dot.

### 2.7 HOLD AND RESIDUE: ROOT (ground under the character's root part, Y up, -Z = shot direction, +Z looks back at
the caster; L628-833, spawned L1219-1231)

R = 7, T = 1.2. `F()` = flat on the ground: Speed 0.02, Direction "Top", VelocityPerpendicular (L634-638). Ground
attachments: g at y 0.12, g2 at y 0.2. Ring sizes are `radius / RING.<tex>` so the drawn line lands on the radius
(crisp 0.87 MEASURED on a 7-stud marker; thin 0.86, soft 0.80, broken 0.86, spike 0.60, fringe 0.80 are estimates).

Shock and rim:

| Layer | Tex | Count / rate | Life | Size | Transp | Colour, LE, Br | Timing |
|---|---|---|---|---|---|---|---|
| Shock L642 | ringCrisp (g2) | 1 | 0.3 | 0.80 -> 4.99@0.2 -> 8.05@0.5 -> 8.05 (on the rim at +0.15 s, then holds) | 0 -> 0@0.5 -> 0.6 | mid, 1, 6 | 0-0.3 |
| ShockSpikes L645 | spikeRing (g) | 1 | 0.2 | 1 -> 11.67@0.6 -> 12.25 | 0.1 -> 0.3@0.6 -> 1 | pale, 1, 5 | 0-0.2 |
| ShockWind L648 t2 | wind (g) | 2 | 0.26 | 1.5 -> 7.35 | 0.2 -> 1 | pale, 0.6, 3; RotSpeed 380-520 | 0-0.26 |
| Rim L653 | ringCrisp (g2) | Rate 14, Delay 0.14, Duration 1.06 | 0.2-0.28 | 7.98 -> 8.11 (re-emitted = shimmer) | 0.85 -> 0.5@0.3 -> 1 | deep, 1, 3 | 0.14-1.2 |
| FloorDark L656 | spec (g) | 1 | 1.55 | 2.8 -> 10.5@0.05 -> 10.5 | 0.3 -> 0.4@0.75 -> 1 | ink, 0 | 0-1.55 |
| FloorStar L659 | darkBurst (g) | 1, Delay 0.02 | 1.5 | 3.5 -> 9.1@0.05 -> 9.66 | 0.15 -> 0.3@0.8 -> 1 | ink, 0, 1 | under the crown |
| FloorFrost L662 | fringe (g) | 1 | 1.45 | 1 -> 8.75@0.07 -> 8.75 | 0.1 -> 0.3@0.1 -> 0.4@0.8 -> 1 | deep, 1, 5 | 0-1.45 |
| RimGlints L666 t2 | flare4 on annulus r 7 | Rate 34, Delay 0.15, Dur 1.05 | 0.25-0.5 | 0 -> 0.34@0.2 -> 0.12@0.5 -> 0.3@0.75 -> 0 | - | pale, 1, 15; Disc, ShapePartial 0.96, Speed 0.5-2.5 Top | hold |
| RimMist L669 t2 | puff on annulus | Rate 24, Delay 0.12, Dur 1.0 | 0.7-1.2 | 0.7 -> 2.2 | 0.55 -> 0.75@0.5 -> 1 | pale, 0.4, 2.5; Disc 0.9, Speed 0.3-1.2 Top | hold |
| GroundRoll L674 | puff (g2) | 16, Delay 0.06 | 1.0-1.9 | 1.1 -> 2.6@0.3 -> 3.8 | 0.4 -> 0.62@0.3 -> 0.82@0.7 -> 1 | pale -> mid, 0.4, 2.5 | Speed 16-34, Drag 3.6, Front, Spread {4, 180} (rolls flat along the floor, past the rim), RotSpeed +-30 |
| GroundRollDark L678 t2 | puff (g) | 9, Delay 0.06 | 0.9-1.6 | 1.0 -> 2.3@0.3 -> 3.2 | 0.45 -> 0.68@0.4 -> 1 | shade, 0, 1.5, Z -0.6 | Speed 14-30, Drag 3.6, Spread {3, 180} |

Countdown (the duration made visible):

| Layer | Tex | Delay / Life | Size (closing) | Transp | Colour, LE, Br | Spin |
|---|---|---|---|---|---|---|
| Noose L685 | ringCrisp (g2) | 0.1 / 1.1 | (6.5)/0.87 = 7.47 -> 1.3/0.87 = 1.49 | 0.5 -> 0.2@0.6 -> 0 (brightens) | mid -> pale@0.7 -> hot, 1, 5 | RotSpeed 110 |
| NooseThin L688 t2 | ringThin (g2) | 0.1 / 1.1 | 7/0.86 = 8.14 -> 1/0.86 = 1.16 | 0.4 -> 0 | pale, 1, 10 | RotSpeed -160 |
| NooseBroken L691 t2 | ringBroken (g) | 0.1 / 1.1 | 8.14 -> 1.2/0.86 = 1.40 | 0.7 -> 0.4@0.6 -> 0.1 | mid, 1, 5 | RotSpeed -70 |

Crystal stakes (`stake()`, L204-231). Each stake = primary mesh (Delay d, Duration crackAt - d, Scale0 (0.55, 0.02,
0.55) -> 1, glStake) + cracked twin from +0.88 (Duration 0.32, Pulse {0.035, 17 Hz}, Cracked) + n pieces at +1.2
(`crystal_shard`, Scale (w*1.25, h*0.5/n + 0.35, w*1.25), Duration 0.55-0.8, Scale 1 -> 0.08, glFall, Drift out*3-7 +
(+-2, 3 + 5f + 0..2, +-2), Gravity 46, Spin (+-320, +-160, +-320), Cracked, Glow 3.5). Stakes stand 0.25 studs into
the floor and lean toward the centre. Angles measured from +Z (toward the caster):

| Group | Mesh | Where | Height (x k) | Width | Lean | Delay | Tier, pieces |
|---|---|---|---|---|---|---|---|
| Clamps x4 L703 | crystal_spike | 45/135/225/315 +-6 deg, r 1.5 (at the legs) | 2.7, 3.2, 3.0, 2.6 | 1.9 | 20 | 0.004 i | t1, 1 |
| Mid x5 L708 | crystal_shard | 20/95/170/250/320, r 3.6 +-0.3 | 1.3-1.9 | 1.5 | -12..16 | 0.04 + 0.004 i | t2, no twin, 1 |
| Crown x9 L713-723 | shard / spike / cluster | r = 5.85 (R - 1.15), angle +-4 jitter | +-34: 2.0/2.2 shard; +-74: 3.4/3.7 spike; +-112: 4.7/4.4 spike; +-148: 5.5/5.2 cluster; 180: 6.8 cluster | 1.7 / 2.4 / 2.7 / 2.3 / 2.7 | 26/24, 22, 19/20, 12/13, 9 | 0.08, 0.09, 0.10, 0.11, 0.12 | t1; clusters 3 pieces (yaw pi), others 2 |
| Tomb x5 (charged) L724-729 | spike / cluster alternating | 36/108/180/252/324, r 0.9 | 5.6, 5.0, 6.2, 5.2, 5.6 | 2.6 | 9 | 0.03 + 0.008 i | t1, 2 |

So: low and open toward the caster, tallest directly behind the target; centre first, rim last. 73 mesh parts in ROOT
(93 charged).

Eye-height cue for the rooted player (EYE = 4.35, L734-760): six Shackle shards at 38/92/150/210/268/322 deg (none
within 38 deg of the shot line), r 3.7, height EYE + 0.35 / -0.2 alternating, tips inward and slightly down, Scale
(1.05, 0.8, 1.05), Delay 0.1 + 0.012 i, held to T, glStake, Drift (0, 0.85, 0) (they creep), Glow 3.2; ShacklePiece at
T: Scale x0.8, Duration 0.45-0.65, glFall, Drift (+-2, -3..-6, +-2), Gravity 40. EyeHalo: ringThin, Delay 0.12, Life
1.08, Size 4.53 -> 2.56 (3.9 -> 2.2 studs), Transp 0.55 -> 0.3@0.5 -> 0.05, mid -> pale, LE 1, Br 6, RotSpeed 150.
EyeHaloDark t2: ringBroken, 4.77 -> 2.79, Transp 0.5 -> 0.25, ink, LE 0, RotSpeed -90. EyeGlints t2: flare4 on a
7.4 x 0.7 x 7.4 disc at EYE, Rate 12, Delay 0.16, Duration 0.98, Life 0.3-0.55, twinkle size curve peak 0.3, Disc
ShapePartial 0.75, Speed 0.2-0.9, pale LE 1 Br 15.

Back plume (the tall mark for the far caster; attachment (0, 4.2k, -5.85) = above the tallest cluster, L763-774):
BackPlume: puff, Count 7, Delay 0.11, Life 0.6-1.1, Size 0.9 -> 2.9, Speed 16-30, Drag 3.2, Top, Spread 9, Transp 0.3
-> 0.58@0.5 -> 1, #5f8ff5 -> #3d6fe8, LE 0.4, Br 1.6. BackPlumeDark t2: Count 3, Life 0.55-1.0, Size 0.8 -> 2.5, Speed
10-20, Transp 0.5 -> 0.7@0.5 -> 1, shade, LE 0, Br 1.5, Z -0.5. PlumeGlints t2: dot, Count 18, Life 0.7-1.5, Size 0.3
-> 0.1@0.3 -> 0.26@0.5 -> 0.08@0.75 -> 0, Speed 12-36, Drag 3, Spread 16, pale, LE 1, Br 15.

Chunks (L781-788), t2: three birth points 2.7 studs left, right and behind the target at y 2.6, thrown outward and up
only (L, R: dir (+-0.91, 0.45, -0.42), Speed 14-26; B: dir (0, 0.6, -1), Speed 10-18). chunk 2x2 Random, Count 3 each,
Life 0.5-0.85, Size 0.6 -> 0.48@0.7 -> 0, Front, Spread 36, Drag 2.2, Accel -52, RotSpeed +-300, shade, LE 0.15,
Br 2.2, Z 0.6.

Eruption dressing on the crown's feet (annulus r 5.85 at y 0.3, L790-799): EruptFrost smokeA 4x4 Count 16 Delay 0.07
Life 0.35-0.55 Size 0.7 -> 2.1 Speed 5-12 Drag 5 Top Spread 25 Disc 0.85 Transp 0.5 -> 0.7@0.5 -> 1 pale LE 0.4 Br 2.5;
EruptChips t2 shards Count 22 Delay 0.07 Life 0.4-0.7 Size 0.42 -> 0.12 Speed 10-22 Drag 3 Spread 35 Accel -44
RotSpeed +-400 pale LE 0.6 Br 4; ClimbGlints t2 streakDot Rate 16 Delay 0.2 Duration 0.9 Life 0.3-0.5 Size 0.1 ->
0.36@0.3 -> 0.05 Speed 5-9 Top VelParallel pale LE 1 Br 10 (light running up the crystal).

Hold life and crack (carrier CrownVol at (0, 2.4k, -1.2), box (11.7, 3.6k, 9.7), L801-813): HoldGlints flare4 Rate
18 Delay 0.16 Duration 1.0 Life 0.35-0.75, twinkle curve peak 0.46, Sphere Surface, Speed 0.2-1.2, pale LE 1 Br 15
(Tier 1: it stays at quality 1). HoldDust t2 dot Rate 30 Delay 0.12 Duration 1.05 Life 0.7-1.3 Size peak 0.14, Speed
0.6-2 Top Spread 40, Br 15. CrackArcs arcs 8x8 Random, Rate 46, Delay 0.86, Duration 0.32, Life 0.06-0.12, Size
{0, 1.1, 0.4} (envelope), Speed 0, hot, LE 1, Br 14. CrackTick (g2) star4 Count 1 Delay 0.88 Life 0.09 FacingCamera
Size 0.5 -> 2.6@0.4 -> 0.4 pale LE 1 Br 12 Z 2.

Break at exactly T = 1.2 (L815-831): BreakStar snowStar 2x2 Random at (0, 2.6, 0), Count 1, Life 0.06, Size 3.2 ->
4.6, pale LE 1 Br 10 Z 2. BreakRing (g2, flat) ringSoft, Life 0.2, Size 8.75 -> 12.0 (7 -> 9.6 studs), Transp 0.1 ->
1, pale LE 1 Br 4. BreakChips shards Count 30 Life 0.5-0.9 Size 0.5 -> 0.14 Speed 8-20 Drag 2.5 Top Spread 50 Disc
partial 0.3 Accel -44 pale LE 0.6 Br 4. BreakGlitter t2 dot Count 46 Life 0.7-1.5 Speed 1-6 Spread 180 Drag 2 Accel -9
Br 15. BreakMist t2 smokeB Count 8 Life 0.5-0.8 Size 0.9 -> 2.4 Speed 1-4 Transp 0.6 -> 1 pale LE 0.4 Br 2.5.
RootLight t2 at (0, 1.6, 0): deep, Range R*1.5 = 10.5, Peak 1.7, In 0.03, Hold 1.1, Out 0.35.

Status on the body (L990-1011): Highlight "D5_Freeze", Fill (176,209,255) = pale, Outline (220,235,255) = hot,
DepthMode Occluded; Fill 1 -> 0.5 and Outline 1 -> 0.15 in 0.05 s, held to 1.2 s, back to 1 in 0.25 s. Removed by a
hard cancel. Target clip: hit pose in 0.07 s (Quint Out), held (Constant) to 1.2 s, back by 1.6 s (L1364-1375).

### 2.8 OTHER ENDINGS (each outcome its own picture)

SURFACE (wall / floor, -Z = normal, L836-874): Crack = `disc_planar` Scale 3.4 on the surface, Duration 1.7, FadeOut
0.7, Scale0 0.4 -> 1, outCubic, Decal crack star Emissive 3 ZIndex 2. Flat on the surface (Front, VelPerp):
SurfaceRing ringCrisp Life 0.22 Size 0.6 -> 3.8@0.5 -> 4.6 mid LE 1 Br 8; SurfaceFringe fringe Life 0.5 Size 1 ->
4.2@0.2 -> 4.6 deep LE 1 Br 6; SurfaceDark spec Life 1.4 Size 1.5 -> 4.4@0.06 Transp 0.4 -> 0.5@0.6 -> 1 ink LE 0.
Along the normal: SurfaceFlash snowStar Life 0.055 Size 3.2 -> 4.4 Br 12; SurfaceCore burstCore Life 0.1 Size 2.6 ->
1.2 Br 15; Debris shards 18, Speed 14-30, Spread 50, Front, Accel -45; SurfaceStreaks t2 glint 12, Speed 20-55,
Spread 65, Drag 5.5, Br 20; SurfaceMist t2 smokeB 4; SurfaceGlints t2 flare4 Rate 9 Delay 0.2 Duration 0.8;
SurfaceLight t2 mid Range 7 Peak 2.0 Out 0.3. STUB (L878-897): 3 crystal shards (middle one a spike) fanned 26-40 deg
back toward the shooter, 1.7-2.4 studs, Scale (1.7k, len/2, 1.7k), Duration 0.42 glStake from (0.4, 0.1, 0.4), Glow 3;
then cracked fall twins Duration 0.6, glFall, Drift (+-1.5, 3, +-1.5), Gravity 45. No stakes, no ring on the floor.

FIZZLE (miss at max range, L900-913): no flash, ring or light. Glitter dot 26 (Br 12), chips 8 (Accel -22), mist t2
4; the lance shrinks in 0.3 s to 15 % length and 3 % width with an out-quad (`e = 1 - (1-u)^2`) while its roll slows
(`shrink()`, L1143-1159). The soft cancel uses the same fizzle in place (L1288-1295).

---------------------------------------------------------------------------------------------------------------------

## 3. Timing and motion curves

Default stage shot (record "Timing", module constants):

| Time | Event | Source |
|---|---|---|
| 0 | cast clip starts; TELL at the hand (gather 0.2 s) | L1070-1077 |
| 0.13 | cast clip wind-up key (Cubic In: cock back, torso 28 deg, arm 35/30/-25) | L1352 |
| 0.20 | release key (Quint Out snap: arm 92 deg forward); LAUNCH + BODY leave the hand | L1354, L1261 |
| 0.20-0.99 | flight 47.5 studs at 60 st/s; bow pulse and tip rays every 0.18 s; lance drawn out over its first 7 studs, fins over 3 | L1162-1169 |
| contact - ~1 frame | DIP (ray 2.1 studs ahead) + dark screen tick (Brightness -0.08, Contrast 0.08, 0.01 in / 0.04 out) | L1184-1192 |
| contact (0.99) | BURST + ROOT + tint; lance hidden; WakeDark life cut to 0.2 s; body loop stopped (trails fade from where they are) | L1203-1232 |
| contact | feel: hit-stop 0.06 s at 0.05x on burst and root; flash Brightness 0.1, Contrast 0.06, Tint #e2efff, In 0.015, Out 0.14; shake 0.32 (charged 0.42) for 0.28 s; FOV punch -3 (-4) in 0.03, back in 0.26 | L1233-1239 |
| +0 to +0.07 | white flash frames (FlashStar 0.055, FlashCore 0.07); blue / dark behind to 0.15-0.18 | L515-531 |
| +0.004 to +0.016 / +0.04 / +0.08 to +0.12 | clamps / mid ring / crown erupt, centre outward | L703-723 |
| +0.15 | shock ring on the 7-stud rim (0.5 of its 0.3 s life) | L642 |
| +0.1 to +1.2 | noose rings close; rim shimmers from +0.14; hold glints, dust, climbing glints, shackles creep | L653-760, L803-808 |
| +0.86 / +0.88 | crack arcs, crack tick, cracked twins (pulsing 17 Hz) | L809-813, L217-219 |
| +1.2 | break: star 0.06 s, ring 7 -> 9.6 studs in 0.2 s, 30 chips, 46 glitter, pieces fall; tint fades 0.25 s | L815-831 |
| +3.2 | live folder empty | record |

Wall / floor: shake 0.14 for 0.18 s, FOV -1.2 (0.03 / 0.2), no hit-stop (L1245-1248). Miss: no feel.
Feel is off in slow-motion review (`feel = ts >= 1 and opts.feel ~= false`, L1036).

Eases: glStake (overshoot 1.14 at 6 %, settle by 14 %, hold; L145-154), glFall (hold for 35 %, then x²; L155-159),
crack disc outCubic, FOV tweens Quad Out (kit), shake amplitude `mag * (1 - t)^2` with noise at 22 Hz and 0.01 rad
roll per stud (kit L1530-1549), hit-stop slows particle TimeScale and mesh clocks to 0.05 (kit L1646-1669).
Particle-curve easing is in the keypoints: rings jump to ~60-75 % of final size by 0.2-0.3 of life then creep (an
ease-out written as 3 keypoints), e.g. Shock 0.1 -> 0.62@0.2 -> 1@0.5, NovaShell 2.6 -> 7.2@0.3 -> 8.6.

Lifetime ladder (seconds): flash 0.055-0.07 < dip 0.06 < flash partners 0.11-0.18 < shells 0.2-0.5 < mass 0.4-0.7 <
mist 0.5-1.9 < glints and dots 0.8-2.0. Each layer is gone before the next-slower one, so the hit "unpacks".

---------------------------------------------------------------------------------------------------------------------

## 4. Colour script

| Value step | Hex | Used for | Blend |
|---|---|---|---|
| hot | #dcebff | CoreSpikes (Br 30), WakeCore head, NovaShell start, Pillar start, CrackArcs, Noose end, tint outline | additive, tiny |
| pale | #b0d1ff | every white-reading layer (TipStar, TipCore, flashes, glints, dots, chips, mist), tint fill | additive whites come from Brightness 10-30, not from a white colour |
| (crystal) | #c4e1ff lance, #93c2ff stakes, #e6f1ff cracked, #86b6ff fins | Emissive 2.4 / 3.2 / 3.8 / 2.2 | SurfaceAppearance |
| mid | #719cff | rings (Shock, BowPulse, Hoops, Noose start), FlashSpikes, ColdMass start, lights (BurstLight) | additive LE 1, Br 3-10 |
| (mid, mist) | #8fb4ff | ColdMist start | LE 0.3 |
| deep | #3271ff | the colour BODY: Teardrop, BodyFill, FrontFace (LE -1), FlashBlue, ColdMassDeep (LE -0.5), WakeBody, Rim, FloorFrost, RootLight | alpha / darkening |
| (deep, plume) | #5f8ff5 -> #3d6fe8 | BackPlume | LE 0.4, Br 1.6 |
| shade | #1c3a9a | the dark twin of SOFT layers: HeadDark, FrontRim, FrontCorona, WakeDark head, ColdMistDark, FlashDark, ColdMassDark, MistOutDark, GroundRollDark, BackPlumeDark, chunks, FloorShade | LE 0, Br 1-2.2 |
| navy | #252f59 | SwooshesDark, PillarDark, WakeDark tail | LE 0 |
| ink | #0a102b | crisp dark SHAPES only: DipBurst/Disc, MuzzleDark, GatherDark, FloorDark, FloorStar, ChipsDark, EyeHaloDark, SurfaceDark | LE 0 |

Phase colour: tell = mid -> pale converging on deep -> pale core; launch = pale flash with ink partner; flight =
deep-blue body with a pale/hot centre and shade rim; contact = 1 frame ink, then pale/hot core inside deep star inside
shade spikes; +0.1 = mid/deep turning mass with navy swooshes and a hot -> mid nova line; hold = deep rim and floor
frost, pale crystal glints over an ink floor star; break = pale snap.

What keeps it from flat or washed out:
- No white key colours. White exists only where a pale additive sprite is small and bright (TipCore 0.8 at Br 20,
  CoreSpikes 3.6 at Br 30, FlashCore Br 20). Brightness falls with sprite size (kit rule: about 15 up to Size 6, 10 at
  6-12, 5 at 12-25, 3 above): NovaGlow at Size 13 is Br 3; RimGlints at 0.34 are Br 15.
- The coloured mass is alpha-blended (LE 0) or darkening (LE -1, -0.5), so on a pale floor it stays blue; additive
  blue on a pale floor turns white (Phase C fault: "white star on white").
- Every bright layer has a darker twin drawn BEHIND it with a smaller ZOffset and a size equal or larger (FlashBlue
  6.4-9.4 and FlashDark 5.8-9.0 behind a 4.4-6.2 white flash).
- Ink was replaced by shade blue for every SOFT twin: "Ink or navy smoke twins read as grey soot beside ice references"
  (record L116-118). Ink stays for crisp shapes.
- Crystal emissive was lowered (stakes 2.4 / tint #93c2ff) because "the crown was 13 % near-white in the hold"
  (L175-177); white returns only in the cracked last third (3.8 / #e6f1ff), which makes the whitening a timing cue.

---------------------------------------------------------------------------------------------------------------------

## 5. Scale and context rules

What it does at each distance (record, scorecard, boards):
- **Close / first person of the rooted player:** the flash fills the view ~0.2 s; nothing may fly at that camera.
  Chunks are born 2.7 studs out beside and behind and thrown outward only (L775-788); dark chips go Back (L586-590);
  WakeDark is cut to 0.2 s so its end is not a navy wedge in the view (L1212-1217); ColdMist is small, short and
  sinks (L439-440); GroundRoll stays under the eye line. The rooted player gets the shackles + halo at 4.35 studs.
- **Caster from behind, 45-90 studs:** Pillar (8.5-10 studs tall, 0.2-0.27 s), BackPlume above the tallest cluster,
  the crown tallest at the far side. Without the Pillar the hit was "a 30-pixel blob" (`d5rh_feel_behind20.jpg`).
- **Target head-on:** the head's across-the-line layers (FrontFace 4.4, FrontRim on 1.5 studs, Corona 2.6, BowPulse
  3.5, fins 2.8). Before them: a white dot on a pale floor until 3/4 of the flight.
- **Side-on 56-100 studs:** WakeBody + WakeDark make a blade ~2 studs thick at the head; on a DARK map it is still a
  small blue-white dot with a short streak at 56 (gap, scorecard Phase C).
- **Size follows the use:** the hit is 7 studs where the references are 22-25. Judge its look on a scale-matched view
  (ours at a third of the distance); there it sits with the best references and is "the strongest ice picture" at
  +0.5 s (lead review BUILD 17).

How the module scales (exact): body k = 1.25 changes L, ws, every head size and trail width through `k` in the
builder;
burst 1.35 via `Kit.rescale` (sizes, speeds, accel, light range, attachment positions; NOT ZOffset unless
`{ zoffset = true }`, NOT carrier part sizes); root k = 1.3 scales only stake heights, plume height and the crown
volume height: the radius stays 7 because it is gameplay. Charged counts x1.4 through `spawn(..., scale)`; the root,
dip and wake spawn at scale 1.

Rules for a 5x or 20x version (derived from the module's own relations and the kit notes, not measured on this demo):
- Keep every RELATION, not the number: ring sizes = radius / RING fraction; head layers sized from the hit width
  (FrontRim = HEAD_W/2/0.87, fins span 0.93 x HEAD_W); dark twins >= their bright layer; shed Rate >= speed / 3
  (L422); trail length = speed x Life, so keep Life x speed / width near this demo's 25 / 3.8 for WakeBody.
- Scale with `Kit.rescale(m, k, { zoffset = true })` above k ~3 (the kit says a ZOffset left alone puts a layer that
  sat in front of a 4-stud body inside a 12-stud one), and resize carriers / annuli yourself.
- Lower Brightness as sprite Size grows (kit table above); a pale spec over-bright at large size becomes a flat disc
  (record L115).
- Keep one-sprite layers (flashes, rings, stars) at Count 1-4; add count only to scatter that must fill area or volume
  (dots, glints, chips, mist) roughly with the area it covers, or the field goes sparse.
- Keep the flash at 2-3 frames whatever the size; lengthen holds and mist lives, not the flash.
- A 20x shot needs the flight read rebuilt for the new camera distance (head across the line, blade wake), checked
  from the target's camera again.

Quality (kit `tierScale = { 0.45, 0.7, 1 }`: counts and rates multiply by that; Tier 2 off at q1, Tier 3 only at q3):
Tier 3 = Wisps, Speedlines. Tier 2 = GatherGlint; LAUNCH rings 2 / streaks / glints / mist / light; Aura, Hoops,
Swirl, StarGlints, Chips, ColdMistDark, TravelLight, FloorFrost; FlashRays, Swooshes, NovaGlow, SwirlRing,
PillarDark, ChipsDark, Lingering, MistOut(+Dark), BurstLight; ShockWind, RimGlints, RimMist, GroundRollDark,
NooseThin, NooseBroken, mid stakes, EyeHaloDark, EyeGlints, BackPlumeDark, PlumeGlints, chunks, EruptChips,
ClimbGlints, HoldDust, BreakGlitter, BreakMist, RootLight; surface streaks / mist / glints / light. Quality 1 keeps
(filmed, `d5tw_quality1.jpg`): head, blade, blue-rimmed flash, crown and rim. Tiers decide what FIRES; the instance
count stays (one cast +290 instances at q2 and q3 alike).

---------------------------------------------------------------------------------------------------------------------

## 6. Revision history distilled

Round 1 (BUILD 1-5, 71): a dark navy crystal lance with a box-projected spine, a frost-patch decal, 8 stakes.
- BUILD 1->2: tell invisible from behind -> GatherRing added. Patch ferns read as a "magic circle" -> tint and emissive
  down. Lesson: a ground decal with a drawn pattern reads as a summoning circle; draw the edge, not a picture.
- BUILD 2->3: release light pooled on the floor and the muzzle ring haloed the caster's head -> light range 7 -> 5 and
  moved ahead; ring thrown forward. Lesson: nothing of the launch crosses the caster's head; lights go ahead of the
  hand.
- BUILD 3->5: the stub read as "a dark cube" -> three fanned shards; the dark ribbon trail read as "a pale,
  hard-topped slab" -> removed (cause found later: the strip texture lay sideways; the `_v` twins fix it).
- Lead review BUILD 5 (the five faults that set round 2): "The travel has no screen time" (11-stud shot, 0.19 s);
  "The hit has no peak" (no dip, no frame that owns the screen, all stakes up at once); "The stakes read as spotted
  cones" (box-projected spine); "The 1.2 s hold is dead" (nothing moves, the break comes unannounced); trails used
  sideways strips. Lesson: a projectile demo needs 45+ studs of flight; a hit needs dark frame -> owning flash ->
  ordered eruption; the hold must count down.

Round 2 Phase A (BUILD 6-9, provisional 71): full rewrite "light first, crystal as the accent".
- BUILD 6: star head, three trails, 47.5-stud shot, dip / flash / shock / ordered crown / noose / crack / break,
  UV-mapped crystal meshes with own textures.
- BUILD 7: dark blobs beside the head and 8 studs outside the ring -> texture 11448304274 is drawn off-centre, replaced
  everywhere; flight was "a uniform white bar" -> spindle narrowed and dimmed; rim was thick, white and outside the
  marker -> measured the ring texture's line at 0.87 and sized by it. Lesson: measure where a ring texture draws its
  line before sizing it to a gameplay radius.
- BUILD 8: hit was "a flash and then bare crystal" -> swirl shells, dark chips, HoldGlints and HoldDust.
- BUILD 9: from behind the caster the hit was a 30-pixel blob -> Pillar (upright needle 0.2 s); the swirl ring
  "outlived the flash and read as a bubble standing around the target's head" -> life 0.2-0.27; wake blades were solid
  blue objects near the camera -> 20 % smaller.
- Lead review BUILD 9: "ours is the odd one out, and not only by size": the head "has no body of its own: a star on a
  braided thread"; "the hold is crystal objects on a ring with almost no soft matter". Prescription: a head with a
  body 2-3 studs across with a turning inner layer and a colour body at negative LightEmission round a small white
  core; the wake as one closed tapering body; soft cold matter and a drifting sparkle field; bolder dark accents.

Round 2 Phase B (BUILD 10-14, 74): pair shots in ONE recording beside ICESHOT-1, ARZIE-BLUE, FIREBALL.
- The "finished" BUILD 9 measured STILL (motion 1.53 vs 6.61) and NO SPARKLE (twinkle 3.3 vs 52.8), NO HOT CORES, no
  dark matter, flight cover 1 % vs 58 %. BUILD 10: BodyFill + BodyTurn, teardrop turned round, WakeBody, ColdMist,
  cloud mass and swooshes replacing the swirl shells, SparkField (90), chunks, GroundRoll, BackPlume, shackles + halo.
  Motion rose to ~5 vs ~7, twinkle to ~31 vs ~54.
- Discovery: the catalogue "swirl" flipbooks are thin arcs: "at 2 to 3 studs they are specks, and a shell built from
  them never read". Lesson: look at every flipbook at the size you will use it; the visible part of many is a third
  of the quad.
- BUILD 11: the core was a flat pale disc over the target -> CoreGlow smaller and dimmer, CoreSpikes carry the white;
  crown 13 % near-white -> crystal emissive and tint lowered.
- BUILD 12-13: line-up v1 had ours as the odd one out, "grey soot at +0.5 s" -> soft dark twins from ink to shade blue;
  NovaShell / NovaShellDeep / NovaGlow added for volume at distance; more and longer glints. NO SPARKLE and NO HOT
  CORES cleared.
- BUILD 14: navy chunks were "black lumps in the rooted player's face" and on a light floor -> shade blue, 9 of 0.6
  instead of 14 of 0.95, tier 2.
- Lead review BUILD 14: "The flight row is the weak one, and it is a use fault, not a taste point ... A rooting skill
  shot is dodged by its flight picture; the target sees it head-on, where a thin lance is a dot. Phase B never filmed
  that view."

Round 2 Phase C (BUILD 15-17, 75): the flight read.
- Before: on a pale floor the shot was a pale dot to the target until 3/4 of the flight, "a white four-point star on a
  white floor"; cause on stills: the additive white tip layers covered the blue body head-on.
- BUILD 15-16: fins, FrontFace, FrontRim on the hit width, FrontCorona, TipStar 1.5 -> 0.95, WakeBody to deep blue at
  Br 1.5 (at Br 4 the mid-blue strip came out near white), WakeDark on `trail_tapered_toon_v` (the soft strip "shows
  about a third of its width ... a haze round a hairline at 56 studs"), floor cue; FlashBlue + larger FlashDark behind
  the white flash (contact was "white on white"); plume blue (was grey); chunks moved to three outward root emitters.
  Three variants tuned side by side in one frame (`d5td_tune_*`).
- BUILD 17: the new dark blade's end stood as a navy wedge in the first-person view for 0.3 s -> cut to 0.2 s at a hit.
- Measured cost: beside FIREBALL the flight now flags DIM and OBJECT, NOT LIGHT (the blade darkens 33-52 % of its
  pixels on a mid-grey floor). Lead: "That is the price of a shot that can be found on a pale floor; a game with dark
  maps only would turn the wake back toward light." Lesson: choose the wake's blend by the game's maps, and say so.
- Still open (scorecard): at the references' distance the hit stays SMALL, SHORT, HARD EDGES, NO HOT CORES (0.4 %
  near-white vs 1.2-1.6 %); no fine inner line work in the shell; glints leave the ring by a few studs only (twinkle
  27-30 vs 48-54); three long frames (49-71 ms) at contact +0.4 to +0.6 s on BUILD 15-17, unexplained; 302 live
  instances per shot.

LIFECYCLE 2 (behaviour only): hard cancel removes the frozen tint; `shot.ended` / `onEnded`; the stage wall leaves
with the last shot fired at it.

---------------------------------------------------------------------------------------------------------------------

## 7. Anti-patterns seen in this demo's history (and the fix)

| Looked like | Cause | Fix used |
|---|---|---|
| A launch and a hit, no projectile | 11-stud demo shot, 0.19 s of flight | default shot 47.5 studs / 0.79 s; film the flight as its own phase |
| A hairline with a white dot at range | head = star on a thread, no body | colour body 3-4.4 studs (LE -1 deep), turning smoke inside, small white core |
| White dot / white star on a pale floor head-on | additive tip layers cover the body; additive on pale = white | layers ACROSS the travel line in alpha-blended blue (face, rim, corona), white made smaller and dimmer |
| A pale streak side-on on a pale floor | soft trail strip shows a third of its width; mid blue at Br 4 = white | deep blue WakeBody at Br 1.5 + hard tapered dark blade (`trail_tapered_toon_v`, Stretch, constant width) |
| A uniform white bar in flight | wide bright spindle | spindle narrowed and dimmed (Br 12, Transp 0.2-0.35), colour in the falloff |
| "Pale, hard-topped slab" trail | X-flowing strip on a Trail (lies sideways) | use the `_v` twins on Beams / Trails |
| Stray dark blobs beside the effect | off-centre texture 11448304274 | replaced; preview every texture at its real size before giving it a job |
| A "magic circle" on the floor | drawn fern pattern on a ground decal | the floor carries an edge (ring), a dark star under the crystal and soft frost, not a picture |
| The hit has no peak | no dip, stakes all up at once | DIP frame from a look-ahead ray, 2-3 frame angular flash, ordered eruption with overshoot |
| A flash and then bare crystal | no soft matter, no volume | cloud mass (smokeB, smokeRoll) with RotSpeed, nova shell to the root radius, sparkle field, mist shells |
| Thin specks instead of a shell | "swirl" flipbooks are thin arcs | cloud books for mass; thin arcs only as a LINE at LE 1 |
| A flat pale disc over the target | big over-bright spec | CoreGlow 2.2 -> 0.8 at Br 8; white carried by small spiky burstCore at Br 30 |
| A bubble standing round the head | swirl ring outlived the flash | shells leave in 0.2-0.27 s |
| Grey soot / grey plume | ink or navy SOFT twins; hot -> pale plume at Br 3 | soft twins in shade #1c3a9a; plume #5f8ff5 -> #3d6fe8 LE 0.4 Br 1.6 |
| Black lumps in the rooted player's face | navy chunks thrown from the hit in a full sphere | shade-blue chunks born outside the view, thrown outward and up; dark chips Back |
| A navy wedge in first person at contact | dark wake blade fading over 0.5 s at the target | WakeDark life cut to 0.2 s on a character hit |
| The crown near-white, objects not ice | crystal emissive too high | Emissive 2.4 / tint #93c2ff; white only on the cracked twins |
| A dead 1.2 s hold, unannounced break | nothing moves, no countdown | closing noose rings, shimmering rim, glints, dust, climbing glints, crack at 0.88, break at 1.2 |
| A hold of hard objects, not energy | only crystal | soft cold matter around it (GroundRoll, RimMist, HoldDust, plume) |
| Caster tinted blue / ring round the caster's head | release light at the hand, ring born at the hand | light 3 studs ahead, Range 5; rings thrown forward with Speed 26-30, Drag 7 |
| Lance pops into full length at the hand | fixed-length mesh | length = min(L, travelled); fins grow over 3 studs; trails enabled after TrailZ + 0.2 |

Echoes of the Hollow Purple faults the client named: big textured billboards and ground decals (here: the frost-patch
decal and big soft discs failed; layered small sprites with dark twins worked), thin particle volume (here: STILL /
NO SPARKLE until mass + 90-dot field), a camera that stopped at every key (here: one hit-stop of 0.06 s on the contact
frame only, short decaying shake).

---------------------------------------------------------------------------------------------------------------------

## 8. Reusable recipe (Luau skeleton, kit API as the module uses it)

> **Untested as written.** This skeleton was assembled from the shipped module for this page and has never been run
> as a module. The module is the tested source: where they disagree, the module wins. Run the compile sweep
> (`SKILL.md` section 3) and film it before you trust it.

`[LOOK]` = carries the look, change only with a reason and a before / after board. `[SAFE]` = re-colour / re-scale
freely within the stated relation.

```lua
local Kit = require(game.ReplicatedStorage.VFXSkill.VFXKit)
local E = Kit.emitter
local C = { pale = "#b0d1ff", mid = "#719cff", deep = "#3271ff", navy = "#252f59", ink = "#0a102b",
	hot = "#dcebff", shade = "#1c3a9a" }            -- [SAFE] hue; keep the 7-step value ladder and roles [LOOK]
local HIT_W = 2; local HEAD_W = 1.5 * HIT_W           -- [LOOK] head sized from the real hit width
local RING_CRISP = 0.87                               -- [LOOK] measured line position of ringCrisp

local function buildBody(k)                           -- pivot = tip, -Z = travel
	local m = Kit.root("BODY")
	local L = 7 * k                                   -- [SAFE] length; everything below follows L and k
	local tip  = Kit.attachment(m.PrimaryPart, "Tip",  CFrame.new(0, 0, -0.1))
	local head = Kit.attachment(m.PrimaryPart, "Head", CFrame.new(0, 0, L * 0.22))
	local mid  = Kit.attachment(m.PrimaryPart, "Mid",  CFrame.new(0, 0, L * 0.5))
	local flat = { Speed = 0.02, Direction = "Front", Orientation = "VelocityPerpendicular" } -- across the line
	local function X(att, s) for a, v in pairs(flat) do if s[a] == nil then s[a] = v end end return E(att, s) end
	-- colour body: alpha / darkening, never additive [LOOK]; Rate x Life ~ 2-3 live copies [LOOK]
	E(mid, { Name = "Teardrop", Loop = true, Locked = true, Texture = 15268229875, Rate = 20, Life = 0.15,
		Size = L * 0.6, Squash = -0.4, Rotation = -90, Speed = 0.02, Direction = "Front",
		Orientation = "VelocityParallel", Transparency = { { 0, 0.1 }, { 1, 0.3 } }, Color = C.deep, LE = -1, Brightness = 8, ZOffset = -0.4 })
	E(head, { Name = "BodyFill", Loop = true, Locked = true, Texture = 16879789169, Rate = 18, Life = 0.16, Size = 3.6 * k,
		Transparency = { { 0, 0.15 }, { 1, 0.3 } }, Color = C.deep, LE = -1, Brightness = 7, ZOffset = -0.6 })
	E(head, { Name = "BodyTurn", Loop = true, Locked = true, Texture = 16867387523, Flipbook = "4x4", Rate = 12, Life = { 0.22, 0.3 },
		Size = { { 0, 1.9 * k }, { 1, 2.6 * k } }, Rotation = { -180, 180 }, RotSpeed = { -320, 320 },
		Transparency = { { 0, 0.15 }, { 0.6, 0.35 }, { 1, 1 } }, Color = { { 0, C.deep }, { 1, C.shade } }, LE = 0, Brightness = 2, ZOffset = 0.2 })
	X(head, { Name = "FrontFace", Loop = true, Locked = true, Texture = 16879789169, Rate = 16, Life = 0.16, Size = 4.4 * k,
		Transparency = { { 0, 0.15 }, { 1, 0.3 } }, Color = C.deep, LE = -1, Brightness = 7, ZOffset = -0.3 })
	X(tip, { Name = "FrontRim", Loop = true, Locked = true, Texture = 133650067075481, Rate = 14, Life = 0.16,
		Size = HEAD_W / 2 / RING_CRISP * k, Rotation = { 0, 360 }, Transparency = { { 0, 0 }, { 1, 0.15 } },
		Color = C.shade, LE = 0, Brightness = 1, ZOffset = 0.8 })
	X(tip, { Name = "BowPulse", Loop = true, Locked = true, Texture = 16892247104, Rate = 1 / 0.18, Life = 0.2,  -- [SAFE] period
		Size = { { 0, 0.6 * k }, { 0.6, 3.0 * k }, { 1, 3.5 * k } }, Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } },
		Rotation = { 0, 360 }, RotSpeed = 140, Color = C.mid, LE = 1, Brightness = 5 })
	-- the white: small and bright, in the middle of the blue [LOOK]
	E(tip, { Name = "TipStar", Loop = true, Locked = true, Texture = 13903581452, Rate = 30, Life = 0.07,
		Size = { { 0, 0.95 * k }, { 1, 0.7 * k } }, Rotation = { 0, 90 }, RotSpeed = { -260, 260 }, Color = C.pale, LE = 1, Brightness = 14, ZOffset = 1 })
	E(tip, { Name = "TipCore", Loop = true, Locked = true, Texture = 7216852934, Rate = 24, Life = 0.08, Size = 0.8 * k,
		Color = C.pale, LE = 1, Brightness = 20, ZOffset = 1.2 })
	E(head, { Name = "HeadDark", Loop = true, Locked = true, Texture = 16879789169, Rate = 16, Life = 0.14, Size = 3.2 * k,
		Transparency = { { 0, 0.25 }, { 1, 0.4 } }, Color = C.shade, LE = 0, ZOffset = -1.5 })
	-- wake: closed body + hot line + hard dark blade, pairs 1.2k behind the tip [LOOK]
	local tz = 1.2 * k
	local function pair(w, n) return Kit.attachment(m.PrimaryPart, n .. "A", CFrame.new(w, 0, tz)),
		Kit.attachment(m.PrimaryPart, n .. "B", CFrame.new(-w, 0, tz)) end
	local b0, b1 = pair(1.9 * k, "Body")
	Kit.trail(m.PrimaryPart, b0, b1, { Name = "WakeBody", Loop = true, Texture = 119510624181363, TextureMode = "Stretch",
		Life = 0.42, Width = { { 0, 1 }, { 0.4, 0.62 }, { 1, 0.05 } }, Transparency = { { 0, 0 }, { 0.5, 0.25 }, { 1, 1 } },
		Color = { { 0, C.deep }, { 0.5, C.deep }, { 1, C.shade } }, LE = 0, Brightness = 1.5, FaceCamera = true }):SetAttribute("TrailZ", tz)
	local c0, c1 = pair(0.5 * k, "Core")
	Kit.trail(m.PrimaryPart, c0, c1, { Name = "WakeCore", Loop = true, Texture = 16892453445, TextureMode = "Stretch",
		Life = 0.32, Width = { { 0, 1 }, { 0.35, 0.55 }, { 1, 0.1 } }, Transparency = { { 0, 0 }, { 0.3, 0.25 }, { 0.7, 0.6 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 0.2, C.pale }, { 1, C.mid } }, LE = 1, Brightness = 4, FaceCamera = true }):SetAttribute("TrailZ", tz)
	local d0, d1 = pair(1.6 * k, "Dark")       -- pale maps: keep; dark-only maps: may turn back toward light [SAFE by map]
	Kit.trail(m.PrimaryPart, d0, d1, { Name = "WakeDark", Loop = true, Texture = 124480285398384, TextureMode = "Stretch",
		Life = 0.5, Width = 1, Transparency = { { 0, 0.05 }, { 0.5, 0.3 }, { 1, 1 } },
		Color = { { 0, C.shade }, { 1, C.navy } }, LE = 0, Brightness = 1, FaceCamera = true }):SetAttribute("TrailZ", tz)
	-- shed in world space (not Locked), Rate >= speed / 3 [LOOK]; twinkle = multi-hump size curve [LOOK]
	local shed = Kit.carrier(m, "Shed", CFrame.new(0, 0, L * 0.6), Vector3.new(1.4 * k, 1.4 * k, L * 0.7))
	E(shed, { Name = "Glitter", Loop = true, Texture = 17334135713, Rate = 46, Life = { 0.55, 1.1 },
		Size = { { 0, 0.16 }, { 0.3, 0.07 }, { 0.5, 0.15 }, { 0.75, 0.06 }, { 1, 0 } }, Speed = { 0.5, 3 }, Spread = 180, Drag = 1.5,
		Accel = Vector3.new(0, -7, 0), Shape = "Box", Color = C.pale, LE = 1, Brightness = 15 })
	Kit.light(head, { Name = "TravelLight", Tier = 2, Loop = true, Color = C.deep, Range = 9, Peak = 1.0, In = 0.05, Out = 0.1 })
	return m
end

local function buildBurst(k)                          -- -Z = surface normal, toward the shooter
	local m = Kit.root("BURST")
	local a = Kit.attachment(m.PrimaryPart, "Hit")
	-- 2-3 white frames INSIDE larger blue + shade shapes [LOOK]
	E(a, { Name = "FlashStar", Texture = 16504055084, Flipbook = "2x2", FlipMode = "Random", Count = 1, Life = 0.055,
		Size = { { 0, 4.6 }, { 1, 6.2 } }, Rotation = { -180, 180 }, Color = C.pale, LE = 1, Brightness = 12, ZOffset = 2.5 })
	E(a, { Name = "FlashBlue", Texture = 16504055084, Flipbook = "2x2", FlipMode = "Random", Count = 1, Life = 0.15,
		Size = { { 0, 6.4 }, { 1, 9.4 } }, Rotation = { -180, 180 }, Transparency = { { 0, 0 }, { 0.5, 0.1 }, { 1, 1 } },
		Color = C.deep, LE = 0, Brightness = 2, ZOffset = 2.2 })
	E(a, { Name = "FlashDark", Texture = 127136593142768, Count = 1, Life = 0.18, Size = { { 0, 5.8 }, { 1, 9.0 } },
		Rotation = { -180, 180 }, Transparency = { { 0, 0.05 }, { 0.6, 0.3 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1, ZOffset = 1.4 })
	-- turning coloured mass + its shade twin, in front of any hero mesh [LOOK]
	E(a, { Name = "ColdMass", Texture = 16867387523, Flipbook = "4x4", Count = 4, Delay = 0.02, Life = { 0.45, 0.7 },
		Size = { { 0, 3.2 }, { 0.25, 5.6 }, { 1, 7.0 } }, Rotation = { -180, 180 }, RotSpeed = { -220, 220 }, Speed = { 1, 4 },
		Spread = 180, Drag = 3, Transparency = { { 0, 0.1 }, { 0.4, 0.35 }, { 1, 1 } }, Color = { { 0, C.mid }, { 1, C.deep } },
		LE = 0, Brightness = 3, ZOffset = 3 })
	E(a, { Name = "ColdMassDark", Texture = 16867387523, Flipbook = "4x4", Count = 3, Delay = 0.02, Life = { 0.4, 0.65 },
		Size = { { 0, 3.4 }, { 0.4, 6.0 }, { 1, 7.4 } }, Rotation = { -180, 180 }, RotSpeed = { -200, 200 }, Speed = { 1, 5 },
		Spread = 180, Drag = 3, Transparency = { { 0, 0.1 }, { 0.5, 0.35 }, { 1, 1 } }, Color = C.shade, LE = 0, Brightness = 1.5, ZOffset = 2.2 })
	E(a, { Name = "CoreSpikes", Texture = 7216852934, Count = 2, Delay = 0.03, Life = { 0.24, 0.3 },
		Size = { { 0, 3.6 }, { 1, 1.6 } }, Rotation = { -180, 180 }, RotSpeed = { -120, 120 },
		Transparency = { { 0, 0 }, { 0.7, 0.2 }, { 1, 1 } }, Color = C.hot, LE = 1, Brightness = 30, ZOffset = 3.8 })
	-- nova line to the gameplay radius in ~0.1 s [SAFE: final size = radius]
	E(a, { Name = "NovaShell", Texture = 104922764134050, Flipbook = "4x4", Count = 4, Delay = 0.02, Life = { 0.34, 0.5 },
		Size = { { 0, 2.6 }, { 0.3, 7.2 }, { 1, 8.6 } }, Rotation = { -180, 180 }, RotSpeed = { -200, 200 },
		Transparency = { { 0, 0.05 }, { 0.4, 0.4 }, { 1, 1 } }, Color = { { 0, C.hot }, { 1, C.mid } }, LE = 1, Brightness = 6, ZOffset = 2.8 })
	-- three scales of thrown matter; the field outlives the ring [LOOK]
	E(a, { Name = "Streaks", Texture = 7922645282, Count = 26, Life = { 0.3, 0.7 }, Size = { { 0, 0.7 }, { 1, 0.18 } },
		Speed = { 22, 70 }, Spread = 180, Drag = 5.2, Orientation = "VelocityParallel", Color = C.pale, LE = 1, Brightness = 20 })
	E(a, { Name = "SparkField", Texture = 17334135713, Count = 90, Life = { 0.9, 2.0 },
		Size = { { 0, 0.42 }, { 0.15, 0.14 }, { 0.3, 0.36 }, { 0.5, 0.12 }, { 0.7, 0.3 }, { 0.85, 0.1 }, { 1, 0 } },
		Speed = { 26, 82 }, Spread = 180, Drag = 6.2, Accel = Vector3.new(0, -2.5, 0), Color = C.pale, LE = 1, Brightness = 15 })
	-- the far read: an upright needle for 0.2 s [LOOK for any hit seen from 45+ studs]
	local up = Kit.attachment(m.PrimaryPart, "Pillar", CFrame.new(0, 3.4, 0))
	E(up, { Name = "Pillar", Texture = 16879840263, Count = 1, Delay = 0.02, Life = 0.2,
		Size = { { 0, 3 }, { 0.25, 7.5 }, { 1, 8.5 } }, Transparency = { { 0, 0 }, { 0.45, 0.2 }, { 1, 1 } },
		Color = { { 0, C.hot }, { 1, C.mid } }, LE = 1, Brightness = 9, Orientation = "FacingCameraWorldUp", ZOffset = 2.2 })
	Kit.light(a, { Name = "BurstLight", Tier = 2, Color = C.mid, Range = 11, Peak = 2.6, In = 0.02, Out = 0.22 })
	if k ~= 1 then Kit.rescale(m, k) end
	return m
end

-- fire: swept ray, dip one frame early, contact on the hit callback (see L1162-1258 for the full version)
local function fire(T, from, to, speed)
	local dir = (to - from).Unit
	local body = T.BODY:Clone(); body:PivotTo(CFrame.lookAt(from, from + dir)); body.Parent = Kit.container()
	local loop = Kit.loop(body, {})
	local dipped = false
	Kit.projectile({ carrier = body, from = from, to = from + dir * 90, speed = speed,
		onStep = function(pos, look)
			-- (enable each trail once travelled >= TrailZ + 0.2; grow the hero mesh with distance)
			if not dipped then
				local ahead = workspace:Raycast(pos, look * (speed * 0.035))
				if ahead then dipped = true; Kit.spawn(T.DIP, CFrame.lookAt(ahead.Position + ahead.Normal * 0.3, ahead.Position + ahead.Normal * 1.3), {}) end
			end
		end,
		onHit = function(pos, normal, hit)
			loop:Stop()
			local burst = Kit.spawn(T.BURST, CFrame.lookAt(pos + normal * 0.25, pos + normal * 1.25), {})
			Kit.hitStop(nil, 0.06, { burst.instance }, 0.05)                                  -- [LOOK] one short stop
			Kit.flash({ Brightness = 0.1, Contrast = 0.06, Tint = "#e2efff", In = 0.015, Out = 0.14 })
			Kit.shake(0.32, 0.28); Kit.fovPunch(-3, 0.03, 0.26)                             -- [SAFE] by weight of the hit
		end })
end
```

What to keep when re-skinning (fire, poison, holy): the template split and event spawning; the head across the line
with a non-additive colour body and a small white core; the closed wake + hot line + hard dark blade; dark-frame ->
2-3 white frames inside larger coloured / dark shapes; turning mass in front of the hero object; nova to the gameplay
radius; a 90-dot drifting field with multi-hump size curves; an upright far-read needle; an area that is drawn on its
radius, counts down and ends on the gameplay frame; dark twins in a saturated dark of the hue (not black / grey).

---------------------------------------------------------------------------------------------------------------------

## 9. Self-review questions (answer each from a real-time film, yes / no)

1. Does the default demo shot fly 45 studs or more, and is the flight filmed as its own phase?
2. From the TARGET's own camera (first person, eye height) on a PALE floor, is the incoming shot findable at 0.25,
   0.5 and 0.75 of the flight as a coloured shape with a hot centre, not a white dot on white?
3. Side-on at 56 and ~100 studs on both a pale and a dark floor, can you tell front from back and speed from one frame?
4. Does the shot grow out of the hand (no full-length pop, no trail streak from the release point), and does nothing
   of the launch cross the caster's head or light the caster?
5. Is there a dark frame immediately before contact and are the white flash frames only 2-3 frames, sitting inside a
   larger coloured / dark shape (no white-on-white contact on a pale floor)?
6. At +0.1 s is there a turning coloured VOLUME (not a flat disc, not bare objects), and at +0.5 s does sparkle still
   drift past the area edge?
7. Does the gameplay area's edge land on the real radius (checked against a marker ring from above), and does the
   duration show as a countdown that ends on the exact frame the state ends?
8. Is something moving through the whole hold (no frozen stretch longer than ~0.2 s)?
9. From behind the caster at 45-90 studs, does the hit read in the first 0.2 s (needle / plume / tall side away from
   the caster)?
10. From the affected player's first-person view, does nothing fly at the camera and does no dark wedge, chunk or mist
    hang in the view after ~0.2 s?
11. Does every bright layer have a darker partner, and does every soft dark read as the hue's dark (blue), not grey soot?
12. Do the three endings (character, surface, miss at max range) look different, and does the miss end without a flash?
13. At quality 1 are the head, wake, flash, hero object and area edge all still there?
14. With two casts 6 s apart, is the scene empty (0 live instances) before the second contact, and do replay x2, five
    overlapped, soft and hard cancel (in flight and in the tell) all end at 0?
15. Put beside the best reference at the same distance AND scale-matched: would a stranger pick ours as the odd one out
    for quality? (If yes, it is not finished.)
