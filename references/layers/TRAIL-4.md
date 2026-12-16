# Layers: Trail Pack/Part[3]
emitters=7 beams=0 trails=2 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 7/7; beams enabled 0/0; trails enabled 2/2

## Carriers (parts/attachments that hold layers)
- `Attachment[4]` [Attachment] localPos=(0.262,0,0) rot=identity worldPos=(173,0.5,291) :: ParticleEmitterx7
- `.` [Part] size=[7.166, 1, 2] pos=(173,0.5,292) transp=1 :: Trailx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 7 emitters (burst 7, timed-window 0); EmitDuration values {None: 7}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment[4] | 7 | 12738486019 | - | 1/0/10 | 1.25 | 0:0.249±0.136 0.0955:1.08±0.379 0.328:1.78±0.415 1:2.59±0.726 | 0:1 0.248:1 0.502:1 0.546:0.544 0.846:0.975 1:1 (8kp) | 0.0001 | 0 | 0 | 0 | -360..360/-300..-100 | FC | Box/Top | 0 | 23 | Y | -/-/- | L | #10ff18 | const 0 | -
Attachment[4] | C1 | 16006613845 | 4x4 OneShot 1fps | 1/0/10 | 1.25 | const 4.05 | const 0 | 0.0725 | 0 | 0 | 720,720 | -90/0 | VelParallel | Box/Top | -1 | 42 | Y | -/-/- | L | #10ff18 | 0:0 1:-0.6 | -
Attachment[4] | C1 | 16006613845 | 4x4 OneShot 1fps | 0/0/0 | 1.25 | const 4.05 | const 0 | 0.0725 | 0 | 0 | 720,720 | -90/0 | VelParallel | Box/Top | -2 | 42 | Y | -/-/- | L | #10ff18 | 0:0 1:-0.6 | -
Attachment[4] | Fire | 15634556419 | 4x4 OneShot 16fps | 1/1/10 | 1.25 | 0:1.65 0.836:1.32±0.785 1:0.536±0.536 | const 0 | 0 | 0 | 0 | 720,720 | -180..180/0 | FC | Box/Lef | 2 | 46 | Y | -/-/- | - | #10ff18 | const -0.3 | -
Attachment[4] | Fire | 15634556419 | 4x4 OneShot 16fps | 1/0.5/10 | 1.25 | 0:1.65 0.836:1.32±0.785 1:0.536±0.536 | const 0 | 0 | 0 | 0 | 720,720 | -180..180/0 | FC | Box/Lef | 3 | 15 | Y | -/-/- | L | #10ff18 | const -0.3 | -
Attachment[4] | Fire | 15634556419 | 4x4 OneShot 16fps | 0/0/0 | 1.25 | 0:1.6 0.836:1.28±0.76 1:0.519±0.519 | const 0 | 0 | 0 | 0 | 720,720 | -180..180/0 | FC | Box/Lef | 0 | 15 | Y | -/-/- | L | #10ff18 | const -0.3 | -
Attachment[4] | colorme | 11755027734 | - | 1/0/25 | 1.25 | 0:0 0.498:0.281±0.0391 0.9:0 1:0 | const 0 | 3.57..10.7 | 0 | 5 | 720,720 | 90/-360..360 | VelParallel | Box/Bac | 1.63 | 88 | Y | -/-/- | - | #10ff18 | 0:0±1.26 1:0.481 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18919601682 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #25ff25 | Y | Attachment -> Attachment
. | Trail | 12251459424 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #25ff25 | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/76_*.lua)

## Texture census
- 15634556419: 3 emitters, flipbook ['Grid4x4']
- 16006613845: 2 emitters, flipbook ['Grid4x4']
- 12738486019: 1 emitters, flipbook ['None']
- 11755027734: 1 emitters, flipbook ['None']