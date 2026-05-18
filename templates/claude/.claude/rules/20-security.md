# Claude Rule: Security and Terminal Safety

- Never expose or save secrets.
- Do not hardcode secrets.
- Use environment variables, config files, or secure platform storage.
- Ask before destructive shell commands.
- Ask before database migrations or Odoo module updates against non-local databases.
- Do not run `git reset --hard`, `git clean`, force push, or branch deletion without explicit approval.
- Prefer read-only investigation commands first.
