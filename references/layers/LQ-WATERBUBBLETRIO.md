# Layers: Lowerish quality vfx/Aura_WaterBubbleTrio
emitters=12 beams=1 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 12/12; beams enabled 1/1; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-121,4.56,504) transp=0 :: ParticleEmitterx2
- `HumanoidRootPart/Attachment5` [Attachment] localPos=(4.19,-0.312,1.59) rot=rotated worldPos=(-122,4.05,508) :: ParticleEmitterx1
- `HumanoidRootPart/Attachment3` [Attachment] localPos=(0,-2.85,0) rot=identity worldPos=(-121,1.51,504) :: ParticleEmitterx7
- `HumanoidRootPart/Attachment6` [Attachment] localPos=(-3.96,-0.312,1.84) rot=rotated worldPos=(-122,4.05,500) :: ParticleEmitterx1
- `HumanoidRootPart/Attachment4` [Attachment] localPos=(-0.129,1.16,2.9) rot=rotated worldPos=(-124,5.52,504) :: ParticleEmitterx1
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-121,4.36,504) transp=1 :: Beamx1
- `HumanoidRootPart/Attachment2` [Attachment] localPos=(0,10.8,0) rot=identity worldPos=(-121,15.1,504) :: SpotLightx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}
- delay 0s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment3 | B | 16865817861 | 4x4 OneShot 30fps | 1/0/5 | 0.3..0.6 | 0:1.24 1:0 | const 0 | 132..189 | (0,400,0) | 35 | -360,360 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | 1/0/- | - | #273f94 | const 0 | -
HumanoidRootPart/Attachment3 | B | 15056626828 | 2x2 OneShot 30fps | 1/0/40 | 0.3..0.6 | 0:1.03 1:0 | const 0 | 110..157 | (0,200,0) | 35 | -360,360 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | 1/0/- | - | #273f94 | const 0 | -
HumanoidRootPart/Attachment3 | ParticleEmitter | 16865854535 | 4x4 OneShot 1fps | 1/0/1 | 1..2 | 0:4.48 0.282:8.56 1:15.9 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0229 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | - | #92bcff@0>#66a1ff@0.27>#0b2cff@1 | const 0 | -
HumanoidRootPart/Attachment3 | ParticleEmitter | 76951334461630 | 8x8 OneShot 1fps | 0/0/1 | 1..2 | 0:3.73 0.282:7.13 1:13.3 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0191 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | - | #92bcff@0>#66a1ff@0.27>#0b2cff@1 | const 0 | -
HumanoidRootPart/Attachment3 | ParticleEmitter | 76951334461630 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | 0:2.49 0.282:4.76 1:8.85 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0127 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | - | #92bcff@0>#66a1ff@0.27>#0b2cff@1 | const 0 | -
HumanoidRootPart/Attachment3 | water | 14261754295 | 8x8 OneShot 30fps | 1/0/5 | 0.5..1 | 0:4.23 1:12.3 | 0:0.316 1:1 | 0.0012 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/0/- | - | #2054ff | const 0 | -
HumanoidRootPart/Attachment3 | water wave | 13992197350 | 4x4 OneShot 30fps | 1/0/5 | 0.5..1 | 0:3.61 1:12.3 | 0:0 1:1 | 0.0012 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/0/- | - | #2054ff | const 0 | -
HumanoidRootPart/Attachment4 | ParticleEmitter | 114462580961057 | - | 0/0/2.5 | 1..2 | const 3 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0159 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | L | #abafff | const 0 | -
HumanoidRootPart/Attachment5 | ParticleEmitter | 113961543734992 | - | 0/0/2.5 | 1..2 | const 3 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0159 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | L | #abafff | const 0 | -
HumanoidRootPart/Attachment6 | ParticleEmitter | 91261318287060 | - | 0/0/2.5 | 1..2 | const 3 | 0:0 0.355:0.0875 0.515:0.269 1:1 | 0.0159 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | L | #abafff | const 0 | -
UpperTorso | water | 14261754295 | 8x8 OneShot 30fps | 0/0/20 | 0.5..1 | 0:1.8 1:5.24 | 0:0.316 1:1 | 0.0005 | 0 | 0 | 370,370 | -1000..1000/0 | VelParallel | Box/Top | -1 | 5 | Y | 1/0/- | L | #376cff | const 0 | -
UpperTorso | water wave | 13992197350 | 4x4 OneShot 30fps | 0/0/20 | 0.5..1 | 0:1.54 1:5.24 | 0:0 1:1 | 0.0005 | 0 | 0 | 370,370 | -1000..1000/0 | VelParallel | Box/Top | -1 | 5 | Y | 1/0/- | L | #376cff | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam | 16892366666 | 1/1 | 3>15 | 0/0 | 10 | 1/Stretch/1 | Y | 0:1 0.24:0.356 0.627:0.562 1:1 | #ffbf50 | Y | Attachment2 -> Attachment1 | -

## Lights
- `HumanoidRootPart/Attachment2/SpotLight` [SpotLight] brightness=5.38 range=15 color=[1, 0.7647, 0.5569] enabled=True

## Meshes
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430070991 tex=-

## Texture census
- 14261754295: 2 emitters, flipbook ['Grid8x8']
- 13992197350: 2 emitters, flipbook ['Grid4x4']
- 76951334461630: 2 emitters, flipbook ['Grid8x8']
- 113961543734992: 1 emitters, flipbook ['None']
- 16865817861: 1 emitters, flipbook ['Grid4x4']
- 15056626828: 1 emitters, flipbook ['Grid2x2']
- 16865854535: 1 emitters, flipbook ['Grid4x4']
- 91261318287060: 1 emitters, flipbook ['None']
- 114462580961057: 1 emitters, flipbook ['None']