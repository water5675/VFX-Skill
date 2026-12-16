# Layers: Trail Pack/Right Arm
emitters=2 beams=0 trails=2 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 2/2; beams enabled 0/0; trails enabled 2/2

## Carriers (parts/attachments that hold layers)
- `.` [Part] size=[4.492, 1.231, 1.298] pos=(172,0.616,219) transp=1 :: ParticleEmitterx2, Trailx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay 0s: 2 emitters (burst 2, timed-window 0); EmitDuration values {None: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
. | ParticleEmitter | 14050565084 | 4x4 OneShot 1fps | -5/0/15 | 1 | const 1.3 | const 0 | 1.3 | 0 | 2 | 180,180 | 0/0 | FC | Box/Top | -2 | 20 | Y | 0/0/- | - | #21b9ff | const 0 | -
. | ParticleEmitter | 14050565084 | 4x4 OneShot 1fps | -5/0/15 | 1 | const 1.3 | const 0 | 1.3 | 0 | 2 | 180,180 | 0/0 | FC | Box/Top | -1 | 20 | Y | 0/0/- | - | #fa63ff | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18919601682 | 0/15 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #4184ff | Y | Attachment -> Attachment
. | Trail | 18919601682 | 0/15 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ff55ff | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/16_*.lua)

## Texture census
- 14050565084: 2 emitters, flipbook ['Grid4x4']