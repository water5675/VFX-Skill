# Layers: Lowerish quality vfx/Aura_Thund
emitters=5 beams=0 trails=0 lights=0 meshes=15 sounds=0 scripts=0 anims=0
emitters Enabled=true: 5/5; beams enabled 0/0; trails enabled 0/0

## Carriers (parts/attachments that hold layers)
- `HumanoidRootPart/asap` [Attachment] localPos=(0,-2,0) rot=identity worldPos=(-123,2.37,535) :: ParticleEmitterx1
- `HumanoidRootPart/blink` [Attachment] localPos=(0,0.0001,0) rot=identity worldPos=(-123,4.37,535) :: ParticleEmitterx1
- `HumanoidRootPart/danger` [Attachment] localPos=(0,2,0) rot=identity worldPos=(-123,6.37,535) :: ParticleEmitterx1
- `HumanoidRootPart/tengkorak` [Attachment] localPos=(0,1,0) rot=identity worldPos=(-123,5.37,535) :: ParticleEmitterx1
- `HumanoidRootPart/petir` [Attachment] localPos=(0,-1,0.412) rot=identity worldPos=(-123,3.37,535) :: ParticleEmitterx1

## Cue timeline (EmitDelay -> emitters; C=EmitCount, D=EmitDuration)
- delay (none)s: 5 emitters (burst 5, timed-window 0); EmitDuration values {None: 5}

## Emitters
carrier | name | tex | flip | LE/LI/Br | life | size t:v | transp t:v | speed | accel | drag | spread | rot/rotSpd | orient | shape | Z | rate | En | C/Delay/Dur | lock | color | squash | extra-attrs
---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---
HumanoidRootPart/asap | ParticleEmitter | 14197120140 | 4x4 OneShot 1fps | 0.4/1/1 | 2 | const 1 | const 0 | 5 | 0 | 5 | 180,180 | 5/3 | FC | Box/Top | 0 | 10 | Y | -/-/- | - | #90bbff@0>#e6e6e6@0.516>#9eb0ff@1 | const 0 | -
HumanoidRootPart/blink | ParticleEmitter | 14590086212 | - | 0.5/1/1 | 3.5 | 0:0 0.246:1.25 0.486:0.812 0.501:3.25±0.875 0.516:0.812 0.722:1.12 1:0 (11kp) | const 0 | 8 | 0 | 3.5 | 180,180 | 0/0 | FC | Box/Top | 0 | 7 | Y | -/-/- | - | #ff0004@0>#dfff87@0.5>#1e00ff@1 | const 0 | -
HumanoidRootPart/danger | ParticleEmitter | 17426863133 | 4x4 OneShot 1fps | 1/1/1 | 3 | 0:1.81 0.0374:1.38 0.12:2 0.541:1.25 0.585:0.562 1:0 | 0:1 0.175:1 0.224:0.0062 0.45:1 1:1 | 10 | 0 | 5 | 55,55 | 0/0 | FC | Box/Top | 0 | 1 | Y | -/-/- | - | #ff0004@0>#ffffff@1 | const 0 | -
HumanoidRootPart/petir | ParticleEmitter | 12800312727 | 4x4 OneShot 1fps | 1/1/1 | 5 | const 1 | 0:0 0.449:0 0.785:1 1:1 | 5 | 0 | 3 | 90,90 | 0/0 | FC | Box/Top | 0 | 9 | Y | -/-/- | L | #ffbf00@0>#ffffff@0.517>#ffff00@1 | const 0 | -
HumanoidRootPart/tengkorak | ParticleEmitter | 12800350244 | 4x4 OneShot 1fps | 0.9/1/1 | 7 | 0:0.438 1:1.5 | 0:0 0.196:0 0.429:0 0.554:1 1:1 | 4 | 0 | 3 | 90,90 | 0/0 | FC | Box/Top | 0 | 0.3 | Y | -/-/- | - | #ffffff | const 0 | -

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
- 14197120140: 1 emitters, flipbook ['Grid4x4']
- 14590086212: 1 emitters, flipbook ['None']
- 17426863133: 1 emitters, flipbook ['Grid4x4']
- 12800350244: 1 emitters, flipbook ['Grid4x4']
- 12800312727: 1 emitters, flipbook ['Grid4x4']