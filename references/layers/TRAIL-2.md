# Layers: Trail Pack/Part[1]
emitters=15 beams=0 trails=5 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 15/15; beams enabled 0/0; trails enabled 5/5

## Carriers (parts/attachments that hold layers)
- `BALL` [Attachment] localPos=(0,0,0) rot=identity worldPos=(172,0.554,246) :: ParticleEmitterx8
- `Attachment[5]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(172,0.554,246) :: ParticleEmitterx7
- `.` [Part] size=[3.924, 1.1072, 2.2144] pos=(172,0.554,246) transp=1 :: Trailx5

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 10 emitters (burst 10, timed-window 0); EmitDuration values {None: 10}
- delay 0s: 5 emitters (burst 5, timed-window 0); EmitDuration values {0: 5}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment[5] | -_fire_00000 | 118323587821210 | 8x8 OneShot 1fps | 0/0/25 | 1.25 | 0:0 0.363:5.84±5.84 1:0 | const 0 | 0.418 | 0 | 2 | 100,160 | 90/0 | VelParallel | Box/Top | 0 | 25 | Y | 7/0/0 | - | #ff2525 | const 0 | -
Attachment[5] | 1 (1) | 118323587821210 | 8x8 OneShot 1fps | 0/0/10 | 1.25 | 0:0 0.363:2.47±2.47 1:0 | const 0 | 10.5 | (0,-52.3,0) | 0 | 100,100 | 90/0 | VelParallel | Box/Top | 0 | 10 | Y | 10/0/0 | - | #ff2525 | const 0 | -
Attachment[5] | 13521398126_2 | 118323587821210 | 8x8 OneShot 1fps | 0/0/25 | 1.25 | 0:0 0.363:2.47±2.47 1:0 | const 0 | 52.3 | (4.18,10.5,4.18) | 8 | 100,100 | 90/0 | VelParallel | Box/Top | 0 | 10 | Y | 5/0/0 | - | #ff2525 | const 0 | -
Attachment[5] | Orbs | 13968782648 | - | 1/0/25 | 1.25 | 0:0.21±0.21 1:0 | const 0 | -89.5..89.5 | 0 | 3 | 180,90 | -360..360/0 | FC | Box/Lef | 1 | 25.4 | Y | 25/0/0 | - | #ff2525 | 0:-0.263±0.15 0.284:0.263±0.159 0.71:-0.263±0.208 1:0.263±0.188 | hakiColor=1
Attachment[5] | Orbs | 13968782648 | - | 1/0/25 | 1.25 | 0:0.21±0.21 1:0 | const 0 | -89.5..89.5 | 0 | 3 | 180,90 | -360..360/0 | FC | Box/Lef | 1 | 25.4 | Y | 25/0/0 | - | #ff2525 | 0:-0.263±0.15 0.284:0.263±0.159 0.71:-0.263±0.208 1:0.263±0.188 | hakiColor=1
Attachment[5] | Smoke | 8120749500 | - | 0/0/5 | 1.25 | 0:4.7 0.48:11.5±0.552 1:19.5±1.44 | 0:0.931 0.534:0.975 1:1 | 16.7 | 0 | 3 | -360,360 | -360..360/-90..90 | FCWorldUp | Box/Top | 0 | 5 | Y | 4/-/- | - | #ff2525 | const 0 | -
Attachment[5] | stars | 17062454564 | - | 2/0/35 | 1.25 | 0:0 0.264:1.85±1.58 0.494:1.22±0.812 0.595:0 0.687:2.71±1.22 0.757:0 1:0 (10kp) | const 0 | 0..490 | 0 | 56.8 | 360,-360 | 0/0 | FC | Box/Lef | 0 | 10 | Y | 0.7/-/- | - | #ff2525 | 0:-1.5 0.0736:0.975 0.203:-1.39 0.53:0.975 0.575:-0.075 1:-0.075 | -
BALL | centrefire | 97922883255649 | 8x8 OneShot 1fps | 1/0/4 | 1.25 | 0:0 0.2:0.645±0.645 0.4:0.835±0.835 0.7:0.983±0.983 0.9:1.03±1.03 1:1.05±1.05 1:1.05±1.05 (12kp) | 0:0 0.42:0 1:1 | 0..10.5 | 0 | 5 | 360,360 | -360..360/-50..50 | FC | Box/Bac | 1 | 100 | Y | 1/-/- | - | #ff2525 | const 0 | -
BALL | fire1 | 16843373901 | 4x4 OneShot 1fps | 0.5/0/5 | 1.25 | 0:0 0.2:0.645±0.645 0.4:0.835±0.835 0.7:0.983±0.983 0.9:1.03±1.03 1:1.05±1.05 1:1.05±1.05 (12kp) | 0:0 0.42:0 0.62:0.88 1:1 | 0..10.5 | 0 | 5 | 360,360 | -360..360/-50..50 | FC | Box/Bac | 1 | 100 | Y | 1/-/- | - | #ff2525 | const 0 | -
BALL | fire2 | 16504098653 | 4x4 OneShot 1fps | 0.5/0/5 | 1.25 | 0:0 0.2:0.645±0.645 0.4:0.835±0.835 0.7:0.983±0.983 0.9:1.03±1.03 1:1.05±1.05 1:1.05±1.05 (12kp) | 0:0 0.42:0 0.62:0.88 1:1 | 0..10.5 | 0 | 5 | 360,360 | -360..360/-50..50 | FC | Box/Bac | 1 | 100 | Y | 1/-/- | - | #ff2525 | const 0 | -
BALL | flare | 13189667061 | 4x4 OneShot 1fps | 0/0/5 | 1.25 | 0:0 0.2:8.91±4.18 0.4:11.6±4.18 0.7:13.7±4.18 0.9:14.4±4.18 1:14.6±4.18 1:14.6±4.18 (12kp) | 0:0 0.2:0.609 0.4:0.79 0.6:0.898 0.8:0.965 1:1 (11kp) | 0.0021 | 0 | 0 | 360,360 | -360..360/-50..50 | FC | Box/Top | 1.1 | 3 | Y | 1/-/- | L | #ff2525 | 0:0±0.5 0.2:0±0.5 0.4:0±0.5 0.7:0±0.5 0.9:0±0.5 1:0±0.5 (12kp) | -
BALL | smoke | 18326864825 | 4x4 OneShot 1fps rnd | 0/1/1 | 1.25 | 0:0 0.2:1.27±1.05 0.4:1.65±1.05 0.6:1.88±1.05 0.8:2.02±1.05 1:2.09±1.05 (11kp) | 0:0 0.2:0.638 0.4:0.818 0.6:0.919 0.8:0.976 1:1 (11kp) | 10.5 | 0 | 5 | 0 | -360..360/-50..50 | FC | Box/Bac | -1 | 50 | Y | 1/-/- | - | #ff2525 | const 0 | -
BALL | sparks1 | 110017652984281 | 4x4 OneShot 1fps | 0.5/0/5 | 1.25 | 0:0 0.2:1.02±1.02 0.4:1.33±1.33 0.7:1.57±1.57 0.9:1.65±1.65 1:1.67±1.67 1:1.67±1.67 (12kp) | const 0 | 0.0021 | 0 | 0 | 360,360 | -360..360/-50..50 | VelPerpendicular | Box/Top | 1.5 | 30 | Y | 1/-/- | L | #ff2525 | 0:0±0.5 0.2:0±0.5 0.4:0±0.5 0.7:0±0.5 0.9:0±0.5 1:0±0.5 (12kp) | -
BALL | specs1 | 16511071584 | 8x8 OneShot 1fps rnd | 0/0/30 | 1.25 | 0:0 0.2:0.64±0.64 0.4:0.83±0.83 0.7:0.98±0.98 0.9:1.03±1.03 1:1.05±1.05 1:1.05±1.05 (12kp) | 0:1 0.191:0.489±0.489 1:1 | 10.5 | 0 | 10 | 360,360 | -360..360/-50..50 | FC | Box/Bac | -1 | 100 | Y | 1/-/- | - | #ff2525 | const 0 | -
BALL | specs2 | 16511071584 | 8x8 OneShot 1fps rnd | 0/0/0 | 1.25 | 0:0 0.2:1.91±1.91 0.4:2.48±2.48 0.7:2.93±2.93 0.9:3.09±3.09 1:3.14±3.14 1:3.14±3.14 (12kp) | 0:1 0.312:0.788±0.212 1:1 | 10.5 | 0 | 10 | 360,360 | -360..360/-50..50 | FC | Box/Bac | -0.2 | 20 | Y | 1/-/- | - | #ff2525 | const 0 | -

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18227878318 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.111/0 | 1/Stretch | n | const 0 | #ff2f2f | Y | Attachment -> Attachment
. | Trail | 18227822694 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.111/0 | 1/Stretch | n | const 0 | #ff2f2f | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.111/0 | 1/Stretch | n | const 0 | #ff2f2f | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.111/0 | 1/Stretch | n | const 0 | #ff2f2f | Y | Attachment -> Attachment
. | Trail | 18568378162 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.111/0 | 1/Stretch | n | const 0 | #ff2f2f | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/45_*.lua)

## Texture census
- 118323587821210: 3 emitters, flipbook ['Grid8x8']
- 16511071584: 2 emitters, flipbook ['Grid8x8']
- 13968782648: 2 emitters, flipbook ['None']
- 13189667061: 1 emitters, flipbook ['Grid4x4']
- 18326864825: 1 emitters, flipbook ['Grid4x4']
- 110017652984281: 1 emitters, flipbook ['Grid4x4']
- 97922883255649: 1 emitters, flipbook ['Grid8x8']
- 16843373901: 1 emitters, flipbook ['Grid4x4']
- 16504098653: 1 emitters, flipbook ['Grid4x4']
- 17062454564: 1 emitters, flipbook ['None']
- 8120749500: 1 emitters, flipbook ['None']