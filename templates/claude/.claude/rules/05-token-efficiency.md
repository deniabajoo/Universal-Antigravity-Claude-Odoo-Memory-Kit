# Token Efficiency Rules

- Read memory first, then inspect only relevant files.
- Do not scan the entire repo unless needed or explicitly requested.
- Use checkpointing for large tasks: analysis → plan → approval → implementation → review → testing.
- Keep always-on instructions concise; move details to skills, commands, or memory.
- Avoid returning long logs, full file content, or full diffs unless requested.
- For terminal output, use `head`, `tail`, `grep`, or targeted commands.
- Do not save raw logs/diffs to memory; save concise reusable summaries only.
