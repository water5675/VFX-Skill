# DEMO-ORB: Tidal Core (a charge objective)

Status: **BUILD 6** (marker `DEMOORB-B6`, round 2, 2026-12-05), module `skill/examples/DemoOrb.luau`, templates
`DEMO-ORB`, `-SUMMON`, `-SURGE`, `-LASHHIT`, `-RELEASE`, `-CANCEL` in `ReplicatedStorage.VFXSkill.Effects`.
Scorecard: `evaluation/scorecards/DEMO-ORB.md` (round 2: 75 / 100). Captures: `captures/demos/DEMO-ORB/`
(round 1 prefix `d4`, round 2 prefix `d4x`), videos in `captures/demos/_video/`.

BUILD 6 has **no mesh and no code-made texture**: every layer is a particle, beam or trail on a reference-pack
texture of the place (ids in `Demo.PLACE_TEXTURES`; catalogue `references/reference-textures.md`).

## Entry point, states, replay and reset

| Call | What it does |
|---|---|
| `Demo.build(force?)` | Builds the six templates (Edit mode or client). Rebuilds when `Demo.BUILD` differs or `force`. |
| `Demo.start(opts) -> h` | Client. `opts.cf` (default the stage's `Marks.Float`), `opts.charge` 0..1 (default 0), `opts.quality` 1..3, `opts.speed` (slow-motion review), `opts.only` (isolation subset: `dark`, `lines`, `sparkle`, `body`, `rings`, `floor`), `opts.summon = false` (start steady, no summon one-shot), `opts.manual` (no frame connection: call `h:Step(dt)`). |
| `h:SetCharge(x)` | Live charge, smoothed over about 0.2 s, no restart. Crossing 1/3, 2/3 and 1 fires a surge. |
| `h:Surge({ dir? })` | A surge now (core flare, ring, lash to the camera's side, small hit). |
| `h:MoveTo(cf)` | Carried: rigid layers follow, world-space layers lag. |
| `h:Dismiss({ cancelled = bool })` | The two endings. Released: 0.34 s dip, then the release on the exact frame. Cancelled: 0.62 s drain. |
| `h:Stop(hard?)` | `true`: everything gone this frame. `false`: cancelled ending when the charge is under 1, release at 1. |
| `Demo.setCharge / surge / dismiss / current` | The same on the current orb. |
| `Demo.play(opts)` | DemoRunner contract: summons at `Marks.Float` (charge 0.5); a second call releases it. **Replay** = call it again. |
| `Demo.reset()` | Hard-stops every orb and puts the stage Target back. `Demo.liveCount()` must then be 0. |

States: **low** (charge < 1/3), **mid** (< 2/3), **full** (>= 2/3), **release-ready** (1).

## Use and context

**Game situation.** A capture-and-charge objective in an arena. A core floats at a fixed point (the stage's
`Marks.Float`, 6 studs above the floor). Players stand near it and channel; the charge rises from 0 to 1. At full it
releases (the round's payoff); if the channel breaks before that, it is cancelled. It is on screen for tens of seconds,
seen by everyone from 10 to 120 studs and from every side, with fights right next to it.

### Use card

| Question | Answer | Design consequence |
|---|---|---|
| The one verb | charge (fill up), then release | The hero is a **glass globe that fills**: a tide of saturated blue rises inside a globe drawn in thin lines of light, with a glowing waterline. The charge is the level, readable from any side. |
| How often, overlap | one per arena, always on for tens of seconds; never overlaps itself | No global beat, no whiteout in idle; loop layers have unrelated periods (ring precession 13.1 / -19.7 / 8.3 deg/s with nutation, random flipbook starts). Surges are events (thresholds, call, the warning at full), not a pulse. |
| Who reads it, what they learn | everyone in the arena: where is it, how full, is it about to go | State is told by **structure, not exposure**: lit latitude lines under the waterline (1 / 3 / 5), gyro rings 1 / 2 / 3, the orange release ring and lens streak at 1, the floor seal radius 3.5 to 9, intake streams 2 / 4 / 6. The value range is the same at every charge. |
| Camera and distance | third person, 10-120 studs, all sides, from above on ledges | Far read: a white core in a blue body in a navy halo, rings of light, a seal on the floor (`d4xw_final_distance.jpg`). Near read: latitude lines, crescents and dotted arcs whirling inside, sparkles on the glass, ring beads. |
| Where it lives | fixed in the world (can be carried by a scripted mover) | Locked particles and beams follow the root rigidly; specks, floor ripples, ring-bead sparks lag; the seal re-finds the floor every frame. |
| Gameplay shape | the channel range (assumed 9 studs) and the charge level | The floor seal grows to the channel radius at full; the release wave stops at the range (the payoff's size goes up, a 17-stud column, not out). |
| What else is on screen | players fighting beside it, their effects, bright sky or night | Globe 6.2 studs across, rings to 8.5, orange ring 9.4; a negative-LightEmission halo frames it on a bright sky; it does not cover a rig beside it (`d4xx_final_use.jpg`). |

### Reactions

| Varies | States or range | What changes in the effect | What stays the same | Input |
|---|---|---|---|---|
| Charge | 0 .. 1 | The tide and its waterline rise; latitude lines under the waterline turn from faint deep blue to bright ice; rings 1 / 2 / 3; at 1 the orange ring locks round the equator on a slow precession and a lens streak flickers; seal radius 3.5 / 6 / 9; streams 2 / 4 / 6; mote, sparkle and dotted-arc rates | white core size and brightness, glass outline, navy halo, palette | `h:SetCharge(x)`, `opts.charge` |
| Surge | on call; crossing 1/3, 2/3, 1; every 2-3 s while at 1 | Core star flares, one thin ring and one broken ring, rings spin up and ease back, a lash snaps out in 0.07 s across the camera's view (alternating sides, 7-8.5 studs) and ends in a small hit (star, ring, orange sparks, glitter); at 1 the orange ring clamps and flares | the body's value range (the globe does not white out) | `h:Surge()` |
| Carried | moving / still | Rigid: globe, rings, core, arcs, streams' top ends. Lag: specks, floor ripples, bead sparks. | | `h:MoveTo(cf)`, `Demo.carry` |
| End | released / cancelled | **Released:** a 0.34 s dip (a ring of arcs closes on the core, rings and seal draw in, light drops), then on the hit frame a white flash 0.12 s, star, starburst, shock ring, a 17-stud column of light with a jet of spindles, a floor wave with an orange rim out to the channel range, orange sparks, shards; follow-through of glitter, sparkles and a dark cloud to about +1.3 s. **Cancelled** (0.62 s): rings fold in, the tide drains out of the bottom, a navy puff, dim sparks, a splash ring on the floor; no flash, no orange. | | `h:Dismiss({ cancelled })` |

### Difference table (nearest reference: ORB)

| Axis | ORB | Tidal Core | Different? |
|---|---|---|---|
| Silhouette and motif | a flat camera-facing compass sigil in a dark cloud halo, grid funnel above | a globe of latitude lines filling with a tide, three gimbal rings, a seal on the floor | yes |
| Texture families | sigils, crescents, dotted rings, glare, dark glows | thin rings laid flat as latitudes and waterline, ring beams, ripple flipbooks, sparkles; shares the crescent, two dotted flipbooks, the glare and the two dark glows with ORB | partly |
| Motion types | orbiting crescent arcs, glare flicker, halo churn | rising / draining tide, gimbal precession with nutation, latitude lines turning, inward ripples and streams, rising motes, a lash | yes |
| Colour and value | indigo-violet lit body, dark halo, white sigil | deep blue body (not additive), white core, cyan line work, navy halo, one orange ring | partly (same dark-halo / hot-core structure) |
| Timing structure | 1 s entry, 2-3 s exit, no reaction | summon, live state changes, threshold surges with a hit, a dip-and-release climax, a quiet cancel | yes |

3 of 5 axes differ fully. **Share of layers from one reference:** 7 of the 35 layer kinds in the main template start
from an ORB layer (DarkHalo, DarkSmoke, Swirl, DotArcs, DotRings, Glare, FloorShade), 2 of the 36 one-shot layers
(HitDark, DarkCloud): about a fifth. **Swap test:** as a held palm orb or a projectile it would not fit: a level that
fills, rings that lock on and a floor seal only mean something on an object people charge in one place.

## Layers (BUILD 6)

Every texture is a reference-pack texture ("pack"). "Started from" names the reference layer whose numbers the recipe
began with; "own" means our own recipe on a pack texture. Tier = lowest quality that keeps the layer.

### Main template `DEMO-ORB` (36 emitters, 44 beams, 3 trails, 1 light)

| Layer | Kind | Texture (pack id) | Started from | Key numbers | Tier |
|---|---|---|---|---|---|
| DarkHalo | emitter, LE -1 | 448862775 | ORB "Dark" (LE -1, Br 0.3, rate 3 x life 3) | Size 5.2, Br 0.3, RotSpeed 100-125 | 1 |
| DarkSmoke | emitter, LE -4 | 7216852031 | ORB "Dark" (cloud) | Size 2.6 -> 6.2, Br 0.6, 3 alive | 2 |
| GlassFill | emitter, LE -1.5 | 7216852031 | R6-AURA cloud by way of the aura demo (LE -1.5, Br 9) | Size 3.97, Br 6, `#2463ea` | 1 |
| Haze | emitter, additive, behind the halo | 12386378844 | own | Size 8.5, Br 1.2, fade 0.5 | 2 |
| Rim | camera-facing broken outline | 14850595833 | own | Size r / 0.88, Br 1.0 | 1 |
| RimFine | camera-facing crisp outline | 16877946118 | LQ-FLAMECROWN floor ring (rate 3, life 1, Br 1.3) | Size r / 0.65, Br 0.8 | 2 |
| Lat1-5 | flat rings at five heights (latitudes) | 16877946118, 15269685466, 14850595833 | own | lit `#8fe6ff` Br 2.8 / unlit `#3d8dff` Br 2.0 | 1, 2, 1, 2, 1 |
| TideBody | emitter, LE -1.5 (primary) | 7216852031 | R6-AURA cloud (LE -4, Br 20) by way of the aura demo | Size 3.67 scaled by fill, Br 10, `#2f9cff` | 1 |
| TideGlow | emitter, additive | 12386378844 | own | Size 4.09, Br 2.6, fade 0.25 | 2 |
| Motes | rising specks in the tide | 8030760338 | R6-AURA specks (size 0.11, Br 18) | Size 0.16, Br 18, rate 14-44 | 2 |
| SurfaceRing / SurfaceLine | flat at the waterline | 139071870446239 / 14850595833 | own | Br 3 / 2.6 | 1 |
| SurfaceRipple | flat ripple flipbook 4x4 | 16877839414 | KING-AURA flat ripples (Br 8) | Size 0.4 -> 3.6, Br 2.5 | 2 |
| CoreDot | white-hot core | 12386378844 | own | Size 1.8, Br 16, same at every charge | 1 |
| CoreStar | crisp four-point star | 73245886600206 | KING-AURA flashes | Size 1.2 -> 1.7, Br 6 | 1 |
| Swirl | crescents whirling inside | 12713358087 | ORB "Lines" (RotSpeed 400-600, Br 2) | Size 1.9 -> 3.0, Br 2.4 | 1 |
| DotArcs | dotted arcs in random planes, 4x4 | 16877853821 | ORB "Circle1" (Br 30, size 0 -> 4) | Size 0.6 -> 3.4, Br 10 | 2 |
| DotRings | dotted clusters, 4x4 @20 | 13712002536 | ORB "wavering" (Br 10) | Size 0.4 -> 3.4, Br 8 | 2 |
| Glare | lens streak, only at 1 | 3052949762 | ORB "Glare" (Br 20, size 7.12) | Size 3.2, Br 1.0 | 1 |
| DipRing | the inhale before the release | 14850595833 | own | Size 9 -> 1.5 in 0.3 s | 1 |
| Twinkle | sparkles on the glass surface, 4x4 | 89272816038619 | GALACTIC-AURA sparkle (30 / s, Br 10) | Size peak 1.5, Br 8, rate 22-56 | 2 |
| Glint | hard glints on the glass | 73245886600206 | KING-AURA flashes | Size peak 0.65, Br 6 | 2 |
| Ring1-3, OrangeRing: Glow | 4 quarter-circle beams each | 1246346065 | GALACTIC / aura demo crescent ribbons (Br 3.2) | Width 0.42, Br 0.7 | 1, 2, 2, 1 |
| Ring1-3, OrangeRing: Line | 4 quarter-circle beams each | 16892471050 | own | Width 0.11, Br 1.9 | same |
| Ring beads | world-space sparks off a bead | 8030760338 | R6-AURA specks | Size 0.3, Br 14 | same |
| OrangeShed | sparks off the orange ring | 106048361727685 | own (GALACTIC / AQUA spindle) | Br 8 | 2 |
| Arc1-3 | crawling arcs (beams) | 113721094979137 | own | Width 1.0, Br 6 | 2 |
| Lash / LashGlow / LashCore | surge lash (3 beams) | 113721094979137 / 1246346065 / 16892471050 | own | Width 4.4 -> 2.2 / 1.7 -> 0.8 / 0.5 -> 0.22 | 1 |
| FloorShade | flat navy disc, LE -1 | 448862775 | ORB "Dark" laid flat | Size 6 / 0.7, Br 0.3, fade 0.6 | 1 |
| FloorRim | the channel range as crawling arcs | 14850595833 | LQ-FLAMECROWN floor ring (rate 3 x life 1) | Size 6 / 0.88, Br 0.9 | 1 |
| FloorSwirl | whirlpool | 13367229656 | GALACTIC-AURA swirl floor (6 / s, Br 5) | Br 1.0, RotSpeed 160-220 | 1 |
| FloorRipple | ripples running inward, world space | 16877839414 | KING-AURA flat ripples | Size 7.5 -> 1.2, Br 1.6 | 2 |
| PoolLight | PointLight | | | Range follows the seal | 2 |
| Stream1-6 | intake beams floor -> globe | 107728113301604 | R6-AURA limb steam (LE 1, Br 1) | Width 0.55 -> 0.22, Br 1.4 | 2 |
| Specks | inward motes, world space | 8030760338 | R6-AURA specks | Size 0.2, Br 14 | 3 |
| Spiral1-3 | summon trails | 16892512753 | own | Life 0.22, Br 5 | 2 |

Sizes above are for a seal of radius 6 and a full globe; the driver scales the tide, the seal and the rings.

### One-shot templates

| Template | Layers | Textures (pack) | Started from |
|---|---|---|---|
| `-SUMMON` (6 emitters, 1 light) | Streaks (18 spindles in), Point, PointDot, PopFlash, PopRing, PopSparkle | 106048361727685, 13903581452, 12386378844, 16879789169, 133650067075481, 89272816038619 | own (round 1) |
| `-SURGE` (5, 1 light) | SurgeFlash (Size 1.4 -> 3, Br 1.4), SurgeStar, SurgeRing, SurgeArcs, SurgeSparkle | 16879789169, 13903581452, 16877946118, 14850595833, 89272816038619 | own |
| `-LASHHIT` (5, 1 light) | HitDark (LE -1), HitStar, HitRing, HitSparks (orange), HitSpecks | 448862775, 13903581452, 16877946118, 106048361727685, 8030760338 | HitDark from ORB "Dark"; rest own |
| `-RELEASE` (16 emitters, 2 beams, 1 light) | ReleaseFlash, Star, Burst, ShockRing, Jet (30 spindles up), JetColumn + JetLine (beams to +17 studs), JetGlow, Sparks (orange), Shards, Glitter, Afterglow, DarkCloud (LE -3); on the floor WaveRim, WaveFoam, WaveOrange, WaveShade (LE -2), Spray | 16879789169, 13903581452, 16892247104, 133650067075481, 106048361727685, 107728113301604, 16892471050, 16010698693, 8030760338, 89272816038619, 7216852031, 16877946118, 16877839414 | DarkCloud from ORB "Dark"; WaveFoam from KING-AURA ripples; rest own |
| `-CANCEL` (4) | Puff (LE -0.5), Drain, DimSparks, Splash | 8187308218, 106048361727685, 8030760338, 16877839414 | own (round 1) |

### Brightness against sprite size (the cure for the white-out at full)

| Sprite half-width (studs) | Layers | Brightness |
|---|---|---|
| up to 0.3 | Motes, Specks, ring beads, HitSpecks, Glitter | 14-18 |
| 0.6 to 1.8 | CoreDot, CoreStar, Glint, Twinkle | 6-16 (CoreDot 16 is the only large-area white) |
| 2 to 4, thin line textures | Swirl, DotArcs, DotRings, latitudes, waterline, Rim | 0.8-3 on solid lines, 8-10 on dotted flipbooks (little coverage) |
| 4 and more, soft | TideGlow, Haze | 2.6 (fade 0.25), 1.2 (fade 0.5) |
| 3.7 to 5.2, body and halo | TideBody, GlassFill, DarkHalo, DarkSmoke | negative LE: Br 10, 6, 0.3, 0.6 (cannot add up to white) |

Nothing is multiplied by the charge except rates, ring count and lit lines. During a surge only the core star, the
dotted arcs and the glints scale with the flare; the sparkle layer does not (it drowned the halo, `d4xr` sheets).

Two facts learned here: (1) an additive soft glow (16879789169, 12386378844) is a small core in a big quad, so as a
body fill at globe size it does not show over stacked dark layers at any Brightness; the fill that works is the
smoke texture at **negative LE with high Brightness** (saturated, cannot bloom). (2) A flat ring whose texture has a
glow skirt (16877946118, ring at 0.65 of the sprite) draws a bright bar when seen edge-on; 14850595833 (ring at
0.88) stays a line.

## Timing

Summon 0.7 s: spiral trails and 18 spindle streaks converge (0-0.44 s), a star point (0.36), pop with flash and ring
(0.48), rings lock on one by one. Surge: lash out in 0.07 s, `-LASHHIT` on arrival, lash thins over 0.38 s, flash
0.18 s, rings 0.36-0.42 s. Released: dip 0-0.34 s, hit frame at 0.34 s (first visible on the next rendered frame,
`d4x_ba3_release.jpg` cell +0.36), flash 0.12 s, star peak at +0.08 s, column 0.36 s, wave 0.42-0.55 s, glitter and
dark cloud to about +1.3 s. Cancelled 0.62 s (puff fades by 0.9 s, `d4xt_final_cancel.jpg`).

## Revision log

### Round 2 (BUILD 6)

| Rev | Evidence before | Change | Evidence after |
|---|---|---|---|
| step 1 | BUILD 5 beside ORB: `d4xa_b5_pair_board.jpg`, `d4x_lineup_b5_light.jpg` / `_dark.jpg`. Smooth glow with white tube rings, a white disc at full, no fine scale; pair flags STILL (all three states at 10), NO SPARKLE (full), DIM and NO HOT CORES (mid). Ours was the odd one out for finish, not as a kind of thing. | | |
| b6a (first full pass) | the above | Rebuilt without meshes or own maps: latitude lines, negative-LE tide, small white core, thin ring beams, sparkle layers, designed floor seal, lash with a hit, dip-and-release with a column | `d4xd_b6a_pair_board.jpg`, `d4x_lineup_b6a_*.jpg`, `d4xg_b6a_surge_0_25x.jpg`, `d4xg_b6a_release_0_25x.jpg` |
| b6b (revision 1) | `d4xd`: over-corrected, the globe a black hole (darker 72-81 %, gain -19 to -25 at low and mid); floor arcs noisy; release payoff still small | Lighter tide colour, glass fill, floor arcs removed and seal lines thinner, release wave and column larger | `d4x_ba1_pair.jpg`, `d4x_ba1_surge.jpg`, `d4x_ba1_release.jpg`, `d4x_ba1_lineup_light.jpg` / `_dark.jpg` |
| b6c (revision 2) | `d4xh`: glass fill invisible (additive), hard edges at 26 (contrast 6.5 against 3.1) | Fill moved to negative LE + Brightness 6, Haze behind the halo, equator on the crisp arcs texture, floor ring back to arcs after a clean ring read as a "hula hoop" (`d4xl`), orange ring tilted and wider | `d4x_ba2_pair.jpg`, `d4x_ba2_surge.jpg`, `d4x_ba2_release.jpg` |
| method fix | `d4x_cull_check.jpg`: an emitter outside the camera's view has no particles; after a cut the halo (life 3 s) and body need 1 to 3 s to rebuild, 4x longer at 0.25x. Early cells of every line-up and 0.25x sheet up to here undersold both effects, ours more | Subjects kept on screen 2-3 s before their frames (`H.lineupPasses2`, a warm camera) | `d4xr_b6c_surge_025x.jpg`, `d4xr_b6c_release_025x.jpg` |
| b6d (revision 3, final) | `d4xr`: the surge's sparkle burst hid the halo for 0.3 s | Twinkle no longer scales with the flare, SurgeSparkle smaller | `d4x_ba3_pair.jpg`, `d4x_ba3_surge.jpg`, `d4x_ba3_release.jpg`, `d4xs_final_pair_board.jpg`, `d4x_lineup_final_light.jpg` / `_dark.jpg`, `d4xw_final_distance.jpg`, `d4xx_final_use.jpg`, `d4xt_final_cancel.jpg` |

### Round 1 (BUILD 2 to 5)

| Rev | Build | Evidence before | Change | Evidence after |
|---|---|---|---|---|
| 1 | B2 -> B4 | d4a boards: tide level weak at 80, orange ring a hairline at 40 | shell / rim dimmer, tide brighter, orange band wider | d4e_before_after_board_80/40/night80 |
| 2 | B3 -> B4 | d4c: surge lash a hairline, release sparks and cancel puff invisible, summon one-shot offset | lash, sparks, puff, drain bigger; root placed before the summon weld | d4f, d4g |
| 3 | B5 | coordinator message; d4e_full_close_10 beside b12_close_steady: an opaque toy object, code-made textures | carrying layers moved to reference-pack textures with ORB's numbers; dark partner | d4h, d4i |
| 4-7 | B5 | d4h-d4o | ring widths down, DarkCore, waterline line, disc texture removed, sparkle motes, lash wider, rings capped above the floor | d4k-d4u |

## Pair numbers (ours | ORB, `pair_metrics.py`, boxes in `d4x_pairs.py`)

| Frame | Build | cover % | darker % | gain | white-hot % | motion | twinkle % | contrast |
|---|---|---|---|---|---|---|---|---|
| 10 low | B5 | 67 / 72 | 39 / 42 | +3.2 / -0.4 | 4.7 / 5.2 | 1.96 / 4.75 | 33.2 / 49.4 | 1.96 / 2.99 |
| 10 low | B6 | 67 / 93 | 73 / 44 | -18.3 / +1.6 | 1.4 / 12.5 | 3.72 / 4.33 | 50.1 / 40.7 | 3.76 / 3.09 |
| 10 mid | B5 | 94 / 93 | 60 / 43 | -8.5 / +1.7 | 4.0 / 10.9 | 2.56 / 4.88 | 36.5 / 47.2 | 2.90 / 3.22 |
| 10 mid | B6 | 70 / 93 | 70 / 41 | -15.5 / +2.5 | 2.0 / 12.7 | 3.95 / 4.69 | 51.2 / 47.2 | 4.49 / 3.06 |
| 10 full | B5 | 92 / 93 | 38 / 44 | +9.5 / +1.7 | 16.2 / 12.1 | 2.09 / 4.70 | 23.4 / 49.7 | 1.73 / 3.07 |
| 10 full | B6 | 76 / 92 | 56 / 47 | -5.9 / +0.3 | 4.8 / 10.7 | 4.85 / 4.58 | 52.9 / 41.2 | 4.86 / 3.27 |
| 26 low | B5 | 48 / 50 | 68 / 40 | -11.9 / -1.3 | 0.6 / 4.1 | 1.65 / 2.51 | 28.6 / 17.5 | 4.39 / 3.14 |
| 26 low | B6 | 30 / 50 | 79 / 39 | -19.9 / -0.7 | 0.3 / 4.1 | 2.40 / 2.48 | 35.9 / 13.8 | 6.58 / 3.05 |
| 26 mid | B5 | 56 / 51 | 54 / 41 | -5.6 / -1.9 | 1.3 / 3.3 | 2.02 / 2.63 | 30.9 / 23.3 | 3.49 / 3.34 |
| 26 mid | B6 | 35 / 49 | 75 / 40 | -16.6 / -1.3 | 0.3 / 3.6 | 2.80 / 2.72 | 38.1 / 20.1 | 6.55 / 3.26 |
| 26 full | B5 | 67 / 56 | 31 / 34 | +7.6 / +1.4 | 6.3 / 4.3 | 3.02 / 2.58 | 19.2 / 29.2 | 2.15 / 2.82 |
| 26 full | B6 | 46 / 50 | 66 / 39 | -8.1 / -1.0 | 0.9 / 4.2 | 3.22 / 2.59 | 34.0 / 21.6 | 6.15 / 3.07 |

B5 = `d4xa`, B6 = `d4xs` (final). Gone since BUILD 5: STILL, NO SPARKLE, the white-out at full (white-hot 16.2 ->
4.8 % at 10). **Still flagged on BUILD 6:** OBJECT NOT LIGHT (every frame but 10 full), DIM (10, all states), NO HOT
CORES (every frame but 10 full), HARD EDGES (every frame but 10 low), SMALL (26 low). The globe is darker than a
bright sky over 56-79 % of its box where ORB darkens 39-47 %: a dark glass with light inside, against ORB's lit
body. Take-to-take noise is about +-0.3 motion and +-2 % twinkle.

## Numbers (Play, Client, BUILD 6 final)

- Baseline (nothing playing): frame avg 19.42 ms, p95 25.17, max 34.22 (other Studio instances were running on the same machine).
- Stress: 20 starts 0.25 s apart on a 5 x 4 grid, ends alternating release / cancel / `Stop(true)` / `Stop(false)`,
  every 4th surged: avg 20.33 ms, p95 36.58, max 62.66 (432 frames); peak 1506 instances, 245 emitters enabled, 9
  orbs alive at once. 4 s after the last end: 0 instances, 0 emitters enabled, 0 beams on, `liveCount` 0, workspace
  descendants 8353 before and after.
- Destroying the instance while alive: 0 instances, 0 emitters, `liveCount` 0. Calls after the end (`SetCharge`,
  `Surge`, `Dismiss`, `Stop` twice): no error. Console: nothing from DemoOrb.
- Quality 1 keeps the halo, fill, tide, core, outline, three latitudes, ring 1, orange ring, seal and lash
  (`d4xx_final_use.jpg`).

## Budget (module-driven template: use `Demo.estimate`, 1.1.0)

`Kit.estimate` cannot cost this orb. `DemoOrb.own()` marks all 94 cue layers of the main template `Tier = 9` (the
real tier is in the attribute `DTier`), so that `Kit.play` / `Kit.loop` never fire them: the module's driver sets
their rates from the charge. `Kit.estimate(template, q)` therefore returns zeros with `skipped = 94`,
`moduleDriven = 94` and a `note` that says so (kit 1.1.0; 1.0.0 gave the zeros without a reason). The steady cost
comes from the module (`Demo.LIFECYCLE = 2`):

```lua
local e = require(game.ReplicatedStorage.VFXSkill.Demos.DemoOrb).estimate(quality, charge) -- runs the driver on a manual orb for 2 s, leaves nothing; 6 to 12 ms
```

| Charge 1 | Emitters on | Beams on | Particles (rate x life) | Lights |
|---|---|---|---|---|
| quality 1 | 16 | 16 | 36 | 0 |
| quality 2 | 30 | 40 | 152 | 0 |
| quality 3 | 31 | 38 | 239 | 1 |

Charge 0 at quality 3: 24 emitters, 10 beams, 90 particles. Instances do not fall with the quality (one cast +186
at quality 2 and 3). The one-shot templates (summon, surge, lash hit, release, cancel) are cue-played:
`Kit.estimate` is right for them. Measured 2026-12-05, `lab:demos/CLEAN_PLACE_VERIFICATION.md` sections 12 and 13;
the lights column at quality 1 and 2 is "not reported as on" there, written as 0 here.

**Stop and reset (LIFECYCLE 2).** `h:Stop(true)` and `Demo.reset()` now also remove the one-shots already fired:
+0 instances 0.1 s later (before: +9 with one light, and +20 with two, until they had played out). A soft stop
still plays out (+163 at 0.1 s). An orb has no owner: it keeps running through a respawn until it is stopped.

## Filming notes (round 2 harness `captures/demos/DEMO-ORB/d4x_harness.luau`)

- Keep a looping effect inside the camera's view for 2-3 s before the frames you will judge; an off-screen emitter
  has no particles. `H.lineupPasses2` does this per subject.
- `P.camera` holds only after the first `film` call of a Play session: run one 0.1 s film call first.
- `d4x_proc.ps1` wraps `process_batch.ps1` and redoes the compact copy with `-map 0:v:0` when the recording carries
  a cover picture as a second video stream.
- Not filmed in round 2: a 15 s idle and a night view (round 1 has both for BUILD 5; the steady pair and line-up
  passes and the 6 s charge sweep stand in).
