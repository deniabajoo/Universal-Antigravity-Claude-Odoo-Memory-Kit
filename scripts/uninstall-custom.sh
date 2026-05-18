#!/usr/bin/env bash
set -euo pipefail
PROJECT_ROOT="${1:-}"
if [[ -z "$PROJECT_ROOT" ]]; then echo "Usage: bash scripts/uninstall-custom.sh /path/to/project"; exit 1; fi
if [[ ! -d "$PROJECT_ROOT" ]]; then echo "ERROR: not a directory: $PROJECT_ROOT"; exit 1; fi

cat <<'EOF'
This script removes kit-managed custom agent assets, but keeps .agents/memory by default.
It does NOT remove upstream Odoo skills automatically.
EOF

read -r -p "Continue? Type YES: " ans
if [[ "$ans" != "YES" ]]; then echo "Cancelled."; exit 0; fi

# Claude Code custom assets
rm -rf "$PROJECT_ROOT/.claude/skills/project-memory-manager" \
       "$PROJECT_ROOT/.claude/skills/project-onboarding-analyst" \
       "$PROJECT_ROOT/.claude/skills/implementation-guard" \
       "$PROJECT_ROOT/.claude/skills/review-gate" \
       "$PROJECT_ROOT/.claude/skills/debug-diagnoser" \
       "$PROJECT_ROOT/.claude/skills/documentation-writer" \
       "$PROJECT_ROOT/.claude/skills/odoo-project-architect"
rm -f "$PROJECT_ROOT/.claude/commands/project-onboard.md" \
      "$PROJECT_ROOT/.claude/commands/memory-capture.md" \
      "$PROJECT_ROOT/.claude/commands/memory-refresh.md" \
      "$PROJECT_ROOT/.claude/commands/memory-search.md" \
      "$PROJECT_ROOT/.claude/commands/plan.md" \
      "$PROJECT_ROOT/.claude/commands/implement.md" \
      "$PROJECT_ROOT/.claude/commands/review.md" \
      "$PROJECT_ROOT/.claude/commands/debug.md" \
      "$PROJECT_ROOT/.claude/commands/test.md" \
      "$PROJECT_ROOT/.claude/commands/documentation.md" \
      "$PROJECT_ROOT/.claude/commands/commit.md" \
      "$PROJECT_ROOT/.claude/commands/odoo-plan.md" \
      "$PROJECT_ROOT/.claude/commands/odoo-implement.md" \
      "$PROJECT_ROOT/.claude/commands/odoo-review.md" \
      "$PROJECT_ROOT/.claude/commands/odoo-trace.md"
rm -f "$PROJECT_ROOT/.claude/agents/project-onboarding-agent.md" \
      "$PROJECT_ROOT/.claude/agents/review-gatekeeper.md" \
      "$PROJECT_ROOT/.claude/agents/debug-diagnoser.md" \
      "$PROJECT_ROOT/.claude/agents/documentation-writer.md" \
      "$PROJECT_ROOT/.claude/agents/odoo-reviewer.md" \
      "$PROJECT_ROOT/.claude/agents/odoo-tracer.md" \
      "$PROJECT_ROOT/.claude/agents/odoo-architect.md"

# Antigravity custom assets
rm -rf "$PROJECT_ROOT/.agent/skills/project-memory-manager" \
       "$PROJECT_ROOT/.agent/skills/project-onboarding-analyst" \
       "$PROJECT_ROOT/.agent/skills/implementation-guard" \
       "$PROJECT_ROOT/.agent/skills/review-gate" \
       "$PROJECT_ROOT/.agent/skills/debug-diagnoser" \
       "$PROJECT_ROOT/.agent/skills/documentation-writer" \
       "$PROJECT_ROOT/.agent/skills/odoo-project-architect" \
       "$PROJECT_ROOT/.agents/skills/project-memory-manager" \
       "$PROJECT_ROOT/.agents/skills/project-onboarding-analyst" \
       "$PROJECT_ROOT/.agents/skills/implementation-guard" \
       "$PROJECT_ROOT/.agents/skills/review-gate" \
       "$PROJECT_ROOT/.agents/skills/debug-diagnoser" \
       "$PROJECT_ROOT/.agents/skills/documentation-writer" \
       "$PROJECT_ROOT/.agents/skills/odoo-project-architect"

echo "Custom assets removed. Memory files were kept."
