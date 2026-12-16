# Layers: Orb
emitters=19 beams=2 trails=0 lights=1 meshes=0 sounds=0 scripts=0 anims=0
emitters Enabled=true: 19/19; beams enabled 2/2; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `.` [Part] size=[6.942, 6.942, 6.942] pos=(20,3.47,-6) transp=1 :: ParticleEmitterx1, PointLightx1
- `Attachment` [Attachment] localPos=(0,0,0) rot=identity worldPos=(20,3.47,-6) :: ParticleEmitterx18
- `Attachment/beam` [Attachment] localPos=(0,0,0) rot=identity worldPos=(20,3.47,-6) :: Beamx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 15 emitters (burst 15, timed-window 0); EmitDuration values {None: 15}
- delay 0s: 4 emitters (burst 4, timed-window 0); EmitDuration values {None: 4}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
. | square | 96084176893980 | - | 1/0/10 | 2 | 0:1 1:0 | 0:1 0.5:0 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Sphere/Surf/Out/Top | 0.5 | 15 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | Circle1 | 16877853821 | 4x4 OneShot 1fps | 1/0/30 | 1 | 0:0 1:3.99 | 0:1 0.501:0 1:1 | 0.0007 | 0 | 0 | 0 | -360..360/-20..20 | FC | Box/Top | 0 | 5 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | Dark | 448862775 | - | -1/0/0.3 | 3 | const 6.19 | 0:1 0.501:0 1:1 | 0.0014 | 0 | 0 | 0 | 0..360/100..125 | FC | Box/Top | -0.001 | 3 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | Dark | 7216852031 | - | -10/0/0.3 | 1.01 | 0:0 0.206:1.46 0.394:2.39 0.692:4.85 0.902:7.35 1:9.02 1:8.97 (12kp) | 0:1 0.248:0.419 0.435:0.0625 0.5:0 0.622:0.25 0.801:0.706 1:1 (20kp) | 0.0118 | 0 | 0 | 0.55,-0.55 | -1000..1000/0 | FC | Box/Top | -0.002 | 10 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | Glare | 3052949762 | - | 1/0/20 | 0.75 | const 7.12 | 0:1 0.499:0.494 1:1 | 0.0003 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 1 | 3 | Y | -/-/- | L | #5555ff | 0:0 0.499:-0.0186±0.596 1:0 | -
Attachment | Images/Hit 1 | 74960425684733 | 4x4 OneShot 1fps | 1/0/1 | 2 | const 4.34 | 0:1 0.198:0.0062 0.798:0 1:1 | 0.0003 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0 | 1 | Y | -/-/- | L | #b4a1ff | const 0 | -
Attachment | Lines | 12713358087 | - | 1/0/2 | 0.5 | 0:3.76 1:6.5 | 0:1 0.3:0 1:1 | 0.0003 | 0 | 0 | 180,180 | 0..360/400..600 | VelPerpendicular | Disc/Volu/Out/p0/Top | 2 | 5 | Y | -/-/- | L | #767aad | const 0 | -
Attachment | Sigil1 | 92606481798283 | - | 1/0/10 | 1 | const 4.56 | 0:1 0.501:0 1:1 | 0.0008 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0.001 | 2 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | Slash | 12713358087 | - | 1/0/1 | 2 | 0:4.67 1:0 | 0:1 0.147:0.846 0.432:0.028 0.5:0 0.578:0.0372 0.81:0.726 1:1 (20kp) | 0.0008 | 0 | 0 | -360,360 | -360..360/90 | VelPerpendicular | Box/Top | 0 | 15 | Y | 0/0/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | +SMOOTHSEQUENCE_Size+SMOOTHSEQUENCE_Transparency
Attachment | SurfaceSlash | 12713358087 | - | 1/0/1 | 2 | const 4.12 | 0:1 0.147:0.846 0.432:0.028 0.5:0 0.578:0.0372 0.81:0.726 1:1 (20kp) | 0.0008 | 0 | 0 | -360,360 | -360..360/90 | VelPerpendicular | Box/Top | 0 | 15 | Y | 0/0/- | L | #767aad | const 0 | +SMOOTHSEQUENCE_Size+SMOOTHSEQUENCE_Transparency
Attachment | chromaticfloor | 71933679055307 | 4x4 OneShot 1fps | 1/0/2 | 1 | 0:0 1:9.33 | 0:1 0.501:0 1:1 | 0.0013 | 0 | 0 | 0 | -360..360/-10..10 | FC | Box/Top | 0.001 | 10 | Y | -/-/- | L | #af46ff@0>#5a46c5@0.408>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | debris | 92467723442550 | - | 1/0/10 | 2 | 0:0 0.224:1.21 0.392:2.02 0.616:2.88 0.784:3.3 1:3.5 (19kp) | 0:1 0.147:0.846 0.432:0.028 0.5:0 0.578:0.0372 0.81:0.726 1:1 (20kp) | 0.0008 | 0 | 0 | -1000,1000 | -1000..1000/0 | FC | Box/Top | 0.008 | 5 | Y | 0/0/- | L | #af46ff@0>#5a46c5@0.408>#8c72ff@0.848>#68378d@1 | const 0 | +_vfxEditorGraphSize+SMOOTHSEQUENCE_Transparency+SMOOTHSEQUENCE_Size
Attachment | dotsB | 18539291909 | - | 1/0/20 | 1 | 0:0 0.525:4.06 0.635:4.57 0.744:5.52 0.874:6.35 1:6.75 | 0:1 0.5:0 1:1 | 0.0253 | 0 | 0 | 0.1,0 | -1000..1000/0 | FC | Disc/Volu/Out/Bot | 2 | 4 | Y | -/-/- | L | #af46ff@0>#5a46c5@0.408>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | hlow | 528256032 | - | -1.5/0/10 | 2 | 0:0 1:9.72 | 0:1 0.299:0.794 0.46:0.703 0.5:0.7 0.578:0.711 0.81:0.918 1:1 (20kp) | 0.0008 | 0 | 0 | -1000,1000 | -1000..1000/0 | FC | Box/Top | -0.02 | 3 | Y | 0/0/- | L | #af46ff@0>#5a46c5@0.408>#8c72ff@0.848>#68378d@1 | const 0 | +SMOOTHSEQUENCE_Size+SMOOTHSEQUENCE_Transparency
Attachment | lines | 112778012978199 | - | 1/0/1 | 0.5..0.8 | 0:0 1:8.35 | 0:1 0.53:0 1:1 | 0.992 | 0 | 0 | 100,100 | -1000..1000/0 | VelPerpendicular | Box/Top | 0.3 | 9 | Y | -/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | const 0 | -
Attachment | ray | 14128173698 | - | 1/0/5 | 3..5 | 0:9.9±6.37 0.205:8.49±6.15 0.407:6±5.64 0.719:2.5±3.75 0.901:1.72±2.48 1:0 (12kp) | 0:1 0.499:0.773±0.114 1:1 | 0.0124 | 0 | 0 | 180,180 | 0/-40..40 | FC | Box/Top | 0.01 | 14 | Y | 3/-/- | L | #af46ff@0>#4f4795@0.289>#8c72ff@0.848>#68378d@1 | 0:-0.1 0.2:0.0352 0.4:0.29 0.6:0.613 0.8:0.824 1:0.9 (11kp) | _v=[0.35, 0.4],AuraInstance=1
Attachment | sigil2 | 113974948433764 | - | 1/0/10 | 1 | const 1.17 | 0:1 0.501:0 1:1 | 0.0002 | 0 | 0 | 0 | 0/0 | FC | Box/Top | 0.002 | 2 | Y | -/-/- | L | #5555ff | const 0 | -
Attachment | square | 108130357346045 | 4x4 OneShot 1.1fps | 1/0/1 | 0.578 | const 1.16 | 0:1 0.5:0 1:1 | 0.0003 | 0 | 0 | 0 | 40/10 | FC | Box/Top | 0.01 | 8 | Y | -/-/- | L | #7575ff | const 0 | -
Attachment | wavering | 13712002536 | 4x4 OneShot 20fps | 1/0/10 | 0.5..0.7 | 0:0 1:9.63 | 0:1 0.499:0 1:1 | 0.0034 | 0 | 1 | -1000,1000 | -1000..1000/-20..20 | VelPerpendicular | Box/Top | 8.01 | 10 | Y | -/-/- | L | #af46ff@0>#5a46c5@0.408>#8c72ff@0.848>#68378d@1 | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
Attachment/beam | Beam | 125680257066785 | 1/100 | 1.16>5.78 | 0/0 | 10 | 0.2/Stretch/0.1 | Y | 0:1 0.204:0.769 0.493:0 0.739:0.812 1:1 | #5555ff@0>#5b5aff@0.267>#aa55ff@0.682>#aa00ff@1 | Y | beam -> Attachment | -
Attachment/beam | EnergyWall | 1078637959 | 1/10 | 0>5.78 | 0/0 | 10 | 1/Stretch/0.4 | Y | 0:1 0.204:0.769 0.493:0 0.739:0.812 1:1 | #5555ff@0>#5b5aff@0.267>#aa55ff@0.682>#aa00ff@1 | Y | beam -> Attachment | -

## Lights
- `PointLight` [PointLight] brightness=1 range=10 color=[0.3333, 0.3333, 1] enabled=True

## Texture census
- 12713358087: 3 emitters, flipbook ['None']
- 96084176893980: 1 emitters, flipbook ['None']
- 16877853821: 1 emitters, flipbook ['Grid4x4']
- 448862775: 1 emitters, flipbook ['None']
- 7216852031: 1 emitters, flipbook ['None']
- 3052949762: 1 emitters, flipbook ['None']
- 74960425684733: 1 emitters, flipbook ['Grid4x4']
- 92606481798283: 1 emitters, flipbook ['None']
- 71933679055307: 1 emitters, flipbook ['Grid4x4']
- 112778012978199: 1 emitters, flipbook ['None']
- 14128173698: 1 emitters, flipbook ['None']
- 113974948433764: 1 emitters, flipbook ['None']
- 108130357346045: 1 emitters, flipbook ['Grid4x4']
- 18539291909: 1 emitters, flipbook ['None']
- 92467723442550: 1 emitters, flipbook ['None']
- 528256032: 1 emitters, flipbook ['None']
- 13712002536: 1 emitters, flipbook ['Grid4x4']