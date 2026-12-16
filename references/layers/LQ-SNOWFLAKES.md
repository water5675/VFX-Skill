# Layers: Lowerish quality vfx/Aura_SnowFlakes
emitters=11 beams=5 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 11/11; beams enabled 5/5; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment1` [Attachment] localPos=(-0.499,0.217,-0.648) rot=identity worldPos=(-143,4.59,537) :: ParticleEmitterx4, PointLightx1
- `HumanoidRootPart/Attachment2` [Attachment] localPos=(0,-3.16,0) rot=identity worldPos=(-144,1.21,537) :: ParticleEmitterx2
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-144,4.58,537) transp=0 :: ParticleEmitterx4
- `UpperTorso/Attachment0` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-144,4.58,537) :: ParticleEmitterx1
- `HumanoidRootPart/Attachment3` [Attachment] localPos=(2.75,0.07,-0.641) rot=identity worldPos=(-144,4.45,540) :: Beamx2
- `UpperTorso/cape` [Attachment] localPos=(-0.359,0.803,0.374) rot=identity worldPos=(-145,5.38,537) :: Beamx3

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}
- delay 0s: 5 emitters (burst 5, timed-window 0); EmitDuration values {0: 3, None: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment1 | FLAME SHARDS 22 | 16879789169 | - | 1/0/25 | 0.5 | 0:2.06 0.389:4.08±2.26 1:5.9 | 0:1 0.0724:0.809 0.209:0.618 0.469:0.481 0.872:0.853 1:1 | 0.0001 | 0 | 5 | 0 | -180..180/0 | FC | Box/Volu/Inw/Bot | 1 | 5 | Y | 1/0/0 | L | #7083ff | const 0 | -
HumanoidRootPart/Attachment1 | ParticleEmitter | 118727803018114 | - | 0/0/2.5 | 0.6 | 0:0.452 0.0394:1.13 0.0686:0.904 1:0.961 | 0:1 0.145:0.224 0.424:0.0328 0.675:0.164 1:1 | 0.0117 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Fro | 0 | 1 | Y | -/-/- | L | #8fa4ff | const 0 | -
HumanoidRootPart/Attachment1 | ParticleEmitter | 15441333797 | 4x4 OneShot 1fps | -1/0/5 | 0.6 | 0:1.12 0.0394:2.81 0.0686:2.25 1:2.39 | 0:1 0.145:0.224 0.424:0.0328 0.675:0.164 1:1 | 0.0292 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Fro | 0.1 | 1 | Y | -/-/- | L | #5e7cff | const 0.3 | -
HumanoidRootPart/Attachment1 | ParticleEmitter | 125315542080455 | - | 1/0/4 | 0.6 | 0:2.09 1:0 | 0:1 0.145:0.224 0.424:0.0328 0.675:0.164 1:1 | 0.0169 | 0 | 0 | 0 | 0/360 | VelPerpendicular | Box/Fro | 0 | 4 | Y | -/-/- | L | #8fa4ff | const 0 | -
HumanoidRootPart/Attachment2 | Sparks1 | 8114157061 | - | 1/0/10 | 0.2..1 | 0:0 0.192:0.608±0.31 1:0 | 0:1 0.323:1 0.404:0 1:0 | 17..226 | (0,500,0) | 100 | 0,360 | 90/0 | VelParallel | Box/Rig | -1 | 15 | Y | 25/0/- | - | #6380ff | 0:-0.689 1:0.988 | -
HumanoidRootPart/Attachment2 | Sparks1 | 8114157061 | - | 1/0/10 | 0.2..1 | 0:0 0.192:0.608±0.31 1:0 | 0:1 0.323:1 0.404:0 1:0 | 17..102 | (0,500,0) | 100 | 0,360 | 90/0 | VelParallel | Box/Rig | -1 | 15 | Y | 25/0/- | - | #6380ff | 0:-0.689 1:3 | -
UpperTorso | AZFI20 | 13413826512 | 8x8 OneShot 1fps | 1/0/10 | 0.3..1.3 | 0:0 0.778:0.674±0.172 1:0 | const 0 | 5.29..100 | (0,24,0) | 25 | 360,360 | -180..180/0 | FC | Box/Top | 0 | 25 | Y | 30/0/0 | - | #7b88ff | const 0 | -
UpperTorso | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | 0:0 0.0915:1.76 0.235:3.46 1:5.56 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 0.0849 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -1 | 4 | Y | -/-/- | L | #ffffff@0>#7d8aff@1 | const 0 | -
UpperTorso | ParticleEmitter | 14919880888 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | 0:0 0.0915:1.47 0.235:2.88 1:4.63 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 0.0708 | 0 | 0 | 0 | -180..180/0 | FC | Box/Top | -1 | 4 | Y | -/-/- | L | #709dff | const 0 | -
UpperTorso | Specs23 | 17226850679 | 4x4 OneShot 1fps | 1/0/5 | 0.2..1 | 0:0 0.252:0.398±0.268 1:0 | const 0 | 13.4..53.5 | (0,40,0) | 15 | 360,360 | -360..360/-300..300 | FC | Box/Top | 0 | 50 | Y | 6/0/0 | - | #5964ff@0>#ffffff@1 | const -0.3 | -
UpperTorso/Attachment0 | ParticleEmitter | 12110213243 | 4x4 OneShot 1fps | 0/0/5 | 0.5..1 | 0:0 1:3.46 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 18 | 0 | 15 | 360,360 | -80/0 | VelParallel | Box/Top | -1 | 15 | Y | -/-/- | L | #ffffff@0>#8f9aff@0.289>#4a71ff@1 | 0:0 1:0.6±0.525 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment3 | Beam | 5830549480 | 1/4 | 1.6>1.6 | 0/0 | 10 | 0.125/Stretch/2 | n | 0:1 0.0811:0.393 0.183:0.224 0.458:0.437 1:1 | #ffffff@0>#3e58ff@1 | Y | Attachment3 -> Attachment4 | -
HumanoidRootPart/Attachment3 | Beam | 5830549480 | 1/4 | 1.02>1.02 | 0/0 | 10 | 1/Stretch/2 | n | 0:1 0.0811:0.393 0.183:0.224 0.458:0.437 1:1 | #ffffff@0>#3e58ff@1 | Y | Attachment3 -> Attachment4 | -
UpperTorso/cape | Beam | 12278581364 | 1/4 | 1>10 | 0/0 | 10 | 0.5/Stretch/1 | Y | 0:1 0.0811:0.393 0.183:0.224 0.458:0.437 1:1 | #ffffff@0>#3e58ff@1 | Y | cape -> cape1 | -
UpperTorso/cape | Beam | 12278581364 | 1/4 | 1>7 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.0811:0.393 0.183:0.224 0.458:0.437 1:1 | #ffffff@0>#3e58ff@1 | Y | cape -> cape1 | -
UpperTorso/cape | Beam | 13486415669 | 1/4 | 1>5 | 0/0 | 10 | 0.125/Stretch/1 | Y | 0:1 0.0811:0.393 0.183:0.224 0.458:0.437 1:1 | #ffffff@0>#3e58ff@1 | Y | cape -> cape1 | -

## Lights
- `HumanoidRootPart/Attachment1/PointLight` [PointLight] brightness=2 range=8 color=[0.349, 0.502, 1] enabled=True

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
- 8114157061: 2 emitters, flipbook ['None']
- 118727803018114: 1 emitters, flipbook ['None']
- 15441333797: 1 emitters, flipbook ['Grid4x4']
- 125315542080455: 1 emitters, flipbook ['None']
- 16879789169: 1 emitters, flipbook ['None']
- 13013256540: 1 emitters, flipbook ['Grid4x4']
- 14919880888: 1 emitters, flipbook ['Grid4x4']
- 12110213243: 1 emitters, flipbook ['Grid4x4']
- 13413826512: 1 emitters, flipbook ['Grid8x8']
- 17226850679: 1 emitters, flipbook ['Grid4x4']