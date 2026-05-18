# AGENTS.md — Universal Project Agent Guide

This file is the tool-agnostic entry point for AI coding agents working in this repository.
It should be read by Claude Code, Google Antigravity, and any other assistant before planning or editing.

## Project Identity

- Project name: `{{PROJECT_NAME}}`
- Project type: `{{PROJECT_TYPE}}`
- If this is an Odoo project, read `.odoo-version` before making Odoo-specific assumptions.

## Required Reading Order

Before making non-trivial changes, read:

1. `AGENTS.md`
2. `CLAUDE.md` if present
3. `.project-type`
4. `.odoo-version` if present
5. `.agents/memory/PROJECT.md`
6. `.agents/memory/ARCHITECTURE.md`
7. `.agents/memory/CONVENTIONS.md`
8. `.agents/memory/COMMANDS.md`
9. `.agents/memory/DECISIONS.md`

For Odoo projects, also inspect relevant:

- `__manifest__.py`
- `models/`
- `views/`
- `security/`
- `data/`
- `reports/`
- `controllers/`
- tests if present

## Universal Working Rules

- Respond in Indonesian unless the user asks otherwise.
- Create a concise plan before complex edits.
- Prefer minimal, safe, maintainable changes.
- Inspect related files before modifying code.
- Do not claim tests passed unless the command was actually run.
- Do not run destructive commands without explicit approval.
- Never expose secrets, tokens, passwords, API keys, private keys, database credentials, or customer private data.
- After changes, summarize files changed, reason, risks, and test steps.

## Project Memory

Use `.agents/memory/` as explicit, portable project memory.

Save only stable, useful engineering knowledge, such as:

- architecture decisions
- module responsibilities
- commands for run/test/build/update
- coding conventions
- recurring debugging patterns
- business rules and glossary

Do not save:

- secrets
- tokens
- passwords
- API keys
- private keys
- production credentials
- customer personal/private data

## Compatibility Map

- Claude Code instructions: `CLAUDE.md`, `.claude/`
- Claude Code skills: `.claude/skills/*/SKILL.md`
- Claude Code slash commands: `.claude/commands/*.md`
- Claude Code subagents: `.claude/agents/*.md`
- Antigravity skills: `.agent/skills/` and `.agents/skills/`
- Antigravity workflows: `.agents/workflows/`
- Antigravity rules: `.agents/rules/`
- Shared memory: `.agents/memory/`
