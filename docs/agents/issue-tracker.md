# Issue tracker: GitHub

Use `gh` for issues and specs in `JulioLeonPhd/skills`. Before publishing, verify the target with `gh repo view --json nameWithOwner`.

Use `gh issue create` to publish. Read the body, labels and comments with `gh issue view`. Filter `gh issue list` by state and label. Use `gh issue edit` for labels. Comment with the reason before closing an issue.

Use native sub-issues for parentage and native dependencies for blockers. If unavailable, write `Part of #N` or `Blocked by: #N` in the child body. Start work only when all blockers are closed.

**PRs as a request surface: no.**
