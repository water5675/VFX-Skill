# LQ-TOXIC (toxic aura)

Coverage: Original playback observed (steady wide/close, shutdown wide).

## Read
First a single lime-yellow cloud, rig-sized (about 6 studs tall, 2 to 4 wide), with ragged leafy edges. Second, scattered tiny green specks in the air beside it. Third, nothing else: the rig, any glow core, or any second colour are not visible. The silhouette is a vertical blob; it reads as a solid plume, not as a layered aura.

## Layer roles
- Primary shape: 28 emitters on one texture (10249842540, a flat green blob drawn into the texture), 59 particles per second each, lifetime 0.4-0.6 s, size 0.875 +-0.875 to 0, speed 2.4, acceleration (0,6,0), spread 90, rotation speed +-100. They are on Head (3), Left Arm (5), Left Leg (5), Right Arm (5), Right Leg (5), Torso (5). Names "DarkAura" and "green" but all have the same values and LightEmission 0, Brightness 10.
- Secondary motion: Torso "StandAura" (tex 7451822955, soft dot, color #2FFF24, rate 1000, size 0.02 to 0.07, speed 20, drag 9, LightEmission 1) makes the fine specks.
- Accents: Torso "lesser aura" (tex 7451746284, swirl wisp, #55FF00, size 0 to 10, rate 20, lifetime 0.4 s, speed -5, acceleration (0,30,0), ZOffset +2).
- Light: PointLight white 1, range 8. No dark layer, no residue layer.

## Timing
Authored: continuous, lifetimes 0.4-0.6 s. Observed: steady for 2.2 s; shutdown (harness-driven) thins by about 0.4 s and leaves specks about 0.65 s. Inferred: shape comes from the sheer overlap of 28 identical emitters rather than any timing.

## Colour and value
The visible colour is lime #D8FF50 to #B0FF30 (observed; it comes from the green texture, key colour is #FFF7F8) with specks #2FFF24 and #55FF00. The cloud is uniformly bright with no shadow side; the darkest value is the sky behind it. It stays saturated against the pale sky and grey floor because the sprite is opaque (transparency 0 over the middle 40 % of lifetime).

## Techniques worth keeping
- Baking the colour into the texture and keeping the emitter colour white-ish gives exact hue control (tex 10249842540).
- A transparency curve that is opaque for the middle of the life (0.298 to 0.699) gives a solid mass with only the ends soft.
- An extremely high rate of tiny dots (1000 per second, size 0.02-0.07, drag 9) is a cheap fine dust layer (StandAura).
- Negative speed with a strong upward acceleration (-5 / (0,30,0)) on the wisp makes it fall then shoot up.

## Weak points
- Lowest quality in the group by design: 28 duplicate emitters with identical values, so all variety is lost; the particle estimate (about 1284) is the highest of the nine for a one-colour blob.
- No light and dark separation (no dark layer, LightEmission 0 on the main layer), so the cloud is flat in the close sheet.
- No detail inside the silhouette; edges shimmer but the mass hardly moves.
- Stays almost identical across the 2.2 s, so there is no rhythm.
