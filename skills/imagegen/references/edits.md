# Targeted edits

Use when changing part of an existing image, not starting over. Main workflow owns provider/model selection, staging, art direction, inspection, and reporting; this covers only the edit itself.

## Edit

- Keep the source untouched; retain its path and, when invariants matter, the approved prompt/brief. Use the main workflow's current authorized selector (which may differ from the original's)—pass as `model`; never unpinned, never switch provider/route to make an edit succeed without user agreement.
- Prompt names only the requested change, then keep-unchanged invariants explicitly (composition, crop, layout, identity, style, lighting, palette, placement, pose, exclusions), not left to inference. Preserve all in-image text verbatim, sharp, and legible unless the user requests changing specific text: then replace only that text with the exact new wording and preserve every other text element verbatim.
- Call `await media.image.edit(source, prompt, { model: selector })` omitting `outputPath` (stage outside the project); do not overwrite the source or write into the project unless the user asked for that delivery.

## Compare, then at most one correction

- Inspect side-by-side with the source (not only the success message): targeted change done, nothing else drifted; layout/crop/composition, identity/likeness, and exclusions intact; text per above (changed text exact, other text verbatim/legible). Retain before/after and briefs. Name any specific mismatch; do not present a miss as approved.
- Single policy for every branch/output: at most one corrective attempt total, only for a visible, describable defect in an accepted-in-principle result, restating invariants and naming the single defect, within total budget and user authorization. A fresh generation counts as that attempt and needs the same conditions. Then re-inspect and disclose remaining defects; no stacking.
- Never retry on uncertainty about whether a call ran, on a refusal, or on provider/auth failure—report the failure and constraint instead.
