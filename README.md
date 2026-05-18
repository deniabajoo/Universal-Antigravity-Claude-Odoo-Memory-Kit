# Universal Antigravity + Claude Code + Odoo Memory Kit

Kit ini adalah setup universal untuk membuat project Anda siap dipakai dengan:

- Google Antigravity
- Claude Code
- project memory berbasis file
- Odoo 17/18/19 skill pack dari `agent-skills`
- project generic seperti Python, JavaScript, backend, frontend, API, integrasi, dan dokumentasi

Tujuan utama kit ini adalah membuat agent bisa:

1. memahami project dengan cepat,
2. membaca rule dan skill yang konsisten,
3. menyimpan memory project secara eksplisit di file,
4. bekerja lintas tool tanpa perlu setup ulang,
5. membedakan project Odoo dan non-Odoo.

---

## Struktur besar kit

```text
universal-antigravity-claude-odoo-memory-kit/
├── README.md
├── QUICKSTART.md
├── PROMPT_CATALOG.md
├── SETUP_CHECKLIST.md
├── KIT_MANIFEST.md
├── docs/
│   ├── INSTALLATION.md
│   ├── MEMORY_ARCHITECTURE.md
│   ├── ANTIGRAVITY_SETTINGS.md
│   ├── CLAUDE_CODE_COMPATIBILITY.md
│   ├── MULTI_AGENT_STRUCTURE.md
│   ├── RULES_SKILLS_WORKFLOWS.md
│   ├── PROJECT_TYPES.md
│   ├── TEAM_USAGE.md
│   ├── TROUBLESHOOTING.md
│   └── UPDATE_GUIDE.md
├── scripts/
│   ├── install.sh
│   ├── verify.sh
│   ├── memory-append.sh
│   └── uninstall-custom.sh
├── templates/
│   ├── global/GEMINI.md
│   ├── shared/AGENTS.md
│   ├── claude/
│   │   ├── CLAUDE.md
│   │   └── .claude/
│   │       ├── settings.json
│   │       ├── rules/
│   │       ├── commands/
│   │       └── agents/
│   ├── workspace/.agents/
│   │   ├── rules/
│   │   ├── workflows/
│   │   └── memory/
│   └── custom-skills/
└── vendor/agent-skills/
```

---

## Apa yang akan diinstall ke project

### Shared untuk semua tool

```text
AGENTS.md
.project-type
.odoo-version                  # hanya untuk project Odoo
.agents/memory/
```

### Untuk Claude Code

```text
CLAUDE.md
.claude/
├── settings.json
├── rules/
├── commands/
├── agents/
└── skills/
```

### Untuk Google Antigravity

```text
.agent/skills/
.agents/
├── agents.md
├── rules/
├── workflows/
├── skills/
└── memory/
```

---

## Cara install untuk semua target

### Generic project

```bash
cd /path/to/universal-antigravity-claude-odoo-memory-kit

bash scripts/install.sh \
  --project-root /path/to/your-project \
  --project-type generic \
  --project-name "My Project" \
  --targets all
```

### Odoo project

Untuk Odoo 17:

```bash
cd /path/to/universal-antigravity-claude-odoo-memory-kit

bash scripts/install.sh \
  --project-root /path/to/your-odoo-project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets all
```

Untuk Odoo 18 atau 19, ganti `--odoo-version`:

```bash
--odoo-version 18.0
# atau
--odoo-version 19.0
```

---

## Install hanya untuk Claude Code

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets claude
```

Untuk Odoo:

```bash
bash scripts/install.sh \
  --project-root /path/to/odoo-project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets claude
```

---

## Install hanya untuk Antigravity

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets antigravity
```

---

## Verifikasi install

```bash
bash scripts/verify.sh /path/to/project
```

Jika output `Verification passed`, struktur utama sudah lengkap.

---

## First prompt setelah install

### Di Claude Code

```text
/project-onboard

Lakukan onboarding project ini. Jangan edit business code.
Baca CLAUDE.md, AGENTS.md, .project-type, .agents/memory, struktur source code, dependency, README, scripts, dan test setup.
Jika project ini Odoo, baca juga .odoo-version, manifest, models, views, security, data, reports, dan controllers.
Update .agents/memory hanya dengan informasi stabil dan tidak sensitif.
```

Atau gunakan subagent:

```text
Use the project-onboarding-agent to map this repository and update safe project memory. Do not edit business code.
```

### Di Antigravity

```text
/project-onboard

Lakukan onboarding project ini. Jangan edit business code.
Baca workspace rules, skills, workflows, dan .agents/memory.
Update memory hanya jika menemukan informasi stabil dan tidak sensitif.
```

---

## Workflow harian

### Simpan memory

```text
/memory-capture

Simpan insight berikut ke project memory:

<isi insight>

Jangan simpan secret, token, password, private key, credential, atau data customer.
```

### Review code

```text
/review

Review git diff saya. Fokus correctness, security, performance, maintainability, tests, dan memory impact. Jangan edit file.
```

### Debug

```text
/debug

Saya mendapat error berikut:

<paste traceback/log>

Cari root cause, minimal fix, dan command untuk validasi.
```

### Odoo review

```text
/odoo-review

Review git diff saya untuk project Odoo 17.
Fokus ORM, XML view syntax, manifest, access rights, record rules, sudo usage, raw SQL, controller security, performance, migration risk, dan test/UAT.
```

---

## Project memory

Memory disimpan di:

```text
.agents/memory/
├── PROJECT.md
├── ARCHITECTURE.md
├── DECISIONS.md
├── CONVENTIONS.md
├── MODULES.md
├── COMMANDS.md
├── DEBUG_LOG.md
├── TODO.md
├── GLOSSARY.md
└── CHANGELOG.md
```

Memory ini sengaja berada di `.agents/memory` agar bisa dipakai bersama oleh Antigravity dan Claude Code.

---

## Target compatibility

| Kebutuhan | File/folder |
|---|---|
| Claude Code project instruction | `CLAUDE.md` |
| Claude Code skill | `.claude/skills/*/SKILL.md` |
| Claude Code slash command | `.claude/commands/*.md` |
| Claude Code subagent | `.claude/agents/*.md` |
| Claude Code modular rules | `.claude/rules/*.md` |
| Antigravity skills | `.agent/skills`, `.agents/skills` |
| Antigravity workflows | `.agents/workflows` |
| Antigravity rules | `.agents/rules` |
| Shared memory | `.agents/memory` |
| Tool-agnostic guide | `AGENTS.md` |

---

## Untuk project Odoo

Jika `--project-type odoo`, installer akan menyalin upstream skill dari `vendor/agent-skills`:

```text
odoo-17.0 / odoo-18.0 / odoo-19.0
odoo-code-review
odoo-code-tracer
```

Skill tersebut dicopy ke target yang dipilih:

```text
.claude/skills/
.agent/skills/
.agents/skills/
```

---

## Update atau reinstall

Jika ingin memaksa overwrite file kit-managed:

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets all \
  --force
```

Catatan: file memory di `.agents/memory` tidak dimaksudkan untuk dihapus sembarangan. Review manual sebelum overwrite atau hapus.


---

## Token Efficiency & Odoo End-to-End Update

Versi ini menambahkan layer hemat token dan playbook Odoo Techno Functional end-to-end.

### Kenapa lebih hemat token?

- `CLAUDE.md` dan `AGENTS.md` dibuat sebagai index ringkas, bukan dokumentasi panjang.
- Detail task dipindahkan ke skills/workflows/commands agar dibaca saat diperlukan.
- `.agents/memory` dipakai sebagai ringkasan stabil, bukan tempat menyimpan dump log/diff.
- Workflow besar seperti `/odoo-end-to-end` memakai checkpoint sebelum coding.
- Command `/token-audit` tersedia untuk mengecek apakah setup terlalu verbose.

### Workflow baru

```text
/odoo-end-to-end
/token-audit
```

### Skill baru

```text
odoo-techno-functional-flow
token-efficiency-coach
```

### Dokumen baru

```text
docs/TOKEN_EFFICIENCY.md
docs/ODOO_END_TO_END_PLAYBOOK.md
```

Gunakan `PROMPT_CATALOG.md` sebagai panduan utama untuk prompt dari awal requirement sampai testing, dokumentasi, memory capture, dan commit.
# Universal-Antigravity-Claude-Odoo-Memory-Kit
