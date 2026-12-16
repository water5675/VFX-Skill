# Storm Eye: a big original aura (record)

Brief (from the client, 2026-12-07): a great, high-quality big aura at the size of Carnage in a second test place (about 50-73 studs
across, 27-30 tall), but unique: "be creative and unique, it should look very cool". After se1c the client added: "it doesnt
have anything CRAZY like the reference did with the like circles of vfx ... looks bland next to it ... I want this vfx
to be GENERATIONAL". After se2b: "Push it further". After se3b: "it looks empty. theres like nothing to fill the center. Again be creative" and "i want sols rng type of cretivity and quality".

Module: `demos/src/StormEye.luau`. Pack: `tools/stormeye/se_pack.py <tag>`, which writes
`StormEyePack_<tag>.rbxm` to the approved upload directory. Each version is a new Model asset (POST, never PATCH).

## Design (own composition)

The wearer floats in the eye of a cyan-indigo storm. Layers, from the floor up:

- **Floor whirlpool.** Ring waves are sucked inward into the eye; Carnage's ring stack expands outward instead. Four
  layers (swirl, small swirl, dotted and thin ring flipbooks) and a dark partner, plus spiral crescent arms and a
  dark floor shade.
- **Storm funnel.** Four turning wall levels of dark cloud, cobalt swirl smoke, white gusts and lifted rocks. Twelve
  helix wind ribbons (Beams), including ink ribbons.
- **Light column.** It runs from the eye into the sky, with climbing rings.
- **Gyre.** Four giant tilted rings (radius 22-36, tilt 30-46 degrees) precess about the vertical like a gyroscope:
  - swirl flipbook sprites on the two widest rings;
  - a thin line ring and a dark partner ring on every ring;
  - a crisp Beam circle on the two inner rings.
- **Sky eye.** A vortex halo at a height of 46 studs, where the column meets the sky: swirl rings, dotted ring, glow
  and a Beam circle.
- **Lightning.** Arcs crawl through the wall. Ground strikes run from the lip of the funnel to the floor, with a fork
  and a cloud flash.
- **Heartbeat.** Every 1.6 s:
  - a floor shock ring, a crisp ring, a swirl wave and needles;
  - the gyre rings flare one after another, 0.07 s apart;
  - the column surges (widths x2.4, decaying with exp -7t);
  - a ground strike;
  - the sky eye pulses 0.12 s later.
- **Surge (se3).** Every third beat:
  - the heart flashes;
  - a starburst, a bright dome and a dark ink dome expand to about 75 studs;
  - dust bursts and rocks are thrown up;
  - four ground strikes fire at 90 degree steps;
  - two arcs jump between the gyre rings;
  - the sky eye flashes;
  - the gyre spin speeds up (x2.8, decaying).
  The beat before a surge has an inhale: needles, dust and a ring sucked in 0.42 s ahead.
- **Gale (se3).** A fast ground ring (radius 39-45, 2.4 rad/s) of dust and eight thin wind-line Beams.
- **Heart (se3).** A soft glow and a ring on the wearer's body.
- **Tempest Heart (se4).** It fills the eye. A storm core hangs at 15 studs, mid-funnel, above the wearer:
  - a white-hot star core;
  - a hurricane halo that always faces the viewer: a dark eye of smoke puffs (LE -1.2), spinning crescent arms, a
    swirl, a rim and a dotted ring;
  - three gyroscope rings (radius 5.6-9.6, tilts 58-66 degrees) precessing fast, each with a Beam circle and comet
    electrons;
  - a hexagram sigil of six thunder orbs that faces the viewer, linked by jagged chain lightning (12 links of 3
    segments);
  - plasma tendrils (6 segments) crawling from the heart to the wall, plus one down to the wearer's head;
  - a double helix of wind (Beams, 2.25 turns) from the floor into the heart;
  - updraft streaks and lifted shards in front of a dark haze.
  The inhale pulls the sigil and the tendrils into the heart; the surge throws them out again, and every beat flashes
  the core and swells the rings.
- **The Storm's Eye (se5).** The column ends at 46 studs in an eye made only of light, turned to the viewer:
  - almond lids (Bezier Beams: a wide glow, flowing energy strands and a white core) with lightning crawling along
    them;
  - a soft white of the eye, an iris (swirl, fibres, rim, dots), a slit pupil that narrows on the inhale and flares on
    a beat, a catchlight;
  - a dark storm-cloud socket behind it.
  It opens 1.3 s after the ignition, glances about every 0.7-1.8 s, squints on the inhale, opens wide and stares
  straight out on a surge, and throws lightning lashes off the upper lid on every beat.
- **The wearer's power (se5).** The wearer turns into storm energy:
  - a ForceField-material shell on every limb (10 % bigger, welded) that flashes white-blue on the beat;
  - an ice outline;
  - energy flames and crawling arcs on every limb;
  - glowing eyes on the face that stream light backwards;
  - orbs in the hands;
  - two small gyroscope rings with comet electrons orbiting the body.
- **Start-up and outro.** It starts with an inhale ring, then an ignite flash, star and shock, and a column burst.
  On Stop it collapses: rings, needles, an end flash and shock, and falling rocks.

## Versions (all filmed in the test place in Play, at DEMO_AT 0,0,210, with the camera on the -z side)

| tag | asset | change | verdict |
|---|---|---|---|
| se1a | 74211363049185 | first build | dark cloud blob filled the funnel: wall emitters had ShapePartial 0.8, which fills 80 % of the disc, and puffs up to 18 studs wide |
| se1b | 134123965102474 | wall ShapePartial 0.08-0.2 (a rim band), smaller puffs, milder dark (LE -1.3), needles locked and short | reads as a funnel |
| se1c | 115330002255964 | lightning from the lip to the floor with forks and a cloud flash; bigger ignite; CrownRing moved to an attachment | clean, but "bland" next to Carnage |
| se2a | 105508993209314 | gyre, sky eye, whirlpool, heartbeat | crazy, but washed out to white (four swirl stacks, flares at Br 9 all at once) |
| se2b | 135736057583312 | swirls only on two rings and in cyan; darker ink rings; flares at Br 3.5 rippling; strands texture on the Beam circles | delivered (1080p film) |
| se3a | 137781240523355 | "Push it further": surge every 3rd beat, inhale, gale, heart, gyre spin warp, arcs between gyre rings, ten bolt sets, thicker bolts | surge works; bolts still read as straight pale bars |
| se3b | 76123312179979 | every bolt is a chain of 5 straight segments (3 Beams each) whose 4 inner points jump sideways by up to 12 % of the length 30 times a second | jagged lightning; surge peak is a bright frame of about 0.15 s (funnel mean luma 155 to 190), not a white-out; delivered (1080p film, 18.7 s, 25.8 MB) |
| se4a | 79445739346137 | Tempest Heart: core, gyroscope with electrons, hexagram constellation, tendrils, helix spine, updraft, haze | centre fuller, but thin lines lost behind the outer gyre, and the hexagram edge-on to a low camera |
| se4b | 70883851763721 | hurricane halo; bolder heart, rings, orbs and links | white mass in the centre; the dark eye did not show (glowSoft only shows a small blob) |
| se4c | 136585353164774 | dark eye from smoke puffs at LE -1.2; hexagram turned to face the camera; outer gyre a step quieter | structure reads; heart still dim |
| se4d | 92143710507903 | star core (glint, Br 8 core); thicker sigil links, bigger orbs | delivered (1080p film, 18.4 s, 23.0 MB) |
| se5a | 123450924451054 | the Storm's Eye at the top of the column; flames, arcs, eyes and hand orbs on the wearer | the eye reads; lids thin; the body FX did not show |
| se5b | 80012058928950 | wearer: bigger flames and arcs, eyes, two body rings; bolder lids; a sclera lens | body FX still invisible: the rim Highlight's fill was drawn over them |
| se5c | 127461441374842 | Highlight fill off (outline only); ForceField energy shell on the limbs; eye glows on the painted eyes, streaming back | the wearer reads as storm energy; lids still hairlines |
| se5d | 71351349155880 | lid and sclera widths x4 (the strip textures light only the middle of a Beam); lid strands on energy_strip_v | delivered (1080p orbit film 18.4 s, 23.0 MB; rig close-up 12.4 s, 28.9 MB) |

## Lessons

- **Disc ShapePartial fills from the rim inward.** 1 fills the disc and 0.14 is a thin rim band. A ring wall needs a
  low value.
- **A flat ring needs a point emitter.** A flatS emitter on a big carrier part (Box births) scatters rings sideways
  by up to half the part's width. Put flat rings on an Attachment.
- **Unlocked tangent needles on a turning carrier fly off.** They drew big faint arcs across the sky, like a garden
  sprinkler. Lock them or keep their flights short.
- **Additive stacks need a value budget.** Four swirl sprites plus flares at Br 9 on the same beat gave a white-out
  frame. Stagger the flares and keep the colour in cyan, not white.
- **Filming in the test place.** The KatanaDuel cutscene auto-plays on Play and adds blur, depth of field and a grade. Turn
  those off on the client in the camera binding, and hide VFXDemoRunner too. Film from the -z side so the cutscene is
  not in the background.
- **Fast iteration in Play.** On the server, `InsertService:LoadAsset(new id)` puts the module into
  `VFXSkill.Demos` under a new name, and the client requires it. There is no stop and restart. `loadstring` is not
  available on the Play server.

- **A curved Beam cannot look like lightning.** One Beam between two attachments bends into a smooth curve, however
  the attachment axes are rolled. Jagged lightning needs a polyline: several straight Beams (CurveSize 0) over points
  that the module re-rolls. Keep the end points still and the emitters on them.
- **A surge needs an inhale.** A pull-in 0.4 s before the burst makes the burst read as a release, not as noise.

- **A dark backdrop needs a texture with body.** A dark glowSoft particle shows only its small bright middle, so
  under additive layers it vanishes. Overlapping dark smoke puffs with negative LightEmission make a real dark mass,
  and the bright lines in front of it finally read.
- **A flat sigil must face the camera.** A horizontal hexagram is edge-on to a low gameplay camera. Build the plane
  from the camera each frame (client), with a little depth wobble.
- **Fill the centre with one bold focal object, not more lines.** Thin bright lines in a busy storm add up to white
  noise. A dark mass plus the brightest point of the aura in the middle gave the eye its read.

- **A Highlight fill hides the particles on its body.** The fill is drawn over every ParticleEmitter in front of the
  highlighted parts. se5a and se5b's flames, arcs and eyes vanished under a fill at 0.78. Keep a Highlight to the
  outline, and colour the body with a shell or the particles themselves.
- **A strip texture lights only part of a Beam's width.** stripSoft and stripThin are narrow vertical bands, so a
  Beam 3.8 wide drew a hairline. Measure what a texture gives with a solid test Beam (Texture "", red), then scale
  the widths up (x4 here), or pick a strip that fills the width.
- **The glare decides what reads.** The wearer's eye glows were there all along, lost in the white around the head.
  A test with every other emitter off proved it in one still.

## Open

- The Edit-mode copy in the test place is still se1a. Install the final version in Edit mode and save the place once
  the client has finished watching the live Play session.
- No side-by-side line-up with Carnage at a matched camera yet.

## Corrections read from the module (2026-12-07, skill 1.3.0)

The recipe (`craft/recipes/storm-aura.md`) was written from the se5d code. Where this record said otherwise, the
module is right:
- se5's request (after se4d): "at the top where the beam sits add like an eye made purely out of vfx. also the vfx
  could be polished and made a bit better, but ovveral this is great. Make the rig in the middle have the vfx on too".
- The gyre's Beam circles are on the radius 31 and 26 rings; the smallest ring (22) has none.
- The Storm's Eye opens from 1.3 s after `start()` (0.75 s after the ignition) and is fully open at 1.75 s.
- The surge speeds up the spin clock shared by every turning carrier and electron (up to x2.8, fading at e^(-2.2t)),
  not only the gyre.
- The gyre flares are at Brightness 2.8 in se5d. The heartbeat is 1.6 s plus or minus 0.08 s.
- The column's top is 44.5; 46 is the eye's centre. The surge domes are Size 72 and 78 (half-widths).
- The lid widths went from 3.8 / 1.9 / 0.75 to 15 / 3 / 4 (about x3.9, x1.6, x5.3), the strand on a new texture.

Found in the code, not seen on film yet (open):
- A surge beat asks for 18 bolts but only 10 bolt sets exist, so that beat's eyelid lashes and its own ground strike
  are dropped.
- After a soft Stop the ice outline stays about 6 s, until the floating rocks die.
- The gyre and core-ring sprites are sized r / 0.86; `ringThin` measured 0.70, so those thin rings may draw at about
  0.81 of their radius, inside their Beam circles.