# CHARA-SLASH1 (ModelChara/SlashOne)

Coverage: Reconstructed preview observed (anchored duplicate, harness burst; r19 + b1 sheets, s04/s05 ladder).

## Read
1. A one-frame spiked red starburst with a pink-white core and long thin rays (b1_close_slow_peak +0.026 s: four rays crossing in an X; r19_close +0.049).
2. A thick horizontal red band with a dark core lying along the rig's left-right line, about 12 studs wide in b1_front_peak (approximate, measured against the 2-stud torso), shards flying out of it.
3. A thin hot red line with star glints, a white shock ring, grey pixel smoke, red dots and orange glyph squares drifting up.
Silhouette: a long flat horizontal cut, not an arc. Centre 4.4-4.8 studs in front of the rig root.

## Layer roles
- Primary shape: `Slash` 4x4 OneShot crescent flipbook, 1 particle, size 7.26, life 0.15 s, LightEmission -5, Brightness 2.75, ZOffset 1, VelocityPerpendicular with speed 0.0013 so the sprite lies flat (near horizontal). Alone (s04_L1) it is a black smear with a red core.
- Secondary motion: 5 `SpeedLine` (size 5.6-13, life 0.115-0.2, Squash 0.475 -> 2.11, VelocityParallel); 11 `Downward Impact` on SlashPartTwo thrown along the cut at 43-65 studs/s, drag 3, life 0.2-0.55, ZOffset 1.5-2.
- Accents: `Star138` size 0 -> 12.1 -> 0 in 0.05 s; `Glowing Spiked Impact` 2x2, life 0.07, LE -1.5, Br 6; 2 `Fast Circle` rings 3.0 -> 5.8; `Impact524` x5 + `Shockwave` white -> black, LE 1.
- Breakup and residue: `Shards` x3, `ShardsFlipbook` (speed 40-80), `Spike`, 2 drifting `Star138`; 7 `Specs` (life 0.44-1.1 s, drag 6), 6 pixel smoke (transparency 0.41-1).
- Light and dark support: SpeedLine #000000 (LE -2, Br 10, ZOffset 1.6) and #220a0a; Slash at LE -5; dark-red copies #671d1d, #822525, #320e0e; pixel burst #3f1212 at Br 10.

## Timing
Authored: everything on one frame; lifetimes 0.05 s (flash) to 1.1 s. Observed (r19_close, screen clock): visible +0.010, brightest +0.08 (slow pass +0.043), one thin line by +0.21, residue to +0.58, last speck +0.713, clear +0.783.

## Colour and value
Brights #ff4343 / #ff4949 / #ff5a4e, mid #d73e3e, darks #671d1d / #822525, near-black #120505-#3f1212, #000000, white rings; the orange squares come from texture 115761594211230 itself, not a colour key. On sky and grey floor the black body holds the shape; on the light backdrop (s05) additive rays wash to pale pink, negative-LE pieces stay red.

## Techniques worth keeping
- Flat VelocityPerpendicular flipbook with near-zero speed to lay a crescent on a plane (s01_top shows it face-on).
- Black/near-black twins (LE -2..-5) under the bright layers for contrast on bright skies (s04_L1, b19).
- One axis for every directional layer (SlashPartThree + its 90-degree twin SlashPartTwo).
- 0.05-0.07 s flash layers for the impact frame, 1 s residue for linger.

## Weak points
Orange glyph squares are off-palette and last longest. The flipbook's last frames show stepped pixel edges (s04_L1 +0.196). Shape varies a lot between passes (b1 vs r19).
