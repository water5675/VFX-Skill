# Layers: Lowerish quality vfx/Aura_Purp
emitters=37 beams=0 trails=0 lights=2 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 37/37; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Feather Left` [Attachment] localPos=(-1.1,0.399,1.02) rot=identity worldPos=(-176,4.67,478) :: ParticleEmitterx1
- `HumanoidRootPart/Feather Right` [Attachment] localPos=(0.909,0.399,1.02) rot=identity worldPos=(-176,4.68,480) :: ParticleEmitterx1
- `HumanoidRootPart/Circle` [Attachment] localPos=(0,-2.4,0) rot=identity worldPos=(-175,1.87,479) :: ParticleEmitterx1, PointLightx1
- `Head` [MeshPart] size=[1.1978, 1.2024, 1.1979] pos=(-175,5.78,479) transp=0 :: ParticleEmitterx2
- `Head/Halo ` [Attachment] localPos=(0.0001,1.95,0.128) rot=rotated worldPos=(-175,7.72,479) :: ParticleEmitterx1
- `Head/Halo /Rain` [Attachment] localPos=(-0.0255,-0.025,0.0334) rot=identity worldPos=(-175,7.69,479) :: ParticleEmitterx1
- `LeftHand` [MeshPart] size=[1, 0.3001, 1] pos=(-175,3.43,478) transp=0 :: ParticleEmitterx2
- `RightHand` [MeshPart] size=[1, 0.3001, 1] pos=(-175,3.43,481) transp=0 :: ParticleEmitterx2
- `LeftLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-175,4.05,478) transp=0 :: ParticleEmitterx2
- `RightLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-175,4.05,481) transp=0 :: ParticleEmitterx2
- `LeftUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-175,4.64,478) transp=0 :: ParticleEmitterx2
- `RightUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-175,4.65,481) transp=0 :: ParticleEmitterx2
- `LeftFoot` [MeshPart] size=[1, 0.3, 1] pos=(-175,1.43,479) transp=0 :: ParticleEmitterx2
- `LeftLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-175,2.08,479) transp=0 :: ParticleEmitterx2
- `UpperTorso/Wing right` [Attachment] localPos=(1.6,-0.157,1.04) rot=rotated worldPos=(-176,4.32,481) :: ParticleEmitterx1
- `UpperTorso/Wing Left` [Attachment] localPos=(-1.62,-0.157,1.2) rot=rotated worldPos=(-176,4.32,478) :: ParticleEmitterx1
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-175,4.48,479) transp=0 :: ParticleEmitterx2
- `LeftUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-175,2.86,479) transp=0 :: ParticleEmitterx2
- `RightFoot` [MeshPart] size=[1, 0.3, 1] pos=(-175,1.43,480) transp=0 :: ParticleEmitterx2
- `RightLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-175,2.08,480) transp=0 :: ParticleEmitterx2
- `LowerTorso` [MeshPart] size=[2, 0.4001, 1] pos=(-175,3.48,479) transp=0 :: ParticleEmitterx2
- `RightUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-175,2.86,480) transp=0 :: ParticleEmitterx2
- `HumanoidRootPart/Light` [Attachment] localPos=(0,-2,0) rot=identity worldPos=(-175,2.28,479) :: PointLightx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 37 emitters (burst 37, timed-window 0); EmitDuration values {None: 37}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
Head | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
Head/Halo  | ParticleEmitter | 10365549270 | - | 1/0/10 | 1.5 | const 1 | 0:0 0.496:0.5±0.156 1:0 | 0.01 | 0 | 0 | 0 | 10/360 | VelPerpendicular | Box/Top | 0 | 2 | Y | -/-/- | L | #f86bfd | const 0 | -
Head/Halo /Rain | ParticleEmitter | 7216979420 | - | 1/0/10 | 5 | const 0.2 | 0:0 0.698:0 1:0.725±0.275 | 5 | (0,-10,0) | 10 | 360,360 | -90/0 | FC | Box/Surf/Out/Bot | 1 | 2 | Y | -/-/- | L | #c60cad | const 0 | -
HumanoidRootPart/Circle | ParticleEmitter | 16509197144 | 4x4 Loop 30fps | 1/0/10 | 1 | const 2.5 | 0:0.0055 0.763:0.535 1:1 | 0.01 | 0 | 0 | 0 | 50/120 | VelPerpendicular | Box/Bot | 0 | 1 | Y | -/-/- | L | #ff38de | const 0 | -
HumanoidRootPart/Feather Left | ParticleEmitter | 115361100558524 | - | 1/0/10 | 2 | const 0.3 | 0:0 0.698:0 1:0.725±0.275 | 2 | 0 | 0 | 50,50 | -50/100 | FC | Box/Bot | 1 | 3 | Y | -/-/- | - | #c60cad | const 0 | -
HumanoidRootPart/Feather Right | ParticleEmitter | 115361100558524 | - | 1/0/10 | 2 | const 0.3 | 0:0 0.698:0 1:0.725±0.275 | 2 | 0 | 0 | 50,50 | -50/100 | FC | Box/Bot | 1 | 3 | Y | -/-/- | - | #c60cad | const 0 | -
LeftFoot | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftFoot | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LeftHand | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftHand | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LeftLowerArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftLowerArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LeftLowerLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftLowerLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LeftUpperArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftUpperArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LeftUpperLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LeftUpperLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
LowerTorso | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
LowerTorso | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightFoot | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightFoot | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightHand | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightHand | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightLowerArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightLowerArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightLowerLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightLowerLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightUpperArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightUpperArm | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
RightUpperLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
RightUpperLeg | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
UpperTorso | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | 1/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #ff20ff | const 0 | -
UpperTorso | ParticleEmitter | 16503694665 | 8x8 Loop 30fps | -2/0/9.72 | 0.5..0.6 | const 0.7 | 0:0.294±0.294 0.0975:0.181±0.181 1:0 | 0.05 | 0 | 0 | 130,130 | 0/10 | FC | Box/Top | -1 | 32 | Y | -/-/- | L | #000000 | const 0 | -
UpperTorso/Wing Left | ParticleEmitter | 82114954422305 | - | 1/0/10 | 2 | const 2 | 0:1 0.502:0 1:1 | 0.01 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff27e9 | 0:0 0.501:0±0.0375 1:0 | -
UpperTorso/Wing right | ParticleEmitter | 82114954422305 | - | 1/0/10 | 2 | const 2 | 0:1 0.502:0 1:1 | 0.01 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff27e9 | 0:0 0.501:0±0.0375 1:0 | -

## Lights
- `HumanoidRootPart/Light/PointLight` [PointLight] brightness=3 range=3 color=[0.9647, 0.4471, 1] enabled=True
- `HumanoidRootPart/Circle/PointLight` [PointLight] brightness=3 range=6 color=[1, 0.4941, 1] enabled=False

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
- 16503694665: 30 emitters, flipbook ['Grid8x8']
- 115361100558524: 2 emitters, flipbook ['None']
- 82114954422305: 2 emitters, flipbook ['None']
- 16509197144: 1 emitters, flipbook ['Grid4x4']
- 10365549270: 1 emitters, flipbook ['None']
- 7216979420: 1 emitters, flipbook ['None']