---
name: token-efficiency-coach
description: Audit prompts, rules, skills, memory, and workflows for token efficiency; suggest scoped prompts and progressive-disclosure improvements.
disable-model-invocation: true
---

# Token Efficiency Coach Skill

Use this skill when the user asks about saving tokens, reducing context usage, optimizing prompts, cleaning memory, or auditing agent setup.

## Principles

- Keep always-on files short.
- Put task-specific detail in skills and workflows.
- Read memory before scanning source files.
- Use checkpointed phases for large tasks.
- Do not paste full logs, full diffs, or full files unless necessary.
- Use subagents for large review/discovery tasks where available.
- Store stable summaries, not raw context.

## Audit checklist

1. `CLAUDE.md` and `AGENTS.md` length and clarity.
2. Rules verbosity and overlap.
3. Skill descriptions: specific, non-overlapping, short.
4. Memory files: concise, stable, no secrets, no raw logs.
5. Workflows: scope-limited and checkpointed.
6. Prompts: ask for relevant files, not entire repo.
7. Terminal: avoid large output; prefer `head`, `tail`, `grep`.

## Output

```markdown
## Token Efficiency Verdict
<good / needs cleanup / risky>

## Biggest Context Costs
- ...

## Recommended Changes
- ...

## Safer Prompt Rewrite
```text
...
```

## Memory Cleanup Suggestions
- ...
```
