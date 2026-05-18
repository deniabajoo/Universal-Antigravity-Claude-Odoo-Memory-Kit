Trace an Odoo flow.

Steps:
1. Read `.odoo-version` and Odoo memory.
2. Identify the entry point: button, controller, cron, onchange, computed field, server action, or create/write/unlink.
3. Follow XML, Python methods, inherited methods, `super()` chain, database operations, security checks, side effects, and return action.
4. Output a flow tree and suggested debug points.
5. Do not edit files unless explicitly requested.

Flow/request:

$ARGUMENTS
