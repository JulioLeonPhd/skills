# Transparency

Use only for a transparent background or cutout. Prefer native alpha; a painted checkerboard or white field is not transparency. Stage outside the project with `outputPath` omitted; promote only a checked final by exclusive copy (see delivery.md).

## Native alpha first

- Brief: transparent background, no backdrop or ground shadow unless requested; preserve genuine translucency.
- Choose PNG or WebP (never JPEG) and only options the discovered provider/model supports; invent no transparency settings. Do not switch provider/model for alpha without the agreement the main workflow requires.
- If a requested option was dropped or healed, alpha was not obtained: validate the actual decoded file, not the prompt or success message.

## Fallback: authorized external key only

Use only when native alpha is unavailable or fails validation, the main workflow authorizes it, and a suitable specialist keying operation is actually available; invent no operation. Apply only to one simple, opaque subject with a clean hard edge, on one uniform background colour absent from the subject and from its shadows, reflections, and translucency, with no internal transparency to preserve.
Pick an absent colour, generate the centred subject with clear margin on that flat colour, key the exact colour from the decoded staged file, remove edge spill, and keep antialiased semi-transparent pixels only at the silhouette.
Never key glass, transparent plastic, liquids, smoke, hair, fur, feathers, lace, motion-blurred edges, glows, shadows, or reflections: they need native alpha, and destroying semi-transparent pixels is failure. If native alpha cannot be obtained, disclose the limitation or report that a true cutout is unavailable.

## Validate the decoded file

- Subject present, not empty: alpha channel exists and visible subject pixels (alpha > 0) form the intended subject. Reject an all-transparent/empty result. A legitimate translucent foreground may contain no opaque pixels; do not require alpha 255.
- Background clear: corners and surround are alpha 0, the non-transparent bounding box matches the subject, and no background slab, gradient, unrequested shadow, or painted checkerboard remains.
- Intentional openings inspected: alpha 0 inside a mug handle, window, lace opening, or similar shaped opening is expected; flag only unintended holes, speckled interiors, or eroded thin features. For translucent parts, confirm the background shows through.
- Edges antialiased: semi-transparent pixels form a thin silhouette transition; a hard binary edge, coloured halo, or interior fuzz is a defect.
- Both composites checked: composite over light and dark backgrounds and inspect both for fringe, leftover key colour, outlines, and missing transparency.

## Failure and reporting

On failure, do not loop regenerations: at most one authorized corrective attempt total per output, controlled by edits.md. State the route (native or external key), decoded checks, and any limitation; never call an opaque checkerboard image transparent.
