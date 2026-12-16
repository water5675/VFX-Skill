# Layers: Fireball
emitters=9 beams=0 trails=1 lights=0 meshes=0 sounds=0 scripts=0 anims=0
emitters Enabled=true: 9/9; beams enabled 0/0; trails enabled 1/1

## Carriers (parts/attachments that hold layers)
- `F` [Attachment] localPos=(0,0,0) rot=identity worldPos=(48.6,11.4,546) :: ParticleEmitterx9
- `.` [Part] size=[22.797, 22.797, 22.797] pos=(48.6,11.4,546) transp=1 :: Trailx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 9 emitters (burst 9, timed-window 0); EmitDuration values {None: 9}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
F | 3D Circle | 14635196973 | 8x8 OneShot 1fps | 0/0/5 | 0.5 | const 16 | const 0 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #a13300 | const 0 | -
F | Filled circle | 6631155345 | - | 0/0/5 | 0.5 | const 12 | const 0 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | -1 | 5 | Y | -/-/- | L | #ff5429 | const 0 | -
F | Fire32 | 16860219678 | 4x4 OneShot 1fps | 0/0/5 | 0.5..1 | 0:5 0.2:9.68 0.4:13.8 0.7:18.3 0.9:19.9 1:20 1:20 (12kp) | 0:0 0.2:0.312 0.4:0.584 0.6:0.805 0.8:0.953 1:1 (11kp) | 0.0036 | 0 | 0 | -360,360 | 0/-100..100 | VelParallel | Box/Top | -1 | 20 | Y | -/-/- | - | #ff7834 | const 0 | -
F | Fire32 | 16860219678 | 4x4 OneShot 1fps | 0.2/0/5 | 0.5..1 | 0:20±5 0.2:20±5 0.4:20±5 0.7:20±5 0.9:20±5 1:20±5 (12kp) | const 0 | 0.001 | 0 | 0 | -360,360 | -360..3/0 | VelParallel | Box/Top | -1.1 | 20 | Y | -/-/- | L | #ff843d | const 0 | -
F | Fire38 | 16860307403 | 4x4 OneShot 1fps | 0.2/0/5 | 0.5..1 | 0:23.6±5.89 0.2:23.6±5.89 0.4:23.6±5.89 0.7:23.6±5.89 0.9:23.6±5.89 1:23.6±5.89 (12kp) | const 0 | 0.0012 | 0 | 0 | -360,360 | -360..3/0 | VelParallel | Box/Top | -1 | 20 | Y | -/-/- | L | #ff7834 | const 0 | -
F | Flare170New | 12105193694 | - | 0/0/5 | 1 | 0:30 0.2:31.6 0.4:32.9 0.7:34.4 0.9:35 1:35 1:35 (12kp) | 0:0.8 1:1 | 0.0012 | 0 | 0 | -360,360 | 0/0 | FC | Box/Top | -1.1 | 5 | Y | -/-/- | L | #ffffff | const 0 | -
F | Spec19 | 16879789169 | - | 0/0/5 | 1 | 0:79.3 0.2:83.4 0.4:87 0.7:91.1 0.9:92.4 1:92.5 1:92.5 (12kp) | 0:0.8 1:1 | 0.0032 | 0 | 0 | -360,360 | 0/0 | FC | Box/Top | -1.1 | 5 | Y | -/-/- | - | #ff5100 | const 0 | -
F | Upwards impact 3 | 16860307403 | 4x4 OneShot 1fps | 0/0/5 | 0.3..0.4 | 0:12.8 0.2:13.3 0.4:13.7 0.7:14.2 0.9:14.4 1:14.4 1:14.4 (12kp) | 0:0 0.789:0 1:1 | 0.0016 | 0 | 0 | -360,360 | -90/0 | VelParallel | Box/Top | -2 | 40 | Y | -/-/- | - | #ff7834@0>#ff5918@1 | 0:1.2 1:3 | -
F | Wind39 | 120150903567427 | - | 0.2/0/5 | 0.5..1 | 0:0 0.2:10.9 0.4:20.4 0.7:31.1 0.9:34.7 1:35 1:35 (12kp) | 0:0 0.2:0.516 0.4:0.777 0.6:0.917 0.8:0.982 1:1 (11kp) | 0.0012 | 0 | 0 | -360,360 | -360..360/360 | VelPerpendicular | Box/Top | -1.1 | 20 | Y | -/-/- | - | #ff7834 | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | BeamSmoke beam 3 | 12823611043 | 0/5 | 0.5 | 0:1 1:0 | 0.1/0 | 1/Stretch | Y | 0:0 0.703:1 1:1 | #ff9a41 | Y | Attachment -> Attachment

## Texture census
- 16860219678: 2 emitters, flipbook ['Grid4x4']
- 16860307403: 2 emitters, flipbook ['Grid4x4']
- 14635196973: 1 emitters, flipbook ['Grid8x8']
- 6631155345: 1 emitters, flipbook ['None']
- 12105193694: 1 emitters, flipbook ['None']
- 16879789169: 1 emitters, flipbook ['None']
- 120150903567427: 1 emitters, flipbook ['None']