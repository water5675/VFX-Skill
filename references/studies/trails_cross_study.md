# Trails cross study: Trail Pack (TRAIL-1 to TRAIL-9)

Evidence: the nine inventories and notes, the `b20`-`b24` steady sheets (wide and close; top view for TRAIL-9 only) and the movers in `lab:dumps/scripts/Trail_Pack`. All nine parts share one mover: Heartbeat, `angle += 3 * dt`, a horizontal circle of radius 15, so 45 studs/s and a period of about 2.09 s (observed about 2.1-2.2 s). It sets Position only, so no part rotates. All trails orbit at once, so neighbours overlap in every sheet.

## What they do differently
- Ribbon count: TRAIL-1, 3, 5, 6 and 8 use one to four Trails; TRAIL-2 and TRAIL-9 stack five (two blank-on-wall bases plus three ragged flame cut-outs).
- Colour method: TRAIL-3 uses a multi-hue ColorSequence (rainbow); TRAIL-8 pairs a pure red outer with a blue inner; TRAIL-5 is black and white; TRAIL-7 uses opaque pre-coloured flame sprites; TRAIL-2, 4, 6 and 9 rely on one tint at high Brightness.
- Riders: from 3 layers (TRAIL-5) to 20 (TRAIL-2). Typical set: a locked head flare and glow (life 0.1-0.3 s), wake flames or puffs (life under 1 s), and sparks.
- Height: TRAIL-6 rides at Y 15 with named attachments (l1 +4, l2 +3, r2 -3, r1 -4), giving two parallel bands; the rest sit near the floor.
- Width (corrected against the static dumps, 2026-12-05): 29 of the 31 Trails start at **full width at the head** and taper to 0 at the tail (TRAIL-1 to 4 and 7 to 9: `0:1 0.792:0.562 1:0`; TRAIL-6 and FIREBALL: `1 -> 0`). Only TRAIL-5 rises from 0 (`0 -> 1` at 0.10-0.15 `-> 0.562 -> 0`), which gives its pointed crescent. The first version of this study said most trails go 0 -> peak -> 0; that was a reading of the sheets, and the dumps do not support it.

## Which read best and why
- TRAIL-3: distinct hues along the ribbon give contrast even where the core is bright.
- TRAIL-5: black against white is the strongest value contrast in the pack, and it holds on any floor.
- TRAIL-8: the pure #ff0000 outer keeps its hue under high Brightness, while the blue inner washes to cyan-white; the pair reads as a hot core in a red sheath.
- TRAIL-7: opaque flame sprites at low Brightness keep their painted colours.
- Weakest: TRAIL-2, TRAIL-4 and TRAIL-6 wash toward white. On LightEmission 0, high Brightness clips every non-zero channel, so only pure primaries survive. TRAIL-6 also splits into two thin lines when seen edge-on, because its ribbons do not face the camera and the part never turns.

## Authoring rules
1. Ribbon length is speed x Lifetime. At 45 studs/s, Lifetime 1 gives about 45 studs, about half this orbit (TRAIL-9 top view). Pick Lifetime from the length you want.
2. To keep a hue under high Brightness, use a pure primary with the other channels at exactly 0 (#ff0000, not #ff1100). Otherwise keep Brightness near 1-3.
3. Add a dark layer for value contrast: a black twin at Brightness 0, or a colour-over-life that ends very dark (TRAIL-9: white -> #cb77ff -> #3d047f).
4. Use a multi-key ColorSequence on the Trail itself; hue change along the ribbon reads better than one tint.
5. Give the head LockedToPart flares with lifetimes of 0.1-0.3 s, and keep wake particle lifetimes at or below the trail Lifetime, so fire stays on the ribbon and the tail stays clean.
6. Shape the ribbon with WidthScale. The reference norm is full width at the head, a held shoulder (0.562 at 0.792) and 0 at the tail; use 0 at the head with a peak at 0.1-0.15 only when a pointed crescent is wanted (TRAIL-5). (Corrected 2026-12-05, see "What they do differently".)
7. If the mover does not rotate the carrier, turn on FaceCamera or orient the part along its velocity; otherwise flat ribbons collapse to lines on part of the path (inferred from the mover and the edge-on views).
8. Give each attachment a unique name (as on TRAIL-6); eight trails all pointing at attachments named "Attachment" cannot be audited or rebuilt.
