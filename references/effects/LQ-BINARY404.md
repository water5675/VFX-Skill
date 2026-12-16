# LQ-BINARY404 (Aura Binary404)

Coverage: Original playback observed (steady wide/close, shutdown wide, startup wide).

## Read
First the black slab, a tilted rectangle about 5 studs wide (Beam7, black) with lime-green lines streaming along it (Beams 1-6). Second, green digits and small shard bits floating off it. Third, a faint green light and teal wisps at the base. The silhouette is a flat tilted panel, not a body-hugging aura. In the sheets neighbouring auras (pink/red at left, orange flame at right) crowd the frame and no character body is visible, so scale on a body is not judgeable. Beams are roughly 0.3-1 stud wide.

## Layer roles
- Primary shape: 7 beams from HumanoidRootPart. Beam7 is solid black, width 5, no texture. Beams 1 and 2 (width 1, tex 18981921256 and 17401278494) and 3-6 (0.3-0.64) use Stretch mode with texture length 1.5-5 and speed 4-15, color #71ff2f/#8eff59, Brightness 4. They give the scrolling circuit-line look.
- Secondary motion: "Left Number Emission" (8x8 loop flipbook 24 fps, tex 15563062131, rate 15, speed 40-80, drag 15, LightEmission -25, Brightness 100, color #87ff2c) is the digit stream. Cubes 2/3/4 and spec 3 (rate 5-50, speed 14-77, accel (0,25.6,0), drag 20) throw white polygon and triangle shards.
- Accents: "Shards" pair, one black (#000000) and one #87ff2c, 15 per rate with 27 per burst, lifetime 1-2 s, ZOffset -1. PixelFire (rate 10, 32 fps).
- Residue and ground: 12 "ui 1/2" emitters on Attachments 10-12 and 9 (4x4 OneShot flipbooks, sizes 0.8-7.7, speed near 0, lifetime 1-1.2 s, Brightness 100, locked to part) make faint ring/diamond reticles.
- Light and dark support: "Dark" emitter (LightEmission -10, 4x4) is the only darkener besides Beam7; one PointLight, brightness 1, range 8, #5EFF3A.

## Timing
Authored: everything Enabled, lifetimes 0.1-3 s, no EmitDuration. Observed: steady sheet (2.2 s) shows a constant stream with no pulse. Shutdown (harness-driven, 3.2 s): green beams gone by about 0.9 s, slab by about 1.0 s. Startup (harness-driven, 2 s): slab and beams back within about 0.8 s. Inferred: no authored rhythm.

## Colour and value
Greens #6DFF4C, #71FF2F, #8EFF59, #87FF2C; black #000000; light #5EFF3A. The brightest values are the beam cores and the digit flashes (LightEmission high, Brightness 100); the darkest is the black slab. On the bright sky and grey floor the slab holds because it is black, and the green lines read as saturated. The faint reticles (Brightness 100 but pale textures) are almost invisible.

## Techniques worth keeping
- A solid black wide beam (Beam7, no texture) behind thin bright beams gives guaranteed contrast on any background.
- Digit flipbook with negative LightEmission (-25) and Brightness 100 keeps saturated green digits on a bright sky (see BLEND chart behaviour).
- Pairing a black and a coloured copy of the same shard emitter ("Shards", ZOffset -1) builds an outline.
- Stretch-mode beams with different texture speeds (4, 5, 15) make parallel flows that desync.
- Strong upward acceleration with drag 20 on throwaway shards makes quick puffs that settle.

## Weak points
- Lowerish in practice: all emitters hang on HumanoidRootPart attachments, so nothing follows limbs; a body-hugging aura is absent (layer table).
- Many layers (ui 1 reticles, tex 15780685415, 389222402) read as nearly empty on the wall pages and add little in the sheets.
- The black slab is a hard rectangle with no edge fade; it looks like a floating panel rather than an aura (close sheet).
- No light pulse; only one weak PointLight.
