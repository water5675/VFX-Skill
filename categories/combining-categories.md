# Combining categories

**Start from (1.2.0):** the recipe of each part, joined on `../craft/recipes/ultimate.md` (one cue clock). Read `../craft/README.md` first; what to take and what to change for this category: `../craft/choose-a-recipe.md`.

Requests this answers: "lightning + fire ultimate", "a vortex that charges into an explosion", "ice shots from magic sigils", "dark aura that ends in a blast", "make these two effects work together", "this combo looks messy", "the ultimate has too much going on".

Not this file: the content of each category (see its own file). This file covers what changes when two or more categories share one moment: a shared palette and value plan, one hero shape per phase, hand-over timing, shared anchors and the budget split. Multi-hit timing between hits is in `multi-hit-combat.md`; full ultimate staging in `ultimates.md` and `cinematic-sequences.md`.

## What the player must read
- **Gameplay need:** one readable story: wind-up, release, result. Each category gets a phase in which it is the hero; in the other phases it supports or is gone.
- **Camera distance:** the combined effect is judged at the distance of its biggest phase (LOVE's 30-35 stud whiteout, ICE-BARRAGE's 44-77 stud volley).
- **The one thing:** at any moment, one shape is the brightest and largest. Two heroes at once read as noise.

## Reference evidence
| Key | Combination | Evidence |
|---|---|---|
| LOVE-SKILL | vortex charge ring + lightning + heart motif -> withdrawal -> one-frame explosion -> dark smoke and petal residue; 292 layers on one root | `evidence/ref/LOVE-SKILL/r05_wide.jpg`, `s03_charge_ring_centre_VFX2_wide.jpg`, `s02b_impact_in_context_wide_1x.jpg`, `s07_impact_all_bands.jpg` |
| ICE-BARRAGE | magic sigils (armed loop) + six ice hit-scan shots + frost mist and glint linger; six copies of one 64-layer shot | `evidence/ref/ICE-BARRAGE/r08_wide.jpg`, `r08_side.jpg`, `r15_wide_bg_dark.jpg` |
| ICESHOT-1 | one shot = muzzle, stream and impact anchors on one cue | `evidence/ref/ICESHOT-1/r09_close_slow.jpg` |
| JOYBOY | lightning crackle + ghost-flame aura that enters at 0.5 s (size 10, life 0.5, rate 3, LE 1 Br 0.5, locked) | `evidence/ref/JOYBOY/b03_wide.jpg`, `b03_close_slow.jpg` |
| GALACTIC-AURA | vortex floor swirl + black-hole core + beam skin; startup skin 0.15 s, core 0.55 s, floor 1.6 s; shutdown core 1.6 s, floor 2.0 s | `evidence/ref/GALACTIC-AURA/b15_wide_startup.jpg`, `b15_wide_shutdown.jpg` |
| ARZIE-PURPLE | dark ground blast + readable callout sprite that outlives it (alone 0.8-1.13 s) | `evidence/ref/ARZIE-PURPLE/r02_close_slow.jpg` |
| CARNAGE | failure: many categories (floor rings, fog, orbiters, high bursts) all at hero brightness; small figure lost | `evidence/ref/CARNAGE/b17_wide_steady.jpg` |
| VOIDSTORM vs LOVE | the same ring kit can be a supporting phase (LOVE charge) or the whole effect (VOIDSTORM) | `evidence/ref/VOIDSTORM/r13_top_steady.jpg`, `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` |

Full numbers: `../references/love-analysis.md`, `../references/studies/voidstorm_vs_love.md`, `../references/studies/ice_arzie_study.md`, `../references/cross-reference-studies.md`, `../references/performance.md`.

## Construction principles
1. **One palette, one value ladder for the whole combination.** Pick the hue family once and give each phase a place on the ladder. LOVE: charge brown-black #31230f -> magenta #df5dd3 / #ff35eb; hit white core over #f5afe6 / #ff59ef; tail #47134b -> #220924 and #000000 smoke. ICE: one hue in three values (impact #719cff / #3271ff, stream #252f59-#425776, mist #b0d1ff), white only from additive clipping. A second category joins in the same family (LOVE's lightning is magenta #ff35eb -> #a620ff, not blue).
2. **One hero shape per phase.** LOVE: charge hero = ring + heart (19 studs); hit hero = whiteout (30-35 studs) then 70-80 stud sprites; tail hero = dark smoke. ICE-BARRAGE: armed hero = sigils; fire hero = the impact orb (25-35 studs). Everything else is smaller, dimmer or absent in that phase.
3. **Hand over through a gap or an overlap, never a cut.** LOVE's charge withdraws for 0.3-0.4 s (windows close at 1.3-1.4 s) before the one-frame hit: the dip is the hand-over. JOYBOY's flame aura enters at 0.5 s after the crackle is established. GALACTIC stages skin 0.15 s, core 0.55 s, floor 1.6 s.
4. **Order from lifetimes, not from scripts.** LOVE's 64 impact layers fire on one frame; flash < 0.3 s, body 0.3-1.0 s, residue > 1.0 s. Hand-over inside a phase comes from lifetime bands.
5. **Shared anchors.** One root, few anchors, each category on the anchor that matches its space: LOVE ring on 17 carriers at the feet, VFX2 on a box above, hearts 7 studs up, impact on the same root. ICESHOT: muzzle, stream and impact parts in one Model on one cue. Shared anchors keep the categories locked together when the effect moves or is retimed.
6. **Budget split by phase, not by category.** Peak cost is the phase where categories overlap. LOVE: about 3,000 alive in the charge, 822 burst at the hit (not at the same time). ICE-BARRAGE: 568 burst per shot, about 1,100 in flight when shots 5 and 6 overlap. Plan the overlap window, not the sum.
7. **Supporting categories drop a tier.** The category that is not the hero carries Tier 2-3 layers, so quality 1 keeps the hero (performance.md section 6).
8. **Residue belongs to one category.** The tail is one material (LOVE: dark smoke + petals; ICE: mist + glints). Two residues of different materials look like two effects.
9. **Callout after the hit, alone.** If the combination ends on a motif or emblem, let it stand alone after everything else (ARZIE callout alone 0.8-1.13 s; LOVE heart in the charge).

<!-- place-textures:start (generated by tools/category_place_textures.py; edit the tool, not this block) -->
## Place textures first (what this category's references are made of)

Use these on every layer a viewer looks at, before anything from the package's own library, and start each
layer from the reference layer that uses the texture (`../references/layers/<KEY>.md`). The table lists the
loadable catalogue textures used by the references cited above, most shared and most used first; all numbers are
read from `../assets/reference_textures.json` (full catalogue and sheets: `../references/reference-textures.md`).
Brightness belongs to the listed size: `../references/particle-systems.md`, "Brightness and sprite area".

| id (`rbxassetid://`) | shape (wall sheet) | class | flipbook | LE med | Brightness med | peak size med | orient | used by |
|---|---|---|---|---|---|---|---|---|
| 105900768863906 | noise / cloud: glitter / dust speckle cloud (wall 01 r1 c6) | PE | none | -0.90 NEG(34) | 8.8 | 4.4 | VPar | LOVE-SKILL, VOIDSTORM |
| 13390196434 | other: 4x4 flipbook of short wavy squiggles (wall 01 r2 c1) | PE | 4x4 Loop @26.5368 | 0.50 | 28.9 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 14006773822 | smoke flipbook: 4x4 small soft blobs (wall 01 r2 c2) | PE | 4x4 OneShot | -0.25 NEG(34) | 10.5 | 5.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 16511790647 | smoke flipbook: 8x8 small soft blobs (wall 01 r2 c3) | PE | 8x8 OneShot | 1.11 | 19.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 18450596124 | spark / dot cluster: a few tiny dots (wall 01 r2 c4) | PE | none | 1.11 | 120.3 | 1.3 | VPar | LOVE-SKILL, VOIDSTORM |
| 619393574 | noise / cloud: photographic cumulus cloud (wall 01 r2 c5) | PE | none | -0.80 NEG(34) | 8.8 | 3.5 | VPar | LOVE-SKILL, VOIDSTORM |
| 8187308218 | smoke puff: single white cloud puff (wall 01 r2 c6) | PE | none | -0.50 NEG(34) | 7.1 | 2.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 87160246794036 | spark / dot cluster: sparse dots (wall 01 r3 c1) | PE | none | 0.11 | 124.2 | 2.0 | VPar | LOVE-SKILL, VOIDSTORM |
| 87834277333031 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c2) | PE | none | 2 | 99.1 | 4.6 | VPar | LOVE-SKILL, VOIDSTORM |
| 87970239798298 | hero sheet: spark / dot cluster: very faint sparse dots (wall 01 r3 c3) | PE | none | 1.11 | 124.2 | 6.1 | VPar | LOVE-SKILL, VOIDSTORM |
| 89816655384560 | smoke flipbook: 4x4 faint wisps (wall 01 r3 c4) | PE | 4x4 OneShot | -0.70 NEG(34) | 6.3 | 3.9 | VPar | LOVE-SKILL, VOIDSTORM |
| 9732664178 | other: 4x4 thin curly wisps (wall 01 r3 c5) | PE | 4x4 OneShot | 0.32 | 20.7 | 3.2 | VPar | LOVE-SKILL, VOIDSTORM |
| 12386378844 | hard glow / core: small bright dot with soft halo (wall 02 r4 c1) | PE | none | 1 | 7.5 | 1.3 | FC | ICESHOT-1, JOYBOY |
| 12104767407 | slash crescent: large crescent streak (wall 03 r1 c1) | PE | none | 1 NEG(5) | 25 | 9.7 | VPerp | CARNAGE, ICESHOT-1 |

The "Our texture or mesh" column in the table below names the package's own fallback for each role. It is the
second choice: reach for it for neutral helpers (a soft glow, a plain ring, noise) or when no catalogue texture
has the shape. Do not use 14687560696, 15576935481, 17387207972 or 117427578305415 (they do not load).
<!-- place-textures:end -->

## Components
| Role in the combination | Technique | Anchor / space | Our texture or mesh | Key numbers (source) | Tier |
|---|---|---|---|---|---|
| Armed state | loop that marks "ready" | caster or sigil part | `magic_circle_*`, `frost_ring` | sigils rate 17.2, life 1.17, 10 studs (ICE-BARRAGE) | 2 |
| Charge hero | ring / vortex on tangent carriers | feet | see `vortexes.md` | 17 carriers, life 0.5-0.76, ring visible 0.19-1.73 s (LOVE) | 1 |
| Motif | one identity sprite | above the caster | own emblem | heart 7 studs up, 0 -> 8.4 -> 10 -> 0 over 1.82 s (LOVE) | 1 |
| Supporting crackle | lightning in the hero's hue | inside the charge | `lightning_4x4` | LOVE strike curves, magenta (`lightning.md`) | 2 |
| Withdrawal | windows end before the hit | all charge layers | none | dip 0.3-0.4 s (LOVE) | 1 |
| Hit hero | one-frame burst | same root | see `explosions.md` | whiteout about 0.1 s, 30-35 studs; 64 layers, 822 particles (LOVE) | 1 |
| Volley step | copies of one template at staggered delays | per-shot parts | see `ice.md` | delays 0, 0.3, 0.6, 1.2, 1.6, 1.8 s (ICE-BARRAGE) | 1 |
| Residue | one material | hit point | `smoke_puff_8x8`, `cloud_soft`, `glint_4x4` | LOVE smoke 2.7-3.7 s, clear +2.8; ICE mist to about 2 s | 3 |
| Camera feel | flash, shake on the hit frame only | client | none | `Kit.flash` 0.05-0.1 s; `Kit.shake` | 1 |

## Timing
| Hand-over | Values (source) |
|---|---|
| Arm -> fire | sigils on before and during the whole volley (ICE-BARRAGE) |
| Charge start | first spark 0.05-0.08 s; ring and motif readable by 0.3 s (LOVE) |
| Support joins | +0.1 s (LOVE VFX2 after the ring); +0.5 s (JOYBOY flame after crackle); skin 0.15 / core 0.55 / floor 1.6 s (GALACTIC) |
| Charge -> hit | windows close 1.3-1.4 s; thinning 1.4-1.7 s; cue 1.7 s; brightest frame +0.09-0.13 s (LOVE) |
| Hit -> body -> residue | flash < 0.3 s; body 0.3-1.0 s; residue > 1.0 s; clear 2.8 s after the cue (LOVE) |
| Shot -> shot | irregular steps 0.3 / 0.3 / 0.6 / 0.4 / 0.2 s (ICE-BARRAGE) |
| Exit order | bright parts first, dark and residue last (ORB, GALACTIC core 1.6 s then floor 2.0 s) |

## Worked combination A: LOVE-SKILL (vortex + lightning + motif -> explosion -> dark residue)
Built from evidence (`../references/love-analysis.md`).
| Phase | Time | Hero | Support | Palette | Budget |
|---|---|---|---|---|---|
| Charge | 0-1.35 s | ring swirl (17 tangent carriers) + heart 7 studs up | lightning, stars, rocks (VFX2 from 0.1 s), centre glow 0 -> 35 over 2 s | brown-black -> magenta, white heart #ffaaff | about 3,000 alive |
| Withdrawal | 1.4-1.7 s | nothing (pale small mass) | windows closed | dimming | falling |
| Hit | 1.7-1.83 s | whiteout 30-35 studs, 70-80 stud shafts | rings, splash blobs with LE -5 rims, black ShockwaveB | white core over #ff59ef | 64 layers, 822 particles |
| Body | +0.2-0.9 s | pink spray 45-60 studs | black-rimmed blobs, rocks | #c91aa5 / #ff21e3 with black | lifetime band 0.3-1.0 s |
| Residue | +1.0-2.8 s | dark smoke | petals, grey ground smoke | #47134b -> #000000 | lifetime band > 1.0 s |
Why it works: one hue family for all three categories; each phase has one hero; the 0.3-0.4 s withdrawal separates charge from hit; all categories sit on one root (ring carriers, VFX2, impact attachments). Weak point: on a dark backdrop the dark residue vanishes (`evidence/ref/LOVE-SKILL/s07_impact_all_bands_dark.jpg`).

## Worked combination B: ICE-BARRAGE (sigils + ice hit-scan + mist linger)
Built from evidence (`../references/studies/ice_arzie_study.md`, `ice.md`).
| Phase | Time | Hero | Support | Palette | Budget |
|---|---|---|---|---|---|
| Armed | always on | sigils, about 10 studs | none | royal blue with runes on dark (r15) | rate 17.2 x life 1.17 per sigil |
| Shot n | delays 0, 0.3, 0.6, 1.2, 1.6, 1.8 s | impact orb 25-35 studs, peak 0.09-0.11 s | muzzle flash on the same frame, stream | impact #719cff / #3271ff, stream #252f59-#425776 | 64 layers, 568 burst per shot |
| Shatter | +0.2-0.4 s per shot | shards | dark fragments | same hue, darker | inside the shot |
| Linger | to about 1.3 s (glints), about 2 s (mist) | glints | mist #b0d1ff | lightest value | about 1,100 in flight when shots 5-6 overlap |
Why it works: one template copied six times, so all shots share palette and anchors; the sigils are the only always-on element and never compete with the impact orb; irregular steps read as a volley. Weak point: the mist is too faint on the sky; two impacts overlapping at 1.64 s merge into one blob.

## Worked authoring decision
**Request:** "fire ultimate: a fire vortex charges around me, lightning cracks through it, then a huge explosion leaves the ground burning."
- **Gameplay need:** a 2-3 s ultimate with a clear wind-up, a single hit frame and an aftermath zone that shows where it is still dangerous.
- **Technique:** LOVE structure with fire materials: charge = tangent-carrier ring with `flame_8x8` / `smoke_puff_8x8` (`vortexes.md`), fire-coloured lightning as support (`lightning.md`), withdrawal dip, one-frame explosion (`explosions.md`), then a burning ground zone (`environmental.md` floor stack with flames) as the single residue.
- **Shared palette:** charge dark red-brown -> orange; hit white-yellow core over orange; residue dark smoke and low flames. Lightning orange-white, not blue (proposal; LOVE keeps its lightning in the hero hue).
- **Anchors:** one root at the caster's feet: ring carriers, a centre attachment for lightning, the explosion on the same root, the burning zone spawned at the same CFrame on the hit frame.
- **Cue timing:** ring 0-1.35 s; lightning from 0.1 s; windows end 1.3-1.4 s; hit 1.7 s with `Kit.flash` and `Kit.shake`; burning zone spawned on the hit frame, its floor discs growing 1.2-1.6 s while the explosion body fades.
- **What the player reads at distance:** a turning fire ring with orange crackles, a brief dimming, a white flash, then a burning circle on the ground.
- **Budget split:** charge about 3,000 alive (LOVE level, ultimate band 800-3,500); hit about 800; zone in the aura band (300-900). The charge and the zone never overlap.
- **When another technique fits better:** a fast skill (under 1 s) drops the charge ring and uses `charge-ups.md`; a ranged version uses the ICE-BARRAGE volley pattern with fire shots.

## Adaptations
- **Tested (reference): a combination phase becomes its own effect.** LOVE's charge ring -> VOIDSTORM persistent storm (retime x2.66, scale 1.92, darker); compare `evidence/ref/LOVE-SKILL/s03_ring_only_top.jpg` with `evidence/ref/VOIDSTORM/r13_top_steady.jpg`.
- **Tested (reference): one template x N.** ICE-BARRAGE = six ICESHOT copies with different delays and positions (`evidence/ref/ICE-BARRAGE/r08_side.jpg`).
- **Tested (reference): recolour the whole combination.** ARZIE-PURPLE -> ARZIE-BLUE: every layer including the callout and the twins shifted together (`evidence/ref/ARZIE-BLUE/r02_close_slow.jpg`).
- **Proposed (untested): projectile -> explosion -> zone** (FIREBALL travel, MAINEXP-size explosion on `onHit`, burning zone). No reference shows the three together.
- **No direct example:** two elements of opposite hue as co-heroes (fire + ice, light + dark). Nearest: LQ-RAINBFLAME's multi-hue fire, whose blue birth keys never read (`fire.md`); needs a test of whether a split palette still gives one hero per phase.

## Build sketch with VFXKit
Sketch, not yet run in Studio.
```lua
local VFX = game.ReplicatedStorage.VFXSkill
local Kit = require(VFX.VFXKit)

-- templates built by the category builders (see vortexes.md, lightning.md, explosions.md, environmental.md)
local charge, crackle, blast, zone -- Models

local function fireUltimate(track: AnimationTrack, hrp: BasePart)
	local feet = hrp.CFrame * CFrame.new(0, -2.5, 0)
	local cues = {
		{ t = 0.00, fn = function() Kit.spawn(charge, feet) end },                        -- ring windows end 1.3-1.4 s
		{ t = 0.10, fn = function() Kit.spawn(crackle, feet, { weldTo = hrp }) end },     -- support joins (+0.1 s)
		{ t = 1.70, fn = function()                                                       -- after the 0.3-0.4 s dip
			Kit.spawn(blast, feet)
			Kit.flash({ Brightness = 0.35, Tint = "#ffe9d0", In = 0.02, Out = 0.1 })
			Kit.shake(0.8, 0.3)
			Kit.hitStop(track, 0.08)
		end },
		{ t = 1.72, fn = function()                                                       -- residue owner, starts under the blast
			local z = zone:Clone(); z.Parent = Kit.container(); z:PivotTo(feet)
			local h = Kit.loop(z)
			task.delay(6, function() h:Stop() end)
		end },
	}
	Kit.syncToTrack(track, cues)
	track:Play()
end
```
`Kit.syncToTrack` follows the animation's TimePosition, so the cues stay on the pose even with hit-stop and speed changes. The 1.70 s hit and the 0.10 s support entry are LOVE's numbers; the zone at +0.02 s and the 6 s life are proposals. Hit-stop is not in any reference; 0.08 s sits inside the 0.04-0.08 s proposal in `multi-hit-combat.md`.

## Common mistakes
| Mistake | Visible symptom | Fix |
|---|---|---|
| Each category keeps its own palette | effects look pasted together | one hue family; support takes the hero's hue (LOVE magenta lightning) |
| Two heroes in one phase | noise, nothing reads (CARNAGE) | one hero per phase; support smaller and dimmer |
| No hand-over gap | charge and hit merge; no punch | 0.3-0.4 s withdrawal before the hit (LOVE) |
| Hard cut between phases | pop | overlap by lifetime bands |
| Categories on separate roots and timers | drift apart, desync under lag or hit-stop | one root, shared anchors, one cue list (`Kit.syncToTrack` or `Kit.timeline`) |
| Budget summed instead of phased | over budget at the overlap | plan the overlap window; drop supporting layers to Tier 2-3 |
| Two residues | two effects ending separately | one residue material |
| Volley on an even beat | metronome feel | irregular steps (ICE-BARRAGE) |

## Quality checks
Rubric criteria: `../evaluation/rubric.md`.
| Check | Pass | Rubric criterion |
|---|---|---|
| Palette | every phase's colours sit on one ladder | Colour and lighting |
| Hero per phase | in each phase one shape is largest and brightest | Shape and silhouette |
| Hand-over | dip or overlap between phases; no pops | Timing and impact |
| Hit frame | all hit layers on one frame; whiteout about 0.1 s | Timing and impact |
| Coherence | categories read as one effect on the wide sheet | Artistic direction |
| Motion | each phase has its own motion type (swirl, radial, drift) | Motion |
| Depth | supporting layers behind the hero (ZOffset plan) | Layering and depth |
| Cost | peak of the overlap window inside the ultimate band (800-3,500 alive); quality 1 keeps every hero | Technical quality and optimisation |

## Combines with
| Pair | Hand-over (source or proposal) |
|---|---|
| `vortexes.md` -> `explosions.md` | ring windows end, 0.3-0.4 s dip, one-frame hit (LOVE) |
| `magical-abilities.md` -> `ice.md` / `projectiles.md` | sigil armed loop, shots on staggered delays (ICE-BARRAGE) |
| `lightning.md` + `auras.md` | crackle first, flame aura joins at +0.5 s (JOYBOY) |
| `dark-energy.md` -> callout | blast 0.12-0.4 s, callout alone 0.8-1.13 s (ARZIE) |
| `projectiles.md` -> `projectile-impacts.md` -> `environmental.md` | impact spawned in `onHit`, zone on the same frame (proposal) |
| `charge-ups.md` -> `beams.md` | charge withdraws, beam starts on the release frame (proposal; see `ultimates.md`) |
| `transformations.md` -> `auras.md` | transformation burst ends, aura loop starts under its residue (proposal) |
