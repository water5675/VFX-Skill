# Layers: Lowerish quality vfx/Aura_Binary404
emitters=29 beams=7 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 29/29; beams enabled 7/7; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment7` [Attachment] localPos=(1.03,2.82,4.12) rot=rotated worldPos=(-146,7.16,457) :: ParticleEmitterx1 attrs={'WorldCFrame': [206.3829, 5.8168, -558.9667, -0.3023, -0.9492, 0.0878, 0, 0.0921, 0.9957, -0.9532, 0.301, -0.0279]}
- `HumanoidRootPart/Attachment12` [Attachment] localPos=(-3.98,1.61,-0.228) rot=rotated worldPos=(-142,5.96,452) :: ParticleEmitterx4
- `HumanoidRootPart/Attachment10` [Attachment] localPos=(3.36,0,-2) rot=rotated worldPos=(-140,4.35,459) :: ParticleEmitterx4
- `HumanoidRootPart/Attachment9` [Attachment] localPos=(0,-2.85,0) rot=identity worldPos=(-142,1.49,456) :: ParticleEmitterx16, PointLightx1
- `HumanoidRootPart/Attachment11` [Attachment] localPos=(-3.34,0,-2) rot=rotated worldPos=(-140,4.34,453) :: ParticleEmitterx4
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-142,4.35,456) transp=1 :: Beamx7

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 21 emitters (burst 21, timed-window 0); EmitDuration values {None: 21}
- delay 0s: 7 emitters (burst 7, timed-window 0); EmitDuration values {None: 6, 0: 1}
- delay 0.005s: 1 emitters (burst 1, timed-window 0); EmitDuration values {None: 1}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment10 | ui 1 | 15780623325 | 4x4 OneShot 1fps | 0.3/0/100 | 1 | const 1.21 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0604 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 4 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment10 | ui 1 | 15780797505 | 4x4 OneShot 1fps | 0/0/100 | 1.2 | const 4.03 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0734 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 1 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment10 | ui 1 | 15780768034 | 4x4 OneShot 1fps | 0/0/100 | 1 | const 1.96 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0027 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 2 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment10 | ui 2 | 15780685415 | 4x4 OneShot 1fps | 0.3/0/100 | 1.2 | const 3.62 | 0:1 0:0 0.115:0 0.26:0 0.68:1 0.797:0 1:0 (20kp) | 0.0604 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment11 | ui 1 | 15780768034 | 4x4 OneShot 1fps | 0/0/100 | 1 | const 1.56 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0021 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 2 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment11 | ui 1 | 15780797505 | 4x4 OneShot 1fps | 0/0/100 | 1.2 | const 3.22 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0587 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 1 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment11 | ui 1 | 15780623325 | 4x4 OneShot 1fps | 0.3/0/100 | 1 | const 0.966 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0483 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 4 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment11 | ui 2 | 15780685415 | 4x4 OneShot 1fps | 0.3/0/100 | 1.2 | const 2.9 | 0:1 0:0 0.115:0 0.26:0 0.68:1 0.797:0 1:0 (20kp) | 0.0483 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment12 | ui 1 | 15780768034 | 4x4 OneShot 1fps | 0/0/100 | 1 | const 1.25 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0017 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 2 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment12 | ui 1 | 15780797505 | 4x4 OneShot 1fps | 0/0/100 | 1.2 | const 2.58 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0469 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 1 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment12 | ui 1 | 15780623325 | 4x4 OneShot 1fps | 0.3/0/100 | 1 | const 0.773 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0387 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 4 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment12 | ui 2 | 15780685415 | 4x4 OneShot 1fps | 0.3/0/100 | 1.2 | const 2.32 | 0:1 0:0 0.115:0 0.26:0 0.68:1 0.797:0 1:0 (20kp) | 0.0387 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment7 | ui 1 | 15780623325 | 4x4 OneShot 1fps | 1/0/1 | 1 | const 5.01 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.251 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.2 | 4 | Y | 1/-/- | L | #b3ff62 | const -0.6 | -
HumanoidRootPart/Attachment9 | 1 | 12159555294 | - | 1/0/5 | 0.1..0.2 | 0:0 0.0903:11 0.105:9.4 1:12.4 | 0:0 0.255:0 1:1 | 0.321 | 0 | 0 | 0 | -360..360/-1000..1000 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/0/0 | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | 100 | 10953167939 | - | 0/0/25 | 0.378..1.06 | 0:0.988±0.988 0.204:0.608±0.608 1:0 | const 0 | 5.12..102 | (0,51.2,0) | 18.5 | 120,120 | -360..360/-794..794 | FC | Box/Top | 1.8 | 20 | Y | 10/0/- | - | #6dff4c | const -0.1 | -
HumanoidRootPart/Attachment9 | Dark | 13448020277 | 4x4 OneShot 1fps | -10/0/10 | 0.75 | 0:0.328 0.79:0.7 1:0.328 | const 0 | 6.55..16.4 | (0,16.4,0) | 4 | 120,120 | -360..360/0 | FC | Box/Top | 0.001 | 10 | Y | 1/0/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | Left Number Emission | 15563062131 | 8x8 Loop 24fps | -25/0/100 | 0.5..1 | 0:0.8 0.0536:2.25 0.0636:0 0.105:0 0.372:1.46 0.561:0 0.794:0 1:0 (20kp) | 0:0 1:1 | 40..80 | 0 | 15 | 360,360 | 0/0 | FCWorldUp | Box/Lef | 1 | 15 | Y | -/0/- | - | #87ff2c | 0:0 0.156:0.263 0.218:-0.375 0.384:-0.412 0.526:0.075 0.754:0.15 0.9:-0.45 1:0 (20kp) | -
HumanoidRootPart/Attachment9 | PixelFire | 11847035494 | 4x4 OneShot 32fps | 0.5/0.45/1 | 0.8 | const 1.31 | const 0 | 6.55 | (0,16.4,0) | 0 | 120,120 | -180..-45/0 | FC | Box/Top | 0 | 10 | Y | 2/0/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | Shards | 389222402 | - | 0.2/0/5 | 1..2 | 0:0 0.153:0.092 0.299:0 0.428:0 0.616:0 0.675:1.29 1:0 (20kp) | const 0 | 4.1..65.5 | 0 | 15 | 360,360 | 0/0 | FCWorldUp | Box/Top | -1 | 15 | Y | 27/0/- | - | #000000 | const -1 | -
HumanoidRootPart/Attachment9 | Shards | 389222402 | - | 1/0/5 | 1..2 | 0:0 0.153:0.092 0.299:0 0.428:0 0.616:0 0.675:1.29 1:0 (20kp) | const 0 | 4.1..65.5 | 0 | 15 | 360,360 | 0/0 | FCWorldUp | Box/Top | -1 | 15 | Y | 27/0/- | - | #87ff2c | const -1 | -
HumanoidRootPart/Attachment9 | cubes 2 | 15792631750 | 4x4 Loop 0fps rnd | 0/0/3 | 0.8..3 | 0:0 0.0786:0.234±0.234 0.384:0.195±0.195 0.693:0.013±0.013 1:0 | const 0 | 14.7..76.8 | (0,25.6,0) | 20 | 120,120 | -360..360/0 | FC | Box/Top | 1.2 | 5 | Y | 3/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | cubes 3 | 15583316619 | 4x4 Loop 0fps rnd | 0/0/3 | 0.8..3 | 0:0 0.0786:0.234±0.234 0.384:0.195±0.195 0.693:0.013±0.013 1:0 | const 0 | 14.7..76.8 | (0,25.6,0) | 20 | 120,120 | -360..360/0 | FC | Box/Top | 0.9 | 5 | Y | 3/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | cubes 4 | 15792580728 | 4x4 Loop 0fps rnd | 0/0/5 | 1..3 | 0:0.426±0.164 0.2:0.419±0.164 0.4:0.387±0.164 0.6:0.228±0.164 0.801:0 1:0 (11kp) | const 0 | 14.7..76.8 | (0,25.6,0) | 20 | 120,120 | -360..360/0 | FC | Box/Top | 1.5 | 5 | Y | 7/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | spec 3 | 15699554744 | 4x4 Loop 60fps | 0/0/5 | 0.8..1 | 0:0 0.0786:0.68±0.68 0.384:0.567±0.567 0.693:0.0378±0.0378 1:0 | const 0 | 5.12..102 | (0,25.6,0) | 20 | 120,120 | -360..360/-300..300 | FC | Box/Top | 0 | 25 | Y | 10/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | spec 3 | 15699554744 | 4x4 Loop 60fps | 0/0/5 | 0.8..1 | 0:0 0.0786:0.34±0.34 0.384:0.283±0.283 0.693:0.0189±0.0189 1:0 | const 0 | 2.56..51.2 | (0,25.6,0) | 20 | 120,120 | -360..360/-300..300 | FC | Box/Top | 0 | 50 | Y | 10/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | spec flash | 15576935481 | 4x4 Loop 0fps rnd | 0/0/3 | 0.8..3 | 0:0 0.0786:0.325±0.325 0.384:0.271±0.271 0.693:0.0181±0.0181 1:0 | const 0 | 5.12..51.2 | (0,25.6,0) | 20 | 120,120 | -360..360/0 | FC | Box/Top | 0 | 10 | Y | 7/-/- | - | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | ui 1 | 15780797505 | 4x4 OneShot 1fps | 0/0/100 | 1.2 | const 7.68 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.14 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 1 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | ui 1 | 15780768034 | 4x4 OneShot 1fps | 0.3/0/100 | 1 | const 4.66 | 0:1 0:0 0.115:0 0.604:0 0.645:0 0.723:0 1:0 (20kp) | 0.0064 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 2 | Y | 1/-/- | L | #6dff4c | const 0 | -
HumanoidRootPart/Attachment9 | 1 | 12256570937 | 4x4 OneShot 1fps | 1/0/1 | 0.45 | 0:0 0.2:4.49 0.4:5.66 0.6:6.26 0.8:6.55 1:6.64 (11kp) | 0:0 0.694:0 1:1 | 0.0011 | 0 | 0 | 0 | -360..360/-55..55 | VelPerpendicular | Box/Top | 0 | 3 | Y | 1/0.005/- | L | #6dff4c | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam3 | 17401270878 | 0/4 | 0.5>0.5 | 0/0 | 10 | 4.38/Stretch/5 | n | const 0 | #8eff59 | Y | Attachment1 -> Attachment6 | -
HumanoidRootPart | Beam7 |  | 0/1 | 5>5 | 0/0 | 10 | 1/Stretch/1 | n | const 0 | #000000 | Y | Attachment8 -> Attachment13 | -
HumanoidRootPart | Beam1 | 18981921256 | 0/4 | 1>1 | 0/0 | 10 | 4.38/Stretch/5 | n | const 0 | #71ff2f | Y | Attachment1 -> Attachment6 | -
HumanoidRootPart | Beam5 | 17401278494 | 0/4 | 0.64>0.64 | 0/0 | 10 | 2.88/Stretch/4 | n | const 0 | #71ff2f | Y | Attachment5 -> Attachment4 | -
HumanoidRootPart | Beam4 | 17401278494 | 0/4 | 0.64>0.64 | 0/0 | 10 | 1.5/Stretch/5 | n | const 0 | #71ff2f | Y | Attachment3 -> Attachment2 | -
HumanoidRootPart | Beam6 | 17401270878 | 0/4 | 0.32>0.32 | 0/0 | 10 | 5/Stretch/15 | n | const 0 | #8eff59 | Y | Attachment5 -> Attachment4 | -
HumanoidRootPart | Beam2 | 17401278494 | 0/4 | 1>1 | 0/0 | 10 | 2.88/Stretch/4 | n | const 0 | #71ff2f | Y | Attachment1 -> Attachment6 | -

## Lights
- `HumanoidRootPart/Attachment9/PointLight` [PointLight] brightness=1 range=8 color=[0.3686, 1, 0.2275] enabled=True

## Meshes
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430070997 tex=-

## Texture census
- 15780623325: 4 emitters, flipbook ['Grid4x4']
- 15780768034: 4 emitters, flipbook ['Grid4x4']
- 15780797505: 4 emitters, flipbook ['Grid4x4']
- 15780685415: 3 emitters, flipbook ['Grid4x4']
- 389222402: 2 emitters, flipbook ['None']
- 15699554744: 2 emitters, flipbook ['Grid4x4']
- 15583316619: 1 emitters, flipbook ['Grid4x4']
- 15792631750: 1 emitters, flipbook ['Grid4x4']
- 15576935481: 1 emitters, flipbook ['Grid4x4']
- 15792580728: 1 emitters, flipbook ['Grid4x4']
- 13448020277: 1 emitters, flipbook ['Grid4x4']
- 12256570937: 1 emitters, flipbook ['Grid4x4']
- 12159555294: 1 emitters, flipbook ['None']
- 10953167939: 1 emitters, flipbook ['None']
- 15563062131: 1 emitters, flipbook ['Grid8x8']
- 11847035494: 1 emitters, flipbook ['Grid4x4']