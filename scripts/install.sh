#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT=""
PROJECT_TYPE="generic"
ODOO_VERSION=""
PROJECT_NAME=""
TARGETS="all"
FORCE="false"

usage() {
  cat <<'EOF'
Usage:
  bash scripts/install.sh --project-root /path/to/project --project-type generic --project-name "Project Name" --targets all
  bash scripts/install.sh --project-root /path/to/project --project-type odoo --odoo-version 17.0 --project-name "Project Name" --targets all

Options:
  --project-root PATH      Target project root
  --project-type TYPE      generic | odoo (default: generic)
  --odoo-version VERSION   17.0 | 18.0 | 19.0, required for odoo
  --project-name NAME      Project display name. Defaults to folder name.
  --targets TARGETS        all | antigravity | claude | antigravity,claude (default: all)
  --force                  Overwrite kit-managed rules/workflows/skills/instructions
  -h, --help               Show this help

What gets installed:
  all / antigravity:
    .agent/skills
    .agents/skills
    .agents/rules
    .agents/workflows
    .agents/memory

  all / claude:
    CLAUDE.md
    .claude/skills
    .claude/commands
    .claude/agents
    .claude/rules
    .claude/settings.json

  all targets also install:
    AGENTS.md
    .project-type
    .odoo-version for Odoo projects
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --project-root) PROJECT_ROOT="$2"; shift 2 ;;
    --project-type) PROJECT_TYPE="$2"; shift 2 ;;
    --odoo-version) ODOO_VERSION="$2"; shift 2 ;;
    --project-name) PROJECT_NAME="$2"; shift 2 ;;
    --targets) TARGETS="$2"; shift 2 ;;
    --force) FORCE="true"; shift ;;
    -h|--help) usage; exit 0 ;;
    *) echo "Unknown argument: $1"; usage; exit 1 ;;
  esac
done

if [[ -z "$PROJECT_ROOT" ]]; then echo "ERROR: --project-root is required"; exit 1; fi
if [[ ! -d "$PROJECT_ROOT" ]]; then echo "ERROR: project root does not exist: $PROJECT_ROOT"; exit 1; fi
if [[ "$PROJECT_TYPE" != "generic" && "$PROJECT_TYPE" != "odoo" ]]; then echo "ERROR: --project-type must be generic or odoo"; exit 1; fi
if [[ "$PROJECT_TYPE" == "odoo" && -z "$ODOO_VERSION" ]]; then echo "ERROR: --odoo-version is required for Odoo projects"; exit 1; fi
if [[ -z "$PROJECT_NAME" ]]; then PROJECT_NAME="$(basename "$PROJECT_ROOT")"; fi

case ",$TARGETS," in
  *,all,*|*,antigravity,*|*,claude,*) ;;
  *) echo "ERROR: --targets must be all, antigravity, claude, or antigravity,claude"; exit 1 ;;
esac

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
KIT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

has_target() {
  local t="$1"
  [[ "$TARGETS" == "all" || ",$TARGETS," == *",$t,"* ]]
}

render_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" && "$FORCE" != "true" ]]; then
    echo "skip existing: $dst"
  else
    local text
    text="$(cat "$src")"
    text="${text//\{\{PROJECT_NAME\}\}/$PROJECT_NAME}"
    text="${text//\{\{PROJECT_TYPE\}\}/$PROJECT_TYPE}"
    text="${text//\{\{ODOO_VERSION\}\}/$ODOO_VERSION}"
    printf '%s\n' "$text" > "$dst"
    echo "installed: $dst"
  fi
}

copy_file() {
  local src="$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" && "$FORCE" != "true" ]]; then
    echo "skip existing: $dst"
  else
    cp "$src" "$dst"
    echo "installed: $dst"
  fi
}

copy_dir() {
  local src="$1" dst="$2"
  if [[ -d "$dst" && "$FORCE" != "true" ]]; then
    echo "skip existing dir: $dst"
  else
    rm -rf "$dst"
    mkdir -p "$(dirname "$dst")"
    cp -R "$src" "$dst"
    echo "installed dir: $dst"
  fi
}

# Baseline files shared by all tools
mkdir -p "$PROJECT_ROOT/.agents/memory"
echo "$PROJECT_TYPE" > "$PROJECT_ROOT/.project-type"
if [[ "$PROJECT_TYPE" == "odoo" ]]; then
  echo "$ODOO_VERSION" > "$PROJECT_ROOT/.odoo-version"
fi
render_file "$KIT_ROOT/templates/shared/AGENTS.md" "$PROJECT_ROOT/AGENTS.md"

# Memory templates: never overwrite memory files
for f in "$KIT_ROOT"/templates/workspace/.agents/memory/*.md; do
  [[ -f "$f" ]] || continue
  dst="$PROJECT_ROOT/.agents/memory/$(basename "$f")"
  if [[ -f "$dst" ]]; then
    echo "keep memory: $dst"
  else
    render_file "$f" "$dst"
  fi
done

# Antigravity target
if has_target antigravity; then
  mkdir -p "$PROJECT_ROOT/.agents/rules" "$PROJECT_ROOT/.agents/workflows" "$PROJECT_ROOT/.agents/skills" "$PROJECT_ROOT/.agent/skills"

  copy_file "$KIT_ROOT/templates/workspace/.agents/agents.md" "$PROJECT_ROOT/.agents/agents.md"

  for f in "$KIT_ROOT"/templates/workspace/.agents/rules/*.md; do
    [[ -f "$f" ]] || continue
    copy_file "$f" "$PROJECT_ROOT/.agents/rules/$(basename "$f")"
  done

  for f in "$KIT_ROOT"/templates/workspace/.agents/workflows/*.md; do
    [[ -f "$f" ]] || continue
    copy_file "$f" "$PROJECT_ROOT/.agents/workflows/$(basename "$f")"
  done

  for d in "$KIT_ROOT"/templates/custom-skills/*; do
    [[ -d "$d" ]] || continue
    name="$(basename "$d")"
    copy_dir "$d" "$PROJECT_ROOT/.agent/skills/$name"
    copy_dir "$d" "$PROJECT_ROOT/.agents/skills/$name"
  done

  if [[ -f "$KIT_ROOT/vendor/agent-skills/rules/coding-style.md" ]]; then
    copy_file "$KIT_ROOT/vendor/agent-skills/rules/coding-style.md" "$PROJECT_ROOT/.agents/rules/90-upstream-coding-style.md"
  fi
  if [[ -f "$KIT_ROOT/vendor/agent-skills/rules/security.md" ]]; then
    copy_file "$KIT_ROOT/vendor/agent-skills/rules/security.md" "$PROJECT_ROOT/.agents/rules/91-upstream-security.md"
  fi
fi

# Claude Code target
if has_target claude; then
  mkdir -p "$PROJECT_ROOT/.claude/skills" "$PROJECT_ROOT/.claude/commands" "$PROJECT_ROOT/.claude/agents" "$PROJECT_ROOT/.claude/rules"
  render_file "$KIT_ROOT/templates/claude/CLAUDE.md" "$PROJECT_ROOT/CLAUDE.md"
  copy_file "$KIT_ROOT/templates/claude/.claude/settings.json" "$PROJECT_ROOT/.claude/settings.json"

  for f in "$KIT_ROOT"/templates/claude/.claude/rules/*.md; do
    [[ -f "$f" ]] || continue
    copy_file "$f" "$PROJECT_ROOT/.claude/rules/$(basename "$f")"
  done

  for f in "$KIT_ROOT"/templates/claude/.claude/commands/*.md; do
    [[ -f "$f" ]] || continue
    copy_file "$f" "$PROJECT_ROOT/.claude/commands/$(basename "$f")"
  done

  for f in "$KIT_ROOT"/templates/claude/.claude/agents/*.md; do
    [[ -f "$f" ]] || continue
    copy_file "$f" "$PROJECT_ROOT/.claude/agents/$(basename "$f")"
  done

  for d in "$KIT_ROOT"/templates/custom-skills/*; do
    [[ -d "$d" ]] || continue
    name="$(basename "$d")"
    copy_dir "$d" "$PROJECT_ROOT/.claude/skills/$name"
  done

  if [[ -f "$KIT_ROOT/vendor/agent-skills/rules/coding-style.md" ]]; then
    copy_file "$KIT_ROOT/vendor/agent-skills/rules/coding-style.md" "$PROJECT_ROOT/.claude/rules/90-upstream-coding-style.md"
  fi
  if [[ -f "$KIT_ROOT/vendor/agent-skills/rules/security.md" ]]; then
    copy_file "$KIT_ROOT/vendor/agent-skills/rules/security.md" "$PROJECT_ROOT/.claude/rules/91-upstream-security.md"
  fi
fi

# Odoo upstream skills for selected targets
if [[ "$PROJECT_TYPE" == "odoo" ]]; then
  ODOO_SKILL="$KIT_ROOT/vendor/agent-skills/skills/odoo-$ODOO_VERSION"
  if [[ -d "$ODOO_SKILL" ]]; then
    if has_target antigravity; then
      copy_dir "$ODOO_SKILL" "$PROJECT_ROOT/.agent/skills/odoo-$ODOO_VERSION"
      copy_dir "$ODOO_SKILL" "$PROJECT_ROOT/.agents/skills/odoo-$ODOO_VERSION"
    fi
    if has_target claude; then
      copy_dir "$ODOO_SKILL" "$PROJECT_ROOT/.claude/skills/odoo-$ODOO_VERSION"
    fi
  else
    echo "WARN: Odoo upstream skill not found: $ODOO_SKILL"
  fi

  for agent in odoo-code-review odoo-code-tracer; do
    if [[ -d "$KIT_ROOT/vendor/agent-skills/agents/$agent" ]]; then
      if has_target antigravity; then
        copy_dir "$KIT_ROOT/vendor/agent-skills/agents/$agent" "$PROJECT_ROOT/.agent/skills/$agent"
        copy_dir "$KIT_ROOT/vendor/agent-skills/agents/$agent" "$PROJECT_ROOT/.agents/skills/$agent"
      fi
      if has_target claude; then
        copy_dir "$KIT_ROOT/vendor/agent-skills/agents/$agent" "$PROJECT_ROOT/.claude/skills/$agent"
      fi
    else
      echo "WARN: upstream agent not found: $agent"
    fi
  done
fi

cat <<EOF

Install complete.
Project root: $PROJECT_ROOT
Project type: $PROJECT_TYPE
Project name: $PROJECT_NAME
Targets: $TARGETS
EOF
if [[ "$PROJECT_TYPE" == "odoo" ]]; then echo "Odoo version: $ODOO_VERSION"; fi
cat <<'EOF'

Next steps:
1. Run: bash scripts/verify.sh /path/to/project
2. Reload your AI workspace/tool.
3. In Antigravity, run /project-onboard.
4. In Claude Code, run /project-onboard or ask: "Use the project-onboarding-agent".
EOF
