# Layers: AquaticOpenSource/Part
emitters=10 beams=0 trails=0 lights=1 meshes=0 sounds=0 scripts=0 anims=0
emitters Enabled=true: 10/10; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `.` [Part] size=[5, 5, 5] pos=(71.3,2.5,-5) transp=1 :: ParticleEmitterx10
- `Attachment` [Attachment] localPos=(0,6.2,0) rot=identity worldPos=(71.3,8.7,-5) :: SpotLightx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 10 emitters (burst 10, timed-window 0); EmitDuration values {None: 10}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
. | Blinking Spec | 16501229582 | 8x8 OneShot 1fps rnd | 1/0/2 | 2 | 0:0.2 0.5:0.497 1:0.2 | 0:1 0.499:0 1:1 | 1 | (0,2,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Bubble Pop | 129193843051009 | 4x4 OneShot 1fps rnd | 1/0/10 | 1 | 0:0.124 0.486:0.373±0.151 0.499:1.12±0.155 0.512:0.311±0.159 1:0.311±0.311 | 0:1 0.5:0 1:1 | 1 | 0 | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Bubble Pop | 129193843051009 | 4x4 OneShot 1fps rnd | 1/0/100 | 2 | 0:0.124 0.486:0.373±0.151 0.499:1.12±0.155 0.512:0.311±0.159 1:0.311±0.311 | 0:1 0.302:1 0.637:0 1:1 | 10 | 0 | 5 | 360,-360 | -360..360/0 | VelParallel | Box/Bot | -2 | 10 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Erica Water Wave Blur 8x8 | 123266658426840 | 8x8 OneShot 1fps rnd | 1/0/0.5 | 2 | 0:3.11 1:4.66±1.06 | 0:1 0.5:0.87 1:1 | 1 | (0,2,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Glowing Water | 100867778640864 | 4x4 OneShot 1fps rnd | 1/0/10 | 1 | 0:0.248 1:0.373±0.248 | 0:1 0.499:0.255 1:1 | 1 | (0,3,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 20 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Less Chromatic Line | 106048361727685 | - | 1/0/10 | 2 | 0:0 0.5:0.186±0.151 1:0 | 0:1 0.302:1 0.637:0 1:1 | 10 | (0,15,0) | 5 | 90,-90 | 90/0 | VelParallel | Box/Bot | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Pixelated Bubbles | 117574267244309 | 4x4 OneShot 1fps rnd | 1/0/10 | 1 | 0:0 1:0.683±0.497 | 0:1 0.499:0 1:1 | 1 | (0,2,0) | 0 | 360,-360 | 0/0 | FC | Box/Top | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Water Overlay 2 | 83309204524962 | 4x4 OneShot 1fps rnd | 1/0/0.02 | 1 | 0:4.35 1:2.92±2.36 | 0:1 0.499:0.255 1:1 | 1 | (0,2,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | Water19 | 16866011849 | 4x4 OneShot 1fps rnd | 1/0/10 | 1 | 0:0.248 1:0.435 | 0:1 0.499:0.255 1:1 | 2 | (0,3,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -2 | 20 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -
. | water current spec 4 | 112322969979301 | - | 1/0/0.02 | 2 | 0:3.11 1:4.66±1.06 | 0:1 0.5:0 1:1 | 0.001 | (0,2,0) | 0 | 360,-360 | -360..360/-29..28 | FC | Box/Top | -3 | 40 | Y | -/-/- | L | #1e83ff@0>#a7d2ff@1 | const 0 | -

## Lights
- `Attachment/SpotLight` [SpotLight] brightness=5 range=10 color=[0.0667, 0.5961, 1] enabled=True

## Texture census
- 129193843051009: 2 emitters, flipbook ['Grid4x4']
- 106048361727685: 1 emitters, flipbook ['None']
- 16866011849: 1 emitters, flipbook ['Grid4x4']
- 83309204524962: 1 emitters, flipbook ['Grid4x4']
- 112322969979301: 1 emitters, flipbook ['None']
- 123266658426840: 1 emitters, flipbook ['Grid8x8']
- 100867778640864: 1 emitters, flipbook ['Grid4x4']
- 117574267244309: 1 emitters, flipbook ['Grid4x4']
- 16501229582: 1 emitters, flipbook ['Grid8x8']