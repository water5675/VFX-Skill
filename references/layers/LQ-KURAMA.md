# Layers: Lowerish quality vfx/Aura Kurama
emitters=17 beams=6 trails=0 lights=2 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 17/17; beams enabled 6/6; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment2` [Attachment] localPos=(0,-2.16,0) rot=identity worldPos=(-140,2.19,472) :: ParticleEmitterx8
- `HumanoidRootPart/Attachment1` [Attachment] localPos=(0,-3.25,0) rot=identity worldPos=(-140,1.1,472) :: ParticleEmitterx3, PointLightx2
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-140,4.35,472) transp=1 :: ParticleEmitterx6, Beamx6

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}
- delay 0s: 10 emitters (burst 9, timed-window 1); EmitDuration values {None: 6, 1: 1, 0: 3}
- delay 0.4s: 1 emitters (burst 0, timed-window 1); EmitDuration values {2: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Lightning | 16034579669 | 4x4 OneShot 16fps rnd | 0/0/15 | 0.1..0.3 | const 12.3 | const 0 | 0.0018 | 0 | 9 | 65,65 | -360..360/-5..5 | VelParallel | Box/Fro | -1 | 15 | Y | 3/0/- | L | #ff393c | 0:0.3±0.338 1:0.3±0.338 | -
HumanoidRootPart | Lightning 4 | 95424096298889 | 4x4 OneShot 32fps | -3/0/15 | 0.1..0.3 | const 5.28 | const 0 | 0.0317 | 0 | 5 | -360,360 | -360..360/0 | VelParallel | Box/Top | 1 | 4 | Y | 1/0/- | - | #ff393c | 0:0 1:-0.113±0.637 | -
HumanoidRootPart | Lightning Emit 1 | 16021249467 | 4x4 OneShot 1fps | 0/0/15 | 0.1..0.3 | 0:0 0.146:4.59 1:5 | const 0.3 | 15..360 | (0,1000,0) | 160 | 0,360 | 180/0 | FCWorldUp | Box/Rig | 0 | 20 | Y | 1/-/- | L | #000000 | 0:0 0.318:1 1:1 | -
HumanoidRootPart | Lightning33 | 17061859426 | 4x4 Loop 30fps | 0/0/15 | 0.1..0.3 | 0:4.95±0.291 0.2:5.86±0.291 0.4:6.44±0.291 0.6:6.84±0.291 0.8:7.12±0.291 1:7.28±0.291 (11kp) | const 0 | 0.0006 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | -1 | 3 | Y | 5/0/- | L | #984eff@0>#a346e4@0.474>#fa040d@0.618>#ff0000@1 | const 0 | -
HumanoidRootPart | ParticleEmitter | 17061926066 | - | 0/0/16 | 0.1..0.2 | 0:1.44 0.196:0.488 0.378:0 0.381:4.23 0.431:7.87 0.48:2.36 0.672:1.3 1:0 (20kp) | const 0 | 21.6..518 | (0,1440,0) | 160 | 0,360 | 0/0 | VelParallel | Box/Rig | 0.1 | 25 | Y | 0/0/0 | - | #842cff@0>#fe393e@0.362>#ff393c@1 | 0:0 0.151:-1.2 0.276:1.84 0.333:-0.188 0.564:-0.9 0.782:1.31 1:0 (19kp) | -
HumanoidRootPart | slash2 | 15640022727 | 4x4 OneShot 1fps | 0.3/0.5/25 | 0.2..0.3 | 0:3.42 1:5.28 | const 0 | 0.0002 | 0 | 0 | 360,360 | -360..360/0 | VelParallel | Box/Top | 0 | 15 | Y | -/-/- | - | #561dff@0>#ff272b@1 | const 0 | -
HumanoidRootPart/Attachment1 | Circle | 14687560696 | 4x4 OneShot 5.94fps | -1/0/25 | 0.5..1 | 0:0 0.2:5.62 0.4:8.65 0.7:11.9 0.9:13.1 1:13.3 1:13.3 (12kp) | const 0 | 0.901 | (0,10.8,0) | 0 | 0 | -360..360/100..360 | VelPerpendicular | Box/Top | 0.4 | 10 | Y | 5/0/0 | - | #845eff@0>#683adc@0.189>#02020d@0.445>#000000@1 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment1 | Circle | 14687560696 | 4x4 OneShot 5.94fps | -1/0/15 | 0.5..1 | 0:0 0.2:8.78 0.4:13.5 0.7:18.5 0.9:20.4 1:20.7 1:20.7 (12kp) | const 0 | 1.41 | (0,16.9,0) | 0 | 0 | -360..360/100..360 | VelPerpendicular | Box/Top | 0.3 | 10 | Y | 5/0/0 | - | #845eff@0>#683adc@0.189>#02020d@0.445>#000000@1 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment1 | dots | 10205180639 | - | 1/0/25 | 0.1..0.5 | 0:0 0.4:1.02±1.02 1:0 | 0:1 0.321:0 0.606:0 1:1 | 10.2..30.7 | (0,50.2,0) | 4 | 90,90 | 0/-400..400 | FC | Box/Surf/Out/Top | 1 | 25 | Y | 5/0/- | - | #712fff@0>#ff0000@0.24>#090000@0.317>#000000@1 | const 0 | -
HumanoidRootPart/Attachment2 | FLAME SHARDS 22 | 11517935503 | 4x4 OneShot 1fps | 0/0/25 | 0.2..0.8 | 0:0.949 0.389:1.88±1.04 1:2.72 | 0:1 0.0798:0.387 0.236:0.196 0.687:0.179 0.899:0.571 1:1 | 17.2..63.3 | (0,200,0) | 15 | 100,100 | -180..180/0 | FC | Box/Volu/Inw/Top | -2 | 25 | Y | 25/0/- | - | #6d2aff | 0:0 1:0±1.16 | -
HumanoidRootPart/Attachment2 | Flame | 16009847884 | - | -1/0/50 | 0.1..0.7 | 0:0 0.21:3.35 0.48:0 0.67:0.882 1:0 | const 0 | 123 | (0,295,0) | 25 | 100,100 | 0/0 | FC | Box/Fro | 1 | 25 | Y | 20/0/- | L | #7e34ff@0>#fd2027@0.524>#ff2024@1 | 0:-3 0.12:1.57 0.38:1.8 0.54:-1.6 0.8:-2.6 1:3 (8kp) | -
HumanoidRootPart/Attachment2 | Flame | 16850891267 | 4x4 OneShot 1fps | 1/0/25 | 0.3..0.6 | 0:0±0.748 0.2:1.52±0.748 0.4:1.9±0.748 0.6:2.06±0.748 0.8:2.15±0.748 1:2.25±0.748 (11kp) | 0:1 0.217:0 0.736:0.137 1:1 | 30.7 | (0,73.7,0) | 15 | 100,100 | -90/0 | VelParallel | Box/Top | -1.2 | 25 | Y | 2/0/1 | L | #ff2024 | const 0 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | -1/0/15 | 1..2 | 0:1.99 1:12.5 | 0:0 1:0.579 | 0.199 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | 0.1 | 4 | Y | -/-/- | L | #8e72ff@0>#8d3cf0@0.356>#eb0b2a@0.531>#ff0000@1 | 0:-0.578 1:0.54 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | -1/0/15 | 1..2 | 0:1.99 1:15 | 0:0 1:0.579 | 0.199 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | 0.1 | 4 | Y | -/-/- | L | #8e72ff@0>#8d3cf0@0.356>#eb0b2a@0.531>#ff0000@1 | 0:0.168 1:0.54 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | 0/0/5 | 1..2 | 0:2.39 1:18 | 0:0 1:0.579 | 0.239 | 0 | 0 | 0 | 90/0 | VelParallel | Box/Top | -1 | 4 | Y | -/-/- | L | #000000 | 0:0.168 1:0.54 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 15828867903 | 4x4 OneShot 1fps | 0/0/5 | 1..2 | 0:2.39 1:15 | 0:0 1:0.579 | 0.239 | 0 | 0 | 0 | -90/0 | VelParallel | Box/Top | -1 | 4 | Y | -/-/- | L | #000000 | 0:-0.578 1:0.54 | -
HumanoidRootPart/Attachment2 | Aura2 | 16860267787 | 4x4 OneShot 1fps | -5/0/25 | 0.2..0.4 | 0:0 0.138:1.16 0.752:2.21±0.961 1:0 | 0:1 0.227:0.135 0.59:0 0.907:0.241 1:1 | 6.44..38.7 | (0,201,0) | 9 | 120,120 | -95/0 | VelParallel | Box/Top | -1 | 100 | Y | 1/0.4/2 | - | #8826ff@0>#8e26f4@0.561>#ff2024@0.803>#ff2024@1 | 0:0.5 1:-0.0492±0.885 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam1 | 18952237905 | 0/5 | 6.14>0 | 2.87/-3.69 | 100 | 0.5/Stretch/0.5 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment4 | -
HumanoidRootPart | Beam2 | 18952237905 | 0/5 | 3.28>0 | -2.05/-6.14 | 100 | 0.5/Stretch/0.5 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment5 | -
HumanoidRootPart | Beam3 | 18952237905 | 0/5 | 6.14>0 | 0.41/0 | 100 | 1/Stretch/2 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment6 | -
HumanoidRootPart | Beam4 | 18952237905 | 0/5 | 4.1>0 | 1.23/-3.28 | 100 | 1/Stretch/1 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment7 | -
HumanoidRootPart | Beam5 | 18952237905 | 0/5 | 4.51>0 | 1.23/-2.05 | 100 | 1/Stretch/2 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment8 | -
HumanoidRootPart | Beam6 | 18952237905 | 0/5 | 4.51>0 | 0.41/0 | 100 | 1/Stretch/1 | Y | 0:1 0.092:1 0.15:0 0.227:0 0.267:0 1:0 | #4f14ff@0>#691ae2@0.403>#e73456@0.524>#ff393c@1 | Y | Attachment3 -> Attachment9 | -

## Lights
- `HumanoidRootPart/Attachment1/PointLight[1]` [PointLight] brightness=5 range=12 color=[0.7373, 0.2784, 1] enabled=True
- `HumanoidRootPart/Attachment1/PointLight[2]` [PointLight] brightness=1 range=15 color=[1, 0, 0] enabled=True

## Meshes
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071119 tex=-

## Texture census
- 15828867903: 4 emitters, flipbook ['Grid4x4']
- 14687560696: 2 emitters, flipbook ['Grid4x4']
- 16860267787: 1 emitters, flipbook ['Grid4x4']
- 11517935503: 1 emitters, flipbook ['Grid4x4']
- 16009847884: 1 emitters, flipbook ['None']
- 16850891267: 1 emitters, flipbook ['Grid4x4']
- 10205180639: 1 emitters, flipbook ['None']
- 17061859426: 1 emitters, flipbook ['Grid4x4']
- 16021249467: 1 emitters, flipbook ['Grid4x4']
- 95424096298889: 1 emitters, flipbook ['Grid4x4']
- 16034579669: 1 emitters, flipbook ['Grid4x4']
- 17061926066: 1 emitters, flipbook ['None']
- 15640022727: 1 emitters, flipbook ['Grid4x4']