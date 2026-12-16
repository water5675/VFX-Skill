# Auras

**Start from (1.2.0):** `../craft/recipes/aura.md`. Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "idle glow around a character", "persistent power-up aura", "flaming aura while in rage mode", "a cosmetic aura like the shop ones", "dark energy smoking off the body", "aura with a magic circle under the feet".

Not this file: the one-time power-up moment (`transformations.md`, `charge-ups.md`), a separate ball (`energy-orbs.md`), a whole-arena atmosphere (`environmental.md`).

## What the player must read
- **Gameplay need:** a state ("this player is powered up / has this cosmetic") readable at a glance, for minutes, without hiding the character or the character's animation.
- **Camera distance:** 22-25 studs (the references' close/wide steady sheets), also 50+ studs in a crowd; MONARCH was filmed at 54 / 25 studs.
- **The one thing:** one clear shape around or under the character (a ring, a flame silhouette, a ground disc) that keeps the character's centre readable. The best references (GALACTIC, R6) read as one shape at distance; the weakest bury the body (MONARCH) or wash out (KING, POWER-DROP).

## The look first: six tests against the place's auras
The first aura built with this package was rejected by the client in one look: "HORRIBLE, nothing like the auras in
the studio place" (`../references/lessons-learned.md`, L60). It had a sound state machine and failed every test
below. Run them on a pair shot (yours beside a reference aura, same camera) before anything else is judged:

| Test | The place's auras | The rejected one |
|---|---|---|
| **Light, not object** | additive, see-through, white-hot cores with the colour in the falloff; body and floor visible through it | opaque mid-green leaf shapes with hard edges: a plastic headdress |
| **Wraps the figure** | a skin on the body parts, a volume around the body, a disc on the floor, things in orbit; the body is inside the effect | a fan behind the head and shoulders, a rosette at the feet; nothing on the body (its change map over the body was black) |
| **Three scales in every frame** | large soft glow, mid shapes (tongues, rings, strands), tiny crisp sparkles and lines | one scale: big leaves |
| **Never still** | SAIYAN: 200 particles a second living 0.2-0.5 s; R6: rings turn, pulse, twinkle; GALACTIC: the skin scrolls | one outline for seconds (measured motion 3.46 against SAIYAN's 6.89) |
| **Grounded** | R6: dark disc, bright rim, spikes; GALACTIC: wide swirl; KING: ripples | a flat rosette |
| **The place's textures** | painted flipbooks, swirls, sigils | code-made leaf sheets |

Measured with `testing/pair_metrics.py` on the rejected build: near-white area 1.4 % against R6's 5.8 %, cover of its
rectangle 58 % against 88 % (30 % against SAIYAN's 68 %), local contrast 5.06 against 3.43 (hard edges).

Acceptance is a **line-up**: yours in a row with R6-AURA, GALACTIC-AURA, KING-AURA and LQ-SAIYAN at the same
distance. While yours is the odd one out for quality it is not finished.

### The rebuild that passed the line-up (Jadefire, `../examples/DemoAura.md`)
The aura was rebuilt from zero under the six tests, and the client approved it on the line-up boards ("the aura looks
great"): `evidence/demos/DEMO-AURA/d3x_lineup_v4_10_light.jpg`, `evidence/demos/DEMO-AURA/d3x_lineup_v4_24_dark.jpg`;
close beside R6 and wide beside R6 and SAIYAN with the bare frame: `evidence/demos/DEMO-AURA/d3x_rev4.jpg`. Its honest
score is 75 (`../evaluation/scorecards/DEMO-AURA.md`: motion against SAIYAN, the timed end and the far read are the
gaps). Every texture is a catalogue id; the largest share of recipes from one reference is 18 %.

It was built in five tiers, each filmed alone beside the reference that does that tier best, before the next was
added:

| Tier | Layers | Filmed beside |
|---|---|---|
| Skin | beams lying on each limb face, wisps and glints leaving the limbs, eye glints, a Highlight rim | GALACTIC-AURA |
| Volume | flame tongues behind and round the body, an outline flipbook, a white-hot core column, saturated puffs, a cloud and a soft glow behind | LQ-SAIYAN |
| Floor | see-through dark disc, light pool, two fine rims, a counter-turning seal, a swirl, ripples, flames off the rim | KING-AURA, R6-AURA |
| Orbit | three crescent ribbons (beams) at knee, chest and crown height with a glint at each head; two motes with trails | GALACTIC-AURA |
| Sparkle | rising embers, sparks that leap and fall, thin fast lines, twinkles, hard glints | KING-AURA |

Rules it added, each paid for with a revision round:
1. **The body stays readable inside the light.** Light the limb edges, give the torso half the light and no steam,
   keep the flames that draw in front of the body below the waist. Check torso and face at 8 studs.
2. **A reference's signature shape is not a material.** R6's tilted diamond ring in green read as "R6 in green".
   Take textures and numbers; design the orbiting shape yourself.
3. **A dark floor is few copies.** The negative-LightEmission disc went opaque black when seven copies stacked.
   Keep two or three alive (`../references/particle-systems.md`, LightEmission).
4. **Green needs its own check** on a bright sky and on a dark one (same section).
5. **A meter told by count needs a second carrier for distance.** Three, two, one crescents read at 12 studs; they
   are thin at 24 and gone at 60, where only the flame height is left (`evidence/demos/DEMO-AURA/d3x_state_group.jpg`).
6. **The ending is a phase to design, not a fade.** The timed end leaves a dull haze for 0.8 s and is the weakest
   row of `evidence/demos/DEMO-AURA/d3x_state_events.jpg`.

## Reference evidence
| Key | What it shows for auras | Evidence |
|---|---|---|
| R6-AURA | particle halo: outline rings and sigils FacingCamera on the torso, the same textures laid flat on a floor attachment (y -2.85), LE -4 / -10 clouds behind and under, floor rays life 3-5 s; 52 emitters + 32 beams, ~385 live particles | `evidence/ref/R6-AURA/b13_wide_steady.jpg`, `b13_close_steady.jpg`, `b13_wide_startup.jpg`, `b13_wide_shutdown.jpg` |
| GALACTIC-AURA | beam skin (160 beams widening 3 -> 5), black-hole focus (#000000, LightInfluence 1, ZOffset 1.1 over a rim ring), late-reveal volume particles, unlocked orbiters that leave star trails; ~870 live | `evidence/ref/GALACTIC-AURA/b15_close_steady.jpg`, `b15_wide_steady.jpg`, `b15_wide_shutdown.jpg` |
| AQUA-AURA | body skinned with flat face beams (scroll 0.5 / 1) + 0.05 FaceCamera edge beams; haze at Br 0.25, rate 40, ZOffset -1; floor pool rings; beams switch off instantly | `evidence/ref/AQUA-AURA/b14_close_steady.jpg`, `b14_wide_shutdown.jpg` |
| KING-AURA | heavy rate (155) on a 12-stud prop, not the body; ground rings to 29 studs at transparency floor 0.894; no dark layer -> washes to cream on the sky | `evidence/ref/KING-AURA/b14_wide_steady.jpg`, `b14_close_steady.jpg` |
| MONARCH-FLAMES / -DAGGER | area aura: 17-19 stud crescents unlocked in a volume, stepped-ZOffset ground stack (0.001), LE down to -40; colour variant by remapping colour keys only | `evidence/ref/MONARCH-FLAMES/b16_close_steady.jpg`, `evidence/ref/MONARCH-DAGGER/b16_close_steady.jpg`, `b16_wide_startup.jpg` |
| LQ-SAIYAN | fire aura from 2 emitters: rate 200, life 0.2-0.5, accel (0, 475, 0), drag 10, one LE -5 and one LE 1 on the same colour keys | `evidence/ref/LQ-SAIYAN/b26_close_steady.jpg`, `b26_wide_shutdown.jpg` |
| LQ-SUSANOOARMS | black LE 0 smoke on every limb (rate 15 each) as the dark mass, beam arms (width 0 -> 4, curve 3/2) | `evidence/ref/LQ-SUSANOOARMS/b25_close_steady.jpg` |
| LQ-POWER-DROP | the failure case: 6 x 300/s additive smoke = ~5,400 particles, core blown to flat white | `evidence/ref/LQ-POWER-DROP/b33_close_steady.jpg` |
| JOYBOY | one locked size-10 flipbook with negative squash = a full-body ghost-flame silhouette from one stream | `evidence/ref/JOYBOY/b03_close_slow.jpg` |

Study: `../references/studies/auras_cross_study.md` (all rules below); per-key pages `../references/effects/<KEY>.md`.

## Construction principles
1. **Pick the coverage method first.** Skin the body with flat beams between face attachments when the silhouette must stay the character's (AQUA, GALACTIC). Use particles on a torso halo when you want a shape larger than the body (R6). Use a volume of unlocked sprites for an area aura (MONARCH).
2. **Outline textures for anything over the body.** Rings, square frames, 0.05-0.2 stud edge beams: light at the edges, the body stays visible (R6, AQUA, GALACTIC).
3. **Every bright aura gets a dark.** R6 Dark LE -4 Br 20 at ZOffset -0.002; GALACTIC #000000 core with LightInfluence 1; MONARCH LE -40; SAIYAN pairs LE -5 with LE 1 on the same colour keys. KING has none and washes out.
4. **Same texture, two orientations.** FacingCamera on the body; VelocityPerpendicular with speed 0.0001-0.02 on a floor attachment at y -2.7 to -3 (R6 Floor vs Torso/aura).
5. **Budget 400-900 live particles** (sum of Rate x mean Lifetime), whatever the layer count: that is what the references spend (R6 about 385, AQUA 580, KING 459, GALACTIC 870, plus 32 to 160 beams). The rejected demo ran at 150 to 224 and looked thin beside them: far below this range an aura cannot have three scales and constant motion. Put heavy rate on one element that reads from far (KING spear rate 155) and keep body haze dim (AQUA Br 0.25, AQUA-PART Br 0.02 at rate 40). POWER-DROP's 5,400 is the anti-example.
6. **Lock body layers; unlock what should trail.** Body and ground LockedToPart; KING's flame dissolve and GALACTIC's orbit stars are unlocked so the aura leaves a wake when the character moves.
7. **Fix depth with ZOffset.** Ambient volume -2 / -3, haze -1, focal core +1 to +1.1, forced front arc +5, ground stack stepped 0.001.
8. **No period.** Lifetimes 1-2 s on body layers, 0.1-0.2 s flashes, 1-1.6 s ground; continuous overlap, never a visible cycle. Fade shape transparency 1 -> 0 (mid-life) -> 1, or a late reveal (GALACTIC 0:1, 0.588:1, 0.691:0, 1:1) so particles show only at the volume's edge.
9. **Ground rings big but faint.** KING discs to 29 studs at transparency floor 0.894; MONARCH underglow 31.9 at 0.94: presence without covering the floor.
10. **Design entry and exit from lifetimes.** Beams switch instantly; short layers vanish in ~0.15 s; 1.2-1.6 s ground and 3-5 s rays make the tail.
11. **Keep the head and centre readable, from inside the effect.** GALACTIC keeps the face bare and puts one black point on the chest; MONARCH's 17-19 stud arcs bury a 5-stud character. Readable means see-through layers and outline textures over the body. It does not mean moving the aura off the body: an aura that sits behind the head is a backpiece (the rejected demo).

### Place textures the reference auras are built from (use these first)
Asset ids from the catalogue (`../references/reference-textures.md`, usage numbers in `../assets/reference_textures.json`, exact layers in `../references/layers/<KEY>.md`). Use as `"rbxassetid://<id>"` with the layout given.

| From | Id | What it is | Layout |
|---|---|---|---|
| R6-AURA | 92606481798283 | ornate sigil ring, eight points | single |
| R6-AURA | 113974948433764 | thin ring with diamond studs | single |
| R6-AURA | 16877853821 | dotted arc ring | 4x4 flipbook |
| R6-AURA | 14128173698 | soft tapered light cone ray | single |
| R6-AURA | 7216852031 | soft cloud smoke puff | single |
| R6-AURA | 107728113301604 | wavy vertical smoke strands, tiling | single |
| GALACTIC-AURA | 16877947889 | dark disc with glowing rim | single |
| GALACTIC-AURA | 89272816038619 | tiny four-point sparkles | 4x4 flipbook |
| GALACTIC-AURA | 113721094979137 | thin wavy jagged outline strands | single |
| GALACTIC-AURA | 12251461261 | soft wavy vertical fog | single |
| GALACTIC-AURA | 16892453445 | vertical flame-like bars | single |
| GALACTIC-AURA | 106048361727685 | thin glowing vertical streak | single |
| KING-AURA | 14727016281 | faint tiny smoke specks | 8x8 flipbook |
| KING-AURA | 11799607237 | small smoke puffs | 8x8 flipbook |
| KING-AURA | 135579750139927 | wispy flame dissolve | 4x4 flipbook |
| KING-AURA | 73245886600206 | four-point star glint | single |
| KING-AURA | 15394194008 | soft off-centre round dot | single |
| KING-AURA | 16877839414 | thin ring outlines | 4x4 flipbook |
| AQUA-AURA | 110491563550813 | swirling plasma blobs | 8x8 flipbook |
| AQUA-AURA | 1246346065 | bright flowing vertical water strands | single |
| AQUA-AURA | 18824145778 | vertical water caustic strip | single |
| AQUA-AURA | 16892512753 | soft vertical white bar | single |
| AQUA-AURA | 16866021362 | faint ripple rings | 8x8 flipbook |
| LQ-SAIYAN | 17006181290 | thin jagged energy streaks | 4x4 flipbook |
| LQ-SAIYAN | 13013256540 | soft smoke puffs | 4x4 flipbook |
| LQ-SAIYAN | 8133845150 | one pointed flame tongue (opaque background: LightEmission 1 only) | single |
| LQ-SAIYAN | 116213970344441 | flame outline shapes | 2x2 flipbook |

Confirm each layout in the layer document before use (the catalogue records it per use). In the Components table below, the "Our texture" column names package-library stand-ins; prefer the place textures above for every layer a viewer looks at.

## Components
| Role | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Halo rings | emitter Loop, FacingCamera, locked | torso attachment | `ring_double`, `gyro_ring`, `magic_circle_arcane` | sizes 2.9-3 (sigils), 0 -> 3.4-7.7 (dotted/chromatic), LE 1, Br 1-30, life 1, transparency 1/0/1 (R6 Torso/aura) | 1 |
| Dark backing | emitter Loop, negative LE | torso, ZOffset -0.002 / -0.02 | `cloud_soft`, `void_smoke_8x8` | LE -4, Br 20, 0 -> 7.4 (R6 Dark); LE -1.5 hlow | 1 |
| Body flame / silhouette | emitter Loop, high rate, short life, strong upward accel | feet / torso attachments | `aura_flame_wisp_4x4`, `flame_toon_4x4` | rate 200, life 0.2-0.5, accel (0, 475, 0), drag 10, LE -5 + LE 1 pair (SAIYAN); or 1 locked size-10 flipbook, squash -0.35 (JOYBOY) | 1 |
| Body skin (option) | flat Beams between face attachments + FaceCamera edge beams | each body part | `caustic_strip`, `energy_strip`, `plasma_strip` | face width 1.5-5.5, scroll 0.5-1; edges 0.05-0.2 (AQUA, GALACTIC); widen 3 -> 5 for flame | 2 |
| Per-limb smoke | one low-rate emitter per limb | each limb | `toon_smoke_4x4`, `void_smoke_8x8` | rate 15 each, life 0.4-1.35, drag 17, #000000, LE 0 (SUSANOO Firebody) | 2 |
| Rising sparks | emitter Loop, upward accel | torso / feet | `aura_streak_rise` (plain; weak spot), `ember_dots` | accel (0, 16.4, -30) debris ring (R6), drag 5 | 2 |
| Focal point | small black sprite over a rim ring | chest, ZOffset 1-1.1 | `hard_glow` tinted #000000 (LI 1) over `ring_double` | 0.4 -> 0.75 studs, rate 40 (GALACTIC MiddleBlackhole) | 3 |
| Ground stack | flat emitters, VelocityPerpendicular, locked | floor attachment y -2.7 to -3 | `ground_aura_ring`, `magic_circle_*`, `ring_double` | speed 0.0001-0.02; ZOffset steps 0.001; big faint rings to 29-32 studs at transparency >= 0.89 | 1 |
| Floor rays | flat emitter, long life | floor attachment | `ray_fan` | life 3-5, rate 14, spread 180, squash -0.1 -> 0.9 (R6 ray) | 3 |
| Orbiters | `Kit.orbit` carrier with unlocked emitters + Trail | around the torso | `star_flare_4pt`, `trail_soft` | trails life 0.5 (GALACTIC Orbit) | 3 |
| Light | PointLight / SpotLight Loop | torso | none | #5555ff range 10 (R6); SpotLight tints the shadow (GALACTIC) | 2 |

## Timing
| Key | Startup (first / full) | Shutdown (gone) | Source |
|---|---|---|---|
| R6-AURA | ~0.4 s / ~1.0 s | halo 0.9, floor dark 1.7, rays 2.3 s | `b13_wide_startup`, `b13_wide_shutdown` |
| GALACTIC-AURA | skin 0.15, core 0.55, floor 1.6 s | skin at once, core 1.6, floor 2.0 s | `b15_wide_startup`, `b15_wide_shutdown` |
| MONARCH-DAGGER | slashes 0.15, ground 1.1 s | slashes 0.3, ground 1.1-1.5 s | `b16_wide_startup`, `b16_wide_shutdown` |
| LQ-SAIYAN | 0.15 / 0.4-0.55 s | gone by +0.3 s | `b26_wide_startup`, `b26_wide_shutdown` |
| AQUA-AURA | skin instant, haze and pool ~1 s | skin at once (hard cut), floor ~2 s | `b14_wide_startup`, `b14_wide_shutdown` |

Rule: ramp in ~0.5-1 s (body first, ground last), ramp out by lifetimes (body 0.3-0.9 s, ground and rays last). An instant beam cut needs a covering outro burst (proposal).

## Worked authoring decision
- **Request:** "Persistent violet power-up aura; the character must stay readable; seen at 25 studs in combat."
- **Gameplay need:** state readable at a glance for minutes, animation still readable, works on bright and dark maps.
- **Technique:** R6 structure (outline halo on the torso + dark cloud backing + the same textures flat on the floor) plus SAIYAN-style fast rising flame wisps around the lower body for energy; budget 500-700 live particles.
- **Anchor / space:** root welded to the HumanoidRootPart; halo on a torso attachment (locked); floor stack on an attachment at y -3 relative to the root (locked, flat); rising wisps unlocked so they trail when the character runs.
- **Cue timing:** `Kit.loop` when the state starts; a one-shot intro (seed flash, ring pop) fires on the same call; `handle:Stop()` when the state ends, with an Outro burst covering the halo's fade.
- **What the player reads at 25 studs:** a violet ring around the body with dark violet behind it, a bright disc on the floor, wisps rising; the character's limbs visible through the outline rings.
- **Inputs a future artist changes:** halo size vs body (keep rings outlines; widen only if the character should be hidden), dark backing LE (stronger on bright maps), floor ring size and transparency floor (presence vs floor clutter), wisp rate and upward acceleration (energy level), lock state of wisps (trailing vs glued), hue (remap colour keys only, MONARCH method), Tier per layer.
- **When another technique fits better:** the aura should make the body itself glow without growing the silhouette -> beam skin (AQUA/GALACTIC); a large area effect around a boss -> MONARCH volume (budget the character readability); a one-time burst -> `transformations.md`.

## The aura as game state (from the first, rejected aura demo)
Tested on the first demo (Verdant Crown, an awakened form others must spot). **Its look was rejected** (section "The
look first"); its reactions read correctly on film and are kept here as behaviour rules. Take the rule in the last
column, not the leaf look in the middle one. Each row is a reaction a worn state usually needs; decide them on the
use card (`references/use-and-context.md` section 6), after the steady look passes the six tests.

| Input | What changed in the demo | Evidence | Rule to take |
|---|---|---|---|
| **Viewer** (`opts.viewer = "self" / "other"`) | The wearer's own copy is 0.68x the size with no dark copy and keeps the only light; the copy others see has the full mantle and the dark partner and no light | `evidence/demos/DEMO-AURA/d3v_react_viewer_self_other.jpg` | The wearer looks through their aura for minutes; everyone else needs the far shape. One template, two settings |
| **Mass behind the body** (negative ZOffset on sprites centred on the spine) | The mantle draws behind the body from every camera: the far shape came from this, with the pose still clear | `d3v_before_after_wearer.jpg`, `d3v_before_after_group60.jpg` | Negative ZOffset keeps a large layer behind the body. **Withdrawn as "the main tool for presence":** used as the whole aura it made a backpiece. Use it for the backing layer of a wrap-around aura only |
| **Meter** (`SetIntensity`) | Flame height and rate follow it; shoulder flames only above 0.6 | `d3v_react_meter_full_half.jpg` | Level changes shape, not only brightness |
| **About to end** (last 3 s) | The flame goes out, amber leaves fall from body and crown, the crown flickers, the seal browns | `d3v_react_meter_full_last3s.jpg`, `d3v_react_group30_last3s.jpg` | "Ending" is a change of behaviour a viewer can name; dimming alone is not read |
| **Timed end against death / cancel** (`Stop()` against `Break()`) | Timed end: the flame folds into the seal, far read gone by +0.2 s, light tail to about 0.9 s. Break: a withered flame drops, a dark puff, falling leaves, left in the world where it happened | `d3v_react_shutdown_vs_break.jpg` | The far read ends on the frame the state ends; a broken state looks abrupt and darker than one that ran out |
| **Movement** | The flame leans back and leaves trail when running | `d3v_react_stand_run.jpg` | Locked frame, unlocked wake (principle 6) |

What the three rounds got wrong (self-scores 66, 73, about 80; rejected by the client): the design solved its use
constraints by taking the aura off the body, drew a nature motif as solid leaves with code-made textures, and was
polished for three rounds without being put in a line-up with the place's auras. A behaviour table like the one
above does not rescue a look that fails the six tests.

## Adaptations
- **Tested (reference):** colour variant by remapping colour keys only, keeping lightness per layer (MONARCH-DAGGER vs FLAMES, 56 rows identical except colour); blue-on-sky loses hue separation, so the dark rim has to carry it.
- **Tested (reference):** same texture set in two orientations (R6), beam skin (AQUA, GALACTIC), per-limb copies (SUSANOO, KING), unlocked orbiters (GALACTIC).
- **Tested (kit):** `Kit.loop` start, follow a moving root, stop with outro and fade (KitSelfTest).
- **Proposed, untested:** cover the instant beam cut on stop with an Outro flash and a short `WidthOut`-style fade (Kit's loop stop disables beams at once).
- **Proposed, untested:** replace `aura_streak_rise` (plain teardrop, a known weak spot) by `aura_flame_wisp_4x4` squashed thin for rising sparks.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit, A = require(VFX.VFXKit), require(VFX.VFXAssets)

local fx = Kit.root("PowerAura")                        -- pivot = HumanoidRootPart
local torso = Kit.attachment(fx.PrimaryPart, "Torso", CFrame.new(0, 0.5, 0))
local floor = Kit.attachment(fx.PrimaryPart, "Floor", CFrame.new(0, -3, 0))
local function L(att, s) s.Loop = true; if s.Locked == nil then s.Locked = true end; return Kit.emitter(att, s) end
local fade = { { 0, 1 }, { 0.5, 0 }, { 1, 1 } }
-- halo + dark backing (R6)
L(torso, { Name = "Sigil", Texture = A.T.ring_double, Rate = 2, Life = 1, Size = 3, Rotation = { -360, 360 }, Transparency = fade, LE = 1, Brightness = 10, Color = "#af46ff" })
L(torso, { Name = "Ripple", Texture = A.T.gyro_ring, Rate = 4, Life = 1, Size = { { 0, 0 }, { 1, 7.7 } }, Transparency = { { 0, 0.4 }, { 1, 1 } }, LE = 1, Brightness = 4, Color = "#8c72ff" })
L(torso, { Name = "Dark", Texture = A.T.cloud_soft, Rate = 6, Life = 1.5, Size = { { 0, 0 }, { 1, 7.4 } }, Transparency = fade, LE = -4, Brightness = 20, ZOffset = -0.002, Color = "#4f4795", Role = "dark" })
-- same textures flat on the floor
local flat = { Orientation = "VelocityPerpendicular", Speed = 0.01, Direction = "Top" }
local function F(s) for k, v in pairs(flat) do s[k] = v end; return L(floor, s) end
F({ Name = "FloorSigil", Texture = A.T.magic_circle_arcane, Rate = 2, Life = 1, Size = 4.2, RotSpeed = 20, Transparency = fade, LE = 1, Brightness = 6, Color = "#b4a1ff" })
F({ Name = "FloorDark", Texture = A.T.cloud_soft, Rate = 3, Life = 3, Size = { { 0, 0 }, { 1, 7.8 } }, Transparency = fade, LE = -10, Brightness = 1, ZOffset = -0.001, Color = "#4f4795" })
F({ Name = "FloorRing", Texture = A.T.ground_aura_ring, Rate = 2, Life = 1.2, Size = { { 0, 2 }, { 1, 14 } }, Transparency = { { 0, 0.9 }, { 0.5, 0.894 }, { 1, 1 } }, LE = 1, Brightness = 3, ZOffset = 0.001, Color = "#af46ff" })
-- rising wisps, unlocked so they trail (SAIYAN pair: dark rim + glow on the same keys)
local keys = { { 0, "#ffffff" }, { 0.3, "#c699ff" }, { 1, "#4f2a8f" } }
L(floor, { Name = "WispDark", Texture = A.T.aura_flame_wisp_4x4, Flipbook = "4x4", Locked = false, Rate = 60, Life = { 0.3, 0.5 }, Size = { { 0, 0 }, { 0.4, 1.8 }, { 1, 0 } },
	Speed = { 4, 8 }, Spread = 25, Accel = Vector3.new(0, 30, 0), Drag = 5, LE = -5, Brightness = 3, Color = keys })
L(floor, { Name = "WispGlow", Texture = A.T.aura_flame_wisp_4x4, Flipbook = "4x4", Locked = false, Rate = 60, Life = { 0.3, 0.5 }, Size = { { 0, 0 }, { 0.4, 1.6 }, { 1, 0 } },
	Speed = { 4, 8 }, Spread = 25, Accel = Vector3.new(0, 30, 0), Drag = 5, LE = 1, Brightness = 2, ZOffset = 0.01, Color = keys })
Kit.light(torso, { Name = "Light", Color = "#5555ff", Range = 10, Peak = 1, In = 0.5, Out = 1, Loop = true })
Kit.emitter(torso, { Name = "OutroPop", Texture = A.T.ring_expand_4x4, Flipbook = "4x4", Count = 1, Outro = true, Life = 0.35, Size = { { 0, 3 }, { 1, 9 } }, LE = 1, Brightness = 4, Color = "#c699ff" })

local inst = fx:Clone(); inst.Parent = Kit.container(); inst:PivotTo(hrp.CFrame)
inst.PrimaryPart.Anchored = false
local w = Instance.new("WeldConstraint"); w.Part0, w.Part1 = hrp, inst.PrimaryPart; w.Parent = inst.PrimaryPart
local h = Kit.loop(inst, { onDone = function() inst:Destroy() end })
print(Kit.estimate(inst).peakParticles)                -- aim 400-900
```
R6 and SAIYAN numbers as cited; wisp rate 60, accel 30 (SAIYAN's 475 is for a fire column), the floor ring size and the light are proposals. Emitters on an Attachment emit from a point; for a body-wide source, put the wisps on a carrier part (`Kit.carrier`, welded) with `Shape = "Box"`, `ShapeStyle = "Volume"` and `EmissionDirection = Top`. Tested on the aura demo, round 1: `Shape = "Cylinder"`, `ShapeStyle = "Surface"` with direction Top threw the sprites sideways along the floor (`captures/demos/DEMO-AURA/d3a_wide_shutdown.jpg` against `d3b_wide_shutdown.jpg`); and a limb carrier centred **inside** the limb hides its own sprites behind the limb, so offset it to the outer side (`d3b_player_10_steady.jpg` against `d3c_full_player_10.jpg`).

## Common mistakes
| Mistake | Visible symptom |
|---|---|
| Filled glows over the body | the character becomes a white/coloured blob; animation unreadable (POWER-DROP, SAFE) |
| No dark layer | washes to cream/white on the sky (KING) |
| Thousands of additive particles | blown-out core, no structure, frame-rate cost (POWER-DROP ~5,400) |
| Shapes 3x the body size | spectacle hides the player (MONARCH on a 5-stud rig) |
| All layers locked | aura sticks to the body like a decal while running; no wake |
| Floor layers camera-facing | floor disc stands up / cut by the floor from low cameras |
| Coplanar floor layers on equal ZOffset | flicker between discs |
| Same lifetime everywhere | visible pulse; the aura "breathes" on a cycle |
| Beam skin with no outro | hard cut when the state ends (AQUA) |
| Restraint with nothing at body scale (demo round 1) | small tufts on the limbs and a thin floor ring: the wearer stays readable but looks decorated, not powerful; at 60 studs only a tint is left (`captures/demos/DEMO-AURA/d3d_full_player_10.jpg`, `d3d_full_wide_60.jpg`). Keeping the body readable is done with see-through layers and outline textures around and on the body, not by having little and not by moving everything behind it |
| An object instead of light (demo rounds 2 and 3, rejected) | opaque leaf shapes with hard edges and painted highlights read as a plastic headdress beside any reference aura; pair metrics: near-white 1.4 % against 5.8 %, local contrast 5.06 against 3.43 (`captures/tests/PAIR/old_aura_vs_R6_close8.jpg`) |
| A backpiece (demo rounds 2 and 3) | everything sits behind the head and shoulders to keep the wearer's view clear; the body itself is untouched and the figure looks dressed up, not charged |
| A motif that only exists as solid things (leaves, feathers, armour) | the effect becomes a costume; keep the idea, draw it as light |
| Code-made textures on the layers a viewer looks at | cheap next to the painted flipbooks in the place; use the catalogue ids above |
| Polishing before the line-up | three rounds of revisions on a design that failed at the first pair shot |
| A soft shade decal as the only dark partner of a floor motif (demo round 1) | the motif fades to a faint ring on a white floor (`d3d_full_wide_light.jpg`); it needs an opaque dark body under the glow |
| One floor light per wearer (demo round 1) | four wearers 5 studs apart turn the whole floor between them the aura colour (`d3f_4_wearers_wide_22.jpg`) |
| Limb carrier centred inside the limb (demo round 1) | the limb hides its own wisps; the feet look empty (`d3b_player_10_steady.jpg`) |

## Quality checks
| Check (pass condition) | Rubric criterion |
|---|---|
| Line-up with R6-AURA, GALACTIC-AURA, KING-AURA, LQ-SAIYAN: ours is not the odd one out for quality | gate (total capped at 70 otherwise) |
| Pair metrics beside a reference raise no flag (object not light, hard edges, no hot cores, still, small, no sparkle), or each flag is shown harmless on the close sheet | Texture and mesh, Colour, Motion, Shape |
| The body is inside the effect: something on the body parts, around the body and on the floor in every steady frame | Layering and depth, Shape and silhouette |
| Character's limbs and head readable in the close steady capture | Layering and depth, Shape and silhouette |
| One shape reads at 25 and 50 studs (ring, flame silhouette or disc), not noise | Shape and silhouette, Artistic direction |
| Dark layer present; reads on sky, grey floor and dark backdrop | Colour and lighting |
| Live particles 400-900 (`Kit.estimate(...).peakParticles` as upper bound) | Technical quality and optimisation |
| No visible period in a 10 s steady capture | Motion |
| Startup 0.5-1 s with body before ground; stop fades by lifetimes, no hard cut; `onDone` fires and cleans up | Timing and impact, Technical quality and optimisation |
| Running capture: unlocked layers trail, locked layers stay on the body | Motion |
| Colour variant keeps value structure (lightness per layer) | Colour and lighting |

## Combines with
| File | Hand-over |
|---|---|
| `transformations.md` | the transformation burst ends by starting this loop; the burst's whiteout covers the aura's 0.5-1 s ramp-in |
| `charge-ups.md` | a charge can intensify an aura: raise Rate via `opts.scale` on a second `Kit.loop`, or add the charge on top |
| `energy-orbs.md` | a chest focus (black hole, glow ball) inside the aura |
| `fire.md`, `ice.md`, `lightning.md`, `dark-energy.md`, `holy-energy.md`, `water.md` | element looks for the body layer; AQUA (water), SAIYAN (fire), KURAMA (lightning), SUSANOO (dark) are the per-element aura references |
| `environmental.md` | area auras that fill an arena (CARNAGE) |
