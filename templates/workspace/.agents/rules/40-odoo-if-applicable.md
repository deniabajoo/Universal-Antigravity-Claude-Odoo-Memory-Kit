# Odoo Rules If Project Type Is Odoo

Apply these only when `.project-type` is `odoo` or the workspace is clearly an Odoo custom addons project.

## Version detection
- Always read `.odoo-version` first.
- If missing, inspect manifests and project docs before assuming version.
- Do not mix Odoo 17, 18, and 19 syntax.

## General Odoo
- Do not modify Odoo core files unless explicitly requested.
- Prefer custom addon changes.
- Check `__manifest__.py`, models, views, security, data, reports, controllers, and tests when relevant.
- Use Odoo ORM patterns.
- Avoid raw SQL unless ORM cannot solve the requirement; explain why.
- Avoid broad `sudo()` usage. If used, explain the security reason.
- Avoid `search()` inside loops; prefer batch operations or `read_group`.

## Odoo 17 reminder
- Do not blindly apply Odoo 18+ XML syntax to Odoo 17.
- Check existing project syntax before changing views.

## Odoo 18+ reminder
- Prefer `<list>` over legacy `<tree>`.
- Prefer direct XML expressions over legacy `attrs`/`states` where version requires it.
- Use version-appropriate aggregation attributes.

## Review gates
Before finalizing Odoo code, check:
- manifest dependencies,
- access rights,
- record rules,
- XML inheritance XPath,
- computed field dependencies,
- onchange behavior,
- N+1 queries,
- migration risk,
- UAT steps.
