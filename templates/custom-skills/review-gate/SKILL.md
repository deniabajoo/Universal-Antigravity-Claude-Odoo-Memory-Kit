---
name: review-gate
description: Review diffs or code changes for correctness, security, performance, maintainability, tests, and project-memory consistency.
---

# Review Gate Skill

Use this skill for code review, pre-commit review, PR review, or merge readiness.

## Review dimensions

- Correctness.
- Security.
- Performance.
- Maintainability.
- Error handling.
- Edge cases.
- Test coverage.
- Consistency with `.agents/memory`.
- Compatibility with project conventions.

## Output format

```markdown
## Score
<0-100>

## Blocking issues
- ...

## Important suggestions
- ...

## Nice-to-have
- ...

## Tests to run
- ...

## Suggested commit message
<type(scope): message>

## Memory updates recommended
- ...
```
