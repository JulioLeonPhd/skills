---
name: imagegen
description: Create raster previews in OMP when asked to generate a photograph, illustration, banner, texture, concept image or mockup. Use native drawing tools for precise diagrams and vector assets.
license: MIT
---

# Direct a single image

Start with the intended placement. If the task requires exact geometry, editable vectors or typeset information, use the native format instead and skip generation.

## Turn the brief into a shot

Keep the user's decisions fixed. Fill in only the visual choices that make the image work:

- Decide what the viewer should notice first and where the eye should travel next. Place the focal point and choose a crop that leaves room for surrounding content. Space for copy means quiet space, not generated lettering.
- Give the medium a physical logic. In a photograph, choose a viewpoint and a light source that reveal surface detail. In an illustration, use shape, weight and texture to separate planes within the requested palette.
- Describe the resulting frame directly. Include only requested wording, exactly as supplied. Keep the concept intact; develop alternatives or produce variants only on request.

## Generate a preview

1. Read `help://eval/media` and `help://eval/media.image` for this session. If eval or image generation is missing, explain what is unavailable and stop. Leave settings unchanged.
2. Discover Codex image selectors with `omp models openai-codex --kind image`. Use OMP authentication. If there is no suitable selector, the request requires a different route, or authentication fails, report the constraint. Obtain agreement before any provider change; never retry unpinned.
3. In eval, call `await media.image.gen(brief, { model: selector, aspectRatio: ratio })` with the composed brief, full catalog selector (for example `openai-codex/gpt-image-2` when listed) and the shape chosen for the placement. Omit the output path so the preview stays outside the project. Retain the result and brief for inspection.

## Decide whether it works

Check the returned adjustments and actual file paths. Inspect the rendered image, not just the success message. Compare the focal point, crop, medium, colors, lettering and exclusions against the request. If no usable file arrived, report the failure. If the result misses the brief, name the mismatch rather than presenting it as approved.

Show the preview once. Give its actual temporary location, the provider and model as reported, and any material limitations. Distinguish a requested route from an unreported backend. Share the exact submitted brief only when asked.
