# Odoo Test / UAT Workflow

Create or run an Odoo testing and UAT plan.

Steps:
1. Read `.odoo-version` and relevant memory.
2. Identify target addon, model, user roles, and business flow.
3. Produce technical test commands where possible.
4. Produce UAT scenarios with role, precondition, steps, expected result, negative cases, and regression areas.
5. Keep output concise and avoid scanning unrelated modules.

Return:
- test data setup
- positive scenarios
- negative scenarios
- access rights scenarios
- regression scenarios
- update/test commands
- sign-off checklist

User request:

$ARGUMENTS
