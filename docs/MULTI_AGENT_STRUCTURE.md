# Multi-Agent Structure

This kit is designed to work with multiple AI coding tools.

## Source of Truth

- Shared instructions: `AGENTS.md`
- Claude instruction: `CLAUDE.md`
- Explicit memory: `.agents/memory/`
- Custom skill templates: `templates/custom-skills/`

## Runtime Targets

### Claude Code

```text
.claude/skills/
.claude/commands/
.claude/agents/
.claude/rules/
CLAUDE.md
```

### Google Antigravity

```text
.agent/skills/
.agents/skills/
.agents/rules/
.agents/workflows/
```

## Why Duplicate Skills?

Different tools scan different directories. The installer copies the same `SKILL.md` folders to all compatible locations so the same project behavior works across tools.

## Recommended Git Policy

Commit these directories if the rules and workflows are part of the project standard:

```text
AGENTS.md
CLAUDE.md
.claude/
.agent/
.agents/rules/
.agents/workflows/
.agents/skills/
.agents/memory/*.md
```

For team projects, review `.agents/memory/` before committing to ensure it contains no sensitive information.
