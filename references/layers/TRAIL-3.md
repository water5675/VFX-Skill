# Layers: Trail Pack/Part[2]
emitters=2 beams=0 trails=2 lights=0 meshes=0 sounds=0 scripts=1 anims=0
emitters Enabled=true: 2/2; beams enabled 0/0; trails enabled 2/2

## Carriers (parts/attachments that hold layers)
- `Attachment[4]` [Attachment] localPos=(0.262,0,0) rot=identity worldPos=(171,0.5,268) :: ParticleEmitterx2
- `.` [Part] size=[7.166, 1, 2] pos=(171,0.5,268) transp=1 :: Trailx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay 0s: 2 emitters (burst 2, timed-window 0); EmitDuration values {None: 2}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment[4] | Spec1 | 18919902168 | - | 1/0/15 | 0.4..1.5 | 0:0.43±0.43 0.22:0.938±0.275 1:0 | const 0 | 2..5 | 0 | 6 | 90,90 | -360..360/50..100 | FC | Box/Top | 1 | 45 | Y | 20/0/- | - | #d792ff | const 0 | phase=first
Attachment[4] | Spec1 | 18919770734 | 4x4 Loop 16fps | 1/0/10 | 0.9 | 0:1.81±0.43 0.224:2.19±0.275 1:0 | const 0 | 2..5 | 0 | 6 | 90,90 | -360..360/50..100 | FC | Box/Top | 1 | 45 | Y | 20/0/- | - | #ff0000@0>#ff5e00@0.298>#26ff00@0.626>#aa55ff@1 | const 0 | phase=first

## Trails
carrier | name | tex | LE/Br | life | widthScale | min/maxLen | texLen/mode | faceCam | transp | color | En | A0 -> A1
---|---|---|---|---|---|---|---|---|---|---|---|---
. | Trail | 18919601682 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ff0000@0>#ffb300@0.393>#2142ff@0.789>#aa55ff@1 | Y | Attachment -> Attachment
. | Trail | 18919601682 | 0/20 | 1 | 0:1 0.792:0.562 1:0 | 0.1/0 | 1/Stretch | n | const 0 | #ff0000@0>#ffb300@0.421>#1842ff@0.812>#aa55ff@1 | Y | Attachment -> Attachment

## Scripts
- `Script` [Script] srcLen=436 enabled=None runContext=Legacy (source in lab:dumps/scripts/Trail_Pack/58_*.lua)

## Texture census
- 18919902168: 1 emitters, flipbook ['None']
- 18919770734: 1 emitters, flipbook ['Grid4x4']