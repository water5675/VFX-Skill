# Layers: Trail Pack/Part[5]
emitters=1 beams=0 trails=4 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 1/1; beams enabled 0/0; trails enabled 4/4

## Carriers (parts/attachments that hold layers)
- `.` [Part] size=[9, 1, 2] pos=(132,15.1,303) transp=1 :: ParticleEmitterx1, Trailx4

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay 0s: 1 emitters (burst 1, timed-window 0); EmitDuration values {None: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
. | Spec1 | 10953167939 | - | 1/0/15 | 0.4..1.5 | 0:0.43±0.43 0.22:0.938±0.275 1:0 | const 0 | 2..5 | 0 | 6 | 90,90 | -360..360/50..100 | FC | Box/Top | 1 | 45 | Y | 20/0/- | - | #ce3cff | const 0 | phase=first

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail |  | 1/10 | 1 | 0:1 1:0 | 0.1/0 | 0.1/Stretch | Y | const 0 | #ee37ff | Y | l1 -> l2
. | Trail |  | 1/10 | 1 | 0:1 1:0 | 0.1/0 | 0.1/Stretch | Y | const 0 | #ee37ff | Y | r1 -> r2
. | Trail | 18734775448 | 1/10 | 1 | 0:1 1:0 | 0.1/0 | 5/Stretch | Y | const 0 | #ee37ff | Y | l2 -> r2
. | Trail | 18734793824 | 1/10 | 1 | 0:1 1:0 | 0.1/0 | 5/Stretch | Y | const 0 | #ee37ff | Y | l2 -> r2

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/96_*.lua)

## Texture census
- 10953167939: 1 emitters, flipbook ['None']