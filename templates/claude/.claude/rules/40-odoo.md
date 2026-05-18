# Claude Rule: Odoo Projects

Apply this only when `.project-type` is `odoo` or `.odoo-version` exists.

## Version Detection

- Read `.odoo-version` first.
- If missing, inspect `__manifest__.py` files and existing syntax before assuming a version.
- Do not mix Odoo 17, 18, and 19 syntax blindly.

## Odoo Development Rules

- Prefer changes inside custom addons.
- Do not modify Odoo core unless explicitly requested.
- Check manifest dependencies.
- Check `models/__init__.py` when adding model files.
- Check `security/ir.model.access.csv` for new models.
- Consider record rules for business data.
- Avoid broad `sudo()` usage.
- Avoid raw SQL unless justified.
- Avoid `search()` inside loops.
- Use batch operations when possible.
- Use specific exceptions such as `UserError`, `ValidationError`, or `AccessError`.

## Odoo 17 Notes

- Do not blindly convert legacy `<tree>` to Odoo 18 `<list>`.
- Verify view syntax against existing project conventions.

## Odoo 18+ Notes

- Prefer `<list>` instead of legacy `<tree>`.
- Avoid legacy `attrs=` and `states=` where Odoo 18 direct expressions are required.
- Prefer direct XML expressions such as `invisible="..."`, `readonly="..."`, and `required="..."`.
- Prefer `aggregator=` over old aggregation attributes when applicable.

## Final Odoo Checklist

- manifest dependencies
- model imports
- access rights
- record rules
- XML inheritance and XPath
- computed field dependencies
- onchange behavior
- performance/N+1 query risk
- migration/update impact
- test or UAT steps
