# Quickstart

## Install untuk project generic

```bash
bash scripts/install.sh \
  --project-root /path/to/project \
  --project-type generic \
  --project-name "My Project" \
  --targets all
```

## Install untuk project Odoo

```bash
bash scripts/install.sh \
  --project-root /path/to/odoo-project \
  --project-type odoo \
  --odoo-version 17.0 \
  --project-name "My Odoo Project" \
  --targets all
```

Ganti `17.0` menjadi `18.0` atau `19.0` sesuai project.

## Verifikasi

```bash
bash scripts/verify.sh /path/to/project
```

Reload/restart Antigravity atau Claude Code setelah install.

## Prompt pertama

```text
/project-onboard

Lakukan onboarding project ini dengan mode hemat token. Jangan edit business code.
Baca memory, README, dependency, command, struktur folder penting, dan jika Odoo baca .odoo-version serta manifest module custom.
Update memory hanya dengan informasi stabil dan tidak sensitif.
```

## Untuk Odoo end-to-end

```text
/odoo-end-to-end

Saya ingin mengerjakan fitur Odoo berikut secara end-to-end:

<requirement>

Project context:
- Odoo version: 17.0
- Target addon: <addon atau unknown>
- Model utama: <model atau unknown>

Mulai dari requirement intake sampai implementation plan dulu, lalu berhenti sebelum coding.
```

## Audit token

```text
/token-audit

Audit setup agent ini dari sisi efisiensi token. Jangan edit file dulu.
```
