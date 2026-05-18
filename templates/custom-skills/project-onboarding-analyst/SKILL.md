---
name: project-onboarding-analyst
description: Onboard into a new workspace by inspecting structure, docs, config, commands, modules, risks, and initializing `.agents/memory`.
---

# Project Onboarding Analyst Skill

Use this skill when starting work in a new project or when the user asks to learn a repository.

## Steps

1. Read `.project-type` if present.
2. Inspect root files: README, docs, package/dependency files, config examples, scripts.
3. Identify tech stack and project purpose.
4. Identify important directories and modules.
5. Identify test/build/run commands.
6. Identify conventions and risks.
7. For Odoo, inspect `.odoo-version`, addon manifests, models, views, security, data, reports, controllers.
8. Update `.agents/memory` with stable, useful information.
9. Report unknowns clearly.

## Safety

Do not read or print secrets from `.env`, private keys, production configs, or credential files. Mention their existence only in general terms if needed.
