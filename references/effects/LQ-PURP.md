# LQ-PURP (Aura Purp)

## Read
First: a glowing white wing, about 5 studs tall, behind the character's shoulder. Second: a pink swirling ring on the floor around the feet, about 2.5 studs wide in the authored size. Third: a thin halo above the head with pink streaks falling from it and a few pink petals. The silhouette is an angel: wing, halo, floor ring. At the wide distance it is clean and readable, the best silhouette in this group.

## Layer roles
- Primary shape: the wing emitters on UpperTorso Wing Left/Right (82114954422305, LightEmission 1, Brightness 10, size 2, lifetime 2, locked to the part, colour #ff27e9, 3/s) give the white wing; the halo emitter (10365549270, lifetime 1.5, size 1, rotation speed 360).
- Secondary motion: ground Circle (16509197144, 4x4 loop 30 fps, size 2.5 growing in transparency 0.005 to 1, rotation speed 50-120, VelPerpendicular, #ff38de, Brightness 10, 1 per second); halo Rain (7216979420, lifetime 5, speed 5, gravity (0,-10,0), size 0.2, #c60cad, Brightness 10).
- Accents: two feather emitters (115361100558524, #c60cad, size 0.3, 3/s, lifetime 2).
- Body crackle: 30 emitters (two per part: #ff20ff with LightEmission 1 and #000000 with LightEmission -2, both Brightness 9.72), 8x8 loop 30 fps, 32 per second each, size 0.7, lifetime 0.5-0.6, spread 130.
- Residue: none. Light: PointLight on the Circle and another at HumanoidRootPart/Light.

## Timing
Authored: nothing timed; flipbooks at 30 fps. Observed (2.2 s close sheet): ring pulses and the wing and halo hold steady; shutdown fade: ring and crackle off by about +0.65 s, wing to pale pink and gone by about +1.7 s. Inferred: ring pass about 0.53 s.

## Colour and value
Palette #ff20ff, #ff27e9, #ff38de, #f86bfd, #c60cad, #000000. Brightest: the wing (washes to white by Brightness 10 and LightEmission 1; the pink only returns as it fades) and ring edge. Darkest: the #000000 crackle layers, which are too small to see. It holds on the pale sky and grey floor because the ring and halo are saturated pink on grey and the wing is white-on-blue.

## Techniques worth keeping
- Pairing every body-part sprite with a black LightEmission -2 copy (a dark rim under the glow) at identical settings.
- A flat ground ring made from a looping flipbook with a transparency ramp from 0 to 1, so it grows and fades each cycle.
- A halo ring with a falling streak emitter (speed 5, gravity -10, lifetime 5) as a small second silhouette cue above the head.
- A wing built as a locked, slow emitter on a shoulder attachment (rate 3, lifetime 2) so the wing follows the body.
- Feather pairs at left and right attachments with spread 50 add a quiet secondary motion.

## Weak points
The 30 body-crackle emitters are the same layer repeated; the 8x8 texture is tiny faint crescents on the wall and the sprites are 0.7 studs, so they read as a faint violet fringe: about 80% of the layer count adds almost nothing. The wing blows out to flat white in the close sheet and shows no feather detail or pink. Three key textures do not render on the wall, so their shapes cannot be checked. There is no motion in the body beyond the flicker, and nothing rises. Compared with a top-tier aura it is cleaner and more readable than most of this group but thin: small layer variety and no accents beyond feathers.
