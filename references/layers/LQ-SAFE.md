# Layers: Lowerish quality vfx/safe aura
emitters=31 beams=28 trails=0 lights=1 meshes=1 sounds=0 scripts=0 anims=0
emitters Enabled=true: 31/31; beams enabled 28/28; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `Head` [Part] size=[2, 1, 1] pos=(-116,5.84,447) transp=1 :: ParticleEmitterx5
- `Left Arm` [Part] size=[1, 2, 1] pos=(-116,4.34,445) transp=1 :: ParticleEmitterx5
- `Right Arm` [Part] size=[1, 2, 1] pos=(-116,4.34,448) transp=1 :: ParticleEmitterx5
- `Torso` [Part] size=[2, 2, 1] pos=(-116,4.34,447) transp=1 :: ParticleEmitterx5, PointLightx1
- `Torso/Glow` [Attachment] localPos=(0,0,0) rot=identity worldPos=(-116,4.34,447) :: ParticleEmitterx1
- `Left Leg` [Part] size=[1, 2, 1] pos=(-116,2.34,446) transp=1 :: ParticleEmitterx5
- `Right Leg` [Part] size=[1, 2, 1] pos=(-116,2.34,447) transp=1 :: ParticleEmitterx5
- `Head/Bottom` [Attachment] localPos=(0,-0.5,0) rot=identity worldPos=(-116,5.34,447) :: Beamx4
- `Left Arm/Bottom` [Attachment] localPos=(0,-1,0) rot=identity worldPos=(-116,3.34,445) :: Beamx4
- `Right Arm/Bottom` [Attachment] localPos=(0,-1,0) rot=identity worldPos=(-116,3.34,448) :: Beamx4
- `Torso/Bottom` [Attachment] localPos=(0,-1,0) rot=identity worldPos=(-116,3.34,447) :: Beamx4
- `Torso/2[1]` [Attachment] localPos=(0,-3,0) rot=identity worldPos=(-116,1.34,447) :: Beamx3
- `Torso/1TopSymbol` [Attachment] localPos=(0,5.75,1) rot=rotated worldPos=(-117,10.1,447) :: Beamx1
- `Left Leg/Bottom` [Attachment] localPos=(0,-1,0) rot=identity worldPos=(-116,1.34,446) :: Beamx4
- `Right Leg/Bottom` [Attachment] localPos=(0,-1,0) rot=identity worldPos=(-116,1.34,447) :: Beamx4

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 21 emitters (burst 21, timed-window 0); EmitDuration values {None: 21}
- delay 0s: 10 emitters (burst 10, timed-window 0); EmitDuration values {None: 10}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 35 | Y | -/-/- | L | #ffffff | const 0 | -
Head | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 35 | Y | -/-/- | L | #ffffff | 0:0 1:-0.562 | -
Head | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 15 | Y | -/-/- | L | #ffaaff | const 0 | -
Head | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 35 | Y | -/-/- | L | #ffffff | const 0 | -
Head | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 15 | Y | -/0/- | L | #ffffff | const 0 | -
Left Arm | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/0/- | L | #ffffff | const 0 | -
Left Arm | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 55 | Y | -/0/- | L | #ffffff | 0:0 1:-0.562 | -
Left Arm | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 25 | Y | -/-/- | L | #ffaaff | const 0 | -
Left Arm | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Left Arm | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 35 | Y | -/0/- | L | #ffffff | const 0 | -
Left Leg | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Left Leg | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | 0:0 1:-0.562 | -
Left Leg | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 25 | Y | -/-/- | L | #ffaaff | const 0 | -
Left Leg | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Left Leg | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 35 | Y | -/0/- | L | #ffffff | const 0 | -
Right Arm | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Right Arm | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | 0:0 1:-0.562 | -
Right Arm | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 25 | Y | -/-/- | L | #ffaaff | const 0 | -
Right Arm | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Right Arm | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 35 | Y | -/0/- | L | #ffffff | const 0 | -
Right Leg | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Right Leg | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | 0:0 1:-0.562 | -
Right Leg | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 25 | Y | -/-/- | L | #ffaaff | const 0 | -
Right Leg | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/0/- | L | #ffffff | const 0 | -
Right Leg | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 35 | Y | -/0/- | L | #ffffff | const 0 | -
Torso | Boom | 10741166746 | - | 1/1/1 | 0.35 | 0:0.625 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | const 0 | -
Torso | Flame | 8285438061 | - | 3/1/0 | 0.35 | 0:0.3 1:0.5 | 0:1 0.1:0.5 0.9:0.5 1:1 | 0.5 | (0,0.005,0) | 0 | 400,400 | -360..360/-100..100 | VelParallel | Box/Top | -1 | 55 | Y | -/-/- | L | #ffffff | 0:0 1:-0.562 | -
Torso | Shines | 8214517543 | - | 1/1/1 | 0.5 | 0:0.438 0.5:0 1:0.5 | 0:1 0.5:0.8 1:1 | 0.25 | 0 | 0 | 360,360 | -360..360/-100..100 | FC | Box/Top | 1 | 25 | Y | -/-/- | L | #ffaaff | const 0 | -
Torso | Spark | 4787159578 | - | 1/1/1 | 0.35 | 0:0.25 1:0.375 | 0:1 0.5:0 1:1 | 0.5 | 0 | 0 | 360,360 | -360..360/-200..200 | FC | Box/Top | -1 | 55 | Y | -/0/- | L | #ffffff | const 0 | -
Torso | out | 7216852934 | - | 1/1/1 | 0.5 | 0:1 1:0 | const 0 | 3.5 | 0 | 5 | 360,360 | -360..360/-100..100 | FC | Box/Top | -1 | 35 | Y | -/0/- | L | #ffffff | const 0 | -
Torso/Glow | ParticleEmitter | 1075864321 | - | 1/1/1 | 1 | 0:4.25 0.5:0 1:3.38 | 0:1 0.5:0 1:1 | 0.001 | 0 | 0 | 0 | 0/0 | FC | Box/Top | -1 | 4 | Y | -/-/- | L | #ffffff | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
Head/Bottom | Beam | 7673945506 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Head/Bottom | Beam | 6045867277 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Head/Bottom | Beam | 1849531275 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Head/Bottom | Beam | 6091474388 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -
Left Arm/Bottom | Beam | 7673945506 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Left Arm/Bottom | Beam | 6045867277 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Left Arm/Bottom | Beam | 1849531275 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Left Arm/Bottom | Beam | 6091474388 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -
Right Arm/Bottom | Beam | 7673945506 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Right Arm/Bottom | Beam | 6045867277 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Right Arm/Bottom | Beam | 1849531275 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Right Arm/Bottom | Beam | 6091474388 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -
Torso/Bottom | Beam | 6091474388 | 1/1 | 2>2 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -
Torso/Bottom | Beam | 1849531275 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Torso/Bottom | Beam | 6045867277 | 1/1 | 3>3 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Torso/Bottom | Beam | 7673945506 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Torso/2[1] | Beam | 7673945506 | 1/1 | 6>6 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | 2 -> 2 | -
Torso/2[1] | Beam | 6045867277 | 1/1 | 5>5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | 2 -> 2 | -
Torso/2[1] | Beam | 1849531275 | 1/1 | 6>6 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | 2 -> 2 | -
Torso/1TopSymbol | Beam | 8285797183 | 1/1 | 7>7 | 0.5/0.5 | 100 | 1/Stretch/0 | n | const 0 | #ffffff | Y | 1TopSymbol -> 1BottomSymbol | -
Left Leg/Bottom | Beam | 7673945506 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Left Leg/Bottom | Beam | 6045867277 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Left Leg/Bottom | Beam | 1849531275 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Left Leg/Bottom | Beam | 6091474388 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -
Right Leg/Bottom | Beam | 7673945506 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.3/Stretch/2 | Y | 0:1 0.5:0.5 1:1 | #55aaff | Y | Bottom -> Top | -
Right Leg/Bottom | Beam | 6045867277 | 1/1 | 2.5>2.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #00aa00 | Y | Bottom -> Top | -
Right Leg/Bottom | Beam | 1849531275 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ff55ff | Y | Bottom -> Top | -
Right Leg/Bottom | Beam | 6091474388 | 1/1 | 1.5>1.5 | 0/0 | 10 | 0.1/Stretch/1 | Y | 0:1 0.5:0.5 1:1 | #ffffff | Y | Bottom -> Top | -

## Lights
- `Torso/PointLight` [PointLight] brightness=3 range=5 color=[1, 1, 1] enabled=True

## Meshes
- 1x SpecialMesh mesh=(builtin) tex=-

## Texture census
- 7216852934: 6 emitters, flipbook ['None']
- 4787159578: 6 emitters, flipbook ['None']
- 8214517543: 6 emitters, flipbook ['None']
- 8285438061: 6 emitters, flipbook ['None']
- 10741166746: 6 emitters, flipbook ['None']
- 1075864321: 1 emitters, flipbook ['None']