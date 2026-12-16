# Examples

What is in this folder, and what it is for.

| File | What it is |
|---|---|
| `DemoStage.luau` | The test stage: caster and target rigs, distance marks, Baseplate review lighting. Packed into the runtime model (`VFXSkill.Demos.DemoStage`). |
| `client/DemoRunner.luau` | A small client runner: keys that trigger the effect modules found in `VFXSkill.Demos`, a reset key and a quality key. |
| `DemoSlash.md`, `DemoExplosion.md`, `DemoAura.md`, `DemoOrb.md`, `DemoProjectile.md`, `DemoUltimate.md` | The written record of six worked effects: brief and use card, layer tables with the numbers, timing, every revision with its evidence, what was measured against the references, what is still open. Read them as worked decisions, not as recipes: each effect was designed from its own use. |
| `DemoSlash.luau`, `DemoExplosion.luau`, `DemoAura.luau`, `DemoOrb.luau`, `DemoProjectile.luau`, `DemoUltimate.luau` | The playable modules of those six effects (the first five back in the package since 1.1.0 pass 2b, `DemoUltimate` since the end of its revision, pass 2c (final)). Packed into the runtime model as `VFXSkill.Demos.<Name>`: `build()`, `play(...)`, `reset()`, a `KEY`. Runner keys 1 to 6 in `ORDER`. |

| `DemoStormEye.luau`, `DemoStormEye.md` | **The bar** (1.3.0): the Storm Eye aura, se5d, which the client named the quality every effect must reach unprompted (`craft/the-bar.md`, recipe `craft/recipes/storm-aura.md`). The module and its record (brief, every round's comment, versions, lessons). Not in the runner's `ORDER`; its API is `start(character, opts)`, `demo(opts)` (needs `DemoStage.build()`), `shot(name)`, `reset()`, with `opts.speed` for half-speed delivery films. Copied from `lab:demos/src/StormEye.luau` (no sync script entry: copy it by hand after a change). |
| `DemoMaelstrom.luau`, `DemoMaelstrom.md` | **The particle-beta example** (1.4.0): a flat water whirlpool from pack textures, made water by Detail, Warp and AlphaErosion; approved from its first film. Recipe `craft/recipes/whirlpool.md`. Needs the Studio beta to read as water (beta off: an energy portal). Does not use VFXKit: drop it in any ModuleScript on the client; API `start(pos, {scale, spin})` -> `{Stop, root}`, `demo(opts)`, `reset()`. Not in the runner's `ORDER`. Copied from `lab:demos/src/Maelstrom.luau` with a new header. |
| `DemoNinefold.luau`, `DemoNinefold.md` | **The top-tier aura** (1.4.13): Ninefold, nine foxfire fur tails, a foxfire fireball, a night pond, a burning wearer; twelve versions with the client. Recipe: `craft/recipes/aura.md` (top-tier section). Needs `Demos.NinefoldHero.Tail` (installed by `VFXInstall.content()`); the particle beta for its smoke and eroding fire. Not in the runner's `ORDER`; API `start(character, opts)`, `demo(opts)` (needs `DemoStage.build()`), `cam(name)`, `orbit(opts)`, `reset()`. Copied from `lab:demos/src/Ninefold.luau` (nf12b) with its history comments cut to fit the Source limit. |

**The bar** is the Storm Eye above. Watch its film (`lab:captures/demos/STORMEYE/se5d/`) or play its module before
judging any effect: the six demos below were built before it and sit below it.

**The six demos** (target 90 on the rubric; **none of the six reached it**; each scorecard holds its rounds):

| Order | Demo | Page | Scorecard |
|---|---|---|---|
| 1 | DEMO-SLASH (Violet Rend) | `DemoSlash.md` | `evaluation/scorecards/DEMO-SLASH.md` |
| 2 | DEMO-EXPLOSION (Solar Bloom) | `DemoExplosion.md` | `evaluation/scorecards/DEMO-EXPLOSION.md` |
| 3 | DEMO-AURA (Jadefire) | `DemoAura.md` | `evaluation/scorecards/DEMO-AURA.md` |
| 4 | DEMO-ORB (Tidal Core) | `DemoOrb.md` | `evaluation/scorecards/DEMO-ORB.md` |
| 5 | DEMO-PROJECTILE (Glacier Lance) | `DemoProjectile.md` | `evaluation/scorecards/DEMO-PROJECTILE.md` |
| 6 | DEMO-ULTIMATE (Tempest Verdict), a storm ultimate: **76** in the lead's review (builder 77), **not at reference level**; not the odd one out on its last line-up. Its first version came from the blind trial (58) | `DemoUltimate.md` | `evaluation/scorecards/DEMO-ULTIMATE.md` |

**What the sources are for.**

- **To look something up.** The guides and the records cite `examples/Demo<Name>.luau` by function or line: the
  number in a layer table is the number in the module. When the two differ, the module is right (it is what was
  filmed) and the record is out of date.
- **To check a kit update.** The built templates of the first five are the 13 approved fingerprints of `testing/TemplateFingerprint.luau`
  (`F.report({ buildAll = true })` builds and lists them in one call): a changed hash on a module nobody edited is a
  regression (`references/lessons-learned.md` L79). The sixth demo's 21 hashes are on its page (`DemoUltimate.md`,
  "Budget"); they are the builder's, not approved ones.
- **To play and film as references of our own level**, through `client/DemoRunner.luau` or `testing/` tools.
- **Not to start a new effect from.** Each module is the end of many revision rounds for one use, with its
  history in it; copying one gives the next effect that effect's decisions. Start from the four templates in
  `templates/runtime/` and the category guide, and read the demo of the nearest kind for how a decision was made.
  Two of the six looks are approved by the client (slash rev 13, aura 20); for the others read the score and the
  open points in `evaluation/scorecards/` before you take a number from them.

They are copies: the working sources live in the lab's `demos/src/` and come here through
`lab:tools/sync_demos_into_package.py` (lab tool; it reports a sha256 per file). All six are equal to their working
sources (`--all --check`, sha256 per file, 2026-12-05, pass 2c (final)). What the sixth demo's rounds established as
recipes is in `categories/lightning.md` ("Drawn strike from a host to a point") and `categories/ultimates.md`
("Storm cell, zone finisher, charged ground").

The scorecards of the six effects are in `evaluation/scorecards/`; their sheets, boards and raw outputs are cited by
path under `evidence/` where they are shipped, and with a `lab:` prefix where they stayed in the lab.
