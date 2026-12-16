# Layers: Lowerish quality vfx/Aura_BlindObsession
emitters=28 beams=0 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 28/28; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment11` [Attachment] localPos=(0,-2.16,0) rot=identity worldPos=(-150,2.22,441) :: ParticleEmitterx4
- `LeftLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-150,4.16,439) transp=0 :: ParticleEmitterx2
- `LeftLowerArm/Attachment1` [Attachment] localPos=(-0.754,0.344,0.175) rot=rotated worldPos=(-150,4.5,438) :: ParticleEmitterx1
- `LeftLowerArm/Attachment2` [Attachment] localPos=(-0.43,0.471,0.106) rot=rotated worldPos=(-150,4.63,439) :: ParticleEmitterx1
- `RightLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-150,4.16,442) transp=0 :: ParticleEmitterx2
- `RightLowerArm/Attachment3` [Attachment] localPos=(0.619,0.288,-0.697) rot=rotated worldPos=(-149,4.44,443) :: ParticleEmitterx1
- `RightLowerArm/Attachment4` [Attachment] localPos=(0.389,0.288,-0.427) rot=rotated worldPos=(-150,4.44,443) :: ParticleEmitterx1
- `LeftLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-150,2.18,440) transp=0 :: ParticleEmitterx2
- `UpperTorso/Attachment9` [Attachment] localPos=(-0.118,0.102,0.546) rot=rotated worldPos=(-150,4.68,441) :: ParticleEmitterx1
- `UpperTorso/Attachment7` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-150,4.58,441) :: ParticleEmitterx2, PointLightx1
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-150,4.58,441) transp=0 :: ParticleEmitterx3
- `UpperTorso/Attachment8` [Attachment] localPos=(-1.16,1.2,-0.428) rot=rotated worldPos=(-149,5.78,440) :: ParticleEmitterx1
- `UpperTorso/Attachment5` [Attachment] localPos=(-0.906,1.2,-0.181) rot=rotated worldPos=(-150,5.78,440) :: ParticleEmitterx1
- `UpperTorso/Attachment6` [Attachment] localPos=(0.825,0.916,-0.292) rot=rotated worldPos=(-150,5.5,442) :: ParticleEmitterx1
- `UpperTorso/Attachment10` [Attachment] localPos=(1.18,0.866,-0.318) rot=rotated worldPos=(-150,5.45,442) :: ParticleEmitterx1
- `RightLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-150,2.18,441) transp=0 :: ParticleEmitterx2
- `LowerTorso` [MeshPart] size=[2, 0.4001, 1] pos=(-150,3.58,441) transp=0 :: ParticleEmitterx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 19 emitters (burst 19, timed-window 0); EmitDuration values {None: 19}
- delay 0s: 9 emitters (burst 9, timed-window 0); EmitDuration values {0: 9}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment11 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | -1/0/5 | 1..2 | 0:1.2 1:7.54 | 0:0 1:0.579 | 0.12 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | 0.1 | 4 | Y | -/-/- | L | #52ffcb | 0:-0.578 1:0.54 | -
HumanoidRootPart/Attachment11 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | -1/0/5 | 1..2 | 0:1.2 1:9.05 | 0:0 1:0.579 | 0.12 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | 0.1 | 4 | Y | -/-/- | L | #52ffcb | 0:0.168 1:0.54 | -
HumanoidRootPart/Attachment11 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | 0/0/5 | 1..2 | 0:1.44 1:10.9 | 0:0 1:0.579 | 0.144 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | -1 | 4 | Y | -/-/- | L | #000000 | 0:0.168 1:0.54 | -
HumanoidRootPart/Attachment11 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | 0/0/5 | 1..2 | 0:1.44 1:9.05 | 0:0 1:0.579 | 0.144 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 4 | Y | -/-/- | L | #000000 | 0:-0.578 1:0.54 | -
LeftLowerArm | ParticleEmitter | 16866150548 | 8x8 OneShot 1fps | 0/0/2 | 3..6 | 0:1.33 1:2.64 | const 0 | 0.0419 | 0 | 0 | 0 | 0/0 | VelParallel | Box/Top | 1 | 2 | Y | -/-/- | L | #57ffdd@0>#57ffdd@0.0433>#06120f@0.23>#000000@1 | const 0 | -
LeftLowerArm | ParticleEmitter | 16865899680 | 4x4 OneShot 1fps | 0/0/2 | 0.2..1 | 0:1.71 1:3.37 | const 0 | 0.0537 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 10 | Y | -/-/- | - | #57ffdd@0>#57ffdd@0.0433>#06120f@0.725>#000000@1 | 0:0 1:1.35 | -
LeftLowerArm/Attachment1 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 0.646 | const 0 | 0.0512 | 0 | 0 | 0 | 45/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
LeftLowerArm/Attachment2 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 1.12 | const 0 | 0.0885 | 0 | 0 | 0 | 25/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
LeftLowerLeg | ParticleEmitter | 16866150548 | 8x8 OneShot 1fps | 0/0/2 | 3..6 | 0:1.33 1:2.64 | const 0 | 0.0419 | 0 | 0 | 0 | 0/0 | VelParallel | Box/Top | 1 | 2 | Y | -/-/- | L | #57ffdd@0>#57ffdd@0.0433>#06120f@0.23>#000000@1 | const 0 | -
LeftLowerLeg | ParticleEmitter | 16865899680 | 4x4 OneShot 1fps | 0/0/2 | 0.2..1 | 0:1.71 1:3.37 | const 0 | 0.0537 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 10 | Y | -/-/- | - | #57ffdd@0>#57ffdd@0.0433>#06120f@0.725>#000000@1 | 0:0 1:1.35 | -
LowerTorso | ParticleEmitter | 16866150548 | 8x8 OneShot 1fps | 0/0/2 | 3..6 | 0:1.33 1:2.64 | const 0 | 0.0419 | 0 | 0 | 0 | 0/0 | VelParallel | Box/Top | 1 | 2 | Y | -/-/- | L | #57ffdd@0>#57ffdd@0.0433>#06120f@0.23>#000000@1 | const 0 | -
LowerTorso | ParticleEmitter | 16865899680 | 4x4 OneShot 1fps | 0/0/2 | 0.2..1 | 0:1.71 1:3.37 | const 0 | 0.0537 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 10 | Y | -/-/- | - | #57ffdd@0>#57ffdd@0.0433>#06120f@0.725>#000000@1 | 0:0 1:1.35 | -
RightLowerArm | ParticleEmitter | 16866150548 | 8x8 OneShot 1fps | 0/0/2 | 3..6 | 0:1.33 1:2.64 | const 0 | 0.0419 | 0 | 0 | 0 | 0/0 | VelParallel | Box/Top | 1 | 2 | Y | -/-/- | L | #57ffdd@0>#57ffdd@0.0433>#06120f@0.23>#000000@1 | const 0 | -
RightLowerArm | ParticleEmitter | 16865899680 | 4x4 OneShot 1fps | 0/0/2 | 0.2..1 | 0:1.71 1:3.37 | const 0 | 0.0537 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 10 | Y | -/-/- | - | #57ffdd@0>#57ffdd@0.0433>#06120f@0.725>#000000@1 | 0:0 1:1.35 | -
RightLowerArm/Attachment3 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 0.646 | const 0 | 0.0512 | 0 | 0 | 0 | 45/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
RightLowerArm/Attachment4 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 1.12 | const 0 | 0.0885 | 0 | 0 | 0 | 25/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
RightLowerLeg | ParticleEmitter | 16866150548 | 8x8 OneShot 1fps | 0/0/2 | 3..6 | 0:1.33 1:2.64 | const 0 | 0.0419 | 0 | 0 | 0 | 0/0 | VelParallel | Box/Top | 1 | 2 | Y | -/-/- | L | #57ffdd@0>#57ffdd@0.0433>#06120f@0.23>#000000@1 | const 0 | -
RightLowerLeg | ParticleEmitter | 16865899680 | 4x4 OneShot 1fps | 0/0/2 | 0.2..1 | 0:1.71 1:3.37 | const 0 | 0.0537 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 10 | Y | -/-/- | - | #57ffdd@0>#57ffdd@0.0433>#06120f@0.725>#000000@1 | 0:0 1:1.35 | -
UpperTorso | ParticleEmitter | 13013256540 | 4x4 OneShot 1fps | -25/0/50 | 0.5..1 | 0:0 0.0915:1.95 0.235:3.82 1:6.15 | 0:1 0.0638:0.556 0.164:0.456 0.504:0.337 0.824:0.414 0.921:0.521 1:1 (7kp) | 0.0939 | (0,5,0) | 0 | 0 | -180..180/0 | FC | Box/Top | -0.5 | 2 | Y | -/-/- | - | #50ffd9@0>#46debd@0.552>#000000@1 | const 0 | -
UpperTorso | text | 100641853729658 | - | 1/0/3 | 0.6 | const 2.56 | 0:1 0.155:0.249 0.359:0 0.654:0.158 1:1 | 16..32 | 0 | 25 | 360,360 | -25..25/0 | FC | Box/Top | 2 | 0.5 | Y | -/-/- | - | #ffffff | const 0 | -
UpperTorso | text | 121986057844728 | - | 1/0/3 | 0.6 | const 3.69 | 0:1 0.155:0.249 0.359:0 0.654:0.158 1:1 | 23..46.1 | 0 | 25 | 360,360 | -25..25/0 | FC | Box/Top | 2 | 1.5 | Y | -/-/- | - | #ffffff | const 0 | -
UpperTorso/Attachment10 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 0.646 | const 0 | 0.0512 | 0 | 0 | 0 | 45/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
UpperTorso/Attachment5 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 1.39 | const 0 | 0.111 | 0 | 0 | 0 | 25/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
UpperTorso/Attachment6 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 1.12 | const 0 | 0.0885 | 0 | 0 | 0 | 25/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
UpperTorso/Attachment7 | ParticleEmitter | 15855917528 | 4x4 OneShot 1fps | -5/0/5 | 1..2 | 0:0 1:5.9 | 0:0 1:0.727 | 0.144 | 0 | 0 | 360,360 | -180..180/0 | FC | Box/Top | -1 | 5 | Y | -/-/- | L | #52ffcb@0>#44d3a8@0.422>#081914@0.663>#000000@1 | const 0 | -
UpperTorso/Attachment7 | ParticleEmitter | 16865854535 | 4x4 OneShot 1fps | -5/0/5 | 1..2 | 0:0 1:8.5 | 0:0 1:0.727 | 0.207 | 0 | 0 | 360,360 | -180..180/0 | FC | Box/Top | -1 | 5 | Y | -/-/- | L | #52ffcb@0>#44d3a8@0.678>#081914@0.799>#000000@1 | const 0 | -
UpperTorso/Attachment8 | Circle | 136724319117686 | - | 0/0/2.3 | 1 | const 0.807 | const 0 | 0.064 | 0 | 0 | 0 | 45/0 | VelPerpendicular | Box/Rig | 0 | 25 | Y | 5/0/0 | L | #62ffbe | const 0.3 | EmitType=attribute
UpperTorso/Attachment9 | Circle | 119633194454523 | - | -4/0/1 | 1 | const 3.85 | const 0 | 0.0013 | 0 | 0 | 0 | -55/0 | VelPerpendicular | Box/Bot | 0 | 25 | Y | 5/0/0 | L | #50ffe2 | const 0 | EmitType=attribute

## Lights
- `UpperTorso/Attachment7/PointLight` [PointLight] brightness=3 range=8 color=[0.2235, 1, 0.7804] enabled=True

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
- 136724319117686: 8 emitters, flipbook ['None']
- 16866150548: 5 emitters, flipbook ['Grid8x8']
- 16865899680: 5 emitters, flipbook ['Grid4x4']
- 15828867903: 4 emitters, flipbook ['Grid4x4']
- 119633194454523: 1 emitters, flipbook ['None']
- 15855917528: 1 emitters, flipbook ['Grid4x4']
- 16865854535: 1 emitters, flipbook ['Grid4x4']
- 13013256540: 1 emitters, flipbook ['Grid4x4']
- 100641853729658: 1 emitters, flipbook ['None']
- 121986057844728: 1 emitters, flipbook ['None']