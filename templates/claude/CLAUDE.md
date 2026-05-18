# CLAUDE.md — Project Instructions for Claude Code

Claude Code must use this file as the project-level operating guide.

## Project Identity

- Project name: `{{PROJECT_NAME}}`
- Project type: `{{PROJECT_TYPE}}`
- If `.odoo-version` exists, this repository contains Odoo custom development or Odoo-related code.

## First Things to Read

Before planning or editing, read:

1. `AGENTS.md`
2. `.project-type`
3. `.agents/memory/PROJECT.md`
4. `.agents/memory/ARCHITECTURE.md`
5. `.agents/memory/CONVENTIONS.md`
6. `.agents/memory/COMMANDS.md`
7. `.agents/memory/DECISIONS.md`

For Odoo work, also read:

1. `.odoo-version`
2. `.claude/rules/40-odoo.md`
3. relevant `__manifest__.py` files
4. relevant `models`, `views`, `security`, `data`, `reports`, and `controllers`

## Communication

- Respond in Indonesian unless the user asks otherwise.
- Be practical and direct.
- State assumptions clearly.
- For complex work, create a short plan before editing.
- If a requirement is ambiguous but not blocking, proceed with a safe assumption and mention it.

## Editing Rules

- Prefer minimal, safe, maintainable changes.
- Do not rewrite large parts of the codebase unless necessary.
- Follow existing project patterns unless they are unsafe or clearly wrong.
- Inspect related files before editing.
- Do not modify generated, vendored, or core framework files unless explicitly requested.
- Do not claim tests passed unless they were actually run.

## Safety

Ask before running commands that:

- delete files or directories
- rewrite git history
- reset or clean the repository
- install packages globally
- run database migrations
- update Odoo modules against a non-local database
- affect production/staging infrastructure

Never reveal or store:

- passwords
- tokens
- API keys
- private keys
- production credentials
- customer private data

## Project Memory Protocol

Use `.agents/memory/` as explicit project memory.

Before work:

- Read memory files relevant to the task.
- Use memory to avoid repeating discovery work.

After work:

- If you learned stable project knowledge, propose or apply memory updates.
- Do not save sensitive information.
- Keep memory concise and auditable.

## Preferred Claude Code Assets

Use these when relevant:

- Skills: `.claude/skills/*/SKILL.md`
- Commands: `.claude/commands/*.md`
- Subagents: `.claude/agents/*.md`
- Rules: `.claude/rules/*.md`

For Odoo review, prefer the `odoo-reviewer` subagent or `odoo-review-gate` skill.
For debugging, prefer the `debug-diagnoser` skill or `debug-diagnoser` subagent.
For project onboarding, prefer `/project-onboard`.
