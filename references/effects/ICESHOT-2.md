# ICESHOT-2: Workspace/Model/ShotEf1

Coverage: Reconstructed preview observed (anchored duplicate). Sheets: `r10_close`, `b10_close`.

Same effect as ICESHOT-1; read that note for layer roles, colour and techniques. A script diff of the two layer tables (`lab:tools/diff_ice_arzie.py`) finds every emitter value identical (texture, colour, LightEmission, Brightness, sizes, curves, speeds, counts, ZOffset, shapes); the texture census is identical; all attachment rotations are identity in both.

Only differences:
- Position: part `.` at (-19.2, 13.3, -345) instead of (-40.3, 8.14, -345); muzzle z -362 in both. Impact part is named Ice4 (not Ice3); Ice4/1 at (-18.9, 11, -285), so the shot is about 77 studs long (70 for ICESHOT-1).
- Timing: EmitDelay 0.3 s on the 23 part and muzzle layers and 0.32 s on the 41 Ice4 layers. ICESHOT-1 has 0 on both groups, so it is the only shot without the 0.02 s impact offset.

Observed (screen clock): small muzzle flash at 0.315 s, orb and stream at 0.346-0.377 s, sparkles at 0.68 s, clear by about 1.6 s. In `b10` the orb sits lower because the original Ice4 was falling (artefact). Budget as ICESHOT-1: 64 layers, 568 burst particles, about 20 steady (Sigil).
