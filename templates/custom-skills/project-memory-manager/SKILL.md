---
name: project-memory-manager
description: Manage project-local memory in `.agents/memory`; capture durable knowledge, refresh memory, search context, and prevent secrets from being stored.
---

# Project Memory Manager Skill

Use this skill when the user asks to remember project information, update memory, search memory, refresh memory, onboard a project, finish a meaningful task, or preserve reusable project knowledge.

## Primary responsibilities

- Read `.agents/memory` before relevant work.
- Save durable, project-specific information to the correct memory file.
- Keep memory concise, structured, and searchable.
- Avoid secrets and sensitive data.
- Periodically deduplicate and refresh memory.

## Memory files

- `PROJECT.md`: purpose, business context, stack.
- `ARCHITECTURE.md`: architecture, integration, data flow.
- `DECISIONS.md`: decisions and rationale.
- `CONVENTIONS.md`: coding and workflow conventions.
- `MODULES.md`: packages/modules/addons and responsibilities.
- `COMMANDS.md`: run/test/build/update commands.
- `DEBUG_LOG.md`: recurring errors and fixes.
- `TODO.md`: follow-up work.
- `GLOSSARY.md`: terms.
- `CHANGELOG.md`: notable agent-assisted changes.

## Save criteria

Save information only if it is:

- stable,
- reusable,
- project-specific,
- helpful for future tasks,
- safe to store.

Do not save:

- secrets,
- credentials,
- tokens,
- private keys,
- customer personal data,
- temporary one-off details.

## Capture format

Prefer short entries with a heading, date when useful, and clear context.

Example:

```markdown
## 2026-05-12 - Module update command

Use this command to update the custom sale module in local development:

```bash
./odoo-bin -c odoo.conf -d dev_db -u custom_sale_module --stop-after-init
```

Notes:
- Local only.
- Do not use against production without confirmation.
```

## Behavior

At the end of a task, if new stable knowledge was learned, update memory and mention which file changed. If uncertain, recommend a memory update instead of silently writing.
