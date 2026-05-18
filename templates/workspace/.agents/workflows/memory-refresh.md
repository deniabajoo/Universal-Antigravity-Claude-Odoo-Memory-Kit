# Memory Refresh

Use the `project-memory-manager` skill.

Task:
Clean and reorganize `.agents/memory`.

Steps:
1. Read all files in `.agents/memory`.
2. Remove duplicates.
3. Move entries to the best file.
4. Mark obsolete entries as deprecated instead of silently deleting them.
5. Check that no secrets are stored.
6. Keep summaries concise.
7. Report changed memory files.

Do not modify business code.
