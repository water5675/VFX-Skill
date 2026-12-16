# Category index

Find the category by what the requester asks for, load that one file, then the files in its "Combines with" table only when the request needs them. Reference keys point to `../references/effects/<KEY>.md` (read), `../references/layers/<KEY>.md` (layer tables), `../references/inventory/<KEY>.json` and `evidence/ref/<KEY>/`. KIT-SELFTEST is not a reference effect: its sheets are in `evidence/tests/KIT-SELFTEST/`.

Status column: **ref** = a reference effect of this kind exists in the library; **partial** = the parts exist, not the whole; **none** = no direct example, the file builds from the nearest evidence and says so.

**The category gives the mechanism; the job gives the design.** Two requests in the same category (a basic combo hit and a finisher; a cosmetic aura and a buff aura) need different weight, timing, extents and reactions. Before reading a category file, fill the use card (`../references/use-and-context.md` section 2) and find the job in its table "Same category, different jobs" (section 6b). The category files describe how the references are built, not what your effect should be.

**The recipe gives the craft (1.2.0).** Each category file opens with a "Start from" line naming the demo recipe(s) in `../craft/recipes/` to build from; `../craft/choose-a-recipe.md` has the full table with what to take and what to change. Read `../craft/README.md` before any layer.

## Requests by category

### Attacks
| Category | Request phrasings | Load | Nearest reference keys | Usually combines with | Status |
|---|---|---|---|---|---|
| Slashes | "sword slash", "katana swing VFX", "claw swipe", "crescent cut", "weapon trail on the swing", "anime slash" | `slashes.md` | CHARA-SLASH1, CHARA-SLASH2, CHARA-COMBO, CHARA-RIG, TRAIL-5, TRAIL-8 | `multi-hit-combat.md`, `cinematic-sequences.md`, an element file for the hue | ref |
| Multi-hit combat | "3-hit combo", "barrage of punches", "rapid stabs", "combo finisher", "flurry", "volley of shots" | `multi-hit-combat.md` | CHARA-COMBO, CHARA-RIG, ICE-BARRAGE, ICESHOT-1..6 | `slashes.md`, `projectile-impacts.md`, `cinematic-sequences.md` | ref |
| Ground impacts | "ground slam", "stomp", "landing impact", "AoE ring on the floor", "earth crack", "shockwave on the ground" | `ground-impacts.md` | ARZIE-PURPLE, ARZIE-BLUE, LOVE-SKILL, CARNAGE, ORB, FIREBALL | `explosions.md`, `charge-ups.md`, `ultimates.md` | ref |
| Explosions | "explosion", "big boom", "blast on impact", "nuke", "detonation", "magic burst", "fireball blows up" | `explosions.md` | LOVE-SKILL, MAINEXP, CARNAGE | `ground-impacts.md`, `fire.md` / `dark-energy.md` for the look, `cinematic-sequences.md` | ref |
| Projectiles | "fireball", "energy bolt", "ice shard shot", "thrown orb", "homing missile", "bullet trail", "arrow with a glow" | `projectiles.md` | FIREBALL, ICESHOT-1, TRAIL-5, TRAIL-8, TRAIL-9 | `projectile-impacts.md`, `energy-orbs.md`, element files | ref |
| Projectile impacts | "what happens when the bolt hits", "hit spark", "impact on a wall", "shatter on contact", "bullet hit" | `projectile-impacts.md` | ICESHOT-1..6, ICE-BARRAGE, MAINEXP, FIREBALL | `projectiles.md`, `explosions.md` (big hits) | ref |
| Beams | "laser beam", "kamehameha", "energy stream", "channelled ray", "tether between two players", "death ray" | `beams.md` | VOIDSTORM, ORB, AQUA-AURA, GALACTIC-AURA, LQ-KURAMA, LQ-SUSANOOARMS, LQ-ATOMIC, LQ-BINARY404, LQ-SAFE | `charge-ups.md`, `projectile-impacts.md`, `lightning.md` | none (as main effect) |
| Charge-ups | "charging energy", "power gathering into the hands", "wind-up before the attack", "spell cast build-up", "telegraph", "particles sucked in" | `charge-ups.md` | LOVE-SKILL, JOYBOY, ORB, LQ-KURAMA | `explosions.md`, `beams.md`, `ultimates.md`, `vortexes.md` | ref |
| Ultimates | "ultimate ability", "super move", "multi-stage finisher", "domain expansion", "screen-filling special", "boss ultimate" | `ultimates.md` | LOVE-SKILL, ICE-BARRAGE, ARZIE-PURPLE, CARNAGE, JOYBOY | `charge-ups.md`, `explosions.md`, `cinematic-sequences.md`, `combining-categories.md` | none (whole) |
| Cinematic sequences | "camera shake on hit", "hit-stop / freeze frame", "slow-mo finisher", "sync VFX to my animation", "cutscene for the ultimate", "screen flash" | `cinematic-sequences.md` | CHARA-RIG, CHARA-COMBO, LOVE-SKILL, KIT-SELFTEST | `slashes.md`, `multi-hit-combat.md`, `ultimates.md` | none (camera) |

### States and bodies
| Category | Request phrasings | Load | Nearest reference keys | Usually combines with | Status |
|---|---|---|---|---|---|
| Auras | "power aura", "glowing outline", "aura around my character", "super saiyan aura", "idle effect on the body", "rank / VIP aura" | `auras.md` | R6-AURA, GALACTIC-AURA, AQUA-AURA, KING-AURA, MONARCH-DAGGER, MONARCH-FLAMES, LQ-SAIYAN, LQ-SUSANOOARMS, LQ-POWER-DROP | element files, `transformations.md`, `lightning.md` | ref |
| Transformations | "transform into a new form", "power-up mode", "awakening", "go berserk", "evolve", "form change with a burst" | `transformations.md` | JOYBOY, LOVE-SKILL, R6-AURA, GALACTIC-AURA, MONARCH-DAGGER, LQ-SAIYAN, AQUA-AURA, LQ-POWER-DROP | `charge-ups.md`, `auras.md`, `cinematic-sequences.md` | none |
| Energy orbs | "energy ball", "floating orb", "rasengan", "spirit bomb", "orb that follows me", "pickup orb", "orbiting spheres" | `energy-orbs.md` | ORB, FIREBALL, LQ-SNOWFLAKES | `projectiles.md`, `charge-ups.md`, `magical-abilities.md` | ref |
| Healing | "heal spell", "regeneration", "health pickup", "heal an ally", "healing zone", "revive" | `healing.md` | AQUA-PART, LQ-WHITEWINGS, KING-AURA, LQ-PURP, R6-AURA, LQ-ROMANTICBLOOM, ICE-BARRAGE | `auras.md`, `holy-energy.md`, `ground-impacts.md` (zone ring) | none (heal) |

### Elements and looks
| Category | Request phrasings | Load | Nearest reference keys | Usually combines with | Status |
|---|---|---|---|---|---|
| Lightning | "lightning strike", "electric crackle on the body", "stun shock", "chain lightning", "thunder from the sky", "red / black lightning" | `lightning.md` | JOYBOY, LOVE-SKILL, VOIDSTORM, LQ-KURAMA, KING-AURA, LQ-SUSANOOARMS, LQ-THUND | `auras.md`, `charge-ups.md`, `beams.md` | ref |
| Fire | "fire aura", "flaming fist", "burning ground", "fire breath", "blue soul fire", "meteor tail" | `fire.md` | FIREBALL, MAINEXP, LQ-SAIYAN, LQ-FIREFIST, LQ-RAINBFLAME, LQ-FLAMECROWN, MONARCH-FLAMES, LQ-PUMPK | `projectiles.md`, `explosions.md`, `auras.md` | ref |
| Ice | "frost bolt", "frost nova", "ice spikes", "freezing aura", "snowfall", "ice barrage from sigils" | `ice.md` | ICESHOT-1, ICESHOT-2, ICE-BARRAGE, LQ-FROZENBLOOM, LQ-SNOWFLAKES | `projectiles.md`, `projectile-impacts.md`, `ground-impacts.md` | ref |
| Wind | "wind blast", "dash burst", "air slash", "updraft / jump pad", "leaves in the wind", "wind aura" | `wind.md` | FIREBALL, KING-AURA, ICESHOT-1, CHARA-SLASH1, MONARCH-FLAMES, LQ-ROMANTICBLOOM | `slashes.md`, `vortexes.md`, `projectiles.md` | partial |
| Water | "water aura", "bubbles", "splash on landing", "floor ripple", "rain of droplets", "underwater feel" | `water.md` | AQUA-AURA, AQUA-PART, LQ-WATERBUBBLETRIO, LOVE-SKILL | `auras.md`, `ground-impacts.md`, `environmental.md` | partial |
| Dark energy | "void magic", "shadow aura", "black hole", "corruption smoke", "arise / summon from shadow", "evil purple blast" | `dark-energy.md` | VOIDSTORM, ARZIE-PURPLE, ARZIE-BLUE, LOVE-SKILL, LQ-DARKROGER, LQ-BLINDOBSESSION, CARNAGE, GALACTIC-AURA, ORB | `explosions.md`, `vortexes.md`, `auras.md` | ref |
| Holy energy | "holy light", "divine smite", "angel wings", "halo", "judgement pillar", "sacred sigil" | `holy-energy.md` | KING-AURA, LQ-PURP, LQ-WHITEWINGS, LQ-REDWINGS, LQ-SAFE, LQ-AETHER, R6-AURA | `beams.md` (pillar), `auras.md`, `healing.md` | partial |
| Magical abilities | "arcane spell", "magic circle when I cast", "rune sigil", "summoning circle", "time magic", "themed pictogram spell" | `magical-abilities.md` | ORB, ICE-BARRAGE, R6-AURA, LQ-TIMEKILLINGA, LQ-ANON, LQ-AETHER, LQ-BINARY404, LQ-FLAMECROWN | `charge-ups.md`, `energy-orbs.md`, `portals.md` | ref |

### World and space
| Category | Request phrasings | Load | Nearest reference keys | Usually combines with | Status |
|---|---|---|---|---|---|
| Portals | "portal", "teleport effect", "rift in space", "summoning gate", "warp in / out", "dimension door" | `portals.md` | R6-AURA, ORB, VOIDSTORM | `magical-abilities.md`, `vortexes.md`, `transformations.md` | none (portal) |
| Vortexes | "tornado", "whirlpool", "swirling vortex", "black hole pull", "spinning storm", "suction" | `vortexes.md` | VOIDSTORM, LOVE-SKILL, CARNAGE, GALACTIC-AURA | `wind.md`, `dark-energy.md`, `charge-ups.md` | partial |
| Environmental | "ambient particles in the map", "storm over the arena", "fog zone", "floating embers in a room", "boss arena field", "idle area effect" | `environmental.md` | CARNAGE, VOIDSTORM, AQUA-PART, ICE-BARRAGE | element files, `vortexes.md`, `ultimates.md` (domain) | partial |
| Combining categories | "fire + lightning slash", "an effect that mixes two elements", "chain these effects together", "one ability with several parts" | `combining-categories.md` | LOVE-SKILL, ICE-BARRAGE, CHARA-COMBO, ICESHOT-1 | any two category files | ref |

## Which category is my request
| Request sounds like | Load first | Then | Why |
|---|---|---|---|
| "fireball" | `projectiles.md` | `fire.md`, `projectile-impacts.md` | a travelling thing first; element sets the look |
| "fire explosion" | `explosions.md` | `fire.md` | the shape is an explosion; fire is the texture family |
| "lightning slash" / "ice slash" | `slashes.md` | the element file | the swing and its timing lead |
| "energy ball I throw" | `projectiles.md` | `energy-orbs.md` | travel and hit decide the build; the orb is the body |
| "energy ball I hold / that floats" | `energy-orbs.md` | `charge-ups.md` | no travel; the orb is the whole effect |
| "kamehameha" | `charge-ups.md` | `beams.md`, `projectile-impacts.md` | warning, then a beam, then the hit end |
| "aura that appears when I power up" | `transformations.md` | `auras.md` | the reveal is a transformation; the steady state is an aura |
| "power aura" (no change of form) | `auras.md` | the element file | persistent body effect only |
| "ground slam" vs "explosion" | `ground-impacts.md` if the floor is the subject; `explosions.md` if the burst in the air is | the other one | the read is floor ring vs volume |
| "AoE / zone on the floor that stays" | `environmental.md` (or `healing.md` if it heals) | `ground-impacts.md` | lasting zones are environmental; a one-off ring is an impact |
| "tornado" | `vortexes.md` | `wind.md` | rotation is the build; wind sets the material |
| "black hole" | `vortexes.md` | `dark-energy.md` | pull and rotation lead; void is the look |
| "magic circle that shoots things" | `magical-abilities.md` | `projectiles.md`, `multi-hit-combat.md` | the sigil leads; shots are a volley |
| "teleport" | `portals.md` | `transformations.md` (cover beat) | the gate or the vanish leads |
| "ultimate" with one big hit only | `explosions.md` | `charge-ups.md`, `cinematic-sequences.md` | one stage is not an ultimate; use the ultimate file when there are 3+ stages |
| "domain / field that lasts" | `environmental.md` | `ultimates.md` | lasting arena effects; the ultimate file adds the entry and climax |
| "combo with a big final hit" | `multi-hit-combat.md` | `cinematic-sequences.md` | the combo rhythm leads; feel on the finisher |
| "hit-stop", "camera shake", "slow-mo" | `cinematic-sequences.md` | the attack file | camera feel lives in one place |
| "heal" vs "holy" | `healing.md` if it restores health; `holy-energy.md` if it damages or blesses | the other one | gameplay meaning first |
| "two elements at once" | `combining-categories.md` | both element files | rules for joining families |
