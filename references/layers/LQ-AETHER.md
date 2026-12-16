# Layers: Lowerish quality vfx/Aura_Aether
emitters=11 beams=10 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 11/11; beams enabled 10/10; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment4` [Attachment] localPos=(4.16,0.258,2.72) rot=rotated worldPos=(-146,4.62,489) :: ParticleEmitterx1
- `HumanoidRootPart/Attachment20` [Attachment] localPos=(0,-2.99,0) rot=identity worldPos=(-143,1.37,485) :: ParticleEmitterx4
- `HumanoidRootPart/Attachment7` [Attachment] localPos=(-3.29,0.258,-2.33) rot=rotated worldPos=(-141,4.61,482) :: ParticleEmitterx1
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-143,4.36,485) transp=1 :: ParticleEmitterx4, Beamx10, PointLightx1
- `HumanoidRootPart/Attachment1` [Attachment] localPos=(-3.22,0.727,2.72) rot=rotated worldPos=(-146,5.08,482) :: ParticleEmitterx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 8 emitters (burst 8, timed-window 0); EmitDuration values {None: 8}
- delay 0s: 1 emitters (burst 1, timed-window 0); EmitDuration values {None: 1}
- delay 2.15s: 2 emitters (burst 2, timed-window 0); EmitDuration values {None: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | 1 | 13448020277 | 4x4 OneShot 24fps | 0/0/5 | 0.1..0.3 | const 1.46 | 0:1 0.35:1 0.367:0 1:0 | 73.2..250 | 0 | 50 | 360,360 | 0/0 | FC | Box/Fro | -1 | 25 | Y | 1/0/- | - | #ffe562 | const -0.5 | -
HumanoidRootPart | ParticleEmitter | 129448582199809 | 4x4 OneShot 1fps | 1/0/3 | 0.5..1 | const 9 | const 0 | 0.18 | 0 | 0 | 360,360 | -180..180/0 | VelParallel | Box/Top | -2 | 5 | Y | -/-/- | - | #4e2bff | const 0 | -
HumanoidRootPart | Specs23 | 9997556038 | - | 1/0/25 | 0.2..1 | 0:0 0.248:0.6±0.171 1:0 | const 0 | 8.57..34.3 | (0,50,0) | 6 | 100,100 | -360..360/-300..300 | FC | Box/Fro | 0 | 50 | Y | 50/2.15/- | - | #ffca60 | const -0.3 | -
HumanoidRootPart | Specs23 | 121618485324424 | - | 1/0/5 | 0.2..1 | 0:0 0.248:0.246±0.0702 1:0 | const 0 | 25..50 | (0,20.5,0) | 10 | 100,100 | -360..360/-300..300 | FC | Box/Fro | 0 | 50 | Y | 50/2.15/- | - | #ffca60 | const -0.3 | -
HumanoidRootPart/Attachment1 | ParticleEmitter | 17842357017 | - | 0/0/5 | 0.7..1 | const 3.92 | const 0 | 0.0098 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #5479ff@0>#5479ff@0.536>#840aff@1 | const -0.2 | -
HumanoidRootPart/Attachment20 | ParticleEmitter | 134660140543497 | 4x4 OneShot 1fps | 0/0/5 | 0.7..1 | 0:5.5 1:8.59±2.41 | const 0 | 0.11 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #5479ff@0>#5479ff@0.304>#820eff@0.51>#840aff@1 | const 0 | -
HumanoidRootPart/Attachment20 | ParticleEmitter | 131087091781060 | 4x4 OneShot 1fps | 0/0/5 | 0.7..1 | 0:5.5 1:8.59±2.41 | const 0 | 0.11 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #5479ff@0>#5479ff@0.304>#820eff@0.51>#840aff@1 | const 0 | -
HumanoidRootPart/Attachment20 | ParticleEmitter | 17837655315 | - | 0/0/5 | 0.1..0.5 | const 5 | const 0 | 0.01 | 0 | 0 | 0 | -60/0 | VelPerpendicular | Box/Top | 0 | 15 | Y | -/-/- | L | #5479ff@0>#5479ff@0.692>#840aff@1 | const 0 | -
HumanoidRootPart/Attachment20 | ParticleEmitter | 12364122981 | - | 1/0/3 | 0.3 | const 5.5 | 0:0 1:1 | 4 | 0 | 0 | 0 | -60/0 | VelPerpendicular | Box/Top | 0 | 15 | Y | -/-/- | L | #5479ff@0>#5479ff@0.692>#840aff@1 | const 0 | -
HumanoidRootPart/Attachment4 | ParticleEmitter | 17841074130 | - | 0/0/5 | 0.7..1 | const 3.92 | const 0 | 0.0098 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #5479ff@0>#5479ff@0.536>#840aff@1 | const -0.2 | -
HumanoidRootPart/Attachment7 | ParticleEmitter | 17841074130 | - | 0/0/5 | 0.7..1 | const 2.51 | const 0 | 0.0063 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #5479ff@0>#5479ff@0.536>#840aff@1 | const -0.8 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam9 | 110811012355416 | 1/25 | 6.64>6.64 | 0/0 | 10 | 1/Stretch/1 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment16 -> Attachment18 | -
HumanoidRootPart | Beam1 | 110811012355416 | 1/25 | 8.71>8.71 | 0/0 | 10 | 1/Stretch/1 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment2 -> Attachment3 | -
HumanoidRootPart | Beam10 | 110811012355416 | 1/25 | 6.64>6.64 | 0/0 | 10 | 0.1/Stretch/0.3 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment16 -> Attachment18 | -
HumanoidRootPart | Beam2 | 110811012355416 | 1/25 | 8.71>8.71 | 0/0 | 10 | 0.1/Stretch/0.3 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment2 -> Attachment3 | -
HumanoidRootPart | Beam3 | 110811012355416 | 1/25 | 7.2>7.2 | 0/0 | 10 | 1/Stretch/1 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment5 -> Attachment6 | -
HumanoidRootPart | Beam4 | 110811012355416 | 1/25 | 7.2>7.2 | 0/0 | 10 | 0.1/Stretch/0.3 | n | 0:1 0.0603:0.287 0.135:0 1:1 | #8731ff | Y | Attachment5 -> Attachment6 | -
HumanoidRootPart | Beam5 | 1803393098 | 0/4 | 0.6>0.5 | 0/0 | 10 | 0.375/Stretch/3 | Y | 0:1 0.498:0 0.764:0 1:1 | #ffcf6e | Y | Attachment8 -> Attachment15 | -
HumanoidRootPart | Beam6 | 1803393098 | 0/4 | 0.6>0.5 | 0/0 | 10 | 0.375/Stretch/3 | Y | 0:1 0.498:0 0.764:0 1:1 | #ffcf6e | Y | Attachment9 -> Attachment13 | -
HumanoidRootPart | Beam7 | 1803393098 | 0/4 | 0.6>0.5 | 0/0 | 10 | 0.25/Stretch/9 | Y | 0:1 0.498:0 0.764:0 1:1 | #ffcf6e | Y | Attachment10 -> Attachment14 | -
HumanoidRootPart | Beam8 | 1803393098 | 0/4 | 0.6>0.5 | 0/0 | 10 | 1.75/Stretch/9 | Y | 0:1 0.498:0 0.764:0 1:1 | #ffcf6e | Y | Attachment11 -> Attachment12 | -

## Lights
- `HumanoidRootPart/PointLight` [PointLight] brightness=2 range=8 color=[0.6196, 0.2353, 1] enabled=True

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
- 17841074130: 2 emitters, flipbook ['None']
- 134660140543497: 1 emitters, flipbook ['Grid4x4']
- 131087091781060: 1 emitters, flipbook ['Grid4x4']
- 17837655315: 1 emitters, flipbook ['None']
- 12364122981: 1 emitters, flipbook ['None']
- 9997556038: 1 emitters, flipbook ['None']
- 121618485324424: 1 emitters, flipbook ['None']
- 17842357017: 1 emitters, flipbook ['None']
- 129448582199809: 1 emitters, flipbook ['Grid4x4']
- 13448020277: 1 emitters, flipbook ['Grid4x4']