# Layers: Lowerish quality vfx/Aura_FireFist
emitters=23 beams=0 trails=0 lights=0 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 23/23; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Head` [MeshPart] size=[1.1978, 1.2024, 1.1979] pos=(-137,5.83,420) transp=1 :: ParticleEmitterx2
- `LeftHand/Attachment` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-137,3.48,418) :: ParticleEmitterx6
- `RightHand/Attachment` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-137,3.48,421) :: ParticleEmitterx6
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-137,4.53,420) transp=0 :: ParticleEmitterx5
- `UpperTorso/Attachment` [Attachment] localPos=(0,0.835,0) rot=identity worldPos=(-137,5.37,420) :: ParticleEmitterx4

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 12 emitters (burst 12, timed-window 0); EmitDuration values {None: 11, 0: 1}
- delay 0s: 11 emitters (burst 11, timed-window 0); EmitDuration values {None: 8, 0: 3}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | 6 | 93312079157280 | 4x4 OneShot 1fps | -1/0/25 | 0.1..0.15 | 0:0 0.21:1.2 0.48:0 0.67:0.317 1:0 | const 0 | 11..22 | 0 | 55 | 260,260 | 0/0 | FCWorldUp | Box/Fro | 1 | 25 | Y | 20/0/- | L | #ff2222 | const 1 | -
Head | 6 | 93312079157280 | 4x4 OneShot 1fps | -1/0/1 | 0.1..0.15 | 0:0 0.21:1.44 0.48:0 0.67:0.38 1:0 | const 0 | 13.2..26.4 | 0 | 55 | 260,260 | 0/0 | FCWorldUp | Box/Fro | 1 | 25 | Y | 20/0/- | L | #000000 | const 1 | -
LeftHand/Attachment | FLAME SHARDS 22 | 16879789169 | - | 1/0/1 | 0.5..1 | 0:2.53 0.389:5.02±2.78 1:7.26 | 0:1 0.104:0.915 0.233:0.675 0.6:0.372 0.872:0.853 1:1 | 0.0014 | (0,10,0) | 5 | 360,360 | -180..180/0 | FC | Box/Volu/Inw/Fro | 2 | 5 | Y | 1/0/0 | - | #ff743d | const 0 | -
LeftHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -1/0/60 | 0.1..0.5 | 0:0 0.0915:0.665 0.235:1.31 1:2.1 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0321 | (0,18.6,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.8 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
LeftHand/Attachment | ParticleEmitter | 12110213243 | 4x4 OneShot 1fps | 0/0/25 | 0.1..0.5 | 0:0 0.0915:0.426 0.235:0.835 1:1.34 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 0.0204..9.44 | (0,37.7,0) | 7 | 360,360 | 0/0 | FCWorldUp | Box/Top | 1 | 15 | Y | -/-/- | - | #ffaf6e@0>#ff5a28@0.453>#ff0000@1 | 0:0 1:0.75 | -
LeftHand/Attachment | ParticleEmitter | 15333825012 | 4x4 OneShot 1fps | -3/0/60 | 0.1..0.5 | 0:0 0.0915:0.665 0.235:1.31 1:2.1 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0321 | (0,18.6,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.7 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
LeftHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -5/0/60 | 0.1..0.5 | 0:0 0.0915:0.532 0.235:1.04 1:1.68 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0256 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
LeftHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.1..0.8 | 0:0 0.0915:0.958 0.235:1.88 1:3.02 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0462 | (0,5.73,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000 | const 0 | -
RightHand/Attachment | FLAME SHARDS 22 | 16879789169 | - | 1/0/1 | 0.5..1 | 0:2.53 0.389:5.02±2.78 1:7.26 | 0:1 0.104:0.915 0.233:0.675 0.6:0.372 0.872:0.853 1:1 | 0.0014 | (0,10,0) | 5 | 360,360 | -180..180/0 | FC | Box/Volu/Inw/Fro | 2 | 5 | Y | 1/0/0 | - | #ff743d | const 0 | -
RightHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -1/0/60 | 0.1..0.5 | 0:0 0.0915:0.665 0.235:1.31 1:2.1 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0321 | (0,18.6,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.8 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
RightHand/Attachment | ParticleEmitter | 12110213243 | 4x4 OneShot 1fps | 0/0/25 | 0.1..0.5 | 0:0 0.0915:0.426 0.235:0.835 1:1.34 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 0.0204..9.44 | (0,37.7,0) | 7 | 360,360 | 0/0 | FCWorldUp | Box/Top | 1 | 15 | Y | -/-/- | - | #ffaf6e@0>#ff5a28@0.453>#ff0000@1 | 0:0 1:0.75 | -
RightHand/Attachment | ParticleEmitter | 15333825012 | 4x4 OneShot 1fps | -3/0/60 | 0.1..0.5 | 0:0 0.0915:0.665 0.235:1.31 1:2.1 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0321 | (0,18.6,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0.7 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
RightHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -5/0/60 | 0.1..0.5 | 0:0 0.0915:0.532 0.235:1.04 1:1.68 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0256 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 10 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
RightHand/Attachment | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.1..0.8 | 0:0 0.0915:0.958 0.235:1.88 1:3.02 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0462 | (0,5.73,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000 | const 0 | -
UpperTorso | 1_Textured_[64 Frames] | 117243679200566 | 8x8 Loop 25fps | 0/0/1 | 0.2..1.01 | const 3.7 | 0:0 0.786:0 1:1 | 13.2 | (0,10.6,0) | 6 | 360,360 | -180..180/0 | FCWorldUp | Box/Top | 1 | 10 | Y | 7/0/- | - | #ffffff | const 0 | -
UpperTorso | 6 | 93312079157280 | 4x4 OneShot 1fps | -1/0/25 | 0.1..0.15 | 0:0 0.21:1.2 0.48:0 0.67:0.317 1:0 | const 0 | 11..22 | 0 | 55 | 260,260 | 0/0 | FCWorldUp | Box/Fro | 1 | 15 | Y | 20/0/- | L | #ff2222 | const 1 | -
UpperTorso | 6 | 93312079157280 | 4x4 OneShot 1fps | -1/0/1 | 0.1..0.15 | 0:0 0.21:1.44 0.48:0 0.67:0.38 1:0 | const 0 | 13.2..26.4 | 0 | 55 | 260,260 | 0/0 | FCWorldUp | Box/Fro | 1 | 15 | Y | 20/0/- | L | #000000 | const 1 | -
UpperTorso | Partic88leE3mitter | 17006081258 | 4x4 Loop 25fps | 0/0/10 | 0.2..0.5 | 0:0 0.0991:0.836 0.304:1.16 0.709:0.592 1:0 | const 0 | 13.2..52.8 | (0,53.3,0) | 15 | 360,360 | -180/0 | FC | Box/Bot | 0 | 6 | Y | 6/-/0 | - | #000000 | const 0 | -
UpperTorso | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/5 | 0.5..1 | 0:0 0.0915:1.38 0.235:2.71 1:4.35 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0665 | (0,8.25,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000 | const 0 | -
UpperTorso/Attachment | Circle | 14687560696 | 4x4 OneShot 5.94fps | 1/0/1 | 1..3 | 0:0 0.2:2.15 0.4:3.31 0.7:4.54 0.9:5 1:5.07 1:5.07 (12kp) | 0:0.48 1:1 | 0.0057 | 0 | 0 | 5,5 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 5/0/- | L | #ffffff | 0:0 1:0±0.688 | EmitType=attribute
UpperTorso/Attachment | Circle | 14687560696 | 4x4 OneShot 5.94fps | 0/0/50 | 1..3 | 0:0 0.2:1.38 0.4:2.12 0.7:2.9 0.9:3.2 1:3.25 1:3.25 (12kp) | 0:1 0.172:0.175 0.344:0.0656 0.638:0.246 1:1 | 0.0036 | 0 | 0 | 5,5 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 15/0/- | L | #ffc69e@0>#ff965a@0.0986>#ff0804@0.389>#ff0000@1 | 0:0 1:0±0.688 | EmitType=attribute
UpperTorso/Attachment | Circle | 115257157082446 | 4x4 OneShot 5.94fps | -2/0/50 | 0.5..1 | 0:0 0.2:1.06 0.4:1.63 0.7:2.23 0.9:2.46 1:2.49 1:2.49 (12kp) | 0:1 0.172:0.175 0.344:0.0656 0.638:0.246 1:1 | 0.0028 | 0 | 0 | 5,5 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 7 | Y | 15/0/- | L | #ffc69e@0>#ff965a@0.0986>#ff5a28@0.519>#ff0000@1 | 0:0 1:0±0.688 | EmitType=attribute
UpperTorso/Attachment | FLAME SHARDS 22 | 16879789169 | - | 1/0/1 | 0.5..1 | 0:2.03 0.389:4.02±2.22 1:5.81 | 0:1 0.104:0.915 0.233:0.675 0.6:0.372 0.872:0.853 1:1 | 0.0011 | (0,8,0) | 5 | 360,360 | -180..180/0 | FC | Box/Volu/Inw/Fro | 2 | 5 | Y | 1/0/0 | - | #ff743d | const 0 | -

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
- 13013256540: 7 emitters, flipbook ['Grid4x4']
- 93312079157280: 4 emitters, flipbook ['Grid4x4']
- 16879789169: 3 emitters, flipbook ['None']
- 12110213243: 2 emitters, flipbook ['Grid4x4']
- 15333825012: 2 emitters, flipbook ['Grid4x4']
- 14687560696: 2 emitters, flipbook ['Grid4x4']
- 117243679200566: 1 emitters, flipbook ['Grid8x8']
- 17006081258: 1 emitters, flipbook ['Grid4x4']
- 115257157082446: 1 emitters, flipbook ['Grid4x4']