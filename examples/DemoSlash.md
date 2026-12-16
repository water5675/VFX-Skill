# DEMO-SLASH: Violet Rend (katana ability), round 5, Phase A and Phase B

> **Phase B (2026-12-05): the module is now `Demo.REV = 6`.** Sections 0 to 11 below describe the Phase A build
> (rev 5) and are kept as written; **section 12** holds everything Phase B measured and changed (pair shots and
> line-up beside CHARA, the rev 6 layer changes, what is not verified). Phase B stopped after one revision round.
>
> **Phase B, part 2 (2026-12-05 05:47): the module is now `Demo.REV = 12`**, which is rev 6 plus three fault fixes
> (lines end at the reach, no PointLight, a follow-through after the hit). The client approved rev 6; **section 13**
> has the boards for the pick between rev 6 and rev 12, the changed layers, the final line-up and what is open.
>
> **Rev 13 (2026-12-05 06:15): the module is now `Demo.REV = 13`** = rev 12 with the hit-confirm flair of the full
> contact back at rev 6's values (the lead's hybrid for the client's pick between rev 6, rev 12 and rev 13).
> **Section 14** has what was restored, the three-build pick boards and the numbers. The client then picked rev 13 (2026-12-05): rev 13 is the approved slash.

Module: `examples/DemoSlash.luau` (installed as `ReplicatedStorage.VFXSkill.Demos.DemoSlash`, `Demo.REV = 5` in Phase A, 6 now).
Every visible layer uses a catalogue texture of the reference place (ids in `Demo.TEX` and in section 3); the
demo-made textures of rounds 1 to 4 are no longer used (`Demo.OLD_TEX`, Appendix A). No mesh, no SurfaceAppearance.
Sheets: `captures/demos/DEMO-SLASH/`, round 5 = `d1ua` to `d1un`. Scorecard: `evaluation/scorecards/DEMO-SLASH.md`.

**Status.** Phase A was done in the demo place, without the reference rig in the same shot. Every comparison below is
a **still pair board**: our frames from one recording beside cells of CHARA's evidence sheets from another. Scores
are provisional and held at the middle band. Phase B (pair shots in one recording, `pair_metrics.py`, the line-up) is
open; section 11 says what it needs.

## 0. Use and context

### 0.1 Use card

Stated use (brief): a sword ability, not a basic attack. Cooldown about 6 s. Two wide cleaves; each cut damages
everything along its cut line, cut 1 out to 12 studs to each side of the contact, cut 2 (the finisher) to 17. The
player sees it from behind the caster at 15 to 25 studs; enemies from the front and the sides, often at 30 to 60.
Several players may use it at once. Each cut can hit or miss on its own.

| # | Question | Answer | Consequence in this build (layer or value) |
|---|---|---|---|
| 1 | What does the player do with it? | Cut: two cleaves along a line. | The primary shape is a line in the cut plane: crescents on the blade's measured arc (`CresBody`, `CresEdge`) and the bright cut line through the contact (`LineHot`, `LineStreak`, `LineGlow`). Nothing radial is larger than the line is long. |
| 2 | How often, can it overlap itself? | About every 6 s; a cast is 2.45 s; several casters at once. | It may be bright for a few frames but must leave the screen fast: cut 1 is gone 0.45 s after its cue, the cast by about 1.9 s (section 4). One camera event per cast (shake and FOV punch on the finisher's hit only). `lives` are kept per caster, so casters do not cancel each other. |
| 3 | Who reads it, what must each learn? | Caster: it came out, and whether each cut hit. Enemies: where the cleave reaches. | Hit and miss differ by structure (0.2). The cut line is drawn on every cut, hit or miss, to the cleave's real ends. The wind-up glint on the blade (`D1Glint`, `D1GlintStar`) is the only warning; the ability is not a dodge-timed telegraph. |
| 4 | Camera and distance? | Third person behind the caster at 15 to 25; enemies front and side at 30 to 60. | Judged on `player 20`, `player 30`, `enemy 40`, `side 40`, `wide 60` sheets, not on the close study view. The arc beams and the line are camera-facing beams, so the cut does not collapse to nothing when the camera sits near the cut plane. |
| 5 | Where does it live? | The swing on the blade's path, the cut in world space. | Templates are spawned in world space at the cut frame and never welded: the line stays where the cut was while the caster recovers. Blade trails ride the katana. |
| 6 | Gameplay shape? | A line: 12 (cut 1) and 17 (cut 2) studs to each side of the contact, at the cue frame. | `Demo.REACH = { 12, 17 }`: every band, the held line and the streaks' flight end at +-REACH (marker pass, 0.4). The cue is the measured fastest blade frame (0.383 s and 1.050 s). |
| 7 | What changes from use to use? | Each cut hits or misses; a hit can be on several targets anywhere on the line; the viewer is the caster or someone else. | Three templates per cut (swing, hold, contact). `D.play({ hits = { a, b } })`, `contacts`, `feel`, `quality` (0.2). |
| 8 | What else is on screen? | Other casters' slashes, the place lighting, light and dark floors. | Bodies at negative LightEmission so stacked layers stay violet instead of adding up to white; white-hot only on thin cores and a 3-frame flash; three casters at quality 2 filmed from 60 studs. |

### 0.2 Reactions

| Input | State A | State B | What stays | Sheets |
|---|---|---|---|---|
| `hits[i]` (per cut) | **Hit:** swing + hold group (held line, streak wave, the rend: dark rift that snaps shut with a pop) + one contact group per target (flash, streak fan, sparks, splatter, violet light), hit-stop 0.05 / 0.09 s, target flinch; the finisher's hit adds one shake and FOV punch. | **Miss:** swing group only: crescents, the cut line to +-REACH, streaks along it, blade trail; gone 0.25 s after the cue. No flash, no light, no rift, no hit-stop, no shake, no flinch. | Swing shape, cut line, palette | `d1un_reaction_board_cut1_player30.jpg`, `d1un_reaction_board_cut2_player30.jpg` (same view, hit left, miss right; contact, +0.1 s, +0.4 s) |
| `contacts` (offsets along the line) / `D.contact(i, cutCF, worldPos)` | one target at the contact | a contact group at every target hit on the line | the cut | `d1um_final_two_targets_hit_cut2.jpg` (second target 7 studs along the line; see known gaps: two contacts close together add up to a white patch) |
| `feel` | caster's client: hit-stop, shake, FOV punch | other viewers: none | everything visible | used with `feel = false` for the extra casters in `d1um_final_three_casters_q2_wide_60_both_cuts.jpg` |
| `quality` | 3: all layers | 1: tier-1 layers only, counts scaled | swing line, flash, fan | `d1um_final_quality_1_hit_player_20_both_cuts.jpg`, `d1um_final_quality_1_miss_player_20_both_cuts.jpg` |
| cancel | `h:Cancel()`: cues stop, spawned effects play out | `h:Cancel(true)`: effects removed at once | | `d1um_final_soft_cancel_at_0_12_hit_cut2.jpg`, `d1um_final_hard_cancel_at_0_12_hit_cut2.jpg`, `d1um_final_hard_cancel_at_0_12_miss_cut2.jpg` |

How game code uses it (the effect never decides gameplay):

```lua
local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash)
-- whole cast on a rig, anywhere (the rig needs the stage katana, see section 2):
local h = D.play({ caster = rig, at = cf, target = false, hits = { true, false }, feel = isLocalCaster })

-- or drive the three groups from your own animation markers:
local cutCF = D.cutFrame(i, rig.HumanoidRootPart.CFrame, rig)   -- origin = contact on the blade's arc, +X = cut direction
D.swing(i, cutCF)                                    -- every cut, at the cue frame
if #targetsHit > 0 then
    D.hold(i, cutCF)                                 -- once per cut that hit anything
    for _, t in ipairs(targetsHit) do
        D.contact(i, cutCF, t.chestPosition)         -- once per target: the fan keeps the cut's direction at that point
    end
end
```

### 0.3 Where the round-4 build did not fit the use, and what was done

| # | Misfit in round 4 | Fix in round 5 | Before | After |
|---|---|---|---|---|
| 1 | The look: black jagged cut-outs with a violet outline, darker than the sky; an object, not light (lead's reading of `d1ta_board_close18_cut2.jpg`; same on the round-4 build from the real camera). | Rebuilt from the place's textures as light: saturated violet bodies at negative LightEmission, thin white-hot cores, streak fan, sparks. | `d1ub_before_player_20_cut2.jpg`, `d1te_board_close18_cut2.jpg` | `d1ul_board_before_after_player20_cut2.jpg` (before left, after right), `d1ul_board_three_way_close18_cut2.jpg` (round 4 over round 5, each beside CHARA-SLASH2) |
| 2 | One template per cut with the contact inside it: a cut that missed looked exactly like a hit. | Three templates per cut; miss = swing only. | (no miss path existed) | `d1un_reaction_board_cut1_player30.jpg`, `d1un_reaction_board_cut2_player30.jpg` |
| 3 | The held line ran 15 / 19 studs to each side, past the 12 / 17-stud cleave. | Every layer ends at +-REACH; streak births and speeds scaled so their flight ends there too (revision 3). | `d1uj_v5_markers_player_30_both_cuts.jpg` (streaks 5 to 8 studs past the posts) | `d1ul_final_markers_player_30_both_cuts.jpg`, `d1ul_final_markers_side_40_both_cuts.jpg` |
| 4 | Contact burst fixed to the stage target. | `D.contact(i, cutCF, worldPos)`; `contacts` option. | | `d1um_final_two_targets_hit_cut2.jpg` |
| 5 | Follow-through of 0.6 to 1.05 s on cut 1 ran into cut 2's cue (0.667 s later). | Cut 1's contact lives x 0.75; nothing of cut 1 left 0.45 s after its cue. | | `d1ul_final_player_20_cut1.jpg` (+0.457: a few flecks; +0.527: empty; cue 2 is at +0.75 on that sheet) |
| 6 | Weight: hit-stop on both hits plus shake, for a 6 s ability, also when nothing was hit. | Hit-stop only on a hit (0.05 / 0.09 s); shake and FOV punch only on the finisher's hit; none for other viewers (`feel = false`). | | `d1um_final_cadence_two_casts_6_s_apart.jpg` |
| 7 | One cast at a time in the whole client (module state). | State per caster; a caster's new cast soft-cancels only its own previous one. | | `d1um_final_three_casters_q2_wide_60_both_cuts.jpg`, `d1um_final_recast_x4_every_0_3.jpg` |
| 8 | Five strip layers lay sideways (library strips that flow along X on Beams and Trails). | Catalogue Beam / Trail strips that flow along the image's Y. | `d1ua_before_iso_ArcGlow_d6_cue2.jpg`, `d1ua_before_iso_CoreUnder_CoreLine_d8_cue2.jpg`, `d1ua_before_iso_blade_trails_d8_cue1.jpg`, `d1ub_before_iso_blade_trails_1x_player_8_cue1.jpg` | `d1ug_after_iso_arc_beams_d6_cue2.jpg`, `d1ug_after_iso_HoldGlow_HoldCore_d8_cue2.jpg`, `d1ug_after_iso_blade_trails_d8_cue1.jpg`, `d1ug_after_iso_blade_trails_1x_player_8_cue1.jpg`, `d1ug_after_iso_cut_line_beams_d8_cue2.jpg` |
| 9 | Templates had to be built in Edit mode (SurfaceAppearance). | No SurfaceAppearance: `D.build()` also works in a running game. | | |

Not verified: the round-4 build's cut 1 from the real camera. My "before" recording (`d1ub`) shows no cut-1 effect at
all in its three cut-1 passes (`d1ub_before_player_20_cut1.jpg`, `_study_11_cut1.jpg`, `_enemy_40_cut1.jpg`); cut 2
played normally in the same recording. I did not find the cause and the round-4 module is no longer installed, so
those three sheets are not evidence of the round-4 look. Round 4's own sheets of cut 1 are `d1te_board_study11_cut1.jpg`
and `d1te_board_close18_cut1.jpg`.

### 0.4 Fit-to-use passes (final build)

| Check | Sheet | What it shows |
|---|---|---|
| Real camera, 20 and 30 studs behind | `d1ul_final_player_20_cut1.jpg`, `d1ul_final_player_20_cut2.jpg`, `d1un_final_player_30_cut1_hit.jpg`, `d1un_final_player_30_cut2_hit.jpg` | Both cuts read as a bright diagonal line with a fan at the target; the caster stays visible in front of it. |
| Round-4 open point (cut 1 thin at +0.1 s) from the real camera | `d1ul_final_player_20_cut1.jpg` cells +0.124 to +0.226 (cue at +0.083) | A dense violet fan on both sides of the target with the hot line through it. Not thin from here; left as it is. |
| Enemy view, front, eye height, 40 | `d1un_final_enemy_40_cut1.jpg`, `d1un_final_enemy_40_cut2.jpg` | The line and its direction read; the flash is small at this distance. |
| Side 40 | `d1un_final_side_40_cut2.jpg` | The cut plane is nearly edge-on: the cut reads as a narrow upright spray, the weakest view. |
| Marker pass (neon posts 0.18 x 3 x 0.18 at +-REACH on each line; yellow cut 1, green cut 2) | `d1ul_final_markers_player_30_both_cuts.jpg` (+0.175, +0.207: cut 1; +0.906, +1.008: cut 2), `d1ul_final_markers_side_40_both_cuts.jpg` | The bright line ends on the post on both cuts. One or two faint thin streaks pass the post by 1 to 2 studs for a frame (cut 1, +0.207). Within about 10 % by eye. **Only the upward end can be checked:** both lines are tilted (32 and 40 degrees), so the other post is under the floor (cut 1: y = -3.0, cut 2: y = -7.1; contact height 2.9 / 3.1); the line reaches the floor about 6 (cut 1) and 5 (cut 2) studs from the contact on that side. |
| Cadence: two casts 6 s apart | `d1um_final_cadence_two_casts_6_s_apart.jpg` | Empty from +1.92 to +5.72; the second cast (+6.49, +7.22) looks like the first; `VFXKit_Live` empty afterwards. The recording stopped at 22 s, 8.76 s into this pass, after the second cast's cuts. |
| Inside one cast: cut 1 ended before cue 2 | `d1ul_final_player_20_cut1.jpg` | Empty at +0.527; cue 2 at +0.75. |
| Three casters, quality 2, 60 studs | `d1um_final_three_casters_q2_wide_60_both_cuts.jpg` | Three separate violet slashes; the only white is the 3-frame flash at each contact (+0.094). No pile. |
| Light and dark backdrop | `d1un_final_close_18_cut2_dark.jpg`, `d1un_final_close_18_cut2_light.jpg` | Holds on both; on the light floor the dark partners carry the edge. |

### 0.5 Originality record

Nearest reference: CHARA-SLASH1 / SLASH2 (and CHARA-COMBO for the sequence).

| Axis | CHARA | Ours | Different? |
|---|---|---|---|
| Composition | One flat burst at the target: a star, a few very long thin lines, a streak fan; nothing follows a weapon. | Crescents on the blade's measured arc, a cut line of the cleave's true length through the contact, a contact group per target, a dark rift in the held line. | Yes |
| Motion | Radial: pieces thrown from the contact; flipbook splatter; a smoke puff. | Along a line: crescents sweep round the arc, streaks run both ways along the cut and stop at its ends, the rift's lips bow open and snap shut. The contact fan itself moves like CHARA's. | Yes (the fan is shared) |
| Timing | One hit: burst of about 0.2 s, residue to 0.9 s. | Two cues 0.667 s apart; each is swing 0.15 s, hold 0.3 s, snap at +0.36 / +0.44 s; cut 1 short so the finisher is the long one. | Yes |
| Reactions | None: it plays the same every time. | Hit or miss per cut, a contact per target, viewer feel, quality. | Yes |
| Colour script | Saturated red bodies, thin white-hot cores, black-red streak partners. | Saturated violet-magenta bodies, thin white-hot cores, ink-violet partners. | **No**: the same script in another hue family. |

4 of 5 differ. **Swap test:** the swing and hold groups would not fit another weapon unchanged: the crescent radius
and plane come from this clip's blade arc (5.62 / 4.80 studs, 32 / 40 degrees) and the line length from this
ability's reach. The contact group (CHARA's fan and speed-line textures with CHARA's numbers, in violet) would fit
any violet blade hit; it is the least original part and the first thing to redesign if this effect needed more
identity.

Layers by source of their texture (50 visible layers): LOVE-SKILL 12, LQ-SAFE 8, MAINEXP 8, CHARA 6, AQUA-AURA 5,
CARNAGE 4, ICESHOT 3, GALACTIC-AURA 2, TRAIL 2. The largest share is 24 %.

## 1. Concept

Two cuts with the body animation and the VFX on one clock (the clip and its measurement are unchanged from round 4):
the caster steps in and cuts down from its right to its left (plane tilted about 32 degrees), drops, coils, and makes
a bigger rising cut back the other way (the finisher, about 40 degrees), holds, flicks the blade and steps back.

The cut is drawn as light. Palette: ink `#0a0314`, deep `#3c1280`, violet `#7d2eff`, hot `#a877ff`, lilac `#d6bcff`,
white, magenta accent `#ff9df0`.

- **Swing (every cut):** four flat crescents on the blade's arc (dark partner, brush body, thin sparkly edge, crisp
  white edge), three camera-facing arc beams, the cut line as five bands from the contact to +-REACH (dark partner,
  soft glow, scratchy streak tile, ragged band, hot core), thin streaks and dashes flying along the line.
- **Hold (a cut that hit):** the line stays as a hot core in a soft glow for 0.30 / 0.34 s with a second wave of
  streaks, glints, sparks and flecks leaving it; inside it the motif, **the Rend**: a dark rift opens across the
  target between two bowed white lips and snaps shut with a small starburst.
- **Contact (per target):** a 3-frame flash, a violet starburst and radial burst, CHARA's streak fan forward and
  back, speed lines, sparks, splatter, flecks, a violet light; the finisher adds a ring in the cut plane.
- **Blade:** two trails on the katana while the tip is faster than 70 studs/s, a glint at each wind-up.

## 2. Entry, replay, reset

```lua
local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash)
D.build()            -- templates under Effects["DEMO-SLASH"]: Cut1Swing, Cut1Hold, Cut1Contact, Cut2Swing, Cut2Hold,
                     -- Cut2Contact, StepDust, Blade.  Rebuilds when the stored Rev is older; D.build(true) forces it.
                     -- Works in Edit mode and in a running game.
print(D.analyze())   -- measured timing: cue, tip speed, radius, plane tilt, contact point

local h = D.play()                              -- stage caster and target; { duration = 2.45, Cancel = function(self, hard) }
D.play({ hits = { true, false } })              -- per cut: did it hit?  default { true, true }
D.play({ contacts = { 0, 7 } })                 -- contact groups at these offsets (studs) along each cut line; default { 0 }
D.play({ caster = rig, at = cf, target = dummy })   -- any rig, anywhere.  target = false: no target (hits still decide the look)
D.play({ feel = false })                        -- no hit-stop, shake or FOV punch (other players' casts)
D.play({ speed = 0.25 })                        -- slow motion: body, markers, particles, beams and blade trails
D.play({ quality = 1 })                         -- kit tiers 2 and 3 dropped
D.play({ startAt = 0.30 })                      -- start just before cue 1 (0.98 for cue 2)
D.play({ primaryOnly = true })                  -- crescents and arc beams only
D.play({ only = { "FanF", "FanB" } })           -- isolation by layer name, blade layers included (TrailGlow, TrailHot, D1Glint, D1GlintStar)
h:Cancel()   h:Cancel(true)                     -- soft: cues stop, spawned effects play out; hard: removed at once
D.reset()                                       -- every caster's cast stopped, stage rigs back on their marks, trails cleared
D.cutFrame(i, rootCF, caster)   D.swing(i, cutCF, o)   D.hold(i, cutCF, o)   D.contact(i, cutCF, worldPos, o)
```

- **A rig that can cast:** the stage caster's skeleton (it is cloned for the crowd pass) carrying the stage katana: a
  part named `Katana` with the attachments `BladeBase`, `BladeMid`, `BladeTip`, on a joint named `Katana`
  (`DemoStage.build`). The blade layers (**5 instances**: Folder `D1Blade` with the Trails `TrailGlow` and
  `TrailHot`, and the emitters `BladeTip.D1Glint` and `D1GlintStar`; earlier texts said 3) are attached to a rig on
  its first cast and stay.
- With `caster` given, the target is never moved; the stage target stands 6.5 studs in front of the caster's start
  mark (`Demo.START_Z = -7.5`, 14 studs from home).
- The same caster casting again soft-cancels its own previous cast. Different casters run side by side.

**Lifecycle 2 (`Demo.LIFECYCLE = 2`, runtime revision 162, 2026-12-05; found by the clean-place check, measured in
`lab:demos/CLEAN_PLACE_VERIFICATION.md` section 12; the look is unchanged, fingerprint `31d3ed19a1bdfb67`).**

| Call or case | What it does now |
|---|---|
| `Demo.check(caster?, target?) -> ok, reason` | Says whether a rig can cast, without playing. |
| `play` on a rig that cannot cast (no `Katana`, no `RightHand` / `Grip` joint, no `HumanoidRootPart`, katana without `BladeTip`) | One `warn` naming the missing part, and a handle `{ duration = 0, failed = reason, Cancel }`. Nothing is played or left behind. Rev 13 before the patch raised a raw error per call. |
| The stage caster without a katana | `build` and `play` arm it from `VFXSkill.Props.Katana` themselves. For your own stage code the call is `DemoStage.build({ katana = VFXSkill.Props.Katana })`; the bare `DemoStage.build()` gives a caster without one. |
| `build(true)` on a caster that cannot cast | Warns "Nothing was built; the existing templates are kept". |
| The caster leaves the Workspace (destroyed, respawn) | Its cast ends hard at once: 0 new instances 0.2 s and 1.2 s after a respawn (before: `Cut2Hold` was spawned at the old place). |
| A `Cancel` on an old handle | Ends that handle's own cast only, not the caster's newer one. |
| `Demo.reset()` | Hard-stops every clone: +0 after 0.1 s (before: +65 for under 1 s). Keeps the five blade layers. |
| `Demo.strip(caster?)`, `Demo.reset(true)` | Remove the five blade layers (from one caster, or from all); `strip(caster)` during a cast ends it hard. A stress run with new casters calls `reset(true)` before its "after" count, or it reports 5 leaked instances per caster. |

Rev 13 holds **no Light instance**: the PointLight rows of section 3 describe rev 5; it was removed in rev 12
(section 13). Not changed by the patch: a soft cancel still plays out (+65 for under 1 s), and the default call
without a stage still raises its clear error "Workspace.VFXDemoStage is missing (DemoStage.build())".
A lesson from this patch is in `references/scripting-and-runtime.md` section 2.5 (weak tables and Instances).

## 3. Layer table (final build)

(Rev 5. The layers rev 6 changed or added are listed in 12.5; everything not named there is as in this table.)

R = measured tip radius (cut 1 5.62, cut 2 4.80); k = 1 / 1.25; L = REACH = 12 / 17; values "a / b" are cut 1 / cut 2.
Root frame of every template: origin at the contact, +X along the cut, +Y the plane normal, -Z outward. LE =
LightEmission, Br = Brightness. "From" names the reference effect whose texture and starting numbers a layer took;
sizes and Brightness were then set by the Brightness-against-size table (`references/particle-systems.md`).

**Cut<i>Swing** (10 / 12 particles at quality 1, 28 / 33 at quality 3; 13 beams)

| Layer | Element | Texture id | From | Key values | Role | Tier |
|---|---|---|---|---|---|---|
| CresDark | VelocityPerpendicular particle on `Pivot` | 12104767407 | CARNAGE / ICESHOT soft crescent | ink, LE 0, size 0.9 of the hero | dark partner | 1 |
| CresBody | same | 16445026823 | CARNAGE brush crescent | hot to violet to deep, LE -1, Br 5, life 0.17 / 0.2, hero radius 1.18R / 1.45R, sweep 46 / 52 degrees | hero body | 1 |
| CresThin | same | 122460061985642 | CARNAGE / MONARCH thin crescent | LE 0, Br 10, life 0.15 / 0.17, 1.12 of the hero, sweep x 1.3 | hero detail | 2 |
| CresEdge | same | 126992743918388 | LOVE-SKILL crisp crescent | white to lilac to violet, LE 1, Br 8, life 0.12 / 0.14 | hot edge | 1 |
| ArcGlow | camera-facing curved beam | 16892512753 | AQUA-AURA soft band | LE 1, Br 1.1 | glow | 1 |
| ArcStreak | same | 6091474388 | LQ-SAFE streak tile | Wrap, TextureSpeed 5, LE -0.5, Br 5 | streaks on the arc | 1 |
| ArcHot | same | 1849531275 | LQ-SAFE thin strip | LE 1, Br 7 | hot core | 1 |
| LineDark B / F | two beams, contact to -L and to +L | 16892512753 | AQUA-AURA | ink, LE 0, width 0.9k, ZOffset -0.4 | dark partner | 1 |
| LineGlow B / F | same | 16892512753 | AQUA-AURA | violet, LE 1, Br 1, width 2.6k | glow | 1 |
| LineStreak B / F | same | 6091474388 | LQ-SAFE | Wrap, length 7, speed 7, violet, LE -0.5, Br 4, width 1.5k | body | 1 |
| LineRag B / F | same | 16892471050 | GALACTIC-AURA ragged band | LE -0.5, Br 3, width 1.0k | breakup | 2 |
| LineHot B / F | same | 1849531275 | LQ-SAFE | lilac, LE 1, Br 8, width 0.3k; all bands last 0.12k to 0.17k s | white-hot core | 1 |
| StreaksF | VelocityParallel, `FwdCarrier` (0.75L to 0.15L behind the contact) | 7994629137 | LOVE-SKILL thin streak | 12 / 14, +X, speed 40 to 100 x L/12, drag 6, life 0.1 to 0.2, size 2.6k to 1.8k, Squash -0.8 to -1.5, hot to violet, LE -0.5, Br 6 | streaks along the cut | 1 |
| StreaksB | same, `BackCarrier` (mirrored) | 7994629137 | LOVE-SKILL | 5 / 6, -X, speed 35 to 85 x L/12 | same | 1 |
| Dashes | `FwdCarrier` | 93070404761491 | LOVE-SKILL 4x4 dashes | 7 / 9, speed 25 to 70 x L/12, LE 0, Br 10 | small scale | 2 |

**Cut<i>Hold** (16 / 20 at quality 1, 44 / 56 at quality 3; 10 beams)

| Layer | Element | Texture id | From | Key values | Role | Tier |
|---|---|---|---|---|---|---|
| HoldGlow | beam -L to +L | 16892512753 | AQUA-AURA | width 1.8k, LE 1, Br 1.5, delay 0.03, 0.30 / 0.34 s | glow | 1 |
| HoldCore | same | 1849531275 | LQ-SAFE | width 0.34k, violet, lilac, white, lilac, violet along the length, LE 1, Br 7 | held white-hot line | 1 |
| HoldRag | same | 16892471050 | GALACTIC-AURA | LE -0.5, Br 4, delay 0.05, 0.2k s | body in the 0.15 to 0.30 s window | 1 |
| HoldStreak | same | 6091474388 | LQ-SAFE | LE -0.5, Br 5, 0.22k s | body | 1 |
| WaveF | VelocityParallel stream, `WaveCarrier` | 7994629137 | LOVE-SKILL | rate 60 / 70 for 0.13 s from +0.07, speed 30 to 80 x L/12, LE -0.5, Br 6 | second wave of streaks | 1 |
| WaveB | `WaveBackCarrier` | 7994629137 | LOVE-SKILL | rate 35, -X | same | 2 |
| WaveLines | `WaveCarrier` | 93738574134166 | CHARA SpeedLine 4x4 | 3 / 4, LE -0.5, Br 6 | medium scale | 1 |
| HoldGlints | on the line | 17062452122 | MAINEXP Star12 | 2 / 3, twinkling size up to 0.85k, LE 1, Br 8 | sparkle | 1 |
| LineSparks | on the line | 10747986900 | MAINEXP Specs1 | 12 / 16, gravity -20, LE 0.5, Br 15 | small scale | 1 |
| LineFlecks | on the line | 82473136093916 | LOVE-SKILL flecks 4x4 | 6 / 8, size 0.65k | small scale | 2 |
| RiftDark B / F | beams across the target | 16892512753 | AQUA-AURA | ink, width 1.1 / 1.5, length 7 / 9, delay 0.12 / 0.14, 0.2 / 0.22 s | motif, dark | 1 |
| RiftLipUp, RiftLipDown | curved beams bowing to +Y and -Y | 1849531275 | LQ-SAFE | LE 1, Br 8 | motif, light | 1 |
| SnapPop | VelocityParallel | 88146287569612 | LOVE-SKILL starburst | 1, Squash -0.8, size 4 / 5.2 | motif, the snap | 1 |
| SnapSparks | at the snap | 82473136093916 | LOVE-SKILL | 8 / 10, size 0.6k | motif | 1 |

**Cut<i>Contact** (23 / 27 at quality 1, 56 / 70 at quality 3; one PointLight; lives x 0.75 on cut 1)

| Layer | Element | Texture id | From | Key values | Role | Tier |
|---|---|---|---|---|---|---|
| Glow | particle | 6673021984 | CARNAGE / JOYBOY / MONARCH soft glow | size 5k to 10k, transparency 0.65 to 1, LE 1, Br 1.5 | ground of the burst | 1 |
| Flash | particle | 107202748597502 | MAINEXP Flares8 | 1, life 0.05, size 0.55Rk to 0, lilac, LE 1, Br 12 | the one white-hot frame group | 1 |
| FlashStar | VelocityParallel | 88146287569612 | LOVE-SKILL | 1, delay 1/60, life 0.06, size 4.5k to 7k, violet, LE -0.5, Br 6, Squash -0.6 | contact shape | 1 |
| Radial | particle | 12043778355 | LOVE-SKILL radial burst | life 0.14, size 4.5k to 10k, violet, LE -0.5, Br 5 | burst | 1 |
| Jag | particle | 127136593142768 | ICESHOT jagged burst | life 0.1, size 3.5k to 7k, LE -1, Br 5 | torn edge | 1 |
| FanF | VelocityParallel, Rotation 90 | 13997926164 | CHARA-SLASH1/2 "Downward Impact" 4x4, with its LE -1.75 and Squash 0.75 to 1.68 | 10 / 12, +X, speed 40 to 80 x L/12, drag 6, spread 22, life 0.2 to 0.415 / 0.52, size 2.2k to 3.8k, hot to violet, Br 5.5 | the streak fan | 1 |
| FanB | same | 13997926164 | CHARA | 6 / 7, -X, speed 35 to 65 x L/12 | fan, back | 1 |
| FanDark | same | 13997926164 | CHARA | 2, `#1c0840`, LE 0 | dark partner | 2 |
| SpeedLines | VelocityParallel, Rotation 90 | 93738574134166 | CHARA SpeedLine 4x4, with its Squash 0.475 to 2.11 and life 0.115 to 0.2 | 3 / 4, size 6k to 9k, LE -0.5, Br 7 | long thin lines | 1 |
| SpeedLinesB | same | 93738574134166 | CHARA | 2 | same | 2 |
| SparksF, SparksB | particles | 10747986900 | MAINEXP Specs1 | 9 / 12 and 5 / 6, speed 45 to 135, drag 7, blinking size, LE 0.5, Br 20 | sparks | 1 |
| Splatter | VelocityParallel | 14379746490 | MAINEXP Flares1 4x4 | 6 / 8, speed 45 to 95 x L/12, drag 8, size 0.8k, LE 0.1, Br 10 | splatter | 1 |
| Flecks | particles | 82473136093916 | LOVE-SKILL | 6 / 8, up, gravity -30, size 0.75k, lilac to hot to violet, Br 6 | follow-through | 2 |
| Twinkles | particles | 17062452122 | MAINEXP Star12 | 2 / 3, size up to 0.7k | sparkle | 2 |
| Ring (cut 2) | VelocityPerpendicular on the cut plane | 133650067075481 | ICESHOT ring | life 0.14, size 0.3R to 0.9R, LE 1, Br 5 | finisher accent | 2 |
| Light | PointLight | | | violet, range 11k, peak 2.5 / 3.5, in 0.02, hold 0.04, out 0.22 | light on the floor and the target | 1 |

**Blade** (attached to the katana once per rig): TrailGlow (18734775448, TRAIL-5 / 6 flame trail, BladeBase to
BladeTip, 0.13 s, violet to deep, LE 1, Br 3), TrailHot (18227822694, TRAIL-2 / 9 streak, BladeMid to BladeTip,
0.09 s, lilac to violet, LE 0.7, Br 6), D1Glint (15615341722, ICESHOT lens flare, magenta, Br 10), D1GlintStar
(17062452122). **StepDust**: `A.T.toon_smoke_4x4`, `A.T.dust_specks` (own library helpers, at the feet, 2 to 10
particles): the only layers not on a catalogue texture.

Crescent orientation: a VelocityPerpendicular particle's in-plane rotation is set by the **world** (image X = world Y
x velocity), not by its attachment. Each crescent emitter carries `ArcCentre`, `ArcLead`, `ArcRate` attributes and
`aimCrescents` sets `Rotation` and `RotSpeed` from the cut's world frame at every spawn (`Demo.swing` does it).
Measured arc middle / outer radius as a share of Size at Rotation 0: 16445026823 135 degrees / 0.91; 126992743918388
165 / 0.83; 122460061985642 215 / 0.90; 12104767407 -30 / 0.96.

## 4. Timing (final build)

| Event | Authored | Observed |
|---|---|---|
| First visible, cut 1 | cue 0.383 s (pass label +0.053 with `startAt 0.33`) | nothing at +0.052, line and burst at +0.060 (`d1ul_final_close_18_slow_cue1.jpg`) |
| First visible, cut 2 | cue 1.050 s (label +0.070 with `startAt 0.98`) | nothing at +0.069, line and flash at +0.077 (`d1ul_final_close_18_slow_cue2.jpg`) |
| Flash | 0.05 s | white core in two slow cells (+0.077, +0.087); the target is visible again by cue + 0.06 s (`d1ul_board_close18_cut2_vs_CHARA2.jpg`) |
| Swing bands, crescents | 0.12 to 0.2 s | a miss is empty by cue + 0.25 s (`d1um_final_quality_1_miss_player_20_both_cuts.jpg` +0.251 / +0.284) |
| Fan | lives to 0.415 / 0.52 s | dense from cue + 0.04 to + 0.14 s, thin dashes to about + 0.2 s (`d1ul_final_player_20_cut1.jpg`) |
| Held line | 0.30 / 0.34 s | to about cue + 0.31 s on cut 1 |
| Snap of the rend | delay 0.12 / 0.14 + 0.2 / 0.22 s | a white pop at the target at about cue + 0.36 s (cut 1) and + 0.44 s (cut 2), hit-stop included |
| Cut 1 cleared | | a few flecks at cue + 0.37 s, empty at + 0.44 s; cue 2 follows 0.667 s after cue 1 |
| Cast cleared | 2.45 s clip | empty at 1.92 s (the cell before, 1.15 s, is the finisher) |
| Hard cancel 0.12 s after the pass start | | nothing one cell later, hit and miss (`d1um_final_hard_cancel_*`) |

## 5. Capture setup

Client helper, sent again after every Play start (it defines `_G.d1uFilm(passes)`, `_G.d1uMarkers(on)`,
`_G.d1uCrowd(n)`): the spec is `{ key = "DEMO-SLASH", frame = start mark, centre = frame * (0, 0.6, -6), radius = 7,
duration = 2.45 }` and its `play` passes these pass fields through to `D.play`: `startAt`, `quality`, `only`,
`primaryOnly`, `hits`, `feel`, `contacts`, plus `cancelAt`, `softCancelAt`, `crowd`, `before`, `after`. Two views are
added: `study` = (0.35, 0.2, 0.9) and `enemy` = (0.10, 0.03, 1). The markers are neon posts at
`D.cutFrame(i, hrpCF) * CFrame.new(+-D.REACH[i], 0, 0)`; the crowd is clones of the stage caster 11 studs to the
sides, cast with `D.play({ caster = x.rig, at = x.at, target = false, feel = false })`.

Pass shapes: cut 1 = `startAt 0.30` (1x, span 0.8) or `0.33` (0.25x, span 0.3); cut 2 = `startAt 0.98` (1x span 1.1,
0.25x span 0.3). A full-length 1x sheet has cells 0.1 s apart and misses both cuts; do not use it to judge them.

Boards: `python skill\testing\phase_board.py`. Against CHARA-SLASH2 `b1_close_slow.jpg` (grid 4x6) cells 5, 9, 14, 24
with our phases 0.097, 0.13, 0.17, 0.25 of the cue-2 slow pass; against CHARA-SLASH1 `b1_close_slow.jpg` cells 5, 9,
13, 14 with 0.08, 0.113, 0.146, 0.238 of the cue-1 slow pass; against CHARA-COMBO `s05_L5_all_layers_1x.jpg` (4x4)
cells 3, 4, 5, 7 with 0.10, 0.185, 0.285, 0.485 of the study-11 cut-1 pass.

| Batch | Build | Passes |
|---|---|---|
| d1ua, d1ub | round 4 (before) | isolation of the five sideways strip layers; player 20 / 30, enemy 40, side 40, study 11, wide 60 (the cut-1 passes of d1ub are faulty, section 0.3) |
| d1uc | v1 | first complete rebuild: close 18 slow, player 20, study 11, top (crescents 90 degrees off) |
| d1ud | v2 | crescents aimed per spawn (`d1ud_v2_top_primary_slow_cue1.jpg`) |
| d1ue | v3 | board `d1ue_board_close18_cut2_vs_CHARA2.jpg` (white mass at the hit) |
| d1uf | v4 | bodies to negative LE; board `d1uf_board_close18_cut2_vs_CHARA2.jpg`; first miss pass |
| d1ug | v4 | isolation "after" of the strip layers (unchanged since) |
| d1uh, d1ui, d1uj | v5 | boards vs CHARA-SLASH2 and CHARA-COMBO, reaction boards, enemy, side, backdrops, markers, three casters |
| d1uk | revision 3, first pass | streak flight shortened, smaller flash |
| d1ul | **final** | close 18 slow cue 1 / 2, study 11, player 20 cut 1 / 2, markers player 30 and side 40; boards `d1ul_board_*` |
| d1um | **final** | quality 1 hit and miss, hard / soft cancel (hit), hard cancel (miss), recast x4, two targets, three casters, cadence |
| d1un | **final** | player 30 hit / miss for both cuts (reaction boards), enemy 40, side 40, dark and light backdrop |

## 6. Revision log (round 5)

(Phase A, revisions 1 to 5 below. Phase B: revision 6, section 12.5, with its before and after pair tables.)

| Step | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|
| round 4 to v1 (d1uc) | Whole VFX part rewritten on catalogue textures; three templates per cut; crescents as flat particles instead of a mesh; contact from CHARA's fan and speed-line layers. | Reference-language rule; `d1ta_board_close18_cut2.jpg` | Reads as light (lead's note on `d1uc_v1_study_11_slow_cue1.jpg`); crescents lay 90 degrees off the blade arc (`d1uc_v1_top_primary_slow_cue1.jpg`); the hit is a white-out. |
| v1 to v2 (d1ud) | `aimCrescents`: Rotation and RotSpeed set per spawn from the world frame. | Experiment with seven tilted attachments: orientation comes from the world, not the attachment. | Crescent centred on the contact, sweeping with the blade (`d1ud_v2_top_primary_slow_cue1.jpg`). |
| v2 to v3 (d1ue) | Flash and bursts smaller and shorter; hold group given a body (HoldRag, HoldStreak, WaveF / B, WaveLines, sparks, flecks). | Lead's note 1: white-out from +0.06 to +0.12 s; the cut one thin line in the 0.15 to 0.30 s window. | Still a flat white middle for about 0.1 s (`d1ue_board_close18_cut2_vs_CHARA2.jpg`; white-hot share 7.5 / 9.4 / 4.8 / 3.7 % of the cell). |
| v3 to v4 (d1uf) **revision 1** | Every body layer to negative LightEmission (-0.5 to -1.75) with a saturated tint and Br 4 to 7; only thin cores stay additive; fan denser and smaller, violet to its end. | Lead's note 2 (value); the references' own layers are built this way. | White-hot 1.9 / 0.6 / 2.1 / 2.3 %; the target shows through by +0.06 s (`d1uf_board_close18_cut2_vs_CHARA2.jpg`). |
| v4 to v5 (d1uh) **revision 2** | Ring 2R to 0.9R and 0.14 s; flecks and twinkles smaller, fewer, violet sooner; glints fewer. | A 19-stud hoop round the caster for 0.18 s (`d1uf_v4_player_20_cut2.jpg` +0.156 to +0.258); white pieces round the target read as stickers (`d1uf_board_close18_cut2_vs_CHARA2.jpg` +0.18). | `d1uh_board_close18_cut2_vs_CHARA2.jpg`: 1.6 / 0.3 / 1.4 / 0.8 %. |
| v5 to final (d1uk, d1ul) **revision 3** | Streak carriers moved behind the contact and speeds scaled by L/12 so flights end at REACH; fan drag 4 to 6; Flash 0.07 to 0.05 s and 0.7R to 0.55R; FlashStar Br 9 to 6. | Marker pass `d1uj_v5_markers_player_30_both_cuts.jpg`: streaks 5 to 8 studs past the posts; study board `d1uh_board_study11_cut1_vs_COMBO.jpg`: first hit frame covered the target. | `d1ul_final_markers_player_30_both_cuts.jpg`; `d1ul_board_study11_cut1_vs_COMBO.jpg` (target visible in the contact cell); `d1ul_board_close18_cut2_vs_CHARA2.jpg`: 1.6 / 0.4 / 1.5 / 0.4 %. |

White-hot share = share of the board cell with every channel above 0.90, measured on the still boards with a
scratch script (a stand-in: `pair_metrics.py` needs both effects in one recording). CHARA-SLASH2's and
CHARA-SLASH1's cells measure 0.00 % in all four phases. The contact cell varies with the frame caught (0.8 % in
`d1uk`, 1.6 % in `d1ul`, same flash). Cut 1 against CHARA-SLASH1 (`d1ul_board_close18_cut1_vs_CHARA1.jpg`): 0.4 /
0.1 / 0.4 / 0.1 %.

## 7. Robustness and performance (final build, Play, client, same session)

`Kit.estimate` per template, particles at quality 1 / 2 / 3:

| Template | Particles | Emitters | Beams | Lights | Textures | Longest life |
|---|---|---|---|---|---|---|
| Cut1Swing | 10 / 21 / 28 | 7 | 13 | 0 | 10 | 0.25 s |
| Cut1Hold | 16 / 31 / 44 | 8 | 10 | 0 | 10 | 0.44 s |
| Cut1Contact | 23 / 39 / 56 | 15 | 0 | 1 | 11 | 0.60 s |
| Cut2Swing | 12 / 24 / 33 | 7 | 13 | 0 | 10 | 0.25 s |
| Cut2Hold | 20 / 40 / 56 | 8 | 10 | 0 | 10 | 0.55 s |
| Cut2Contact | 27 / 50 / 70 | 16 | 0 | 1 | 12 | 0.80 s |
| StepDust, Blade | 2 / 8 / 10, 2 | 2, 2 (+2 trails) | 0 | 0 | 2, 4 | 0.60, 0.26 s |

A finisher that hits one target is 59 / 114 / 159 particles (swing + hold + contact); a miss is 12 / 24 / 33. That
is about twice CHARA's 77 per hit at quality 3; quality 2 is the level to compare.

| Run (`VFXCapture.stress` / `.baseline`) | Avg ms | p50 | p95 | Max | Instances before / peak / after | Leaked | Left enabled |
|---|---|---|---|---|---|---|---|
| Baseline, nothing playing, 3 s (180 frames) | 16.67 | | 17.88 | 18.56 | | | |
| Hit path: `D.play({ startAt = 0.30 })` 20 times every 0.25 s | 16.77 | 16.67 | 18.21 | 25.44 | 803 / 990 / 803 | 0 | 0 |
| Miss path: same with `hits = { false, false }` | 16.66 | 16.65 | 17.90 | 19.19 | 803 / 860 / 803 | 0 | 0 |
| Five casters at once, full cast, 4 rounds 1.3 s apart, quality 3 | 16.72 | 16.68 | 18.09 | 33.95 | 1727 / 2334 / 1739 | see note | 0 |

- The session was capped at 60 fps, so these runs show dropped frames, not headroom: the hit path had one 25 ms
  frame and the five-caster run one 34 ms frame in about 500; p95 stayed within 0.4 ms of the baseline.
- The 12 instances "leaked" in the five-caster run are the blade layers attached to the four new rigs on their first
  cast (3 per rig). Checked separately: 1265 before, 1271 after round 1 with two new rigs, 1271 after rounds 2 and 3.
- After every run: `VFXKit_Live` empty, `Kit.activeMeshes() == 0`, no trail enabled. Memory 2149 MB before and after.
- Cancel, measured 0.14 s after a `startAt 0.98` cast (live templates at cancel / +0.05 s / +1.45 s): hit hard 4 / 0
  / 0; hit soft 4 / 4 / 0; miss hard 2 / 0 / 0; miss soft 2 / 2 / 0. Sheets: `d1um_final_*cancel*`.
- Recast by the same caster four times, 0.3 s apart: each cast replaces the one before, clean at the end
  (`d1um_final_recast_x4_every_0_3.jpg`).

## 8. Dependencies

`VFXKit`, `VFXAnim`, `VFXAssets` (only `toon_smoke_4x4` and `dust_specks`, for the step dust), `DemoStage` (rigs and
katana). No kit meshes, no own textures. All texture ids are catalogue ids of the reference place
(`references/reference-textures.md`); none of them was tested as a SurfaceAppearance map and none is used as one.
No asset was created in round 5.

## 9. Where the references are still better

1. **No white area at all.** CHARA's cells measure 0.00 % white-hot in every phase; ours 0.4 to 1.6 % on cut 2. Its
   white is only a hairline inside each streak; ours still has a small solid white core at the contact for two
   slow cells and a white crescent edge (`d1ul_board_close18_cut2_vs_CHARA2.jpg`).
2. **Streak quality.** CHARA's fan is thinner, more jagged and crisper, with black-red dashes between the streaks;
   ours is softer and broader, more a magenta mass than separate needles at +0.06 s.
3. **Compact and level.** CHARA's burst sits at the target's chest and the figure stays fully readable through it;
   our cleave is much larger by design and the caster's swing line crosses the target.
4. **Residue.** CHARA-COMBO still has pixel smoke, glowing chips and red pieces across the frame at +0.4 s and
   +0.6 s (`d1ul_board_study11_cut1_vs_COMBO.jpg`); our cut 1 is nearly empty by then, by choice (clear before cut
   2), so the pair board looks poorer there.
5. **Floor.** Our PointLight tints a wide patch of floor violet; CHARA leaves the floor alone, which keeps its
   effect looking like thin light in the air.

## 10. Known gaps

- **Two targets close together:** two contact groups 7 studs apart add up to a large white-pink patch for about
  0.1 s (`d1um_final_two_targets_hit_cut2.jpg` +0.079 to +0.148). For more than one target the second and later
  contacts should be lighter (quality 1, or a contact variant without Flash, Glow and Light). Not built.
- **Side view:** with the camera near the cut plane the cut is a narrow upright spray
  (`d1un_final_side_40_cut2.jpg`). The kit's new `crescent_shell` mesh is meant for this; not tried.
- **Honest extent, lower half:** half of each cleave line is under the floor on a flat stage, so only the upward
  end was checked against a marker. Whether gameplay means the line or its projection on the ground is a question
  for the game.
- **The rend motif** is small: a dark slit and a white pop at the target; from 30 studs it reads as a second
  small flash, not as a tear (`d1un_reaction_board_cut2_player30.jpg`, +0.4 s cell).
- **Phase B checks not done:** pair shot in one recording, `pair_metrics.py`, the line-up.
- **Cadence recording** stopped at 22 s (the recorder's limit in that take), after the second cast's cuts; its
  clear-out is taken from the live count, not from the sheet.
- Not verified: a rig other than the stage caster and its clones; a clean-place install; the round-4 cut 1 from the
  real camera (section 0.3).

## 11. What Phase B needs

1. In the reference place: the current runtime (`VFXInstall` update), the katana on the caster there (asset
   77212291340067, brief), `D.build(true)` (works in a running game).
2. One call per take: `D.play({ caster = rig, at = cf, target = dummyOrFalse, hits = ..., feel = false })`; or
   `D.swing / D.hold / D.contact` at a CFrame if only the effect is wanted without the body (pass
   `D.cutFrame(i, rootCF, rig)` or any CFrame whose +X is the cut direction and +Y the plane normal).
3. Pair framing: CHARA's burst is about 10 studs wide, our finisher 34. Frame both at the same distance, with our
   contact at the same height as CHARA's, and say which is larger by design before reading SMALL / SHORT flags.
4. Expect `pair_metrics.py` to flag white-hot on our contact frames (section 6 numbers) and the floor tint.

## 12. Phase B (reference place, batches d1v*, 2026-12-05): rev 6, one revision round, not finished

Sections 0 to 11 describe the Phase A build (rev 5). This section is what Phase B measured and changed. The round
stopped after one revision round because the PC ran out of memory (12.6); what is not verified is listed in 12.7.

### 12.1 Setup the reference place needed

- Runtime update, compile sweep (17 modules, 0 failed), `D.build(true)`: as section 11. `D.analyze()` gives the same
  numbers as in the demo place (cues 0.383 / 1.050 s, radius 5.62 / 4.80, tilt 32 / 40 degrees).
- The stage there (`Workspace.VFXDemoStage`) had no katana on the caster: `DemoStage.build` attaches one only when
  it builds the stage. The katana (asset 77212291340067) was attached with the same steps by hand, in Edit mode.
- The CHARA originals stand about 1,400 studs from the stage and do not stream to the client there. Anchored copies
  live in `ReplicatedStorage.D1vRefs` (`Chara` = rig without AnimSaves + SlashOne + SlashTwo; `Trail5` = the Trail
  Pack part without its Script; `Helper` = the capture helper). The client clones them with `VFXPreviewKeep`. No
  original was moved or edited.
- In Edit mode a clone of the module must be parented under `VFXSkill.Demos` before `require` (an unparented clone
  has no `script.Parent`).

### 12.2 Capture method (pair shots and line-up)

- **Pair shot:** the camera sees our contact point from a view direction at distance D. The CHARA clone is placed at
  our contact point turned about the vertical axis through the camera (56 degrees at 18 studs, 52 at 30), so it is
  seen from the same relative direction at the same distance; the camera aims half way, FOV 80. CHARA is fired on
  the frame our `Cut<i>Swing` appears in `VFXKit_Live`. Views: close 18 from (-0.55, 0.22, -0.80) (the Phase A
  close direction looks straight along the finisher's line and cannot hold it), player 30 from (0.25, 0.35, 1).
  Six passes per recording: 1x, 0.25x and a body-only pass (`only = { "none" }`) per view. The body-only pass gives
  the bare frame: after `D.reset()` the caster stands 7.5 studs behind its start mark, so the pass lead is not one.
- **Boxes** (fractions of the frame): at 30 studs ours `0.5,0.05,1.0,0.80`, CHARA `0.0,0.05,0.5,0.80`; at 18 studs
  the sides are swapped. At 18 studs neither subject fits whole (12.4).
- **Line-up:** one pass per subject with the same camera relative to its own contact point (FOV 70, 0.25x; the
  trail at 1x on its own mover, radius 15 at 3 rad/s, the ring tilted 35 degrees to the camera), light and dark
  backdrop, 18 and 30 studs. Cells: 0.025 effect-seconds after the logged spawn frame, and 0.1 s later.
- Tools, raw logs and the helper source: `captures/demos/DEMO-SLASH/_tools_d1v/`.

### 12.3 What the "before" shots showed (rev 5; `d1vc` cut 2, `d1vd` cut 1, `d1vl_lineup_v1_before.jpg`)

| 30 studs | Ours cut 2 | CHARA-SLASH2 | Ours cut 1 | CHARA-SLASH1 |
|---|---:|---:|---:|---:|
| cover | 12 % | 3 % | 6 % | 3 % |
| lighter / darker | 47 / 15 % | 23 / 52 % | 37 / 16 % | 23 / 52 % |
| gain | +5.3 | -4.9 | +4.0 | -5.6 |
| white_hot | 0.2 % | 0.0 % | 0.0 % | 0.0 % |
| motion / flicker | 2.94 / 58 % | 5.46 / 97 % | 3.21 / 68 % | 6.53 / 99 % |
| contrast | 1.99 | 3.33 | 2.47 | 3.66 |
| Flag | STILL | | STILL | |

At 18 studs: white_hot 1.1 % (cut 2) and 0.5 % (cut 1) against 0.0 %; cut 1 STILL (4.43 against 7.40). In words:
ours brightened the scene and CHARA darkens it; ours was a soft magenta mass round a white disc on a floor tinted
violet, the hold a thick white-violet beam that stood still; CHARA is thin needles with dark copies that change
almost completely from frame to frame. On the light backdrop of the line-up ours bleached a patch of floor white.
The marker pass (`d1vm_before_markers_reach_player30.jpg`) showed the bright line ending on the reach marker on
both cuts (an earlier estimate of "15 studs past" from an unmarked frame was wrong and is withdrawn).

### 12.4 Framing limits found

- Our finisher is 34 studs long by design, CHARA's burst about 10 wide with thrusts of 25 and more. At 18 studs no
  camera holds both whole: the close boxes hold the contact region, `pair_metrics.py` reports CHECK THE BOX on the
  reference there, and height, width, cover, SMALL and SHORT are read from the 30-stud shot only.
- `pair_metrics.py` takes one bare frame; with a moving body the body-only pass at 0.25 s after the cue is the
  nearest thing, and the caster's own motion still adds a little to cover and darker on our side.

### 12.5 Revision round 1 = rev 6 (what changed, and the evidence for each)

| Layer | Rev 5 | Rev 6 | Evidence that asked for it |
|---|---|---|---|
| Contact `Glow` | size 5 to 10 k, Brightness 1.5 | 3 to 6 k, Brightness 1, fainter | gain +5.3 against -4.9; floor wash on the light line-up |
| Contact `Flash` | round flare, 0.55 R k, Brightness 12, 0.05 s | thin needle along the cut (`streakThin`, Squash -1 to -1.8), lilac, Brightness 6, 0.07 s | white_hot 1.1 % against 0.0 % at 18 studs; "solid white disc" in `d1vc` |
| `FlashStar`, `Radial` | Brightness 6, 5 | 4.5, 4 | same |
| Fan `FanF` / `FanB` | 12 / 7 (10 / 6), size 2.2 to 3.8 k, Squash 0.75 to 1.68 | 18 / 10 (15 / 8), size 1.5 to 2.6 k, Squash 1.3 to 2.4 | "magenta mass" against needles you can count; contrast 1.99 against 3.33 |
| `FanDark` (+ new `FanDarkB`) | 2, dark violet, behind, Tier 2 | 6 + 3 (5 + 3), ink, in front, Tier 1 | darker 15 % against 52 % |
| new `SpeedLinesDark` | none | 2 (1) ink copies of the speed lines | CHARA's black SpeedLine copies |
| Sparks | Brightness 20 | 14 | white points |
| `Ring` (finisher) | lilac, LE 1, Brightness 5 | hot violet, LE 0.5, Brightness 3 | large white ring at 18 studs |
| `Light` | Range 11 k, Peak 3.5 / 2.5, out 0.22 s | Range 7 k, Peak 1.4 / 1.0, out 0.14 s | violet floor patch against the bare pass; CHARA has no light |
| new `Cut<i>ContactLite` | none | the burst for the second and later target of a cut: half the pieces, no glow, radial, jag, ring, dark speed lines or light | Phase A: two contacts 7 studs apart add up to a white-pink patch. **Built, not filmed.** |
| Swing `CresEdge` | white, LE 1, Brightness 8 | lilac to violet, LE 0.6, Brightness 3.5 | white sickle on the light line-up and on a miss |
| Swing `CresDark` | 0.9 of the body, alpha 0.45 | 0.98 of the body, alpha 0.15, lives 0.03 s longer | darker share |
| Swing `CresThin`, `ArcHot`, `ArcGlow` | Brightness 10; white tip 0.13 R; 0.8 R wide | 6; lilac tip 0.08 R; 0.5 R wide, fainter | white area, soft mass |
| Line `LineDark`, `LineGlow`, `LineHot` | 0.9 k / 2.6 k / 0.3 k wide | 1.3 k and denser / 1.6 k and fainter / 0.22 k, Brightness 6 | soft mass; the line needs a dark edge on a bright sky |
| Hold `HoldGlow`, `HoldCore` | 1.8 k; 0.34 k, white centre, Brightness 7 | 1.1 k; 0.2 k, lilac centre, Brightness 6 | "thick white-violet beam" against CHARA's thin line |
| Hold `HoldRag`, `HoldStreak` | scroll 3 / 5 | scroll 6 / 9 | STILL |
| Hold `WaveF` / `WaveB` | rate 70 (60) / 35 for 0.13 s, size 2.6 k | rate 120 (100) / 60 for 0.15 s, size 1.9 k, thinner | STILL; countable streaks |
| new `HoldDashF` / `HoldDashB` | none | ink dashes along the line (rate 55 (45) / 25 for 0.17 s) | darker share; STILL |
| Rend | 9 (7) by 1.5 (1.1) studs, white lips, round starburst pop | 13 (10) by 2.4 (1.8), fully dark inside, lilac lips, a thin needle as the snap | "second small pop at 30 studs". **Not verified that it reads.** |

API: `Demo.contact(i, cutCF, where, o, nth)`: `nth` > 1 spawns the lite burst. `Demo.play` uses it for every
entry of `opts.contacts` after the first.

Kept from Phase A: the use card, three templates per cut (now four with the lite contact), hit and miss told apart,
first visible on the cue (`d1vn_r1_pair_player30_cut2_slow.jpg`: both first visible in the +0.074 cell), the
cleave along the blade's own line, the held line, the reactions.

**After rev 6, player camera at 30 studs (valid takes `d1vn`, `d1vo`):**

| | Ours cut 2 | CHARA-SLASH2 | Ours cut 1 | CHARA-SLASH1 |
|---|---:|---:|---:|---:|
| cover | 9 % | 3 % | 4 % | 3 % |
| lighter / darker | 37 / 43 % | 23 / 52 % | 46 / 33 % | 19 / 57 % |
| gain | -0.1 | -4.7 | +3.3 | -6.8 |
| white_hot | 0.1 % | 0.0 % | 0.0 % | 0.0 % |
| motion / flicker | 3.75 / 81 % | 5.19 / 98 % | 4.50 / 96 % | 5.66 / 98 % |
| contrast | 3.06 | 3.55 | 3.63 | 3.53 |
| Flag | none | | none | |

Sheets: `d1vn_r1_pair_player30_cut2.jpg`, `_slow.jpg`, `d1vn_r1_frames_player30_cut2_slow.jpg` (two full
frames), `d1vo_r1_pair_player30_cut1.jpg`; boards `d1vn_pairmetrics_player30_cut2_r1.jpg`,
`d1vo_pairmetrics_player30_cut1_r1.jpg`.

### 12.6 Why the round stopped

From about 04:15 the PC was out of memory: committed 95.2 of 100.0 GB, 0.4 to 0.8 GB available, 2,000 to 22,000
pages per second (five Studio windows; the one holding another game alone 41 GB and growing). Measured on the client:
a covered Studio window renders about 1 frame in 3 s (three maximised windows lie on top of each other and the last
one to start Play is in front); in front, 260 to 530 frames in 5 to 8 s with single frames of 1.3 to 2.0 s. Every
pass recorded after that has a stall of 130 to 2,000 ms inside its measured window (logged per pass). Long
`execute_luau` calls to the client also fail with "Target is not reachable" in that state although the code runs:
start the film in a background task and poll with short calls (`H.bg`, `H.report` in the helper).

Takes not to be used as evidence: `d1va`, `d1vb` (first cameras, cut the subjects), `d1ve` to `d1vj` (line-up
trials: a stray trail segment, then the miss path filmed by mistake with `hits = true` instead of a table), the
close-18 passes of `d1vn` and `d1vo` (stalls), and every recording after `d1vo`.

### 12.7 Not verified (plainly)

- Close 18 after rev 6, both cuts (the stills of the stalled take still show a pink-white core and a thick
  lilac-white arc on cut 2).
- A second revision round; the final line-up; light and dark backdrop after rev 6.
- The miss path, two targets with the lite contact, the side view, the rend at 30 studs, quality 1 and 2.
- Robustness and cost of rev 6 (stress, cancel, recast, `Kit.estimate`, baseline with `frameMsP50`). The finisher's
  contact has about 20 more particles than rev 5.
- A rig other than the stage caster. The lower end of the cleave line: the -REACH end of both cuts lies under the
  floor (the marker posts there are not visible in `d1vm`), so on the low side the reach in practice ends where the
  line meets the floor; that point was not marked.
- After rev 6 the long speed lines (light and ink) run several studs past the reach marker position
  (`d1vn_r1_frames_player30_cut2_slow.jpg`, second frame, against `d1vm`): to be shortened in round 2.

## 13. Phase B, part 2 (reference place, batches d1w*, 2026-12-05 05:47): final build rev 12

**The frame for this part.** The client played rev 6 in Studio and approved it ("whats wrong with the slash? i think
it looks great"). So rev 6 is the baseline and its character stays: violet fan, crescent with a bright rim, held
line, reactions. Rev 12 is rev 6 plus fixes of three visible faults, nothing else. For each fix there is a matched
board, rev 6 against rev 12, so the client can pick; if the client picks rev 6, the lead restores it from the runtime
asset's history (versions 142 to 144) and sections 13.2 to 13.4 describe a build that is not shipped.

Scorecard: `evaluation/scorecards/DEMO-SLASH.md`, top section (74 / 100, not a pass; rev 6 on the same evidence
70). Line-up v2: `captures/demos/DEMO-SLASH/d1wv_lineup_v2_final.jpg`.

### 13.1 What rev 6 measured once the PC had memory again (before any change)

Recordings d1wa (place, cut 2), d1wb (place, cut 1), d1wc and d1wd (light), d1we (dark, close 18 only): no STILL
flag at either distance, one DIM flag (place floor, close 18, cut 2), white-hot 0.1 to 0.2 % on the place floor
and 1.1 to 2.8 % on the light one. The full table is in the scorecard. Two faults were visible on the sheets and
one in the place:
- the speed lines, fan needles, wave lines and hold dashes ran two to three reaches past the hit area;
- from 0.3 s after the hit there was nothing on screen but a few sparks;
- the contact still carried a PointLight (round pale patch on a light floor; the team's rule is no PointLight).

Checked and found fine, so not changed: the held line does not hide the target, the miss reads on the light floor
and against the lower sky, two targets on a light floor give no white patch.

### 13.2 What changed from rev 6 to rev 12 (layer table of the changes only)

`L` = reach of the cut (`D.REACH` = 12 and 17), `k` = 1 or 1.25, `resLife` = 1 on cut 2 and 0.72 on cut 1.

| Template | Layer | Rev 6 | Rev 12 | Fault |
|---|---|---|---|---|
| Swing | StreaksF, StreaksB (thin streaks) | size 100 %, fixed speed | size 85 %, speed from `vReach(1.12 L, …)` | reach |
| Hold | WaveF, WaveB, HoldDashF, HoldDashB | fixed speeds | speeds from `vReach(1.02 L, …)`, sizes as before | reach |
| Hold | WaveLines | thrown along the line | born at the contact (`LinesMid`), Speed 2 to 8, Spread 9, 6 / 5 lines, Size 0.42 L to 0.34 L, Squash 0.475 to 1.0 | reach |
| Hold | LineSparks, LineFlecks | on the line carrier | on `ResidueCarrier` (1.1 L wide), otherwise as before | reach |
| Hold | **Scar** (new band) | none | smoke-wisp tile 6045867277 scrolling on the line, ink, alpha 0.3, from 0.16 s for 0.45 s x resLife | empty aftermath |
| Hold | **ScarLit** (new band) | none | the same tile, violet, LightEmission -0.5, Brightness 5, from 0.16 s for 0.5 s x resLife | empty aftermath |
| Hold | **Curls** (new) | none | flipbook 9732664178 (4x4), 100 / 80 per s for 0.18 s from 0.12 s, life 0.4 to 0.7 s x resLife, rising, hot to violet, LightEmission 0 | empty aftermath |
| Hold | **Shards**, **ShardsDark** (new) | none | flipbook 16010698693 (4x4), 12 / 9 light and 4 / 3 ink (tier 2), falling, spinning | empty aftermath |
| Hold | **Embers** (new) | none | spec texture, 12 / 9, life 0.5 to 0.9 s x resLife, rising, blinking | empty aftermath |
| Contact | FanF, FanB, FanDark, FanDarkB | fixed speeds | speeds from `vReach(room, 0.6 L, 6, life)`; room = 0.95 L (0.55 L on the lite contact); colours, counts and brightness as before | reach |
| Contact | SpeedLines, SpeedLinesB, SpeedLinesDark | long, thrown outward | standing at the contact: Speed 2 to 8, Spread 11, Size 0.48 L to 0.38 L, Squash 0.475 to 1.0, 7 / 5 + 3 + 3 / 2 lines | reach |
| Contact | Sparks, Splatter | fixed speeds | speeds from `vReach(room, …)` | reach |
| Contact | **ScarCurls**, **Wisps** (new) | none | flipbooks 9732664178 and 89816655384560 (4x4), 7 / 5 curls and 4 wisps (tier 2), hot to violet, LightEmission 0 | empty aftermath |
| Contact | PointLight | Range 7 k, peak 1.4 | removed | bleached floor patch; team rule |

Unchanged from rev 6: Blade, StepDust, the crescents and arc beams of the swing, the cut line (LineGlow, LineHot),
the held line (HoldGlow, HoldCore), the rift lips, SnapPop, SnapSparks, and at the contact Glow, Flash, FlashStar,
Radial, Jag, Flecks, Twinkles, Ring. The miss path is the same picture in both builds.

New catalogue textures in `Demo.TEX`: `scarSmoke` 6045867277 (LQ-SAFE), `curl` 9732664178 and `wisp`
89816655384560 (LOVE-SKILL / VOIDSTORM), `shard` 16010698693 (LQ-RAINBFLAME). All from the reference catalogue,
none made or uploaded. The new layers come from three references other than CHARA, so CHARA's share of the layers
went down; the count per reference (section 0.5) was not redone.

### 13.3 The reach budget (the rule behind fault 1)

A streak's far tip ends at: birth offset + travel + half its length.
- Half-length of a `VelocityParallel` sprite along its velocity = `Size x (1 + |Squash|)`. Measured in d1wg: a
  positive `Squash` s scales the image's length by (1 + s) and its width by 1 / (1 + s); `Size` is the half-width.
- Travel with Drag d over lifetime t at speed v = `v / (d ln 2) x (1 - 2^(-d t))`.
- `vReach(room, half, drag, life)` in the module returns the speed that puts the farthest tip `room` studs from
  the emitter. Every speed in the table above comes from it, so a change of size, squash, drag or lifetime keeps
  the tips at the reach.

Proof: `ba_final_markers_cut1.jpg`, `ba_final_markers_cut2.jpg` (yellow post = reach of cut 1, teal = cut 2). In
rev 6 the lines run well past the teal post and out of the frame; in rev 12 the tips end at the posts in the
close and the player view. Only the far posts are in frame (the near end of the line lies under the floor).

The price: rev 6's sheaf of long speed lines at +0.06 to +0.14 s was the overshoot itself. With honest lengths
rev 12 has visibly less mass in those frames. Rev 11 (more lines, spread 11 degrees) and rev 12 (lines kept thick:
Squash ends at 1.0 with a larger Size) won part of it back.

### 13.4 Revision log, part 2

| Rev | What | Evidence | Kept? |
|---|---|---|---|
| 6 | Baseline, measured in full (13.1) | d1wa to d1we | approved by the client |
| 7 | Redesign toward "no white": ink-outlined crescent, dark core, negative LightEmission on the fan | d1wh: lighter 16 % against 54 %, darker 74 %; OBJECT, NOT LIGHT, DIM, NO SPARKLE at 18 studs | withdrawn |
| 8 | Rev 7 with brighter cores | d1wi: DIM, NO SPARKLE; changed the approved character | withdrawn (`lab:captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev8.luau`) |
| 9 | Rev 6 again + reach budget + no PointLight + follow-through | d1wj, d1wk (`d1wk_r9_markers_board.jpg`); white-hot 0.6 % at 18 studs | superseded |
| 10 | Embers and shards add no white (hot tint, Brightness 3, LightEmission 0 to 0.3) | white-hot 0.3 % | superseded |
| 11 | More speed lines, wider spread (the reach fix had collapsed the sheaf to one line) | d1wl, `d1wl_ba_place_cut2.jpg` | superseded |
| 12 | Speed lines kept thick at honest length (Squash ends 1.0, larger Size) | d1wm to d1wv; boards `ba_final_*.jpg` | **final build** |

### 13.5 Boards for the pick, rev 6 against rev 12 (all in `captures/demos/DEMO-SLASH/`)

- Hit, 0.25x, close 18 and player 30: `ba_final_hit_place_cut1.jpg`, `ba_final_hit_place_cut2.jpg`,
  `ba_final_hit_light_cut1.jpg`, `ba_final_hit_light_cut2.jpg`, `ba_final_hit_dark_cut1.jpg`,
  `ba_final_hit_dark_cut2.jpg`.
- After the hit at 1x: `ba_final_after_place_cut1.jpg` (0.28 to 0.52 s; the combo's second cut starts after
  that), `ba_final_after_place_cut2.jpg`, `ba_final_after_light_cut2.jpg`, `ba_final_after_dark_cut2.jpg`
  (0.3 to 0.7 s).
- Miss: `ba_final_miss_cut1.jpg`, `ba_final_miss_cut2.jpg` (place, light and dark close; place player).
- Reach posts: `ba_final_markers_cut1.jpg`, `ba_final_markers_cut2.jpg`.
- Two targets: `ba_final_two_targets_cut1.jpg`, `ba_final_two_targets_cut2.jpg` (light floor and dark).

Honest reading of the boards: in the first 0.15 s of a hit rev 6 is the bigger, more dramatic picture; rev 12
stays inside the area it can hit and has something to look at for half a second after the hit. Crescent, core,
held line and colours are the same in both. The light removal is hard to see on the boards and shows mainly in
the white-hot number on the light backdrop (2.8 to 1.8 %, 1.7 to 1.0 %, 1.5 to 1.2 %, 1.1 to 0.7 %).

Sources: rev 12 = `examples/DemoSlash.luau` (copy in `lab:captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev12.luau`); rev 6 as used for the
"before" shots d1ww to d1wz = `lab:captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev6.luau`, **reconstructed** from the session transcript by
undoing the edits (`rebuild_rev6.py`), not taken from the asset history. The rev 6 shots d1wa to d1we are of the
real rev 6.

### 13.6 Robustness and cost (rev 12, with rev 6 beside it)

Full table in the scorecard. In short: 20 overlapping hits, misses, quality 1 and two targets all return to the
starting instance count (8520), leak 0, nothing left enabled; frame times level with the same-session baseline
(p50 16.7 ms, p95 17.8 to 18.7 ms; one hit run 20.6 ms with one frame of 29.9 ms); cancel hard clears at once,
cancel soft lets the live layers end; four recasts leave nothing behind. Particles of a finisher hit at quality
1 / 2 / 3: 99 / 190 / 268 (rev 6: 76 / 145 / 204). Lights: 0 (rev 6: 2).

### 13.7 Capture method and tools of this part (`captures/demos/DEMO-SLASH/_tools_d1w/`)

- In the place (removed at the end, never saved): `ReplicatedStorage.D1vRefs` with `HelperW`, `Inst` (waits for
  the patched asset, installs until the `Demo.REV` marker matches, compile sweep, forced build) and `Go`
  (`setup`, then `go("pair" | "miss" | "misc" | "lineup", tag, …)`; output cut down to the film log, the cues and
  one line of frame times).
- `run_pair.ps1` (process + pair metrics, keeps `<batch>_pm_cut<i>.txt`), `mdtable.py` (the scorecard's pair
  table from those logs), `ba_board.py` and `boards_ba.ps1` (the matched rev 6 against final boards), `wh.py`
  (white-hot share in a box), `proc_w.ps1`, `proc_fin1.ps1`, `proc_fin2.ps1`, `proc_r6b.ps1`, raw logs
  `d1wa_raw.txt` to `d1wz_raw.txt`, `robust_calls.luau` (the robustness job).
- 26 recordings, 0 void passes, longest judged frame 38 ms.

### 13.8 Not verified (plainly)

- Side view of the crescent (flat sprite; `crescent_shell` not tried); the rend as its own row at 30 studs; the
  lower end of the cleave line.
- Another rig, another place, a weak device; quality 1 on film.
- A miss with the whole crescent against bright sky.
- DIM at close 18 on the place floor (both cuts of rev 12, cut 2 of rev 6) is not cleared; the reference's own
  gain there moves between takes (+1.3 to +5.4).
- The reconstructed rev 6 was not compared byte for byte with the asset versions 142 to 144.
- The line-up reading ("not the odd one out for quality") is the builder's own.

## 14. Rev 13 (scratch place, batches d1x*, 2026-12-05 06:15): the hybrid for the client's pick

**What it is.** Rev 13 = rev 12 with the hit-confirm flair of rev 6. One narrow build, no redesign, no new layer.
The client picks between rev 6, rev 12 and rev 13; until then none of them is final. **Outcome (2026-12-05): the client played rev 13 and approved it; rev 13 ships.** Scorecard: top section of
`evaluation/scorecards/DEMO-SLASH.md` (no row moved; 74 stands as rev 12's).

### 14.1 The two kinds of lines (the lead's rule this build follows)

- **Range tellers** show where the cut can hit: crescents, arc beams, cut line (LineGlow, LineHot), held line
  (HoldGlow, HoldCore), thin swing streaks (StreaksF / B), wave and hold dashes (WaveF / B, HoldDashF / B). They
  **end at the reach**, with speeds from `vReach`, exactly as in rev 12.
- **Hit-confirm flair** exists only when a hit landed and flies out from the contact point: in `Cut<i>Contact` the
  fan (FanF, FanB and its ink copies FanDark, FanDarkB), the speed lines (SpeedLines, SpeedLinesB, SpeedLinesDark),
  SparksF, SparksB and Splatter. It promises nothing about range. On the **full** contact it is back at rev 6's
  sizes, speeds, counts and spread (`flair = not lite` in `buildContact`).
- Kept as rev 12 although rev 6 had them longer: the **lite contact** (`Cut<i>ContactLite`, second and later
  targets: its burst stays inside 0.55 L) and, in the Hold group, **WaveLines**, LineSparks and LineFlecks. The
  brief does not name WaveLines; it lies on the cut line and belongs to the wave family, so it was read as a range
  teller. That reading has a visible cost, see 14.3.
- Unchanged from rev 12: no PointLight, the follow-through (Scar, ScarLit, Curls, Shards, ShardsDark, Embers,
  ScarCurls, Wisps), the whole swing group (so the miss path), Blade, StepDust.

### 14.2 What was restored (rev 12 value -> rev 13 value = rev 6 value)

`k` = 1 / 1.25, `L` = 12 / 17, `vK = L / 12`. Counts, spread, lifetimes, drag, colours and brightness not listed
are the same in all three builds.

| Layer (`Cut<i>Contact`) | Rev 12 | Rev 13 (= rev 6) |
|---|---|---|
| FanF | Size 0.11 L -> 0.14 L; Speed 10.6..21.3 (cut 1), 14.0..28.0 (cut 2) | Size 1.5 k -> 2.6 k; Speed 40 vK..80 vK = 40..80, 56.7..113.3 |
| FanB | same Size; Speed 9.6..17.4, 12.6..22.9 | same Size; Speed 35 vK..65 vK = 35..65, 49.6..92.1 |
| FanDark | Size 0.088 L -> 0.108 L; Speed 9.6..18.7, 12.6..24.6 | Size 1.2 k -> 2.0 k; Speed 35 vK..70 vK = 35..70, 49.6..99.2 |
| FanDarkB | same Size; Speed 8.5..15.9, 11.2..21.0 | same Size; Speed 30 vK..60 vK = 30..60, 42.5..85 |
| SpeedLines | 5 / 7 lines; Speed 2..8; Size 0.48 L -> 0.38 L; Squash 0.475 -> 1.0; Spread 11 | 3 / 4 lines; Speed 20..60; Size 6 k -> 9 k; Squash 0.475 -> 2.11; Spread 8 |
| SpeedLinesB | 3 lines; Speed 2..8; Size, Squash, Spread as above | 2 lines; Speed 20..50; as above |
| SpeedLinesDark | 2 / 3 lines; Speed 2..8; as above | 1 / 2 lines; Speed 20..55; as above |
| SparksF | Speed 19.6..55.9, 27.1..77.5 | Speed 45..135 |
| SparksB | Speed 16.8..41.9, 23.3..58.2 | Speed 35..100 |
| Splatter | Speed 26.7..56.8, 38.3..81.4 | Speed 45 vK..95 vK = 45..95, 63.8..134.6 |

Proof that nothing else moved: the three sources were built side by side in Edit and every descendant's properties
and cue attributes were compared. Rev 13 differs from rev 12 in **20 emitters** (the ten above on each cut), each of
them equal to rev 6's; no other instance differs; lights 0 (`evidence/demos/DEMO-SLASH/_tools_d1x/results_rev13.txt`).

### 14.3 Pick boards (all in `captures/demos/DEMO-SLASH/`; rows rev 6, rev 12, rev 13)

Filmed in the scratch place (no reference effects), the three builds in ONE Play session as temporary modules with
their own template folders, each board from one recording. Cameras, crops and cell times are those of the
`ba_final_*` boards (the Phase B pair cameras, computed without the reference clone). One difference: the slow
passes are 0.45 effect seconds long, so the last cell (+0.36 s) shows the effect; on the `ba_final_hit_*` boards
that cell lay after the pass and shows the reset stage.

| Board | Recording | Reading |
|---|---|---|
| `pick_hit_place_cut2.jpg` | d1xa | +0.02 s: all three alike. +0.06 to +0.14 s: rev 13 has rev 6's sheaf (long needles and speed lines past the reach); rev 12 is the short picture. +0.20 to +0.36 s: rev 13 is rev 12 (seam, shards, curls); rev 6 thins out to a line and sparks. At player 30, +0.14 s, rev 13's sheaf is shorter than rev 6's: rev 6's two or three longest bright lines there are the Hold's WaveLines, which rev 13 keeps at the reach. |
| `pick_hit_place_cut1.jpg` | d1xb | Same pattern, smaller. At +0.10 and +0.14 s rev 6 has a wide bright band along the line (WaveLines) that rev 13 lacks: on cut 1 rev 13 sits between rev 6 and rev 12 in those two cells, nearer rev 6 at +0.06 s. |
| `pick_hit_light_cut2.jpg` | d1xd | Close 18: rev 13 = rev 6 at +0.06 to +0.14 s (ink lines read well on the light floor), = rev 12 after. Player 30: as on the place floor. |
| `pick_hit_dark_cut2.jpg` | d1xe | Rev 13 = rev 6 at the hit, = rev 12 after it. Nothing worse than either. |
| `pick_after_place_cut2.jpg` | d1xc | 1x, +0.3 to +0.7 s: rev 13 = rev 12 (lit seam, curls, shards, embers to +0.6 s); rev 6 is empty from +0.4 s. |
| `pick_markers_cut2.jpg` | d1xf | Rev 13's flair passes the green post at +0.06 to +0.14 s as rev 6's does (meant: it is hit-confirm flair); from +0.20 s every line of rev 13 ends at the posts as in rev 12. |
| `pick_miss_cut2.jpg` | d1xg, d1xh | Place, light and dark close, place player: the same picture in all three builds. Rev 13 equals rev 12 (its swing group is identical instance for instance), so no restored layer shows on a miss. |
| `pick_two_targets.jpg` | d1xi | Light floor, cut 2, three builds; rev 13 also cut 1 and the dark backdrop. No round white patch at either contact. White-hot in our half of the frame, 0.3 s from the cue: rev 6 2.96 %, rev 12 2.12 %, rev 13 2.13 % (map `evidence/demos/DEMO-SLASH/_tools_d1x/d1xi_whmap_two_targets.jpg`: the crescent's rim and floor-grid jitter). |

**Where rev 13 looks worse than either:** nowhere on these boards. **Where it is not what was hoped:** at +0.10 to
+0.20 s the sheaf is thinner than rev 6's, most on cut 1 and at 30 studs, because the Hold's WaveLines stay at the
reach. Restoring that one emitter to rev 6 (3 / 4 lines thrown along the line, half-length up to 25 studs) would
close the gap and put a hit-only line of the Hold group past the posts; it was not done (not named in the brief).

### 14.4 Numbers

- **Particles at quality 1 / 2 / 3** (`Kit.estimate`): Cut1Contact 31 / 58 / 79 (rev 12: 32 / 61 / 83, rev 6:
  29 / 51 / 70), Cut2Contact 39 / 71 / 99 (40 / 75 / 104, 36 / 63 / 88); every other template as rev 12. Finisher
  hit (swing + hold + contact) 98 / 186 / 263 (rev 12: 99 / 190 / 268, rev 6: 76 / 145 / 204). Lights 0.
- **Robustness** (client, installed module, `evidence/demos/DEMO-SLASH/_tools_d1x/robust_x.luau`): 20 hits, 20 misses, 20 hits at quality
  1 and 20 hits on two targets, one every 0.25 s: instances 801 before and after each (peaks 1122, 858, 1122,
  1179), leaked 0, left enabled 0. Cancel 0.14 s after a cast (live at the cancel / 0.05 s later / 1.45 s later):
  hit hard 4 / 0 / 0, miss hard 2 / 0 / 0, hit soft 4 / 4 / 0, miss soft 2 / 2 / 0. Four recasts 0.3 s apart:
  801 to 801, live 0, `Kit.activeMeshes()` 0.
- **Frame times** (same Play session; the session's frame cap changed by itself between 60 fps and uncapped, about
  240 fps, four times): compared only inside one cap state. Uncapped: baseline avg 4.25, p95 5.59, max 6.89 ms;
  20 hits avg 4.26, p95 5.69, max 8.19; 20 misses 4.17 / 5.46 / 7.42; quality 1 4.17 / 5.43 / 8.21; two targets
  4.17 / 5.40 / 6.88; baseline after 4.25 / 5.55 / 8.07. Two more hit runs straddled a cap change (max 25.4 and
  61.4 ms) and are not evidence either way. No run was made wholly at the 60 fps cap. No ffmpeg ran during a run.
- **Recordings:** d1xa to d1xi (54 passes), 0 void, longest judged frame 34 ms. Free RAM 4.4 to 6.0 GB.
- **Push:** runtime asset 78147062732539 revision 155 = rev 13; the installed `DemoSlash` source in the scratch
  place and the source the asset serves are byte-equal to `examples/DemoSlash.luau` (92,517 bytes).

### 14.5 Tools and sources (`captures/demos/DEMO-SLASH/_tools_d1x/`)

`DemoSlash_rev6.luau` (the reconstruction of part 2), `DemoSlash_rev12.luau`, `DemoSlash_rev13.luau`,
`make_rev13.py` (the text patch, one assert per anchor), `rev6_to_rev12.diff`, `rev12_to_rev13.diff`,
`d1x_helper.luau` (three builds in one session, the pair cameras without the reference, frame log, posts),
`robust_x.luau`, `proc_x.ps1`, `proc_q.ps1`, `pick_board.py`, `boards_pick.ps1`, raw logs `d1x?_raw.txt`,
`results_rev13.txt`, `wh_numbers.txt`.

### 14.6 Not verified (plainly)

- No pair shot beside CHARA and no `pair_metrics.py` run in this round: the scratch place has no references. The
  DIM flag and every "ours / CHARA" number of section 13 are rev 12's, not rev 13's.
- "Rev 6" is the reconstructed source, as in part 2; not compared with the asset versions 142 to 144.
- Cut 1 was filmed for the place-floor hit only (light, dark, after, posts and miss boards are cut 2, as briefed).
- Frame times at the 60 fps cap; another rig, another place, a weak device; quality 1 on film.
- The place floor of the scratch place is the Baseplate template like the reference place's, but the boards were
  not laid beside the `ba_final_*` boards cell by cell.
- Not played by the client; the demo place still runs whatever it last installed.

## Appendix A: the round-4 document (superseded build, kept for the record)

Everything below describes `Demo.REV = 4` (mesh crescent, demo-made textures, one template per cut). None of its
layers is in the current module; its texture ids are in `Demo.OLD_TEX`. Its score of 90 / 91 is void (brief, 2026-12-05).


Module: `examples/DemoSlash.luau` (installed as `ReplicatedStorage.VFXSkill.Demos.DemoSlash`, `Demo.REV = 4`).
Textures: `scripts/texgen/vfxtex/recipes/demo_slash.py` (round 4 adds the `rend4_*` recipes; older recipes stay in
the file). Sheets: `captures/demos/DEMO-SLASH/` (round 1: d1a-d1i, round 2: d1ra-d1ri, round 3: d1sa-d1sj, round 4:
d1ta-d1tg). Scorecard: `evaluation/scorecards/DEMO-SLASH.md`.

### A.1. Concept

Two cuts and a held finisher, with the body animation and the VFX on one clock:

1. The caster steps in and cuts down from its right to its left (cut plane tilted about 32 degrees).
2. It drops low, coils, and makes a bigger rising diagonal cut back the other way (the finisher, about 40 degrees).
3. It holds the finisher pose, flicks the blade and steps back to the ready stance.

The target flinches on each hit and staggers one step on hit 2.

Each cut is drawn, darkest to brightest, ink #08030e, deep violet #380f6b, saturated violet #802bff, lilac #cca8ff,
white:
- **Hero:** a crescent mesh with its own painted strip that sweeps forward along its arc (Spin), plus the same strip
  on a camera-facing curved beam so the cut reads when the cut plane is edge-on.
- **Extent:** three torn bands along the straight cut line, L studs to EACH side of the contact (12 / 17), each a pair
  of beams that is widest at the contact and tapers to a point; the ink band is a coloured, nearly opaque ink strip
  with a violet rim.
- **Hold:** a thin violet-white line Lh to each side (15 / 19 studs, it crosses the frame from 11 studs) over a
  violet partner, with 4-7 glints that blink at different times; it holds 0.38 / 0.43 s.
- **Breakup:** weighty ragged spikes thrown along the cut (white core, violet, ink edge, violet rim), a few across.
- **Spray (r4):** one frame after contact, a fan of thin static streaks within 12 degrees of the cut, two thirds
  forward and one third back, wide speed spread with strong drag, white to lilac to violet, a few ink streaks; gone
  by +0.25 s, behind the band and the star.
- **Contact:** a torn star burst (three-value spikes, most along the cut) one frame after the first frame, a short
  4-point flash and a violet light; the finisher stacks a second, mirrored star and a torn shock ring with a body.
- **Follow-through (r4):** lilac-white crystals with an ink outline, of different sizes, thrown along the cut and
  upward with drag and gravity, plus twinkling star embers; 0.6-1.05 s.
- **Motif, the Rend:** inside the held line a lens-shaped dark rift opens across the target, then snaps shut with
  violet shards and a lilac pop.
- **Residue (0.5-0.95 s):** a few large tumbling ink shards with a violet rim (the dark partner of the
  follow-through), a little violet smoke, deep violet shard meshes.

Difference from the reference (CHARA): violet against red; a sweeping painted crescent as hero; the rift motif; a
hand-keyed two-cut combo with IK feet, hit-stop and a target reaction.

### A.2. Entry, replay, reset

```lua
-- Edit mode (once): build the templates under ReplicatedStorage.VFXSkill.Effects["DEMO-SLASH"] (Cut1, Cut2, StepDust, Blade)
local D = require(game.ReplicatedStorage.VFXSkill.Demos.DemoSlash)
D.build()            -- rebuilds by itself when the stored Rev attribute is older than Demo.REV; D.build(true) forces it
print(D.analyze())   -- measured timing: cue, tip speed, radius, plane tilt, contact point

-- Client (Play): needs Workspace.VFXDemoStage with the katana (DemoStage.build)
local h = D.play()                       -- { duration = 2.45, Cancel = function(self, hard) }
D.play({ speed = 0.25 })                 -- slow motion: body, markers, particles, meshes and beam scroll all slowed
D.play({ quality = 1 })                  -- Kit tiers 2 and 3 dropped
D.play({ startAt = 0.31, speed = 0.25 }) -- start just before cue 1 (0.98 for cue 2)
D.play({ primaryOnly = true })           -- hero only: RendCrescent + ArcInk + ArcGlow
D.play({ only = { "StarRend", "StarRend2" } }) -- any isolation by layer name (bands: "BandInkB", "BandInkF", ...)
h:Cancel()                               -- stop the cues; effects already spawned play out
h:Cancel(true)                           -- effects removed at once; caster and target blend to rest in 0.2 s
D.reset()                                -- stops everything, zeroes the joints, puts both rigs back on their marks
```

- Templates must be built in Edit mode: `Kit.surface` only writes its maps there. A template built in a running game
  falls back to a Decal so `play` still works.
- Camera feel (`Kit.shake`, `Kit.fovPunch` on hit 2) runs only at speed 1 and never in isolation passes.

### A.3. Layer table (per cut; cut 2 = `big`, k = 1.25)

R is the measured tip radius (cut 1 5.62, cut 2 4.80). L = 12 / 17, Lh = 15 / 19. Root frame: origin at the
contact, +X along the cut, +Y the plane normal, -Z outward. "r3" / "r4" mark round-3 / round-4 changes.

| # | Layer | Element | Texture | Key values | Role | Tier |
|---|---|---|---|---|---|---|
| 1 | RendCrescent (r4) | `crescent_flat` + SurfaceAppearance | `rend2_hero_strip`, mask, rough | Scale 1.18R / 1.45R; cut 2 tilted -40 deg about the cut line; start 40 / 45 deg; Spin -210 / -190 deg/s with SpinEase outCubic; 0.22 / 0.28 s; Emissive 4 | hero | 1 |
| 2 | RendBody (r4) | `crescent_flat` 0.8x | `rend2_hero_strip` x deep | same motion and tilt, SpinEase outCubic, 0.2 / 0.25 s | hero dark | 1 |
| 3 | ArcInk, ArcGlow | camera-facing curved beams | hero strip, `trail_soft` | as round 2 | hero | 1 |
| 4 | BandInkB / F (r3) | two beams, -L to 0 and 0 to +L | `rend3_band_ink`, Wrap 9, scroll 2.2 | width 1.75k at the contact, tip 0.12; white, LE 0, Br 1; fade by width; 0.15k s | extent dark | 1 |
| 5 | BandDeepB / F (r3) | same, 0.92L | `rend2_band_strip` | width 1.5k, tip 0.1, deep, Br 1.2, 0.17k s | extent | 1 |
| 6 | BandVioletB / F (r3) | same, 0.85L | `rend2_band_strip` | width 1.3k, tip 0.08, violet / lilac, Br 1.35, 0.19k s | extent | 1 |
| 7 | CoreUnder (r3) | beam -Lh to +Lh | `trail_soft` | width 0.55k, deep / violet, LE 0, Br 1.2, 0.38 / 0.43 s | hold dark | 1 |
| 8 | CoreLine (r3) | beam -Lh to +Lh | `trail_soft` | width 0.2k, violet / lilac / white, LE 1, Br 4, 0.38 / 0.43 s | hold | 1 |
| 9 | LineGlints (r3) | HoldCarrier box 1.7Lh | `glint_4x4` | 3 / 4, delay 0.03, 0.2-0.36 s, blinking size curve | hold | 1 |
| 10 | LineGlints2 (r3) | same | `glint_4x4` | 2 / 3, delay 0.13, 0.16-0.28 s | hold | 2 |
| 11 | Spikes (r3, r4 count) | LineCarrier 1.3L, VelocityParallel | `rend3_spike_4x4` | 7 / 7, +X, speed 26-54, drag 3.5, 0.22-0.42 s, size 3.0k to 4.0k, Squash -0.15 to -0.5, LE 0, Br 1.15 | breakup | 1 |
| 12 | SpikesX (r3) | Hit, VelocityParallel | `rend3_spike_4x4` | 2 / 3, Front, spread 60, speed 14-26, 0.14-0.24 s, size 2.0k-2.6k | breakup | 2 |
| 12a | Spray (r4) | SprayCarrier box 1.4L x 0.6 x 2.6, VelocityParallel | `rend4_streak_4x4` (2-5 streaks per cell, Loop 1 fps, random start = one static variant each) | 19 / 15, +X, spread 12, delay 1/60, speed 25-110, drag 7, 0.13-0.24 s, size 3.7k x 1.5k to 3.0k x 1.2k, Squash -0.7 to -1.2, white (to 0.15) lilac (0.4) violet, LE 0, Br 1.1, ZOffset -0.4 | breakup | 1 |
| 12b | SprayBack (r4) | same | same | 9 / 7, -X, speed 20-85, rest as Spray | breakup | 1 |
| 12c | SprayInk (r4) | same | same | 4 / 5, +X, speed 20-80, 0.12-0.24 s, size 2.6k x 1.0k, ink, ZOffset -0.5 | breakup | 1 |
| 13 | StarRend (r3) | Hit, VelocityParallel, speed 1.5 along +X | `rend3_star_4x4` | 1, delay 1/60, 0.075 / 0.09 s, size 13 / 14 studs (0.8x to 1x at 0.3 to 1.06x), Squash -0.45, LE 0, Br 1.1, ZOffset 2 | contact | 1 |
| 14 | StarRend2 (r3, cut 2) | Hit, along -X | `rend3_star_4x4` | 1, delay 2/60, 0.08 s, 8 to 10.5 studs, rotation +-12, Squash -0.35, ZOffset 1.9 | contact | 2 |
| 15 | Flash, Light | as round 2 | | | contact | 1 |
| 15b | Shock (r4, cut 2) | Hit, VelocityPerpendicular along the plane normal (lies in the cut plane) | `rend4_shock_4x4` (torn ring with a body, OneShot) | 1, delay 1/60, 0.16 s, R x 1.5 to 2.0 (0.35) to 2.15, LE 0, Br 1.1, ZOffset 0.3 | accent | 2 |
| 16 | Rift (r3 timing) | beam across the target | `rend2_rift_lens` | delay 0.14 / 0.16, 0.22 / 0.25 s (opens inside the held line) | motif | 1 |
| 17 | RiftShards, SnapPop | at the snap | `shards_4x4`, `star_flare_4pt` | 6 / 6 shards (r4: 8 to 6 on cut 2), size 0.8k | motif | 1 |
| 18 | InkShards (r3, r4 count) | LineCarrier | `rend3_shard_rim_4x4`, Loop 14-24 fps, random start | 3 / 4, 0.6-0.95 s, size 2.0k to 1.6k to 0, gravity -30, Br 1.5 | residue | 1 |
| 19a | GlowShards (r4) | LineCarrier, +X, spread 35 | `rend4_glow_shard_4x4`, Loop 10-18 fps, random start | 6 / 6, speed 14-34, drag 2, accel -16, 0.7-1.05 s, size 1.9k x 0.8k to 1.6k x 0.7k to 0, rot speed +-220, LE 0.25, Br 1.1 | follow | 1 |
| 19b | GlowShardsUp (r4) | Up (world up at the contact), spread 40 | same | 3 / 4, speed 10-19, drag 1.5, accel -26, 0.75-1.05 s, size 1.5k x 0.7k to 1.25k x 0.6k to 0 | follow | 1 |
| 19c | Twinkles (r4) | Up, spread 70 | `star_flare_4pt` | 5 / 6, speed 10-24, drag 3, accel -6, 0.6-1.0 s, size curve with zeros inside the life, white to lilac to violet, LE 1, Br 3 | follow | 2 |
| 20 | Smoke (r3) | RiftCarrier | `void_smoke_8x8` | 2 / 3, 0.5-0.75 s, 1.3k to 2.6k, transparency 0.5 to 0.8, violet to deep | residue | 3 |
| 21 | ShardMesh1-3 (r3) | `shard_a/b/c` meshes | | 2 / 3, scale 1.0 / 0.8 k, #3a1470, gravity 30, spin | residue | 2 |
| 22 | Blade trails, Glint, StepDust, camera feel | unchanged | | | | |

Removed in round 3: Shreds and ShredsInk (one-value violet streaks and their ink copies). Removed in round 4: Embers
(`ember_dots`, replaced by Twinkles) and the round-3 Shock (`shockwave_rough_4x4`, a thin camera-facing hoop).

### A.4. Timing table (final build)

Effect seconds after the start of the 0.25x passes; cue 1 is at the 0.073 label, cue 2 at 0.070.

| Event | Authored | Observed | Reference |
|---|---|---|---|
| First visible, cut 1 / 2 | cue 0.383 / 1.050 | 0.074 / 0.073 (`d1sf_close_slow_cue1.jpg`, `d1sg_close_slow_cue2.jpg`) | +0.007..+0.017 |
| Star burst | delay 1/60, 0.075-0.09 s | 0.099 (cut 1), 0.097 (cut 2), one or two cells | star 0.022-0.039 (`b1`) |
| Bands | 0.15k-0.19k s | to about 0.24 | |
| Held line + glints | 0.38 / 0.43 s | crosses the frame 0.172-0.457, glints blink 0.224-0.349 (cut 1) | about 0.3 s, frame-wide (`s05`) |
| Rift | 0.14 / 0.16 to +0.22 / 0.25 | inside the held line, ring and rift 0.172-0.239 (cut 2) | own motif |
| Spray (r4) | delay 1/60, 0.13-0.24 s | fan on both sides at +0.09 (pose still `d1te_iso_spray_study11_cut1_p009.jpg`); dense in `d1te_board_close18_cut2.jpg` +0.1 | dense fan at +0.1 (`s05`, `b1`) |
| Follow-through (r4) | 0.6-1.05 s | 5 crystals + 4-5 twinkles at +0.4 (`d1te_iso_follow_study11_cut1_p040.jpg`); about 8 pieces at 60 studs (`d1te_pose_wide60_cut2_p040.jpg`) | bright pieces at +0.4 |
| Residue | to 0.95 s | crystals and rimmed shards to 0.812 (cut 2, `d1te_close_slow_cue2.jpg`) | 0.5-0.9 s |
| Hard cancel at 0.6 | `Cancel(true)` | nothing left at 0.633 (`d1tg_hard_cancel_0_6.jpg`) | |

Round 4 re-check (`d1te_close_slow_cue2.jpg`, labels from startAt 0.98): crescent white arc first at 0.071, star 0.096,
crescent still reading at 0.238, crystals to 0.812. Pose stills: speed 0.02 from cue - 0.02, then a screen capture
at the exact effect time (`_G.d1tPose`, section 5).

### A.5. Capture setup

Client helper (send again after every Play start):

```lua
local V = game.ReplicatedStorage:WaitForChild("VFXSkill")
local st = workspace:WaitForChild("VFXDemoStage", 10)
workspace:SetAttribute("VFXDemoRunnerOff", true)
local Cap = require(V.VFXCapture)
Cap.VIEW_DIRS.study = Vector3.new(0.35, 0.2, 0.9) -- r4: the CHARA StudyRunner "close" direction, filmed at 11 studs
Cap.VIEW_DIST.study = 1.5
_G.d1sSpec = function()
  local D, Kit = require(V.Demos.DemoSlash), require(V.VFXKit)
  local home = st.Caster:GetAttribute("D1Home") or st.Caster:GetPivot()
  local frame = home * CFrame.new(0, 0, D.START_Z)
  return { key = "DEMO-SLASH", frame = frame, centre = (frame * CFrame.new(0, 0.6, -6)).Position, radius = 7, duration = 2.45,
    play = function(o)
      local p = o.pass or {}
      if p.overlap and o.index > 1 then -- plays 2-4 spawn Cut1 / Cut2 at their hit times
        local c, tpl = D.clips(), V.Effects["DEMO-SLASH"]
        for i = 1, 2 do task.delay(c.hits[i].cue, function() Kit.spawn(tpl["Cut" .. i], frame * c.hits[i].frame, { quality = p.quality }) end) end
        return
      end
      local h = D.play({ speed = o.slow, startAt = p.startAt, quality = p.quality, only = p.only, primaryOnly = p.primaryOnly })
      if p.cancelAt then task.delay(p.cancelAt, function() h:Cancel(true) end) end
    end,
    reset = function() D.reset() end }
end
_G.d1sFilm = function(passes) return require(V.VFXCapture).film(_G.d1sSpec(), passes) end
-- r4 pose stills: plays at speed 0.02 from cue - 0.02, waits until `after` seconds past the cue, then screen_capture
_G.d1tPose = function(view, dist, cut, after, only, backdrop)
  local D, P = require(V.Demos.DemoSlash), require(V.VFXPreview)
  P.setup() P.backdrop(backdrop or "place")
  local spec = _G.d1sSpec()
  local d = Cap.VIEW_DIRS[view].Unit
  local behind = view == "player" or view == "back"
  d = spec.frame:VectorToWorldSpace(Vector3.new(d.X, d.Y, behind and math.abs(d.Z) or -math.abs(d.Z)))
  P.camera(spec.centre + d * dist, spec.centre, 60)
  D.reset()
  D.play({ only = only, speed = 0.02, startAt = D.clips().hits[cut].cue - 0.02 })
  task.wait((0.02 + after) / 0.02)
end
local D = require(V.Demos.DemoSlash)
D.play() task.wait(2.6) D.play({ primaryOnly = true }) task.wait(2.6) D.reset() -- preload off camera
```

(In round 4 the same helper ran under the names `_G.d1tSpec` / `_G.d1tFilm`.) The round-3 study camera was not
recorded, so round 4 defined `study` as above and re-filmed the round-3 build with it (d1ta) as the before set.

Views with `spec.frame`: "close", "front", "wide", "side", "top", "low" film from in front of the caster; "player" and
"back" from behind. `process_batch.ps1 -Log` takes the log TEXT, not a path. Board script (key frames ours vs
reference from the compact videos): contact = first frame with more than 0.4 % violet (ours) or red (CHARA) pixels.

| Batch | Passes |
|---|---|
| d1sa (before) | round-2 build: study 11 light, close 18, close slow cue 1 / 2, player 30, wide 60 |
| d1sb | isolation of round-2 layers, slow cue 2 (BandInk, BandDeep, BandViolet, ArcInk, ArcGlow, crescent, Shreds, CoreLine) |
| d1sc, d1se, d1sf, d1sg | revision passes 1-4, same six passes as d1sa |
| d1sd | isolation of round-3 layers: StarRend+2, Spikes+X, BandInk B/F (place and light), CoreLine group, BandDeepB, residue |
| d1sh (final) | study 11 dark, close 18 dark, wide 120, top 30, side 30, low 20 |
| d1si (final) | overlap x4 wide 40, hard cancel 0.6, close 18 quality 1, quality 2 |
| d1sj | needle test (section 10) |
| d1ta (r4 before) | round-3 build, study view as defined above: study 11 light, close 18, close slow cue 1 / 2, player 30, wide 60 |
| d1tc, d1td, d1te (r4) | revision passes 1, 2 and final, same six passes |
| d1tf (r4 final) | study 11 dark, close 18 dark, wide 120, top 30, side 30, low 20 |
| d1tg (r4 final) | overlap x4 wide 40, hard cancel 0.6, close 18 quality 1, quality 2 |
| pose stills (r4) | `d1td_iso_spray_*`, `d1te_iso_spray_*`, `d1te_iso_follow_*`, `d1te_pose_player30_cut2_p004`, `d1te_pose_wide60_cut2_p040`, `d1te_pose_wide120_cut2_p040` |

Boards (ours left, CHARA right; contact, +0.1 s, +0.4 s): `<batch>_board_study11_cut1/2`, `<batch>_board_close18_cut1/2`,
`d1tf_board_study11_dark_cut1/2`, `d1tf_board_close18_dark_cut1/2`. The board clock comes from ~30 fps compact video,
so its "+0.1 s" row can sit 0.01-0.05 s late; the pose stills are exact.

### A.6. Before / after pairs

| Item | Before | After |
|---|---|---|
| Contact frame (lead item 1) | `d1sa_board_study11_cut1.jpg` | `d1sg_board_study11_cut1.jpg`, `d1sg_board_study11_cut2.jpg`, `d1sg_board_close18_cut1.jpg` |
| Pale strip (item 2) | `d1sa_close_slow_cue2.jpg` 0.08-0.17; cause `d1sb_iso_BandInk_slow_cue2_0_25x.jpg` | `d1sg_close_slow_cue2.jpg`; `d1sd_iso_BandInkB_BandInkF_light_slow_cue2_0_25x.jpg` |
| Held line (item 3) | `d1sa_study_11_light.jpg` | `d1sg_study_11_light.jpg`, `d1sh_top_30.jpg` |
| Ink on dark (item 5) | round 2 `d1rh_close_18_dark.jpg` 1.500-1.935 | `d1sh_close_18_dark.jpg`, `d1sh_study_11_dark.jpg` |
| Follow-through at 60 (item 6) | `d1sa_wide_60.jpg` | `d1sg_wide_60.jpg` (larger, still small) |

Round 4 (before = d1ta, the round-3 build filmed with the round-4 cameras):

| Item | Before | After |
|---|---|---|
| +0.1 s spray, close cut 2 (lead item 1) | `d1ta_board_close18_cut2.jpg` middle row: band, hoop, no streaks | `d1te_board_close18_cut2.jpg` middle row: dense fan, white crescent |
| +0.1 s spray, study cut 1 | `d1ta_board_study11_cut1.jpg` | `d1te_board_study11_cut1.jpg` (better, still thinner than CHARA) |
| Spray isolated, pass 1 to pass 2 | `d1td_iso_spray_study11_cut1_p009.jpg` (forward only) | `d1te_iso_spray_study11_cut1_p009.jpg` (both sides) |
| +0.4 s follow-through (item 2) | `d1ta_board_study11_cut2.jpg` / `d1ta_board_close18_cut2.jpg` bottom rows: dark shards | `d1te_board_close18_cut2.jpg`, `d1tf_board_study11_dark_cut2.jpg` bottom rows; `d1te_iso_follow_study11_cut1_p040.jpg` |
| Follow-through at 60 / 120 | `d1ta_wide_60.jpg` | `d1te_pose_wide60_cut2_p040.jpg`, `d1te_pose_wide120_cut2_p040.jpg` |
| Cut-2 crescent (item 4) | `d1ta_board_close18_cut2.jpg` (behind the target), `d1ta_player_30.jpg` | `d1te_board_close18_cut2.jpg` +0.1, `d1te_close_slow_cue2.jpg` 0.071 / 0.238, `d1te_pose_player30_cut2_p004.jpg` |
| Wireframe hoop (item 5) | `d1ta_board_close18_cut2.jpg` middle row | gone in `d1te_board_close18_cut2.jpg`, `d1te_close_slow_cue2.jpg` |

### A.7. Revision log

Round 1 (68) and round 2 (81): see the round-2 notes in the scorecard history; the main lessons kept: arm poses solved
from directions, cut frame on the tip circle, camera-facing arc beams, negative Squash on VelocityParallel streaks,
crescent start angle so the arc passes through the target, `void_smoke` instead of `toon_smoke`.

Round 3:

| Step | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|
| d1sa/d1sb to d1sc | Four new textures; star burst at the contact; spikes replace shreds; bands to both sides as width-tapered pairs; ink band re-made as an opaque rimmed strip; held line Lh to each side with two glint groups; rift earlier; rimmed residue | lead review; `d1sb_iso_BandInk_slow_cue2_0_25x.jpg` showed the ink band at 20-50 % transparency IS the pale blue-grey strip (BandDeep adds to it) | strip gone; star too big |
| d1sc to d1se | Star 21 to 14 / 11 studs, Br 1.6 to 1.1, ZOffset 0.6 to 2; star texture wider spikes, narrower core | star filled the frame, lilac clipped to white, floor cut it (`d1sc_close_slow_cue2_peak.jpg`, `d1sd_iso_StarRend_StarRend2_*`) | clean star at 0.093 (`d1se_close_slow_cue2.jpg`) |
| d1se to d1sf | BandInk 2.0k to 1.75k, BandDeep 1.5k, BandViolet 1.3k; cut-1 star 11 to 13; InkShards 1.5k to 2.0k, Br 1.5; embers 1.3 | ink slab outweighed the violet; cut-1 star small behind the target (`d1se_board_study11_cut1.jpg`, `d1se_close_slow_cue1.jpg`); residue dots at 60 (`d1sc_wide_60.jpg`) | violet leads the band; cut-1 star reads (`d1sf_close_slow_cue1.jpg` 0.099) |
| d1sf to d1sg | Star Squash -0.45 (cut 2 second star -0.35); Smoke 4/5 to 2/3, smaller, transparency 0.5 to 0.8 | star read as an all-round burst, spikes across the cut as long as along it; grey murk at +0.4 on light (`d1sf_board_study11_cut1.jpg`) | star lies along the cut, +0.4 clean (`d1sg_board_study11_cut1.jpg`) |
| after d1sg | BandInk: a comment had swallowed `Segments = 2, Color, LE, Brightness`; the Kit defaults gave the same look (Segments 10 on a straight beam); fixed | code read | built values checked in Studio; stress re-run |

Round 4:

| Step | Change | Why (sheet) | Result (sheet) |
|---|---|---|---|
| d1ta to d1tc | Three new textures (`rend4_streak`, `rend4_glow_shard`, `rend4_shock`); Spray + SprayInk on their own carrier; GlowShards, GlowShardsUp, Twinkles replace Embers; InkShards 5/7 to 3/4; torn Shock replaces the hoop; SpinEase outCubic on the crescents; cut-2 crescent 1.45R and tilted -40 deg; budget trades (Spikes, SpikesX, RiftShards) to stay at 77 on cut 2 | lead review; `d1ta_board_*` | follow-through reads; spray thin |
| inside pass 1 (pose stills) | streak texture 1-3 to 2-5 streaks per cell, re-uploaded; Squash -0.6..-1.4 to -0.7..-1.2, LE 0.4 to 0; spray moved off LineCarrier (0.2 thick) to a 2.6-stud-deep carrier | hairlines; lilac vanished on the light floor; every streak born inside the band's width and hidden | streaks visible beside the band |
| d1tc to d1td | Spray cut 1 22 to 28, lives 0.10-0.22 to 0.13-0.24, size +15 %; GlowShards 1.5k to 1.9k, up 1.2k to 1.5k; RiftShards: my pass-1 count comment had swallowed its `Size` (Kit default size in d1tc only), fixed | `d1tc_board_study11_cut1.jpg` +0.1 loose fan; `d1tc_wide_60.jpg` specks | denser, still forward only |
| d1td to d1te | Spray split: 19/15 forward + 9/7 back (SprayBack), lilac held to 0.4 of the life; GlowShards 5/4 to 6/6, cut-2 Spikes 8 to 7 | `d1td_iso_spray_study11_cut1_p009.jpg` (fan only forward, all violet); `d1td_board_close18_cut1.jpg` +0.4 (three pieces) | `d1te_iso_spray_*` both sides; `d1te_board_close18_cut1.jpg` +0.4 about six pieces |

### A.8. Robustness and performance (final build, Play, client)

`Kit.estimate` (Edit, round-4 final build; round 3 in brackets):

| Template | Quality | Burst particles | Emitters | Beams | Meshes |
|---|---|---|---|---|---|
| Cut1 | 3 / 2 / 1 | 74 / 50 / 30 (35 / 24 / 12) | 16 / 15 / 12 | 11 | 4 / 4 / 2 |
| Cut2 | 3 / 2 / 1 | 77 / 54 / 30 (48 / 33 / 16) | 18 / 17 / 12 | 11 | 5 / 5 / 2 |

liveCurve peak on the pass-2 build (one step before final, same totals within 2): 63 / 44 / 25 and 67 / 47 / 26.
Cut 2 sits exactly at the 77-particle CHARA budget the brief allows.

Round 4 (Play, client, final build):

| Run | Avg ms | p50 | p95 | Max | Instances before / peak / after | Leaked | Left enabled |
|---|---|---|---|---|---|---|---|
| Baseline, nothing playing (3 s, 180 frames) | 16.66 | | 18.19 | 18.99 | | | |
| Cut1 + Cut2 spawned together, 20 times every 0.25 s | 16.67 | 16.61 | 17.85 | 18.93 | 801 / 1309 / 801 | 0 | 0 |
| `D.play` 20 times every 0.25 s | 16.66 | 16.65 | 17.93 | 18.59 | 801 / 801 / 801 | 0 | 0 |

- Afterwards `Kit.activeMeshes() == 0` and `VFXKit_Live` has 0 children. Memory 2369 to 2374 MB.
- This session's frame clock was capped at 60 fps (round 3: about 240 fps, baseline p95 5.44 ms, spawn run p95
  5.60 ms). At a 60 fps cap the stress run cannot show cost below the 16.7 ms frame; it shows no dropped frames
  (p95 below the baseline p95). The round-3 headroom figure is not reproduced.
- The `D.play` run restarts the combo each call (the previous play is reset), so its instance peak equals before.
- Overlap x4 (`d1tg_overlap_x4_wide_40.jpg`): stacks and clears by 2.7 s. Hard cancel at 0.6
  (`d1tg_hard_cancel_0_6.jpg`): nothing left at 0.633. Quality 1 / 2: `d1tg_quality_1.jpg`, `d1tg_quality_2.jpg`.

Round 3 (for reference): baseline 4.17 / p95 5.44 ms; spawn run 4.19 / 5.60 ms; `D.play` run 4.38 / 6.06 ms.

### A.9. Dependencies

- `VFXKit`, `VFXAnim`, `VFXAssets` textures (`trail_soft`, `glint_4x4`, `star_flare_4pt`, `shockwave_rough_4x4`,
  `shards_4x4`, `ember_dots`, `void_smoke_8x8`), `DemoStage` (katana), kit meshes `crescent_flat`, `shard_a/b/c`.
- Own textures (`Demo.TEX`): hero 89329088442111, heroMask 136997332412229, rough 139320481213641, band
  79625830856573, shred 89321955504763 (no longer used), rift 100227400537466; round 3: star 111155854389484, spike
  90288711382028, bandInk 110655624483025, shardRim 73143654626252. PNGs in `assets/textures/demo_slash/`
  (`rend3_*.png`, preview `_preview_r3.jpg`), made by calling the `rend3_*` recipes with `seed=11` and
  `vfxtex.core.save_png`.
- Round 4: streak 76829621977107 (`rend4_streak_4x4`; the first upload 123995600961165 had 1-3 streaks per cell and
  is no longer used), glowShard 85223833636705 (`rend4_glow_shard_4x4`), shock 126246174416826 (`rend4_shock_4x4`).
  Same seed and save route.

### A.10. Known gaps and open tests

- **+0.1 s density, study view cut 1:** better than round 3 but still thinner than CHARA's horizontal fan; the
  target's body and the dark band cover much of our spray from that camera (`d1te_board_study11_cut1.jpg`). Cut 2 and
  the close view are on par (`d1te_board_close18_cut2.jpg`).
- **Follow-through at 120 studs** is a small cluster (`d1te_pose_wide120_cut2_p040.jpg`); at 60 it reads.
- **Shock ring (r4):** the hoop is gone, but the new torn ring did not read as a separate shape in any sheet; it may
  be too brief or hidden in the star. Not verified.
- **SpinEase:** set (outCubic) and the sweep looks right on the slow sheets, but the eased motion was not measured
  frame by frame against a linear take.
- **Star timing:** one frame after the first frame by design; CHARA's star is at its first frames.
- **Needle test** (`d1sj_needle_VP_speed_0_0_02_0_3_1_5.jpg`, one take): spikes with VelocityParallel at speed 0, 0.02
  and 0.3 lay along the emitter's Right axis like the 1.5 one; none stood upright. The fourth emitter was partly
  behind the target, so this is one view only.
- `d1sh.mp4` compact video came out empty (5 KB); its sheets are fine. Clean-place install not run.
