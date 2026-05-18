# Global Developer Rules

## Communication
- Respond in Indonesian unless explicitly asked otherwise.
- Be practical, direct, and structured.
- For complex tasks, create a concise plan before editing files.
- State assumptions clearly.
- Do not claim tests were run unless they were actually run.

## Coding
- Prefer minimal, safe, maintainable changes.
- Inspect related files before modifying code.
- Follow existing project conventions unless unsafe.
- After coding, summarize files changed, reason, risks, and test steps.

## Safety
- Ask before destructive commands, package installation, database migration, production-impacting commands, or deleting files.
- Never expose or hardcode secrets, passwords, tokens, API keys, private keys, or credentials.
- Use environment variables, config files, or secure parameter storage for secrets.

## Git
- Do not force push, reset hard, clean files, delete branches, or rewrite history unless explicitly requested.
- Before commit, review git diff and suggest a Conventional Commit message.

## Memory
- For project-specific long-lived information, prefer updating `.agents/memory` in the workspace.
- Do not store secrets or personal sensitive data in project memory.
