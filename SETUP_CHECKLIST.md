# Setup Checklist

## Install

- [ ] Extract kit.
- [ ] Run `scripts/install.sh` with correct `--project-root`.
- [ ] Set `--project-type generic` or `--project-type odoo`.
- [ ] If Odoo, set correct `--odoo-version`.
- [ ] Choose `--targets all`, `claude`, or `antigravity`.
- [ ] Run `scripts/verify.sh`.
- [ ] Reload/restart Antigravity or Claude Code.

## Antigravity

- [ ] `.agent/skills` exists.
- [ ] `.agents/rules` exists.
- [ ] `.agents/workflows` exists.
- [ ] `.agents/skills` exists.
- [ ] `.agents/memory` exists.
- [ ] Customizations → Rules workspace refreshed.
- [ ] Customizations → Workflows workspace refreshed.
- [ ] `/project-onboard` works.
- [ ] `/token-audit` works.

## Claude Code

- [ ] `CLAUDE.md` exists.
- [ ] `AGENTS.md` exists.
- [ ] `.claude/commands` exists.
- [ ] `.claude/agents` exists.
- [ ] `.claude/rules` exists.
- [ ] `.claude/skills` exists.
- [ ] `/project-onboard` works.
- [ ] `/odoo-end-to-end` works if Odoo.

## Token Efficiency

- [ ] Always-on files are concise.
- [ ] Memory files contain summaries, not full logs/diffs.
- [ ] Large tasks use plan/checkpoint before coding.
- [ ] Commands use targeted file paths.
- [ ] `token-audit` run at least once per project setup.

## Odoo

- [ ] `.odoo-version` exists.
- [ ] Correct Odoo skill installed: `odoo-17.0`, `odoo-18.0`, or `odoo-19.0`.
- [ ] `odoo-code-review` installed.
- [ ] `odoo-code-tracer` installed.
- [ ] `/odoo-plan`, `/odoo-implement`, `/odoo-review`, `/odoo-trace`, `/odoo-end-to-end` available.
