# LQ-PUMPK (Aura Pumpk)

## Read
First: dark, slow black smoke curling up beside the character. Second: a low orange-red ember glow at hand height with a thin red spike. Third: small black bats flying through the smoke in the close view. The silhouette is a smoky cloud 3 to 6 studs high, not a shape; at the wide distance it is a small orange puff next to a grey block.

## Layer roles
- Primary shape: black smoke. Seven emitters use 13013256540 (4x4 smoke), colour #000000 plus pale-orange copies, lifetime 0.1-0.8 (torso copy 0.5-1), size growing 0 to 1.4-4.4, transparency curve with several steps. Torso Circle rings 14687560696 and 115257157082446 (lifetime 1-3, size to 3.3, LightEmission 0 and -2, Brightness 50, rate 5 and 7).
- Secondary: embers on each hand: 15333825012 and 13013256540 in orange-to-red keys (#ffc69e to #ff0000), LightEmission -1/-3/-5 with Brightness 60, accelerating up 18.6; 12110213243 (LightEmission 0, Brightness 25, rate 15, acceleration 37.7).
- Accents: jagged flame spikes 93312079157280 on Head and UpperTorso, one red #ff2222 (LightEmission -1, Brightness 25) and one black copy (Brightness 1), 25 and 15 per second, lifetime 0.1-0.15, speed 11-26. Bats: UpperTorso loop emitter 17006081258 (#000000, 4x4 25fps, rate 6, speed 13-53, lifetime 0.2-0.5).
- Residue: FLAME SHARDS 22 glow (16879789169, size 2.5 to 7.3, rate 5, #ff743d, LightEmission 1) behind each hand and torso.
- Light: none.

## Timing
Authored: steady; lifetimes 0.1-3 s. Observed (2.2 s): constant. Inferred: about 2 s to fill.

## Colour and value
Palette #ff2222, #ff743d, #ffc69e, #ff5a28, #ff0000, #000000 and pale grey. Brightest: ember cores and the glow sprites; darkest: the black smoke and bats, which read strongly on the pale sky and on the grey floor. The negative-LightEmission embers keep a deep orange instead of washing out.

## Techniques worth keeping
- Black smoke and bat emitters (LightEmission 0, #000000) give a real dark silhouette against the sky, which additive layers cannot.
- Pairing a red layer with a black copy of the same texture at different Brightness (25 / 1) creates a dark rim around the flame spikes.
- Embers with LightEmission -1, -3, -5 at the same position are three stacked weights of one sprite for a controlled glow.
- Bats as a Loop flipbook at 25 fps with high speed (13-53) and strong acceleration (53) gives quick flyby detail.
- Delaying the fade with multi-key transparency curves (7 keys) makes smoke breathe.

## Weak points
Weak in the wide view: the effect is small and low in the frame, and the ember glow is dim. Smoke textures 13013256540 are faint wisps on the wall, so the black smoke is patchy, not a solid mass. There is no unified silhouette and no body-wrapping flame. Several textures (14687560696 rings, 117243679200566) show as nearly blank on the wall, so the Circle layers add little. Bats are easy to miss. In the close sheet the hot orange is only a thin line near the bottom edge. No floor clipping seen.
