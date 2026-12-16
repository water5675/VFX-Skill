# Choose a recipe

First read the brief with `craft/short-brief.md`: it decides the form (flat, standing, round a body, along a line),
the material words and the defaults a short ask leaves out. Then find the request below, open the recipe(s) it names in `craft/recipes/`, and start the layer table from them. The
category file (`categories/<name>.md`) still gives the references and the mechanism; the recipe gives the craft
(textures, numbers, layering, timing) that reached the demos' level. "Take" = what to copy as the starting point.
"Change" = what the new use needs that the demo does not have.

Every recipe is a demo built for one use. Re-colour it (the whole value ladder together), re-scale it (through its
parameters) and re-compose it (motif, timing, reactions). Rules for all of them: `craft/README.md`.

The recipes, in one line each:

| Recipe | Mechanism it proves | Status |
|---|---|---|
| `craft/recipes/slash.md` | a cut on a measured blade arc; needle fan hit; held line; residue | approved by the client |
| `craft/recipes/explosion.md` | stepped airborne charge, dip, 3-frame torn whiteout, cloud body, tail; honest floor radius | lead 76, not judged by the client |
| `craft/recipes/aura.md` | a persistent body effect in six tiers (skin, volume, floor, orbit, sparkle, light), meter and states | approved by the client (75) |
| `craft/recipes/orb.md` | a held globe of light with states told by structure, events (summon, surge, release, cancel), floor seal | 75 |
| `craft/recipes/projectile.md` | tell, launch, head across the travel line, closed wake, dip + flash, area hold with countdown, break | 75 |
| `craft/recipes/ultimate.md` | a multi-stage cinematic on one cue clock; drawn bolts; storm cell; reading from inside; hit reaction | lead 76; staging source, not heart quality |
| `craft/recipes/storm-aura.md` | a big domain aura (about 70 studs across, 46 tall) in designed zones: turning funnel wall, precessing gyre, focal heart, a crowning eye made of light, the wearer's power, polyline lightning, heartbeat and surge | **THE BAR**: approved by the client as the level every effect reaches unprompted (`craft/the-bar.md`) |
| `craft/recipes/whirlpool.md` | a flat water vortex on the floor from pack textures, made water by the particle beta (caustic Detail, warped edges, eroding arcs); two darks framing one hot band; opens out of the hole, drains into it with a spray | approved by the client from its first film; needs the Studio beta to read as water |

Whatever recipe you start from, the target level is the Storm Eye's (`craft/the-bar.md`). Read `storm-aura.md`
sections 0 and 1 for every effect: they show what the first build must already contain.

## By category (the 26 files of `categories/INDEX.md`)

| Category | Start from | Take | Change |
|---|---|---|---|
| Slashes | slash | the whole method: cue at the fastest tip frame, crescents sized from the measured tip radius and aimed per spawn, five-band line, needle fan with ink copies in front, hold, rend, residue | the motif (the rend is this demo's), the hue ladder, R / L / k from your own clip and reach |
| Multi-hit combat | slash | hit vs miss templates, lite contact for the 2nd+ target, one camera event per cast on the finisher, clear time shorter than the next cue (cut 1 lives x 0.72-0.75) | the rhythm per hit; grade the hits (`k` 1 to 1.25 on the finisher); a volley of shots adds projectile's launch and burst |
| Ground impacts | explosion (floor layers) + orb (floor seal) | edge on R by drawn fraction, ring ZOffset near the floor (0.6), hollow ring textures, shock front that runs and stops on R, dark disc under light lines | the event is on the floor: less airborne body, more floor fire, cracks and dust; mass still goes up, not out |
| Explosions | explosion | stepped charge with overshoot, dip, 16 torn sheets for 3 frames, three-hue full-cell cloud body at negative LE, three time bands, Grain and haze | close its open gaps: a torn, lop-sided outline; an airy mid phase with thrown mid pieces; a second shape after the hit |
| Projectiles | projectile | template split per phase spawned on real events, head across the travel line (face, rim, corona, fins), closed wake + hot line + hard dark blade, dip frame from a look-ahead ray | element textures and hue; the wake's blend chosen by the game's maps; the far-reader needle if the caster watches from far |
| Projectile impacts | projectile (BURST, SURFACE, STUB) + slash (contact) | dark frame, 2-3 white frames inside larger coloured and dark shapes, turning mass, nova to the area radius, sparkle field; needles you can count | one picture per outcome (character, wall, miss); size by the gameplay radius |
| Beams | slash (held line, beams) + ultimate (drawn bolt strips) + orb (lash) | beams on Y-flowing catalogue strips, snap-open widths (0.01-0.02 s), scrolling bands (TextureSpeed 5-9), hot thin core over a wide soft band over an ink edge, dark shade behind | **no demo is a channelled beam**: length, hold time, end impact and the source are new; film it side-on and head-on early. Status: not established |
| Charge-ups | explosion (charge 0-0.92) + orb (summon, intake streams) | steps that snap with 18 ms overshoot, each beat adds a new kind of thing, converging flecks into the core before the dip, intake beams curving in | the length of the charge = the use's dodge or cast window; what it hands off to |
| Ultimates | ultimate (staging) + explosion (the hit) + `craft/cinematics.md` | one cue clock, overlapping phases, a read taught small then paid big, darken before the hit, staggered brief shapes, inside template, tail in sparser windows | the heart: make the drawn body the main form, white only in a small core (the ultimate's open gap) |
| Cinematic sequences | `craft/cinematics.md` + ultimate | the clock, camera feel numbers, hit-stop on the body clip only | the camera plan per shot; see cinematics for splines and restore |
| Domain auras, fields, big persistent effects round one character | storm-aura (+ aura for the body tiers) | the zones (floor seal, body, near volume, structure, centre, crown, events), carriers turned in code on unrelated periods, the gyre, the focal heart in front of a dark mass, a crowning motif that acts on the beat, heartbeat plus surge with an inhale, the body shell and outline-only Highlight | the signature structure, the motif and the hue: never the gyre, the eye or the hexagram again; the size from the brief |
| Auras | aura | six tiers wrapping the body, ~160 tongues/s at LE 1 with an outline flipbook at 12/s, mild dark partners, staged start-up, timed end and break, meter by structure | the motif in orbit (crescents are this demo's), the hue (author additive hues past the target), close its open gaps: motion and sparkle beside LQ-SAIYAN, the timed end |
| Transformations | aura (steady state, start-up "in layers") + explosion (the burst) | start-up order skin -> core -> flame -> outline -> floor -> orbit over ~1-1.3 s; a burst with a dip and a torn whiteout | the reveal beat between them; the character's pose and a camera event on the reveal only |
| Energy orbs | orb | globe of lines (no sphere mesh), negative-LE body, constant small white core, three scales, rings as dim ribbon + thin hot line, events, floor seal | beat its open gap: the body must read lit at low states (the box gains light, not a dark glass ball) |
| Healing | aura (body tiers, sparkle) + orb (floor seal, states by structure) | see-through layers on the body, a floor seal on the heal radius, rising motes | no damage language (no needles, no dark frame); a reward beat instead of a hit. Status: no demo |
| Lightning | ultimate (`bolt()`, side bolts, after-strikes) | drawn strips on camera-facing beams, three strip shapes in 0.2 s, 0.04 s pale first frame, soft halo + slate shade behind, three grades, stagger one every ~0.02 s | host and target; preload strips (a beam without its texture draws a slab); film on dark first |
| Fire | explosion (bodies, embers, smoke) + aura (flame tongues) | full-cell cloud textures stacked in hue and depth; tongues with Speed against upward Accel and Drag; embers up, hang, fall | never fire flipbooks as a body (quarter-cell, empty after 6-8 frames); smoke translucent and warm |
| Ice | projectile | shade-blue soft twins, ink crisp shapes, crystal accents at low emissive, snap-and-hold stakes with 14 % overshoot, glFall pieces | the hero object's role; white only on cracked or breaking pieces |
| Wind | slash (streaks, speed lines, dashes) + aura (motion classes) | VelocityParallel streaks with negative Squash, speed lines at Rotation 90, drag so they shoot then decelerate | wind has no body: the read is streak direction and a dust or leaf carrier. Status: no demo |
| Water | whirlpool (water on the floor, with the beta) + orb (tide, waterline, slosh) + aura (strands) | caustic Detail inside soft shapes, warped edges, a dark depth, white only in crests, droplets under gravity; without the beta: negative-LE body that cannot bloom white, waterline line, ripple flipbooks | splashes, waves and standing water have no demo; build them from the whirlpool's materials |
| Dark energy | slash (ink partners, violet ladder) + orb (navy halo) | dark as a partner, never the body; violet / navy ladders with white-clipped cores | keep it light: a "void" effect still needs hot cores, or it is a black hole (orb b6b) |
| Holy energy | aura (sparkle, light) + ultimate (pillar, gold rules) | gold bodies below Emissive 6 (above it reads lemon-white), white only in cores | a pillar read from far; halos as beams or thin rings, not a hoop. Status: no demo |
| Magical abilities | orb (lines of light, rings, seal) + slash (accents) | broken arcs and fine rims instead of a drawn circle picture; dotted flipbooks at Br 8-10 | a sigil is a drawn picture only if it is a catalogue texture; animate it (turning copies, ripples) |
| Portals | orb (rings, globe outline) + aura (orbit) | rings as dim ribbon + hot thin line on unrelated periods; navy halo framing a lit inside | open and close events with anticipation; what is seen through it. Status: no demo |
| Vortexes | whirlpool (a flat vortex on the floor) + aura (floor swirl 250-310 deg/s, three speed classes) + orb (intake streams) | everything turning one way at three speeds, rising toward the centre; pieces that shrink over life (the pull); an opening out of the centre and a drain into it | decide the form first (`craft/short-brief.md`): flat on the floor by default, a standing funnel only when asked; a water vortex has a black hole beside a white-hot band, an energy vortex may have a lit centre |
| Environmental | ultimate (storm cell, rain veils, charged ground) + aura (sparkle field) | sectors that drift, light inside the volume behind dark puffs, belly in the player's frame, thinning windows | it runs for minutes: budget per area, no shared period, nothing that whites the screen |
| Combining categories | the recipes of each part + ultimate (the clock) | one clock for all parts; each part keeps its own recipe's rules | hand-offs: the end of one part is the anticipation of the next |

## Common asks

| Ask | Start from | Notes |
|---|---|---|
| "orb", "energy ball", "rasengan" | orb | thrown: projectile for the flight, orb for the body |
| "fireball" | projectile + explosion (fire bodies) | a body across the travel line; impact from explosion's hit, small |
| "beam", "laser", "kamehameha" | explosion (charge) -> slash (held line) -> projectile (burst) | no demo is a channelled beam: say "not established" in the scorecard |
| "charge", "power up", "wind-up" | explosion (stepped charge) + orb (summon) | each beat adds something new; snap, do not tween |
| "ground slam", "stomp", "AoE on the floor" | explosion (floor layers, edge on R) | the floor is a designed seal; mass goes up |
| "sword combo", "katana", "claw" | slash | measure R from your own clip; one camera event per cast |
| "aura", "power-up mode", "rank aura" | aura | the body inside the light; meter by structure |
| "rare aura", "Sol's RNG aura", "1 in millions" | storm-aura (the bar) + aura section 10 | one nameable icon that acts, a roll cutscene as the start-up, one colour rule; never a studied aura's motif |
| "transformation", "awakening" | aura start-up + explosion hit | see Transformations above |
| "lightning strike", "thunder" | ultimate (`bolt()`) | film on dark first |
| "cutscene ultimate", "domain", "special move with a cinematic" | ultimate + explosion + `craft/cinematics.md` | read cinematics fully, including the Hollow Purple lessons |
| "dash", "air slash" | slash (streaks, speed lines) | no body; streaks and a dust carrier |
| "water vortex", "whirlpool", "maelstrom", "realistic water vortex", "drain" | whirlpool | flat on the floor; held, with `Stop()` draining it; needs the beta for the water look (`craft/particle-beta.md`) |
| "water spout", "tornado", "typhoon" | storm-aura (funnel wall) + whirlpool (materials, the foot) | a standing funnel; not established |
| "portal", "rift" | whirlpool stood upright + orb (rings) | opens and closes; what is seen through it |
| "heal zone", "buff field" | aura + orb (floor seal) | no damage language |
