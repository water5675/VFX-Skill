# Layers: Lowerish quality vfx/Aura_RedWings
emitters=5 beams=0 trails=0 lights=2 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 5/5; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `UpperTorso/Wing Left` [Attachment] localPos=(-2.67,-0.0715,1.71) rot=rotated worldPos=(-144,4.49,511) :: ParticleEmitterx1, PointLightx1
- `UpperTorso/Wing right` [Attachment] localPos=(2.64,-0.0587,1.8) rot=rotated worldPos=(-145,4.51,516) :: ParticleEmitterx1, PointLightx1
- `HumanoidRootPart` [Part] size=[2, 2, 1] pos=(-143,4.37,514) transp=1 :: ParticleEmitterx3

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 5 emitters (burst 5, timed-window 0); EmitDuration values {None: 5}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart | Bat | 12800352088 | 2x2 Loop 30fps | 0/0/10 | 1.75 | 0:0.5 1:0.7 | 0:1 0.115:0 0.871:0 1:1 | 25 | (0,10,0) | 10 | 360,360 | 180/360 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #aa0000@0>#000000@1 | 0:0 0.873:0±0.0375 0.925:1.16±0.713 1:-0.6±0.975 | -
HumanoidRootPart | ParticleEmitter | 12758468376 | 4x4 Random 1fps | 1/0/4 | 2 | const 1 | 0:1 0.115:0 0.871:0 1:1 | 25 | (0,10,0) | 10 | 360,360 | 0/0 | FC | Box/Top | 0 | 8 | Y | -/-/- | - | #aa0000@0>#000000@0.483>#aa0000@1 | const 0 | -
HumanoidRootPart | ParticleEmitter | 12758468376 | 4x4 Loop 1fps | 1/0/4 | 2 | 0:0 0.184:0.0625 0.4:1.62±0.688 0.534:0 0.838:2.12±0.688 1:0 | 0:0 0.202:0 0.519:0.912±0.0875 0.794:0 1:0 | 25 | (0,10,0) | 10 | 360,360 | 180/360 | FC | Box/Top | 0 | 5 | Y | -/-/- | - | #aa0000@0>#000000@0.483>#aa0000@1 | const 0 | -
UpperTorso/Wing Left | ParticleEmitter | 140086278326241 | - | 0/0/10 | 2 | const 3 | 0:1 0.502:0 1:1 | 0.01 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #aa0000@0>#000000@0.493>#aa0000@1 | 0:0 0.501:0±0.0375 1:0 | -
UpperTorso/Wing right | ParticleEmitter | 140086278326241 | - | 0/0/10 | 2 | const 3 | 0:1 0.502:0 1:1 | 0.01 | 0 | 0 | 0 | 0/0 | VelPerpendicular | Box/Top | 0 | 3 | Y | -/-/- | L | #aa0000@0>#000000@0.493>#aa0000@1 | 0:0 0.501:0±0.0375 1:0 | -

## Lights
- `UpperTorso/Wing Left/PointLight` [PointLight] brightness=1 range=3 color=[1, 0, 0] enabled=True
- `UpperTorso/Wing right/PointLight` [PointLight] brightness=1 range=3 color=[1, 1, 1] enabled=True

## Meshes
- 1x MeshPart mesh=7430070993 tex=-
- 1x MeshPart mesh=7430070991 tex=-
- 1x MeshPart mesh=7430071038 tex=-
- 1x MeshPart mesh=7430070997 tex=-
- 1x MeshPart mesh=7430071082 tex=-
- 1x MeshPart mesh=7430071044 tex=-
- 1x MeshPart mesh=7430071119 tex=-
- 1x MeshPart mesh=7430071013 tex=-
- 1x MeshPart mesh=7430071049 tex=-
- 1x MeshPart mesh=7430071109 tex=-
- 1x MeshPart mesh=7430071041 tex=-
- 1x MeshPart mesh=7430071105 tex=-
- 1x MeshPart mesh=7430071065 tex=-
- 1x MeshPart mesh=7430071039 tex=-
- 1x MeshPart mesh=7430071005 tex=-

## Texture census
- 140086278326241: 2 emitters, flipbook ['None']
- 12758468376: 2 emitters, flipbook ['Grid4x4']
- 12800352088: 1 emitters, flipbook ['Grid2x2']