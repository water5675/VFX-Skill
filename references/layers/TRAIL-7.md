# Layers: Trail Pack/Part[6]
emitters=5 beams=0 trails=2 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 5/5; beams enabled 0/0; trails enabled 2/2

## Carriers (parts/attachments that hold layers)
- `Attachment[4]` [Attachment] localPos=(0.262,0,0) rot=identity worldPos=(133,0.5,253) :: ParticleEmitterx5
- `.` [Part] size=[7.166, 1, 2] pos=(133,0.5,253) transp=1 :: Trailx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 5 emitters (burst 5, timed-window 0); EmitDuration values {None: 5}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment[4] | Fire1 | 18923564321 | 4x4 OneShot 1fps | 0/0/10 | 1.6 | const 3 | const 0 | 3..8 | (0,15,0) | 4.5 | 15,15 | -360..360/0 | FC | Box/Top | 0 | 44 | Y | -/-/- | - | #ff5e00@0>#ff4800@0.441>#ff0000@1 | const 0 | -
Attachment[4] | Smoke | 13712007292 | 4x4 Loop 5fps rnd | 1/0/1 | 0.8..1.2 | 0:0±1.18 0.2:1.47±1.18 0.4:2.76±1.18 0.7:4.2±1.18 0.9:4.68±1.18 1:4.72±1.18 1:4.72±1.18 (12kp) | 0:1 0.0756:0.471 1:1 | 2.95..8.86 | 0 | 5 | 360,360 | -360..360/0 | FC | Box/Top | -0.2 | 20 | Y | -/-/- | - | #ff5e00@0>#ff4800@0.441>#ff0000@1 | const 0 | -
Attachment[4] | Smoke | 13712007292 | 4x4 Loop 5fps rnd | 1/0/1 | 0.8..1.2 | 0:0±1.18 0.2:1.47±1.18 0.4:2.76±1.18 0.7:4.2±1.18 0.9:4.68±1.18 1:4.72±1.18 1:4.72±1.18 (12kp) | 0:1 0.0756:0.471 1:1 | 2.95..8.86 | 0 | 5 | 360,360 | -360..360/0 | FC | Box/Top | -0.2 | 20 | Y | -/-/- | - | #ff5e00@0>#ff4800@0.441>#ff0000@1 | const 0 | -
Attachment[4] | Specs | 15887200134 | 2x2 Loop 0fps rnd | 0/0/15 | 0.5..1 | 0:1±0.2 0.2:0.95±0.2 0.4:0.8±0.2 0.7:0.45±0.2 0.9:0.159±0.2 1:0±0.2 1:0±0.2 (12kp) | const 0 | 15..50 | 0 | 15 | 360,360 | -360..360/-300..300 | FC | Box/Top | 0 | 89 | Y | -/-/- | - | #ff5e00@0>#ff4800@0.441>#ff0000@1 | const 0 | -
Attachment[4] | Specs | 15887200134 | 2x2 Loop 0fps rnd | 0/0/15 | 0.5..1 | 0:1±0.2 0.2:0.95±0.2 0.4:0.8±0.2 0.7:0.45±0.2 0.9:0.159±0.2 1:0±0.2 1:0±0.2 (12kp) | const 0 | 15..50 | 0 | 15 | 360,360 | -360..360/-300..300 | FC | Box/Top | 0 | 89 | Y | -/-/- | - | #ff5e00@0>#ff4800@0.441>#ff0000@1 | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18921149454 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ff1100 | Y | Attachment -> Attachment
. | Trail | 18921149454 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ff4800 | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/112_*.lua)

## Texture census
- 13712007292: 2 emitters, flipbook ['Grid4x4']
- 15887200134: 2 emitters, flipbook ['Grid2x2']
- 18923564321: 1 emitters, flipbook ['Grid4x4']