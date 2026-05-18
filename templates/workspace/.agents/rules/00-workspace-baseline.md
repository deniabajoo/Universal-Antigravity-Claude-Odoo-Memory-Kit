# Workspace Baseline Rules

## Project context
- This workspace may be generic or Odoo. Detect project type from `.project-type`.
- If `.project-type` is missing, infer carefully from files, but state uncertainty.
- Do not assume this workspace is Truelogs or any specific project.
- Treat project-specific information as local to this repository only.

## Work style
- Before making changes, inspect relevant files.
- For non-trivial tasks, propose a short plan before editing.
- Prefer minimal, maintainable changes.
- Follow existing patterns and conventions.
- If assumptions are needed, state them clearly.

## Final response after code changes
Always include:
- files changed,
- reason for change,
- risks/edge cases,
- test steps,
- memory updates made or recommended.
