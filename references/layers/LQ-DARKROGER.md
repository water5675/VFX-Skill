# Layers: Lowerish quality vfx/Aura_DarkRoger
emitters=27 beams=0 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 27/27; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment` [Attachment] localPos=(0,0.541,2.79) rot=identity worldPos=(-140,4.87,411) :: ParticleEmitterx2
- `LeftHand/Attachment` [Attachment] localPos=(0,-0.503,0) rot=identity worldPos=(-137,2.98,409) :: ParticleEmitterx8
- `LeftHand` [MeshPart] size=[1, 0.3001, 1] pos=(-137,3.48,409) transp=0 :: ParticleEmitterx1
- `RightHand/Attachment` [Attachment] localPos=(0,-0.503,0) rot=identity worldPos=(-137,2.98,412) :: ParticleEmitterx8
- `RightHand` [MeshPart] size=[1, 0.3001, 1] pos=(-137,3.48,412) transp=0 :: ParticleEmitterx1
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-137,4.53,411) transp=0 :: ParticleEmitterx7, PointLightx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 13 emitters (burst 13, timed-window 0); EmitDuration values {None: 13}
- delay 0s: 14 emitters (burst 14, timed-window 0); EmitDuration values {None: 12, 0: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment | ParticleEmitter | 107967854131144 | - | 0/0/1 | 1 | const 4.05 | const 0 | 0.0081 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Fro | 0 | 4 | Y | -/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment | ParticleEmitter | 107967854131144 | - | 0/0/5 | 1 | const 4.25 | const 0 | 0.0085 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Fro | -0.1 | 4 | Y | -/-/- | L | #6334ff | const 0 | -
LeftHand | FLAME SHARDS 22 | 15413764911 | 4x4 OneShot 1fps | -2/0/25 | 0.2..1.5 | 0:0 0.2:1.02 0.4:1.31 0.7:1.52 0.9:1.59 1:1.6 1:1.6 (12kp) | 0:1 0.0798:0.387 0.236:0.196 0.687:0.179 0.899:0.571 1:1 | 6.94..13.9 | (0,22.5,0) | 8 | 360,360 | 0/0 | FCWorldUp | Box/Volu/Inw/Bac | 1 | 25 | Y | 5/0/- | - | #7a38ff@0>#7a38ff@0.0813>#07030f@0.214>#000000@1 | 0:0.263 1:2.14 | -
LeftHand/Attachment | 6 | 16879669505 | 8x8 OneShot 1fps | -4/0/25 | 0.2..2 | 0:0 0.178:1.45 0.478:1.04 0.673:0.778 1:0 | const 0 | 16.2..54 | (0,82.9,0) | 55 | 360,360 | -180..180/0 | FC | Box/Fro | 0 | 10 | Y | 15/0/- | - | #6937ff | 0:0 1:1.95 | -
LeftHand/Attachment | FLAME SHARDS 22 | 16879789169 | - | 1/0/1 | 0.5..1 | 0:2.28 0.389:4.52±2.5 1:6.53 | 0:1 0.104:0.915 0.233:0.675 0.6:0.372 0.872:0.853 1:1 | 0.0012 | (0,9,0) | 5 | 360,360 | -180..180/0 | FC | Box/Volu/Inw/Fro | 2 | 5 | Y | 1/0/0 | L | #7d3cff | const 0 | -
LeftHand/Attachment | ParticleEmitter | 11163763158 | 4x4 OneShot 24fps | 0/0/10 | 0.5..1 | 0:0.568 1:1.03±0.245 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.09 | (0,10.6,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | 0:0 0.501:0 1:0.562 | -
LeftHand/Attachment | ParticleEmitter | 13145063652 | 4x4 OneShot 24fps | 0/0/25 | 0.5..1 | 0:0.0311 1:3.51±0.44 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.96 | (0,11.4,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | const 0 | -
LeftHand/Attachment | ParticleEmitter | 11163763158 | 4x4 OneShot 24fps | 0/0/10 | 0.5..1 | 0:0.711 1:1.29±0.306 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.36 | (0,13.3,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | 0:0 0.501:0 1:0.562 | -
LeftHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -5/0/60 | 0.1..0.5 | 0:0 0.0915:0.575 0.235:1.13 1:1.81 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0277 | (0,16.2,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 10 | Y | -/-/- | - | #7b39ff | const 0 | -
LeftHand/Attachment | ParticleEmitter | 15333825012 | 4x4 OneShot 1fps | -3/0/60 | 0.1..0.5 | 0:0 0.0915:0.719 0.235:1.41 1:2.27 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0346 | (0,16.2,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.7 | 10 | Y | -/-/- | - | #7b39ff | const 0 | -
LeftHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.1..0.8 | 0:0 0.0915:1.49 0.235:2.92 1:4.7 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0718 | (0,23.3,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000 | const 0 | -
RightHand | FLAME SHARDS 22 | 15413764911 | 4x4 OneShot 1fps | -2/0/25 | 0.2..1.5 | 0:0 0.2:1.02 0.4:1.31 0.7:1.52 0.9:1.59 1:1.6 1:1.6 (12kp) | 0:1 0.0798:0.387 0.236:0.196 0.687:0.179 0.899:0.571 1:1 | 6.94..13.9 | (0,22.5,0) | 8 | 360,360 | 0/0 | FCWorldUp | Box/Volu/Inw/Bac | 1 | 25 | Y | 5/0/- | - | #7a38ff@0>#7a38ff@0.0813>#07030f@0.214>#000000@1 | 0:0.263 1:2.14 | -
RightHand/Attachment | 6 | 16879669505 | 8x8 OneShot 1fps | -4/0/25 | 0.2..2 | 0:0 0.178:1.45 0.478:1.04 0.673:0.778 1:0 | const 0 | 16.2..54 | (0,82.9,0) | 55 | 360,360 | -180..180/0 | FC | Box/Fro | 0 | 10 | Y | 15/0/- | - | #6937ff | 0:0 1:1.95 | -
RightHand/Attachment | FLAME SHARDS 22 | 16879789169 | - | 1/0/1 | 0.5..1 | 0:2.28 0.389:4.52±2.5 1:6.53 | 0:1 0.104:0.915 0.233:0.675 0.6:0.372 0.872:0.853 1:1 | 0.0012 | (0,9,0) | 5 | 360,360 | -180..180/0 | FC | Box/Volu/Inw/Fro | 2 | 5 | Y | 1/0/0 | L | #7d3cff | const 0 | -
RightHand/Attachment | ParticleEmitter | 11163763158 | 4x4 OneShot 24fps | 0/0/10 | 0.5..1 | 0:0.568 1:1.03±0.245 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.09 | (0,10.6,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | 0:0 0.501:0 1:0.562 | -
RightHand/Attachment | ParticleEmitter | 13145063652 | 4x4 OneShot 24fps | 0/0/25 | 0.5..1 | 0:0.0311 1:3.51±0.44 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.96 | (0,11.4,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | const 0 | -
RightHand/Attachment | ParticleEmitter | 11163763158 | 4x4 OneShot 24fps | 0/0/10 | 0.5..1 | 0:0.711 1:1.29±0.306 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 1.36 | (0,13.3,0) | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 15 | Y | -/0/- | - | #6431ff@0>#6431ff@0.377>#020106@0.571>#000000@1 | 0:0 0.501:0 1:0.562 | -
RightHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -5/0/60 | 0.1..0.5 | 0:0 0.0915:0.575 0.235:1.13 1:1.81 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0277 | (0,16.2,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 10 | Y | -/-/- | - | #7b39ff | const 0 | -
RightHand/Attachment | ParticleEmitter | 15333825012 | 4x4 OneShot 1fps | -3/0/60 | 0.1..0.5 | 0:0 0.0915:0.719 0.235:1.41 1:2.27 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0346 | (0,16.2,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.7 | 10 | Y | -/-/- | - | #7b39ff | const 0 | -
RightHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.1..0.8 | 0:0 0.0915:1.49 0.235:2.92 1:4.7 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0718 | (0,23.3,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000 | const 0 | -
UpperTorso | Chromatic Water Fog | 104888060261813 | 4x4 OneShot 1fps | 1/0/1 | 0.1..0.5 | 0:0 0.0915:1.83 0.235:3.6 1:5.79 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 12.4 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -0.7 | 10 | Y | -/-/- | L | #683aff | const 0 | -
UpperTorso | ParticleEmitter | 11163763158 | 4x4 OneShot 24fps | 0/0/10 | 0.5..1 | 0:1.31 1:2.38±0.565 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 10.4 | 0 | 0 | 0 | -360..360/0 | VelParallel | Box/Top | -1 | 15 | Y | -/0/- | - | #000000 | 0:0 0.501:0 1:0.562 | -
UpperTorso | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.1..0.8 | 0:0 0.0915:2.75 0.235:5.4 1:8.68 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 10.4 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -1 | 10 | Y | -/-/- | - | #000000 | const 0 | -
UpperTorso | ParticleEmitter | 15333825012 | 4x4 OneShot 1fps | 0/0/60 | 0.1..0.5 | 0:0 0.0915:1.83 0.235:3.6 1:5.79 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 12.4 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -0.7 | 10 | Y | -/-/- | - | #683aff | const 0 | -
UpperTorso | ParticleEmitter | 13145063652 | 4x4 OneShot 24fps | 0/0/25 | 0.5..1 | 0:0.0478 1:5.4±0.678 | 0:1 0.0636:0.212 0.501:0 0.963:0.669 1:1 | 10.4 | 0 | 0 | 0 | -360..360/0 | VelParallel | Box/Top | -1 | 15 | Y | -/0/- | - | #000000 | const 0 | -
UpperTorso | ParticleEmitter | 124359042766194 | 8x8 OneShot 1fps | 0/0/5 | 0.5..1 | 0:0 0.0687:5.8 1:10.6 | const 0 | 0.147 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 5 | Y | -/-/- | L | #6e4aff | const 0 | -
UpperTorso | ParticleEmitter | 17006172452 | 4x4 OneShot 1fps | 0/0/5 | 0.5..1 | 0:0 0.0687:2.9 1:5.32 | const 0 | 0.0735 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 5 | Y | -/-/- | L | #6e4aff | const 0 | -

## Lights
- `UpperTorso/PointLight` [PointLight] brightness=1 range=8 color=[0.5098, 0.3608, 1] enabled=True

## Meshes
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071119 tex=-

## Texture census
- 11163763158: 5 emitters, flipbook ['Grid4x4']
- 13013256540: 5 emitters, flipbook ['Grid4x4']
- 13145063652: 3 emitters, flipbook ['Grid4x4']
- 15333825012: 3 emitters, flipbook ['Grid4x4']
- 107967854131144: 2 emitters, flipbook ['None']
- 16879669505: 2 emitters, flipbook ['Grid8x8']
- 16879789169: 2 emitters, flipbook ['None']
- 15413764911: 2 emitters, flipbook ['Grid4x4']
- 104888060261813: 1 emitters, flipbook ['Grid4x4']
- 124359042766194: 1 emitters, flipbook ['Grid8x8']
- 17006172452: 1 emitters, flipbook ['Grid4x4']