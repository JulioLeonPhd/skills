# Compose a new image from a subject and a style source

Use when subject and style come from two distinct images, for a new composition—not an edit of either. Follow SKILL.md for provider/model selection; use the current authorized selector, never unpinned.

- Pass each input exactly once in one indexed array; never repeat a file under another path/encoding. Name roles explicitly: `Image 1 is the subject source only: borrow subject identity/defining traits.` and `Image 2 is the style source only: borrow medium, palette, texture, lighting, rendering.` (order assigns roles; neither is the base canvas).
- State what not to borrow from each (the other's framing/background/pose/crop/layout unless requested), that this is a new layout/composition not a retouch, choose aspect ratio for the new composition, carry every exclusion as explicit omission, and keep requested wording exact.
- Ask one focused question only if subject/style roles are indeterminable or borrowed traits materially contradict; otherwise proceed and settle minor aesthetics from the brief.

## Call and inspect

1. Call `media.image.edit` once with the current authorized selector, both inputs in indexed order, and omit `outputPath` (stage outside the project per SKILL.md); never overwrite a source.
2. Inspect against both originals: new layout/framing/background/arrangement; subject traits recognizable; style visibly transferred; exclusions absent; no unintended text; requested wording exact.
3. Confirm originals unchanged—inputs only, never overwritten or regenerated.
4. If a visible defect remains, name the specific mismatch and apply only the single corrective-attempt policy in edits.md (within budget and authorization); otherwise report failure—do not retry independently.
