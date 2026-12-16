# LQ-TIMEKILLINGA (Aura_TimeKillingA)

Coverage: Original playback observed (native loop; shutdown sheet harness-driven). Sheets: wide steady, close steady, wide shutdown (b27, approximate times).

## Read
First three large tilted clock faces, gold and orange, 5-9 studs across, with black hands turning. Second a pink-orange light pool on the floor and a hot orange-white core behind the clocks. Third fine gold tick marks and embers. Silhouette: a cluster of discs around the figure that is wider than it is tall. The fire, wings and purple effects in the frame belong to other auras.

## Layer roles
- Primary shape: clock face `137684712495086` (Roman numerals, FaceCamera off, VelPerpendicular, 1 s, size 1.2 to 2.5 per attachment, 5 per s, #ff2327 and #ff9345) plus tick ring `101423825010627` (size 2.5 to 3.9, #ff9345). Both use LightEmission -4 and Brightness 5, 50 and 100.
- Hands: `139155895206805` (black #000000, LightEmission -4, size 1.8 to 4.3, rotation speed -360 and -600, lifetimes 1 and 3 s).
- Secondary motion: Circle `14687560696` (4x4, size 0 to 6-9, 1-4 s, rotation 100-360, #7f0000 with LightEmission -1 and #ff7d27 with LightEmission 1).
- Accents/glow: FLAME SHARDS 22 `16879789169` (size 5 to 14, 25 per s, 0.5-1 s, #ff6a2f, Brightness 15).
- Beams: two `125449362531870` beams, width 10 > 3 and 10 > 1, Brightness 5 and 25, #ff7220 > #ff0000 > #ff2b72.
- Light: three PointLights, brightness 5, range 5, #ff6b26.

## Timing
Authored: continuous; hands turn at -360 and -600 deg/s. Observed: clock faces are present throughout 2.2 s. Shutdown: clocks break up from about +0.45 s and are gone by about +1.1 s; a faint pink floor glow remains a little longer. Startup (b27_wide_startup): first clock faces about 0.27 s, full cluster by about 0.55 s.

## Colour and value
Palette #ff7220, #ff2327, #ff9345, #ff6a2f, #7f0000, #ff7d27, #000000 hands. Brightest: the gold-white core of the clocks (Brightness up to 100); darkest: the black hands and the LightEmission -4 rim of the faces. On the sheets' pale sky the faces keep a dark outline and read clearly; on the grey floor the orange lights create a pink pool that makes the area read warm.

## Techniques worth keeping
1. Use a literal pictogram (clock face) with a separate rotating hand sprite for an instantly readable theme.
2. LightEmission -4 on the face and hand layers gives a dark rim and holds the colour on a bright sky (see the BLEND chart note about negative values).
3. Three attachments, each at a different angle and a proportionally scaled size (e.g. Circle 8.2 / 6.3 / 5.3), build a depth cluster from one set of layers.
4. Two rotation speeds on two hand layers (-360 and -600) keep the hands from moving in lockstep.
5. PointLights with the aura's colour (brightness 5, range 5) give a floor pool at no particle cost.

## Weak points
- Muddy overlap: five clocks per attachment, three attachments, plus flame glow, produce a bright mass in the centre where the faces are hard to separate.
- The rig is not readable; the clocks float beside the figure rather than frame it.
- Brightness up to 100 blows the cores out to white.
- 24 layers for the size of the effect: the three attachment sets are copies, so about two thirds of the layers add little new.
- The Circle texture reads empty on the wall page, so those layers may add little.
