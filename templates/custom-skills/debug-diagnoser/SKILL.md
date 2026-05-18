---
name: debug-diagnoser
description: Diagnose errors, tracebacks, failing tests, and unexpected behavior; update debug memory when reusable.
---

# Debug Diagnoser Skill

Use this skill when the user provides an error, traceback, failing command, failing test, or unexpected behavior.

## Steps

1. Read `DEBUG_LOG.md` and relevant project memory.
2. Classify the error.
3. Identify most likely root cause.
4. Inspect related files.
5. Propose minimal fix.
6. Provide verification command or manual test.
7. Update `DEBUG_LOG.md` if the root cause is useful for future debugging.

## Output

- error category,
- root cause,
- affected files,
- minimal fix,
- verification steps,
- prevention.
