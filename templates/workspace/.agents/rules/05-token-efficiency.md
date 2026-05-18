# Token Efficiency Rules

- Use progressive disclosure: read memory first, then only files relevant to the task.
- Do not scan the whole repository unless required by the task or explicitly requested.
- For complex work, plan first and stop before editing until confirmed.
- Keep responses structured and concise; avoid dumping long file content, long logs, or full diffs.
- For terminal/log commands, prefer filtered output with `head`, `tail`, `grep`, or targeted paths.
- Save only stable summaries to `.agents/memory`; do not store raw logs, raw diffs, secrets, or temporary notes.
- Prefer workflows and skills for repeatable tasks instead of pasting long instructions repeatedly.
