# Safety, Git, and Terminal Rules

## Terminal
Ask before running commands that:
- install packages,
- delete or overwrite files,
- modify databases,
- run migrations,
- affect production,
- change permissions,
- start long-running services.

Prefer read-only commands first.

## Forbidden unless explicitly requested
- `rm -rf`
- `git reset --hard`
- `git clean -fd`
- `git push --force`
- dropping databases
- production migrations
- exposing env files or secrets

## Git
- Do not commit automatically unless explicitly requested.
- Do not push automatically unless explicitly requested.
- Before commit, provide a diff summary and suggested Conventional Commit message.
