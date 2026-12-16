# Layers: Lowerish quality vfx/Aura_FlameCrown
emitters=18 beams=14 trails=0 lights=1 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 18/18; beams enabled 14/14; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment11` [Attachment] localPos=(0,-2.7,0) rot=identity worldPos=(-138,1.62,434) :: ParticleEmitterx6
- `HumanoidRootPart/Attachment12` [Attachment] localPos=(0,6.44,0) rot=identity worldPos=(-138,10.8,434) :: ParticleEmitterx3, PointLightx1
- `HumanoidRootPart/Attachment10` [Attachment] localPos=(0,8.41,0) rot=identity worldPos=(-138,12.7,434) :: ParticleEmitterx4
- `HumanoidRootPart/Attachment9` [Attachment] localPos=(0,6.44,0) rot=identity worldPos=(-138,10.8,434) :: ParticleEmitterx5
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-138,4.32,434) transp=1 :: Beamx14

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 6 emitters (burst 6, timed-window 0); EmitDuration values {None: 6}
- delay 0s: 12 emitters (burst 12, timed-window 0); EmitDuration values {None: 9, 0: 3}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment10 | Circle12 | 16877946118 | - | 0/0/25 | 1 | const 7.68 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0491 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment10 | Circle12 | 16877946118 | - | 0/0/25 | 1 | const 7.68 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0491 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment10 | Fire40 | 16860377662 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | const 4.79 | const 0 | 0.0957 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment10 | High Quality LE Ripple | 14833562946 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | const 9.57 | 0:1 0.104:0.444 0.492:0 0.834:0.306 1:1 | 0.192 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | 1 | 12159555294 | - | 0/0/1 | 0.2..0.4 | 0:0 0.0903:12.7 0.105:10.8 1:14.3 | 0:0 0.255:0 1:1 | 0.37 | 0 | 0 | 0 | -360..360/-1000..1000 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/0/0 | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | Circle12 | 16877946118 | - | 0/0/25 | 1 | const 7.68 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0491 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | Circle12 | 16877946118 | - | 0/0/25 | 1 | const 7.68 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0491 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | Dull Triangular Circle | 16511726823 | - | 1/0/5 | 1 | const 4.35 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0278 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | Fire40 | 16860377662 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | const 5.74 | const 0 | 0.115 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment11 | High Quality LE Ripple | 14833562946 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | const 11.5 | 0:1 0.104:0.444 0.492:0 0.834:0.306 1:1 | 0.23 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment12 | 1 | 12159555294 | - | 0/0/1 | 0.2..0.4 | 0:0 0.0903:17.5 0.105:15 1:19.7 | 0:0 0.255:0 1:1 | 0.511 | 0 | 0 | 0 | -360..360/-1000..1000 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/0/0 | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment12 | Rune_Heal_In003 | 133073163609304 | - | 1/0/25 | 1 | const 8.5 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0544 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment12 | rune_11 | 71046177668087 | - | 1/0/10 | 1 | const 8.5 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0544 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment9 | 1 | 12159555294 | - | 0/0/1 | 0.2..0.4 | 0:0 0.0903:11.2 0.105:9.58 1:12.6 | 0:0 0.255:0 1:1 | 0.327 | 0 | 0 | 0 | -360..360/-1000..1000 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/0/0 | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment9 | Circle12 | 16877946118 | - | 0/0/25 | 1 | const 6.8 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0435 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment9 | Dull Triangular Circle | 16511726823 | - | 1/0/5 | 1 | const 4.35 | 0:1 0.0805:0.0932±0.0932 0.278:0.112±0.112 0.512:0.18±0.18 1:1 | 0.0278 | 0 | 0 | 0 | 180/0 | VelPerpendicular | Box/Top | 0.3 | 3 | Y | 1/0/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment9 | Fire40 | 16860377662 | 8x8 OneShot 1fps | 0/0/15 | 1..2 | const 7.48 | const 0 | 0.15 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -
HumanoidRootPart/Attachment9 | High Quality LE Ripple | 14833562946 | 4x4 OneShot 1fps | 1/0/5 | 0.5..1 | const 15 | 0:1 0.104:0.444 0.492:0 0.834:0.306 1:1 | 0.299 | 0 | 0 | 0 | -180..180/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #ff3714 | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam3 | 113083314207224 | 0/5 | 3>2 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment8 -> Attachment1 | -
HumanoidRootPart | Beam14 | 137185023437881 | 0/20 | 12>12 | -2.4/-2.4 | 40 | 1.5/Static/3 | n | const 0 | #ff5820 | Y | Attachment14 -> Attachment15 | -
HumanoidRootPart | Beam5 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 1/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment6 -> Attachment7 | -
HumanoidRootPart | Beam4 | 113083314207224 | 0/5 | 3>2 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment6 -> Attachment7 | -
HumanoidRootPart | Beam8 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment5 -> Attachment4 | -
HumanoidRootPart | Beam9 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 1/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment5 -> Attachment4 | -
HumanoidRootPart | Beam1 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment8 -> Attachment1 | -
HumanoidRootPart | Beam12 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 1/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment3 -> Attachment2 | -
HumanoidRootPart | Beam7 | 113083314207224 | 0/5 | 3>2 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment5 -> Attachment4 | -
HumanoidRootPart | Beam6 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment6 -> Attachment7 | -
HumanoidRootPart | Beam2 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 1/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment8 -> Attachment1 | -
HumanoidRootPart | Beam13 | 137185023437881 | 0/20 | 12>12 | 2.4/2.4 | 40 | 1.5/Static/-3 | n | const 0 | #ff5820 | Y | Attachment14 -> Attachment15 | -
HumanoidRootPart | Beam11 | 125283151882051 | 0/5 | 1>1 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment3 -> Attachment2 | -
HumanoidRootPart | Beam10 | 113083314207224 | 0/5 | 3>2 | -2/-7 | 10 | 0.5/Stretch/1 | n | 0:1 0.174:0.263 0.501:0 0.862:0.169 1:1 | #ff7e22 | Y | Attachment3 -> Attachment2 | -

## Lights
- `HumanoidRootPart/Attachment12/PointLight` [PointLight] brightness=1 range=8 color=[0.3137, 0.5294, 1] enabled=True

## Meshes
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071005 tex=-
- 1x MeshPart mesh=7430071109 tex=-

## Texture census
- 16877946118: 5 emitters, flipbook ['None']
- 16860377662: 3 emitters, flipbook ['Grid8x8']
- 12159555294: 3 emitters, flipbook ['None']
- 14833562946: 3 emitters, flipbook ['Grid4x4']
- 16511726823: 2 emitters, flipbook ['None']
- 133073163609304: 1 emitters, flipbook ['None']
- 71046177668087: 1 emitters, flipbook ['None']