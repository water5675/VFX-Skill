# ICESHOT-3: Workspace/Model/ShotEf2

Coverage: Reconstructed preview observed (anchored duplicate). Sheets: `r10_close`, `b10_close`.

Same effect as ICESHOT-1; read that note for layer roles, colour and techniques. The script diff of the layer tables (`lab:tools/diff_ice_arzie.py`) finds all 64 emitters identical in every value and the texture census identical; attachment rotations are identity.

Only differences:
- Position: part `.` at (-0.813, 6.68, -345); impact part named Ice5, Ice5/1 at (-1.56, 4.31, -293), about 69 studs from the muzzle (z -362).
- Timing: EmitDelay 0.6 s (23 part and muzzle layers) and 0.62 s (41 Ice5 layers).

Observed (screen clock): quiet up to 0.398 s, then the sheet samples 0.726 s with the full orb, stream and muzzle glow; sparkles and mist at 1.06 s; faint residue to about 1.7 s. The 0.4-0.73 s sampling gap hides the first flash frames, so the start time is not confirmed from the sheet. `b10` shows the same orb at 0.724 s. Budget as ICESHOT-1: 64 layers, 568 burst particles, about 20 steady.
