# LQ-WATERBUBBLETRIO (Aura_WaterBubbleTrio)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b29, approximate times). Neighbouring auras fill the frame; assignments below use the layer table plus position and colour.

## Read
First a bright blue-white splash at the feet, about 6-8 studs across. Second glassy bubbles thrown up and outward. Third a large warm-cream light pool on the floor, about 10 studs wide with fairly sharp edges. Silhouette: a splash crown with bubbles; the cream floor patch is the widest shape.

## Layer roles
- Primary shape: feet-level splash on Attachment3: `16865854535` and two `76951334461630` puffs (size up to 15.9, 13.3, 8.9; 1-2 s; #92bcff > #66a1ff > #0b2cff; speed 0.01-0.02, VelPerpendicular) plus "water" `14261754295` and "water wave" `13992197350` (30 fps flipbooks, size up to 12.3, 0.5-1 s, #2054ff, rotation speed up to 1000).
- Secondary motion: two "B" bubble layers (`16865817861` 4x4 and `15056626828` 2x2; 25 per s; 0.3-0.6 s; speed 110-189 with acceleration (0,400,0) and drag 35; size about 1.2; #273f94, LightEmission 1).
- Accents: UpperTorso "water" / "water wave" pair (size 1.5 to 5.2, VelParallel, #376cff); the three sprite emitters on Attachment4-6 (`114462580961057`, `113961543734992`, `91261318287060`; size 3; 5 per s; 1-2 s; #abafff; LockToPart).
- Light: SpotLight 10.8 studs up, brightness 5.38, range 15, colour about #ffc38e, plus Beam `16892366666` (width 3 > 15, #ffbf50, Brightness 1, transparency 1 > 0.36 > 0.56 > 1). These make the cream pool.

## Timing
Authored: continuous; lifetimes 0.3-2 s. Observed: steady for 2.2 s; on shutdown the splash is gone by about +0.45 s, bubbles by about +1 s, and the cream pool disappears with the harness switch and returns in the startup cell.

## Colour and value
Palette #92bcff, #66a1ff, #0b2cff, #2054ff, #376cff, #273f94, #abafff, with #ffbf50 / #ffc38e for the light. Brightest: the splash centre and bubble highlights (LightEmission 1); darkest: the #273f94 bubble tint. The blue holds against the sky and the grey floor; the cream pool is the highest-value area on the floor and clashes warmly with the blue.

## Techniques worth keeping
1. Shoot bubbles with high speed (110-189) and strong acceleration (200-400) but drag 35, so they leave fast and then hang.
2. Layer a splash from the same colour ramp (#92bcff > #66a1ff > #0b2cff) at three sizes and rotation speeds to avoid a single sprite look.
3. A SpotLight above plus a wide soft Beam to the floor builds a light pool from two objects.
4. Fast-rotating (up to 1000 deg/s) 30 fps flipbooks turn wave frames into a swirl.
5. Billboard companion sprites locked to the part, spaced around the body, add a "trio" without extra rigging.

## Weak points
- Four textures read blank on the wall page (`14261754295`, `16865854535`, `114462580961057`, `113961543734992`), so part of the layer stack is unidentifiable.
- The cream pool is a hard-edged flat patch that clashes in hue with the blue theme and washes out the floor.
- The three companion sprites cannot be found in the sheets.
- Blown-out whites at the splash centre; the bubbles are mostly pale and lose contrast on the pale sky.
- Effect is crowded by neighbours; spacing in the sheet hides its outline.
