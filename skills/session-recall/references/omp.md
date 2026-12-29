# Session recall in OMP

Invoke with `/skill:session-recall <question>` or ask the question in ordinary language.

## Find sessions

The main agent reads `help://eval/archive` before using `archive` in Eval. Never parse session JSONL files directly.

Use `sessions` for recent activity or `search` for a topic, including older work. Adapt these JavaScript examples to the requested window:

```js
const scope = { since: "7d", limit: 10 }
const recent = await archive.sessions(scope)
const hits = await archive.search("retry policy", scope)
```

Omit `project` for the current project. Use a project path for another project or `"*"` for a cross-project request. `since` is inclusive and `until` exclusive. `limit` caps returned rows, not the history searched. If the index is catching up, recent messages may be missing.

## Read the evidence

Use the selected session ID and the same time window. Start compact, then inspect the relevant numbered turns:

```js
const overview = await archive.transcript(id, { since: "7d", detail: "brief", budget: 4000 })
const zoom = await archive.transcript(id, {
  since: "7d", turns: [5, 7], budget: 12000,
  detail: { user: "full", assistant: "full", call: "normal", result: "normal", thinking: "omit" }
})
```

Time filters retain whole active turns. Turn ranges include both endpoints. `turns: -1` selects the last turn. Check `detail` and `omitted`: zero dropped records does not guarantee complete text. Narrow the range or increase the character budget if evidence is missing. For exact tool output, select one turn with `result: "full"` before resorting to `archive.messages`.

## Hand off and cite

Give each worker the selected IDs and turn bounds. Workers use `read` on `session://<id>?detail=brief&budget=4000`, then `session://<id>?turns=5&detail=user:full,assistant:full` for a specific turn. Use `scout` to interpret decisions or reconcile conflicting accounts. Use `sonic` to extract explicit dates, commands, or counts.

Cite each finding as `session://<id>?turns=5` with the date and source (user, assistant, or tool result). Report any gaps that affect the finding.