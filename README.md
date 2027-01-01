# <img width="100%" src="./assets/readme/hero.svg" alt="Agent skills — Julio León’s field notes on working with AI coding agents">

When I catch myself giving an agent the same instructions twice, I turn them into a skill. I keep those skills here and revise them as I learn what works.

## What I ask my agents

**“Why did we rule out that approach?”**  
[Session recall](skills/session-recall/SKILL.md) traces a decision through past OMP sessions and checks whether a later conversation changed it.

**“Where did we leave off?”**  
[Sitrep](skills/sitrep/SKILL.md) gives me a short briefing on what’s done, what’s blocked, and what to do next. It reports on the work without starting it.

**“Can you show me how this algorithm works on a signal I can plot?”**  
[Write MATLAB walkthrough](skills/write-matlab-walkthrough/SKILL.md) builds a runnable Live Script that shows how to call the algorithm and interpret the results. It requires MATLAB R2025a or later and the `matlab-create-live-script` skill.

**“What would this look like as a watercolor?”**  
[Imagegen](skills/imagegen/SKILL.md) generates a preview from a description or edits a supplied image — Codex by default in OMP 19.9 or later, or the provider you name.

**“Can you OCR, compress, or convert this PDF?”**  
[Stirling PDF](skills/stirling-pdf/SKILL.md) calls a self-hosted Stirling PDF server to compress, OCR, convert, merge, split, rotate, watermark, or password-protect PDFs through its REST API. It reads the server URL and API key from local config files outside the repository.

## Try a skill

Open any `SKILL.md` above to read or adapt the instructions. If your agent discovers skills in `~/.agents/skills`, run this from the repository root to link the whole collection:

```bash
bash scripts/link-skills.sh
```

Edits in this checkout carry through to the linked skills. The script leaves existing files and conflicting links untouched.

---

[Browse all skills](skills/) · [MIT License](LICENSE)
