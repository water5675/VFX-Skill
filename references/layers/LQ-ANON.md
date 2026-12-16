# Layers: Lowerish quality vfx/Aura_Anon
emitters=36 beams=0 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 36/36; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Faces` [Attachment] localPos=(0,-0.252,0) rot=identity worldPos=(-178,4.1,458) :: ParticleEmitterx2
- `HumanoidRootPart/Cards` [Attachment] localPos=(0,0.953,0) rot=identity worldPos=(-178,5.3,458) :: ParticleEmitterx1
- `HumanoidRootPart/Particle` [Attachment] localPos=(0,-0.968,0) rot=identity worldPos=(-178,3.38,458) :: ParticleEmitterx3
- `Head` [MeshPart] size=[1.1978, 1.2024, 1.1979] pos=(-178,5.85,458) transp=0 :: ParticleEmitterx2
- `LeftHand` [MeshPart] size=[1, 0.3001, 1] pos=(-177,3.5,456) transp=0 :: ParticleEmitterx2
- `RightHand` [MeshPart] size=[1, 0.3001, 1] pos=(-178,3.5,459) transp=0 :: ParticleEmitterx2
- `LeftLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-177,4.13,456) transp=0 :: ParticleEmitterx2
- `RightLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-178,4.13,459) transp=0 :: ParticleEmitterx2
- `LeftUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-177,4.72,456) transp=0 :: ParticleEmitterx2
- `RightUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-178,4.72,459) transp=0 :: ParticleEmitterx2
- `LeftFoot` [MeshPart] size=[1, 0.3, 1] pos=(-177,1.5,457) transp=0 :: ParticleEmitterx2
- `LeftLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-177,2.15,457) transp=0 :: ParticleEmitterx2
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-178,4.55,458) transp=0 :: ParticleEmitterx2
- `LeftUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-177,2.93,457) transp=0 :: ParticleEmitterx2
- `RightFoot` [MeshPart] size=[1, 0.3, 1] pos=(-178,1.5,458) transp=0 :: ParticleEmitterx2
- `RightLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-178,2.15,458) transp=0 :: ParticleEmitterx2
- `LowerTorso` [MeshPart] size=[2, 0.4001, 1] pos=(-178,3.55,458) transp=0 :: ParticleEmitterx2
- `RightUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-178,2.93,458) transp=0 :: ParticleEmitterx2
- `HumanoidRootPart/Light` [Attachment] localPos=(0,-2.03,0) rot=identity worldPos=(-178,2.32,458) :: PointLightx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 36 emitters (burst 36, timed-window 0); EmitDuration values {None: 36}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
Head | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
HumanoidRootPart/Cards | Cards | 85877768465936 | 2x2 Random 1fps rnd | 1/0/2 | 1..3 | const 0.5 | 0:1 0.115:0 0.502:1 0.871:0 1:1 | 15 | (0,-10,0) | 10 | 360,360 | 0/50 | FC | Box/Top | 0 | 2 | Y | -/-/- | - | #f9f9f9 | 0:0 0.873:0±0.0375 0.925:1.16±0.713 1:-0.6±0.975 | -
HumanoidRootPart/Faces | Facehappy | 84383250905137 | - | 1/0/1 | 1..2 | const 0.6 | 0:1 0.115:0 0.871:0 1:1 | 20 | (0,4,0) | 10 | 360,360 | 0/-20 | FC | Box/Top | 0 | 2 | Y | -/-/- | - | #f9f9f9 | const 0 | -
HumanoidRootPart/Faces | Facesad | 139500264709395 | - | 1/0/1 | 1..2 | const 0.6 | 0:1 0.115:0 0.871:0 1:1 | 20 | (0,4,0) | 10 | 360,360 | 0/20 | FC | Box/Top | 0 | 2 | Y | -/-/- | - | #f9f9f9 | const 0 | -
HumanoidRootPart/Particle | Haha | 92034245163777 | - | 1/0/4.3 | 3 | const 0.4 | 0:0 0.733:0 1:0.7±0.3 | 1 | 0 | 0 | 50,50 | 5/5 | FC | Box/Top | -1 | 2 | Y | -/-/- | - | #ffffff | 0:0 0.785:-0.15±0.521 1:-0.938±0.675 | -
HumanoidRootPart/Particle | Hihi | 97624449546939 | - | 1/0/4.3 | 3 | const 0.4 | 0:0 0.733:0 1:0.7±0.3 | 1 | 0 | 0 | 50,50 | 5/-5 | FC | Box/Top | -1 | 2 | Y | -/-/- | - | #ffffff | 0:0 0.785:-0.15±0.521 1:-0.938±0.675 | -
HumanoidRootPart/Particle | Star | 7216849325 | - | 1/0/10 | 1 | 0:0.2 0.509:0.875 1:0.2 | 0:1 0.115:0 0.871:0 1:1 | 25 | (0,10,0) | 10 | 360,360 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | - | #f9f9f9 | 0:0 0.873:0±0.0375 0.925:1.16±0.713 1:-0.6±0.975 | -
LeftFoot | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftFoot | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LeftHand | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftHand | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LeftLowerArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftLowerArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LeftLowerLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftLowerLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LeftUpperArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftUpperArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LeftUpperLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LeftUpperLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
LowerTorso | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
LowerTorso | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightFoot | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightFoot | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightHand | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightHand | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightLowerArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightLowerArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightLowerLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightLowerLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightUpperArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightUpperArm | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
RightUpperLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
RightUpperLeg | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -
UpperTorso | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 0/0/0 | 0.2..0.4 | const 0.7 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #000000 | const 0 | -
UpperTorso | ParticleEmitter | 126302640718706 | 4x4 Loop 30fps | 1/0/10 | 0.2..0.4 | const 0.5 | const 0 | 0.01 | 0 | 0 | 0.5,0.5 | 0/50 | FC | Box/Top | -1 | 50 | Y | -/-/- | L | #ffffff | const 0 | -

## Lights
- `HumanoidRootPart/Light/PointLight` [PointLight] brightness=3 range=3 color=[1, 1, 1] enabled=True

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
- 126302640718706: 30 emitters, flipbook ['Grid4x4']
- 84383250905137: 1 emitters, flipbook ['None']
- 139500264709395: 1 emitters, flipbook ['None']
- 85877768465936: 1 emitters, flipbook ['Grid2x2']
- 97624449546939: 1 emitters, flipbook ['None']
- 92034245163777: 1 emitters, flipbook ['None']
- 7216849325: 1 emitters, flipbook ['None']