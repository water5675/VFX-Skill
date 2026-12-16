# DEMO-PROJECTILE: Glacier Lance (an aimed ice skill shot that roots)

Code: `examples/DemoProjectile.luau` (**BUILD 17**, round 2 Phase C, in runtime asset revision 160; BUILD 14 was Phase B, BUILD 9
Phase A, a full rewrite of BUILD 5). Textures:
`scripts/texgen/vfxtex/recipes/demo_projectile.py`, files in `assets/textures/demo_projectile/`. Meshes: mesh kit v3
(`crystal_spike`, `crystal_cluster`, `crystal_shard`, `crystal_lance`; `scripts/meshgen/make_meshes.py`).
Captures: `captures/demos/DEMO-PROJECTILE/`: Phase A batches `d5rb`-`d5rj` and boards `d5r_*.jpg`; Phase B batches
`d5sb`-`d5sv` and boards `d5s*.jpg` (pairs with the references in one recording, line-ups), helper scripts and raw
logs in `_tools_d5s/`.
Scorecard: `evaluation/scorecards/DEMO-PROJECTILE.md` ("Round 2, Phase B" on top: 74 / 100, target 90 not reached).
The round 1 document (BUILD 5) is kept unchanged at the end of this file.

## Use and context

**Game situation.** An aimed skill shot with a cooldown of about 6 s and a range of 90 studs, 60 studs/s. On a
character it roots them for 1.2 s inside a 7-stud radius.
**Who looks, from where.** The caster from behind (third person, 15-25 studs). The target head-on. Everyone else
side-on, up to about 100 studs away.
**What it must never do.** Pop into full length at the hand; hide where it will land; show a root area that is not
7 studs; stay up past the root time; leave a bright mess when the next cast comes 6 s later.

### Use card

| Question | Answer | Design consequence (layer / value) |
|---|---|---|
| The one verb | pin (travel, then root) | Flight is a lance of light with a star head; the hit is a crown of crystal on a ring that closes. Two different pictures, one palette. |
| How often, overlap | every 6 s; copies overlap only in group fights | The flash is 2-3 frames. Everything of the hit stays inside 7 studs except thrown chips and one upright needle of light (0.2 s). The live folder is empty about 3.2 s after contact. |
| Who reads it, what they learn | caster: "it left, it went there, it hit". Target: "it is coming, how fast, how long am I held". Others: "who is rooted, how big, when does it end" | Caster: release star thrown forward, wake that foreshortens, needle of light over the hit. Target: a growing star with a spike ring pulsing every 0.18 s. Others: a rim on the 7-stud line and a noose ring that draws in for the whole 1.2 s; cracks whiten from +0.88 s. |
| Camera and distance | caster 15-25 behind; target at eye height; others side-on to 100 | Head star and wake sized to read at 100 (`d5rj_flight_side100.jpg`); the crown is open toward the caster and tallest behind the target as the caster sees it. |
| Where it lives | travelling; then on the target's ground | BODY rides `Kit.projectile`'s carrier; lance length is min(7, distance travelled). ROOT sits on the floor under the target (raycast) and is turned to the shot. |
| Gameplay shape and hit moment | 7-stud circle, 1.2 s, from the contact frame | The rim is the crisp ring texture whose bright line sits at 0.87 of its half-width (measured on the marker, `d5rf_hit_top_ring.jpg`). The dip is spawned one frame early from a look-ahead ray. |
| What else is on screen | other players, UI, place lighting | Light, not object: additive white-hot cores, blue falloff; navy and ink only as grounding under and behind the light. |

### Reactions

| Varies | States | What changes | `play(opts)` / `fire` input |
|---|---|---|---|
| What it hit | character / wall or floor / nothing | **Character:** DIP, BURST, ROOT, a frost tint and a frozen pose (`d5ri_hit_close_slow.jpg`). **Surface:** a crack star with ring, debris and mist along the normal and three crystal shards standing out of the hit, then falling; no ring on the floor, no stakes (`d5re_end_wall.jpg`, `d5re_end_floor.jpg`). **Nothing:** at range the lance shrinks into glitter, chips and mist; no flash (`d5re_end_miss.jpg`). | automatic |
| Charge | 0 / 1 | Flight: a frozen wake of crystal blade chevrons every 4.5 studs, held 0.47 s, then falling; body 1.25x. Hit: burst 1.35x, taller stakes, a tomb ring around the target. Radius stays 7 (`d5rh_charged_flight_side40.jpg`). | `opts.charge` |
| Cancel | soft / hard | Soft: fizzle in place. Hard: everything of the shot removed at once. | `shot:Cancel(hard)`, `opts.cancelAt`, `opts.cancelHard` |
| Start / end points | any | Direction, release point and the ground under the target come from the call. | `Demo.fire`, `Demo.fireAt` |
| Quality | 1-3 | Tier 2 and 3 layers drop out (at 1: fewer glints, no ice chunks, no head aura). Filmed at 1 and 3: `d5so_c13_checks.jpg`, `d5sv_c14_checks.jpg`. | `opts.quality` |

### Direction

- **From behind (caster):** frost motes gather at the hand, a star leaves it and runs out along its own wake; far
  away a white spike of light stands up over the target and a crown of ice closes around them.
- **Head-on (target):** a four-point star that grows, with a spiked ring pulsing off it; then white, then ice.
- **Side-on at 100:** a bright head on a tapering blue-white streak; direction and speed read from one frame.

### Difference from the references (ICESHOT-1 hit, ICE-BARRAGE and FIREBALL travel, ARZIE-BLUE hit)

Same language (additive light, white-hot core, colour in the falloff, dark partners, the place's textures), own
behaviour: none of the references pins a target, draws a gameplay radius, counts a duration down or breaks on time.
Ours is small where they are large (7 studs against 25 and 22.8) because the use says so; the pair boards and the
line-ups (`d5ss_b14_hits_board.jpg`, `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg`) show that honestly,
each with a scale-matched view (ours at about a third of the distance).

## Entry points

| Call | What it does |
|---|---|
| `Demo.build(true)` | Edit mode (`Kit.surface` needs it). Builds the 14 templates under `ReplicatedStorage.VFXSkill.Effects.DEMO-PROJECTILE` (attribute `Rev` = BUILD). No dependence on `DemoStage`. |
| `Demo.fireAt(fromCFrame, target, opts)` | **Phase B call.** Client. `target` = a rig Model (aims at UpperTorso / Torso / PrimaryPart), a BasePart, a Vector3, or nil (straight along the CFrame to range). No tell unless `opts.tell`. Returns the shot. |
| `Demo.fire(from, to, opts)` | Client, two points. opts: `charge, speed, quality, ignore, hand, tell, feel, only, onHit(pos, normal, hit, kind), range`. `only = "WakeBody" / "WakeCore" / "WakeWisp" / "WakeDark"` keeps just that trail (for filming a strip alone). |
| `shot:Cancel()` / `shot:Cancel(true)` | Soft / hard. |
| `Demo.play({ mode, charge, quality, feel, cancelAt, cancelHard, ... })` | Stage demo. Modes: `character` (default: 47.5 studs, 0.79 s of flight), `hit` (same line from 15 studs before the target, no caster), `miss`, `wall`, `floor`, `angle`, `headon`. |
| `Demo.reset()`, `Demo.liveShots()`, `Demo.estimate(q)`, `Demo.spec(o)`, `Demo.capture` | Reset, cleanup check, cost, VFXCapture spec (`o.frame = "flight" / "hit"`; `ring = true` on a pass draws the 7-stud marker). |

Phase B, one line each:
`require(game.ReplicatedStorage.VFXSkill.Demos.DemoProjectile).build(true)` in Edit, then on the client
`D.fireAt(fromCFrame, rigOrPoint, { ignore = { casterModel } })`.

## Layers (BUILD 14)

Texture ids are reference-pack ids from `assets/reference_textures.json` unless marked own. LE = LightEmission.

| Template | Layers |
|---|---|
| TELL (0.2 s at the hand) | GatherStreaks drawn inward (124005197513236), GatherCore and GatherDark (soft glow 16879789169, LE 1 / LE 0), GatherRing closing (15269685466), GatherGlint (13903581452) |
| LAUNCH | MuzzleFlash (10198439352), MuzzleStar (17391818367), MuzzleDark (127136593142768, LE 0), MuzzleRing thrown forward 0.25 to 1.5 (133650067075481), MuzzleRing2 (16892247104), ShotStreaks (124005197513236), MuzzleGlints (15615341722), MuzzleMist (16867387523), a small light 3 studs ahead |
| BODY, BODY-CHARGED (k 1 / 1.25) | accent mesh `crystal_lance` (own strip texture, rolls 12 rad/s, length drawn out of the hand); locked head: Spindle (16879840263), Teardrop (15268229875, turned -90 so the fat end leads, mid blue, LE -1), **BodyFill** (16879789169, deep blue, LE -1: the colour body, about 3 studs across), **BodyTurn** (smoke book 16867387523, 12 a second, spinning, LE 0: the turning inner layer), TipStar (13903581452, smaller: the white core), TipRays (17391818367, period 0.18 s), TipCore (7216852934), Aura (tier 2) and HeadDark (16879789169, LE 1 / LE 0); BowPulse (spike ring 16892247104, one every 0.18 s); Hoops left in the world (133650067075481); Swirl (139071870446239); trails **WakeBody** (kit `trail_soft_v` 119510624181363, mid to deep to navy, LE 0, 0.42 s: one closed tapering body), WakeCore (16892453445, narrow), WakeWisp (12823611043), WakeDark (`trail_soft_v`, ink, LE 0); shed Glitter (17334135713), StarGlints (15615341722), Chips (16010698693), ColdMist (puff 96092264894202, LE 0.4) with ColdMistDark (shade blue), Wisps (120150903567427), Speedlines (124005197513236); TravelLight |
| WAKE (charged) | three `crystal_shard` blades swept back, held 0.47 s, then cracked twins fall; a star glint and frost puff |
| DIP (frame before contact) | dark jagged burst (127136593142768) and dark disc (16879789169), ink, LE 0, life 0.06 s |
| BURST, BURST-CHARGED (1.35x) | FlashStar (16504055084), FlashCore (10198439352), FlashSpikes (16892247104), FlashDark (127136593142768, LE 0), FlashRays (17391818367); **ColdMass** (smoke book 16867387523, mid to deep, LE 0), **ColdMassDeep** (rolling puff book 138231890129613, LE -0.5) and **ColdMassDark** (shade blue): the coloured volume; **CoreGlow** (16879789169) and **CoreSpikes** (7216852934): the white core; **NovaShell** and **NovaShellDeep** (thin-arc book 104922764134050 at LE 1 and LE 0: a ragged turning shell line) with **NovaGlow** (16879789169); **Swooshes** and **SwooshesDark** (92176991886542); SwirlRing (139071870446239, 0.2-0.27 s); Pillar and PillarDark (16879840263 upright, LE 1 and navy LE 0); Chips and ChipsDark (16010698693), **Chunks** (faceted book 85403020583447, shade blue, tier 2, 9 pieces of 0.6), Streaks (7922645282), Lingering star glints (15615341722, to 1.8 s), **SparkField** (dot 17334135713, 90 specks that drift out of the ring for up to 2 s), MistOut radial shell (16867387523, LE 0.4) with **MistOutDark** (shade blue), BurstLight |
| ROOT, ROOT-CHARGED | ground: Shock (133650067075481, centre to rim in about 0.12 s), ShockSpikes (16892247104), ShockWind (120150903567427), Rim (133650067075481 re-emitted, stays), FloorDark (16879789169, LE 0), **FloorStar** (127136593142768, ink, flat), FloorFrost (12402897209), RimGlints and RimMist on an annulus, Noose (133650067075481, from 6.5 to 1.3 studs over 1.1 s, brightening), NooseThin (139071870446239), NooseBroken (15269685466). Crystal (own textures, `Kit.surface`): 4 clamps at 1.5 studs, 5 mid shards at 3.6 (+0.04 s), a crown of 9 at 5.85 (+0.08 to +0.12 s) from 2-stud shards toward the caster to a 6.8-stud cluster behind the target; a tomb ring when charged. Each stake: up in 6 % of its time with 14 % overshoot, a cracked twin from +0.88 s that pulses, pieces that fall from +1.2 s. EruptFrost (16867447521), EruptChips (16010698693), ClimbGlints (124005197513236), HoldGlints (15615341722) and HoldDust (17334135713) during the hold, CrackArcs (13622252312) and CrackTick (13903581452) at +0.88 s, BreakStar (16504055084) / BreakRing (88437270828540) / BreakChips / BreakGlitter / BreakMist at +1.2 s, RootLight. **Phase B:** **GroundRoll** and **GroundRollDark** (puff 96092264894202: mist that rolls out along the floor for 1-1.9 s), **BackPlume**, **BackPlumeDark** and **PlumeGlints** (a plume off the tall back cluster), and the eye-height cue for the rooted target: six **Shackle** shards (`crystal_shard`) at 4.35 studs up on a 3.7-stud circle, tips inward, drifting up for the root time and falling as pieces at the break, with **EyeHalo** (139071870446239, closing 3.9 to 2.2 studs), **EyeHaloDark** (15269685466, ink) and **EyeGlints**. Crystal glow lowered (2.4, cracked 3.8) and tint bluer, because the crown was 13 % near-white in the hold. |
| SURFACE | own crack star (134026415224156) with SurfaceRing (133650067075481), SurfaceFringe (12402897209), SurfaceDark (16879789169, LE 0), SurfaceFlash (16504055084), SurfaceCore (7216852934), Debris (16010698693), SurfaceStreaks (7922645282), SurfaceMist, SurfaceGlints, light |
| STUB, STUB-CHARGED | three crystal shards standing out of the surface, then falling |
| FIZZLE | glitter, chips, mist |

### Layers changed in Phase C (BUILD 15 to 17; the table above is BUILD 14)

The hit test is a swept ray with no width: `Demo.HIT_W = 2` (the torso it has to cross) and `Demo.HEAD_W = 3` (the
head's dense body, 1.5 times that) are declared in the module and size the head.

| Template | Change |
|---|---|
| BODY, BODY-CHARGED | **Head with a front.** New: **FrontFace** (16879789169, deep blue, LE -1, lying across the travel line: the blue face the target's camera sees), **FrontRim** (crisp ring 133650067075481, shade blue, LE 0, on the 1.5-stud radius), **FrontCorona** (spike ring 16892247104, shade blue, LE 0, turning 180-260 degrees a second), three **Fin** meshes (kit `crystal_shard`, swept back 54 degrees, 2.8 studs across, rolling with the lance, grown out over the first 3 studs). Smaller and dimmer white: TipStar 0.95 to 0.7 (was 1.5 to 1.0), TipRays peak 2.7 at Brightness 6, BowPulse and Swirl Brightness 5; BodyTurn deep to shade at Brightness 2; HeadDark shade blue. **Wake:** WakeBody deep blue at Brightness 1.5 (was mid blue at 4, which came out near white); **WakeDark** is the kit's hard-edged tapered strip `trail_tapered_toon_v`, shade to navy, LE 0, constant width 3.2 studs, stretched once over the wake (the texture carries the taper: wide at the head, a point at the tail). ColdMist in the effect's blue, shorter (0.35-0.6 s), smaller and sinking. **FloorCue**: a carrier that `fire()` keeps on the floor straight under the tip (one ray down per step, at most 12 studs, floors only): FloorShade (soft shade-blue spot) and FloorFrost (a frost track that fades in half a second). Under the shot, never ahead of it. |
| BURST, BURST-CHARGED | New **FlashBlue** (snowflake star 16504055084, deep blue, LE 0, 6.4 to 9.4, 0.15 s) and a larger shade-blue **FlashDark** (5.8 to 9.0, 0.18 s) behind the white flash layers. **Chunks removed from the burst.** ChipsDark thrown Back (on past the target) inside 80 degrees and not in a full sphere. |
| ROOT, ROOT-CHARGED | **ChunksL, ChunksR, ChunksB** (faceted book 85403020583447, shade blue, tier 2, 3 pieces each) born 2.7 studs left, right and behind the target's axis and thrown outward. BackPlume `#5f8ff5` to `#3d6fe8`, LE 0.4, Brightness 1.6, transparency 0.3 / 0.58 / 1. |
| `fire()` | poses the fins with the lance; places the floor cue; at a character hit cuts WakeDark's lifetime to 0.2 s (left to fade it was a navy wedge across the rooted player's first-person view). |

Counts, BUILD 17: 199 emitters, 8 trails and 193 mesh parts over the 14 templates; one shot at a character peaks at
302 live instances, five overlapped at 1,560.

Counts, BUILD 14 (instances in the templates): BODY 19 emitters, 4 trails, 1 mesh; BURST 26 emitters; ROOT 32
emitters, 73 mesh parts (93 charged); 183 emitters and 187 mesh parts over the 14 templates. One shot at a character
peaks at 265 live instances. (BUILD 9, `Demo.estimate`: BODY 16 emitters, 3 trails; BURST 15; ROOT 23 emitters, 61
mesh parts.)

Texture notes from Phase B (each seen in an Edit preview at its real size before it was given a job): the two
"swirl" books 73249515680342 and 104922764134050 are thin arcs and specks at 2-3 studs, good for a shell LINE at
LE 1 and useless as mass; 16867387523 has bold cloud shapes (colour mass); 96092264894202 is a dense soft puff
(mist); 16867447521 is faint wisps; 138231890129613 is tongue-shaped blobs; the visible part of most of these is
about a third of the particle quad; the soft glow 16879789169 turns into a flat disc when it is over-bright; the
teardrop 15268229875 needs Rotation -90 with a velocity-facing orientation for the fat end to lead. Ink or navy
smoke twins read as grey soot beside ice references: the soft dark twins are a saturated dark blue (`shade`,
#1c3a9a) and ink is kept for crisp shapes.

## Timing (default stage shot, 47.5 studs)

| Time | Event |
|---|---|
| 0 | cast; TELL at the hand |
| +0.20 | release: LAUNCH, BODY leaves the hand |
| +0.20 to +0.99 | flight, 0.79 s; bow pulse every 0.18 s |
| contact - 1 frame | DIP |
| contact (+0.99) | BURST and ROOT on the hit callback; flash 2-3 frames; with feel: hit-stop 0.06 s, shake 0.32 (0.42 charged) for 0.28 s, FOV punch -3 (-4) |
| contact +0.04 / +0.08 to +0.12 | mid shards / crown, centre outward |
| contact +0.12 | shock ring on the 7-stud rim; the rim stays |
| contact +0.1 to +1.2 | noose ring draws in |
| contact +0.88 | cracks: cracked twins, arcs, a tick |
| contact +1.2 | break: the root ends, pieces fall |
| contact +3.2 | live folder empty |

## Capture setup

`Demo.spec({ frame = "flight" | "hit", defaults = { feel = false, mode = ... } })` with explicit `cam = { pos, look,
fov }` per pass. Reference framings: hit `centre + VIEW_DIRS.close.Unit * 56` (ICESHOT-1) and `* 31` (ARZIE-BLUE),
flight `(0, 3.8, -26) + VIEW_DIRS.side.Unit * 133` (FIREBALL) and `* 98` (ICE-BARRAGE), fov 60. Use views: behind the
caster `(3, 7.5, 20)` looking at `(0, 3.5, -30)`; target's eye `target + (0, 1.5, 0.8)` looking at the caster; target
third person `target + (3.2, 5.5, -11)`; top with `ring = true`. Warm up with one normal, one charged, one `hit` and
one `wall` play and make one throwaway recording first: the first recording of a Play session came out with a dark
3D view (`d5ra`).

## Sheets by phase

| Phase / question | Sheets |
|---|---|
| Still line-up against the references | `d5r_lineup_stills_1.jpg` (BUILD 7), `d5r_lineup_stills_2.jpg` (BUILD 9), `d5r_still_metrics_2.jpg` |
| Phase boards | `d5r_phase_hit_vs_ICESHOT-1.jpg`, `d5r_phase_travel_vs_ICE-BARRAGE.jpg`, `d5r_phase_travel_vs_FIREBALL.jpg` |
| Revision before / after | `d5r_before_after_revisions.jpg` |
| Flight, BUILD 9 | `d5rj_flight_side40.jpg`, `d5rj_flight_side100.jpg`, `d5rj_ref_flight_side133.jpg`, `d5rj_ref_flight_side98.jpg`, `d5rj_flight_targeteye.jpg`, `d5rj_flight_close_slow.jpg` (0.25x); behind the caster `d5rg_flight_behind20.jpg` (BUILD 8) and `d5ri_hit_behind20_full.jpg` |
| Hit, BUILD 9 | `d5ri_hit_close18.jpg`, `d5ri_hit_close_slow.jpg` (0.25x), `d5ri_ref_hit_close56.jpg`, `d5ri_ref_hit_close31.jpg` |
| Hit, BUILD 8 | `d5rf_hit_slow_closeups.jpg` (0.25x close crops), `d5rf_hit_top_ring.jpg` (7-stud marker), `d5rf_hit_target_third_person.jpg` |
| Trails alone | `d5r_trails_alone_v_vs_notv.jpg`, `d5re_trail_core_alone.jpg`, `d5re_trail_wisp_alone.jpg`, `d5re_trail_dark_alone_v.jpg`, `d5re_trail_dark_alone_not_v.jpg` |
| Endings (BUILD 7) | `d5re_end_wall.jpg`, `d5re_end_floor.jpg`, `d5re_end_miss.jpg` |
| Charged, feel, backdrops (BUILD 8) | `d5rh_charged_flight_side40.jpg`, `d5rh_feel_target_third_person.jpg`, `d5rh_feel_behind20.jpg`, `d5rh_dark_hit_close18.jpg`, `d5rh_light_hit_close18.jpg`, `d5rh_dark_flight_side40.jpg` |
| Launch from behind on dark (BUILD 9) | `d5rj_launch_behind_dark.jpg` |
| First full look pass | `d5rb_*` (BUILD 6 flight), `d5rc_*` (BUILD 6 hit), `d5rd_*` (BUILD 7) |
| Invalid, do not cite | `d5ra_*` (dark 3D view), `d5rk_*` (59 frames in 30 s) |
| **Phase B** pairs before (BUILD 9) | `d5sb_before_hits_board.jpg`, `d5sc_before_flight_board.jpg` |
| Phase B pairs, revision 1 (BUILD 10) | `d5sd_b10_hits_board.jpg`, `d5sd_b10_hits_close.jpg`, `d5se_b10_flight_board.jpg`, `d5se_b10_flight_close.jpg` |
| Phase B pairs, revision 2 (BUILD 12-13) | `d5sj_b12_hits_close.jpg`, `d5sk_b13_hits_board.jpg`, `d5sl_b13_flight_board.jpg` |
| Phase B pairs, final (BUILD 14) | `d5ss_b14_hits_board.jpg` (flight: the BUILD 13 board, no flight layer changed) |
| Phase B before / after, same cameras and boxes | `d5sk_before_after_hit56.jpg`, `d5sk_before_after_hit19.jpg`, `d5sk_before_after_arzie.jpg`, `d5sl_before_after_flight.jpg` |
| Line-ups (light, dark) | v1 BUILD 11 `d5sh_lineup_v1_light.jpg`, `d5si_lineup_v1_dark.jpg`; v2 BUILD 13 `d5sm_lineup_v2_light.jpg`, `d5sn_lineup_v2_dark.jpg`; final BUILD 14 `d5st_lineup_final_light.jpg`, `d5su_lineup_final_dark.jpg` |
| Quality 1 and 3, charged close, 88 studs from behind the caster | `d5so_c13_checks.jpg`, `d5so_c13_range88.jpg`, `d5sv_c14_checks.jpg`, `d5sv_c14_charged_close.jpg` |
| The rooted target's own view | `d5sp_c13_target_views.jpg` (BUILD 13), `d5sv_c14_target_views.jpg` (BUILD 14) |
| Two casts 6 s apart; five overlapped | `d5sq_c13_two_casts_6_s_apart.jpg`, `d5sr_c13_five_overlapped.jpg` |
| Superseded, do not cite | `d5sa_*` (the reference's muzzle stood inside our box) |
| Phase C "before" (BUILD 14, views Phase B did not film) | `d5ta_before_flight_views.jpg`; sheets `d5ta_b14_light_*.jpg`, `d5tb_b14_dark_*.jpg` |
| Phase C fault 1, flight, before / after | `d5t_fault1_flight_light.jpg`, `d5t_fault1_flight_dark.jpg`, `d5t_fault1_glance.jpg`, `d5t_fault1_side56_crop.jpg` (after rows BUILD 16) |
| Phase C faults 2-4, before / after (same recording) | `d5t_fault2_contact.jpg`, `d5t_fault3_plume.jpg`, `d5t_fault4_first_person.jpg` (BUILD 14 against 17) |
| Phase C pairs (BUILD 17) | `d5to_b17_hits_board.jpg`, `d5tr_b17_flight_board.jpg`, `d5tr_pm_f1_flight33v98_fireball_norm.jpg`, `d5tr_pm_f1_flight98_fireball_norm.jpg` |
| Phase C line-up (BUILD 17) | `d5tu_lineup_final_light.jpg`, `d5tv_lineup_final_dark.jpg` |
| Phase C quality 1 | `d5tw_quality1.jpg` |
| Phase C tuning and superseded, do not cite | `d5tc_*`, `d5td_*`, `d5te_*`, `d5tf_*`, `d5tg_*`, `d5th_flight_light_check.jpg`, `d5tl_*`, `d5ts` (void: stall) |

## Revision log (round 2)

| Build | Evidence that drove it | Change |
|---|---|---|
| 6 | lead review of BUILD 5 | Full rewrite as light: star head, three trails, 47.5-stud default shot, dip / flash / shock / ordered crown / noose / crack / break, UV-mapped crystal meshes with own textures, `Demo.fireAt`. |
| 7 | `d5rb_*`, `d5rc_*`: a dark blob above the head and one 8 studs outside the ring (texture 11448304274 is drawn off-centre); flight a uniform white bar; rim thick, white and outside the marker; noose invisible; muzzle ring around the caster's head from behind | Off-centre texture replaced everywhere; spindle narrowed and dimmed, bigger tip star and rays, wake core narrower and bluer; rim to 0.87 and dimmer; noose on the crisp ring; muzzle ring smaller and thrown forward. |
| 8 (revision 1) | `d5r_lineup_stills_1.jpg`: beside ICESHOT-1 and ARZIE-BLUE the hit was a flash and then bare crystal, no dark accents inside the light, nothing alive in the hold; head-on a flat white disc | SwirlShell, SwirlDark, SwirlRing, ChipsDark in the burst; HoldGlints and HoldDust; head aura cut back. Before / after: `d5r_before_after_revisions.jpg` rows 1-2. |
| 9 (revision 2) | `d5rh_feel_behind20.jpg`: from behind the caster the hit was a 30-pixel blob; `d5rf_hit_slow_closeups.jpg`: the swirl ring outlived the flash and read as a bubble; `d5rh_charged_hit_close18.jpg`: wake blades solid blue objects near the camera | Pillar and PillarDark (upright needle of light, 0.2 s); SwirlRing life 0.2-0.27 s and wider; wake blades 20 % smaller. Rows 3-4 of the same board. |

## Revision log (round 2, Phase B)

| Build | Evidence that drove it | Change |
|---|---|---|
| 10 (revision 1) | `d5sb_before_hits_board.jpg`, `d5sc_before_flight_board.jpg` and their pair metrics: beside ICESHOT-1 at 56 studs STILL (motion 1.53 against 6.61), NO SPARKLE (twinkle 3.3 against 52.8), NO HOT CORES, HARD EDGES, no dark matter (darker 0 against 5; against ARZIE-BLUE 0 against 71); the flight a hairline (cover 1 % against 58 %); the lead's five points | Head with a body (BodyFill, BodyTurn, teardrop turned round), wake as one closed body (WakeBody) with a narrower core, cold mist in flight, cloud mass and swooshes in the burst in place of the swirl shells (the swirl books turned out to be thin arcs), SparkField, Chunks, rolling ground mist, back plume, and the eye-height cue (shackles, halo). |
| 11 | `d5sd_b10_hits_close.jpg`: the core was a flat pale disc over the target; the crown 13 % near-white in the hold | CoreGlow smaller and dimmer with CoreSpikes carrying the white; crystal glow and tint lowered. |
| 12-13 (revision 2) | line-up v1 (`d5sh`, `d5si`): ours the odd one out, grey soot at +0.5 s, too little volume and sparkle at 56 studs; pair table BUILD 11 still NO SPARKLE at 56 | Soft dark twins from ink to shade blue, pale mist slightly emissive, NovaShell / NovaShellDeep / NovaGlow for volume at distance, more and longer glints. NO SPARKLE gone at 56 studs (BUILD 12), NO HOT CORES gone in the BUILD 13 take. |
| 14 | `d5sp_c13_target_views.jpg` (+0.12 s, first person) and `d5sm_lineup_v2_light.jpg` (+0.5 s): the navy chunks were black lumps in the rooted player's face and on a light floor | Chunks: shade blue, 9 pieces of 0.6 instead of 14 of 0.95, tier 2. Checked on `d5sv_c14_target_views.jpg`, `d5st_lineup_final_light.jpg`. |

## Revision log (round 2, Phase C)

| Build | Evidence that drove it | Change |
|---|---|---|
| 15 (draft) | `d5ta_before_flight_views.jpg`: on a pale floor BUILD 14's flight was a pale streak from the side and a white dot, then a white star on white, from the target's cameras; stills showed the additive white tip layers covering the blue body head-on. Lead review: white-on-white contact, grey plume, chunks in the first-person view | Fins, FrontRim, FrontCorona, smaller TipStar, saturated WakeBody, wider dark trail, floor cue; FlashBlue and a larger FlashDark; bluer plume and mist; chunks moved from the burst to three root emitters. |
| 16 | `d5tc_tune_a*.jpg`: the rim was thin and the face still white; the soft dark strip still read about one stud thick at 56. `d5td_tune_side.jpg`, `d5td_tune_head.jpg` (three variants side by side in one frame). `d5te_hit_first_light.jpg`: blue mist and four dark chips in the first-person view | FrontFace, dimmer white layers, rim and corona drawn in front; WakeDark on the tapered toon strip; ColdMist shorter, smaller, sinking; ChipsDark thrown Back; flash and plume numbers from `d5tg_tune_*.jpg`. |
| 17 | `d5t` hit views of BUILD 16 (`d5tj`): the end of the new dark blade stood as a navy wedge in the first-person view for 0.3 s; `d5tl_tune_wakecut.jpg` | WakeDark's lifetime cut to 0.2 s at a character hit. |

## Robustness and performance, Phase C (client, Play, BUILD 17, kit of runtime revision 159)

Full text: `captures/demos/DEMO-PROJECTILE/_tools_d5t/raw/d5t_robust_b17.txt`. Start 0 instances; replay twice
(peak 302, end 0); five overlapped (peak 1,560, end 0); hard cancel mid-flight (68 to 0 in the same frame); soft
cancel (empty after 1.30 s, onHit not called); hard and soft cancel inside the tell; rapid 6 x 0.2 (six hits, peak
1,722, end 0); modes charged, miss at range (1.50 s), floor, wall, another angle, with the tell, quality 1 and 2:
every one ends at 0 instances and 0 live shots. `Demo.reset()` twice in a row: no error (checked against kit patch
9's `ProjectileEffect.reset`). Frame times in one recording (`evidence/demos/DEMO-PROJECTILE/raw/d5tw.txt`): baseline worst 19 ms, five overlapped
worst 22 ms, baseline after worst 19 ms. Three long frames (49, 66, 71 ms) turned up in BUILD 15-17 passes between
+0.4 and +0.6 s after a character hit and in no BUILD 14 pass; an interleaved count of six shots per build gave
worst frames of 21-25 ms (BUILD 14) and 22-34 ms (BUILD 17). Not explained.

## Robustness and performance, Phase B (client, Play, BUILD 13; re-check on BUILD 14)

Counts are `#Kit.container():GetDescendants()` and `Demo.liveShots()`; both were 0 before the first test. Log:
`captures/demos/DEMO-PROJECTILE/_tools_d5s/raw/d5s_robust_b13.txt`.

| Test | Result |
|---|---|
| Replay x2 | peak 265 instances, 0 and 0 live 3.2 s after the cast |
| 5 overlapped (0.05 s apart, five targets) | five character hits, peak 1,325 (BUILD 14: 1,416 with one charged), 0 after 3.4 s |
| Hard cancel mid-flight | 55 instances before, 0 in the same frame, nothing appears in the next 1.6 s |
| Soft cancel mid-flight | fizzle, 0 after 1.27 s, `onHit` not called |
| Hard cancel inside the tell | 9 instances before, 0 on the next frame, no launch |
| Soft cancel inside the tell | the gather lets go, 0 after 0.27 s, no launch |
| Rapid 6 x 0.2 s | 6 hits, peak 1,398, 0 after 4.2 s |
| Modes | character 0.39 s, charged, miss (fizzle at 90 studs, 1.50 s), floor and wall (surface), another angle, with the tell: each ends at 0 |
| Two casts 6 s apart (filmed) | 0 live and 0 instances just before the second cast |
| Frame time, same Play session | idle baseline: worst frame 18-19 ms; one shot 19-21 ms; quality 1 19 ms; five overlapped 27 ms (one frame). No frame over 50 ms in any of the 22 recordings. The frame cap was not constant between passes (60 fps in most, about 200 in a few), so worst frames are comparable and means are not. |

## Robustness and performance (client, Play, BUILD 9)

| Test | Result |
|---|---|
| Replay x3 (2.6 s apart) | live shots 0 after each; one ROOT still fading at 2.6 s, gone by itself |
| 5 overlapped (0.1 s apart, feel on) | 5 live, then 0; camera FOV back to 70 |
| Hard cancel mid-flight | 0 live shots 0.1 s later; live folder empty 0.6 s later |
| Soft cancel mid-flight | 0 live shots 0.1 s later |
| Hard cancel inside the tell | 0 live shots; no shot appears later |
| Rapid 6 x 0.2 s (feel on) | 4 live at the end of the burst, 0 after; FOV back to 70 |
| Modes wall, floor, miss, angle, headon | each runs without error, 0 live shots |
| Folder life | TELL 0 to 0.41, LAUNCH 0.25 to 0.83, BODY 0.25 to 2.19, DIP 0.99 to 1.11, BURST 1.06 to 2.36, ROOT 1.06 to 4.27 s |
| Instance count over 9 shots | 61306 before and after every round (pool reuse) |
| Compile sweep after every install | 0 failures (BUILD 6, 7, 8, 9; 17 modules) |
| Frame time | **not usable.** Frame cap 60 (P50 16.7 ms idle, 16.9-17.3 ms with 6 overlapped shots), but the client stalled for 0.5 to 2.4 s every few seconds with nothing playing (three other Studio sessions were running), so P95 and max say nothing about the effect. `VFXCapture.stress` 6 x 0.2: avg 54.2, P50 17.3, P95 147, max 963 ms; `baseline` right after: avg 46.0, P50 16.7, P95 21.6, max 983 ms. |
| Quality 1, cadence (2 casts 6 s apart) | ran without error; not filmed (the one recording, `d5rk`, has 59 frames in 30 s) |

## Lifecycle (`Demo.LIFECYCLE = 2`, 1.1.0)

Measured 2026-12-05 in the clean place, runtime revision 162 (`lab:demos/CLEAN_PLACE_VERIFICATION.md` section 12);
the look is unchanged (BUILD 17, fingerprint `0679e97e6808408c`).

- `shot:Cancel(true)` during the ice root removes the frozen tint (`Highlight` `Target.D5_Freeze`) with everything
  else: +0 instances 0.1 s later (before: the tint stayed about 2 s on its own timer).
- A shot has `shot.ended` and `shot.onEnded`.
- The stage demo's `Workspace.D5_Wall` goes when the last shot fired at it has ended (2.45 s after the cast) or was
  hard-cancelled; five wall shots share one wall. Before, it stayed until `reset()`.
- Still open: a hard cancel during the ice root leaves the stage Target's frozen body clip playing to its end
  (1.2 s, no instance); only `reset()` stops it and puts the rig back.
- A shot is not tied to its caster: it flies on through a respawn (+285 / +230 / +0 at 0.2 / 1.2 / 5.7 s).
- One cast peaks at +290 instances at quality 2 and 3 alike; the frost tint is the demo's one `Highlight`
  (`references/mesh-vfx.md` section 9 for its limits).

## Dependencies and asset ids

- Runtime Model **78147062732539** (updated in place for BUILD 6, 7, 8, 9). **Phase B did not push it**: BUILD 10-14
  exist on disk and were installed into the work place from disk. No asset was created in Phase B.
- Catalogue textures added in Phase B: 138231890129613 (rolling puff book), 85403020583447 (faceted chunk book, from
  the ARZIE pack), 92176991886542 (swoosh book), 96092264894202 (puff) in new roles.
- Mesh kit v3 Model **95647178999302**: MeshIds `crystal_spike` 138552426994728, `crystal_cluster` 96152623530362,
  `crystal_shard` 72596418712809, `crystal_lance` 79906386535268.
- Own textures (round 2): `gl_crystal_strip` 70592925900339 (+ mask 72178956792182), `gl_crystal_cracked`
  130333839598095 (+ mask 121848093427324), `gl_crystal_x4` 78749381557559 (+ mask 99992684788936),
  `gl_crystal_cracked_x4` 96958537610713 (+ mask 125147602808752). Round 1, still used: crack star 134026415224156,
  mask 105675419888362.
- Reference-pack textures: the ids in the layer table (29 ids in use: 18 from the ICESHOT pack, 3 FIREBALL, 2 ARZIE,
  6 other catalogue entries). Not used: 11448304274 (off-centre), and the four banned ids.

## Known gaps

- Phase C (BUILD 17): 75 / 100 by the builder's count, target 90 not reached. At the references' own distance the
  pair metrics still flag HARD EDGES, SMALL, SHORT and NO HOT CORES for the hit (three takes).
- **New in Phase C: the flight measures as a dark object on mid and pale floors** (DIM; OBJECT, NOT LIGHT; SPARSE
  beside FIREBALL): the blade that makes it findable on a pale floor darkens 33-52 % of its pixels. On a dark floor
  the head is bluer, smaller and dimmer than BUILD 14's white star.
- First-person target view: no chunk or chip crosses it any more; the end of the wake blade is a navy wedge at the
  bottom middle for two or three frames, and translucent blue mist hangs above the horizon at +0.2 to +0.3 s.
- The floor cue was only run on a flat floor (slopes, steps, gaps and moving floors not checked).
- Three unexplained long frames (49-71 ms) in BUILD 15-17 passes, +0.4 to +0.6 s after a character hit.
- The shell has no fine inner line work; the glints leave the ring by a few studs only.
- Camera feel was off in every Phase B and Phase C take: its strength is not judged. Quality 2 ran in the
  robustness count, not on film. The Phase C flight views are BUILD 16 (17 changed only the hit handler).
- The root is heavy and got heavier: 302 live instances per shot at the peak (BUILD 14: 265).
- Runtime asset revision 160 holds BUILD 17. The demo place was not touched by the builder.
- Ring fractions other than the crisp ring (thin, soft, broken, spike, fringe) are estimates, not measured on a marker.

---

# Round 1 document (BUILD 5), kept for reference


Code: `examples/DemoProjectile.luau` (BUILD 5). Textures: `scripts/texgen/vfxtex/recipes/demo_projectile.py` (seed 5),
files in `assets/textures/demo_projectile/`. Captures: `captures/demos/DEMO-PROJECTILE/` (batches `d5a`-`d5k`, stills
`d5_still_*.jpg`, material boards `d5_board_lance_material_*.jpg`); the source videos (batches `d5a` to `d5k`) stay in the authoring lab and are not shipped: the sheets are the evidence.
Scorecard: `evaluation/scorecards/DEMO-PROJECTILE.md`.

## Use and context

**Game situation.** An aimed skill shot with a cooldown of about 6 s and a range of 90 studs. It flies slowly enough
to dodge. On a character it roots them for 1.2 s inside a 7-stud radius.
**Who looks, from where.** The caster sees it from behind (third person, 15-25 studs). The target sees it head-on.
Everyone else sees it side-on, up to about 100 studs away.
**What it must never do.**
- Pop into full length at the hand.
- Hide where it will land.
- Show a root area that is not 7 studs.
- Stay up past the root time.
- Leave a bright mess on screen when the next cast comes, 6 s later.

### Use card

| Question | Answer | Design consequence (layer / value) |
|---|---|---|
| The one verb | pin (travel, then root) | Two separate objects: a slender lance in flight (direction), and a cage of stakes on a frost patch (the root). Nothing in flight is round. |
| How often, overlap | every 6 s; copies overlap only in group fights | The impact clears by about +2.5 s (`d5g_cadence_2_casts_6s.jpg`). No whiteout. The camera shake fires only on real-time plays: 0.18 s on a root, 0.12 s on a surface hit. |
| Who reads it, what they learn | caster: "it left my hand, it went there". Target: "it is coming at me, how fast". Others: "who was rooted, how big is the area, when does it end" | Caster: a 0.2 s gather at the hand (the arm winds up), then the release. Target: a white nose, bow rings that face the camera head-on, and a light pool on the floor ahead. Others: a 7-stud patch with a pale rim, and stakes that stand for exactly 1.2 s and then crack. |
| Camera and distance | caster 15-25 behind; target at eye height; others side-on to 100 | The lance is 6 studs long and about 1.1 wide (honest width, no fat halo). The ribbon trail is +-0.8, life 0.36 s. The charged wake is a row of blades that reads at 100 (`d5_still_side100_charged.jpg`). |
| Where it lives | travelling; then on the target's ground | BODY rides `Kit.projectile`'s carrier. The lance length is min(6, distance travelled), so it is drawn out of the hand. ROOT sits at the floor under the root part (raycast) and turns with the shot. |
| Gameplay shape and hit moment | a 7-stud root circle, 1.2 s, from the contact frame | The patch rim is at R 0.955 of `gl_frost_patch`, scaled to 7 / 0.955, and is out in 0.08 s (glPatch). It sits on the 7-stud marker (`d5f_marker_top.jpg`, `d5f_marker_low.jpg`). The stakes snap up in 0.06 s and hold for 1.2 s (glStake), then crack. |
| What else is on screen | other players, UI, place lighting | Navy-to-blue-white palette with a dark lance body. White appears only on the release star, the nose and the burst star. Lights have range 5-10. |

### Reactions

| Varies | States or range | What changes in the effect | What stays the same | `play(opts)` / `fire` input |
|---|---|---|---|---|
| What it hit | character / wall or floor / nothing | **Character:** a crystal burst at the hit point, plus ROOT at their feet (a frost patch with a 7-stud rim, 8 stakes leaning in and 4 clamps, held 1.2 s, then crack and fall), a frost tint on the body and a frozen pose. Sheets: `d5k_react_character_final.jpg`, `d5j_final_impact_arrival_slow.jpg`. **Surface:** a crack star on a navy frost stain lying on the surface, debris and needles along the normal, and 3 shards of the broken lance standing out of the hit for 0.42 s before they fall. No stakes. Sheets: `d5e_r2_react_wall.jpg`, `d5f_r3_react_floor.jpg`. **Nothing:** at 90 studs the lance shrinks and fades in 0.25 s, with a few shards, a puff and two glints. No flash, ring or light. Sheet: `d5k_react_miss_end_final.jpg`. | launch, travel | automatic (`onHit` hit instance) |
| Charge | 0 / 1 | **In flight:** a frozen wake, i.e. clusters of 3 ice blades left standing every 4.5 studs, held 0.47 s, then falling (new element), plus a lance 1.25x larger. **On impact:** stakes 1.3x taller, a tomb of 5 stakes around the target and a 1.35x burst. The root radius stays 7. Sheets: `d5_still_side100_plain.jpg` vs `d5_still_side100_charged.jpg`, `d5k_react_charged_wide.jpg`, `d5k_react_charged_side_40.jpg`. | radius, timing | `opts.charge` |
| Cancel | soft / hard | **Soft:** the lance fizzles where it is and the trails fade over their own life (`d5g_cancel_soft.jpg`). **Hard:** everything of the shot is removed at once (`d5g_cancel_hard.jpg`). | | `shot:Cancel(hard)`, `opts.cancelAt` |
| Start / end points | any two points | The direction, the release point and the ground under the target all come from the call (`d5g_other_angle.jpg`: 36 studs from another side) | | `Demo.fire(from, to, opts)` |
| Quality | 1-3 | Tier 1 keeps the lance, the ribbon trail, the nose, the halo, the burst flash and shards, the patch, the ring and the outer stakes (`d5i_final_q1.jpg`) | | `opts.quality` |

### Direction
- **Read from behind (caster):** "frost gathers in my hand, a dark ice lance with a white tip leaves it and runs out to the target, and the target is caged".
- **Read head-on (target):** "a white point with frost rings around it, growing; a blue light runs along the floor toward me" (`d5f_headon_eye.jpg` +0.54-0.905).
- **Read side-on at 100 studs:** a bright-nosed dash with a short pale trail. Charged: the same, plus a dotted line of blades behind it.
- **Direction card:** hard facets and shards (cold through shape); dark navy crystal with a glowing spine; snap-and-hold motion (stakes up in 0.06 s, hold, crack); mist that hangs; no round shapes.

### Difference table (nearest references: ICESHOT-1 impact, ICE-BARRAGE travel, FIREBALL travel)

| Axis | Nearest reference | Ours | Different? |
|---|---|---|---|
| Silhouette and motif | ICESHOT-1: a white bloom sphere with swirling wisps (`captures/ref/ICESHOT-1/r09_close_slow.jpg`). ICE-BARRAGE: a long white streak with an orb head (`r08_side.jpg`) | A slender navy crystal lance with a white nose. On impact, a cage of stakes on a 7-stud frost patch (`d5k_react_character_final.jpg`) | yes |
| Texture families | ICESHOT: soft white wisps, bloom, sparkle | Own: frost patch with ferns and a hard rim, a crack star. Box-projected glowing spine on spike / shard meshes. Library shards, needles, frost mist | yes |
| Motion types | ICESHOT: 0.1 s bloom, then dissolve | Draw-out from the hand, slow roll plus a spiral, stakes snapping up with overshoot, a 1.2 s hold, then crack into falling pieces with gravity; the trail detaches | yes |
| Colour family and value structure | ICESHOT / BARRAGE: high-key white and pale cyan | Ink navy to deep to glacier blue to pale to blue-white. Dark bodies and bright spines | yes |
| Timing structure | ICESHOT: 3-frame bloom, about 0.4 s dissolve, sparkles to 1.2 s | A 0.2 s tell, 60 studs/s travel, an impact on the contact frame, a 1.2 s held state (gameplay time), then about 1 s of breakup | yes |

5 of 5 axes differ.
**Swap test:** on a fire or lightning skill, or on a non-rooting ice shot, the 7-stud stake cage would lie about the
gameplay. It says "pinned here for this long".

## Concept
Speed: 60 studs/s. The 90-stud range takes 1.5 s; the stage shot (11 studs) takes about 0.18 s. At walk speed 16, a
3-stud sidestep needs about 0.45 s including reaction, so a shot from 30 or more studs can be dodged. Faster would make
the head-on read useless; slower would make it a mine. Direction is read from one frame by:
- the white nose at the front,
- the lance tapering toward the back,
- the trail and shed behind,
- the bow rings left in the air behind the nose.

## Entry points and replay / reset

| Call | What it does |
|---|---|
| `Demo.build(true)` | Edit mode (`Kit.surface` needs it). Builds TELL, LAUNCH, BODY, BODY-CHARGED, WAKE, BURST(-CHARGED), ROOT(-CHARGED), SURFACE, STUB(-CHARGED), FIZZLE under `ReplicatedStorage.VFXSkill.Effects.DEMO-PROJECTILE` (attribute `Rev` = BUILD). |
| `local shot = Demo.fire(from, to, { charge, speed, quality, ignore, hand, tell, feel, onHit, range })` | Client. Any two points. `hand` welds the tell to a part. `onHit(pos, normal, hit, kind)` with kind = "character" / "surface" / "miss". |
| `shot:Cancel()` / `shot:Cancel(true)` | Soft (fizzle in place, trails fade) / hard (all of this shot removed now). |
| `Demo.play({ mode, charge, speed, quality, feel, cancelAt, cancelHard, camPos, camLook, fov })` | Stage demo. Modes: character, miss, wall (a scratch wall `D5_Wall`), floor, angle, headon. Plays the caster's cast clip and the target's frozen clip. |
| `Demo.reset()` | Hard-cancels every shot and ending since the last reset, stops the clips, removes scratch parts, rests both rigs and resets the camera feel. |
| `Demo.liveShots()`, `Demo.estimate(q)`, `Demo.spec(o)`, `Demo.capture` | Cleanup check, cost, VFXCapture spec (pass fields go to `play`, `ring = true` builds a 7-stud red marker), framing. |

Replay while playing is allowed: endings outlive their shot, and a new `play` stops only the previous cast and frozen clips.

## Layers (BUILD 5)

| Template / layer | Kind | Role | Tier | Source and notes |
|---|---|---|---|---|
| TELL GatherRing | disc_planar + frost_ring decal | anticipation | 1 | 2.4 down to 0.2 with inCubic, spin 220, 0.2 s; welded under the hand |
| TELL GatherNeedles / GatherCore / GatherDark / GatherGlint | needle (inward sphere, 110/s), hard_glow, soft_glow ink, star_flare_4pt | anticipation, dark, accent | 1/1/1/2 | library |
| LAUNCH ReleaseStar / ReleaseCore / ReleaseDark | star_flare_4pt, hard_glow, soft_glow ink | release | 1 | 0.08-0.16 s |
| LAUNCH MuzzleRing | disc_planar + frost_ring | release | 1 | Scale 1.6, 0.14 s, drift 3 (round 1-2: was 3 and 0.24 s and haloed the caster's head) |
| LAUNCH Kickback / ShotNeedles / ReleasePuff (+Dark) / ReleaseLight | needles back and forward, frost_mist_4x4 + cloud_soft, light | accent, secondary | 2 | light range 5, peak 2 (round 2: was 7 and lit the wall and the floor) |
| BODY Lance | spike mesh, SmoothPlastic #101e46 + ice_trail_strip decal on all faces, emissive 8 | primary | always (code-driven) | Length = min(6k, travelled). Roll 2.4 rad/s. Material chosen on `d5_board_lance_material_side.jpg` / `_34.jpg`. |
| BODY Nose / Halo / HaloDark | star_flare_4pt (locked), soft_glow body, soft_glow ink | primary / secondary / dark | 1/1/2 | |
| BODY BowRings | frost_ring, VelocityPerpendicular, 14/s | secondary (head-on read) | 2 | |
| BODY Spiral | spiral_ribbon mesh + energy_strip surface, spin 900 | accent | 2 | |
| BODY Ribbon | trail, ice_trail_strip Wrap, +-0.8, life 0.36, brightness 5 | primary | 1 | Enabled only once the lance has travelled TrailZ + 0.2 (no streak from the hand). Round 3: brightness 3 -> 5. |
| BODY MistShed (+Dark) / ShardShed / Speedlines / TravelLight | cloud_soft, shards_4x4 (gravity 25, drag 2), needle box surface, light range 7 | secondary / accent | 2/2/2/3/2 | |
| WAKE (charged) | 3 shard_a / shard_c blades swept back, held 0.47 s, then Fall copies (gravity 40) + glint | primary of the charge | 1 | every 4.5 studs |
| BURST(-CHARGED) | ice_burst_toon_4x4 flash, soft_glow ink, star, 18 shards, needles, frost mist + dark | impact | 1-2 | x1.35 charged |
| ROOT Patch | disc_planar 7/0.955: `gl_frost_patch_shade` ink (alpha 0.25) + `gl_frost_patch` with mask, tint #c4d0e2, emissive 1.6 | primary (gameplay edge) | 1 | Held to about +1.2 s, gone by +2.1. Round 1: tint and emissive lowered (it read as a magic circle). |
| ROOT ShockRing | disc_planar 7/0.86 + frost_ring | secondary | 1 | out to the rim in 0.3 s |
| ROOT stakes | 8 outer spikes (r 6.2, leaning 24 deg in) + 4 clamps (r 1.55) + 5 tomb stakes (charged); color #24509e, glow 12 | primary | 1 (clamps 2) | glStake: up in 0.06 s with 10 % overshoot, hold 1.2 s, then 2 shard_b pieces each (drift, gravity 45) + a crack spray |
| ROOT mist, dark mist, crack mist, hold glints, last glints, RootLight | frost_mist_4x4, cloud_soft, star_flare_4pt, light range 10.5 | secondary / accent | 2/3 | |
| SURFACE Crack | disc_planar 3.6: `gl_frost_patch_shade` ink stain (alpha 0.3) + `gl_crack_star` with mask, emissive 3 | primary | 1 | Round 3: the stain was added (the cracks vanished on the light floor). |
| SURFACE ring, flash, dark, debris, needles, mist (+dark), glints, light | as BURST | | 1-2 | along the normal |
| STUB(-CHARGED) | 3 shard_a / shard_c in #3d85eb, fanned back toward the shooter, held 0.42 s, then fall | secondary | 1 | Round 2: replaced the spike butt that read as a dark cube. Round 3: color stake -> body. |
| FIZZLE | shards, puff + dark, glints | miss | 1-2 | no flash, ring or light |
| Frost tint | Highlight on the rooted character, fill (168,217,255) at 0.55 | reaction | n/a | held 1.2 s, fades in 0.3 s |
| Removed in round 3 | RibbonDark (trail_soft navy, +-1.6, LE 0) | | | Read as a pale, hard-topped slab near the impact (`d5_still_trailend_r3_before.jpg`). |

## Timing (stage shot, 11 studs; screen clock)

| Event | Authored | Observed (sheet, cell) | Reference |
|---|---|---|---|
| First visible (tell) | 0 | +0.015 needles, ring +0.052 (`d5e_r2_player_20.jpg`) | n/a |
| Release (lance appears, flash) | +0.20 (arm release key at 0.2) | +0.186 to +0.218 (`d5e_r2_player_20.jpg`) | FIREBALL start (`r12_wide_startup.jpg`) |
| Contact (stage) | 0.2 + d / 60, about +0.38 | lance at the body +0.383, root up and lance gone +0.432 (`d5j_final_impact_arrival_slow.jpg`, 0.25x). In code it is the same frame (onHit hides the lance and spawns BURST and ROOT). | ICESHOT bloom +0.006 to +0.097 (`r09_close_slow.jpg`, reconstructed) |
| Stakes fully up | contact + 0.06 (5 % of 1.2 s) | up in the first impact cell (`d5j_final_impact_arrival_slow.jpg` +0.432) | |
| Stakes crack | contact + 1.2, about +1.6 | +1.651 to +1.705 (`d5f_marker_low.jpg`, `d5e_r2_player_20.jpg`) | |
| Patch gone / clear | contact + 2.1, about +2.5 | faint +2.2, clear +2.47 (`d5i_final_q1.jpg`, `d5k_react_charged_wide.jpg`) | ICESHOT sparkles to +1.2 |
| Wall contact (6 studs) | +0.30 | +0.309 (`d5e_r2_react_wall.jpg`); crack readable to +2.0 | |
| Miss end (90 studs) | +1.70, shrink 0.25 | +1.65 still flying, +1.85 shrinking, last glint +2.25 (`d5k_react_miss_end_final.jpg`) | |
| Next cast | +6 | the first impact is gone long before (`d5g_cadence_2_casts_6s.jpg`) | |

## Capture setup
- The demo place, stage `workspace.VFXDemoStage` (Caster, Target, Marks), Baseplate lighting, quality 3, 1x unless stated.
- The spec is `D.spec({ frame = Caster home, defaults = { feel = false } })`. Every pass is filmed with `video_capture` plus `VFXCapture.film`, then processed with `tools/process_batch.ps1 -Out demos`.
- Each batch starts with a throwaway "warm" pass, because the first pass of a batch was misaligned once (d5c).
- The fixed review cameras are `camPos` / `camLook` (VFXPreview).
- Stills: `D.play({ speed = 0.1-0.2 })` + `P.camera`, then `screen_capture`.

## Sheets by phase
- **Primary-shape study (quality 1, BUILD 1):** `d5a_q1_wide.jpg`, `d5a_q1_side_40.jpg`, `d5a_q1_close_slow.jpg`.
- **Launch:**
  - `d5j_final_launch_close_slow.jpg` (0.25x)
  - `d5j_final_player_20.jpg`
  - `d5e_r2_player_20.jpg` (round 2 after)
- **Travel:**
  - `d5j_final_side_40.jpg`
  - `d5_still_side100_plain.jpg`, `d5_still_side100_charged.jpg`
  - `d5h_side_100_plain.jpg` (fov 70), `d5h_side_100_charged.jpg` (fov 60: not matched, use the stills)
  - `d5f_headon_eye.jpg`
- **Impact:**
  - `d5j_final_impact_arrival_slow.jpg` (0.25x, trail end)
  - `d5k_react_character_final.jpg`
  - `d5f_marker_top.jpg`, `d5f_marker_low.jpg`
  - `d5j_final_top.jpg`
- **One take:**
  - `d5i_final_q3.jpg`
  - `d5k_react_plain_wide.jpg`, `d5k_react_charged_wide.jpg`
  - `d5h_final_wide_dark.jpg`, `d5h_final_wide_light.jpg`, `d5h_final_wide_60.jpg`, `d5h_final_wide_120.jpg`
- **Reactions:** `d5e_r2_react_wall.jpg`, `d5f_r3_react_floor.jpg`, `d5k_react_miss_end_final.jpg`, `d5k_react_charged_side_40.jpg`, `d5g_other_angle.jpg`.
- **Robustness:** `d5i_overlap_x4.jpg`, `d5i_rapid_6x0_2.jpg`, `d5i_final_q1.jpg`, `d5g_cancel_soft.jpg`, `d5g_cancel_hard.jpg`, `d5g_cadence_2_casts_6s.jpg`.

## Revision log

| Round | Evidence (before) | Change | After (matched sheet) |
|---|---|---|---|
| 1 (BUILD 1 -> 2) | `d5a_q1_player_20.jpg`: the tell is invisible from behind. `d5b_full_close_slow.jpg` / still1: the stakes read as dark dots, the patch ferns are a loud "magic circle", and the dark mist shed is grey smoke. | GatherRing added, core and needles bigger. MuzzleRing 3 -> 2. Stakes #24509e, glow 12. Patch tint #c4d0e2, emissive 2.5 -> 1.6. MistShedDark 0.74. Ribbon life 0.22 -> 0.3. | `d5c_r1_player_20.jpg` (the ring reads from behind). `d5c_r1_close_slow.jpg` (brighter stakes). `d5c_r1_top.jpg` (patch quieter). |
| 2 (BUILD 2 -> 3) | `d5c_r1_player_20.jpg` +0.212-0.378: the release light pools on the floor and the muzzle ring haloes the head. `d5d_react_wall.jpg` +0.232: a blue spot on the wall. `d5d_react_floor.jpg` +0.75-0.92: the stub reads as a dark cube. `d5d_react_miss_side_70.jpg`: a thin, short streak. | ReleaseLight range 7 -> 5, peak 2, out 0.16. MuzzleRing 1.6 / 0.14 s. Halo moved to tier 1. Ribbon +-0.8, life 0.36. STUB redesigned as 3 fanned shards. | `d5e_r2_player_20.jpg` (the pool is gone; the ring is smaller and gone by +0.35). `d5e_r2_react_floor.jpg` (shards, not a cube). `d5e_r2_react_wall.jpg` (the wall still shows the travel light from +0.24: accepted as the lance lighting what it approaches). `d5e_r2_react_miss_side_70.jpg` (only slightly longer). |
| 3 (BUILD 3 -> 5) | `d5e_r2_react_floor.jpg` +1.06-2.2: the white cracks are invisible on the light floor at 28 studs. `d5_still_side100_plain.jpg`: a faint dash. `d5_still_floor_r2.jpg`: navy stub chips. `d5i_impact_arrival_slow.jpg` +0.38-0.66 and `d5_still_trailend_r3_before.jpg`: RibbonDark is a pale, hard-topped slab. | Crack gets a navy frost stain. Ribbon brightness 3 -> 5, mid alpha 0.3 -> 0.15. Stub color #3d85eb. RibbonDark removed (narrowing to +-1.1 at 0.62 did not fix it: `d5_still_trailend_r3_narrow.jpg`; without it: `d5_still_trailend_r3_nodark.jpg`). | `d5f_r3_react_floor.jpg` (stain and crack read to +2.2, blue shards). `d5f_r3_react_miss_side_70.jpg` (a slightly brighter streak). `d5j_final_impact_arrival_slow.jpg` (no slab). |

## Robustness and performance (client, Play, BUILD 5, same session)

| Test | Result |
|---|---|
| `VFXCapture.baseline(4)` | avg 16.67 ms, P95 18.11, max 18.98 (240 frames) |
| `VFXCapture.stress` 20 plays every 0.25 s (q3) | avg 16.71 ms, P95 18.19, max 22.17. Peak: 3625 instances, 238 emitters (15 enabled), 4 trails, 16 lights. After: back to 797 before-count, 0 enabled, 0 leaked. |
| Same at quality 1 | avg 16.66, P95 17.98, max 19.60. Peak enabled emitters 2. 0 leaked. |
| Rapid fire 6 x 0.2 s | avg 16.66, P95 18.11, max 19.34. Peak 2511 instances, 5 trails. 0 leaked (`d5i_rapid_6x0_2.jpg`). |
| Replay at +0.3 and +0.8 while playing | clean afterwards |
| 5 charged plays 0.1 s apart, then hard reset at +0.6 (105 active meshes) | `Kit.activeMeshes() == 0`, `VFXKit_Live` empty, `liveShots == 0`, no scratch |
| Wall mode, then reset | `D5_Wall` removed |
| Soft / hard cancel in flight | `d5g_cancel_soft.jpg` (fizzle), `d5g_cancel_hard.jpg` (gone the next frame) |
| `Kit.liveCurve` peaks (q1 / q3) | BODY loop 2 / 53. BURST 10 / 42. ROOT 0 / 61 (+1.26). LAUNCH 3 / 24. SURFACE 9 / 33. A root hit at q3 is about 103 particles plus 38 meshes (ROOT `Kit.estimate`: 38 meshes, 219 decals, 17 emitters, 1 light). |

The frame times are capped at 60 fps (VSync), so the differences from the baseline are inside the noise. The lab has no uncapped run.

## Lifecycle (`Demo.LIFECYCLE = 2`, 1.1.0)

Measured 2026-12-05 in the clean place, runtime revision 162 (`lab:demos/CLEAN_PLACE_VERIFICATION.md` section 12);
the look is unchanged (BUILD 17, fingerprint `0679e97e6808408c`).

- `shot:Cancel(true)` during the ice root removes the frozen tint (`Highlight` `Target.D5_Freeze`) with everything
  else: +0 instances 0.1 s later (before: the tint stayed about 2 s on its own timer).
- A shot has `shot.ended` and `shot.onEnded`.
- The stage demo's `Workspace.D5_Wall` goes when the last shot fired at it has ended (2.45 s after the cast) or was
  hard-cancelled; five wall shots share one wall. Before, it stayed until `reset()`.
- Still open: a hard cancel during the ice root leaves the stage Target's frozen body clip playing to its end
  (1.2 s, no instance); only `reset()` stops it and puts the rig back.
- A shot is not tied to its caster: it flies on through a respawn (+285 / +230 / +0 at 0.2 / 1.2 / 5.7 s).
- One cast peaks at +290 instances at quality 2 and 3 alike; the frost tint is the demo's one `Highlight`
  (`references/mesh-vfx.md` section 9 for its limits).

## Dependencies and asset ids
- Kit: VFXKit (mesh, decal, surface, emitter, trail, light, carrier, projectile, loop, spawn, rescale, ease, estimate, liveCurve, shake), VFXAssets, VFXAnim (cast and frozen clips, hand-keyed), DemoStage, VFXPreview (review camera), VFXCapture.
- Meshes (shipped kit): spike, shard_a, shard_b, shard_c, spiral_ribbon, disc_planar.
- Library textures: needle, hard_glow, soft_glow, star_flare_4pt, frost_ring, ice_trail_strip, energy_strip, frost_mist_4x4, cloud_soft, shards_4x4, ice_burst_toon_4x4.
- Own textures (uploaded 2026-12-05, recipe `demo_projectile.py`):

| Texture | Asset id |
|---|---|
| gl_frost_patch | 102113184719000 |
| gl_frost_patch_mask | 119132473615859 |
| gl_frost_patch_shade | 97883455736605 |
| gl_crack_star | 134026415224156 |
| gl_crack_star_mask | 105675419888362 |

## Known gaps
- At 100 studs side-on the plain lance is a small bright dash with a faint trail (`d5_still_side100_plain.jpg`). ICE-BARRAGE's long white streak reads far better at range.
- The impact has less energy than ICESHOT-1's bloom (no 2-3 frame peak flash that owns the screen); the cage carries it instead.
- Head-on from the target's eye, the burst mist fills the view for about 0.2 s, and a stake inside the root radius stands near the camera (`d5f_headon_eye.jpg` +1.10-2.2). This is acceptable for "you are caged", but not designed.
- The floor crack is still faint at 28 studs (the stain carries the read).
- The travel light lights the wall before contact (`d5e_r2_react_wall.jpg` +0.24).
- The lance spine is a box-projected decal (the spike mesh has no UVs), so the facets show stretched streaks up close.
- Not verified: an uncapped frame-time run, a clean-place install, and the `d5h` side-100 sheets as a matched pair (different fov).
