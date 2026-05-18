Use the `odoo-review-gate` skill.

Review Odoo changes.

Steps:
1. Read `.odoo-version`.
2. Read Odoo rules and memory.
3. Inspect `git diff` or specified files.
4. Review ORM, XML, manifest, security, access rights, record rules, sudo usage, raw SQL, controllers, performance, migration risk, and tests.
5. Return score 0-100, blocking issues, suggestions, risk level, and suggested commit message.

Request:

$ARGUMENTS
