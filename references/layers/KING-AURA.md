# Layers: KING
emitters=56 beams=0 trails=0 lights=0 meshes=3 sounds=0 scripts=1 anims=2
emitters Enabled=true: 56/56; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Head` [Part] size=[2, 1, 1] pos=(90,7.57,-4.5) transp=0 :: ParticleEmitterx6
- `Torso` [Part] size=[2, 2, 1] pos=(90,6.07,-4.5) transp=0 :: ParticleEmitterx6
- `Left Arm` [Part] size=[1, 2, 1] pos=(88.5,6.07,-4.5) transp=0 :: ParticleEmitterx6
- `Right Arm` [Part] size=[1, 2, 1] pos=(91.5,6.07,-4.5) transp=0 :: ParticleEmitterx6
- `Right Leg` [Part] size=[1, 2, 1] pos=(90.5,4.07,-4.5) transp=0 :: ParticleEmitterx6
- `HumanoidRootPart/Chastiefol[2]/Attachment[1]` [Attachment] localPos=(0,0,3.61) rot=identity worldPos=(90,2.47,-3.14) :: ParticleEmitterx2
- `HumanoidRootPart/Chastiefol[2]/Attachment[2]` [Attachment] localPos=(0,0,-5.08) rot=identity worldPos=(90,11.2,-3.14) :: ParticleEmitterx2
- `HumanoidRootPart/Chastiefol[2]` [MeshPart] size=[1.7977, 0.3911, 12.1473] pos=(90,6.07,-3.14) transp=0 :: ParticleEmitterx4
- `HumanoidRootPart/Attachment` [Attachment] localPos=(0,-2.7,0) rot=identity worldPos=(90,3.37,-4.5) :: ParticleEmitterx12
- `Left Leg` [Part] size=[1, 2, 1] pos=(89.5,4.07,-4.5) transp=0 :: ParticleEmitterx6

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 56 emitters (burst 56, timed-window 0); EmitDuration values {None: 56}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Head | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Head | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Head | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Head | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Head | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -
HumanoidRootPart/Attachment | Circle2 | 16877839414 | 4x4 OneShot 1fps | 1/0/12 | 1 | 0:0 0.2:4.06 0.4:8.12 0.7:14.2 0.9:18.3 1:20.3 1:20.3 (12kp) | 0:1 0.505:0.894 1:1 | 0.0139 | 0 | 0 | -5,5 | -360..360/25 | VelPerpendicular | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Circular Smack | 18140248952 | 4x4 OneShot 1fps | 1/0/12 | 1 | 0:0 0.2:5.87 0.4:11.7 0.7:20.5 0.9:26.4 1:29.3 1:29.3 (12kp) | 0:1 0.505:0.894 1:1 | 0.0201 | 0 | 0 | -5,5 | -360..360/25 | VelPerpendicular | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Erica Water Wave Blur 8x8 | 123266658426840 | 8x8 OneShot 1fps | 1/0/5 | 1 | 0:0 0.2:4.82 0.4:9.63 0.7:16.9 0.9:21.7 1:24.1 1:24.1 (12kp) | 0:1 0.505:0.894 1:1 | 0.0165 | 0 | 0 | -5,5 | -360..360/25 | VelPerpendicular | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 1/0/12 | 1 | 0:0 0.2:4.82 0.4:9.63 0.7:16.9 0.9:21.7 1:24.1 1:24.1 (12kp) | 0:1 0.505:0.894 1:1 | 0.0165 | 0 | 0 | -5,5 | -5..5/0 | FCWorldUp | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0.5 | -
HumanoidRootPart/Attachment | New149 | 13367229656 | - | 1/0/5 | 1 | 0:0 0.2:3.67 0.4:6.85 0.7:10.4 0.9:11.6 1:11.7 1:11.7 (12kp) | 0:1 0.501:0.894 1:1 | 0.0171 | 0 | 0 | -25,25 | -360..360/-500..500 | VelPerpendicular | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Peculiar overlay | 117427578305415 | 4x4 OneShot 1fps | 0/0/12 | 1 | 0:0 0.2:3.13 0.4:5.85 0.7:8.89 0.9:9.9 1:10 1:10 (12kp) | 0:1 0.5:0.531 1:1 | 0.0146 | 0 | 0 | -5,5 | 0/0 | VelPerpendicular | Box/Top | 0 | 2 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Rotating Wind Circle | 18281460865 | 4x4 OneShot 1fps | 0/0/12 | 1 | 0:0 0.2:3.13 0.4:5.85 0.7:8.89 0.9:9.9 1:10 1:10 (12kp) | 0:1 0.5:0.531 1:1 | 0.0146 | 0 | 0 | -5,5 | -360..360/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Transparenct Blast 1 | 15846370432 | - | 1/0/12 | 1 | 0:0 0.2:4.06 0.4:8.12 0.7:14.2 0.9:18.3 1:20.3 1:20.3 (12kp) | 0:1 0.505:0.894 1:1 | 0.0139 | 0 | 0 | -5,5 | -360..360/25 | VelPerpendicular | Box/Top | 0 | 12 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | Wavy Glowing Star Shine8x8 | 139843022964858 | 8x8 OneShot 1fps | 0/0/5 | 0.1..0.5 | 0:7.23 0.2:5.78 0.4:4.34 0.7:2.17 0.9:0.723 1:0 1:0 (12kp) | 0:1 0.502:0 1:1 | 0.0044 | 0 | 0 | 0 | -50/0 | VelPerpendicular | Box/Top | 0 | 15 | Y | -/-/- | L | #ffb46a | const 2 | -
HumanoidRootPart/Attachment | Wavy Glowing Star Shine8x8 | 139843022964858 | 8x8 OneShot 1fps | 0/0/5 | 0.1..0.5 | 0:7.23 0.2:5.78 0.4:4.34 0.7:2.17 0.9:0.723 1:0 1:0 (12kp) | 0:1 0.502:0 1:1 | 0.0044 | 0 | 0 | 0 | 50/0 | VelPerpendicular | Box/Top | 0 | 15 | Y | -/-/- | L | #ffb46a | const 2 | -
HumanoidRootPart/Attachment | WindOne | 14621031119 | 4x4 OneShot 1fps | 0/0/5 | 1 | 0:0 0.2:3.67 0.4:6.85 0.7:10.4 0.9:11.6 1:11.7 1:11.7 (12kp) | 0:1 0.501:0.894 1:1 | 0.0171 | 0 | 0 | -12,12 | -360..360/-250..250 | VelPerpendicular | Box/Top | 0 | 5 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Attachment | glowing debris spec | 112386621322440 | 4x4 OneShot 1fps | 0/0/45 | 1 | 0:0 0.2:3.16 0.4:5.9 0.7:8.97 0.9:9.99 1:10.1 1:10.1 (12kp) | 0:1 0.502:0 1:1 | 0.0147 | 0 | 0 | -5,5 | 0/0 | VelPerpendicular | Box/Top | 0 | 6 | Y | -/-/- | L | #ffb46a | const 0 | -
HumanoidRootPart/Chastiefol[2] | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:1.1 0.4:2.05 0.7:3.12 0.9:3.48 1:3.51 1:3.51 (12kp) | 0:1 0.501:0 1:1 | 0.0036 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Bac | 0 | 12 | Y | -/-/- | L | #ffc490 | const 1 | -
HumanoidRootPart/Chastiefol[2] | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.737 0.4:1.38 0.7:2.1 0.9:2.33 1:2.36 1:2.36 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | VelParallel | Box/Bac | 0 | 155 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
HumanoidRootPart/Chastiefol[2] | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:1.16 0.2:0.929 0.4:0.697 0.7:0.348 0.9:0.116 1:0 1:0 (12kp) | const 0 | 6.18..12.4 | (0,15.3,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 25 | Y | -/-/- | L | #ffc490 | const 0 | -
HumanoidRootPart/Chastiefol[2] | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 3.49 | 0:1 0.501:0 1:1 | 0.0006 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
HumanoidRootPart/Chastiefol[2]/Attachment[1] | Bright Gleaming Star | 73245886600206 | - | 0/0/15 | 0.2 | 0:1.21 0.2:0.971 0.4:0.728 0.7:0.364 0.9:0.121 1:0 1:0 (12kp) | const 0 | 0.0006 | 0 | 0 | 0 | 25/0 | FC | Box/Top | 2 | 12 | Y | -/-/- | L | #ffb078 | const 1 | -
HumanoidRootPart/Chastiefol[2]/Attachment[1] | Bright Gleaming Star | 73245886600206 | - | 0/0/15 | 0.2 | 0:1.21 0.2:0.971 0.4:0.728 0.7:0.364 0.9:0.121 1:0 1:0 (12kp) | const 0 | 0.0006 | 0 | 0 | 0 | -70/0 | FC | Box/Top | 2 | 12 | Y | -/-/- | L | #ffb078 | const 1 | -
HumanoidRootPart/Chastiefol[2]/Attachment[2] | Bright Gleaming Star | 73245886600206 | - | 0/0/15 | 0.2 | 0:1.21 0.2:0.971 0.4:0.728 0.7:0.364 0.9:0.121 1:0 1:0 (12kp) | const 0 | 0.0006 | 0 | 0 | 0 | 25/0 | FC | Box/Top | 2 | 12 | Y | -/-/- | L | #ffb078 | const 1 | -
HumanoidRootPart/Chastiefol[2]/Attachment[2] | Bright Gleaming Star | 73245886600206 | - | 0/0/15 | 0.2 | 0:1.21 0.2:0.971 0.4:0.728 0.7:0.364 0.9:0.121 1:0 1:0 (12kp) | const 0 | 0.0006 | 0 | 0 | 0 | -70/0 | FC | Box/Top | 2 | 12 | Y | -/-/- | L | #ffb078 | const 1 | -
Left Arm | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Arm | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Arm | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Arm | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Left Arm | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Left Arm | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -
Left Leg | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Leg | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Leg | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Left Leg | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Left Leg | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Left Leg | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -
Right Arm | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Arm | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Arm | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Arm | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Right Arm | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Right Arm | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -
Right Leg | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Leg | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Leg | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Right Leg | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Right Leg | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Right Leg | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -
Torso | Cut Smoke | 11799607237 | 8x8 OneShot 1fps | 0/0/15 | 1 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -15..15/0 | FC | Box/Top | 0 | 12 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Torso | Faint Flash Step 8x8 | 85206115924515 | 8x8 OneShot 1fps | 0/0/15 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #ffc490 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Torso | Firm Smoke | 14727016281 | 8x8 OneShot 1fps | 0/0/15 | 0.4..0.7 | 0:0 0.2:0.733 0.4:1.37 0.7:2.08 0.9:2.32 1:2.34 1:2.34 (12kp) | 0:1 0.501:0 1:1 | 0.0024 | 0 | 0 | 0 | -360..360/0 | FC | Box/Top | 0 | 25 | Y | -/-/- | L | #ffb070 | 0:0 0.2:0.04 0.4:0.08 0.7:0.14 0.9:0.18 1:0.2 1:0.2 (12kp) | -
Torso | OffCentered Spec 37 | 15394194008 | - | 0/0/12 | 0.4..1.2 | 0:0.776 0.2:0.621 0.4:0.466 0.7:0.233 0.9:0.0776 1:0 1:0 (12kp) | 0:1 0.501:0 1:1 | 4.13..8.25 | (0,10.2,0) | 5 | -360,360 | -360..360/-250..250 | VelParallel | Box/Top | -2 | 12 | Y | -/-/- | L | #ffc490 | const 0 | -
Torso | Purple Lightning | 13013256540 | 4x4 OneShot 1fps | 0/0/1 | 0.1 | const 2.81 | 0:1 0.501:0 1:1 | 0.0005 | 0 | 0 | -360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | L | #ffc490 | const 0 | -
Torso | Realistic flame dissolve | 135579750139927 | 4x4 OneShot 1fps | 0/0/3 | 0.4..1.2 | const 1.42 | 0:1 0.199:0 1:1 | 8.51..17 | (0,22.3,0) | 12 | -360,360 | 90/-5..5 | VelParallel | Box/Top | -4 | 2 | Y | -/-/- | - | #ffc490 | 0:0 0.2:0.2 0.4:0.4 0.6:0.6 0.8:0.8 1:1 (11kp) | -

## Meshes
- 1x SpecialMesh mesh=7236038907 tex=7236038444
- 1x SpecialMesh mesh=(builtin) tex=-
- 1x MeshPart mesh=93212817190277 tex=-

## Scripts
- `Animation` [Script] srcLen=356 enabled=None runContext=Legacy (source in lab:dumps/scripts/KING/2_*.lua)

## Animations
- `Animation/IdleAnim` [Animation] {'AnimationId': 'rbxassetid://133111601641673'} markers=None
- `Animation/KingIdle` [KeyframeSequence] {'AuthoredHipHeight': 2, 'Loop': True, 'Priority': 'Action'} markers=[]

## Texture census
- 14727016281: 7 emitters, flipbook ['Grid8x8']
- 11799607237: 7 emitters, flipbook ['Grid8x8']
- 85206115924515: 7 emitters, flipbook ['Grid8x8']
- 13013256540: 7 emitters, flipbook ['Grid4x4']
- 15394194008: 7 emitters, flipbook ['None']
- 135579750139927: 6 emitters, flipbook ['Grid4x4']
- 73245886600206: 4 emitters, flipbook ['None']
- 139843022964858: 2 emitters, flipbook ['Grid8x8']
- 18281460865: 1 emitters, flipbook ['Grid4x4']
- 117427578305415: 1 emitters, flipbook ['Grid4x4']
- 112386621322440: 1 emitters, flipbook ['Grid4x4']
- 14621031119: 1 emitters, flipbook ['Grid4x4']
- 13367229656: 1 emitters, flipbook ['None']
- 15846370432: 1 emitters, flipbook ['None']
- 16877839414: 1 emitters, flipbook ['Grid4x4']
- 18140248952: 1 emitters, flipbook ['Grid4x4']
- 123266658426840: 1 emitters, flipbook ['Grid8x8']