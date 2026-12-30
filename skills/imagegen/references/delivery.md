# Deliver a durable file

- Use only when the user asks for a kept file, exact size/encoding, or accepts a preview for keeping. Preview alone: stage outside the project, show it once, and do not promote it silently.
- Stage all media outside the project with `outputPath` omitted; never generate directly to the destination.
- Write the final file only to the destination the user named or clearly implied; if ambiguous, state the path you will use instead of guessing silently.
- No silent loss or overwrite: promote by exclusive no-clobber creation (`O_CREAT|O_EXCL`, never check-then-copy) and fail if the destination exists; on collision choose the next free numbered/versioned name and retry exclusively. Give multiple outputs distinct names; copies and conversions are also no-clobber.
- Prefer the requested encoding/dimensions at generation via supported options; an aspect ratio or resolution tier is not exact pixels until decoded. Read `adjustments`: a healed, dropped, or clamped option may mean the request was not met — carry that into the report, do not bury it.
- Verify the staged file before promotion: independently decode actual dimensions, format, and alpha presence (never trust extension, returned metadata, or a success message) and inspect it visually.
- Only promote the checked staged file, then independently re-decode the final at its own path: confirm it is a separate, non-empty copy that opens correctly, with the staged file left untouched, and visually matches the staged image (same composition/crop, no unintended flattening, stretching, or color shift).
- If generation cannot produce the requested encoding/dimensions, convert locally from the staged original into a new no-clobber file; never convert in place and never regenerate with a different brief.
- Conversion: scale proportionally only; never stretch or crop to force exact dimensions, and never upscale and present it as native resolution — report any shortfall.
- Ratio mismatch: never regenerate independently for it and never crop the focal point away; report requested versus decoded ratio/dimensions and let the user choose the remedy.
- Respect alpha: keep an alpha-capable format (PNG/WebP) for transparent images; flatten only if the user asked or named the background. If the requested format cannot hold alpha, say so and name what flattening would lose.
- Report mismatches precisely (dimensions, format, alpha lost/flattened, dropped adjustments, final path differing from asked for) instead of presenting the file as delivered; offer convert, accept as-is, or a user-authorized corrective attempt per `edits.md`, and let the user choose when the remedy changes the image.
