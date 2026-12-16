# VoidStorm vs Love: shared ingredients, different jobs

Evidence: both layer tables (census and rows compared by script), `lab:dumps/static/*.json`, sheets r13/r14 and r05-r07, s03. **A** authored, **O** observed, **I** inferred.

## Shared texture ids (A, from the two census tables)

VoidStorm uses 13 emitter texture ids plus 2 beam textures. All 13 emitter textures are also in Love (100 % of VoidStorm's emitters; 13 of Love's 81 ids, 16 %). The 12 ring textures are used by exactly 17 emitters in each effect, and the glow `98046010009179` by 2 in each. Only the beam textures `101987908821349` (streaky sparkle strip) and `121243243146587` (thin S-curve lines) are VoidStorm-only; 68 ids are Love-only (heart, flash, needles, splash blobs, rocks, crescents, smoke flipbooks).

## Emitter kit reused across carriers (A)

Both use one 12-emitter kit per carrier (same names, textures, LightEmission, shape Disc/Volume/Outward on the Left face, negative speed) on 17 carriers with the same names and layout, including the Debris65/Debris90 overlap and the faster lightning on Debris90. VoidStorm is the Love ring scaled 1.92x (radius 9.1 -> 17.5 studs, part 1.72 -> 3.29 studs) and laid flat (one height instead of a 0.3-stud spread). Per texture, Love -> VoidStorm: lifetime x2.66 (0.70 -> 1.85 s), flipbook rate / 2.65 (1.65 -> 0.62 fps), Rate / 2.2-4, Brightness about -7.7 (32.7 -> 25, 12.7 -> 5), ZOffset -5, acceleration (9.96, 24.1, -24.6) -> (0, 4.8, -11.6), spread 33 -> 15, first colour key brown #31230f -> black, hue magenta -> violet. **I:** VoidStorm was derived from the Love ring (or both from one kit); the copied outliers point that way, not confirmed.

## Ground layers versus volume layers

Both rings are ground layers: Love's sits round the dummy's feet, VoidStorm's lies flat. Love adds volume above it: VFX2 sprays up from a Box Top face (spread 55-90), the heart floats 7 studs up, the hit throws needles and rocks in every direction. VoidStorm has no particle volume layer; its height comes from 6 beams arching across the interior (curve +-3.58) and a centre glow (size to 60). **O:** from the side VoidStorm is a pancake 8-10 studs thick (r14), Love a dome 15-20 studs high (r06; both sizes estimated against the 2-stud-wide dummy).

## Dark support layers

Same five negative-LE cloud layers per carrier in both (LE -0.9, -0.8, -0.7, -0.5, -0.25). In Love they sit under magenta keys and Br 10-14, so the ring reads magenta (s03). VoidStorm drops their Brightness to 2.5-6.7 and starts the colour at #000000, so the darkness becomes the shape (r13 wide). Share of negative-LE layers: Love 103/292 (35 %), VoidStorm 85/206 (41 %). Love adds explicit black twins (ShockwaveB, Shockwave2B, SparksB) and #000000 smoke; VoidStorm needs none. Both lose their dark shapes on a dark backdrop (r07, r14).

## Burst versus continuous

Love: 64 burst layers (22 %, 824 particles) against 228 timed windows (about 7,600 particles over 1.3-2 s). VoidStorm: 0 bursts, 206 always-on emitters plus 6 always-on beams. Population is nearly equal: about 3,000 ring particles alive in Love's charge versus 3,370 in VoidStorm (rate x life), because the longer life is paid for by the lower rate.

## Motion: persistent storm versus staged burst

Love relies on staging: windows that start and stop, a second group at 0.1 s, a 0.3-0.4 s dip, one-frame bursts, a 3-frame whiteout, a scale jump. VoidStorm cannot stage, so it keeps moving with overlapping long lifetimes, flipbooks played 2.65x slower, random-start looping lightning, the carrier swirl, gentle acceleration and slowly scrolling beams. **O:** no pulse; lightning flickers at random points every 0.1-0.3 s; ramp in and out each take about the particle lifetime (1.5-1.8 s, r13/r14 startup and shutdown).

## Five rules that hold for both

1. Build ring motion from layout: tangent-turned carriers with negative speed give a swirl with no script.
2. Give every bright layer a dark partner: negative-LE clouds or #000000 twins carry the silhouette on bright scenes.
3. Keep population constant when changing tempo: scale lifetime and flipbook rate together, divide Rate by the same factor.
4. Put the sparkle in thin, very bright dust sheets (Br 95-128) over dark bodies, not in bright big sprites.
5. Plan for the backdrop: both are tuned for sky and grey floor and lose their dark structure on black; check both.
