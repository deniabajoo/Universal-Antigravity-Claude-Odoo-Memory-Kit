Use the `odoo-techno-functional-flow` skill.

Run an Odoo Techno Functional end-to-end workflow with checkpointing.

Rules:
1. Read `.odoo-version`, `CLAUDE.md`, `AGENTS.md`, and relevant `.agents/memory` first.
2. Use token-efficient mode: memory first, then relevant files only.
3. Do requirement intake, functional analysis, technical discovery, solution design, and implementation plan.
4. Stop before editing files unless the user explicitly approves implementation.
5. After implementation, do review, test/UAT, documentation, memory capture, and commit suggestion.

Arguments from user:

$ARGUMENTS
