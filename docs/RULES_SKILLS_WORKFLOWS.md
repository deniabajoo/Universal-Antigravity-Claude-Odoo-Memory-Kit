# Rules, Skills, Workflows, Commands, and Agents

## Shared

- `AGENTS.md`: tool-agnostic project instruction.
- `.agents/memory/`: explicit memory shared by tools.

## Antigravity

- `.agents/rules/*.md`: workspace rules.
- `.agents/workflows/*.md`: slash workflows.
- `.agent/skills/*/SKILL.md`: skill folders.
- `.agents/skills/*/SKILL.md`: skill folders for compatibility.

## Claude Code

- `CLAUDE.md`: project instruction.
- `.claude/rules/*.md`: modular rules.
- `.claude/commands/*.md`: slash commands.
- `.claude/agents/*.md`: specialized subagents.
- `.claude/skills/*/SKILL.md`: skill folders.
- `.claude/settings.json`: local permission defaults.

## Recommended usage

- Use rules for always-on behavior.
- Use skills for detailed knowledge or repeatable capability.
- Use workflows/commands for manual slash actions.
- Use subagents for specialized, high-context tasks such as review, tracing, debugging, and onboarding.
- Use `.agents/memory` for durable project knowledge.
