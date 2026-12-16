# Layers: Trail Pack/Part[8]
emitters=13 beams=0 trails=5 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 13/13; beams enabled 0/0; trails enabled 5/5

## Carriers (parts/attachments that hold layers)
- `Attachment[3]/0` [Attachment] localPos=(0,0,0) rot=identity worldPos=(172,0.5,319) :: ParticleEmitterx5
- `.` [Part] size=[3.544, 1, 2] pos=(172,0.5,319) transp=1 :: ParticleEmitterx8, Trailx5

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 13 emitters (burst 13, timed-window 0); EmitDuration values {None: 13}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
. | Fire1 | 15719960552 | 4x4 OneShot 1fps | 0/0/8 | 0.25..0.75 | 0:0±0.5 0.2:2.26±0.5 0.4:2.82±0.5 0.7:2.99±0.5 0.9:3±0.5 1:3±0.5 1:3±0.5 (12kp) | const 0 | 3..8 | (0,15,0) | 4.5 | 15,15 | -360..360/0 | FC | Box/Top | 0 | 20 | Y | -/-/- | - | #ffffff@0>#cb77ff@0.22>#3d047f@1 | const 0 | -
. | Fire1 | 15719960552 | 4x4 OneShot 1fps | 0/0/8 | 0.25..0.75 | 0:0±0.5 0.2:2.26±0.5 0.4:2.82±0.5 0.7:2.99±0.5 0.9:3±0.5 1:3±0.5 1:3±0.5 (12kp) | const 0 | 3..8 | (0,15,0) | 4.5 | 15,15 | -360..360/0 | FC | Box/Top | 0 | 20 | Y | -/-/- | - | #ffffff@0>#cb77ff@0.22>#3d047f@1 | const 0 | -
. | Fire2 | 15719960552 | 4x4 OneShot 1fps | 0/0/8 | 0.25..0.75 | 0:0±0.5 0.2:2.26±0.5 0.4:2.82±0.5 0.7:2.99±0.5 0.9:3±0.5 1:3±0.5 1:3±0.5 (12kp) | const 0 | 3..8 | 0 | 4.5 | 15,15 | -360..360/0 | FC | Box/Top | 0.2 | 20 | Y | -/-/- | - | #ffffff@0>#cb77ff@0.22>#3d047f@1 | const 0 | -
. | Fire2 | 15719960552 | 4x4 OneShot 1fps | 0/0/8 | 0.25..0.75 | 0:0±0.5 0.2:2.26±0.5 0.4:2.82±0.5 0.7:2.99±0.5 0.9:3±0.5 1:3±0.5 1:3±0.5 (12kp) | const 0 | 3..8 | 0 | 4.5 | 15,15 | -360..360/0 | FC | Box/Top | 0.2 | 20 | Y | -/-/- | - | #ffffff@0>#cb77ff@0.22>#3d047f@1 | const 0 | -
. | Smoke | 13712007292 | 4x4 Loop 5fps rnd | 1/0/1 | 0.8..1.2 | 0:0±1.18 0.2:1.47±1.18 0.4:2.76±1.18 0.7:4.2±1.18 0.9:4.68±1.18 1:4.72±1.18 1:4.72±1.18 (12kp) | 0:1 0.0756:0.471 1:1 | 2.95..8.86 | 0 | 5 | 360,360 | -360..360/0 | FC | Box/Top | -0.2 | 20 | Y | -/-/- | - | #c123ff | const 0 | -
. | Smoke | 13712007292 | 4x4 Loop 5fps rnd | 1/0/1 | 0.8..1.2 | 0:0±1.18 0.2:1.47±1.18 0.4:2.76±1.18 0.7:4.2±1.18 0.9:4.68±1.18 1:4.72±1.18 1:4.72±1.18 (12kp) | 0:1 0.0756:0.471 1:1 | 2.95..8.86 | 0 | 5 | 360,360 | -360..360/0 | FC | Box/Top | -0.2 | 20 | Y | -/-/- | - | #c123ff | const 0 | -
. | Specs | 15887200134 | 2x2 Loop 0fps rnd | 0/0/15 | 0.5..1 | 0:1±0.2 0.2:0.95±0.2 0.4:0.8±0.2 0.7:0.45±0.2 0.9:0.159±0.2 1:0±0.2 1:0±0.2 (12kp) | const 0 | 15..50 | 0 | 15 | 360,360 | -360..360/-300..300 | FC | Box/Top | 0 | 89 | Y | -/-/- | - | #f8ddff@0>#a74ef3@0.19>#310882@1 | const 0 | -
. | Specs | 15887200134 | 2x2 Loop 0fps rnd | 0/0/15 | 0.5..1 | 0:1±0.2 0.2:0.95±0.2 0.4:0.8±0.2 0.7:0.45±0.2 0.9:0.159±0.2 1:0±0.2 1:0±0.2 (12kp) | const 0 | 15..50 | 0 | 15 | 360,360 | -360..360/-300..300 | FC | Box/Top | 0 | 89 | Y | -/-/- | - | #f8ddff@0>#a74ef3@0.19>#310882@1 | const 0 | -
Attachment[3]/0 | Flare1 | 13711999895 | - | 1/0/1 | 0.1..0.3 | 0:7.78±1.3 0.2:7.78±1.3 0.4:7.78±1.3 0.7:7.78±1.3 0.9:7.78±1.3 1:7.78±1.3 (12kp) | 0:1 0.101:0.791 1:1 | 0 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 20 | Y | -/-/- | L | #d52eff | const -0.5 | -
Attachment[3]/0 | Flare2 | 13887205600 | - | 1/0/1 | 0.1..0.3 | 0:6.05±1.01 0.2:6.05±1.01 0.4:6.05±1.01 0.7:6.05±1.01 0.9:6.05±1.01 1:6.05±1.01 (12kp) | 0:1 0.0973:0.465 1:1 | 0 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 20 | Y | -/-/- | L | #d52eff | const 0 | -
Attachment[3]/0 | Flare2 | 14128174572 | - | 1/0/1 | 0.1..0.3 | 0:6.05±1.01 0.2:6.05±1.01 0.4:6.05±1.01 0.7:6.05±1.01 0.9:6.05±1.01 1:6.05±1.01 (12kp) | 0:1 0.0973:0.465 1:1 | 0 | 0 | 0 | 0 | -30..-29/0 | FC | Box/Top | 1 | 20 | Y | -/-/- | L | #d52eff | const 0 | -
Attachment[3]/0 | Glow | 13712004045 | - | 1/0/1 | 0.1..0.3 | 0:4.39±0.732 0.2:4.39±0.732 0.4:4.39±0.732 0.7:4.39±0.732 0.9:4.39±0.732 1:4.39±0.732 (12kp) | 0:1 0.101:0.791 1:1 | 0 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 1 | 20 | Y | -/-/- | L | #d52eff | const 0 | -
Attachment[3]/0 | Glow1 | 13712004045 | - | 1/0/1 | 0.1..0.3 | 0:4.83 0.2:3.33 0.4:2.01 0.7:0.537 0.9:0.0464 1:0 1:0 (12kp) | 0:1 0.197:0.914 1:0.257 | 0 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 1 | 53 | Y | -/-/- | L | #fb83ff | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18227878318 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #d631ff | Y | Attachment -> Attachment
. | Trail | 18227822694 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #d631ff | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #761b8d | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #761b8d | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #761b8d | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/150_*.lua)

## Texture census
- 15719960552: 4 emitters, flipbook ['Grid4x4']
- 13712004045: 2 emitters, flipbook ['None']
- 13712007292: 2 emitters, flipbook ['Grid4x4']
- 15887200134: 2 emitters, flipbook ['Grid2x2']
- 13711999895: 1 emitters, flipbook ['None']
- 13887205600: 1 emitters, flipbook ['None']
- 14128174572: 1 emitters, flipbook ['None']