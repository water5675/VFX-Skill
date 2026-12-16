# Reading a short brief

Most requests are three or four words: "realistic water vortex", "fire aura", "ice slash". The user expects what a
senior Roblox VFX artist would make from those words, the first time, without being asked anything. This page turns
the words into decisions. Do it at step 1 of the workflow, before `craft/choose-a-recipe.md`.

A wrong reading wastes the whole build, however good the craft: the whirlpool's first four versions were a
standing water spout, built well, and the wrong thing (`examples/DemoMaelstrom.md` section 1).

## 1. Decide the form first (the noun)

The form is the shape the effect takes in space: lying on the floor, standing up, round a body, along a line. Take the
form that Roblox VFX showcase clips use for that name (the practice and showcase clips creators post), not the
dictionary sense and not another engine's default. Write it as one sentence at the top of the brief before step 2,
for example: "a flat whirlpool lying on the floor, a ring of turning water round a black hole, about 18 studs
across".

Nouns with more than one form:

| Words in the ask | Default form | Another form only when the words say so |
|---|---|---|
| vortex, whirlpool, maelstrom, drain (water or any liquid) | a flat whirlpool on the floor: `craft/recipes/whirlpool.md` | "spout", "tornado", "column", "rising": a standing funnel. "portal", "on the wall": the whirlpool stood upright |
| vortex (energy, dark, wind, no element) | a flat swirl round a centre at the target point: the whirlpool's structure in the element's materials | "around me", "aura": the storm-aura's gyre round the body |
| tornado, twister, cyclone, water spout | a standing funnel, wider at the top, turning: storm-aura funnel wall | |
| portal, gate, rift | upright ring with a lit or dark inside, opens and closes | "floor portal", "summoning circle": flat |
| shield, barrier, bubble | a dome round the caster | "wall": a flat upright plane |
| aura | a body effect on a character | "floor aura": a floor seal round the feet |
| domain, field, zone | a big area round the caster: floor seal, walls, a crowning motif | |
| beam, laser | a channelled line from the hand to a target | |
| orb, ball, sphere | a held globe; thrown only if "throw", "shoot", "fireball" | |
| meteor, comet | a projectile from the sky, then a crater explosion | |

Everything else: the "Common asks" table in `craft/choose-a-recipe.md`.

If two forms are equally common and the words do not decide, build the default and name the other form in one line
of the delivery message ("If you meant a standing water spout, say so and I will build that"). Never ask before
showing a first version.

## 2. Read the adjectives as material and finish

| Word | What it means in the build |
|---|---|
| realistic | the real material's look and physics, still made of light: for water, translucent blues with moving caustic light inside (Detail), edges that never repeat (Warp), a dark depth, white only in foam and crests, droplets that fall under gravity, no outlines. It does not mean photographic or dull |
| anime, stylised, toon | crisp hard shapes, dark ink partners, the frame devices round the hit (`craft/frame-devices.md`) |
| epic, insane, OP, ultimate | bigger, longer, with escalation and a camera event (`craft/the-bar.md`, rhythm) |
| simple, clean, subtle | fewer layers and less screen share, still three scales of detail and motion every frame |
| dark, void, corrupted / holy, divine / an element | the category file (`categories/INDEX.md`) |
| a colour | move the whole value ladder to it, keep its darks |

## 3. Search the materials before making any

1. **The packs first.** The reference library (`references/reference-textures.md`) and the community packs
   (`references/texture-packs.md` and its contact sheets). Search by shape: ring, arc, swirl, specs, wisp, streak,
   caustic, smoke, flame. A themed pack may supply almost every texture.
2. **The beta on top**, when the user's Studio has it (`craft/particle-beta.md`): Detail for a material inside a
   shape, Warp for living edges, AlphaErosion for dissolving. Detail maps must have their pattern in RGB: use
   `assets/beta_maps/`.
3. **Own textures last**, only for a shape no pack has. Name each one and the reason in the handoff.

The whirlpool shows the order: the four textures drawn for its first try were all dropped, and the approved build
uses pack textures plus one Detail map.

## 4. Fill the rest of the use card yourself

When the brief says nothing, take these and write them down as assumptions:

| Question | Default |
|---|---|
| One-shot or held | the noun decides: vortex, aura, domain, shield, field are held (start, loop, `Stop()` with a real end); slash, explosion, hit, burst are one-shots |
| Size | one character tall for body effects; 15-20 studs across for area effects |
| Camera | third person, 10-15 studs away, 30-60 degrees above |
| Floor for the first film | a dark floor for additive light effects; check on the light Baseplate before handoff |
| Colour | the element's own (water: navy, azure and cyan with white crests) |
| Start and end | grow out of the source and end with motion (drain, scatter, collapse), never a pop or a plain fade |
| Beta | use it if the user's Studio has it on, say so, and say what a live game shows without it |
| Sound | none unless asked; say so in the handoff |

## 5. Deliver, then ask one question

The first version shown is already at the bar (`craft/the-bar.md`): a short plain preview film, then one question
with its choices ("Is this the whirlpool you meant? Yes, polish it / Not quite"). Size, colour and form questions
come after the user has seen it, never before.

## 6. Worked example: "realistic water vortex"

1. **Form:** vortex + water = a flat whirlpool on the floor, not a spout.
2. **Adjectives:** realistic = caustic light inside the pool, warped edges, a navy depth and a black hole, white
   only in the inner crests, droplets that fall back under gravity.
3. **Materials:** pack soft rings, swirling rings, broken arcs, water specs and curled wisps; the Detail map
   `assets/beta_maps/detail_caustic.png`.
4. **Use card:** a held area effect, about 18 studs across; it opens out of the hole and drains into it with a spray.
5. **Recipe:** `craft/recipes/whirlpool.md`; module `examples/DemoMaelstrom.luau`.

Result: the approved Maelstrom, from its first preview film.
