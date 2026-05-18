# Update Guide

## Update installed project from new kit version

Run installer again with `--force`:

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets all \
  --force
```

For Odoo:

```bash
bash scripts/install.sh \
  --project-root /path/to/odoo-project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets all \
  --force
```

## Memory update policy

The installer creates memory files if missing, but does not intentionally overwrite existing memory content. Review `.agents/memory/` manually before replacing it.

## Vendor skill update

To update upstream Odoo skills, replace `vendor/agent-skills/` in the kit with a newer copy, then rerun installer.


## Updating to v2-token-efficient

After replacing the kit folder, run installer with `--force` only if you want to overwrite kit-managed rules/workflows/skills.

Recommended safe update:

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Project" \
  --targets all
```

Then run:

```bash
bash scripts/verify.sh /path/to/project
```

Run `/token-audit` after update to find oversized memory/rules.
