# Claude Code Compatibility Guide

This kit supports both Google Antigravity and Claude Code.

## Installed Claude Code Structure

```text
CLAUDE.md
AGENTS.md
.claude/
  settings.json
  rules/
  commands/
  agents/
  skills/
```

## Installed Antigravity Structure

```text
.agent/skills/
.agents/skills/
.agents/rules/
.agents/workflows/
.agents/memory/
```

## Compatibility Strategy

The same custom skills are copied to:

```text
.claude/skills/<skill>/SKILL.md
.agent/skills/<skill>/SKILL.md
.agents/skills/<skill>/SKILL.md
```

Workflows are copied to Antigravity as `.agents/workflows/*.md` and to Claude Code as `.claude/commands/*.md`.

Specialized Claude subagents are created in `.claude/agents/*.md`.

Shared project memory remains in `.agents/memory/` so both tools can use the same source of truth.

## Recommended Claude Code Usage

From the project root, run Claude Code and then use:

```text
/project-onboard
/memory-capture
/review
/debug
/odoo-plan
/odoo-review
/odoo-trace
```

You can also ask Claude Code to use a subagent:

```text
Use the odoo-reviewer agent to review my current git diff. Do not edit files.
```

or:

```text
Use the project-onboarding-agent to map this repository and update safe memory.
```

## Important Files

- `CLAUDE.md`: Claude Code project instruction.
- `AGENTS.md`: tool-agnostic agent instruction.
- `.claude/skills`: Claude Code skills.
- `.claude/commands`: Claude Code slash commands.
- `.claude/agents`: Claude Code subagents.
- `.agents/memory`: shared project memory.

## Safety

The generated `.claude/settings.json` allows read-only commands and basic Git inspection commands, and denies obvious destructive Git/file commands. Review it before committing if your team has a different security policy.
