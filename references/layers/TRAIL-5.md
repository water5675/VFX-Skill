# Layers: Trail Pack/Part[4]
emitters=1 beams=0 trails=2 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 1/1; beams enabled 0/0; trails enabled 2/2

## Carriers (parts/attachments that hold layers)
- `Attachment[3]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(132,0.5,284) :: ParticleEmitterx1
- `.` [Part] size=[9, 1, 2] pos=(132,0.5,284) transp=1 :: Trailx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay 0.1s: 1 emitters (burst 1, timed-window 0); EmitDuration values {None: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment[3] | Smoke1 | 16669188960 | 4x4 OneShot 1fps | 0.1/0/4.43 | 0.8 | const 4 | 0:1 0.0996:0 1:0 | 0.001 | 0 | 0 | 0,360 | -360..360/-50..50 | FC | Box/Fro | 1 | 35 | Y | 10/0.1/- | - | #000000@0>#959595@0.499>#f4f4f4@1 | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18734793824 | 0/10 | 1 | 0:0 0.153:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ffffff | Y | Attachment -> Attachment
. | Trail | 18734775448 | 0/10 | 1 | 0:0 0.101:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #000000 | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/84_*.lua)

## Texture census
- 16669188960: 1 emitters, flipbook ['Grid4x4']