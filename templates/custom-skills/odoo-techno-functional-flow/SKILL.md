---
name: odoo-techno-functional-flow
description: Run Odoo Techno Functional work end-to-end: requirement intake, functional design, technical discovery, implementation plan, review, testing, documentation, memory, and commit handoff.
---

# Odoo Techno Functional End-to-End Flow

Use this skill for Odoo work that starts from business requirement and may continue through implementation, review, testing, UAT, documentation, memory capture, and commit handoff.

## Token-efficient operating mode

1. Read `.odoo-version` first.
2. Read `CLAUDE.md`, `AGENTS.md`, and relevant `.agents/memory` files.
3. Ask for target addon/model if unknown, but do not block if discovery can identify it.
4. Inspect only relevant addon/module files first.
5. Avoid scanning the whole repo unless dependency or conflict analysis requires it.
6. Use checkpoints before editing code.

## Phases

### Phase 1 — Requirement intake

Return:
- business summary
- actors/user roles
- current process assumption
- target process
- open questions
- acceptance criteria draft

### Phase 2 — Functional analysis

Return:
- functional flow
- UI/menu/button impact
- configuration vs customization
- report/document impact
- security/access expectations

### Phase 3 — Technical discovery

Inspect:
- target addon manifest
- model files
- views
- security files
- data files
- report/controller files if relevant

Return:
- existing implementation
- impacted files
- dependencies
- conflict risks

### Phase 4 — Solution design and implementation plan

Return:
- data model changes
- method strategy
- view strategy
- security strategy
- test strategy
- migration risk
- step-by-step implementation plan

Stop here unless the user approved implementation.

### Phase 5 — Implementation

Implement minimal changes only after approval.

### Phase 6 — Review

Check:
- ORM correctness
- XML syntax for detected Odoo version
- manifest dependencies
- access rights and record rules
- sudo/raw SQL usage
- performance
- migration impact

### Phase 7 — Testing and UAT

Return:
- technical test command
- UAT scenarios
- positive/negative/access/regression cases

### Phase 8 — Handover

Return:
- documentation summary
- memory update proposal or applied update
- suggested commit message

## Standard output for initial run

```markdown
## Requirement Summary
...

## Functional Analysis
...

## Technical Discovery Plan
...

## Impacted Files
...

## Implementation Plan
...

## Security & Access
...

## Test / UAT Plan
...

## Risks & Open Questions
...

## Checkpoint
Menunggu konfirmasi sebelum implementasi.
```
