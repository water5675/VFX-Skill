# Layers: Carnage
emitters=171 beams=0 trails=0 lights=1 meshes=1 sounds=8 scripts=11 anims=1
emitters Enabled=true: 160/171; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Head` [Part] size=[2, 1, 1] pos=(416,8.67,21.1) transp=0 :: ParticleEmitterx1
- `Torso/Attachment` [Attachment] localPos=(0,0,0) rot=identity worldPos=(416,7.17,21.1) :: ParticleEmitterx1
- `Torso` [Part] size=[2, 2, 1] pos=(416,7.17,21.1) transp=0 :: ParticleEmitterx4
- `Left Arm` [Part] size=[1, 2, 1] pos=(415,7.17,21.1) transp=0 :: ParticleEmitterx5
- `Right Arm` [Part] size=[1, 2, 1] pos=(418,7.17,21.1) transp=0 :: ParticleEmitterx5
- `Left Leg` [Part] size=[1, 2, 1] pos=(416,5.17,21.1) transp=0 :: ParticleEmitterx5
- `Right Leg` [Part] size=[1, 2, 1] pos=(417,5.17,21.1) transp=0 :: ParticleEmitterx5
- `HumanoidRootPart/Main[1]` [Attachment] localPos=(-36.8,25.9,-4.97) rot=rotated worldPos=(380,33.1,16.1) :: ParticleEmitterx27
- `HumanoidRootPart/Main[1]/Attachment[1]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(380,33.1,16.1) :: ParticleEmitterx1
- `HumanoidRootPart/Main[1]/Attachment[2]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(380,33.1,16.1) :: ParticleEmitterx1
- `HumanoidRootPart/Main[1]/Attachment[3]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(380,33.1,16.1) :: ParticleEmitterx1
- `HumanoidRootPart/Main[1]/Attachment[4]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(380,33.1,16.1) :: ParticleEmitterx1
- `HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]` [Attachment] localPos=(0,0,40) rot=rotated worldPos=(377,5.21,23.9) :: ParticleEmitterx16
- `HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]/Attachment` [Attachment] localPos=(-0.0276,2.23,-0.164) rot=rotated worldPos=(377,7.44,23.9) :: ParticleEmitterx4
- `HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]` [Attachment] localPos=(0,0,-40) rot=rotated worldPos=(456,5.87,18.2) :: ParticleEmitterx16
- `HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]/Attachment` [Attachment] localPos=(-0.0276,2.23,-0.164) rot=rotated worldPos=(457,8.1,18.2) :: ParticleEmitterx4
- `HumanoidRootPart/Floor/light` [Attachment] localPos=(0,0.157,0) rot=identity worldPos=(417,4.96,21.1) :: ParticleEmitterx17, PointLightx1
- `HumanoidRootPart/Floor/light/up` [Attachment] localPos=(0,0.76,0) rot=identity worldPos=(417,5.72,21.1) :: ParticleEmitterx3
- `HumanoidRootPart/Floor` [Attachment] localPos=(0.263,-2.37,0) rot=rotated worldPos=(417,4.8,21.1) :: ParticleEmitterx4
- `HumanoidRootPart/Attachment[2]` [Attachment] localPos=(-0.0246,1.99,-0.178) rot=rotated worldPos=(416,9.16,20.9) :: ParticleEmitterx4
- `HumanoidRootPart/Main[2]` [Attachment] localPos=(37.1,26.8,-9.73) rot=rotated worldPos=(454,33.9,11.4) :: ParticleEmitterx24
- `HumanoidRootPart/Main[2]/Attachment[1]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(454,33.9,11.4) :: ParticleEmitterx1
- `HumanoidRootPart/Main[2]/Attachment[2]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(454,33.9,11.4) :: ParticleEmitterx1
- `HumanoidRootPart/Main[2]/Attachment[3]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(454,33.9,11.4) :: ParticleEmitterx1
- `HumanoidRootPart/Main[2]/Attachment[4]` [Attachment] localPos=(0,0,0) rot=identity worldPos=(454,33.9,11.4) :: ParticleEmitterx1
- `HumanoidRootPart/Fog` [Part] size=[50.6277, 27.1783, 72.7581] pos=(417,13.6,18.2) transp=1 :: ParticleEmitterx18

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 99 emitters (burst 99, timed-window 0); EmitDuration values {None: 79, 0: 20}
- delay 0s: 72 emitters (burst 49, timed-window 23); EmitDuration values {0: 25, 0.3: 20, 0.1: 3, None: 24}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | ParticleEmitter | 1525327413 | - | -3/0/15 | 2.04 | 0:1.4 1:2.69 | 0:1 0.499:0.822 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | -
HumanoidRootPart/Attachment[2] | slash | 16445026823 | - | -1/0/5 | 0.306 | 0:15.6 0.26:16.5 0.548:20 0.703:21.8 0.842:22.7 1:23 (20kp) | 0:1 0.499:0 1:1 | 0.588 | 0 | 0 | 10,2 | 15/176 | VelPerpendicular | Box/Rig | 1 | 29.2 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Attachment[2] | slash | 122460061985642 | - | 0/0/10 | 0.511 | 0:15.6 0.26:16.5 0.548:20 0.703:21.8 0.842:22.7 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 5,10 | 15/176 | VelPerpendicular | Box/Rig | 1.1 | 20.9 | Y | 2/0/0.3 | L | #e64242 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Attachment[2] | slash | 13805841956 | 4x4 Loop 29.4fps | 0.5/0/5 | 0.511 | 0:15.6 0.26:16.5 0.548:20 0.703:21.8 0.842:22.7 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 2,10 | 15/176 | VelPerpendicular | Box/Rig | 1.2 | 8.34 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Attachment[2] | slash | 12104767407 | - | -2/0/0 | 0.511 | 0:20.6 0.236:21.4 0.406:23.2 0.596:25.6 0.718:26.6 1:27 (20kp) | 0:1 0.5:0.269 1:1 | 0.588 | 0 | 0 | 3,3 | 15/176 | VelPerpendicular | Box/Rig | 1.2 | 4.17 | Y | 2/0/0.3 | L | #000000@0>#e64242@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor | 1 | 102806243653116 | - | 0.3/0/0.155 | 1.63 | 0:0±9 0.176:13.4±9 0.374:25.7±9 0.526:32.2±9 0.726:40.4±9 1:45±9 (20kp) | 0:1 0.46:0.231 1:1 | 0.0012 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 8.34 | Y | -/-/0 | L | #e64f4f | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor | 2 | 129686026550546 | - | 0/0/0.47 | 1.43 | 0:0±9 0.176:13.4±9 0.374:25.7±9 0.526:32.2±9 0.726:40.4±9 1:45±9 (20kp) | 0:1 0.432:0.619 1:1 | 0.0009 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.001 | 5.84 | Y | -/-/- | L | #e64f4f | 0:0 1:0±0.15 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor | 3 | 109653213665203 | - | 0.7/0/0.94 | 1.43 | 0:0±9 0.176:13.4±9 0.374:25.7±9 0.526:32.2±9 0.726:40.4±9 1:45±9 (20kp) | 0:1 0.442:0.375 1:1 | 0.0009 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.003 | 6.67 | Y | -/-/0 | L | #e64f4f | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor | 4 | 94164791402319 | - | -0.5/0/3.12 | 1.53 | 0:0±9 0.176:13.4±9 0.374:25.7±9 0.526:32.2±9 0.726:40.4±9 1:45±9 (20kp) | 0:1 0.436:0 1:1 | 0.001 | 0 | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.002 | 8.34 | Y | -/-/- | L | #e64f4f | 0:0 1:0±0.263 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 1 | 110017652984281 | 4x4 OneShot 14.7fps | 0.5/0/3.12 | 1.33 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0009 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 10 | 14066311352 | 4x4 OneShot 14.7fps | 1/0/1.72 | 1.63 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0016 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.01 | 5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 11 | 124284659328694 | - | 1/0/6.14 | 1.63 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0013 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.011 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 111 | 124284659328694 | 4x4 OneShot 14.7fps | 1/0/15 | 1.43 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0009 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.012 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 12 | 15433074325 | 2x2 OneShot 14.7fps | 1/0/0.94 | 1.53 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0008 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.013 | 5.84 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 2 | 12906276200 | 2x2 OneShot 14.7fps | 0.5/0/8.28 | 1.23 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0011 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.001 | 4.17 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 3 | 14709236536 | 4x4 OneShot 14.7fps | 1/0/3.23 | 1.53 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.001 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.002 | 2.5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 4 | 11866455263 | 4x4 OneShot 14.7fps | 0.5/0/4 | 1.23 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0009 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.003 | 6.67 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 5 | 11866455263 | 2x2 OneShot 14.7fps | 0.5/0/4.69 | 1.23 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0011 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.004 | 6.67 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 6 | 110554097121962 | - | -2/0/2.19 | 1.23 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0001 | (0.0009,0.0863,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.005 | 2.5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 7 | 136058563164321 | - | 1/0/6.57 | 1.43 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0079 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.006 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 77 | 127583435334430 | - | 1/0/0.47 | 1.43 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0057 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.007 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 777 | 18452666305 | - | 1/0/2.35 | 1.43 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0057 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.006 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 8 | 115742930526861 | - | 1/0/1.88 | 1.43 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.003 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.008 | 8.34 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | 9 | 125115541693480 | - | 1/0/6.09 | 1.63 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0015 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.009 | 5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | glow | 6673021984 | - | 1/0/0.05 | 1.63 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0039 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.015 | 5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light | underglow | 6673021984 | - | 0/0/0 | 1.63 | 0:0 0.227:8.39 0.427:16.3 0.574:23.2 0.774:31.1 1:39.5 (20kp) | 0:1 0.501:0 1:1 | 0.0019 | (0.001,0.0959,0) | 0 | 0 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.014 | 5 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light/up | 1 | 122460061985642 | - | 0/0/10 | 1.33 | 0:0±6.46 0.227:6.86±6.46 0.427:13.3±6.46 0.574:19±6.46 0.774:25.5±6.46 1:32.3±6.46 (20kp) | 0:1 0.5:0.25 1:1 | 0.0001 | 0 | 0 | 2,5 | -1000..1000/-97.9..97.9 | VelPerpendicular | Box/Top | 0 | 8.34 | Y | -/-/- | L | #e60000@0>#e62424@0.467>#e64242@0.673>#e67171@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light/up | 2 | 124890832590567 | - | 0/0/10 | 1.43 | 0:0±6.46 0.227:6.86±6.46 0.427:13.3±6.46 0.574:19±6.46 0.774:25.5±6.46 1:32.3±6.46 (20kp) | 0:1 0.5:0.25 1:1 | 0.0001 | 0 | 0 | 2,5 | -1000..1000/-49..49 | VelPerpendicular | Box/Top | 0.001 | 8.34 | Y | -/-/- | L | #e60000@0>#e62424@0.467>#e64242@0.673>#e67171@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Floor/light/up | 3 | 13580376896 | - | 0/0/10 | 1.02 | 0:0±6.46 0.227:6.86±6.46 0.427:13.3±6.46 0.574:19±6.46 0.774:25.5±6.46 1:32.3±6.46 (20kp) | 0:1 0.5:0.25 1:1 | 0.0008 | 0 | 0 | 2,5 | -1000..1000/-49..49 | VelPerpendicular | Box/Top | 0.002 | 8.34 | Y | -/-/- | L | #e60000@0>#e62424@0.467>#e64242@0.673>#e67171@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | Particle_1 | 13778319879 | 4x4 OneShot 29.4fps | -5/0/0.1 | 0.715 | 0:0 0.0999:48.1±7.5 0.772:56.7±4 1:0 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -6 | 50 | Y | 5/0/0 | L | #e63030 | 0:0 0.227:1.43±0.772 1:1.65 | -
HumanoidRootPart/Fog | Particle_1 | 13387960381 | - | 0/0/50 | 0.715 | 0:0 0.173:9.12±0.875 0.59:6.38±2.62 1:0 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -5 | 50 | Y | 4/0/- | L | #e63030 | 0:0 0.155:2.1 0.617:1.65±0.487 1:0 | -
HumanoidRootPart/Fog | Particle_1 | 13778319879 | 4x4 OneShot 29.4fps | 0/0/0.1 | 0.715 | 0:0 0.0999:48.1±7.5 0.772:56.7±4 1:0 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -5.1 | 50 | Y | 5/0/0 | L | #e63030 | 0:0 0.227:1.43±0.772 1:1.65 | -
HumanoidRootPart/Fog | Particle_1 | 13387960381 | - | -5/0/5 | 0.715 | 0:0 0.173:9.12±0.875 0.59:6.38±2.62 1:0 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -6 | 50 | Y | 4/0/- | L | #e63030 | 0:0 0.155:2.1 0.617:1.65±0.487 1:0 | -
HumanoidRootPart/Fog | Particle_2 | 13387960381 | - | -5/0/5 | 0.715 | 0:0 0.153:16.2±2.75 1:0 | 0:1 0.499:0.894 1:1 | 49 | (0,-288,0) | 0 | 50,50 | 90/0 | VelParallel | Disc/Volu/Out/Top | -6 | 50 | Y | 5/0/- | L | #e63030 | 0:0 0.159:3 0.52:2.66 0.79:0.45 1:0.225 | -
HumanoidRootPart/Fog | Particle_3 | 13387960381 | - | -5/0/5 | 0.715 | 0:0 0.116:5.5±1.38 0.255:9 0.319:1.5 0.569:0.758±0.25 1:0 (8kp) | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 30,30 | -360..360/0 | FC | Box/Surf/Out/Top | -6 | 50 | Y | 8/0/- | L | #e63030 | const 0 | -
HumanoidRootPart/Fog | Particle_3 | 13778319879 | 4x4 OneShot 0.979fps | -5/0/0 | 0.715 | const 70 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | -6 | 50 | Y | 3/0/- | L | #e63030 | const 0.5 | -
HumanoidRootPart/Fog | Particle_3 | 13778319879 | 4x4 OneShot 0.979fps | 0/0/0 | 0.715 | const 70 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | -5.03 | 50 | Y | 3/0/- | L | #e63030 | const 0.5 | -
HumanoidRootPart/Fog | Particle_4 | 13778319879 | 4x4 OneShot 29.4fps | 0/0/4 | 0.715 | 0:0 0.228:50.6±32.7 0.828:32.2±2 1:0 | 0:1 0.499:0.894 1:1 | 49 | (0,-480,0) | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -5.05 | 50 | Y | 4/0/- | L | #e63030 | 0:0 0.227:1.43±0.772 0.429:1.46±0.701 1:0.675±0.675 | -
HumanoidRootPart/Fog | Particle_4 | 13778319879 | 4x4 OneShot 29.4fps | 1/0/15 | 0.715 | 0:0 0.0999:48.1±7.5 0.772:56.7±4 1:0 | 0:1 0.498:0.906 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -5 | 50 | Y | 5/0/- | L | #e63030 | 0:0 0.227:1.43±0.772 1:1.65 | -
HumanoidRootPart/Fog | Particle_4 | 13778319879 | 4x4 OneShot 29.4fps | -5/0/4 | 0.715 | 0:0 0.228:50.6±32.7 0.828:32.2±2 1:0 | 0:1 0.499:0.894 1:1 | 49 | (0,-480,0) | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -6 | 50 | Y | 4/0/- | L | #e63030 | 0:0 0.227:1.43±0.772 0.429:1.46±0.701 1:0.675±0.675 | -
HumanoidRootPart/Fog | Particle_4 | 13778319879 | 4x4 OneShot 29.4fps | -5/0/10 | 0.715 | 0:0 0.0999:48.1±7.5 0.772:56.7±4 1:0 | 0:1 0.499:0.894 1:1 | 49 | 0 | 0 | 0 | 0/0 | FCWorldUp | Disc/Volu/Out/Top | -6 | 50 | Y | 5/0/- | L | #e63030 | 0:0 0.227:1.43±0.772 1:1.65 | -
HumanoidRootPart/Fog | deb1 | 13743483729 | 4x4 OneShot 24.5fps | 1/0/300 | 0.306 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 147 | 0 | 0 | 0 | 90/-9.79..9.79 | VelParallel | Box/Top | 5 | 41.7 | Y | -/-/- | L | #e64f4f@0>#000000@0.486>#e64040@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | deb2 | 7246982406 | - | -1/0/300 | 0.306 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 147 | 0 | 0.441 | 0 | 90/0 | VelParallel | Box/Top | 5 | 41.7 | Y | -/-/- | L | #e64f4f@0>#000000@0.486>#e64040@1 | 0:2.14 1:2.51 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | deb2 | 18446116513 | - | 0/0/300 | 0.204 | 0:1.5 0.26:1.54 0.548:1.72 0.703:1.82 0.842:1.86 1:1.88 (20kp) | 0:1 0.502:0.25 1:1 | 147 | 0 | 0 | 0 | 89/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/0/0 | L | #e60000@0>#e64646@0.483>#e60000@1 | 0:1 1:2.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | deb2 | 18446116513 | - | -5/0/300 | 0.204 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.502:0.25 1:1 | 147 | 0 | 0 | 0 | 89/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/0/0 | L | #e60000@0>#e64646@0.483>#e60000@1 | 0:1 1:2.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | deb3 | 13743483729 | 4x4 OneShot 24.5fps | -3/0/300 | 0.306 | 0:0.6 0.26:0.617 0.548:0.689 0.703:0.727 0.842:0.744 1:0.75 (20kp) | const 0 | 147 | 0 | 0.49 | 0 | 90/-147..147 | VelParallel | Box/Top | 5 | 41.7 | Y | -/-/- | L | #e64f4f@0>#000000@0.486>#e64040@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Fog | deb3 | 2545904564 | - | 0/0/300 | 0.204 | 0:0.6 0.26:0.617 0.548:0.689 0.703:0.727 0.842:0.744 1:0.75 (20kp) | const 0 | 147 | 0 | 0.49 | 0 | 90/-147..147 | VelParallel | Box/Top | 5 | 41.7 | Y | -/-/0 | L | #e64f4f | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 1 | 7216852031 | - | 0/0/1 | 0.511 | 0:0 0.26:3.13 0.548:16.1 0.703:22.8 0.842:26 1:27 (20kp) | 0:1 0.5:0 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.01 | 8.34 | Y | -/-/0 | L | #e65757@0>#e60f0f@0.23>#e60c0c@0.751>#e65757@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 9841261433 | - | -3/0/0 | 0.613 | 0:0 0.26:3.36 0.548:17.3 0.703:24.5 0.842:27.9 1:29 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 12.5 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 0.1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 8315453693 | - | 1/0/35 | 0.613 | 0:0 0.26:2.32 0.548:11.9 0.703:16.9 0.842:19.2 1:20 (20kp) | 0:1 0.5:0 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.1 | 8.34 | Y | -/-/0 | L | #e60000@0>#e63e3e@0.0813>#e63c3c@0.922>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 120294091769496 | - | 0/0/10 | 0.511 | 0:0 0.26:2.55 0.548:13.1 0.703:18.6 0.842:21.2 1:22 (20kp) | 0:1 0.502:0.419 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.1 | 8.34 | Y | -/-/- | L | #e65b5b | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 80036442129265 | - | -10/0/0 | 0.613 | 0:0 0.26:1.97 0.548:10.1 0.703:14.3 0.842:16.3 1:17 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 41.7 | Y | -/-/- | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 80036442129265 | - | -5/0/10 | 0.613 | 0:0 0.26:1.97 0.548:10.1 0.703:14.3 0.842:16.3 1:17 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | 0.3 | 41.7 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 2 | 127726094452201 | - | -3/0/0 | 0.613 | 0:21 0.289:19.6 0.412:16.6 0.6:8.43 0.767:2.47 1:0 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 12.5 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 6 | 17387207972 | 4x4 Loop 0.979fps | 0/0/15 | 0.715 | const 3 | const 0 | 0.001 | 0 | 53.9 | 0 | 0/0 | FCWorldUp | Box/Top | 0.5 | 8.34 | Y | 15/0/0 | L | #e64a4a | 0:2.89 1:-0.637 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | 6 | 17387207972 | 4x4 Loop 0.979fps | -1/0/0 | 1.02 | 0:3.62 0.136:5.81 0.298:10.5 0.35:10.6 0.451:10.3 0.747:5.13 1:3 (20kp) | 0:1 1:0 | 0.001 | 0 | 53.9 | 0 | 0/0 | FCWorldUp | Box/Top | 0.41 | 12.5 | Y | 15/0/0 | L | #000000 | 0:-1.43 1:3 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Bezier | 14707966237 | 4x4 OneShot 0.979fps | -5/0/100 | 0.306 | 0:30±7.26 0.26:30±7.28 0.548:30±7.35 0.705:30±7.39 0.842:30±7.41 1:30±7.42 (20kp) | 0:1 0.501:0.244 1:1 | 0.001 | 0 | 0 | 360,-360 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 12.5 | Y | -/-/- | L | #e60000@0>#e66868@1 | const 0.5 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher1 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/0/0 | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher2 | 15265621725 | - | 1/0/100 | 0.306 | 0:1.12 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher3 | 100960282393192 | 8x8 Loop 0.979fps | -10/0/15 | 0.306 | 0:0.688 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/- | L | #000000@0>#3c0000@0.382>#060000@0.569>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher3 | 12505327959 | - | -0.5/0/100 | 0.306 | 0:1.94 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher4 | 12505327959 | - | -0.5/0/100 | 0.306 | 0:1.94 1:0 | 0:1 0.499:0.0938 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher5 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher6 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.499:0.0938 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher8 | 17006181290 | 4x4 Loop 29.4fps | -1/0/200 | 0.204 | 0:6.93 0.263:6.14±0.0872 0.551:2.8±0.457 0.707:1.07±0.649 0.843:0.267±0.737 1:0±0.767 (20kp) | 0:1 0.502:0.431 1:1 | 0.979 | 0 | 0 | 1000,1000 | -360..360/0 | FC | Box/Top | 0 | 41.7 | Y | -/-/0 | L | #e65959 | const 2.25 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher9 | 121116689038631 | - | -5/0/100 | 0.511 | 0:0.875 1:0 | 0:1 0.5:0 1:1 | 58.8 | 0 | 0 | 1000,1000 | 300/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/0 | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | Darkslasher9 | 100960282393192 | 8x8 Loop 0.979fps | 1/0/100 | 0.306 | 0:0.875 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 300/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e65656 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | slash | 13805841956 | 4x4 Loop 29.4fps | 0.5/0/5 | 0.511 | 0:18.5 0.158:18.6 0.297:19 0.452:19.8 0.74:21.4 1:21.8 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 2,10 | 180..360/176 | VelPerpendicular | Box/Rig | 0.1 | 8.34 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | slash | 12104767407 | - | -5/0/0 | 0.511 | 0:22.5 0.158:22.5 0.297:22.7 0.452:23.1 0.74:23.8 1:24 (20kp) | 0:1 0.5:0.269 1:1 | 0.588 | 0 | 0 | 3,3 | -180..360/176 | VelPerpendicular | Box/Rig | -1 | 4.17 | Y | 2/0/0.3 | L | #000000@0>#e64242@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | slash | 122460061985642 | - | 0/0/10 | 0.511 | 0:20 0.158:20 0.297:19.9 0.452:19.7 0.74:19.4 1:19.3 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 5,10 | 180..360/176 | VelPerpendicular | Box/Rig | 0.2 | 20.9 | Y | 2/0/0.3 | L | #e64242 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | slash | 16445026823 | - | -1/0/5 | 0.306 | 0:12.3 0.158:12.5 0.297:12.9 0.452:13.7 0.74:15.4 1:15.8 (20kp) | 0:1 0.499:0 1:1 | 0.588 | 0 | 0 | 10,2 | -180..360/176 | VelPerpendicular | Box/Rig | 0 | 29.2 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | ts_5 | 95846181604091 | 4x4 OneShot 0.979fps | -3/0/100 | 0.306 | 0:0 0.0392:3.75 0.0942:12.6 0.179:15.4 0.375:18.1 1:20 (20kp) | const 0 | 4.9 | 0 | 2.94 | 1000,1000 | -180..180/0 | VelParallel | Box/Top | 1 | 0.834 | n | 15/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | ts_6 | 14054628491 | - | -1/0/50 | 0.204 | 0:0 0.26:2.89 0.548:14.9 0.703:21.1 0.842:24 1:25 (20kp) | 0:1 0.499:0 1:1 | 0.0979 | 0 | 0 | 150,150 | -180..360/0 | FC | Box/Top | 3 | 0.834 | n | 3/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1] | ts_Dots | 18446116252 | - | -5/0/1000 | 0.306 | const 2 | 0:1 0.197:0 0.628:0.0237 1:1 | 196 | 0 | 8.81 | 360,360 | -7..7/-353..353 | FC | Box/Bot | 0 | 0.834 | n | 200/0/0.1 | L | #e68282@0>#e60000@1 | const 1 | -
HumanoidRootPart/Main[1]/Attachment[1] | ts_smoke | 11866455263 | 4x4 OneShot 0.979fps | -3/0/56 | 0.511 | 0:0 0.0392:5.63 0.0942:19 0.179:23.1 0.375:27.2 1:30 (20kp) | const 0 | 4.9 | 0 | 2.94 | 1000,1000 | -180..180/0 | FC | Box/Top | 5 | 0.834 | n | 2/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1]/Attachment[2] | ts_5 | 95846181604091 | 4x4 OneShot 0.979fps | -3/0/100 | 0.511 | 0:0 0.0392:5.63 0.0942:19 0.179:23.1 0.375:27.2 1:30 (20kp) | const 0 | 4.9 | 0 | 2.94 | 1000,1000 | -180..180/0 | VelParallel | Box/Top | 5.3 | 0.834 | n | 10/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1]/Attachment[3] | ts_6 | 14054628491 | - | -1/0/50 | 0.204 | 0:0 0.26:2.89 0.548:14.9 0.703:21.1 0.842:24 1:25 (20kp) | 0:1 0.499:0 1:1 | 0.0979 | 0 | 0 | 150,150 | -180..360/0 | FC | Box/Top | 5.2 | 0.834 | n | 2/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[1]/Attachment[4] | ts_Dots | 18446116252 | - | -5/0/1000 | 0.306 | const 2 | 0:1 0.5:0 1:1 | 294 | 0 | 8.81 | 360,360 | -7..7/-353..353 | FC | Box/Bot | 5 | 0.834 | n | 100/0/0.1 | L | #e68282 | const 1 | -
HumanoidRootPart/Main[2] | 1 | 7216852031 | - | 0/0/1 | 0.511 | 0:0 0.26:3.13 0.548:16.1 0.703:22.8 0.842:26 1:27 (20kp) | 0:1 0.5:0 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.01 | 8.34 | Y | -/-/0 | L | #e65757@0>#e60f0f@0.23>#e60c0c@0.751>#e65757@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 9841261433 | - | -3/0/0 | 0.613 | 0:0 0.26:3.36 0.548:17.3 0.703:24.5 0.842:27.9 1:29 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 12.5 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 0.1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 8315453693 | - | 1/0/35 | 0.613 | 0:0 0.26:2.32 0.548:11.9 0.703:16.9 0.842:19.2 1:20 (20kp) | 0:1 0.5:0 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.1 | 8.34 | Y | -/-/0 | L | #e60000@0>#e63e3e@0.0813>#e63c3c@0.922>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 120294091769496 | - | 0/0/10 | 0.511 | 0:0 0.26:2.55 0.548:13.1 0.703:18.6 0.842:21.2 1:22 (20kp) | 0:1 0.502:0.419 1:1 | 0.0979 | 0 | 0 | -1000,-1000 | -360..180/0 | FC | Box/Top | 0.1 | 8.34 | Y | -/-/- | L | #e65b5b | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 80036442129265 | - | -10/0/0 | 0.613 | 0:0 0.26:1.97 0.548:10.1 0.703:14.3 0.842:16.3 1:17 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 41.7 | Y | -/-/- | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 80036442129265 | - | -5/0/10 | 0.613 | 0:0 0.26:1.97 0.548:10.1 0.703:14.3 0.842:16.3 1:17 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | 0.3 | 41.7 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 1 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 2 | 127726094452201 | - | -3/0/0 | 0.613 | 0:21 0.289:19.6 0.412:16.6 0.6:8.43 0.767:2.47 1:0 (20kp) | 0:1 0.5:0.506 1:1 | 0.0979 | 0 | 0 | 1000,1000 | -360..180/0 | FC | Box/Top | -1 | 12.5 | Y | -/-/0 | L | #e60000@0>#e64444@0.5>#e64c4c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 6 | 17387207972 | 4x4 Loop 0.979fps | 0/0/15 | 0.715 | const 3 | const 0 | 0.001 | 0 | 53.9 | 0 | 0/0 | FCWorldUp | Box/Top | 0.5 | 8.34 | Y | 15/0/0 | L | #e64a4a | 0:2.89 1:-0.637 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | 6 | 17387207972 | 4x4 Loop 0.979fps | -1/0/0 | 1.02 | 0:3.62 0.136:5.81 0.298:10.5 0.35:10.6 0.451:10.3 0.747:5.13 1:3 (20kp) | 0:1 1:0 | 0.001 | 0 | 53.9 | 0 | 0/0 | FCWorldUp | Box/Top | 0.41 | 12.5 | Y | 15/0/0 | L | #000000 | 0:-1.43 1:3 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Bezier | 14707966237 | 4x4 OneShot 0.979fps | -5/0/100 | 0.306 | 0:30±7.26 0.26:30±7.28 0.548:30±7.35 0.705:30±7.39 0.842:30±7.41 1:30±7.42 (20kp) | 0:1 0.501:0.244 1:1 | 0.001 | 0 | 0 | 360,-360 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 12.5 | Y | -/-/- | L | #e60000@0>#e66868@1 | const 0.5 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher1 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/0/0 | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher2 | 15265621725 | - | 1/0/100 | 0.306 | 0:1.12 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher3 | 100960282393192 | 8x8 Loop 0.979fps | -10/0/15 | 0.306 | 0:0.688 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/- | L | #000000@0>#3c0000@0.382>#060000@0.569>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher3 | 12505327959 | - | -0.5/0/100 | 0.306 | 0:1.94 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher4 | 12505327959 | - | -0.5/0/100 | 0.306 | 0:1.94 1:0 | 0:1 0.499:0.0938 1:1 | 97.9 | 0 | 0 | 1000,1000 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher5 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher6 | 12363816474 | - | -0.5/0/100 | 0.306 | 0:0.938 1:0 | 0:1 0.499:0.0938 1:1 | 97.9 | 0 | 0 | 1500,1500 | 99/0 | VelParallel | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e68181@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher8 | 17006181290 | 4x4 Loop 29.4fps | -1/0/200 | 0.204 | 0:6.93 0.263:6.14±0.0872 0.551:2.8±0.457 0.707:1.07±0.649 0.843:0.267±0.737 1:0±0.767 (20kp) | 0:1 0.5:0.263 1:1 | 0.979 | 0 | 0 | 1000,1000 | -360..360/0 | FC | Box/Top | 0 | 41.7 | Y | -/-/0 | L | #e65959 | const 2.25 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher9 | 100960282393192 | 8x8 Loop 0.979fps | 1/0/100 | 0.306 | 0:0.875 1:0 | 0:1 0.502:0.362 1:1 | 97.9 | 0 | 0 | 1000,1000 | 300/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/0 | L | #e65656 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | Darkslasher9 | 121116689038631 | - | -5/0/100 | 0.511 | 0:0.875 1:0 | 0:1 0.5:0 1:1 | 58.8 | 0 | 0 | 1000,1000 | 300/0 | FC | Box/Top | 0 | 83.4 | Y | -/-/- | L | #e63e3e | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | slash | 16445026823 | - | -3/0/5 | 0.306 | 0:12.3 0.158:12.5 0.297:12.9 0.452:13.7 0.74:15.4 1:15.8 (20kp) | 0:1 0.499:0 1:1 | 0.588 | 0 | 0 | 10,2 | -180..360/176 | VelPerpendicular | Box/Rig | 0 | 29.2 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | slash1 | 12104767407 | - | -5/0/0 | 0.511 | 0:22.5 0.158:22.5 0.297:22.7 0.452:23.1 0.74:23.8 1:24 (20kp) | 0:1 0.5:0.269 1:1 | 0.588 | 0 | 0 | 3,3 | -180..360/176 | VelPerpendicular | Box/Rig | -1 | 4.17 | Y | 2/0/0.3 | L | #000000@0>#e64242@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | slash2 | 122460061985642 | - | 0/0/10 | 0.511 | 0:20 0.158:20 0.297:19.9 0.452:19.7 0.74:19.4 1:19.3 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 5,10 | 180..360/176 | VelPerpendicular | Box/Rig | 0.2 | 16.7 | Y | 2/0/0.3 | L | #e64242 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2] | slash3 | 13805841956 | 4x4 Loop 29.4fps | 0.5/0/5 | 0.511 | 0:18.5 0.158:18.6 0.297:19 0.452:19.8 0.74:21.4 1:21.8 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 2,10 | 180..360/176 | VelPerpendicular | Box/Rig | 0.1 | 8.34 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2]/Attachment[1] | ts_smoke | 11866455263 | 4x4 OneShot 0.979fps | -3/0/56 | 0.511 | 0:0 0.0392:5.63 0.0942:19 0.179:23.1 0.375:27.2 1:30 (20kp) | const 0 | 4.9 | 0 | 2.94 | 1000,1000 | -180..180/0 | FC | Box/Top | 3 | 0.834 | n | 2/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2]/Attachment[2] | ts_6 | 14054628491 | - | -1/0/50 | 0.204 | 0:0 0.26:2.89 0.548:14.9 0.703:21.1 0.842:24 1:25 (20kp) | 0:1 0.499:0 1:1 | 0.0979 | 0 | 0 | 150,150 | -180..360/0 | FC | Box/Top | 5.2 | 0.834 | n | 2/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2]/Attachment[3] | ts_5 | 95846181604091 | 4x4 OneShot 0.979fps | -3/0/100 | 0.511 | 0:0 0.0392:5.63 0.0942:19 0.179:23.1 0.375:27.2 1:30 (20kp) | const 0 | 4.9 | 0 | 2.94 | 1000,1000 | -180..180/0 | VelParallel | Box/Top | 5.1 | 0.834 | n | 10/0/0 | L | #e60000@0>#e67070@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Main[2]/Attachment[4] | ts_Dots | 18446116252 | - | -5/0/1000 | 0.306 | const 2 | 0:1 0.5:0 1:1 | 294 | 0 | 8.81 | 360,360 | -7..7/-353..353 | FC | Box/Bot | 5 | 0.834 | n | 100/0/0.1 | L | #e68282 | const 1 | -
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | Glow | 11841348746 | 4x4 OneShot 0.979fps | -2/0/10 | 1.02 | const 25 | 0:1 0.141:1 0.5:0.956 1:1 | 4.9 | (0,1.83,0) | 0 | 40,40 | -360..360/0 | FC | Box/Top | 0 | 83.4 | Y | -/0/0 | - | #e63838 | const 0 | -
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb1 | 70839898904816 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/-9.79..9.79 | VelParallel | Box/Top | 1 | 41.7 | Y | -/0/0 | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb1 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/-9.79..9.79 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb2 | 7246982406 | - | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | 0:2.14 1:2.51 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb2 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | 0:2.14 1:2.51 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb3 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | const 0 | 68.6 | 0 | 0 | 30,50 | 90/-147..147 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | deb3 | 2545904564 | - | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | const 0 | 68.6 | 0 | 0 | 30,50 | 90/-147..147 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/0 | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 14049414463 | - | 0/0/1 | 1.02 | const 15 | 0:0.675 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | 0.01 | 83.4 | Y | -/0/- | - | #e60000 | const 0.3 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 11597664950 | 4x4 OneShot 0.979fps | -5/0/15 | 1.02 | const 20 | 0:1 0.499:0.9 1:1 | 0.0979 | 0 | 0 | 0 | -180..360/0 | VelPerpendicular | Disc/Volu/Out/Top | -5.2 | 41.7 | Y | -/0/- | - | #e60000@0>#e60808@0.517>#340000@1 | const 0.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 16503813045 | 8x8 OneShot 0.979fps | -15/0/0 | 1.02 | const 20 | 0:1 0.5:0.919 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | -1.2 | 41.7 | Y | -/0/- | - | #e66767 | const 0.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/10 | 1.02 | const 20 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | -1 | 83.4 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 12683695494 | 8x8 Loop 29.4fps | 0/0/30 | 1.02 | const 26 | 0:0 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | 0.5 | 16.7 | Y | -/0/0 | - | #e63737 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 12683695494 | 8x8 Loop 29.4fps | -3/0/0 | 1.02 | const 32 | 0:0 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | -1.2 | 41.7 | Y | -/0/0 | - | #000000 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/50 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/100 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 49 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/50 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]/Attachment | slash | 122460061985642 | - | 0/0/10 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 5,10 | 15/176 | VelPerpendicular | Box/Rig | 0.2 | 20.9 | Y | 2/0/0.3 | L | #e64242 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]/Attachment | slash | 13805841956 | 4x4 Loop 29.4fps | 0.5/0/5 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 2,10 | 15/176 | VelPerpendicular | Box/Rig | 0.1 | 8.34 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]/Attachment | slash | 12104767407 | - | -5/0/0 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.5:0.269 1:1 | 0.588 | 0 | 0 | 3,3 | 15/176 | VelPerpendicular | Box/Rig | -1 | 4.17 | Y | 2/0/0.3 | L | #000000@0>#e64242@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[1]/Attachment | slash | 16445026823 | - | -1/0/5 | 0.306 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.499:0 1:1 | 0.588 | 0 | 0 | 10,2 | 15/176 | VelPerpendicular | Box/Rig | 0 | 29.2 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | Glow | 11841348746 | 4x4 OneShot 0.979fps | -2/0/10 | 1.02 | const 25 | 0:1 0.141:1 0.5:0.956 1:1 | 4.9 | (0,1.83,0) | 0 | 40,40 | -360..360/0 | FC | Box/Top | 0 | 83.4 | Y | -/0/0 | - | #e63838 | const 0 | -
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb1 | 70839898904816 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/-9.79..9.79 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb1 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/-9.79..9.79 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb2 | 7246982406 | - | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | 0:2.14 1:2.51 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb2 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | 0:1 0.412:0 1:1 | 68.6 | 0 | 0 | 30,50 | 90/0 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | 0:2.14 1:2.51 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb3 | 13743483729 | 4x4 OneShot 24.5fps | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | const 0 | 68.6 | 0 | 0 | 30,50 | 90/-147..147 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/- | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | deb3 | 2545904564 | - | 0/0/100 | 1.02 | 0:0.9 0.26:0.926 0.548:1.03 0.703:1.09 0.842:1.12 1:1.12 (20kp) | const 0 | 68.6 | 0 | 0 | 30,50 | 90/-147..147 | VelParallel | Box/Top | 1 | 41.7 | Y | -/-/0 | - | #e64c4c@0>#000000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 14049414463 | - | 0/0/1 | 1.02 | const 15 | 0:0.675 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | 0.01 | 83.4 | Y | -/0/- | - | #e60000 | const 0.3 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 11597664950 | 4x4 OneShot 0.979fps | -5/0/15 | 1.02 | const 20 | 0:1 0.499:0.9 1:1 | 0.0979 | 0 | 0 | 0 | -180..360/0 | VelPerpendicular | Disc/Volu/Out/Top | -5.2 | 41.7 | Y | -/0/- | - | #e60000@0>#e60808@0.517>#340000@1 | const 0.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 16503813045 | 8x8 OneShot 0.979fps | -15/0/0 | 1.02 | const 20 | 0:1 0.5:0.919 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | -1.2 | 41.7 | Y | -/0/- | - | #e66767 | const 0.4 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/10 | 1.02 | const 20 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | -1 | 83.4 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 12683695494 | 8x8 Loop 29.4fps | 0/0/30 | 1.02 | const 26 | 0:0 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | 0.5 | 16.7 | Y | -/0/0 | - | #e63737 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 12683695494 | 8x8 Loop 29.4fps | -3/0/0 | 1.02 | const 32 | 0:0 1:1 | 0.0979 | 0 | 0 | 0 | -360..180/0 | VelPerpendicular | Disc/Volu/Out/Top | -1.2 | 41.7 | Y | -/0/0 | - | #000000 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/50 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/100 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 49 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2] | fire2 | 16503813045 | 8x8 Loop 29.4fps | 1/0/50 | 1.02 | const 2 | 0:1 0.5:0.931 1:1 | 68.6 | 0 | 0 | 40,10 | -3/0 | FC | Disc/Volu/Out/Top | 1 | 41.7 | Y | -/0/- | - | #e65c5c@0>#e64242@0.382>#e64c4c@0.593>#e65c5c@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]/Attachment | slash | 122460061985642 | - | 0/0/10 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 5,10 | 15/176 | VelPerpendicular | Box/Rig | 0.2 | 20.9 | Y | 2/0/0.3 | L | #e64242 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]/Attachment | slash | 13805841956 | 4x4 Loop 29.4fps | 0.5/0/5 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.498:0 1:1 | 0.588 | 0 | 0 | 2,10 | 15/176 | VelPerpendicular | Box/Rig | 0.1 | 8.34 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]/Attachment | slash | 12104767407 | - | -5/0/0 | 0.511 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.5:0.269 1:1 | 0.588 | 0 | 0 | 3,3 | 15/176 | VelPerpendicular | Box/Rig | -1 | 4.17 | Y | 2/0/0.3 | L | #000000@0>#e64242@1 | const 0 | +SMOOTHSEQUENCE_Size
HumanoidRootPart/Spinning (Do not lock to part)/Spinning2[2]/Attachment | slash | 16445026823 | - | -1/0/5 | 0.306 | 0:7.81 0.26:9.57 0.548:16.9 0.703:20.6 0.842:22.4 1:23 (20kp) | 0:1 0.499:0 1:1 | 0.588 | 0 | 0 | 10,2 | 15/176 | VelPerpendicular | Box/Rig | 0 | 29.2 | Y | 2/0/0.3 | L | #e60000@0>#e65151@0.457>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Arm | ParticleEmitter | 11509655546 | 8x8 OneShot 0.979fps | -3/0/3 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Arm | ParticleEmitter | 1525327413 | - | -3/0.001/0 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0.276 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | -1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Arm | ParticleEmitter | 1525327413 | - | -3/0/15 | 2.04 | 0:1.4 1:2.69 | 0:1 0.499:0.822 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | -
Left Arm | ParticleEmitter | 80148017388712 | - | -3/0/50 | 2.04 | const 1 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Arm | ParticleEmitter | 16056965573 | 4x4 Loop 29.4fps | -3/0/50 | 1.02 | const 0.5 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Leg | ParticleEmitter | 1525327413 | - | -3/0/15 | 2.04 | 0:1.4 1:2.69 | 0:1 0.499:0.822 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | -
Left Leg | ParticleEmitter | 11509655546 | 8x8 OneShot 0.979fps | -3/0/3 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Leg | ParticleEmitter | 1525327413 | - | -3/0.001/0 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0.276 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | -1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Leg | ParticleEmitter | 80148017388712 | - | -3/0/50 | 2.04 | const 1 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Left Leg | ParticleEmitter | 16056965573 | 4x4 Loop 29.4fps | -3/0/50 | 1.02 | const 0.5 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Arm | ParticleEmitter | 1525327413 | - | -3/0/15 | 2.04 | 0:1.4 1:2.69 | 0:1 0.499:0.822 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | -
Right Arm | ParticleEmitter | 11509655546 | 8x8 OneShot 0.979fps | -3/0/3 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Arm | ParticleEmitter | 1525327413 | - | -3/0.001/0 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0.276 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | -1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Arm | ParticleEmitter | 80148017388712 | - | -3/0/50 | 2.04 | const 1 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Arm | ParticleEmitter | 16056965573 | 4x4 Loop 29.4fps | -3/0/50 | 1.02 | const 0.5 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Leg | ParticleEmitter | 11509655546 | 8x8 OneShot 0.979fps | -3/0/3 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Leg | ParticleEmitter | 1525327413 | - | -3/0/15 | 2.04 | 0:1.4 1:2.69 | 0:1 0.499:0.822 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 1 | 2.5 | Y | -/-/0 | L | #e65151@0>#e60000@1 | const 0 | -
Right Leg | ParticleEmitter | 1525327413 | - | -3/0.001/0 | 2.04 | 0:0 0.26:0.306 0.548:1.57 0.703:2.23 0.842:2.54 1:2.64 (20kp) | 0:1 0.48:0.276 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | -1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Leg | ParticleEmitter | 80148017388712 | - | -3/0/50 | 2.04 | const 1 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Right Leg | ParticleEmitter | 16056965573 | 4x4 Loop 29.4fps | -3/0/50 | 1.02 | const 0.5 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Torso | ParticleEmitter | 1525327413 | - | -3/0.001/0 | 2.04 | 0:0 1:7.54 | 0:1 0.48:0.276 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | -1 | 2.5 | Y | -/-/- | L | #e65151@0>#e60e0e@0.384>#e60000@1 | const 0 | -
Torso | ParticleEmitter | 11509655546 | 8x8 OneShot 0.979fps | -3/0/3 | 2.04 | 0:0 1:3.63 | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 4.17 | Y | -/-/- | L | #e65151@0>#e60e0e@0.384>#e60000@1 | const 0 | -
Torso | ParticleEmitter | 80148017388712 | - | -3/0/50 | 2.04 | const 1 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60e0e@0.384>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Torso | ParticleEmitter | 16056965573 | 4x4 Loop 29.4fps | -3/0/50 | 1.02 | const 0.5 | 0:1 0.5:0.519 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 8.34 | Y | -/-/- | L | #e65151@0>#e60e0e@0.384>#e60000@1 | const 0 | +SMOOTHSEQUENCE_Size
Torso/Attachment | ParticleEmitter | 16924860127 | 4x4 OneShot 0.979fps | -3/0/1 | 2.04 | 0:0 1:3.63 | 0:1 0.48:0 1:1 | 0.001 | 0 | 0 | 0 | 100..10000/0 | FC | Box/Top | 0 | 8.34 | Y | -/-/- | L | #e65151@0>#e60000@1 | const 0 | -

## Lights
- `HumanoidRootPart/Floor/light/PointLight` [PointLight] brightness=5 range=60 color=[0.5961, 0, 0] enabled=True

## Meshes
- 1x SpecialMesh mesh=(builtin) tex=-

## Sounds
- `HumanoidRootPart/Main[1]/Attachment[1]/ExplosionSFX` id=111838885730334 vol=1.2 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[1]/Attachment[2]/ExplosionSFX` id=111838885730334 vol=0 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[1]/Attachment[3]/ExplosionSFX` id=111838885730334 vol=0 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[1]/Attachment[4]/ExplosionSFX` id=111838885730334 vol=1.2 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[2]/Attachment[1]/ExplosionSFX` id=111838885730334 vol=1.2 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[2]/Attachment[2]/ExplosionSFX` id=111838885730334 vol=0 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[2]/Attachment[3]/ExplosionSFX` id=111838885730334 vol=1.2 speed=0.979 looped=False playing=False
- `HumanoidRootPart/Main[2]/Attachment[4]/ExplosionSFX` id=111838885730334 vol=0 speed=0.979 looped=False playing=False

## Scripts
- `HumanoidRootPart/Main[1]/Attachment[1]/emitscript` [Script] srcLen=402 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/80_*.lua)
- `HumanoidRootPart/Main[1]/Attachment[2]/emitscript` [Script] srcLen=403 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/89_*.lua)
- `HumanoidRootPart/Main[1]/Attachment[3]/emitscript` [Script] srcLen=402 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/95_*.lua)
- `HumanoidRootPart/Main[1]/Attachment[4]/emitscript` [Script] srcLen=404 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/102_*.lua)
- `HumanoidRootPart/Main[1]/MoveScript` [Script] srcLen=764 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/110_*.lua)
- `HumanoidRootPart/Spinning (Do not lock to part)/Script` [Script] srcLen=168 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/123_*.lua)
- `HumanoidRootPart/Main[2]/Attachment[1]/emitscript` [Script] srcLen=402 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/204_*.lua)
- `HumanoidRootPart/Main[2]/Attachment[2]/emitscript` [Script] srcLen=402 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/212_*.lua)
- `HumanoidRootPart/Main[2]/Attachment[3]/emitscript` [Script] srcLen=403 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/218_*.lua)
- `HumanoidRootPart/Main[2]/Attachment[4]/emitscript` [Script] srcLen=404 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/225_*.lua)
- `HumanoidRootPart/Main[2]/MoveScript` [Script] srcLen=754 enabled=True runContext=Client (source in lab:dumps/scripts/Carnage/234_*.lua)

## Animations
- `AnimSaves/Flying_Idle` [KeyframeSequence] {'AuthoredHipHeight': 2, 'Loop': True, 'Priority': 'Action'} markers=[]

## Texture census
- 1525327413: 10 emitters, flipbook ['None']
- 16503813045: 10 emitters, flipbook ['Grid8x8']
- 13743483729: 8 emitters, flipbook ['Grid4x4']
- 13778319879: 8 emitters, flipbook ['Grid4x4']
- 12363816474: 6 emitters, flipbook ['None']
- 122460061985642: 6 emitters, flipbook ['None']
- 11509655546: 5 emitters, flipbook ['Grid8x8']
- 80148017388712: 5 emitters, flipbook ['None']
- 16056965573: 5 emitters, flipbook ['Grid4x4']
- 13805841956: 5 emitters, flipbook ['Grid4x4']
- 12104767407: 5 emitters, flipbook ['None']
- 16445026823: 5 emitters, flipbook ['None']
- 11866455263: 4 emitters, flipbook ['Grid2x2', 'Grid4x4']
- 100960282393192: 4 emitters, flipbook ['Grid8x8']
- 12505327959: 4 emitters, flipbook ['None']
- 80036442129265: 4 emitters, flipbook ['None']
- 17387207972: 4 emitters, flipbook ['Grid4x4']
- 12683695494: 4 emitters, flipbook ['Grid8x8']
- 13387960381: 4 emitters, flipbook ['None']
- 18446116252: 3 emitters, flipbook ['None']
- 95846181604091: 3 emitters, flipbook ['Grid4x4']
- 14054628491: 3 emitters, flipbook ['None']
- 7246982406: 3 emitters, flipbook ['None']
- 2545904564: 3 emitters, flipbook ['None']
- 17006181290: 2 emitters, flipbook ['Grid4x4']
- 15265621725: 2 emitters, flipbook ['None']
- 14707966237: 2 emitters, flipbook ['Grid4x4']
- 121116689038631: 2 emitters, flipbook ['None']
- 7216852031: 2 emitters, flipbook ['None']
- 9841261433: 2 emitters, flipbook ['None']
- 8315453693: 2 emitters, flipbook ['None']
- 120294091769496: 2 emitters, flipbook ['None']
- 127726094452201: 2 emitters, flipbook ['None']
- 11841348746: 2 emitters, flipbook ['Grid4x4']
- 70839898904816: 2 emitters, flipbook ['Grid4x4']
- 14049414463: 2 emitters, flipbook ['None']
- 11597664950: 2 emitters, flipbook ['Grid4x4']
- 6673021984: 2 emitters, flipbook ['None']
- 124284659328694: 2 emitters, flipbook ['Grid4x4', 'None']
- 18446116513: 2 emitters, flipbook ['None']
- 16924860127: 1 emitters, flipbook ['Grid4x4']
- 110017652984281: 1 emitters, flipbook ['Grid4x4']
- 12906276200: 1 emitters, flipbook ['Grid2x2']
- 14709236536: 1 emitters, flipbook ['Grid4x4']
- 136058563164321: 1 emitters, flipbook ['None']
- 127583435334430: 1 emitters, flipbook ['None']
- 14066311352: 1 emitters, flipbook ['Grid4x4']
- 125115541693480: 1 emitters, flipbook ['None']
- 115742930526861: 1 emitters, flipbook ['None']
- 18452666305: 1 emitters, flipbook ['None']
- 15433074325: 1 emitters, flipbook ['Grid2x2']
- 110554097121962: 1 emitters, flipbook ['None']
- 124890832590567: 1 emitters, flipbook ['None']
- 13580376896: 1 emitters, flipbook ['None']
- 94164791402319: 1 emitters, flipbook ['None']
- 129686026550546: 1 emitters, flipbook ['None']
- 109653213665203: 1 emitters, flipbook ['None']
- 102806243653116: 1 emitters, flipbook ['None']