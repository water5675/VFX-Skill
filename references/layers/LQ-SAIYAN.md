# Layers: Lowerish quality vfx/Aura_Saiyan
emitters=5 beams=0 trails=0 lights=0 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 5/5; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-144,4.57,524) transp=0 :: ParticleEmitterx1
- `HumanoidRootPart/Attachment[1]` [Attachment] localPos=(0,-2.75,0) rot=identity worldPos=(-144,1.62,524) :: ParticleEmitterx3
- `HumanoidRootPart/Attachment[2]` [Attachment] localPos=(0,1.4,0) rot=identity worldPos=(-144,5.77,524) :: ParticleEmitterx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 5 emitters (burst 5, timed-window 0); EmitDuration values {None: 5}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment[1] | ParticleEmitter | 17006181290 | 4x4 OneShot 1fps | -5/0/15 | 0.2..0.5 | 0:0 0.144:0.252 0.352:1.76±0.535 0.836:0.126 1:0 | 0:1 0.181:0.15 0.322:0 0.652:0.175 0.856:0.863 1:1 | 20..50 | (0,475,0) | 10 | 180,-180 | 90/0 | VelParallel | Box/Top | 0.95 | 200 | Y | 100/-/- | L | #ff470a@0>#ffac05@0.0519>#ff5409@0.304>#ff0000@1 | const 0 | -
HumanoidRootPart/Attachment[1] | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 0/0/15 | 0.1..0.5 | 0:0 0.0915:1.99 0.235:3.9 1:6.27 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0957 | (0,55.4,0) | 0 | 0 | -180..180/0 | FC | Box/Top | 1 | 25 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -
HumanoidRootPart/Attachment[1] | ParticleEmitter | 8133845150 | - | 1/0/15 | 0.2..0.25 | 0:0 0.144:0.252 0.352:1.76±0.535 0.836:0.126 1:0 | 0:1 0.181:0.15 0.322:0 0.652:0.175 0.856:0.863 1:1 | 20..50 | (0,475,0) | 10 | 180,-180 | 90/0 | VelParallel | Box/Top | 0.95 | 200 | Y | 100/-/- | L | #ff470a@0>#ffac05@0.0519>#ff5409@0.304>#ff0000@1 | const 0 | -
HumanoidRootPart/Attachment[2] | ParticleEmitter | 116213970344441 | 2x2 OneShot 1fps | 0.5/0/5 | 0.2 | const 4.9 | 0:1 0.509:0.284 1:1 | 0.098 | 0 | 0 | 0 | 0/0 | FCWorldUp | Box/Top | 0 | 10 | Y | -/-/- | - | #ff561e | const 0 | -
UpperTorso | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -5/0/60 | 0.1..0.5 | 0:0 0.0915:1.38 0.235:2.71 1:4.35 | 0:1 0.0296:0.383 0.119:0.147 0.485:0 0.771:0.251 0.907:0.574 1:1 (7kp) | 0.0665 | (0,38.5,0) | 0 | 0 | -180..180/0 | FC | Box/Top | -2 | 25 | Y | -/-/- | - | #ffc69e@0>#ff965a@0.214>#ff5a28@0.609>#ff0000@1 | const 0 | -

## Meshes
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071013 tex=-

## Texture census
- 13013256540: 2 emitters, flipbook ['Grid4x4']
- 17006181290: 1 emitters, flipbook ['Grid4x4']
- 8133845150: 1 emitters, flipbook ['None']
- 116213970344441: 1 emitters, flipbook ['Grid2x2']