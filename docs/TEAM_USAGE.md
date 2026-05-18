# Team Usage

## Yang disarankan commit

```text
.agents/rules/
.agents/workflows/
.agents/skills/
.agents/memory/README.md
.agents/memory/PROJECT.md
.agents/memory/ARCHITECTURE.md
.agents/memory/DECISIONS.md
.agents/memory/CONVENTIONS.md
.agents/memory/MODULES.md
.agents/memory/COMMANDS.md
.agents/memory/GLOSSARY.md
.project-type
.odoo-version
```

## Yang opsional tidak di-commit

```text
.agents/memory/DEBUG_LOG.md
.agents/memory/TODO.md
.agents/memory/LOCAL_ENV.md
.agents/memory/PRIVATE.md
```

## Team policy

- Setiap PR besar harus menjalankan `/review`.
- Setiap keputusan teknis penting harus masuk `DECISIONS.md`.
- Setiap command test/update penting harus masuk `COMMANDS.md`.
- Jangan simpan secret di memory.
