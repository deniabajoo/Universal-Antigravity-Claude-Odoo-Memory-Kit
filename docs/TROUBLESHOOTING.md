# Troubleshooting

## Claude Code does not see commands

Check:

```bash
ls -la .claude/commands
```

Restart Claude Code if the `.claude` folder was created after the session started.

## Claude Code does not see skills

Check:

```bash
find .claude/skills -maxdepth 2 -name SKILL.md
```

Each skill must be a folder containing `SKILL.md`.

## Claude Code does not use memory

Ask explicitly:

```text
Read .agents/memory before answering. Then update memory only with stable non-sensitive findings.
```

Also check that `CLAUDE.md` and `AGENTS.md` exist.

## Antigravity does not see workflows

Check:

```bash
ls -la .agents/workflows
```

Reload the workspace.

## Odoo skill missing

Check `.odoo-version`:

```bash
cat .odoo-version
```

Then check skill folder:

```bash
find .claude/skills .agent/skills .agents/skills -maxdepth 2 -name SKILL.md | grep odoo
```

Re-run installer with correct version:

```bash
bash scripts/install.sh --project-root /path/to/project --project-type odoo --odoo-version 17.0 --project-name "My Odoo" --targets all --force
```

## Memory contains sensitive data

Remove it manually from `.agents/memory/*.md`, then ask the agent to audit memory:

```text
Audit .agents/memory for secrets or sensitive data. Do not print the secret values. Tell me which files need cleanup.
```
