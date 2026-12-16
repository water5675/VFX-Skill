# JOYBOY: JoyboyUser

Coverage: Reconstructed preview observed (no script in the place; the harness enabled every emitter for its EmitDuration of 1 s). Sheets: `b03_wide`, `b03_wide_peak`, `b03_close`, `b03_close_peak`, `b03_close_slow` (0.25x), `b03_close_slow_peak` (recorder clock).

## Read
First: jagged red lightning bolts with black cores crawling over and out from the body, 2-5 studs long, changing every frame (close slow 0.045-0.40 s). Second: a red glow flashing over the torso. Third, from about 0.5 s: a tall white ghost-flame silhouette, about twice the character's height, standing behind the body, plus white wisps and small sparkles on the shoulders and head. The character is about 5 studs tall.

## Layer roles
- Primary shape (ConquerorHakiAura part): two "BlackVersionLightning" 16047618456 4x4 (thin dark lightning on the wall) and "15"/"3" 2x2 lightning flipbooks (117001316620082 is a thin zigzag), all LightEmission 0, Brightness 10, colour #ff5558, size 3-5, life 0.05 s, rate 20, VelPerpendicular, random huge spread and rotation. Glow particle 6673021984 (#ff0004, LE 1, Br 10, size 4, life 0.05 s, rate 25, fade in and out): the torso flash.
- Secondary (AirWrap): AuraWrath 17495955576 8x8 (blank on the wall), size 10, life 0.5 s, rate 3, LE 1, Br 0.5, locked, squash -0.35 (taller): the ghost flame.
- Accents (each limb, same 11 layers): "2" 12386363554 (scattered dots, Br 10, rate 20), specs 133411381307965 (Br 1), stealingfreisstar 17391818367 (star flare, Br 1, size pulsing 0 -> 0.93 -> 0.41 -> 0.98 -> 0).
- Residue: wispy_smoke_small 9841245292 (Br 1, rate 20, size to 0.5), smoke explosion, auraflame, auraflare, bubble, energy and "1", all LightEmission 1 at Brightness 0.1-0.15, which leaves them almost invisible.

## Timing
Authored: one 1 s window, all layers together; lifetimes 0.05-1 s, so the effect cannot outlast 2 s. Observed: lightning 0.045-1.0 s, aura about 0.5-1.3 s, wisps to about 1.6 s, empty by 1.72 s.

## Colour and value
#ff5558 lightning, #ff0004 glow, #ffffff everything else. The lightning texture has a dark core, so each bolt reads as a black line with a red halo: the darkest and the most saturated values sit together, and it holds on both sky and floor. The aura is pale white-blue and only shows against the sky.

## Techniques worth keeping
- Lifetime 0.05 s at rate 20 with random rotation: a new bolt shape every frame, a cheap crackle.
- Dark-core lightning texture tinted red with LightEmission 0: contrast built into the sprite.
- One size-10 locked flipbook with negative squash makes a full-body aura silhouette from a single particle stream.
- Copy one layer set onto every limb so the effect follows the body shape.

## Weak points
Seven limb layers at Brightness 0.1-0.15 add almost nothing. The aura arrives late and reads weakly on the floor. No ending beat.
