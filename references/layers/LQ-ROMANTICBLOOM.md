# Layers: Lowerish quality vfx/Aura_RomanticBloom
emitters=7 beams=0 trails=0 lights=0 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 7/7; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment3` [Attachment] localPos=(0,-2.85,0) rot=identity worldPos=(-142,1.52,504) :: ParticleEmitterx3
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-142,4.56,504) transp=0 :: ParticleEmitterx4

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}
- delay 0s: 1 emitters (burst 1, timed-window 0); EmitDuration values {None: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment3 | ParticleEmitter | 76951334461630 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | 0:1.53 0.282:2.92 1:5.44 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0078 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | - | #ffbf66@0>#ff6297@0.452>#ff6198@1 | const 0 | -
HumanoidRootPart/Attachment3 | ParticleEmitter | 76951334461630 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | 0:1.02 0.282:1.95 1:3.62 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0052 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | - | #ffbf66@0>#ff6297@0.452>#ff6198@1 | const 0 | -
HumanoidRootPart/Attachment3 | water wave | 13992197350 | 4x4 OneShot 30fps | 0/0/15 | 0.5..1 | 0:1.48 1:5.03 | 0:0 1:1 | 0.0005 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/0/- | - | #ffbf66@0>#ff6297@0.452>#ff6198@1 | const 0 | -
UpperTorso | IceEmitter | 18671876469 | 2x2 PingPong 0fps rnd | 0/0/4.63 | 1..2.4 | 0:0.26±0.0867 1:0.282±0.13 | 0:1 0.169:0.126 0.518:0 0.89:0.0807 1:1 | 2.88..5.76 | (0,-2.88,0) | 3 | 40,40 | -180..165/-130..140 | FC | Sphere/Volu/Out/Top | -1 | 15 | Y | -/-/- | - | #ee9d56@0>#ee586c@0.562>#ee586c@1 | const 0 | -
UpperTorso | IceEmitter | 16879659749 | 4x4 OneShot 0fps rnd | 0/0/4.63 | 1..2.4 | 0:0.45±0.15 1:0.487±0.225 | 0:1 0.169:0.126 0.518:0 0.89:0.0807 1:1 | 4.98..9.95 | (0,-4.98,0) | 3 | 40,40 | -180..165/-130..140 | FC | Sphere/Volu/Out/Top | -1 | 15 | Y | -/-/- | - | #ee9d56@0>#ee586c@0.562>#ee586c@1 | const 0 | -
UpperTorso | ParticleEmitter | 14919880888 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | 0:0 0.0915:1.47 0.235:2.88 1:4.63 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.827:0.644 1:1 | 0.0708 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -2 | 4 | Y | -/-/- | - | #ff578c | const 0 | -
UpperTorso | StarEmitter | 12872162107 | - | 0/0/4.63 | 0.5..1.2 | 0:0.13±0.052 1:0.156±0.156 | 0:1 0.0399:0 0.454:0.05 0.771:0.281 1:1 | 5.18..13.8 | (0,6.91,0) | 6 | 180,180 | -180..180/-360..360 | FC | Box/Fro | 0 | 15 | Y | -/-/- | - | #ee9d56@0>#ee586c@0.562>#ee586c@1 | const 0 | -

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
- 76951334461630: 2 emitters, flipbook ['Grid8x8']
- 13992197350: 1 emitters, flipbook ['Grid4x4']
- 18671876469: 1 emitters, flipbook ['Grid2x2']
- 16879659749: 1 emitters, flipbook ['Grid4x4']
- 12872162107: 1 emitters, flipbook ['None']
- 14919880888: 1 emitters, flipbook ['Grid4x4']