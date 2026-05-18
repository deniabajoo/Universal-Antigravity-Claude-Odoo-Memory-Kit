# Odoo Trace

Use `odoo-project-architect` and `debug-diagnoser`.

Task:
Trace an Odoo business or technical flow.

Steps:
1. Identify entry point: button, menu action, controller, cron, server action, computed field, onchange, create/write/unlink.
2. Find XML/action/method origins.
3. Follow inheritance and `super()` chain.
4. Identify models, fields, create/write/search/unlink, and side effects.
5. Identify security checks, `sudo()`, and returned action/result.
6. Output a clear flow tree.
7. Suggest debug/log points.

Do not edit files.
