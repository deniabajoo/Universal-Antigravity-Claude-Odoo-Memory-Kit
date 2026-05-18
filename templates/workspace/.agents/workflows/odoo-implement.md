# Odoo Implement

Use `odoo-project-architect`, `implementation-guard`, and `project-memory-manager`.

Task:
Implement an Odoo change safely.

Steps:
1. Read `.project-type` and `.odoo-version`.
2. Read relevant memory.
3. Inspect target addon: manifest, models, views, security, data, reports, controllers, tests.
4. Create a short plan.
5. Implement minimal changes.
6. Do not edit Odoo core unless explicitly requested.
7. Avoid broad `sudo()` and raw SQL.
8. Check access rights, record rules, manifest dependencies, view inheritance, and performance.
9. Provide update/test command.
10. Update memory if useful.
