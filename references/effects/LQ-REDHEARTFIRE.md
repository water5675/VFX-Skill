# LQ-REDHEARTFIRE (Aura Red Heart Fire)

## Read
First: pink neon outline hearts rising in a column, 0.5 to 3 studs wide each, in the close view up to 4 studs tall. Second: a low red ember glow around the lower body parts. Third: faint wisps near the head. There is no solid outline of the character; the silhouette is a loose heart cloud above and beside it. In the sheets the dummy reads as grey slabs, so the aura looks detached from a figure.

## Layer roles
- Primary shape: 17 heart emitters (71361577926659, 4x4 flipbook, #ff2f2f, LightEmission 1, Brightness 4, lifetime 0.3-1.3, size curve 0 to 0.5-1.1 to 0; the root attachment copy has speed 4.5-22.5, acceleration (0,20.4,0), spread 100, rate 15). One per body part at rate 5 (UpperTorso 15).
- Secondary: soft-dot emitter 9997556038 on the root attachment (LightEmission -1, Brightness 25, rate 15, size 0.3, rotation speed up to 300).
- Accents and fire: 44 "smoksmok" layers, three per body part: 16867567145 flame wisps (LightEmission -1, Brightness 25, rate 5, size 1.5 max, speed 3-6, Z -1) and two 14066311352 8x8 layers (LightEmission 0, Brightness 15, size 1.4 to 2.8, Z -1.2 and 1). Rate 5, lifetime 0.2-1.
- Residue and dark support: none; transparency ends at 1, all #ff2f2f.
- Light: no lights.

## Timing
Authored: nothing timed. Observed (native, 2.2 s): hearts steady, bigger hearts later in the close sheet; Inferred: the field is full after about 1.3 s.

## Colour and value
Single hue #ff2f2f, which the additive hearts turn into pale pink with a lighter core (see the blend chart: LightEmission 1 washes to pink). Brightest are heart cores; darkest, the red ember wisps. On the grey floor the pink outline reads cleanly; on the pale sky the hearts lose contrast but their pink edge still shows. Embers on the slabs are dim.

## Techniques worth keeping
- One shared emitter copied onto every body part (61 layers on 15 parts) makes the aura follow any pose without beams.
- Heart flipbook runs from solid to outline, so one texture gives size and softness variation.
- Mixed Z-offsets (-1.2 and 1) on the same flame texture put sprites in front of and behind the limb.
- LightEmission -1 with Brightness 25 on the wisp layer keeps a saturated red that holds on a pale background.
- The root attachment emitter with upward acceleration 20 and drag 6 launches hearts then slows them.

## Weak points
The element count is high (61) but the rate per part is only 5, so each body part contributes little and the visible result is thin. Most of the fire layers are low-contrast wisps; the 14066311352 8x8 texture shows only tiny faint dots on the wall, so those 29 layers add almost nothing. Hearts clump and overlap near the head. The effect is one hue with no dark or accent colour, and the red wisps are hard to read against the red-grey floor. A top-tier aura would have a clear body silhouette and a shape you can see from the wide camera; here the wide sheet reads as hearts only. No floor clipping seen.
