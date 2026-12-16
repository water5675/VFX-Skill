# Layers: MainExplosion/Slash Explosion
emitters=20 beams=0 trails=0 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 0/20; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Flash` [Attachment] localPos=(-0.0002,0.0007,-0.0004) rot=identity worldPos=(-169,15.3,-347) :: ParticleEmitterx4
- `Main` [Attachment] localPos=(-0.0002,0.0007,-0.0004) rot=identity worldPos=(-169,15.3,-347) :: ParticleEmitterx9
- `Smoke` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-169,15.3,-347) :: ParticleEmitterx2
- `Crescents` [Attachment] localPos=(-0.0004,0.0014,-0.0009) rot=identity worldPos=(-169,15.3,-347) :: ParticleEmitterx5

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 13 emitters (burst 13, timed-window 0); EmitDuration values {None: 13}
- delay 0.02s: 5 emitters (burst 5, timed-window 0); EmitDuration values {None: 5}
- delay 0.025s: 2 emitters (burst 2, timed-window 0); EmitDuration values {0: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Crescents | Blur 3 | 12402863039 | - | 0.35/0/0 | 1..2 | 0:3 0.138:14.5 0.227:20.3 0.502:26.5 0.636:28 1:30 (9kp) | 0:1 0.0975:0.776 1:1 | 0.003 | 0 | 0 | 360,360 | -360..360/50..100 | VelPerpendicular | Box/Top | 1 | 1 | n | 4/-/- | - | #b4b4b4 | const 0 | -
Crescents | Crescent1 | 17388445951 | - | 0.2/0/0.5 | 1.2..1.8 | 0:3 0.0948:7.07 0.276:18.5 0.396:22.7 0.787:26.5 1:27.5 (8kp) | 0:1 0.0975:0.815 1:1 | 0.003 | 0 | 0 | 360,360 | -360..360/100..240 | VelPerpendicular | Box/Top | 1 | 1 | n | 4/-/- | - | #ffffff | const 0 | -
Crescents | Crescent1 | 17388445951 | - | 0.2/0/0.2 | 1.2..1.8 | 0:3 0.0948:7.07 0.276:18.5 0.396:22.7 0.787:26.5 1:27.5 (8kp) | 0:1 0.0975:0.815 1:1 | 0.003 | 0 | 0 | 360,360 | -360..360/100..240 | VelPerpendicular | Box/Top | 1 | 1 | n | 8/-/- | - | #676767 | const 0 | -
Crescents | New56 | 14322954718 | - | 0.3/0/0.1 | 1.2..2.2 | 0:3 0.0993:7.21 0.25:16.8 0.421:21 0.791:25.3 1:27.1 (8kp) | 0:1 0.0975:0.717 0.353:0.888 0.486:0.937 0.716:0.985 1:1 (8kp) | 0.003 | 0 | 0 | 360,360 | -360..360/-140..140 | VelPerpendicular | Box/Top | 1 | 1 | n | 5/-/- | - | #ffffff | const 0 | -
Crescents | New56 | 14322954718 | - | 0.5/0/0 | 1.2..2.2 | 0:3 0.0993:7.21 0.25:16.8 0.421:21 0.791:25.3 1:27.1 (8kp) | 0:1 0.0756:0.805 1:1 | 0.003 | 0 | 0 | 360,360 | -360..360/100..140 | VelPerpendicular | Box/Top | 1 | 1 | n | 5/-/- | - | #a2a2a2 | const 0 | -
Flash | Flares8 | 107202748597502 | - | 1/0/30 | 0.1 | 0:15 1:0 | 0:0 1:1 | 0.015 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 3 | 1 | n | 2/-/- | - | #ff2b0f | const 0 | -
Flash | Yellow outlined | 12795814652 | 4x4 OneShot 1fps | 1/0/30 | 0.15 | 0:0 0.499:11.3 1:15 | 0:0 1:1 | 0.015 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 3 | 1 | n | 2/-/- | - | #ff2b0f | const 0 | -
Flash | Flare174New | 18836944836 | - | 1/0/15 | 0.1 | 0:2.54 0.104:6.42 0.271:18.2 0.427:21.3 0.8:24.5 1:25.4 (8kp) | 0:0 1:1 | 0 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 3 | 1 | n | 1/0.02/- | - | #ff4e22 | const 0 | -
Flash | Flare180New | 15501860320 | - | 1/0/25 | 0.1 | 0:2.54 0.104:6.42 0.271:18.2 0.427:21.3 0.8:24.5 1:25.4 (8kp) | 0:0 1:1 | 0 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 3 | 1 | n | 1/0.02/- | - | #ff4e22 | const 0 | -
Main | Flares1 | 14379746490 | 4x4 OneShot 1fps | 0.1/0/20 | 0.65..1.3 | 0:3 1:4.45 | const 0 | 90..180 | 0 | 8 | 360,360 | 0/0 | VelParallel | Box/Top | 2 | 1 | n | 5/-/- | - | #ff2c19 | const -1 | -
Main | Flares1 | 14379746490 | 4x4 OneShot 1fps | 0.1/0/20 | 0.65..1.3 | 0:3 1:4.45 | const 0 | 90..180 | 0 | 8 | 360,360 | 0/0 | VelParallel | Box/Top | 2 | 1 | n | 5/-/- | - | #ff2c19 | const -2 | -
Main | Star12 | 17062452122 | - | -3/0/40 | 0.6..1.2 | 0:1.5 0.402:2.42 0.499:0 0.57:4.39 0.75:5.17 0.868:5.11 1:5.76 (12kp) | 0:1 0.037:0 0.603:0 0.655:0.2 0.76:0.698 0.82:0.898 1:1 (9kp) | 90..180 | 0 | 8 | 360,360 | 0/0 | FC | Box/Top | 0 | 1 | n | 8/-/- | - | #ff4e22 | const 0.2 | -
Main | Star30 | 17062454482 | - | -2/0/40 | 0.6..1.2 | 0:3 0.2:0 0.4:3 0.6:0 0.8:3 1:0 | 0:1 0.037:0 0.603:0 0.655:0.2 0.76:0.698 0.82:0.898 1:1 (9kp) | 90..180 | 0 | 8 | 360,360 | 0/0 | FC | Box/Top | 0 | 1 | n | 6/-/- | - | #ff4e22 | const 0 | -
Main | A | 87962185594365 | 4x4 OneShot 1fps | 0/0/15 | 0.5 | 0:2.54 0.104:6.42 0.271:18.2 0.427:21.3 0.8:24.5 1:25.4 (8kp) | 0:1 0.0202:0 0.546:0 0.6:0.141 0.714:0.629 0.785:0.844 1:1 (9kp) | 0.02 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 3 | 1 | n | 2/0.02/- | - | #ff4e22 | const 0 | -
Main | B | 16860226897 | 4x4 OneShot 1fps | 0.2/0/15 | 0.5 | 0:2.54 0.104:6.42 0.271:18.2 0.427:21.3 0.8:24.5 1:25.4 (8kp) | 0:1 0.0202:0 0.546:0 0.6:0.141 0.714:0.629 0.785:0.844 1:1 (9kp) | 0.02 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 3 | 1 | n | 3/0.02/- | - | #ff4e22 | const 0 | -
Main | C | 16860307403 | 4x4 OneShot 1fps | 0.2/0/15 | 0.5 | 0:2.54 0.104:6.42 0.271:18.2 0.427:21.3 0.8:24.5 1:25.4 (8kp) | 0:1 0.0202:0 0.546:0 0.6:0.141 0.714:0.629 0.785:0.844 1:1 (9kp) | 0.02 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 3 | 1 | n | 3/0.02/- | - | #ff4e22 | const 0 | -
Main | Specs1 | 10747986900 | - | -2/0/30 | 0.9..1.8 | 0:1.2 0.202:0.984 0.398:0.82 0.598:0.574 0.802:0.246 1:0 | 0:1 0.102:0 0.405:0 0.501:0.244 0.634:0.756 0.708:0.912 1:1 (9kp) | 45..135 | 0 | 7 | 360,360 | 0/-600..600 | FC | Box/Top | 1 | 20 | n | 20/0.025/0 | L | #ff2c19 | const 0 | -
Main | Specs1 | 10747986900 | - | -2/0/30 | 0.9..1.8 | 0:0.75 0.402:0 0.499:0.786 0.699:0.721 0.8:0 0.901:0.852 1:0 (9kp) | 0:1 0.102:0 0.405:0 0.501:0.244 0.634:0.756 0.708:0.912 1:1 (9kp) | 45..135 | 0 | 7 | 360,360 | 0/-600..600 | FC | Box/Top | 1 | 20 | n | 20/0.025/0 | L | #ff2c19 | const 0 | -
Smoke | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0.7/0/0 | 1.2..2.4 | 0:3 0.0711:6.29 0.204:9.43 0.505:13.6 0.713:15.3 1:17.4 (7kp) | 0:1 0.109:0 0.499:0.112 0.603:0.268 0.746:0.742 0.834:0.898 1:1 (9kp) | 20..110 | 0 | 8 | 360,360 | -360..360/-20..20 | FC | Box/Top | 0.5 | 1 | n | 12/-/- | - | #ffffff | const 0 | -
Smoke | Low Res 8x8 Smoke | 16503748507 | 8x8 OneShot 1fps | 0.6/0/0.01 | 1.2..2.4 | 0:3 0.0711:6.29 0.204:9.43 0.505:13.6 0.713:15.3 1:17.4 (7kp) | 0:1 0.0992:0.288 0.499:0.351 0.602:0.449 0.773:0.746 0.834:0.898 1:1 (9kp) | 20..110 | 0 | 8 | 360,360 | -360..360/-20..20 | FC | Box/Top | 0.5 | 1 | n | 18/-/- | - | #ffffff | const 0 | -

## Scripts
- `Script` [Script] srcLen=182 enabled=None runContext=Legacy (source in lab:dumps/scripts/MainExplosion/27_*.lua)

## Texture census
- 14379746490: 2 emitters, flipbook ['Grid4x4']
- 10747986900: 2 emitters, flipbook ['None']
- 14322954718: 2 emitters, flipbook ['None']
- 17388445951: 2 emitters, flipbook ['None']
- 107202748597502: 1 emitters, flipbook ['None']
- 12795814652: 1 emitters, flipbook ['Grid4x4']
- 18836944836: 1 emitters, flipbook ['None']
- 15501860320: 1 emitters, flipbook ['None']
- 17062452122: 1 emitters, flipbook ['None']
- 17062454482: 1 emitters, flipbook ['None']
- 16860307403: 1 emitters, flipbook ['Grid4x4']
- 16860226897: 1 emitters, flipbook ['Grid4x4']
- 87962185594365: 1 emitters, flipbook ['Grid4x4']
- 11799607237: 1 emitters, flipbook ['Grid8x8']
- 16503748507: 1 emitters, flipbook ['Grid8x8']
- 12402863039: 1 emitters, flipbook ['None']