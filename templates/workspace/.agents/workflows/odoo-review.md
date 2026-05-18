# Odoo Review

Use `review-gate` and `odoo-project-architect`.

Task:
Review Odoo changes.

Steps:
1. Read `.odoo-version`.
2. Read relevant memory.
3. Inspect git diff.
4. Review ORM, fields, decorators, create/write/unlink, computed fields, onchange, constraints.
5. Review XML views according to Odoo version.
6. Review manifest dependencies, security, record rules, controllers, reports, data files, and tests.
7. Check `sudo()`, raw SQL, N+1 queries, and migration risks.
8. Provide score 0-100 and grouped findings.

Do not edit files unless explicitly requested.
