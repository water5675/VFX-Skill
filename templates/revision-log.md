# Revision log: <EFFECT KEY>

One entry per change that was filmed. Before and after must be **matched**: same `VFXCapture` spec (centre, radius,
frame, isolate), same pass (view, dist, slow, span, backdrop, fov), same effect time. Only the batch id differs.
Revisions without matched evidence do not count toward the "at least one evidence-driven revision" rule.

## Entry template

### R<n>: <short title>  (date, batch before -> batch after)
- **Evidence (what the sheet showed):** <sheet path + cell time + what is wrong, compared with reference sheet path>
- **Diagnosis (cause, from `references/troubleshooting.md`):** <the investigation step that confirmed it>
- **Change:** <exact properties / layers / timings changed; module + line or layer-table rows>
- **Rejected alternatives:** <what was tried or considered and why not (for example "more particles: hides the cause")>
- **Before:** <sheet path, cell time>
- **After:** <sheet path, cell time>
- **Result:** <what improved, what got worse, what is still weaker than the reference>
- **Lesson worth keeping?** <yes: added to `references/lessons-learned.md` / `troubleshooting.md` "From the demos" | no>

## Entries

### R0: primary-shape study
- Read statement:
- Passes filmed (batch id):
- Pass/fail per gate item (read, backdrops, cue frame, frame share, motion):
- Revisions until it passed:
