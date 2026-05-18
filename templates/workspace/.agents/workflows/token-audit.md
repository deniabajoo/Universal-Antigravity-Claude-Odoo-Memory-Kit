# Token Audit Workflow

Audit the agent setup and current task for token efficiency.

Check:
1. Whether always-on rules are too verbose.
2. Whether memory files contain unstable or overly long information.
3. Whether workflows force appropriate scope and checkpointing.
4. Whether skills overlap or have vague descriptions.
5. Whether the current prompt asks to scan too much.

Return:
- token risk level
- what is likely consuming context
- recommended cleanup
- safer prompt rewrite

Do not edit files unless explicitly asked.
