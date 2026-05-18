# Odoo End-to-End Workflow

Use this workflow for Odoo Techno Functional tasks from requirement intake to testing and handover.

Steps:
1. Read `.odoo-version`, `AGENTS.md`, and relevant `.agents/memory` files.
2. Work in token-efficient mode: read memory first, then only relevant files.
3. Do requirement intake and functional analysis.
4. Do technical discovery on target addon/model only.
5. Produce solution design and implementation plan.
6. Stop before editing files unless the user explicitly confirms implementation.
7. After implementation, run review, test/UAT planning, documentation, memory capture, and commit suggestion.

Output for phase 1-5:
- requirement summary
- assumptions
- functional flow
- impacted model/addon/files
- technical approach
- security/access impact
- test/UAT plan
- risks
- open questions
- confirmation checkpoint

User request:

$ARGUMENTS
