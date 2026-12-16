# Layers: Lowerish quality vfx/power drop aura
emitters=9 beams=0 trails=0 lights=0 meshes=1 sounds=0 scripts=0 anims=0
emitters Enabled=true: 9/9; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Head` [Part] size=[2, 1, 1] pos=(-118,5.84,461) transp=1 :: ParticleEmitterx2
- `Left Arm` [Part] size=[1, 2, 1] pos=(-118,4.34,462) transp=1 :: ParticleEmitterx1
- `Right Arm` [Part] size=[1, 2, 1] pos=(-118,4.34,459) transp=1 :: ParticleEmitterx1
- `Torso` [Part] size=[2, 2, 1] pos=(-118,4.34,461) transp=1 :: ParticleEmitterx3
- `Left Leg` [Part] size=[1, 2, 1] pos=(-118,2.34,461) transp=1 :: ParticleEmitterx1
- `Right Leg` [Part] size=[1, 2, 1] pos=(-118,2.34,460) transp=1 :: ParticleEmitterx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 9 emitters (burst 9, timed-window 0); EmitDuration values {None: 9}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Head | out | 7451697448 | - | 1/0/2.92 | 0.1 | 0:1 0.521:6.5 1:1 | const 0 | 31 | 0 | 0 | 10,10 | 0/0 | FC | Box/Top | -1 | 33 | Y | -/-/- | L | #82fe0e | const 0 | -
Left Arm | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Left Leg | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Right Arm | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Right Leg | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Torso | ParticleEmitter | 7387058218 | - | 1/0/2.71 | 0.4 | const 4 | const 0 | 2 | 0 | 0 | 40,40 | 0/0 | VelPerpendicular | Box/Top | 0 | 90 | Y | -/-/- | L | #ffff7f@0>#eaff70@0.156>#75ff18@0.817>#55ff00@1 | const 0 | -
Torso | in  | 7451746284 | - | 1/0/1 | 3 | const 0.9 | const 0 | 0.1 | 0 | 0 | 200,3 | 0/0 | FC | Box/Top | -1 | 300 | Y | -/-/- | L | #3bff05 | const 0 | -
Torso | out | 7451697448 | - | 1/0/2.92 | 0.1 | 0:1 0.521:6.5 1:1 | const 0 | 31 | 0 | 0 | 10,10 | 0/0 | FC | Box/Top | -1 | 33 | Y | -/-/- | L | #82fe0e | const 0 | -

## Meshes
- 1x SpecialMesh mesh=(builtin) tex=-

## Texture census
- 7451746284: 6 emitters, flipbook ['None']
- 7451697448: 2 emitters, flipbook ['None']
- 7387058218: 1 emitters, flipbook ['None']