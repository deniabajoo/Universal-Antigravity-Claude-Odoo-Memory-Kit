# Project Memory Rules

## Memory location
Use `.agents/memory` as the project-local memory bank.

## When to read memory
Before planning, implementing, reviewing, debugging, or documenting a significant task, read relevant memory files first.

## When to update memory
Update project memory when you learn stable information that will help future tasks, such as:
- project structure,
- run/test/build commands,
- architecture decisions,
- business rules,
- module responsibilities,
- debugging root causes,
- conventions,
- integration details.

## Which file to update
- `PROJECT.md`: overall context and purpose.
- `ARCHITECTURE.md`: architecture and integration.
- `DECISIONS.md`: technical decisions and rationale.
- `CONVENTIONS.md`: coding, naming, and workflow conventions.
- `MODULES.md`: important modules/packages/addons and responsibilities.
- `COMMANDS.md`: run/test/lint/build/update commands.
- `DEBUG_LOG.md`: recurring errors and fixes.
- `TODO.md`: follow-up technical tasks.
- `GLOSSARY.md`: business and technical terms.
- `CHANGELOG.md`: notable project changes.

## Memory safety
Never store:
- passwords,
- tokens,
- API keys,
- private keys,
- customer personal data,
- production credentials,
- private environment values.

If a memory item may be sensitive, ask before saving it.

## Memory quality
- Keep entries concise and searchable.
- Include date when useful.
- Prefer durable facts over temporary notes.
- Remove duplicates during `/memory-refresh`.
- Mark obsolete information instead of silently deleting it.
