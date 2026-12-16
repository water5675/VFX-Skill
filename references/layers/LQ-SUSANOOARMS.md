# Layers: Lowerish quality vfx/Aura_SusanooArms
emitters=28 beams=10 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 28/28; beams enabled 10/10; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-145,4.38,547) transp=1 :: ParticleEmitterx1, Beamx10, PointLightx1
- `HumanoidRootPart/Attachment2` [Attachment] localPos=(0,-0.0765,1.3) rot=identity worldPos=(-146,4.3,547) :: ParticleEmitterx1
- `HumanoidRootPart/Attachment28` [Attachment] localPos=(-4.29,2.98,-3.05) rot=rotated worldPos=(-142,7.36,543) :: ParticleEmitterx1 attrs={'WorldCFrame': [220.5452, 5.9842, -630.2871, -0.6697, -0.3265, -0.667, -0.0005, 0.8984, -0.4392, 0.7426, -0.2938, -0.6018]}
- `HumanoidRootPart/Attachment[2]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-145,4.38,547) :: ParticleEmitterx6
- `HumanoidRootPart/Attachment6` [Attachment] localPos=(4.18,3.08,-3) rot=rotated worldPos=(-142,7.46,551) :: ParticleEmitterx1 attrs={'WorldCFrame': [220.4959, 6.0849, -621.8168, -0.6697, -0.3265, -0.667, -0.1689, 0.9416, -0.2913, 0.7231, -0.0824, -0.6858]}
- `Head` [MeshPart] size=[1.1978, 1.2024, 1.1979] pos=(-145,5.88,547) transp=0 :: ParticleEmitterx2
- `LeftHand` [MeshPart] size=[1, 0.3001, 1] pos=(-145,3.53,546) transp=0 :: ParticleEmitterx1
- `RightHand` [MeshPart] size=[1, 0.3001, 1] pos=(-145,3.53,549) transp=0 :: ParticleEmitterx1
- `LeftLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-145,4.15,546) transp=0 :: ParticleEmitterx2
- `RightLowerArm` [MeshPart] size=[1, 1.0519, 1] pos=(-145,4.16,549) transp=0 :: ParticleEmitterx2
- `LeftUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-145,4.75,546) transp=0 :: ParticleEmitterx1
- `RightUpperArm` [MeshPart] size=[1, 1.1687, 1] pos=(-145,4.75,549) transp=0 :: ParticleEmitterx1
- `LeftFoot` [MeshPart] size=[1, 0.3, 1] pos=(-145,1.53,547) transp=0 :: ParticleEmitterx1
- `LeftLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-145,2.18,547) transp=0 :: ParticleEmitterx1
- `UpperTorso` [MeshPart] size=[2, 1.6, 1] pos=(-145,4.58,547) transp=0 :: ParticleEmitterx1
- `LeftUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-145,2.96,547) transp=0 :: ParticleEmitterx1
- `RightFoot` [MeshPart] size=[1, 0.3, 1] pos=(-145,1.53,548) transp=0 :: ParticleEmitterx1
- `RightLowerLeg` [MeshPart] size=[1, 1.1931, 1] pos=(-145,2.18,548) transp=0 :: ParticleEmitterx1
- `LowerTorso` [MeshPart] size=[2, 0.4001, 1] pos=(-145,3.58,547) transp=0 :: ParticleEmitterx1
- `RightUpperLeg` [MeshPart] size=[1, 1.2166, 0.9999] pos=(-145,2.96,548) transp=0 :: ParticleEmitterx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 24 emitters (burst 24, timed-window 0); EmitDuration values {None: 24}
- delay 0s: 4 emitters (burst 4, timed-window 0); EmitDuration values {None: 4}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | Fire | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.5..1 | 0:2.25 0.563:0.625 1:0.5 | 0:1 0.5:0 1:1 | 2 | (0,5,0) | 2.02 | 0 | -180..180/0 | FC | Box/Top | -0.5 | 10 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
Head | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
HumanoidRootPart | Fire | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.5..1 | 0:2.25 0.563:0.625 1:0.5 | 0:1 0.5:0 1:1 | 2 | (0,5,0) | 2.02 | 0 | -180..180/0 | FC | Box/Top | -0.5 | 10 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 14947864431 | 8x8 OneShot 20fps | 1/0/10 | 2 | const 6 | 0:1 0.502:0 1:1 | 0 | 0 | 1 | -1000,1000 | 0/0 | FCWorldUp | Box/Top | 0 | 1 | Y | -/-/- | - | #d427ff@0>#f94cff@0.503>#d437ff@1 | const 0 | -
HumanoidRootPart/Attachment28 | Fire | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.5..1 | const 2 | 0:1 0.5:0 1:1 | 2 | (0,5,0) | 2.02 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000@0>#000000@0.568>#c601b6@1 | 0:0±0.125 1:0±0.125 | -
HumanoidRootPart/Attachment6 | Fire | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.5..1 | const 2 | 0:1 0.5:0 1:1 | 2 | (0,5,0) | 2.02 | 0 | -180..180/0 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #000000@0>#000000@0.568>#c601b6@1 | 0:0±0.125 1:0±0.125 | -
HumanoidRootPart/Attachment[2] | Glow | 8663278927 | - | 1/0/20 | 0.6 | const 5 | 0:1 0.503:0.856 1:1 | 0 | 0 | 0 | 0 | 0/0 | FC | Box/Top | -1 | 3 | Y | 1/0/- | - | #ff33fc | const 0 | -
HumanoidRootPart/Attachment[2] | HitParticle2 | 12385813444 | - | 0/0/10 | 0.6 | 0:0 1:3.44 | 0:0 0.449:0.606 1:1 | 0.0169 | 0 | 0 | 360,360 | 0/0 | FC | Box/Top | -1 | 6 | Y | 1/0/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment[2] | ParticleEmitter | 9232398267 | 4x4 Loop 30fps | 1/0/10 | 1 | const 3 | 0:1 0.196:0 0.302:1 0.401:0 0.602:0 0.702:1 1:1 (9kp) | 10 | 0 | 10 | 360,360 | -1000..1000/0 | FC | Box/Top | 1 | 3 | Y | -/-/- | L | #e520ff | const 0 | -
HumanoidRootPart/Attachment[2] | Splatter | 11518019293 | 4x4 OneShot 1fps | 0/0/10 | 0.6 | 0:0 1:9.44 | const 0 | 0 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | -1 | 6 | Y | 1/-/- | - | #000000 | const 0 | -
HumanoidRootPart/Attachment[2] | shockwave2 | 13916934000 | - | 0/0/10 | 0.6 | 0:0 1:10 | 0:1 0.175:0 0.46:0 1:1 | 0.0015 | 0 | 0 | 360000,360000 | -360..360/0 | FC | Box/Top | -1 | 6 | Y | 1/0/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment[2] | shockwave2 | 12401154143 | 8x8 OneShot 1fps rnd | 1/0/50 | 0.6 | 0:0 1:10 | 0:1 0.175:0 0.46:0 1:1 | 0.0016 | 0 | 0 | 360000,360000 | -360..360/0 | FC | Box/Top | -1 | 20 | Y | 1/0/- | L | #c804c5@0>#721bc8@0.47>#c804c5@1 | const 0 | -
LeftFoot | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LeftHand | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LeftLowerArm | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LeftLowerArm | ParticleEmitter | 13686383219 | 4x4 OneShot 1fps | -0.5/0/10 | 1 | 0:0 0.2:0.376 0.4:0.568 0.7:0.711 0.9:0.746 1:0.75 1:0.75 (12kp) | 0:1 0.161:0 1:1 | 0.0012 | (0,15,0) | 10 | 0,360 | 0/0 | FCWorldUp | Box/Top | -1 | 20 | Y | -/-/- | L | #1500b3 | 0:1±0.1 0.2:1.02±0.1 0.4:1.03±0.1 0.7:1.06±0.1 0.9:1.09±0.1 1:1.1±0.1 1:1.1±0.1 (12kp) | -
LeftLowerLeg | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LeftUpperArm | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LeftUpperLeg | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
LowerTorso | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightFoot | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightHand | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightLowerArm | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightLowerArm | ParticleEmitter | 13686383219 | 4x4 OneShot 1fps | -0.5/0/10 | 1 | 0:0 0.2:0.376 0.4:0.568 0.7:0.711 0.9:0.746 1:0.75 1:0.75 (12kp) | 0:1 0.161:0 1:1 | 0.0012 | (0,15,0) | 10 | 0,360 | 0/0 | FCWorldUp | Box/Top | -1 | 20 | Y | -/-/- | L | #1500b3 | 0:1±0.1 0.2:1.02±0.1 0.4:1.03±0.1 0.7:1.06±0.1 0.9:1.09±0.1 1:1.1±0.1 1:1.1±0.1 (12kp) | -
RightLowerLeg | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightUpperArm | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
RightUpperLeg | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -
UpperTorso | Firebody | 11534281007 | 4x4 OneShot 1fps | 0/0/1 | 0.4..1.35 | 0:0.125 0.512:0.812 1:0.188 | 0:1 0.5:0 1:1 | 0.05 | 0 | 17 | 360,360 | -180..180/0 | FC | Box/Top | -0.5 | 15 | Y | -/-/- | L | #000000 | 0:0±0.125 1:0±0.125 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam5 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment15 -> Attachment16 | -
HumanoidRootPart | Beam3 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment18 -> Attachment10 | -
HumanoidRootPart | Beam4 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment12 -> Attachment13 | -
HumanoidRootPart | Beam2 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment8 -> Attachment9 | -
HumanoidRootPart | Beam1 | 5319761683 | 1/10 | 4>1 | 0/-6 | 50 | 1/Stretch/-3 | n | const 0 | #ff19fb@0>#a50aff@0.47>#ff8af5@1 | Y | Attachment4 -> Attachment5 | -
HumanoidRootPart | Beam9 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment29 -> Attachment34 | -
HumanoidRootPart | Beam10 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment31 -> Attachment32 | -
HumanoidRootPart | Beam6 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment20 -> Attachment21 | -
HumanoidRootPart | Beam7 | 5319761683 | 1/10 | 0>4 | 3/2 | 50 | 1/Stretch/-2 | Y | const 0.5 | #ff19fb@0>#a50aff@0.47>#ff19fb@1 | Y | Attachment23 -> Attachment24 | -
HumanoidRootPart | Beam8 | 5319761683 | 1/10 | 4>1 | 0/-6 | 50 | 1/Stretch/-3 | n | const 0 | #ff19fb@0>#a50aff@0.47>#ff8af5@1 | Y | Attachment26 -> Attachment27 | -

## Lights
- `HumanoidRootPart/PointLight` [PointLight] brightness=1 range=8 color=[1, 0.0039, 1] enabled=True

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
- 11534281007: 19 emitters, flipbook ['Grid4x4']
- 13686383219: 2 emitters, flipbook ['Grid4x4']
- 14947864431: 1 emitters, flipbook ['Grid8x8']
- 8663278927: 1 emitters, flipbook ['None']
- 11518019293: 1 emitters, flipbook ['Grid4x4']
- 13916934000: 1 emitters, flipbook ['None']
- 12401154143: 1 emitters, flipbook ['Grid8x8']
- 12385813444: 1 emitters, flipbook ['None']
- 9232398267: 1 emitters, flipbook ['Grid4x4']