# Installation

## Generic project, all targets

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets all
```

## Odoo project, all targets

```bash
bash scripts/install.sh \
  --project-root /path/to/odoo-project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets all
```

## Claude Code only

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets claude
```

## Antigravity only

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets antigravity
```

## Force reinstall kit-managed files

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets all \
  --force
```

## Verify

```bash
bash scripts/verify.sh /path/to/project
```

## After install

- Reload Antigravity workspace if using Antigravity.
- Restart Claude Code session if it was open during install.
- Run `/project-onboard`.
