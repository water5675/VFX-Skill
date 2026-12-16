# Layers: Lowerish quality vfx/Aura_TimeKillingA
emitters=24 beams=2 trails=0 lights=3 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 24/24; beams enabled 2/2; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/Attachment4` [Attachment] localPos=(-1.8,1.11,1.63) rot=rotated worldPos=(-123,5.47,517) :: ParticleEmitterx8, PointLightx1
- `HumanoidRootPart/Attachment5` [Attachment] localPos=(3.18,-0.0455,0.635) rot=rotated worldPos=(-123,4.32,522) :: ParticleEmitterx8, PointLightx1
- `HumanoidRootPart/Attachment2` [Attachment] localPos=(1.41,4.4,2.49) rot=rotated worldPos=(-124,8.76,520) :: ParticleEmitterx8, PointLightx1
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-122,4.37,519) transp=1 :: Beamx2

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 15 emitters (burst 15, timed-window 0); EmitDuration values {None: 15}
- delay 0s: 9 emitters (burst 9, timed-window 0); EmitDuration values {0: 9}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/Attachment2 | Circle | 14687560696 | 4x4 OneShot 5.94fps | -1/0/5 | 1..2 | 0:0 0.2:2.67 0.4:4.12 0.7:5.64 0.9:6.22 1:6.31 1:6.31 (12kp) | const 0 | 0.0071 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0 | 10 | Y | 5/0/0 | L | #7f0000 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment2 | Circle | 14687560696 | 4x4 OneShot 5.94fps | 1/0/3 | 2..4 | 0:0 0.2:2.94 0.4:4.53 0.7:6.21 0.9:6.84 1:6.95 1:6.95 (12kp) | const 0 | 0.0078 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0.1 | 5 | Y | 5/0/0 | L | #ff7d27 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment2 | FLAME SHARDS 22 | 16879789169 | - | 1/0/15 | 0.5..1 | 0:5.02 0.389:9.96±5.51 1:14.4 | 0:1 0.104:0.915 0.257:0.835 0.664:0.762 0.872:0.853 1:1 | 0.0002 | 0 | 5 | 0 | -180..180/0 | VelPerpendicular | Box/Volu/Inw/Bot | 0.4 | 25 | Y | 1/0/0 | L | #ff6a2f | const 0 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 1 | const 3.32 | const 0 | 0.0073 | 0 | 0 | 0 | 0/-360 | VelPerpendicular | Box/Top | 0.3 | 1 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 3 | const 2.12 | const 0 | 0.0047 | 0 | 0 | 0 | 0/-600 | VelPerpendicular | Box/Top | 0.3 | 0.34 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment2 | ParticleEmitter | 137684712495086 | - | -4/0/5 | 1 | const 1.89 | 0:1 0.0186:0.12 0.104:0 0.829:0 0.95:0.0929 1:1 | 0.0042 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.12 | 5 | Y | 1/-/- | L | #ff2327 | const 0 | -
HumanoidRootPart/Attachment2 | as | 137684712495086 | - | -4/0/50 | 1 | const 1.21 | 0:1 0.135:0.208 0.492:0 0.824:0.0929 1:1 | 0.0027 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -
HumanoidRootPart/Attachment2 | as | 101423825010627 | - | -4/0/100 | 1 | const 3.01 | 0:1 0.14:0.213 0.492:0 0.854:0.197 1:1 | 0.0066 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.1 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -
HumanoidRootPart/Attachment4 | Circle | 14687560696 | 4x4 OneShot 5.94fps | -1/0/5 | 1..2 | 0:0 0.2:3.48 0.4:5.36 0.7:7.35 0.9:8.1 1:8.22 1:8.22 (12kp) | const 0 | 0.0092 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0 | 10 | Y | 5/0/0 | L | #7f0000 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment4 | Circle | 14687560696 | 4x4 OneShot 5.94fps | 1/0/3 | 2..4 | 0:0 0.2:3.83 0.4:5.9 0.7:8.08 0.9:8.91 1:9.04 1:9.04 (12kp) | const 0 | 0.0101 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0.1 | 5 | Y | 5/0/0 | L | #ff7d27 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment4 | FLAME SHARDS 22 | 16879789169 | - | 1/0/15 | 0.5..1 | 0:5.02 0.389:9.96±5.51 1:14.4 | 0:1 0.104:0.915 0.257:0.835 0.664:0.762 0.872:0.853 1:1 | 0.0002 | 0 | 5 | 0 | -180..180/0 | VelPerpendicular | Box/Volu/Inw/Bot | 0.4 | 25 | Y | 1/0/0 | L | #ff6a2f | const 0 | -
HumanoidRootPart/Attachment4 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 1 | const 4.32 | const 0 | 0.0096 | 0 | 0 | 0 | 0/-360 | VelPerpendicular | Box/Top | 0.3 | 1 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment4 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 3 | const 2.76 | const 0 | 0.0061 | 0 | 0 | 0 | 0/-600 | VelPerpendicular | Box/Top | 0.3 | 0.34 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment4 | ParticleEmitter | 137684712495086 | - | -4/0/5 | 1 | const 2.46 | 0:1 0.0186:0.12 0.104:0 0.829:0 0.95:0.0929 1:1 | 0.0054 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.12 | 5 | Y | 1/-/- | L | #ff2327 | const 0 | -
HumanoidRootPart/Attachment4 | as | 137684712495086 | - | -4/0/50 | 1 | const 1.57 | 0:1 0.135:0.208 0.492:0 0.824:0.0929 1:1 | 0.0035 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -
HumanoidRootPart/Attachment4 | as | 101423825010627 | - | -4/0/100 | 1 | const 3.91 | 0:1 0.14:0.213 0.492:0 0.854:0.197 1:1 | 0.0087 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.1 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -
HumanoidRootPart/Attachment5 | Circle | 14687560696 | 4x4 OneShot 5.94fps | -1/0/5 | 1..2 | 0:0 0.2:2.23 0.4:3.43 0.7:4.7 0.9:5.18 1:5.26 1:5.26 (12kp) | const 0 | 0.0059 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0 | 10 | Y | 5/0/0 | L | #7f0000 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment5 | Circle | 14687560696 | 4x4 OneShot 5.94fps | 1/0/3 | 2..4 | 0:0 0.2:2.45 0.4:3.77 0.7:5.17 0.9:5.7 1:5.79 1:5.79 (12kp) | const 0 | 0.0065 | 0 | 0 | 5,5 | -360..360/100..360 | VelPerpendicular | Box/Bot | 0.1 | 5 | Y | 5/0/0 | L | #ff7d27 | 0:0 1:0±0.688 | EmitType=attribute
HumanoidRootPart/Attachment5 | FLAME SHARDS 22 | 16879789169 | - | 1/0/15 | 0.5..1 | 0:4.02 0.389:7.96±4.41 1:11.5 | 0:1 0.104:0.915 0.257:0.835 0.664:0.762 0.872:0.853 1:1 | 0.0002 | 0 | 5 | 0 | -180..180/0 | VelPerpendicular | Box/Volu/Inw/Bot | 0.4 | 25 | Y | 1/0/0 | L | #ff6a2f | const 0 | -
HumanoidRootPart/Attachment5 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 1 | const 2.76 | const 0 | 0.0061 | 0 | 0 | 0 | 0/-360 | VelPerpendicular | Box/Top | 0.3 | 1 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment5 | ParticleEmitter | 139155895206805 | - | -4/0/2 | 3 | const 1.77 | const 0 | 0.0039 | 0 | 0 | 0 | 0/-600 | VelPerpendicular | Box/Top | 0.3 | 0.34 | Y | 1/-/- | L | #000000 | const 0 | -
HumanoidRootPart/Attachment5 | ParticleEmitter | 137684712495086 | - | -4/0/5 | 1 | const 1.57 | 0:1 0.0186:0.12 0.104:0 0.829:0 0.95:0.0929 1:1 | 0.0035 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.12 | 5 | Y | 1/-/- | L | #ff2327 | const 0 | -
HumanoidRootPart/Attachment5 | as | 137684712495086 | - | -4/0/50 | 1 | const 1.01 | 0:1 0.135:0.208 0.492:0 0.824:0.0929 1:1 | 0.0022 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -
HumanoidRootPart/Attachment5 | as | 101423825010627 | - | -4/0/100 | 1 | const 2.5 | 0:1 0.14:0.213 0.492:0 0.854:0.197 1:1 | 0.0055 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0.1 | 5 | Y | 1/-/- | L | #ff9345 | const 0 | -

## Beams
carrier | name | tex | LE/Br | width0>1 | curve0/1 | seg | texLen/mode/speed | faceCam | transp | color | En | A0 -> A1 | attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Beam1 | 125449362531870 | 1/5 | 10>3 | 0/0 | 10 | 0.25/Stretch/-0.1 | Y | 0:1 0.229:0.497 0.501:0.388 0.745:0.475 1:1 | #ff7220@0>#ff0000@0.244>#ff2b72@0.5>#ff7220@1 | Y | Attachment1 -> Attachment3 | -
HumanoidRootPart | Beam2 | 125449362531870 | 1/25 | 10>1 | 0/0 | 10 | 1/Stretch/-2 | Y | 0:1 0.229:0.497 0.501:0.388 0.745:0.475 1:1 | #ff7220@0>#ff0000@0.244>#ff2b72@0.5>#ff7220@1 | Y | Attachment1 -> Attachment3 | -

## Lights
- `HumanoidRootPart/Attachment4/PointLight` [PointLight] brightness=5 range=5 color=[1, 0.4196, 0.149] enabled=True
- `HumanoidRootPart/Attachment5/PointLight` [PointLight] brightness=5 range=5 color=[1, 0.4196, 0.149] enabled=True
- `HumanoidRootPart/Attachment2/PointLight` [PointLight] brightness=5 range=5 color=[1, 0.4196, 0.149] enabled=True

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
- 137684712495086: 6 emitters, flipbook ['None']
- 139155895206805: 6 emitters, flipbook ['None']
- 14687560696: 6 emitters, flipbook ['Grid4x4']
- 16879789169: 3 emitters, flipbook ['None']
- 101423825010627: 3 emitters, flipbook ['None']