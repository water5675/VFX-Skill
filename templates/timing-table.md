# Timing table: <EFFECT KEY>

Three columns per event, never mixed:
- **Authored**: the number in the module (EmitDelay, lifetime, clip marker time).
- **Observed**: read from our sheet (cite it; screen clock +-0.02 s, recorder clock +-0.05 s).
- **Reference**: the matching event in the primary reference (key, sheet, playback status), or "not established".

Times are seconds from the cue (t = 0) unless stated. Fill the authored column in step 6, the observed column after
each filmed round.

## Body / carrier
| Event | Authored | Observed (sheet) | Reference (key, sheet, status) | Delta and verdict |
|---|---|---|---|---|
| Anticipation start (wind-up / charge) | | | | |
| Dip or withdrawal before release | | | | |
| Contact / release frame (= cue) | | | | |
| Brake / hold | | | | |
| Projectile launch, arrival, stop | | | | |

## Effect
| Event | Authored | Observed (sheet) | Reference (key, sheet, status) | Delta and verdict |
|---|---|---|---|---|
| First visible frame | | | e.g. CHARA-SLASH1 +0.010 (r19, reconstructed preview) | |
| Peak (brightest / largest) | | | | |
| Whiteout length | | | e.g. LOVE-SKILL 0.05-0.10 s (s02b) | |
| Primary readable until | | | | |
| Secondary / follow-through end | | | | |
| Last residue | | | | |
| Fully clear | | | | |
| Loop: entry complete | | | e.g. ORB about 1.05 s | |
| Loop: rhythm (cycles of each layer) | | | e.g. ORB no global beat | |
| Loop: exit complete | | | | |

## Feel (authored values, not reference-derived)
| Tool | Values | Fires at | Observed in sheet |
|---|---|---|---|
| Kit.hitStop / Anim.hitStop | | | |
| Kit.shake | | | |
| Kit.fovPunch | | | |
| Kit.flash | | | |

## Verdict rules
- First visible within 0.033 s of the cue: pass / fail.
- Other events within 0.05 s of plan, or the change is explained in the revision log.
- Parity with a reference whose timing is reconstructed (no authored driver) is "reconstructed parity", not authored
  parity; say so.
