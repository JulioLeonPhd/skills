---
name: imagegen
description: Generate raster images in OMP from a text brief, edit or remix supplied images, make cutouts, and deliver project image assets. Use for photographs, illustrations, banners, textures, concept images and mockups. Use native drawing tools for precise diagrams and vector assets.
license: MIT
---

# Direct a single image

Start with the intended placement. If the task requires exact geometry, editable vectors or typeset information, use the native format instead and skip generation. Keep the user's decisions fixed; work on one output unless the user asks for variants.

## Choose the provider and pin the model

1. Before any `media.image` call in this session, read `help://eval/media`, then `help://eval/media.image`. Call media methods from JavaScript eval with `await`. If eval or image generation is unavailable, say what is missing and stop. Leave settings unchanged.
2. The default route is Codex. An explicit provider or model in the request overrides that default; use the route the user named.
3. Before any call, discover the selectors listed for the chosen provider — for Codex, `omp models openai-codex --kind image`. Use OMP authentication.
4. Pin the chosen selector as `model` on every generation and edit call, including follow-up edits. Never make an unpinned call and never retry unpinned.
5. Complete provider/model discovery and pin a selector before submitting any call that takes an input image. If discovery lists no suitable selector, stop before submitting such a call and report the constraint. Authentication or runtime failures may surface only when a call is submitted — possibly after an upload has begun — so report them without claiming nothing was uploaded. Get agreement before switching provider or model; never substitute silently.
6. Once a job is submitted, do not resubmit it if it is refused or its outcome is uncertain (for example a timeout where submission may have happened). Report it instead; a new attempt needs a new instruction.

Keep the requested route and the reported route apart. The selector you submitted is the requested model; report a provider or model only when the result reports it. Never guess the backend from the selector, filename or appearance, and say when the result reports nothing or reports something different.

## Turn the brief into a shot

Fill in only the visual choices that make the image work:

- Decide what the viewer should notice first and where the eye should travel next. Place the focal point and choose a crop that leaves room for surrounding content. Space for copy means quiet space, not generated lettering.
- Give the medium a physical logic. In a photograph, choose a viewpoint and a light source that reveal surface detail. In an illustration, use shape, weight and texture to separate planes within the requested palette.
- Describe the resulting frame directly. Include only requested wording, exactly as supplied. Keep the concept intact.

## Pick the branch

Branches combine: read every reference that applies before the call (for example, a project-asset cutout), and follow all of them.

- **Text only:** no input image was supplied. Use generation (`media.image.gen`). Generation is for text-only briefs; never describe a supplied image into a prompt and regenerate it as a substitute for editing that image.
- **Targeted edit:** an existing image must change in a specific way. Read [references/edits.md](references/edits.md) before the edit call and use the edit method.
- **New work from references:** supplied images guide a new composition rather than being edited directly. Read [references/composition.md](references/composition.md) before the call, then use the edit method with the references, referring to them in order in the prompt.
- **Cutout:** the subject must be isolated with transparency. Read [references/transparency.md](references/transparency.md) before the call.
- **Project asset, or a specified size or encoding:** read [references/delivery.md](references/delivery.md) before choosing options or destinations.

## Stage, inspect, then show or promote

Stage every output outside the project: omit `outputPath` on every generation, edit, reference-based, cutout, and corrective call. Never pass a project destination as `outputPath`.

- **Text only:** call `await media.image.gen(brief, { model: selector, aspectRatio: ratio })` with the composed brief, the full catalog selector discovered above (for example `openai-codex/gpt-image-2` when listed) and the shape chosen for the placement.
- **Edit, new work from references, or cutout:** call `await media.image.edit(...)` as the branch reference directs, with the same pinned `model` selector. Discovery and selection are preflighted above before the call is submitted; an authentication or runtime failure can still surface on submission.

Retain the result and brief, then inspect the rendered staged image — not just the success message — before any correction or promotion.

If inspection finds a visible defect, read [references/edits.md](references/edits.md) and make at most one authorized corrective attempt total per output: a corrective edit, or a fresh generation only when the conditions in `edits.md` are met (visible defect, the user authorized a new generation, and the attempt stays within the agreed budget). Re-inspect the corrective result the same way, name any remaining mismatch rather than presenting the output as approved, and make no further corrective attempts.

- **Preview only:** show the staged output once, giving its actual temporary location, the requested selector and any provider or model the result reported, and any material limitations. Share the exact submitted brief only when asked.
- **Project final:** only when the user wants an asset in the project, promote the inspected staged file — or an inspected converted copy produced outside the project as [references/delivery.md](references/delivery.md) directs — by exclusive copy to the destination the user named or clearly implied: create a new file, re-checking that the name is still free at the moment of the copy and never overwriting. Report the actual promoted path.

## Decide whether it works

Check the returned adjustments and actual staged paths. Compare the focal point, crop, medium, colors, lettering and exclusions against the request. If no usable file arrived, report the failure.
