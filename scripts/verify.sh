#!/usr/bin/env bash
set -euo pipefail
PROJECT_ROOT="${1:-}"
if [[ -z "$PROJECT_ROOT" ]]; then echo "Usage: bash scripts/verify.sh /path/to/project"; exit 1; fi
if [[ ! -d "$PROJECT_ROOT" ]]; then echo "ERROR: not a directory: $PROJECT_ROOT"; exit 1; fi

ok=0
missing=0
check() {
  local p="$PROJECT_ROOT/$1"
  if [[ -e "$p" ]]; then echo "OK   $1"; ok=$((ok+1)); else echo "MISS $1"; missing=$((missing+1)); fi
}

section() { echo; echo "== $1 =="; }

section "Shared baseline"
check ".project-type"
check "AGENTS.md"
check ".agents/memory/PROJECT.md"
check ".agents/memory/DECISIONS.md"
check ".agents/memory/COMMANDS.md"

if [[ -d "$PROJECT_ROOT/.agent" || -d "$PROJECT_ROOT/.agents/workflows" || -d "$PROJECT_ROOT/.agents/rules" || -d "$PROJECT_ROOT/.agents/skills" ]]; then
  section "Antigravity compatibility"
  check ".agents/agents.md"
  check ".agents/rules/00-workspace-baseline.md"
  check ".agents/rules/10-project-memory.md"
  check ".agents/workflows/memory-capture.md"
  check ".agents/workflows/project-onboard.md"
  check ".agents/workflows/token-audit.md"
  check ".agents/workflows/review.md"
  check ".agents/workflows/odoo-end-to-end.md"
  check ".agent/skills/project-memory-manager/SKILL.md"
  check ".agent/skills/token-efficiency-coach/SKILL.md"
  check ".agents/skills/project-memory-manager/SKILL.md"
  check ".agents/skills/token-efficiency-coach/SKILL.md"
fi

if [[ -d "$PROJECT_ROOT/.claude" || -f "$PROJECT_ROOT/CLAUDE.md" ]]; then
  section "Claude Code compatibility"
  check "CLAUDE.md"
  check ".claude/settings.json"
  check ".claude/rules/00-project-baseline.md"
  check ".claude/rules/10-memory.md"
  check ".claude/commands/project-onboard.md"
  check ".claude/commands/token-audit.md"
  check ".claude/commands/memory-capture.md"
  check ".claude/commands/review.md"
  check ".claude/agents/project-onboarding-agent.md"
  check ".claude/agents/review-gatekeeper.md"
  check ".claude/skills/project-memory-manager/SKILL.md"
  check ".claude/skills/token-efficiency-coach/SKILL.md"
  check ".claude/skills/review-gate/SKILL.md"
fi

if [[ -f "$PROJECT_ROOT/.project-type" && "$(cat "$PROJECT_ROOT/.project-type")" == "odoo" ]]; then
  section "Odoo compatibility"
  check ".odoo-version"
  v="$(cat "$PROJECT_ROOT/.odoo-version" 2>/dev/null || true)"
  if [[ -n "$v" ]]; then
    if [[ -d "$PROJECT_ROOT/.agent" || -d "$PROJECT_ROOT/.agents/workflows" || -d "$PROJECT_ROOT/.agents/skills" ]]; then
      check ".agent/skills/odoo-$v/SKILL.md"
      check ".agent/skills/odoo-code-review/SKILL.md"
      check ".agent/skills/odoo-code-tracer/SKILL.md"
      check ".agents/workflows/odoo-review.md"
      check ".agents/workflows/odoo-test.md"
      check ".agents/workflows/odoo-end-to-end.md"
    fi
    if [[ -d "$PROJECT_ROOT/.claude" ]]; then
      check ".claude/skills/odoo-$v/SKILL.md"
      check ".claude/skills/odoo-code-review/SKILL.md"
      check ".claude/skills/odoo-code-tracer/SKILL.md"
      check ".claude/commands/odoo-review.md"
      check ".claude/commands/odoo-test.md"
      check ".claude/commands/odoo-trace.md"
      check ".claude/commands/odoo-end-to-end.md"
      check ".claude/agents/odoo-reviewer.md"
      check ".claude/agents/odoo-tracer.md"
      check ".claude/agents/odoo-techno-functional-consultant.md"
    fi
  fi
fi

echo
if [[ $missing -eq 0 ]]; then
  echo "Verification passed: $ok checks OK."
else
  echo "Verification completed with $missing missing item(s)."
  exit 2
fi
