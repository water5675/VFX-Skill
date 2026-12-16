# Rev 13 (hybrid for the client's pick)

Written 2026-12-05 06:18. Scratch place `vfx_clean_verify.rbxlx`, batches d1x*. Detail: `examples/DemoSlash.md`
section 14. Everything below the next top-level heading is the rev 12 scorecard and is unchanged.

**What changed.** Rev 13 = rev 12 with the hit-confirm flair of the full contact back at rev 6's values: FanF,
FanB (and their ink copies FanDark, FanDarkB), SpeedLines, SpeedLinesB, SpeedLinesDark, SparksF, SparksB and
Splatter in `Cut<i>Contact`: sizes, speeds, line counts, squash and spread. A property diff of the built templates
shows 20 emitters differ from rev 12 (ten per cut), each equal to rev 6's, and nothing else. Stays as rev 12: all
range tellers at the reach (crescent, arc, cut line, held line, swing streaks, wave and hold dashes), the lite
contact of a second target, no PointLight, the follow-through, the whole miss path. Also left at the reach:
`WaveLines` in the Hold group (hit-only, but on the cut line and not named in the brief); this is why rev 13's
sheaf is thinner than rev 6's at +0.10 to +0.20 s, most on cut 1 and at 30 studs. Open for the lead.

**Pick boards** (`captures/demos/DEMO-SLASH/`, rows rev 6 / rev 12 / rev 13, one Play session, `ba_final_*`
cameras and times): `pick_hit_place_cut2.jpg`, `pick_hit_place_cut1.jpg`, `pick_hit_light_cut2.jpg`,
`pick_hit_dark_cut2.jpg`, `pick_after_place_cut2.jpg`, `pick_markers_cut2.jpg`, `pick_miss_cut2.jpg`,
`pick_two_targets.jpg`. Reading: rev 13 has rev 6's hit at +0.06 to +0.14 s and rev 12's picture from +0.20 s on;
it equals rev 12 on a miss; its flair passes the reach posts for about 0.1 s as rev 6's does (by the decision);
nowhere worse than both others.

**Checks on rev 13.**
- Two targets on a light floor: no round white patch (`pick_two_targets.jpg`); white-hot in our half, 0.3 s from
  the cue: rev 6 2.96 %, rev 12 2.12 %, rev 13 2.13 %.
- Robustness, installed module, client: 20 hits, 20 misses, 20 hits at quality 1, 20 hits on two targets:
  instances 801 before and after each, leaked 0, left enabled 0. Cancel hard and soft on hit and miss: live 0 after
  1.45 s. Four recasts: 801 to 801. Pools empty at the end.
- Particles at quality 1 / 2 / 3, finisher hit: 98 / 186 / 263 (rev 12: 99 / 190 / 268; rev 6: 76 / 145 / 204).
  Lights 0.
- Frame times, same session, uncapped (about 240 fps; the session's cap flipped between 60 fps and uncapped four
  times by itself): baseline avg 4.25, p95 5.59, max 6.89 ms; 20 hits 4.26 / 5.69 / 8.19; misses 4.17 / 5.46 /
  7.42; quality 1 4.17 / 5.43 / 8.21; two targets 4.17 / 5.40 / 6.88. Two hit runs that straddled a cap change are
  not evidence. No run wholly at the 60 fps cap.
- Recordings d1xa to d1xi: 54 passes, 0 void, longest judged frame 34 ms.
- Pushed: runtime asset 78147062732539 revision 155; installed source equals `examples/DemoSlash.luau` byte for
  byte (92,517 bytes).

**Scores: no row moves. 74 / 100 stands, provisional for rev 13.** Rule 5a: no pair shot beside a reference and no
pair metrics were made in this round, so no row may rise on look alone, and none is lowered without evidence.
- Timing and impact (11): the row's stated weakness, "less mass at +0.06 to +0.14 s than rev 6", is answered on
  `pick_hit_place_cut2.jpg` (rev 13 has rev 6's sheaf there). Not scored up: three-build boards are not pair shots.
- Shape language and silhouette (7): the row's evidence, "lines end at the reach posts", now holds for the range
  tellers only; the flair passes the posts for about 0.1 s by the lead's decision (`pick_markers_cut2.jpg`). Kept
  at 7 on that decision; the lead should confirm or lower it.
- Technical (8): robustness clean again, 5 fewer particles than rev 12 on a finisher hit at quality 3. Unchanged.
- Colour (7): the DIM flag at close 18 on the place floor is rev 12's measurement; not measured on rev 13.

**Not verified.** No pair shots, pair metrics or line-up for rev 13; nothing filmed in the reference or demo
place; the rev 6 rows are the reconstructed source; cut 1 filmed for the place-floor hit only; quality 1 not
filmed; no stress run wholly at 60 fps; no other rig or device; not played by the client.

## Client's decision (2026-12-05, 06:27): rev 13 ships

The client played rev 13 in the demo place and wrote: "rev 13 looks great". **Rev 13 is the approved slash.** Its
source is archived as `demos/approved/DemoSlash_rev13.luau` (92,517 bytes, SHA256 C9F0888D...A78374, equal to the
installed module the builder checked). The approval is a fact beside the score; the 74 is not raised for it. From
here the slash changes only for a defect or a kit regression, and any such change is shown beside rev 13.

## Lead review of rev 13 (2026-12-05, 06:22)

Opened by the lead: `pick_hit_place_cut2.jpg` (whole board). Read from the builder's report, not opened: the other
seven pick boards.

- The board shows what the decision asked for: at close 18 rev 13 has rev 6's hit moment (+0.06 to +0.14 s) and
  rev 12's follow-through from +0.20 s; at player 30 it is rev 6 at +0.06 and +0.10 s and a little shorter at
  +0.14 s.
- `WaveLines` stays at the reach, as the builder left it: it lies on the cut line, and a line on the cut line reads
  as the cut's own length. If the client asks for rev 6's longest lines back, it is a one-emitter change.
- **Scores: no row moves; 74 stands** (no pair shots in this round). Shape stays at 7: the reach evidence now
  covers the range tellers, which is what the rule is about.
- **Installed for the client:** rev 13 is in the demo place (runner key 1), installed and force-built in Edit by
  the lead, checked in a short Play session (runner lists five demos, client `Demo.REV` 13, template `Rev` 13, no
  errors in the console), place saved as Team Create version 87. Sent to the client: `pick_hit_place_cut2.jpg`,
  `pick_after_place_cut2.jpg`. **The pick between rev 6, rev 12 and rev 13 is the client's and is open.** (Later: the client picked rev 13.)

# Scorecard: DEMO-SLASH (Violet Rend), Round 5, Phase B, part 2 (reference place, batches d1w*)

Written 2026-12-05 05:45. Everything below the next top-level heading is part 1 and is unchanged.

**Final line-up (v2): `captures/demos/DEMO-SLASH/d1wv_lineup_v2_final.jpg`** (same columns and rows as v1: Violet
Rend cut 1, CHARA-SLASH1, Violet Rend cut 2, CHARA-SLASH2, TRAIL-5; light and dark backdrop, 18 and 30 studs, the
contact frame and 0.1 s later; recordings d1wu light, d1wv dark; build rev 12).

**Is ours the odd one out? In quality: no. In three things it still differs from all three references, and they
are named here so nobody has to find them:**
1. Ours is the only one with a white edge (the crescent's bright rim and the contact core): white-hot up to 0.3 %
   on the place floor and 0.7 to 1.8 % on the light backdrop against CHARA's 0.0 % and 0.6 to 1.1 %.
2. At 30 studs cut 1 is narrower than CHARA-SLASH1 (width 32 to 38 % of the box against 48 to 52 %) and in the
   "30 studs, +0.1 s" cells ours is the smaller and dimmer picture.
3. CHARA changes more per frame in every final pair shot (ours 68 to 99 % of its motion number).
This is the builder's own reading of the board. If the lead reads the board as "odd one out for quality", the
total below is capped at 70 by rule 5a.

**Fact, not scored:** the client played rev 6 in Studio and said "whats wrong with the slash? i think it looks
great". Rev 6 is the approved look and the baseline. By the lead's instruction the look was not redesigned in this
part: the final build (rev 12) is rev 6 plus three fixes of visible faults, each with a matched rev 6 against
final board so the client can pick. No score below was raised for the approval.

## Phase B, part 2 result: final build rev 12, 74 / 100, not a pass (target 90)

- Package revision: runtime asset 78147062732539, latest version = rev 12 (`Demo.REV = 12`). The version just
  before it is a temporary push of a rev 6 source that was **reconstructed** from the session transcript
  (`captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev6.luau`) to film the missing "before" shots; the exact rev 6
  is in the versions the lead named (142 to 144).
- Place: reference place, Play, client; ours and the CHARA clones in ONE recording as in part 1.
- Recordings: 26 (d1wa to d1wz), 0 void passes, longest judged frame 38 ms (limit 50). Free RAM 14.3 GB at the
  start, 5.4 to 6.6 GB at the end (five Studio windows open).

### What changed since rev 6, and the board for each (all in `captures/demos/DEMO-SLASH/`)

| # | Change | Visible fault it fixes | Board | What it costs |
|---|---|---|---|---|
| 1 | Every line now ends at the reach: thin swing streaks, wave and hold dashes, hold lines, contact fan, speed lines, sparks, splatter; the second target's burst stays in 55 % of the reach. Speeds come from a reach budget (birth offset + drag travel + half sprite length). | Lines ran two to three reaches past the hit area (gameplay honesty). | `ba_final_markers_cut1.jpg`, `ba_final_markers_cut2.jpg` (posts = `D.REACH`); every `ba_final_hit_*` board at +0.10 and +0.14 s | Less mass at +0.06 to +0.14 s: rev 6's big sheaf of speed lines was the overshoot itself. On this point rev 6 is the more dramatic picture. |
| 2 | PointLight removed from the contact (2 lights to 0). | Round bleached floor patch on a light floor; team rule "no PointLight". | `ba_final_hit_light_cut1.jpg`, `ba_final_hit_light_cut2.jpg`, `ba_final_two_targets_cut1.jpg`, `ba_final_two_targets_cut2.jpg` | Small to the eye. In numbers: white-hot on the light backdrop 2.8 to 1.8 %, 1.7 to 1.0 %, 1.5 to 1.2 %, 1.1 to 0.7 %. |
| 3 | Follow-through after the hit: a lit seam on the line (two bands), violet curls, shards, embers; curls and wisps at the contact. | Nothing on screen from 0.3 to 0.6 s after the hit. | `ba_final_after_place_cut1.jpg`, `ba_final_after_place_cut2.jpg`, `ba_final_after_light_cut2.jpg`, `ba_final_after_dark_cut2.jpg` | About 30 % more particles (finisher hit 99 / 190 / 268 at quality 1 / 2 / 3 against 76 / 145 / 204). |

Not changed, because the sheets show no fault: crescent, arc, cut line, held line (the target stays visible
through it: rev 6 rows of `ba_final_hit_place_cut1.jpg`), contact core and flash, fan colours and brightness,
blade, and the whole miss path (`ba_final_miss_cut1.jpg`, `ba_final_miss_cut2.jpg`: the same picture in both
builds, readable on the place floor, the light floor and the dark backdrop). Two targets on a light floor show no
white patch in either build (`ba_final_two_targets_cut2.jpg`).

Hit boards, rev 6 against final, close 18 and player 30, 0.25x: `ba_final_hit_place_cut1.jpg`,
`ba_final_hit_place_cut2.jpg`, `ba_final_hit_light_cut1.jpg`, `ba_final_hit_light_cut2.jpg`,
`ba_final_hit_dark_cut1.jpg`, `ba_final_hit_dark_cut2.jpg`. Cell times on these boards are good to one or two
video frames (0.03 to 0.07 s).

Withdrawn in this part: rev 7 and rev 8 (a redesign toward "no white": ink-outlined crescent, darker core). They
measured worse at 18 studs (rev 7: lighter 16 % against 54 %, darker 74 %, flags OBJECT, NOT LIGHT, DIM and NO
SPARKLE; rev 8: DIM and NO SPARKLE) and they changed the approved character. Sheets `d1wh_*`, `d1wi_*`; source
of rev 8 kept in `lab:captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev8.luau`.

### Pair numbers, ours / CHARA (`pair_metrics.py`; boards `d1w?_pairmetrics_{close18,player30}_cut<i>_<tag>.jpg`)

| Shot | batch | cover | lighter | darker | gain | white_hot | motion | flicker | twinkle | contrast | height | width | flags on ours |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| rev 6 place cut 2, player 30 | d1wa | 6 / 3 | 36 / 26 | 47 / 47 | -0.9 / -4.2 | 0.0 / 0.0 | 4.83 / 6.28 | 98 / 98 | 20.4 / 6.2 | 3.46 / 3.45 | 57 / 14 | 66 / 53 | none |
| rev 6 place cut 2, close 18 | d1wa | 15 / 11 | 42 / 42 | 41 / 36 | -0.4 / +1.3 | 0.2 / 0.0 | 7.49 / 6.53 | 97 / 98 | 30.6 / 32.9 | 3.54 / 3.02 | 73 / 39 | 88 / 100 | DIM |
| final place cut 2, player 30 | d1wm | 6 / 3 | 40 / 24 | 31 / 49 | +2.1 / -4.6 | 0.0 / 0.0 | 4.82 / 4.87 | 96 / 98 | 29.1 / 2.1 | 3.96 / 3.23 | 54 / 15 | 52 / 53 | none |
| final place cut 2, close 18 | d1wm | 15 / 11 | 44 / 57 | 33 / 22 | +2.5 / +5.4 | 0.3 / 0.0 | 6.95 / 7.12 | 96 / 97 | 32.7 / 31.9 | 3.28 / 3.12 | 67 / 39 | 81 / 100 | DIM |
| rev 6 place cut 1, player 30 | d1wb | 3 / 3 | 43 / 25 | 33 / 49 | +2.6 / -4.8 | 0.0 / 0.0 | 3.87 / 5.72 | 94 / 96 | 17.9 / 4.5 | 3.82 / 3.93 | 43 / 19 | 50 / 52 | none |
| rev 6 place cut 1, close 18 | d1wb | 8 / 10 | 50 / 52 | 29 / 26 | +4.5 / +3.9 | 0.1 / 0.0 | 6.30 / 7.86 | 97 / 98 | 34.2 / 33.7 | 3.38 / 3.12 | 50 / 39 | 68 / 99 | none |
| final place cut 1, player 30 | d1wn | 3 / 3 | 34 / 25 | 41 / 48 | -0.5 / -4.8 | 0.0 / 0.0 | 3.72 / 4.83 | 90 / 94 | 14.8 / 2.2 | 3.70 / 3.25 | 43 / 21 | 38 / 52 | none |
| final place cut 1, close 18 | d1wn | 8 / 11 | 43 / 53 | 33 / 25 | +2.4 / +4.5 | 0.1 / 0.0 | 6.73 / 7.32 | 98 / 97 | 35.0 / 33.1 | 4.06 / 3.16 | 44 / 42 | 76 / 92 | DIM |
| rev 6 light cut 2, player 30 | d1wc | 5 / 2 | 22 / 1 | 73 / 94 | -13.8 / -25.9 | 1.7 / 0.7 | 6.76 / 9.97 | 100 / 99 | 9.3 / 4.8 | 4.22 / 5.80 | 55 / 12 | 62 / 50 | none |
| rev 6 light cut 2, close 18 | d1wc | 12 / 8 | 28 / 10 | 66 / 79 | -13.9 / -20.2 | 2.8 / 1.3 | 8.86 / 9.84 | 100 / 100 | 15.1 / 2.7 | 3.33 / 4.51 | 74 / 35 | 80 / 97 | none |
| final light cut 2, player 30 | d1wo | 4 / 2 | 22 / 1 | 72 / 95 | -12.0 / -26.3 | 1.0 / 0.6 | 7.32 / 9.74 | 100 / 99 | 16.8 / 8.3 | 5.45 / 5.81 | 43 / 11 | 42 / 50 | none |
| final light cut 2, close 18 | d1wo | 11 / 7 | 26 / 9 | 67 / 83 | -13.1 / -20.5 | 1.8 / 1.1 | 8.00 / 8.72 | 99 / 100 | 18.6 / 2.0 | 3.98 / 4.36 | 68 / 36 | 71 / 92 | none |
| rev 6 light cut 1, player 30 | d1wd | 3 / 2 | 23 / 1 | 71 / 93 | -9.5 / -24.9 | 1.1 / 0.5 | 6.34 / 10.51 | 99 / 99 | 10.1 / 7.5 | 5.18 / 5.88 | 35 / 17 | 51 / 48 | none |
| rev 6 light cut 1, close 18 | d1wd | 7 / 7 | 34 / 10 | 59 / 84 | -7.3 / -22.5 | 1.5 / 1.2 | 7.52 / 11.42 | 100 / 100 | 17.9 / 9.5 | 4.14 / 4.85 | 54 / 37 | 77 / 92 | none |
| final light cut 1, player 30 | d1wp | 2 / 2 | 21 / 1 | 71 / 94 | -10.9 / -25.6 | 0.7 / 0.6 | 6.31 / 8.97 | 99 / 100 | 14.6 / 9.5 | 6.70 / 5.79 | 26 / 17 | 32 / 48 | none |
| final light cut 1, close 18 | d1wp | 6 / 8 | 33 / 8 | 59 / 86 | -7.4 / -23.4 | 1.2 / 1.0 | 7.36 / 10.81 | 98 / 100 | 19.3 / 8.6 | 4.77 / 4.94 | 44 / 39 | 65 / 83 | none |
| rev 6 dark cut 2, player 30 | d1ww | 6 / 3 | 72 / 85 | 0 / 0 | +16.9 / +18.8 | 0.0 / 0.0 | 5.92 / 7.80 | 90 / 98 | 56.0 / 66.2 | 2.98 / 4.07 | 51 / 15 | 76 / 48 | none |
| rev 6 dark cut 2, close 18 | d1ww | 13 / 11 | 80 / 93 | 1 / 0 | +20.1 / +23.3 | 0.1 / 0.0 | 8.68 / 10.28 | 97 / 98 | 70.6 / 76.8 | 2.97 / 3.14 | 89 / 41 | 98 / 100 | none |
| final dark cut 2, player 30 | d1wq | 5 / 2 | 76 / 87 | 0 / 0 | +17.1 / +19.3 | 0.0 / 0.0 | 7.55 / 8.38 | 94 / 98 | 57.1 / 61.7 | 4.35 / 4.51 | 39 / 15 | 52 / 48 | none |
| final dark cut 2, close 18 | d1wq | 14 / 12 | 82 / 92 | 1 / 0 | +20.1 / +22.7 | 0.1 / 0.0 | 9.19 / 9.94 | 96 / 98 | 67.5 / 75.0 | 3.76 / 3.48 | 70 / 39 | 82 / 100 | none |
| rev 6 dark cut 1, player 30 | d1wx | 3 / 3 | 74 / 85 | 1 / 0 | +19.2 / +17.8 | 0.0 / 0.0 | 4.28 / 5.33 | 84 / 94 | 42.1 / 54.8 | 2.60 / 4.01 | 33 / 20 | 62 / 48 | none |
| rev 6 dark cut 1, close 18 | d1wx | 8 / 11 | 81 / 92 | 1 / 0 | +22.5 / +23.6 | 0.1 / 0.0 | 8.43 / 11.35 | 95 / 98 | 63.6 / 75.4 | 3.02 / 3.56 | 54 / 46 | 67 / 83 | none |
| final dark cut 1, player 30 | d1wr | 2 / 3 | 72 / 85 | 2 / 0 | +14.7 / +18.7 | 0.0 / 0.0 | 6.82 / 9.21 | 94 / 98 | 50.9 / 69.4 | 4.17 / 4.19 | 27 / 25 | 32 / 50 | none |
| final dark cut 1, close 18 | d1wr | 7 / 11 | 79 / 93 | 1 / 0 | +18.9 / +23.9 | 0.0 / 0.0 | 8.23 / 12.15 | 94 / 98 | 59.9 / 74.5 | 3.49 / 3.91 | 45 / 41 | 70 / 90 | none |

Reading:
- **Flags on the final build: DIM at close 18 on the place floor, both cuts** (gain +2.5 against +5.4 and +2.4
  against +4.5). Rev 6 has it on cut 2 only. No STILL, SMALL, SHORT, NO SPARKLE, OBJECT or HARD EDGES flag in any
  of the 24 shots. DIM is not shown harmless, so it caps Colour at the middle band. A caution for the reader: the
  reference's own gain at close 18 swings from take to take (cut 2: +1.3 and +5.4; cut 1: +3.9 and +4.5), so this
  flag can turn on and off with the take.
- Against rev 6 the final build is narrower at 30 studs (width 52 against 66, 38 against 50, 42 against 62,
  32 against 51, 52 against 76, 32 against 62 %): that is the reach fix. Contrast went up at 30 studs in five of
  six shots; white-hot on the light backdrop went down in all four shots.
- CHARA's motion number is higher than ours in all 12 final shots (ours 68 to 99 % of it).

### Robustness, final build rev 12 (client, reference place, same session; job run with nothing else running)

`Kit.estimate`, particles at quality 1 / 2 / 3 (rev 6 in brackets): Cut1Swing 10 / 21 / 28 (same), Cut1Hold
38 / 73 / 105 (22 / 47 / 68), Cut1Contact 32 / 61 / 83 (29 / 51 / 70), Cut1ContactLite 15 / 31 / 44
(14 / 27 / 37), Cut2Swing 12 / 24 / 33 (same), Cut2Hold 47 / 91 / 131 (28 / 58 / 83), Cut2Contact 40 / 75 / 104
(36 / 63 / 88), Cut2ContactLite 19 / 36 / 52 (16 / 30 / 43), StepDust 2 / 8 / 10, Blade 2 / 2 / 2. Lights 0
(rev 6: 1 per contact). Longest template 0.90 s (rev 6: 0.80 s).

| Run | Build | avg ms | p50 | p95 | max | instances before / peak / after | leaked | left enabled |
|---|---|---:|---:|---:|---:|---|---:|---:|
| Baseline, empty scene | rev 12 | 16.66 | 16.65 | 17.96 | 18.66 | | | |
| 20 hits, one every 0.25 s | rev 12 | 17.12 | 16.81 | 20.62 | 29.88 | 8520 / 8841 / 8520 | 0 | 0 |
| the same, first run of the session | rev 12 | 16.84 | 16.77 | 18.66 | 21.73 | 8520 / 8841 / 8520 | 0 | 0 |
| 20 misses | rev 12 | 16.67 | 16.65 | 17.77 | 22.05 | 8520 / 8577 / 8520 | 0 | 0 |
| 20 hits at quality 1 | rev 12 | 16.68 | 16.66 | 17.80 | 22.20 | 8520 / 8841 / 8520 | 0 | 0 |
| 20 hits on two targets | rev 12 | 16.73 | 16.71 | 18.36 | 22.42 | 8520 / 8898 / 8520 | 0 | 0 |
| Baseline after | rev 12 | 16.67 | 16.68 | 18.10 | 19.11 | | | |
| Baseline (its Play session) | rev 6 | 16.67 | 16.67 | 18.01 | 18.50 | | | |
| 20 hits | rev 6 | 16.70 | 16.66 | 18.19 | 20.80 | 8520 / 8715 / 8520 | 0 | 0 |
| 20 misses | rev 6 | 16.69 | 16.68 | 18.18 | 21.52 | 8520 / 8577 / 8520 | 0 | 0 |
| 20 hits at quality 1 | rev 6 | 16.69 | 16.70 | 18.01 | 20.32 | 8520 / 8715 / 8520 | 0 | 0 |
| 20 hits on two targets | rev 6 | 16.80 | 16.69 | 18.12 | 25.41 | 8520 / 8749 / 8520 | 0 | 0 |

- Cancel 0.14 s after a cast (live effects at the cancel / 0.05 s later / 1.45 s later), both builds the same:
  hit, hard 4 / 0 / 0; miss, hard 2 / 0 / 0; hit, soft 4 / 4 / 0; miss, soft 2 / 2 / 0.
- Recast four times, one every 0.3 s: instances 8520 before and after, live 0. At the end `VFXKit_Live` is empty
  and `Kit.activeMeshes()` is 0.
- One of the two hit runs on rev 12 has a p95 of 20.6 ms and one frame of 29.9 ms; the other is level with the
  baseline. Both are given; no frame over 50 ms in any run. An earlier miss run (p95 21.7, max 39.0) ran while
  ffmpeg was processing video on the same PC and is replaced by the clean one above.
- Quality 1 has the same instance peak as quality 3 (the kit thins emission, not instances).

### Scores (rubric rule 5a applied; part 1 was 67)

| Criterion | Weight | Part 1 | Now | Cap applied | Evidence for the change (or for none) |
|---|---:|---:|---:|---|---|
| Artistic direction and visual identity | 15 | 10 | 11 | Rend not shown to read as a tear at 30 studs | Line-up v2 exists on both backdrops and ours is not the odd one out for quality (`d1wv_lineup_v2_final.jpg`); composition and behaviour are our own. The client's approval is not counted. |
| Shape language and silhouette | 10 | 6 | 7 | Side view and the lower end of the line not checked | Lines end at the reach posts in close and player view (`ba_final_markers_cut1.jpg`, `ba_final_markers_cut2.jpg`). Cut 1 is narrower than CHARA-SLASH1 at 30 studs (no SMALL flag). |
| Motion and animation quality | 15 | 10 | 11 | none | No STILL flag in 12 final shots on three backdrops, now also at 18 studs with valid takes. Still under CHARA in all 12 (68 to 99 %). |
| Timing and impact | 15 | 10 | 11 | none | Clean slow passes at 18 studs (0 void). The 0.3 to 0.6 s after the hit is filled (`ba_final_after_place_cut2.jpg`). The hit itself has less mass at +0.06 to +0.14 s than rev 6. |
| Texture and mesh quality | 15 | 11 | 11 | none | No new evidence: catalogue textures only, the crescent is still a flat sprite, no side view. |
| Layering and spatial depth | 10 | 7 | 8 | none | Seam, curls, shards and embers behind and in front of the line after the hit (`ba_final_after_place_cut2.jpg`, `ba_final_after_light_cut2.jpg`); twinkle level with or above CHARA on the place and light backdrops, below it on the dark one (51 to 68 against 62 to 75). |
| Colour composition and lighting | 10 | 7 | 7 | **DIM** at close 18 on the place floor, both cuts: middle band | White-hot on the light backdrop down by about a third, no PointLight; the crescent's white rim stays (approved look). |
| Technical functionality and optimisation | 10 | 6 | 8 | Not run on another rig or a weak device | Robustness table above: no leak, nothing left enabled, cancel and recast clean, frame times level with the same-session baseline except one hit run (p95 20.6 ms). About 30 % more particles than rev 6. |

- **Total: 74 / 100.**
- **Line-up gate (70):** not applied on the builder's reading (see the top of this file). An independent reading
  that finds ours the odd one out for quality puts the total at 70.
- **Pass:** no. The target of 90 was not reached.
- **Rev 6 on the same evidence** (for the pick): Artistic 11, Shape 6 (lines run past the reach), Motion 11,
  Timing 10 (empty after 0.3 s), Texture 11, Layering 7, Colour 7 (DIM on cut 2), Technical 7 (robustness clean,
  two PointLights against the team rule) = 70. The four points between the builds come from the reach, the
  follow-through and the lights; in the first 0.15 s of the hit rev 6 is the bigger picture.

### Where the references are still better

- CHARA changes more per frame and has no white at all; ours keeps a white crescent rim and a pink-white core.
- CHARA-SLASH1 is wider at 30 studs than our cut 1; our cut 1 is the weakest cell of the line-up at 30 studs.
- CHARA is brighter against the place floor at 18 studs in these takes (the DIM flag).
- CHARA's follow-through has glyph residue and pixel smoke with a drawn shape; ours is soft curls and a seam.

### Not verified

- Side view of the crescent (it is a flat sprite; `crescent_shell` from the mesh kit was not tried).
- The rend as its own row at 30 studs; the lower end of the cleave line.
- Another rig, another place, a weak device, quality 1 on film (quality 1 was only stress-tested).
- A miss with the whole crescent in front of bright sky (in the filmed views it crosses floor, horizon and the
  lower sky and reads in all three).
- The rev 6 "before" shots d1ww to d1wz and the rev 6 robustness run use the reconstructed rev 6 source, not the
  asset versions 142 to 144. It builds 10 templates as rev 6 did in part 1 and its pair numbers on the place and
  light backdrops were measured before any change, on the real rev 6 (d1wa to d1wd); only d1ww to d1wz and the
  rev 6 robustness run come from the reconstruction, which was not compared byte for byte. One cross-check
  exists: the real rev 6 at close 18 on the dark backdrop (d1we) against the reconstruction (d1ww, d1wx) gives
  lighter 81 and 79 against 80 and 81 %, gain +21.8 and +22.1 against +20.1 and +22.5, height 85 and 53 against
  89 and 54 %. The motion number differs (6.3 and 6.4 against 8.7 and 8.4), and CHARA's differs the same way in
  those takes (7.5 and 9.2 against 10.3 and 11.4), so motion is comparable only inside one recording.
- The line-up reading is the builder's own.

## Lead review of Phase B, part 2 (2026-12-05, 05:54)

Opened by the lead: `d1wv_lineup_v2_final.jpg`, `ba_final_hit_place_cut2.jpg`, `ba_final_markers_cut2.jpg`,
`ba_final_after_place_cut2.jpg`. Read from the builder's tables, not opened: every other board.

- **Line-up v2: ours is not the odd one out for quality.** The lead reads the board as the builder does: Violet
  Rend sits in the family beside CHARA-SLASH1 / 2 on both backdrops; cut 1 at 30 studs is the smallest cell, the
  white rim is ours alone. The gate at 70 does not apply. **The 74 stands** (DIM at close 18 keeps Colour in the
  middle band).
- **Rev 6 against rev 12, as the client will see it.** At the hit (+0.06 to +0.14 s) rev 6 is plainly the bigger
  picture: its sheaf of long lines is what rev 12 cut back to the reach. After the hit (0.3 to 0.7 s) rev 6 is
  empty and rev 12 has a lit seam, curls and embers: a clear gain. The floor light is a small difference.
- **A correction of the lead's own fault list.** "Lines past the reach" was put on the list as one fault. It is two
  cases. Range tellers (crescent, arc, cut line, held line, swing streaks, wave and hold dashes) show on a miss
  and tell the player where the cut can hit: they must end at the reach. Hit-confirm flair (contact fan, speed
  lines, sparks, splatter) exists only when a hit landed and flies out from the contact point: it promises nothing
  about range, and it is the part of rev 6 the client liked. Cutting it to the reach cost the hit moment for no gain
  in honesty.
- **Decision:** build **rev 13** = rev 12 with the hit-confirm flair back at rev 6's values
  (`briefs/demo1_slash_rev13_hybrid.md`, scratch place, batch `d1x`), with three-build pick boards. The client
  picks between rev 6, rev 12 and rev 13. Until the client picks, nothing is called final. (Later: the client picked rev 13.)
- **Rev 6 source.** The "rev 6" rows of the part 2 boards were filmed from a source reconstructed from the
  transcript (`lab:captures/demos/DEMO-SLASH/_tools_d1w/DemoSlash_rev6.luau`); its numbers agree with the real rev 6 at close 18 dark. To do at a
  quiet moment (no agent pushing): fetch the real rev 6 from runtime asset versions 142 to 144 and diff the two
  sources as text.
- **Not done in part 2, carried to the list for after the pick:** side view with `crescent_shell`, the rend as its
  own row at 30 studs, the lower end of the cleave line, another rig, quality 1 on film, a miss against bright sky.
- Feedback folded in by the lead: the Squash length law (`references/particle-systems.md`), the reach budget and
  the two kinds of lines (`categories/slashes.md`), ffmpeg during a stress run and board cell times
  (`testing/capture-workflow.md`), lesson L78.

# Scorecard: DEMO-SLASH (Violet Rend), Round 5, Phase B (reference place, batches d1v*)

> **Interim note (2026-12-05, 04:10), for the lead to show the client. Phase B is still running; no score yet.**
>
> **First line-up board (Phase A build, Rev 5, before any Phase B change):**
> `captures/demos/DEMO-SLASH/d1vl_lineup_v1_before.jpg`
> Columns: Violet Rend cut 1, CHARA-SLASH1, Violet Rend cut 2, CHARA-SLASH2, TRAIL-5 (the Trail Pack ribbon on its
> own mover). Rows: light and dark backdrop, 18 and 30 studs, the contact frame and 0.1 s later. Every column is
> filmed with the same camera relative to its own contact point (recordings d1vk light, d1vl dark; 0.25x, the trail
> at 1x because a Trail's lifetime does not slow down).
>
> **The board's question, answered honestly: ours is the odd one out.** Two things set it apart from all three
> references, on both backdrops and at both distances:
> 1. It is the only one that washes its surroundings out. On the light backdrop the PointLight and the additive
>    glow bleach a white patch of floor under the hit and the target disappears inside a white and magenta mass;
>    CHARA and the trail leave the floor and the figure alone.
> 2. It is a soft glowing mass with a solid white core where the references are flat, inked shapes: CHARA is a fan
>    of thin needles you can count with dark dashes between them and no white, the trail is a hard-edged ink ribbon.
>
> The pair numbers of the same build say the same (player camera, 30 studs, one recording, `d1vc`): darker pixels
> 15 % of ours against 52 % of CHARA-SLASH2, contrast 1.99 against 3.33, change per frame 2.94 against 5.46 (flag
> STILL), white-hot 0.2 % against 0.0 %. By rubric rule 5a this build is capped at 70. The revisions that follow aim
> at exactly these points.
>
> **Update 04:32: there is no final line-up.** One revision round (rev 6) was made and measured at 30 studs; then
> the PC ran out of memory and no stall-free recording was possible. See "Phase B result" below.

## Phase B result (2026-12-05, 04:32): 67 / 100, not a pass, round not finished

**Phase B stopped after one revision round.** From about 04:15 the PC ran out of memory (committed 95.2 of
100.0 GB, 0.4 to 0.8 GB of RAM available, 2,000 to 22,000 pages per second; another game's Studio window alone
held 41 GB and was growing). Every recording after that has stalls of 130 to 2,000 ms inside each measured window
(logged per pass), and a Studio window covered by another agent's window renders about one frame in 3 s. Takes with
a stall are not evidence and are not used below. What that leaves open: the close-18 pair numbers after the
revision, a second revision round, the final line-up, the robustness run on the new build. None of these is
claimed.

- Package revision: runtime asset 78147062732539 as pushed 2026-12-05 about 04:20. `Demo.REV = 6`.
- Place: the reference place, Play, client. Our effect and the CHARA clones in ONE recording, CHARA
  fired on the frame our swing is spawned, same distance and same relative view direction (the CHARA set is ours
  turned about the camera), boxes of equal size, bare frame from a body-only pass of the same camera.
- Our finisher is 34 studs long by design and CHARA's burst about 10 wide: `height` and `width` below differ for
  that reason and no SMALL or SHORT flag was raised. At 18 studs neither subject fits a box whole (our line and
  CHARA's long thrust both leave the frame): the close boxes hold the contact region, CHECK THE BOX on the
  reference is expected there, and the whole-subject measures are read from the 30-stud shot.

### Pair numbers (`pair_metrics.py`, boards `d1v*_pairmetrics_*.jpg` in `captures/demos/DEMO-SLASH/`)

Player camera, 30 studs (valid takes before and after):

| Measure | Cut 2 before (d1vc) | Cut 2 after rev 6 (d1vn) | CHARA-SLASH2 (d1vc / d1vn) | Cut 1 before (d1vd) | Cut 1 after rev 6 (d1vo) | CHARA-SLASH1 (d1vd / d1vo) |
|---|---:|---:|---:|---:|---:|---:|
| cover | 12 % | 9 % | 3 % / 3 % | 6 % | 4 % | 3 % / 3 % |
| lighter | 47 % | 37 % | 23 % / 23 % | 37 % | 46 % | 23 % / 19 % |
| darker | 15 % | **43 %** | 52 % / 52 % | 16 % | **33 %** | 52 % / 57 % |
| gain | +5.3 | -0.1 | -4.9 / -4.7 | +4.0 | +3.3 | -5.6 / -6.8 |
| white_hot | 0.2 % | 0.1 % | 0.0 % | 0.0 % | 0.0 % | 0.0 % |
| motion | 2.94 | **3.75** | 5.46 / 5.19 | 3.21 | **4.50** | 6.53 / 5.66 |
| flicker | 58 % | 81 % | 97 % / 98 % | 68 % | 96 % | 99 % / 98 % |
| twinkle | 13.5 % | 18.6 % | 2.6 % / 5.4 % | 10.9 % | 23.9 % | 7.5 % / 4.3 % |
| contrast | 1.99 | **3.06** | 3.33 / 3.55 | 2.47 | **3.63** | 3.66 / 3.53 |
| height / width | 62 / 78 % | 61 / 79 % | 16 / 57 %, 20 / 54 % | 48 / 52 % | 42 / 49 % | 19 / 51 %, 18 / 51 % |
| Flags | **STILL** | none | | **STILL** | none | |

Close, 18 studs: before (valid, d1vc / d1vd): cut 2 white_hot 1.1 % against 0.0 %, contrast 2.30 against 2.68,
motion 5.82 against 5.83, CHECK THE BOX on the reference; cut 1 white_hot 0.5 % against 0.0 %, motion 4.43
against 7.40 (**STILL**), contrast 2.54 against 3.26. After rev 6: **no valid take** (d1vn and d1vo close-18
windows contain stalls; their boards exist but are not evidence). The stills of that take
(`d1vn_r1_pair_close18_cut2.jpg`, +0.30 and +0.34) still show a pink-white core at the contact and a thick
lilac-white arc where CHARA has no white: the white-hot flag at 18 studs is treated as **not cleared**.

### Line-up

- First line-up, before any change: `d1vl_lineup_v1_before.jpg` (see the interim note above): ours is the odd one
  out.
- **Final line-up: not made** (no stall-free recording possible). The revised build has not been lined up, so the
  gate (70) stays in force.

### Scores (rubric rule 5a applied)

| Criterion | Weight | Score | Cap applied | Our evidence | Reference evidence | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 10 | Line-up gate; motif not shown to read | `d1vn_r1_pair_player30_cut2_slow.jpg`; `d1vl_lineup_v1_before.jpg` | left half of the same sheets | After rev 6 the hit is a fan of violet needles with ink dashes on a diagonal cleave with a held line: in the references' family, with its own behaviour. The enlarged rend is in the build but no shot proves that it reads as a tear at 30 studs. |
| Shape language and silhouette | 10 | 6 | Side view and the lower end of the line unchanged and unchecked | `d1vm_before_markers_reach_player30.jpg`; `d1vn_r1_pair_player30_cut2_slow.jpg` +0.18, +0.21 | same frames | One diagonal line with a fan; its bright body ends on the reach marker. The long speed lines (light and ink) run several studs past the marker position after rev 6. Side view not touched (`crescent_shell` not tried). |
| Motion and animation quality | 15 | 10 | STILL cleared at 30 studs only; close 18 not measured after the change | pair table above | pair table above | Change per frame 2.94 to 3.75 (72 % of CHARA) on cut 2 and 3.21 to 4.50 (80 %) on cut 1; flicker 81 and 96 % against 98 %. Still under the reference; cut 1 at 18 studs had the flag before and has no valid measurement after. |
| Timing and impact | 15 | 10 | Middle band: no clean slow pass at 18 studs after the change | `d1vn_r1_pair_player30_cut2_slow.jpg` (both first visible in the +0.074 cell) | same sheet | First visible on the cue beside CHARA in one recording; the flash is now a thin needle for about 0.07 s. The snap of the rend was changed and is not verified. |
| Texture and mesh quality | 15 | 11 | Middle band: close pair after the change not valid | `d1vn_r1_frames_player30_cut2_slow.jpg` (two full frames); `d1vn_r1_pair_player30_cut2.jpg` | same frames | The fan is now thin streaks you can count, with ink copies in front; all catalogue textures. No mesh; the crescent is still a flat sprite. |
| Layering and spatial depth | 10 | 7 | none | `d1vn_r1_pair_player30_cut2.jpg` +0.126 .. +0.33 | same sheet | Dark partners in front of and behind the light, three scales in the hit cells, darker share 43 % against 52 %. After +0.3 s ours is a thin line and sparks where CHARA has smoke and glyph residue. |
| Colour composition and lighting | 10 | 7 | NO HOT CORES not raised; white-hot at 18 studs not cleared | pair table; `d1vn_r1_pair_player30_cut2_slow.jpg` against the bare pass | same | Net gain -0.1 (was +5.3; CHARA -4.7), contrast 3.06 (was 1.99; CHARA 3.55), the violet floor patch is nearly gone at 30 studs. Light backdrop not shot again; cut 1's held line still reads as a lilac-white beam (`d1vo_r1_pair_player30_cut1.jpg` +0.18 .. +0.27). |
| Technical functionality and optimisation | 10 | 6 | Robustness not run on rev 6 | compile sweep 17 modules, 0 failed; build lists 10 templates | | Rev 6 builds and plays on the hit path with one and two contacts (prewarm run). Stress, cancel, recast, quality 1 and the particle estimate were NOT repeated after the change; the finisher's contact has more particles than rev 5 (fan 28 + 9 ink instead of 19 + 2). |

- **Subtotal:** 67 / 100.
- **Line-up gate (70):** in force (the only line-up shows ours as the odd one out; the revised build has none). The
  total is below it in any case.
- **Pass:** no. The target of 90 was not reached and the round is not finished.

### Where the references are still better (after rev 6)

- CHARA changes more per frame (motion 5.2 to 5.7 against 3.75 to 4.5) and keeps half of its changed pixels darker
  than the scene; ours 33 to 43 %.
- CHARA has no white at all; ours still has a lilac-white crescent edge on the swing and a pink-white core at the
  contact at 18 studs.
- CHARA's follow-through (grey pixel smoke, glyphs, embers) fills the 0.3 to 0.6 s after the hit; ours is a line
  and sparks.
- TRAIL-5 and CHARA read on the light backdrop as ink shapes; ours has not been shot on it after the change.

### What to do next (in this order, each with the pair shot of the same cameras)

1. Re-shoot rev 6 at 18 studs (both cuts) and the final line-up when the PC has memory again. Tools and raw logs:
   `captures/demos/DEMO-SLASH/_tools_d1v/` (`d1v_helper.luau` is also in the reference place as
   `ReplicatedStorage.D1vRefs.Helper`).
2. Round 2, on evidence already on disk: shorten the speed lines so their tips end at the reach marker; take the
   remaining white out of the contact core and the crescent edge at 18 studs; cut 1's held line thinner or more
   broken; then the miss crescent on the bright sky, two targets (the lite contact is built but not filmed), the
   side view with `crescent_shell`, the rend at 30 studs.
3. Robustness on the final build with a same-session baseline.
4. Another rig and the lower end of the cleave line (see `DemoSlash.md` 12).

## Lead review of Phase B, part 1 (2026-12-05, about 04:45)

Looked at large: `d1vl_lineup_v1_before.jpg`, `d1vn_r1_pair_player30_cut2_slow.jpg`.

- **67 stands.** On the first line-up the lead agrees with the builder: rev 5 was the odd one out (bleached floor,
  solid white core, a soft mass where CHARA and the trail are inked shapes).
- **Rev 6 at 30 studs** is in the family now: violet needles with ink lines, the floor left alone. Three things
  remain in that sheet: the straight speed lines overshoot (at +0.18 to +0.25 s the finisher is two to three times
  as wide as CHARA's whole burst), a white crescent at +0.08 to +0.10 s, and after +0.3 s a line and sparks where
  CHARA has smoke, marks and embers.
- **Why the round stopped:** a Studio process that is not part of this job held 41 GB; it was still there at 04:38 and
  gone at the next check a few minutes later, and memory is back (14 GB RAM free). The "covered window renders one frame in 3 s" effect was memory, not
  the covering: the Claude app covered every Studio window all night and recordings were fine before 04:15.
- **Part 2** was launched between 04:40 and 04:45 with a fresh agent (brief section "Added 2026-12-05, 04:45").

---

# Scorecard: DEMO-SLASH (Violet Rend), round 5, Phase A (final build d1ul to d1un)

Rubric: `evaluation/rubric.md`. **Every score in this round is provisional.** Phase A was done in the demo place:
the comparisons are still pair boards, our frames from one recording beside cells of CHARA's evidence sheets from
another recording (`testing/phase_board.py`), at the same framing and distance. No pair shot in one recording, no
`pair_metrics.py`, no line-up exists yet (rubric rule 5a). So no criterion is placed above the middle band (at most
75 % of its weight), whatever the boards show, and the total cannot count as a pass. The round-4 score below (91 by
the builder, 90 by the lead) is void: it was given from sheets of the effect alone, with sideways strip textures
(brief `demo1_slash_rev5.md`).

- Package revision: VFXKit as installed from runtime asset 78147062732539 on 2026-12-05. `Demo.REV = 5`.
- Primary comparison reference: CHARA-SLASH2 and CHARA-SLASH1 (`skill/evidence/ref/CHARA-SLASH2/b1_close_slow.jpg`,
  `skill/evidence/ref/CHARA-SLASH1/b1_close_slow.jpg`), secondary CHARA-COMBO
  (`skill/evidence/ref/CHARA-COMBO/s05_L5_all_layers_1x.jpg`); reconstructed previews.
- Our batches: d1ul, d1um, d1un (final build); d1ua, d1ub (round-4 build, before); d1uc to d1uk (revisions). Place
  lighting, quality 3, 1x unless the sheet name says slow or quality. Sheets in `captures/demos/DEMO-SLASH/`.
- Details, layer table and numbers: `examples/DemoSlash.md`.

| Criterion | Weight | Score (provisional) | Cap applied | Our evidence | Reference evidence | Observation that justifies the score |
|---|---:|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 9 | Phase A: middle band at most. Use: the contact group would pass onto another blade unchanged (swap test only partly passed): max 9 | `d1ul_board_three_way_close18_cut2.jpg`; `d1ul_final_player_20_cut2.jpg`; difference table in `DemoSlash.md` 0.5 (4 of 5 axes) | right columns of the boards | Now light in the CHARA family instead of ink cut-outs; a cleave along the blade's own line with a held line. The motif (the rend) is a small slit and pop that does not read as a tear at 30 studs; the colour script is CHARA's in violet. |
| Shape language and silhouette | 10 | 6 | Phase A. Use: the lower end of each cleave line is under the floor and was not checked against a marker: top band withheld | `d1ul_final_markers_player_30_both_cuts.jpg`; `d1un_final_enemy_40_cut2.jpg`; `d1um_final_three_casters_q2_wide_60_both_cuts.jpg`; `d1un_final_side_40_cut2.jpg` | `skill/evidence/ref/CHARA-COMBO/s01_wide_slow_0_25x.jpg` (rubric's example) | One diagonal line with a fan at the target from behind (20, 30), from the front (40) and at 60; its bright end sits on the marker. From the side it is a narrow upright spray. |
| Motion and animation quality | 15 | 10 | Phase A | `d1ul_final_close_18_slow_cue2.jpg`; `d1ud_v2_top_primary_slow_cue1.jpg`; `d1ug_after_iso_blade_trails_d8_cue1.jpg` | `skill/evidence/ref/CHARA-SLASH2/b1_close_slow.jpg` | Crescents sweep with the blade, streaks run along the line and slow under drag, the fan separates into long and short, sparks blink. Less variety than CHARA (no flipbook splatter, no smoke). |
| Timing and impact | 15 | 10 | Phase A | `d1ul_final_close_18_slow_cue1.jpg` (nothing at +0.052, burst at +0.060; cue +0.053); `_cue2.jpg` (+0.069 / +0.077; cue +0.070); `d1ul_final_player_20_cut1.jpg` | `b1_close_slow.jpg` first cells | First visible within one slow cell (0.008 s) of the cue on both cuts; a 3-frame flash; cut 1 cleared 0.44 s after its cue, before cue 2. The snap of the rend comes as a late second pop, not as a clear beat. |
| Texture and mesh quality | 15 | 10 | Phase A | `d1ul_board_close18_cut1_vs_CHARA1.jpg`; `d1ug_after_iso_cut_line_beams_d8_cue2.jpg`; `d1ug_after_iso_arc_beams_d6_cue2.jpg` | board right columns | Every visible layer is a catalogue texture (ids in `DemoSlash.md` 3), strips flow along Beams and Trails. Our streaks are softer and broader than CHARA's needles; no mesh is used. |
| Layering and spatial depth | 10 | 6 | Phase A | `d1ul_board_close18_cut2_vs_CHARA2.jpg` +0.18; `d1ul_board_study11_cut1_vs_COMBO.jpg` +0.2, +0.4 | same boards | Three scales in the hit cells (line and fan, streaks and dashes, sparks and glints), dark partners behind the light. At +0.2 s and later cut 1 is nearly empty where CHARA-COMBO still fills the frame with residue. |
| Colour composition and lighting | 10 | 6 | Phase A | `d1ul_board_close18_cut2_vs_CHARA2.jpg`; `d1un_final_close_18_cut2_dark.jpg`, `_light.jpg` | same board | Saturated violet bodies, white limited to the line core, the crescent edge and a short flash; holds on light and dark. White-hot share of the cell 1.6 / 0.4 / 1.5 / 0.4 % against CHARA's 0.00 % in all four; the PointLight tints the floor. |
| Technical functionality and optimisation | 10 | 7 | Phase A | `DemoSlash.md` 7; `d1um_final_*` | CHARA 77 particles per hit | Hit and miss paths: 0 leaked, nothing left enabled, pools empty after 20 overlapping casts, hard / soft cancel clean, quality 1 reads, several casters at once. A finisher hit is 159 particles at quality 3 (114 at 2); two contacts close together stack to a white patch; session capped at 60 fps. |

- **Provisional subtotal:** 64 / 100. Every criterion has a sheet; none may be read as final.
- **Line-up gate (70):** not run. The total is below it in any case.
- **Pass:** no. Pending Phase B.

## Required checks

| Check | Result | Evidence |
|---|---|---|
| First visible within 0.033 s of the cue | pass | `d1ul_final_close_18_slow_cue1.jpg`, `d1ul_final_close_18_slow_cue2.jpg` |
| Silhouette readable from two gameplay views and distances | pass | `d1ul_final_player_20_cut2.jpg`, `d1un_final_enemy_40_cut2.jpg`, `d1um_final_three_casters_q2_wide_60_both_cuts.jpg` |
| Readable on light and dark backdrops | pass | `d1un_final_close_18_cut2_dark.jpg`, `d1un_final_close_18_cut2_light.jpg` |
| All assets resolve | pass | every layer seen on a sheet (isolation sheets `d1ug_after_iso_*`, final sheets); catalogue ids only |
| Cleanup | pass | stress and cancel output, `DemoSlash.md` 7 |
| Repeat / overlap / cancel / quality 1 survive, hit and miss | pass | `d1um_final_recast_x4_every_0_3.jpg`, `d1um_final_*cancel*`, `d1um_final_quality_1_*` |
| Prohibited shortcuts: none | pass | hand-keyed clip (unchanged), no generated or catalogue animation, no text on models, no banned texture id |
| Pair shot, pair metrics, line-up (rule 5a) | **not done** | Phase B |
| Fit to use | pass with two "not verified" rows | block below |

## Fit to use

Stated use: a sword ability on a 6 s cooldown, two wide cleaves that hit along their cut line (12 and 17 studs to
each side), seen from behind the caster at 15 to 25 studs and by enemies at 30 to 60, several casters at once, each
cut hitting or missing on its own.

| Check | Result | Evidence | Note |
|---|---|---|---|
| Use card filled, every answer has a consequence | pass | `DemoSlash.md` 0.1 | |
| Real cadence | pass | `d1um_final_cadence_two_casts_6_s_apart.jpg` | Second cast reads like the first. The recording ended after the second cast's cuts; its clear-out is from the live count. |
| Real camera | pass | `d1ul_final_player_20_cut1.jpg`, `d1ul_final_player_20_cut2.jpg`, `d1un_final_player_30_cut2_hit.jpg` | Round-4 open point (cut 1 thin at +0.1 s): not thin from here. |
| Second reader (enemy) | pass | `d1un_final_enemy_40_cut1.jpg`, `d1un_final_enemy_40_cut2.jpg`; side: `d1un_final_side_40_cut2.jpg` | From the side the reach is hard to judge. |
| Honest extent (marker pass) | pass for the upward end; **not verified** for the lower end | `d1ul_final_markers_player_30_both_cuts.jpg`, `d1ul_final_markers_side_40_both_cuts.jpg` | The lower post is under the floor on both cuts. |
| Reactions filmed in both states and told apart at gameplay distance | pass | `d1un_reaction_board_cut1_player30.jpg`, `d1un_reaction_board_cut2_player30.jpg` | Hit: flash, fan, floor light; miss: a line (cut 1) or a crescent and a line (cut 2). |
| Swap test | partly | `DemoSlash.md` 0.5 | Swing and hold are tied to this blade arc and reach; the contact group is not. Cap applied to criterion 1. |
| Clear time shorter than the time to the next action | pass | `d1ul_final_player_20_cut1.jpg` (+0.527 empty, cue 2 at +0.75); cadence sheet | |
| Round-4 build, cut 1, from the real camera (the "before") | **not verified** | `d1ub_before_player_20_cut1.jpg` shows no cut-1 effect | Faulty recording, cause not found. |

## Where the reference is still better

1. No white area: CHARA 0.00 % white-hot in every phase, ours 0.4 to 1.6 % on cut 2 (a small solid core for two
   slow cells, a white crescent edge).
2. Streaks: thinner, more jagged, crisper, with dark dashes between them; ours softer, more of a magenta mass at
   +0.06 s.
3. The figure stays fully readable through CHARA's burst; our swing line crosses the target.
4. Residue at +0.2 to +0.6 s (CHARA-COMBO): smoke, glowing chips, pieces across the frame; our cut 1 is cleared.
5. CHARA leaves the floor alone; our light tints it.

## What to revise next

1. Contact: drop the solid flare for a thinner hot shape, thin the fan's streaks (smaller size, higher count,
   stronger squash) and add a few dark dashes; re-measure white-hot in the Phase B pair shot.
2. A lighter contact variant for second and later targets.
3. The rend: make the tear a shape that reads at 30 studs, or cut it and spend the particles on residue at the
   finisher.
4. PointLight: smaller range or lower peak, judged against a bare frame in the pair shot.
5. Side view: try `crescent_shell` for the edge-on read and film it edge-on.

## Answers to the lead's notes during the round

- Note on v1 (white-out; thin cut in the 0.15 to 0.30 s window): the white-out was taken down in three steps
  (`d1ue`, `d1uf`, `d1uh` boards; 7.5 / 9.4 / 4.8 / 3.7 % to 1.6 / 0.4 / 1.5 / 0.4 %); the window got its own
  group (`Cut<i>Hold`: ragged and streak bands, a second wave of streaks, speed lines, sparks, flecks, glints).
- Note on v3 (value): the same board again is `d1ul_board_close18_cut2_vs_CHARA2.jpg` (and
  `d1ul_board_three_way_close18_cut2.jpg` with round 4 above it). The target is readable through the effect by
  +0.06 s; the body is saturated violet. The numbers are still-board stand-ins for `white_hot`, not pair metrics.

## Lead review of round 5, Phase A (2026-12-05, 02:56)

Looked at: `d1ul_board_three_way_close18_cut2.jpg` (round 4 above, round 5 below, CHARA-SLASH2 beside each) and
`d1un_reaction_board_cut2_player30.jpg` (hit beside miss from the player camera at 30 studs). Not looked at by the
lead: the other 40 or so sheets of the round.

- **The provisional 64 stands.** I do not move any row. The builder's caps are the right ones for stills from two
  recordings.
- **What the board shows.** Round 4 is what the client would reject on sight: black jagged cut-outs with a violet
  outline, darker than the sky behind them. Round 5 is light: a saturated violet-magenta line and fan with a thin
  white core, glints, sparks, a short flash. It now sits in the same family as CHARA-SLASH2 in every one of the four
  cells. That is the change the reference-language rule asked for and it is the main result of the round.
- **Where CHARA is still better, as I see it on that board** (agreeing with the builder's list): CHARA's streaks
  are needles with dark dashes between them and ours are broader and softer, so our contact cell is a magenta mass
  with a white middle where CHARA's is a fan you can count; our line crosses the target and hides part of the
  figure for two cells; the floor under ours is tinted violet over a wide patch and CHARA's is untouched.
- **Reaction.** Hit and miss are told apart at 30 studs without effort: the hit has a flash, a fan, floor light and
  residue at +0.4 s; the miss is a white crescent and a thin line and is empty at +0.4 s. The miss is the weaker
  picture: its crescent is almost pure white on the bright sky.
- **Not shown, so not credited:** the lower end of each cleave line against a marker; another rig; a clean-place
  install; cut 1 of round 4 from the real camera (the "before" recording was faulty); the side view with a shell
  mesh.
- **Phase B** (reference place, when the orb round leaves it): pair shots in one recording next to CHARA-SLASH1 and
  CHARA-SLASH2 and one more slash-like reference, `pair_metrics.py`, the line-up board for the client. Before it, one
  short pass on the builder's items 1 and 4 ("What to revise next": thinner fan with dark dashes, no solid flare;
  a smaller light), because both will be flagged by the pair numbers as they stand. Our finisher is 34 studs wide
  by design and CHARA's burst about 10: say so beside any SMALL or SHORT flag.


---

# Round 4 scorecard (void since 2026-12-05, kept for the record)

Rubric: `evaluation/rubric.md`. Each score rests only on the cited sheets, read next to the reference sheets. Caps
are applied before the score. Sheets are in `captures/demos/DEMO-SLASH/`; key-frame boards (ours left, CHARA right,
same camera distance, rows = contact, +0.1 s, +0.4 s) were built from the compact videos by a script, not by opening
the reference place. Pose stills are exact-time screen captures (speed 0.02, `DemoSlash.md` section 5).

- Package revision: SKILL v0; VFXKit as installed from runtime asset 78147062732539 on 2026-12-04. `Demo.REV = 4`.
- Primary comparison reference: CHARA-SLASH1 / SLASH2 (`b1`) and CHARA-COMBO (`s05`), reconstructed preview.
- Our final batches: d1te (study 11 light, close 18, close slow cue 1 / 2, player 30, wide 60), d1tf (study 11 dark,
  close 18 dark, wide 120, top 30, side 30, low 20), d1tg (overlap x4, hard cancel, quality 1 and 2), pose stills
  `d1te_iso_*` and `d1te_pose_*`. Before set: d1ta (the round-3 build with the same cameras). Passes: d1tc, d1td.
- Round 3 score: 87.

| Criterion | Weight | Score | Cap applied | Our evidence (sheet, cell) | Reference evidence | Observation that justifies the score |
|---|---|---:|---|---|---|---|
| Artistic direction and visual identity | 15 | 14 | none | `d1te_board_close18_cut2.jpg` +0.1; `d1tf_board_study11_dark_cut2.jpg`; before `d1ta_board_close18_cut2.jpg` | board right columns (`b1`, `s05`) | +0.1 s now has a dense violet fan of thin streaks on both sides of the contact with the white crescent through it (round 3: band plus a hoop). +0.4 s has bright crystals and twinkles. Not top: in the study view on cut 1 CHARA's fan is still clearly denser (`d1te_board_study11_cut1.jpg` middle row). |
| Shape language and silhouette | 10 | 9 | none | `d1te_pose_player30_cut2_p004.jpg`; `d1te_board_close18_cut2.jpg` +0.1; `d1te_close_slow_cue2.jpg` 0.071 / 0.238 | `b1_close` | The cut-2 crescent (1.45R, tilted -40 deg) now reads at contact from the close view and as an arc beside the caster from the player view (round 3: hidden behind the target / torso). Not top: from the player view it is the dark-rimmed lower part of the arc, not the full sweep. |
| Motion and animation quality | 15 | 13 | none | `d1te_close_slow_cue2.jpg` 0.171-0.812; `d1te_iso_spray_study11_cut1_p009.jpg` | `s04` slow | Streaks separate into long and short under drag; crystals are thrown along the cut and up, arc down with gravity and tumble; twinkles blink. SpinEase outCubic on the crescents. Not top: the eased sweep was not measured frame by frame. |
| Timing and impact | 15 | 14 | none (first visible within 0.033 s) | `d1te_close_slow_cue2.jpg` arc 0.071, star 0.096, spray to about 0.25, crystals to 0.812 | `b1` star 0.022-0.039 | First visible within one frame; spray peaks a frame or two after contact and is gone by about +0.25 s; follow-through carries the frame to +0.8 s. Unchanged weakness: the star is one frame later than CHARA's. |
| Texture and mesh quality | 15 | 14 | none | `d1te_iso_spray_study11_cut1_p009.jpg`; `d1te_iso_follow_study11_cut1_p040.jpg` | `b1_close_peak` | Two new own textures read well: multi-streak cells (one static variant per particle) and lilac-white crystals with a violet edge and an ink outline that read on light and dark (`d1tf_board_study11_dark_cut2.jpg` +0.4). Not top: the third new texture (torn shock ring) was not seen as a separate shape in any sheet. |
| Layering and spatial depth | 10 | 9 | none | `d1tf_board_close18_dark_cut2.jpg`; `d1te_pose_wide60_cut2_p040.jpg`; `d1tf_low_20.jpg`, `d1tf_side_30.jpg` | `s05` | Spray behind the band, star in front, crystals in front of the target, ink shards as the dark partner. About 8 pieces read at 60 studs (round 3: specks). Not top: in the study view the band and target hide much of the cut-1 spray. |
| Colour composition and lighting | 10 | 9 | none (holds on light and dark) | `d1te_board_study11_cut1.jpg`; `d1tf_board_study11_dark_cut2.jpg` | `s05` light / dark | Violet dominant, white only in cores and twinkles, lilac crystals with ink outlines hold on the light floor. Not top: even with lilac held to 0.4 of the life, most spray reads one violet by +0.09 s (`d1te_iso_spray_*`), less value range than CHARA's white-cored fan. |
| Technical functionality and optimisation | 10 | 9 | none (no leaks, nothing left enabled) | `DemoSlash.md` section 8; `d1tg_overlap_x4_wide_40.jpg`; `d1tg_hard_cancel_0_6.jpg`; `d1tg_quality_1.jpg` | CHARA 77 particles per hit | Burst 74 / 77 at quality 3 (30 / 30 at quality 1). 20 overlapping Cut1+Cut2: 0 leaked, nothing left enabled, activeMeshes 0, p95 17.85 ms against an 18.19 ms baseline. Not top: this session was capped at 60 fps, so the round-3 headroom (240 fps) was not re-measured; Edit-mode build still needed. |

- **Verified subtotal:** 91 / 100. Every criterion is scored.
- **Unscored:** none.
- **Pass (90+):** by points yes. The lead's extra condition ("the reference no longer clearly better in any phase")
  is NOT met in one cell: study view, cut 1, +0.1 s.

## Required checks

| Check | Result | Evidence |
|---|---|---|
| First visible within 0.033 s of the cue | pass | `d1te_close_slow_cue2.jpg` 0.071 against cue 0.070; `d1te_close_slow_cue1.jpg` |
| Silhouette readable from two gameplay views and distances | pass | `d1te_pose_player30_cut2_p004.jpg`, `d1te_pose_wide60_cut2_p040.jpg`, `d1tf_top_30.jpg` |
| Readable on light and dark backdrops | pass | `d1te_board_study11_cut1.jpg`, `d1tf_board_study11_dark_cut1.jpg` / `_cut2.jpg` |
| All assets resolve | pass, with one open | streak and crystal visible in `d1te_iso_*`; the shock ring was not identified on any sheet |
| Cleanup (`activeMeshes` 0, `VFXKit_Live` empty, nothing left enabled) | pass | stress output, `DemoSlash.md` section 8 |
| Repeat / overlap / cancel / quality 1 survive | pass | `d1tg_overlap_x4_wide_40.jpg`, `d1tg_hard_cancel_0_6.jpg`, `d1tg_quality_1.jpg` |
| Prohibited shortcuts: none | pass | hand-keyed clip, no generated or catalogue animation, no text on models |

## Where the reference is still better

1. **Study view, cut 1, +0.1 s:** CHARA's fan is a wide horizontal mass with white cores; ours is thinner and partly
   hidden by the target and the dark band (`d1te_board_study11_cut1.jpg`).
2. **Contact timing:** CHARA's star is at its first frames; ours one frame later by design.
3. **120 studs:** our follow-through is a small cluster (`d1te_pose_wide120_cut2_p040.jpg`).

## What to revise next

1. Cut-1 spray in the study view: more streaks in front of the target (a carrier offset toward the camera side of the
   cut, or a white-cored streak variant) and a narrower ink band during +0.05-0.15 s: Art +1, Colour +1.
2. Make the shock ring readable or drop it to save the slot (check with an isolated slow pass first).
3. Measure SpinEase against a linear take (pose stills at fixed times).

## Lead review of REV 4 (2026-12-05)

Reviewed on `captures/demos/DEMO-SLASH/d1te_board_close18_cut2.jpg` and `d1te_board_study11_cut1.jpg` against the
reference rows of the same boards.

- Close view, cut 2: at contact, +0.1 s and +0.4 s ours holds up next to the reference in every row (band, torn star,
  two-sided streak fan, white crescent, lilac crystals).
- Study view, cut 1: contact holds up. At +0.1 s the reference still fills the frame with a denser fan, and at +0.4 s
  it spreads more bright pieces across the frame (about 8 against our 3 to 4).
- Lead's score: **90 / 100**. One point below the builder's 91: Art direction 13 instead of 14, because of the study
  view at +0.1 s. The rule "the reference is no longer clearly better in any phase" is met in the close and player
  views and **not met in the study view of cut 1 at +0.1 s**.
- Not verified by anyone: the torn shock ring as a visible shape; `SpinEase` timed against a linear take on this
  effect; a clean-place install (done later for all demos together).
