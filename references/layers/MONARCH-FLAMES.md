# Layers: Auras/MonarchDaggerFlames
emitters=56 beams=0 trails=0 lights=0 meshes=1 sounds=0 scripts=0 anims=0
emitters Enabled=true: 56/56; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Floor` [Attachment] localPos=(0,-2.99,0) rot=identity worldPos=(-182,0.0065,-19.6) :: ParticleEmitterx3
- `HumanoidRootPart/Floor/light` [Attachment] localPos=(0,0.097,0) rot=identity worldPos=(-182,0.103,-19.6) :: ParticleEmitterx16
- `HumanoidRootPart/Floor/light/up` [Attachment] localPos=(0,1.73,0) rot=identity worldPos=(-182,1.84,-19.6) :: ParticleEmitterx3
- `HumanoidRootPart/Smoke` [Attachment] localPos=(0,-2.64,0) rot=identity worldPos=(-182,0.355,-19.6) :: ParticleEmitterx1
- `HumanoidRootPart/Slash Move` [Part] size=[32, 15, 29] pos=(-182,7.5,-20.6) transp=1 :: ParticleEmitterx16
- `HumanoidRootPart/Slash Move/Attachment` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-182,7.5,-20.6) :: ParticleEmitterx3
- `HumanoidRootPart/floor up` [Part] size=[36, 0.001, 41] pos=(-183,0.2,-20) transp=1 :: ParticleEmitterx14

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 52 emitters (burst 33, timed-window 19); EmitDuration values {None: 33, 10: 19}
- delay 0s: 1 emitters (burst 1, timed-window 0); EmitDuration values {0: 1}
- delay 0.741s: 3 emitters (burst 3, timed-window 0); EmitDuration values {None: 3}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Floor | 1 | 102806243653116 | - | 0/0/1 | 1.6 | 0:0±7.19 0.2:11.3±7.19 0.4:21.1±7.19 0.7:32±7.19 0.9:35.6±7.19 1:36±7.19 1:36±7.19 (12kp) | 0:1 0.498:0 1:1 | 0.0028 | 0 | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor | 3 | 109653213665203 | - | 0/0/1 | 1.4 | 0:0±1.94 0.2:9.1±1.94 0.4:17±1.94 0.7:25.9±1.94 0.9:28.8±1.94 1:29.1±1.94 1:29.1±1.94 (12kp) | 0:1 0.498:0 1:1 | 0.0021 | 0 | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.003 | 8 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor | 4 | 94164791402319 | - | 0/0/1 | 1.5 | 0:0±2.35 0.2:7.05±2.35 0.4:14.1±2.35 0.7:24.7±2.35 0.9:31.7±2.35 1:35.2±2.35 1:35.2±2.35 (12kp) | 0:1 0.498:0 1:1 | 0.0023 | 0 | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.002 | 10 | Y | -/-/- | L | #d5202c | 0:0 1:0±0.263 | -
HumanoidRootPart/Floor/light | 1 | 110017652984281 | 4x4 OneShot 15fps | 0.5/0/1 | 1.3 | 0:0 0.2:4 0.4:8.01 0.7:14 0.9:18 1:20 1:20 (12kp) | 0:1 0.437:0.706 1:1 | 0.002 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 10 | 14066311352 | 4x4 OneShot 15fps | 1/0/1.72 | 1.6 | 0:0±3.21 0.2:5.02±3.21 0.4:9.38±3.21 0.7:14.3±3.21 0.9:15.9±3.21 1:16.1±3.21 1:16.1±3.21 (12kp) | 0:1 0.41:0.456 1:1 | 0.0037 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.01 | 6 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 11 | 124284659328694 | - | 1/0/6.14 | 1.6 | 0:0±2.63 0.2:4.1±2.63 0.4:7.68±2.63 0.7:11.7±2.63 0.9:13±2.63 1:13.1±2.63 1:13.1±2.63 (12kp) | 0:1 0.406:0 1:1 | 0.0031 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.011 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 111 | 124284659328694 | 4x4 OneShot 15fps | 1/0/15 | 1.4 | 0:0 0.2:4 0.4:8.01 0.7:14 0.9:18 1:20 1:20 (12kp) | 0:1 0.406:0 1:1 | 0.002 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.012 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 12 | 15433074325 | 2x2 OneShot 15fps | 1/0/0.94 | 1.5 | 0:0 0.2:3.92 0.4:7.85 0.7:13.7 0.9:17.7 1:19.6 1:19.6 (12kp) | 0:1 0.406:0 1:1 | 0.002 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.013 | 7 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 2 | 12906276200 | 2x2 OneShot 15fps | 0.5/0/8.28 | 1.2 | 0:0±1.08 0.2:5.07±1.08 0.4:9.48±1.08 0.7:14.4±1.08 0.9:16.1±1.08 1:16.2±1.08 1:16.2±1.08 (12kp) | 0:1 0.413:0.619 1:1 | 0.0025 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.001 | 5 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 3 | 14709236536 | 4x4 OneShot 15fps | 1/0/3.23 | 1.5 | 0:0±2.22 0.2:6.65±2.22 0.4:13.3±2.22 0.7:23.3±2.22 0.9:29.9±2.22 1:33.2±2.22 1:33.2±2.22 (12kp) | 0:1 0.409:0 1:1 | 0.0022 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.002 | 3 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 4 | 11866455263 | 4x4 OneShot 15fps | 0.5/0/4 | 1.2 | 0:0±1.56 0.2:2.34±1.56 0.4:4.68±1.56 0.7:8.19±1.56 0.9:10.5±1.56 1:11.7±1.56 1:11.7±1.56 (12kp) | 0:1 0.409:0 1:1 | 0.002 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.003 | 8 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 5 | 11866455263 | 2x2 OneShot 15fps | 0.5/0/4.69 | 1.2 | 0:0±2.08 0.2:3.12±2.08 0.4:6.23±2.08 0.7:10.9±2.08 0.9:14±2.08 1:15.6±2.08 1:15.6±2.08 (12kp) | 0:1 0.429:0.719 1:1 | 0.0027 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.004 | 8 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 6 | 110554097121962 | - | -2/0/2.19 | 1.2 | 0:0±2.63 0.2:4.1±2.63 0.4:7.64±2.63 0.7:11.5±2.63 0.9:12.7±2.63 1:13.1±2.63 1:13.1±2.63 (12kp) | 0:1 0.418:0.394 1:1 | 0.0002 | (0.0021,0.205,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.005 | 3 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 7 | 136058563164321 | - | 1/0/6.57 | 1.4 | 0:0±3.24 0.2:3.24±3.24 0.4:6.49±3.24 0.7:11.4±3.24 0.9:14.6±3.24 1:16.2±3.24 1:16.2±3.24 (12kp) | 0:1 0.386:0 1:1 | 0.0183 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.006 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 77 | 127583435334430 | - | 1/0/0.47 | 1.4 | 0:0±4 0.2:4±4 0.4:8.01±4 0.7:14±4 0.9:18±4 1:20±4 1:20±4 (12kp) | 0:1 0.386:0 1:1 | 0.0133 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.007 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 777 | 18452666305 | - | 1/0/2.35 | 1.4 | 0:0 0.2:4 0.4:8.01 0.7:14 0.9:18 1:20 1:20 (12kp) | 0:1 0.386:0 1:1 | 0.0133 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.006 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 8 | 115742930526861 | - | 1/0/1.88 | 1.4 | 0:0±2.92 0.2:4.86±2.92 0.4:9.73±2.92 0.7:17±2.92 0.9:21.9±2.92 1:24.3±2.92 1:24.3±2.92 (12kp) | 0:1 0.41:0.456 1:1 | 0.0071 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.008 | 10 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | 9 | 125115541693480 | - | 1/0/6.09 | 1.6 | 0:0±2.92 0.2:4.56±2.92 0.4:8.53±2.92 0.7:13±2.92 0.9:14.5±2.92 1:14.6±2.92 1:14.6±2.92 (12kp) | 0:1 0.41:0.456 1:1 | 0.0034 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.009 | 6 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light | underglow | 6673021984 | - | 0/0/0 | 1.6 | 0:0 0.2:6.38 0.4:12.8 0.7:22.3 0.9:28.7 1:31.9 1:31.9 (12kp) | 0:1 0.405:0.938 1:1 | 0.0043 | (0.0023,0.228,0) | 0 | 0.001,0.001 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.014 | 6 | Y | -/-/- | L | #ef9494 | const 0 | -
HumanoidRootPart/Floor/light/up | 1 | 122460061985642 | - | -5/0/3.69 | 1.3 | 0:0±4.26 0.227:4.53±4.26 0.425:8.74±4.26 0.574:12.5±4.26 0.774:16.8±4.26 1:21.3±4.26 (20kp) | 0:1 0.389:0 1:1 | 0.0003 | 0 | 0 | 0.001,0.001 | -1000..1000/-100..100 | VelPerpendicular | Box/Top | 0 | 2 | Y | -/-/- | L | #ef9494 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light/up | 2 | 124890832590567 | - | -0.5/0/15 | 1.4 | 0:0±4.26 0.227:4.53±4.26 0.425:8.74±4.26 0.574:12.5±4.26 0.774:16.8±4.26 1:21.3±4.26 (20kp) | 0:1 0.389:0 1:1 | 0.0003 | 0 | 0 | 0.001,0.001 | -1000..1000/-50..50 | VelPerpendicular | Box/Top | 0.001 | 7 | Y | -/-/- | L | #ef9494 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light/up | 3 | 13580376896 | - | -0.5/0/0.46 | 1 | 0:0±0.838 0.176:3.75±0.838 0.374:7.18±0.838 0.526:9±0.838 0.726:11.3±0.838 1:12.6±0.838 (20kp) | 0:1 0.389:0 1:1 | 0.0018 | 0 | 0 | 0.001,0.001 | -1000..1000/-50..50 | VelPerpendicular | Box/Top | 0.002 | 15 | Y | -/-/- | L | #ee9090 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 1 | 83313093336922 | 4x4 OneShot 1fps | 0/0/25 | 0.1 | 0:7.38±1.05 1:7.38±1.05 | const 0 | 0.0084 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 28.3 | Y | 1/-/10 | - | #ff5e46 | 0:0 0.482:2.62±0.3 1:0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 10 | 16708557658 | 4x4 OneShot 1fps | 0/0/0 | 0.2 | 0:1.92 1:4.48±0.335 | 0:1 0.491:0.219 1:1 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 18.3 | Y | 1/-/10 | - | #ff7264 | const 0 | -
HumanoidRootPart/Slash Move | 11 | 74708732229945 | 4x4 OneShot 1fps | 0/0/6 | 0.45..0.65 | 0:8.81±1.44 0.26:9.31±1.64 0.548:11.4±2.45 0.703:12.5±2.87 0.842:13±3.07 1:13.1±3.13 (20kp) | const 0 | 0.0088 | 0 | 0 | 1000,-1000 | -360..360/0 | VelParallel | Box/Top | 0 | 8.3 | Y | 1/-/10 | - | #ff8d83 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 12 | 13806175054 | 4x4 OneShot 1fps | 0/0/6 | 0.25..0.35 | 0:7.66±1.26 0.26:8.1±1.43 0.548:9.9±2.13 0.703:10.8±2.49 0.842:11.3±2.67 1:11.4±2.72 (20kp) | 0:1 0.148:0.295 0.501:0 0.905:0.082 1:1 | 0.0077 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 9.3 | Y | 1/-/10 | - | #ff9b92 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 13 | 13580369776 | 4x4 OneShot 1fps | -40/0/35 | 0.2 | 0:15.3±1.37 0.158:15.4±1.43 0.295:15.6±1.62 0.45:16.2±2.01 0.74:17.2±2.78 1:17.5±2.97 (20kp) | 0:1 0.148:0.295 0.501:0 0.905:0.082 1:1 | 0.0077 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 23.3 | Y | 1/-/10 | - | #ff5f50 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 14 | 15107683952 | 4x4 OneShot 1fps | -10/0/10 | 0.1 | 0:0 0.189:1.56±0.287 0.42:5.48±1.01 0.498:5.69±1.05 0.538:5.64±1.04 0.7:3.92±0.723 1:0 (20kp) | const 0 | 0.0088 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 1 | 38.3 | Y | 1/-/10 | - | #ff7264 | 0:-2±1 1:-3 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 15 | 14622697144 | 4x4 OneShot 1fps | 1/0/15 | 0.15..0.25 | 0:5.75 0.13:5.87±0.0366 0.304:6.42±0.205 0.399:6.57±0.253 0.451:6.6±0.26 0.661:6.58±0.34 1:6.53±0.565 (20kp) | const 0 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 23.3 | Y | 1/-/10 | - | #ff4c3b | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 16 | 118282298958693 | - | -1/0/15 | 0.1 | 0:11.3±0.216 0.158:10.8±0.207 0.297:9.52±0.182 0.452:6.72±0.128 0.74:1.31±0.025 1:0 (20kp) | 0:1 0.502:0 1:1 | 0.0077 | 0 | 0 | 25,25 | 0/0 | FC | Box/Top | 0 | 28.3 | Y | 1/-/10 | - | #ff8d83 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 2 | 16433757077 | 4x4 OneShot 1fps | 0/0/15 | 0.1 | 0:8.11±1.16 1:8.11±1.16 | const 0 | 0.0093 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 28.3 | Y | 1/-/10 | - | #ff6e66 | 0:0 0.482:2.62±0.3 1:0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 3 | 119594293639898 | 4x4 OneShot 1fps | 1/0/1 | 0.5 | const 10.3 | 0:1 0.28:0.432 0.525:0.213 1:0 | 5.75..11.5 | 0 | 4 | 0 | 0/0 | FCWorldUp | Box/Top | 0.1 | 15.3 | Y | 1/-/10 | - | #ff4946 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 4 | 119594293639898 | 4x4 OneShot 1fps | 0/0/0 | 0.5 | const 9.92 | 0:1 0.28:0.432 0.525:0.213 1:0 | 5.51..11 | 0 | 4 | 0 | 0/0 | FCWorldUp | Box/Top | 0 | 15.3 | Y | 1/-/10 | - | #ff7264 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 5 | 16997086012 | 4x4 OneShot 1fps | 1/0/4 | 0.2 | 0:2.87 0.26:2.93±0.0582 0.548:3.18±0.299 0.703:3.31±0.424 0.842:3.37±0.483 1:3.39±0.503 (20kp) | const 0 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 8.3 | Y | 1/-/10 | - | #ff7264 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 6 | 16845756972 | 4x4 OneShot 1fps | 0/0/4 | 0.2 | 0:2.87 0.26:2.93±0.0582 0.548:3.18±0.299 0.703:3.31±0.424 0.842:3.37±0.483 1:3.39±0.503 (20kp) | const 0 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 38.3 | Y | 1/-/10 | - | #ffa097 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 7 | 11827618350 | 4x4 OneShot 1fps | 0/0/0 | 0.2 | 0:1.92 1:4.48±0.335 | const 0.5 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 38.3 | Y | 1/-/10 | - | #ff7264 | const 0 | -
HumanoidRootPart/Slash Move | 8 | 90909109192803 | 4x4 OneShot 1fps | 0/0/50 | 0.3 | 0:2.83±1.01 0.19:2.83±1.01 0.349:2.83±1.02 0.562:2.83±1.04 0.742:2.83±1.06 0.864:2.83±1.07 1:2.83±1.07 (20kp) | const 0 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 18.3 | Y | 1/-/10 | - | #ff7264 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move | 9 | 15413764911 | 4x4 OneShot 1fps | 0/0/0 | 0.3 | 0:1.89±0.67 1:1.88±0.712 | const 0 | 0.0077 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 18.3 | Y | 1/-/10 | - | #ff7264 | const 0 | -
HumanoidRootPart/Slash Move/Attachment | ParticleEmitter | 13780268621 | 4x4 OneShot 1fps | -3/0/10 | 0.1 | 0:17.8 0.158:17.9±0.0823 0.297:18±0.334 0.452:18.3±0.865 0.74:18.9±1.89 1:19±2.14 (20kp) | const 0 | 0.007 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 1 | 17.3 | Y | 1/-/10 | - | #ff897e | 0:0±0.25 1:0±0.25 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move/Attachment | ParticleEmitter | 16285219607 | 4x4 OneShot 1fps | -3/0/10 | 0.1 | 0:17.8 0.158:17.9±0.0823 0.297:18±0.334 0.452:18.3±0.865 0.74:18.9±1.89 1:19±2.14 (20kp) | const 0 | 0.007 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 1 | 19.3 | Y | 1/-/10 | - | #ff897e | 0:0±0.25 1:0±0.25 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Slash Move/Attachment | ParticleEmitter | 17612096503 | 4x4 OneShot 1fps | -3/0/10 | 0.1 | 0:17.8 0.158:17.9±0.0823 0.297:18±0.334 0.452:18.3±0.865 0.74:18.9±1.89 1:19±2.14 (20kp) | const 0 | 0.007 | 0 | 0 | 1000,-1000 | -360..360/0 | VelPerpendicular | Box/Top | 1 | 18.3 | Y | 1/-/10 | - | #ff897e | 0:0±0.25 1:0±0.25 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Smoke | in1 | 11627077002 | 8x8 OneShot 30fps | -5/0/50 | 2 | 0:1.5±3 0.0641:2.62±3 0.177:3.84±3 0.323:4.52±3 0.523:5.13±3 1:6±3 (20kp) | 0:1 0.5:0.9 1:1 | 5..13 | (0,2,0) | 0 | 0,180 | 90/0 | FC | Box/Rig | 0 | 30 | Y | -/0/0 | - | #f57668 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/floor up | 171443688123846323 | 17334135713 | - | 1/0/100 | 0.371 | const 0.97 | 0:0.951 0.502:0.0119 1:0.951 | 13.1..43.6 | 0 | 0 | 0 | -60..60/-162..162 | VelParallel | Disc/Volu/Out/Top | 1 | 69.5 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | 5902e7cd6c7ef5577394e2698140df1f | 135687642050733 | - | 1/0/5 | 0.741 | const 6.47 | 0:0.942 0.256:0 1:0.942 | 0..19.5 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | 1.8 | 17 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | Stars | 113398526623218 | - | 1/0/5 | 1.85 | 0:0.958±0.519 1:4.37 | 0:0.951 0.502:0.0119 1:0.951 | 3.27..7.74 | 0 | 0 | 0 | -360..360/-6.74..6.74 | VelParallel | Disc/Volu/Out/Top | 1 | 2.78 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark | 11447021694 | 8x8 Loop 86.3fps | -0.5/0/0 | 0.741 | 0:22.1 1:3.91 | 0:0.942 0.267:0.828 0.5:0 1:0.942 | 0..26.5 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | -2.1 | 34.7 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark3 | 97216308387813 | - | 1/0/3 | 0.741 | const 6.47 | 0:0.942 0.269:0.681 1:0.942 | 0..19.5 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | 1.9 | 23.6 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark5 | 132537238667080 | 8x8 Loop 86.3fps | 0/0/0 | 0.741 | const 25.9 | 0:0.942 0.269:0.681 1:0.942 | 0..19.5 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | -2.1 | 23.6 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark8 | 421935851 | - | 1/0/0.01 | 0.519..0.741 | const 9.3 | 0:0.97 0.256:0 1:0.97 | 0..35.1 | (0,33.8,0) | 0.674 | 15,15 | 0/-2.7..2.7 | FCWorldUp | Disc/Volu/Out/Top | -5 | 23.6 | Y | -/-/- | L | #ff1f40 | const 3 | -
HumanoidRootPart/floor up | dark8 | 421935851 | - | 1/0/0.05 | 0.519..0.741 | const 1.62 | 0:0.97 0.256:0 1:0.97 | 0..17.6 | (0,16.9,0) | 0.674 | 15,15 | 0/-2.7..2.7 | FCWorldUp | Disc/Volu/Out/Top | -5 | 23.6 | Y | -/-/- | L | #ff1f40 | const 3 | -
HumanoidRootPart/floor up | shinies | 111508092337743 | - | 1/0/15 | 1.04 | 0:5.3±1.29 0.2:5.3±1.29 0.4:5.3±1.29 0.7:5.3±1.29 0.9:5.3±1.29 1:5.3±1.29 (12kp) | 0:0.951 0.5:0 1:0.951 | 8.73..14.8 | (0,6.47,0) | 0.674 | 0 | 90/0 | VelParallel | Disc/Volu/Out/Top | 2.5 | 9.45 | Y | -/-/- | L | #ff1f40 | const 1.1 | -
HumanoidRootPart/floor up | shinies | 111508092337743 | - | 1/0/10 | 1.04 | 0:5.3±1.29 0.2:5.3±1.29 0.4:5.3±1.29 0.7:5.3±1.29 0.9:5.3±1.29 1:5.3±1.29 (12kp) | 0:0.951 0.5:0 1:0.951 | 8.73..14.8 | (0,6.47,0) | 0.674 | 0 | 90/0 | VelParallel | Disc/Volu/Out/Top | 2.5 | 9.45 | Y | -/-/- | L | #ff1f40 | const 1.1 | -
HumanoidRootPart/floor up | tiny stars | 108671638834303 | 4x4 OneShot 40.5fps | 1/0/100 | 0.741 | const 2.5 | 0:0.942 0.501:0.2 1:0.942 | 5.06..20.2 | (0,35.3,0) | 2.7 | 40,40 | -400..400/0 | FC | Disc/Volu/Out/Top | 2.2 | 11.8 | Y | -/-/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark2 | 11447021694 | 8x8 OneShot 10.8fps | 1/0/0.2 | 0.741 | 0:13.9 1:3.91 | 0:0.942 0.5:0 1:0.942 | 0..25.3 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | 2.1 | 23.6 | Y | -/0.741/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark4 | 140542847795375 | 8x8 OneShot 10.8fps | 1/0/0.25 | 0.741 | const 6.47 | 0:0.942 0.499:0.822 1:0.942 | 0..25.3 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | 2.2 | 23.6 | Y | -/0.741/- | L | #ff1f40 | const 0 | -
HumanoidRootPart/floor up | dark6 | 132537238667080 | 8x8 OneShot 10.8fps | 1/0/0.01 | 0.741 | const 25.9 | 0:0.942 0.502:0 1:0.942 | 0..25.3 | (0,9.42,0) | 0 | 8,8 | -400..400/-27..27 | FC | Disc/Volu/Out/Top | 2.3 | 23.6 | Y | -/0.741/- | L | #ff1f40 | const 0 | -

## Meshes
- 1x SpecialMesh mesh=(builtin) tex=-

## Texture census
- 11866455263: 2 emitters, flipbook ['Grid2x2', 'Grid4x4']
- 124284659328694: 2 emitters, flipbook ['Grid4x4', 'None']
- 119594293639898: 2 emitters, flipbook ['Grid4x4']
- 421935851: 2 emitters, flipbook ['None']
- 111508092337743: 2 emitters, flipbook ['None']
- 11447021694: 2 emitters, flipbook ['Grid8x8']
- 132537238667080: 2 emitters, flipbook ['Grid8x8']
- 109653213665203: 1 emitters, flipbook ['None']
- 94164791402319: 1 emitters, flipbook ['None']
- 12906276200: 1 emitters, flipbook ['Grid2x2']
- 14709236536: 1 emitters, flipbook ['Grid4x4']
- 136058563164321: 1 emitters, flipbook ['None']
- 127583435334430: 1 emitters, flipbook ['None']
- 115742930526861: 1 emitters, flipbook ['None']
- 18452666305: 1 emitters, flipbook ['None']
- 15433074325: 1 emitters, flipbook ['Grid2x2']
- 110554097121962: 1 emitters, flipbook ['None']
- 122460061985642: 1 emitters, flipbook ['None']
- 124890832590567: 1 emitters, flipbook ['None']
- 13580376896: 1 emitters, flipbook ['None']
- 6673021984: 1 emitters, flipbook ['None']
- 125115541693480: 1 emitters, flipbook ['None']
- 110017652984281: 1 emitters, flipbook ['Grid4x4']
- 14066311352: 1 emitters, flipbook ['Grid4x4']
- 102806243653116: 1 emitters, flipbook ['None']
- 11627077002: 1 emitters, flipbook ['Grid8x8']
- 83313093336922: 1 emitters, flipbook ['Grid4x4']
- 16433757077: 1 emitters, flipbook ['Grid4x4']
- 16997086012: 1 emitters, flipbook ['Grid4x4']
- 16845756972: 1 emitters, flipbook ['Grid4x4']
- 11827618350: 1 emitters, flipbook ['Grid4x4']
- 90909109192803: 1 emitters, flipbook ['Grid4x4']
- 15413764911: 1 emitters, flipbook ['Grid4x4']
- 16708557658: 1 emitters, flipbook ['Grid4x4']
- 13780268621: 1 emitters, flipbook ['Grid4x4']
- 16285219607: 1 emitters, flipbook ['Grid4x4']
- 17612096503: 1 emitters, flipbook ['Grid4x4']
- 74708732229945: 1 emitters, flipbook ['Grid4x4']
- 13806175054: 1 emitters, flipbook ['Grid4x4']
- 13580369776: 1 emitters, flipbook ['Grid4x4']
- 15107683952: 1 emitters, flipbook ['Grid4x4']
- 14622697144: 1 emitters, flipbook ['Grid4x4']
- 118282298958693: 1 emitters, flipbook ['None']
- 135687642050733: 1 emitters, flipbook ['None']
- 108671638834303: 1 emitters, flipbook ['Grid4x4']
- 17334135713: 1 emitters, flipbook ['None']
- 113398526623218: 1 emitters, flipbook ['None']
- 140542847795375: 1 emitters, flipbook ['Grid8x8']
- 97216308387813: 1 emitters, flipbook ['None']