# Use and context: what the effect is for decides how it looks, reacts and plays

The reference library sets the **quality bar** and teaches construction. It does not tell you what your effect should
be. Two effects of the same category (two slashes, two explosions) made for different jobs should not look, react or
play alike. This guide turns the job into design decisions. Read it in step 1 (with the brief) and again in step 3
(before the direction card).

Tags: **R** = design rule of this package (reasoned from the brief's requirements; not a measurement). **A / O / E** =
authored / observed / estimated in the audit, as in `artistic-direction.md`. **D** = seen in one of our demos (sheet
named). Where a rule has no sheet behind it, it says so.

---

## 1. What the audit shows about use

The references were filmed outside their games, so their gameplay use is **not established**. What the audit does show
is that the same construction turns into a different effect when its job changes, and that effects fail when they
ignore their job:

| Observation | Tag | What it teaches |
|---|---|---|
| VOIDSTORM reuses LOVE's ring kit for another job (persistent instead of staged): ring 1.92x and laid flat, lifetimes x2.66, flipbook rate / 2.65, dark keys so the darkness becomes the shape, beams added for height (`references/studies/voidstorm_vs_love.md`) | A | The job (a burst that lands once / a field that stays) changed layout, speed, value structure and added parts. Same kit, different effect. |
| The MONARCH auras bury a 5-stud character under 17-19 stud arcs; KING (56 layers) reads worst of the auras (`evidence/ref/KING-AURA/b14_wide_steady.jpg`) | O | An aura's job is to dress its wearer. One that hides the wearer fails at its job however rich it is. |
| The ORB's grid beam funnel never shows at gameplay distance (`evidence/ref/ORB/s10_gameplay_distance_120.jpg`) | O | Parts that the real viewer never sees are cost without use. |
| CHARA's slash layers sit 4.4-4.76 studs in front of the root, at the blade's reach, and the body stays clear (`references/studies/chara_study.md`) | A | A melee effect lives where the hit happens and leaves the character readable. |
| Auras hold 400-900 live particles whatever their layer count (`references/studies/auras_cross_study.md`) | A | Something that is on screen all the time has a steady budget; richness comes from design, not from count. |
| ARZIE-BLUE is ARZIE-PURPLE with the hue turned (`references/studies/ice_arzie_study.md`) | A | A recolour is a variant for the same job, not a new effect. |

---

## 2. The use card (fill it before the direction card)

Eight questions. Every answer fixes something in the design; write the consequence next to the answer. A design
decision that no answer explains is decoration, and a use answer that changes nothing in the design was ignored.

| # | Question | It decides |
|---|---|---|
| 1 | **What does the player do with it?** One verb: cut, pierce, crush, detonate, launch, shield, mark, heal, charge, transform, travel, summon. | The mechanism and the primary silhouette (a cut is a line in a plane; a shield is a closed surface; a mark is a ground shape). |
| 2 | **How often does it fire, and can it overlap itself?** Basic attack every 0.3-0.8 s; ability every 5-20 s; ultimate once a fight; always on. | Screen time, frame share, how much it may hide, camera feel, particle budget, how loud the palette is (section 3). |
| 3 | **Who has to read it, and what must each learn?** Caster: "it came out, it hit / missed". Target and enemies: "where is the danger, and when". Allies: "is this ours, is it safe". Spectators: "something big happened there". | Which phase carries the information, and for whom: the warning belongs to the enemy's view, the pay-off to the caster's. |
| 4 | **From which camera and distance?** Third person behind the caster (about 12-25 studs), first person, top-down, across an arena (60-120 studs). | The plane and orientation of the primary shape, its frame share, what may cover the character (section 5). |
| 5 | **Where does it live?** On a moving body, fixed at a world point, travelling, on the target. | Locked or world-space particles, welds, trails, what happens when the anchor moves, dies or is removed. |
| 6 | **What is the gameplay shape?** Hit box, radius, range, travel speed, duration, the moment the hit counts. | The visible extents and the cue frame: the effect is **honest** about where and when it hits (section 4). |
| 7 | **What changes from one use to the next?** Hit or miss, charge level, power or rarity tier, radius, the surface it lands on, team, the wearer's movement or state, an interrupt. | The reactions the effect needs and its `play(opts)` inputs (section 6). |
| 8 | **What else is on screen?** Other players' effects, UI, the place's lighting and typical backdrops, the game's art style. | Value budget, restraint, quality tiers by distance, texture style (section 5). |

Write the answers into `templates/effect-brief.md` (sections 2 and 2b). Where the requester did not say, choose,
record the assumption, and design for it.

---

## 3. Frequency sets the weight (R)

How often the player sees an effect decides how much screen, time and attention it may take. Starting points, to be
checked on film; the anchors in the last column are the only measured values.

| Use | Fires | Screen time | Share of the frame at the gameplay view | Camera feel | May cover the character? | Audit anchor |
|---|---|---|---|---|---|---|
| Basic attack, combo hit | every 0.3-0.8 s | under about 0.5 s of bright content; residue may trail to 1 s | a line or arc at reach; brief | none, or a light shake on the final hit only | no | CHARA: 77 particles per hit (A); band crosses the frame at 11 studs for a few frames (E) |
| Ability | every 5-20 s | 1-2.5 s with a clear build and tail | 25-45 % of the frame width at its peak | one shake or FOV punch at the hit, caster's client only | for a few frames at the peak | LOVE: about 40 % of the frame width at 65 studs at the hit (E) |
| Ultimate | once a fight | several seconds, staged | may fill the frame at one peak | staged: build, hit, release | yes at the peak, never during the warning | none audited as an ultimate: "not established" |
| Always on (aura, held orb, status) | continuous | forever | 10-20 %; the wearer stays the subject | none | never | auras 400-900 live particles (A); R6-AURA about 15 % at 22 studs (E) |

Rules that follow:
1. **The more often it plays, the less it may take.** An effect seen 100 times a minute must stay pleasant on the
   100th time: short, at the action, no whiteout, no camera feel. Film it at its real cadence (section 7), not once.
2. **Rarity earns scale.** Staging, a dip before the hit, a whiteout, camera feel and a long tail belong to the rare
   effect. Giving them to a basic attack makes the rare effect feel ordinary and the common one tiring.
3. **Clear time fits the cooldown.** The screen is readable again before the player has to act again. For a combo:
   each hit's bright content ends before the next hit's cue.
4. **Always-on effects have no global beat** (unless the brief asks for one) and keep the wearer's face, weapon and
   silhouette readable (`testing/visual-review.md` section 4).
5. **A use constraint is solved inside the genre's look, never by taking the look away.** "Keep the wearer readable",
   "be honest about the hit area", "let attacks read over the aura" and "it plays often" decide where the light
   goes, how see-through it is and how long it lasts. They never decide that an aura stops wrapping the body, that a
   slash loses its streaks or that an explosion loses its mass. The first aura demo answered three such constraints
   by shrinking and moving the effect behind the back and using little; it kept its wearer perfectly readable and was
   rejected in one look as "nothing like the auras in the studio place" (lessons L60). The reference auras keep the
   body readable with additive, see-through layers at 385 to 870 live particles. After applying a constraint, put
   the result beside a reference of the genre: if it is now the odd one out, the constraint was solved the wrong way.

---

## 4. Honest shape and honest timing (R)

VFX in a game are information. The player uses them to decide where to stand and when to act.

1. **Extent = gameplay extent at the moment that counts.** A blast with a 20-stud damage radius shows a clear edge at
   20 studs on the hit frame (a ground ring, a shock front), not at 14 and not at 30. Check it against a marker: put
   a part or ring of the gameplay size in the stage for one pass.
   - **What counts as the edge:** the outermost shape a player would read as "it reached here": any dense or opaque
     mass, a whiteout sprite, a ring, a dome wall, a ground mark, and anything that keeps travelling outward as a body
     (a floor ring, a smoke front).
   - **What may pass the edge:** only what is clearly lighter and cannot be mistaken for the blast itself: thin
     speedlines and star spikes that last one or two frames, single sparks and chips, fine dust, a faint halo within
     about 15 % of the radius. A full-screen flash belongs to the camera of the player who should feel it
     (`Kit.flash`, caster's client), not to world sprites several radii wide.
   - **A light is not free.** A PointLight's pool on the floor reads as the area: range 45 on a 10.5-stud blast lit
     the floor to about 4 radii (D: explosion round 5, `captures/demos/DEMO-EXPLOSION/d2ua_radius_top_hit_from_0_95.jpg`;
     fixed with range 16, `d2uf_radius_top_hit_from_0_95.jpg`). Keep the range near 1.5 x the radius.
   - **Tolerance:** the edge sits within about 10 % of the gameplay radius on the hit frame (E, by eye on the sheet;
     the rubric caps Shape at 6 beyond that).
   - **Sizing sprites to the radius:** a particle's `Size` is its half-width, so a sprite's visible radius is
     Size x the texture's drawn fraction (`references/particle-systems.md`, Size curves). Round 4 of the explosion
     overreached 2.5x mainly because sizes were read as full widths. A very bright additive sprite reads wider than
     its alpha suggests: its faint skirt still shows white (D: `d2ue_readers_side_hit_from_0_8.jpg`, +0.264).
   - **Filming the marker pass:** camera feel off (`feel = false`: the caster's flash whites out the hit cell); judge
     the edge at floor level, because a top view draws sprites that sit high above the floor larger than they are
     (explosion round 6 saw about 15 % on its tall layers). The visible radius also depends on the emitter's shape:
     a Box emitter's corner reaches 0.71 x its width, so size a Box by its diagonal, not by its side.
   - **Before and after the hit too.** A warning ring that expands past the radius, or a tail that rolls along the
     floor far beyond it, tells the player the wrong area just as a too-large hit frame does. Height is free for a
     ground area: let it grow upward.
   - D: found on the explosion demo, round 4: the warning sat on the radius, the hit frame read about 2.5x the radius
     and the floor tail travelled several radii (`captures/demos/DEMO-EXPLOSION/d2tn_radius_10_5_vs_18_top.jpg`, cells
     1.114 to 2.915 against the cyan marker rings).
   - **Things that fly keep flying after the hit frame.** A fan of streaks that is inside the reach on the hit frame
     can be 5 to 8 studs past it three frames later (D: slash round 5,
     `captures/demos/DEMO-SLASH/d1uj_v5_markers_player_30_both_cuts.jpg`). Read the marker pass over the whole life
     of the fastest layer, not on one cell. What fixed it: emit from behind the contact so the flight ends at the
     edge, scale speeds with the reach, raise the drag (`d1ul_final_markers_player_30_both_cuts.jpg`).
   - **A line that goes under the floor.** A tilted cut line has half its length below a flat floor, so a marker at
     its lower end cannot be filmed and that end stays "not verified" on the scorecard (slash round 5). Ask what
     the game means by the reach (the line in the air, or its footprint on the ground) and mark that; if the answer
     is the footprint, the honest edge is a ground mark, not the line.
2. **The cue is the hit.** The first bright frame sits on the frame the gameplay counts the hit (within one frame,
   `references/animation-and-timing.md`). Anything earlier is anticipation and must look like anticipation.
3. **A warning is a promise.** If the effect telegraphs (a ground mark, a charge), the release lands where and when
   the warning said. The warning must be readable from the **target's** view, not only the caster's, for as long as
   the brief gives a player to react. If the cast is interrupted, the warning ends with its own fizzle; it never just
   vanishes and never stays without a release.
4. **Direction is information.** A cut reads left-to-right or right-to-left; a projectile reads where it is going
   from a still frame (lean, tail, streak direction); a pull reads inward and a push outward.
5. **Ownership is information.** Where teams exist, colour may carry the team, so it cannot also be the only thing
   that tells two abilities apart: identity sits in silhouette and motion (prohibited shortcut "distinguished only by
   colour").
6. **Never louder than its effect on the game.** A cosmetic emote does not look like a damaging blast; a small heal
   does not look like an ultimate.
7. **An effect with no gameplay shape promises none.** A state (an aura, a buff glow, a cosmetic) has no hit area, so
   the marker pass is "not relevant" on its scorecard. In exchange it must not look as if it had one: its ground
   motif stays near the body's footprint (about one to two studs past the feet), it has no travelling front, and its
   startup is not an outward shockwave a player could take for an attack. If the state does carry an area (a damage
   aura, a heal circle), it has a gameplay shape again and rule 1 applies to that ring.

---

## 5. Context: where it is seen (R, with demo evidence where named)

**Camera**
- Third person behind the caster: the caster's body sits between the camera and a forward effect. Put the primary
  shape at reach, wider or higher than the body, or in a plane the camera sees from above. Always film `player` and
  `back`, not only `front`.
- First person: sprites near the camera fill the screen. Keep near layers thin and short, avoid full-screen flashes,
  and put the mass further out.
- Top-down: vertical shapes collapse to dots. The ground plane carries the read (rings, marks, flat sweeps); height
  shows only as shadow, lean or a ground flash.
- Far (60-120 studs, across an arena): only the large tier and the value contrast survive. Fewer, larger, rimmed
  pieces hold better than many small ones (D: slash round 3, `captures/demos/DEMO-SLASH/d1sa_wide_60.jpg` against
  `d1sg_wide_60.jpg`).
- **What "readable from far" means for a worn state.** Two reads, and the rubric asks for both: (a) the state
  ("that player is powered up"), which a tint or a floor light can carry; (b) a shape a viewer could name or draw
  ("a tall flame behind the body, a crown over the head, a seal under the feet"). Details (single leaves, runes) are
  not expected at 60 studs. A light pool alone gives (a) without (b): the body reads as tinted, not as wearing
  something (D: aura round 1, `captures/demos/DEMO-AURA/d3d_full_wide_60.jpg`). The far shape comes from one or two
  pieces at body scale or larger (a mantle taller than the head, a footprint wider than the shoulders) with a dark
  partner, not from more brightness.

**Place and backdrop**
- Light floors and skies wash out bright additive layers: there the shape needs a dark partner and a saturated mid
  (D: gold going pale on a light floor, `captures/demos/DEMO-EXPLOSION/d2si_phase_board_wide_bg_light.jpg`). Dark
  places swallow ink shapes: there they need a lit rim (D: `captures/demos/DEMO-SLASH/d1rh_close_18_dark.jpg` against
  `d1sh_close_18_dark.jpg`). An effect for a dark dungeon and one for a bright beach are different value designs.
- Indoors: ceilings and walls clip tall columns and wide rings; design the height and radius for the smallest room.
- The place's lighting (Bloom, exposure, time of day) changes how additive layers bloom. All package evidence is on
  the Baseplate lighting; state the target lighting and film in it.

**Crowd**
- Design for the number of copies the game will really show. Ten players' basic attacks at once share one screen:
  each copy gets a small value budget (one top-value layer, short), and other players' copies can play at quality 1
  or 2 by distance (`references/performance.md`).
- Your own effect and an enemy's may need different playback: full detail and camera feel for the caster, a clearer
  warning and edge for the target.
- **Lights add up before particles do.** Four copies of a worn effect five studs apart stayed four readable bodies,
  but their floor lights merged into one green floor (D: aura round 1,
  `captures/demos/DEMO-AURA/d3f_4_wearers_wide_22.jpg`). Give a looping effect one small light at most, and decide who
  keeps it when copies stand close (the local player's copy, or the nearest few); let surfaces and particles, which
  do not add onto the floor, carry the others.

**Art style**
- The effect belongs to the game's world: a flat toon game wants inked, stepped shapes; a soft realistic one wants
  graded smoke and light. A reference in another style is still a quality bar for timing and layering, not a look to
  import.

---

## 6. Reactions: the effect answers the game

An effect that plays the same way whatever happened is a video. Give every effect at least one **reaction input**,
decided by the use card (question 7), exposed in `play(opts)`, documented, and filmed in both states.

| What varies | What should change | What stays (identity) | How to build it with the kit |
|---|---|---|---|
| **Hit or miss** | Miss: the swing or travel layers only, a short fade. Hit: add the contact group (flash, burst, residue on the target), hit-stop and shake. | The swing shape and palette | Two templates (swing, contact), spawned separately: the contact one at the hit point only when gameplay reports a hit. Camera feel (`Kit.shake`, `Kit.hitStop`) only on a hit, only on the caster's client. |
| **Charge or power level** | Each level adds **one new element** (level 2 a second ring, level 3 a pillar), plus more reach and a longer tail. Not only "bigger": levels must be told apart by shape at gameplay distance. | Motif, cue pattern | A base template plus one add-on template per level, spawned together at the same frame; `opts.scale` for counts; size variants as separate templates. (`Tier` is for quality levels, not for power levels.) |
| **Radius or range** | The honest edge (ground ring, shock front, mark) moves to the gameplay radius; mass and counts follow more slowly than the radius. | Proportions of the core | Build the template with the radius as a build parameter and cache one template per radius used; see the pooling note below. |
| **Surface and hit normal** | The impact lies on the surface it hit (floor splash, wall splash), debris leaves along the normal; material may pick the debris family (stone chips, sparks, water). | The burst's core | `Kit.projectile` gives `onHit(pos, normal, hitInstance)`: orient the impact with `CFrame.lookAt(pos, pos + normal)`. `hitInstance == nil` means the range ended: play a fizzle, not an impact. |
| **Wearer's movement** (auras, held effects, trails) | Idle: the body breathes close to the wearer. Moving: world-space layers stream behind, the ground layer stretches or thins. Airborne: the ground layer hides. Sprint or dash: a streak group switches on. | Core silhouette and palette | World-space emitters (`LockedToPart = false`) for the part that should trail, locked ones for the part that should stay; switch groups from the humanoid's speed or state; change `Rate` on the live loop rather than restarting it. |
| **State** (low health, stacks, enraged, cooldown ready) | One clear step per state: a layer appears, the rhythm speeds up, the value ladder shifts. | Everything else | Extra loop layers enabled by game code; keep the number of states small enough to tell apart. |
| **Team or owner** | Hue family only. | Silhouette, motion, timing | `Kit.retint` with `Kit.hueShift` on a team template built once. |
| **Interrupt or cancel** | The anticipation collapses with its own short fizzle. | | `handle:Cancel()` (soft) and a small fizzle template; never leave a warning without a release (section 4). |
| **Viewer** (caster or someone else) | Camera feel and full detail for the caster; quality by distance for others. | The read | `opts.quality`; camera feel only where the brief says. |

Rules:
1. **At least one reaction per effect**, more for anything the player aims or charges. If the brief names a variable
   (radius, charge, hit / miss), it is a reaction input, not a constant.
2. **A reaction changes shape or structure, not only brightness or size.** If the two states cannot be told apart in
   a 1x sheet at gameplay distance, the reaction does not exist for the player.
3. **Reactions never decide gameplay.** Game code tells the effect what happened; the effect only shows it.
4. **Film every reaction**: the same view and distance, state A next to state B (a "reaction board": two recordings in
   `testing/phase_board.py`, or two sheets side by side). List the pair in the handoff.
5. **Several targets are a reaction too.** A contact group tuned for one target, spawned on two targets 7 studs
   apart, added up to one white-pink patch for about 0.1 s (D: slash round 5,
   `captures/demos/DEMO-SLASH/d1um_final_two_targets_hit_cut2.jpg`). If the ability can hit more than one target,
   film two and three hits close together, and give the second and later contacts a lighter variant (no flash, no
   glow, no light; or quality 1). The demo did not build that variant.

Pooling note (from the kit source, not filmed): `Kit.rescale`, `Kit.retime` and `Kit.retint` change the instance they
are given. A pooled clone that was resized goes back to the pool resized, and the template's cached plan is
invalidated. For per-use variation, prefer one built template per variant (per level, per radius step, per team) over
changing clones at play time; if a clone must be changed, give it its own template key.

Radius note (D: explosion demo, round 4, `opts.radius`, one cached template per radius;
`captures/demos/DEMO-EXPLOSION/d2tn_radius_10_5_vs_18_top.jpg`):
- `Kit.rescale` scales particle sizes, speeds, beams, lights, attachment offsets and mesh elements. It does **not**
  move or resize carrier parts: scale their positions and sizes around the effect's origin yourself.
- `Kit.rescale` leaves `ZOffset` alone (explosion round 7). A stack that is ordered with ZOffset steps of 0.2 to
  2.6 studs at radius 10.5 is ordered differently at radius 18, where the sprites are larger and overlap more:
  multiply every ZOffset by the radius factor when you build the scaled template.
- Counts have no helper. Decide them in the build: layers that sit on the edge (rings of sprites, tongues, spikes)
  grow about with the radius; layers that fill the area grow more slowly than the area; the core does not grow.
  The demo kept every count the same, so its larger blast is sparser; say which you chose.

---

## 6b. Same category, different jobs (R)

The category guides (`categories/*.md`) teach the mechanism. The job picks the version. None of these rows was
filmed as a set; they are design rules to start from.

| Category | Job | What the job changes |
|---|---|---|
| Slash | Basic combo hit | Shortest and lightest: arc at reach, a few frames, tiny residue, no camera feel. Must chain: each hit clears before the next. |
| | Finisher | Earns a hold: dip, bigger arc, a held line or pose frame, hit-stop, one shake, longer tail. |
| | Wide cleave (hits along a line or arc) | The line or arc **is** the hit area: its length matches the gameplay width, and it shows even when nothing was hit. |
| | Ranged wave | The cut leaves the blade and travels: treat it as a projectile with a slash silhouette (lean, tail, an impact of its own). |
| Explosion | Instant blast on impact | No build: the cue is the contact frame; the edge marks the radius; clears fast. |
| | Telegraphed, delayed blast | The warning is half the effect: a ground shape of the true radius that fills or tightens with a readable rhythm, then the release exactly on it. |
| | Nova around the caster | Leaves the caster readable in the middle; the edge travels outward and its position at each moment is the hit front. |
| | Environmental hazard | Repeats forever: muted, rhythmic, cheap; the warning matters more than the blast. |
| Aura | Cosmetic | Decorates: the quietest, never over the face or weapon, no gameplay-looking signals. |
| | Timed buff or debuff | Tells state: a clear entry, a steady body, a visible "about to end" change, an exit. |
| | Stance or mode | Tells which mode at a glance from behind: one strong motif per mode, differing by shape, not only hue. |
| | Boss presence | May be large and dark, but still leaves the telegraphs of the boss's attacks the brightest thing on screen. |
| Orb | Held or charged in the hand | Small, near the camera, must not hide the aim point; charge reads by structure. |
| | Objective or world object | Read from far and from all sides; state (owner, progress) by shape; calm enough to fight next to. |
| | Summoned turret or minion | Shows where it will act next (facing, a wind-up). |
| Projectile | Rapid shots | Tiny, cheap, direction from one streak; the impact is a few frames. |
| | Aimed skill shot | Readable head-on by the target in time to dodge; clear nose, honest width; the impact shows what it did (root, slow, burn) for as long as it lasts. |
| | Homing or lobbed | The path is the read: an arc, a ground marker at the landing point. |
| Ultimate | Centred on the caster | Staged; the caster is the subject; others see the build as a warning. |
| | Arena-wide | The safe and unsafe areas are the read; spectacle sits where it does not hide them. |

---

## 7. Checking fit to use (what to film and what to ask)

Add these to the pass list of `testing/capture-workflow.md`. They are part of `testing/visual-review.md`
(section 2b) and of the scorecard's required checks.

| Check | How | Pass when |
|---|---|---|
| **Real cadence** | Play it the way the game will: a basic attack 5 times at its cooldown, a combo as a combo, an aura for 10 s on a walking rig (`repeatN`, or a loop in the spec's `play`). | The last repeat reads as well as the first; the character is still readable; nothing piles into a white mass. |
| **Real camera** | The camera from the use card (question 4), on the place lighting. | The read statement holds from that camera. |
| **Other reader** | The view of the second reader from question 3 (target's view of a warning, an ally's side view). | That reader learns what the card says they must learn, in time. |
| **Honest extent** | One pass with a marker of the gameplay shape (ring or part) in the stage. Write "not relevant" only when the use card's gameplay shape is "none" (section 4, rule 7), and then name what keeps the effect from looking like an area. | The effect's edge sits on the marker at the hit frame (within about 10 %, by eye on the sheet: E). |
| **Reaction board** | Each reaction input, state A and state B, same view. | Someone shown the two cells can say which state is which. |
| **Swap test** | Ask: could this effect be moved, unchanged, onto a different ability, weapon or character and fit as well? | No. If yes, the look was not designed for its use; go back to the use card. |
| **Clear time** | Read the time of the last bright cell on the 1x sheet. | It is shorter than the time until the player must act again (cooldown, next combo cue). |

A fit check without a sheet is "not verified", like every other check.

---

## 8. Originality comes from the use

Step 3 asks for a direction that differs from the nearest reference on at least 3 of 5 axes: composition, motion,
timing, reactions, colour script (`references/artistic-direction.md` section 7). The dependable way to get there is
not to look for differences but to design from the use card: a different job, wielder, weapon, camera and place lead
to a different composition, motion and timing by themselves.

**What must not differ is the rendering language.** The references are the look as well as the bar: light, not
objects; white-hot cores with the hue in the falloff; three scales; constant restarts. Originality never means a
different, cheaper look. So the references are used twice:

1. **Before building, as materials.** The place's textures are the first choice for every layer a viewer looks at,
   and each layer starts from a reference layer's real numbers (`references/reference-textures.md`,
   `references/layers/<KEY>.md`), recorded in the layer table. No more than about a third of the layers come from
   any single reference effect. Textures and numbers are materials; a reference's **signature shape** is not. In the
   aura rebuild R6-AURA's tilted diamond ring, recoloured green, read at once as "R6 in green" and was replaced by
   an orbit of our own design (three beam crescents).
2. **After building, as the judge.** Is mine as good, phase by phase, in the same shot (pair shot, pair metrics,
   line-up: `testing/visual-review.md` section 1b)? Which construction rule solves the weakness I see (dark partner,
   lifetime order, cue frame, depth ladder)?

What is made for this effect's job: the composition, the motif as a shape of light, the timing structure, the colour
script and the reactions.

---

## 9. Worked examples (the package demos)

Each demo's `.md` has a "Use and context" section with its use card, its reaction inputs and the sheets that show
them. Read the one nearest to your brief before you design, as an example of the method, not as a look to repeat.

| Demo | Use it was designed for | What the use decided | Reaction inputs | Where |
|---|---|---|---|---|
| DEMO-EXPLOSION (Solar Bloom) | A slow, telegraphed area ultimate, once a fight, cast at a ground point. The 1.0 s charge is the dodge window; everything inside radius R on the burst is hit, one step outside is safe | Every dense layer ends on R in every phase; the warning is ground + rhythm (a disc at R for the whole charge, three growing pulses, a dark pinch as the last call); the full-screen white is a camera flash for the caster, not a world sprite; mass was won back upward, not outward | `radius` (the same build at 6, 10.5 and 18), interrupted charge (a fizzle, no burst), `feel` on or off, quality | `examples/DemoExplosion.md`, "Use and context" |
| DEMO-AURA, first version (Verdant Crown): **rejected, kept as the counter-example** | An awakened form worn up to 45 s while a meter drains, at most every 90 s; up to four wearers; others must pick the wearer out at 30 to 60 studs, the wearer plays through it from 10 studs behind | The use card and the reaction inputs were sound. The look was not: the constraints were answered by moving the mass behind the body, shrinking the wearer's copy and using code-made leaf textures, and the result was an opaque backpiece beside glowing, body-wrapping reference auras (rule 5 in section 3; lessons L60). The rebuilt aura keeps this use card and state logic on a look made from the place's textures | `viewer`, `SetIntensity` (the meter), `Ending` (the last 3 s), timed end against `Break`, movement | `examples/DemoAura.md`; `references/lessons-learned.md` L60 |
| DEMO-AURA, rebuilt (Jadefire): **approved by the client on the line-up boards**, honest score 75 | The same use card as the rejected version | The look was built first, in five tiers (skin, volume, floor, orbit, sparkle), each from the place's textures and a reference's numbers and each filmed beside the reference that does it best; the use constraints were then solved inside that look: the torso gets half the light and the in-front flames stay below the waist so the wearer reads, the meter is the number of orbiting crescents plus flame height, the last 3 s gutter to grey with falling ash | meter (crescent count 3 / 2 / 1), last 3 s, surge on a landed hit, timed end against `Break`, movement, quality | `examples/DemoAura.md`; `categories/auras.md`, "The rebuild that passed"; `evaluation/scorecards/DEMO-AURA.md` |
| DEMO-PROJECTILE (Glacier Lance) | An aimed skill shot every 6 s, range 90, slow enough to dodge; a character hit roots for 1.2 s inside 7 studs | The patch rim is the 7-stud radius and the stakes stand for exactly the root time; a tell at the hand on the wind-up; three different endings; no whiteout at this cadence | hit kind (character, wall or floor, miss at range), `charge`, any start and end point, soft and hard cancel | `examples/DemoProjectile.md`, "Use and context" |
| DEMO-ORB (Tidal Core), round 2: not the odd one out on the line-up, honest score 75 with pair shots beside ORB | A capture-and-charge objective: one core floats at a fixed point for tens of seconds, seen by everyone from 10 to 120 studs and from every side, with fights beside it; it releases at full or is cancelled | State is told by structure, not exposure (lit latitude lines 1 / 3 / 5, gyro rings 1 / 2 / 3, an orange ring at full, a floor seal that grows to the channel radius), so the value range is the same at every charge and nothing whites out in idle; no global beat; the release goes up (a 17-stud column), not out past the range | charge level (live, no restart), surge at thresholds and on call, release against cancel, carried, quality | `examples/DemoOrb.md`; `categories/energy-orbs.md`, round-2 list; `evaluation/scorecards/DEMO-ORB.md` |
| DEMO-SLASH (Violet Rend), round 5: rebuilt on the library's textures, provisional 64 on still boards when this was written | A sword ability on a 6 s cooldown: two wide cleaves that hit along their cut line, seen from behind the caster at 15 to 25 studs and by enemies at 30 to 60, several casters at once, each cut hitting or missing on its own | Three templates per cut spawned by what the game reports (swing always, held line always, contact only on a hit at the hit point); saturated bodies at negative LightEmission so three casters do not add up to white; streak flights end at the reach; cut 1 clears before cut 2 | hit or miss per cut, contact points, `feel`, hard and soft cancel, quality | `examples/DemoSlash.md`; `categories/slashes.md`, round-5 list; `evaluation/scorecards/DEMO-SLASH.md` |
| DEMO-ULTIMATE (Tempest Verdict), round 3: **76 in the lead's review, not at reference level**; not the odd one out on its last line-up. First version from the blind trial (58) | A storm ultimate once per long cooldown: a zone of radius 20 called by a rooted caster, three marked ground strikes, a finisher over the whole zone at 4.40 s, charged ground of radius 12 until 7.40 s; seen by the caster, by players inside the zone and by bystanders at 40 to 80 studs | Every tell keeps the clock (marks 0.70 s before each strike, a clock line that meets the edge on the finisher's frame); edges exactly on r 20 and r 12; nothing dense below y 9.5 before the finisher; the storm lowered into the player's frame; no full-screen white at the rim or outside, and from inside a smaller heart picked by the camera's distance | hit list per character (a `Highlight` per struck target), camera inside or outside the zone, cancel in the call, late join and late marks, quality, `feel` | `examples/DemoUltimate.md`; `categories/ultimates.md`, "Storm cell, zone finisher, charged ground"; `evaluation/scorecards/DEMO-ULTIMATE.md` |

Scores and open points are in `evaluation/scorecards/`. A demo that solved its use but not its craft is a valid
example of the **use method** only; do not take its look as a bar, and do not take a self-given score as proof (the
first aura scored itself 73 and then about 80 and was rejected on sight; the projectile stood at 71 when this was
written). The look is judged in the pair shot and the line-up.
