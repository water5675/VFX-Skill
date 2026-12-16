# Layers: Lowerish quality vfx/Aura_Atomic
emitters=5 beams=32 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 5/5; beams enabled 32/32; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-140,4.94,495) transp=1 :: ParticleEmitterx2, Beamx32, PointLightx1
- `HumanoidRootPart/Attachment25` [Attachment] localPos=(-0.0528,-2.97,0.166) rot=rotated worldPos=(-141,1.97,495) :: ParticleEmitterx3

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay 0s: 4 emitters (burst 4, timed-window 0); EmitDuration values {0: 1, None: 3}
- delay 0.1s: 1 emitters (burst 0, timed-window 1); EmitDuration values {1: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | AZFI20 | 13413826512 | 8x8 OneShot 1fps | 1/0/10 | 0.3..1.3 | 0:0 0.778:1.35±0.345 1:0 | const 0 | 10.6..200 | (0,48,0) | 30 | 360,360 | -180..180/0 | FC | Box/Top | 0 | 25 | Y | 30/0/0 | - | #6e34ff | const 0 | -
HumanoidRootPart | AOESPARK2 | 9206957843 | 8x8 OneShot 30fps | 0.5/0/15 | 0.1..0.3 | const 10.1 | const 0 | 0.458 | 0 | 15 | -360,360 | -180..180/5 | VelParallel | Box/Bac | 0 | 15 | Y | 3/0.1/1 | L | #8a23ff | const 0.1 | -
HumanoidRootPart/Attachment25 | Aura2 | 16860267787 | 4x4 OneShot 1fps | 1/0/15 | 0.2..0.4 | const 6 | const 0.9 | 30..180 | (0,2000,0) | 100 | 0,360 | 0/0 | FCWorldUp | Box/Top | 1 | 15 | Y | 25/0/- | - | #9225ff | const 0.5 | -
HumanoidRootPart/Attachment25 | Sparks1 | 8114157061 | - | 1/0/10 | 0.2..1 | 0:0 0.192:1.22±0.621 1:0 | 0:1 0.323:1 0.404:0 1:0 | 34..453 | (0,1e+03,0) | 100 | 0,360 | 90/0 | VelParallel | Box/Top | -1 | 15 | Y | 25/0/- | - | #5f29ff | 0:-0.689 1:0.988 | -
HumanoidRootPart/Attachment25 | Sparks1 | 8114157061 | - | 1/0/10 | 0.2..1 | 0:0 0.192:1.22±0.621 1:0 | 0:1 0.323:1 0.404:0 1:0 | 34..204 | (0,1e+03,0) | 100 | 0,360 | 90/0 | VelParallel | Box/Top | -1 | 15 | Y | 25/0/- | - | #5f29ff | 0:-0.689 1:3 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam28 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment24 -> Attachment23 | -
HumanoidRootPart | Beam4 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment5 -> Attachment6 | -
HumanoidRootPart | Beam19 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment8 -> Attachment7 | -
HumanoidRootPart | Beam27 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment21 -> Attachment22 | -
HumanoidRootPart | Beam17 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment1 -> Attachment2 | -
HumanoidRootPart | Beam29 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment25 -> Attachment26 | -
HumanoidRootPart | Beam26 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment17 -> Attachment18 | -
HumanoidRootPart | Beam14 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment28 -> Attachment27 | -
HumanoidRootPart | Beam24 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment13 -> Attachment14 | -
HumanoidRootPart | Beam18 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment4 -> Attachment3 | -
HumanoidRootPart | Beam30 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment28 -> Attachment27 | -
HumanoidRootPart | Beam25 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment20 -> Attachment19 | -
HumanoidRootPart | Beam6 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment9 -> Attachment10 | -
HumanoidRootPart | Beam2 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment4 -> Attachment3 | -
HumanoidRootPart | Beam13 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment25 -> Attachment26 | -
HumanoidRootPart | Beam21 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment12 -> Attachment11 | -
HumanoidRootPart | Beam8 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment13 -> Attachment14 | -
HumanoidRootPart | Beam3 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment8 -> Attachment7 | -
HumanoidRootPart | Beam11 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment21 -> Attachment22 | -
HumanoidRootPart | Beam20 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment5 -> Attachment6 | -
HumanoidRootPart | Beam12 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment24 -> Attachment23 | -
HumanoidRootPart | Beam22 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment9 -> Attachment10 | -
HumanoidRootPart | Beam15 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment30 -> Attachment29 | -
HumanoidRootPart | Beam1 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment1 -> Attachment2 | -
HumanoidRootPart | Beam5 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment12 -> Attachment11 | -
HumanoidRootPart | Beam31 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment30 -> Attachment29 | -
HumanoidRootPart | Beam7 | 8089467613 | 1/5 | 1.33>3.98 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment16 -> Attachment15 | -
HumanoidRootPart | Beam16 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment32 -> Attachment31 | -
HumanoidRootPart | Beam10 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment17 -> Attachment18 | -
HumanoidRootPart | Beam9 | 8089467613 | 1/5 | 2.07>6.22 | -5/1 | 10 | 1/Stretch/1 | n | 0:1 0.279:1 0.36:0.075 1:1 | #8741ff | Y | Attachment20 -> Attachment19 | -
HumanoidRootPart | Beam23 | 18925205019 | 1/5 | 1.33>3.98 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment16 -> Attachment15 | -
HumanoidRootPart | Beam32 | 18925205019 | 1/5 | 2.07>6.22 | -5/1 | 10 | 0.625/Stretch/0.8 | n | 0:1 0.156:1 0.36:0.075 1:1 | #8741ff | Y | Attachment32 -> Attachment31 | -

## Lights
- `HumanoidRootPart/PointLight` [PointLight] brightness=5 range=8 color=[0.4392, 0.2157, 1] enabled=True

## Meshes
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071049 tex=-

## Texture census
- 8114157061: 2 emitters, flipbook ['None']
- 9206957843: 1 emitters, flipbook ['Grid8x8']
- 13413826512: 1 emitters, flipbook ['Grid8x8']
- 16860267787: 1 emitters, flipbook ['Grid4x4']