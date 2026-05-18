---
name: odoo-project-architect
description: Analyze, plan, implement, review, and trace Odoo custom addon work with version-aware ORM, XML, security, performance, and functional design checks.
---

# Odoo Project Architect Skill

Use this skill for Odoo projects only.

## Version detection

1. Read `.odoo-version` first.
2. If missing, inspect manifests and project docs.
3. Do not mix Odoo version syntax.

## Functional analysis

For Odoo requirements, identify:

- affected apps,
- users and groups,
- menus/views/reports/documents,
- business process impact,
- acceptance criteria,
- UAT scenarios.

## Technical analysis

Check:

- `__manifest__.py`,
- `models/*.py`,
- `views/*.xml`,
- `security/ir.model.access.csv`,
- `security/*.xml`,
- `data/*.xml`,
- `reports/*.xml`,
- `controllers/*.py`,
- tests.

## Odoo safety rules

- Do not edit Odoo core unless explicitly requested.
- Avoid broad `sudo()`.
- Avoid raw SQL unless justified.
- Avoid `search()` in loops.
- Use batch operations.
- Check manifest dependencies.
- Check access rights and record rules.
- Check computed field dependencies.
- Check XML XPath robustness.

## Output for plans

- Functional design.
- Technical design.
- Impacted files.
- Security/access design.
- Test/UAT plan.
- Risks.
- Memory updates.
