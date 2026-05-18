# Prompt Catalog — Universal Antigravity + Claude Code + Odoo Memory Kit

Katalog ini berisi prompt siap pakai untuk **Antigravity**, **Claude Code**, project **Odoo 17/18/19**, dan project generic. Fokus versi ini adalah:

- hemat token melalui progressive disclosure,
- workflow end-to-end untuk Odoo Techno Functional,
- project memory yang eksplisit dan bisa diaudit,
- review/testing yang konsisten sebelum commit.

> Prinsip utama: **Rules = instruksi pendek yang selalu aktif**, **Skills = knowledge detail yang dipakai saat perlu**, **Workflows/Commands = shortcut task berulang**, **Memory = ringkasan stabil, bukan dump file/log**.

---

## A. Best Practice Prompt agar Hemat Token

### A1. Gunakan struktur bertahap

Jangan langsung minta agent membaca seluruh repo dan coding sekaligus. Pakai fase:

1. **Onboard / pahami project**
2. **Analisis kebutuhan**
3. **Design functional + technical**
4. **Plan perubahan file**
5. **Implement minimal**
6. **Review**
7. **Testing/UAT**
8. **Dokumentasi + memory capture**

### A2. Beri scope yang spesifik

Prompt hemat token:

```text
Fokus hanya pada module custom_purchase_approval.
Jangan scan seluruh repo kecuali dependency langsung diperlukan.
Baca file berikut dulu: __manifest__.py, models/purchase_order.py, views/purchase_order_views.xml, security/ir.model.access.csv.
```

Prompt boros token:

```text
Baca seluruh project ini lalu buat fitur approval purchase.
```

### A3. Pakai output format yang jelas

```text
Output maksimal 6 bagian:
1. Assumption
2. Impacted files
3. Implementation plan
4. Risk
5. Test steps
6. Open questions
```

### A4. Minta agent berhenti di checkpoint

```text
Jangan edit file dulu. Berhenti setelah plan dan tunggu konfirmasi saya.
```

Gunakan ini untuk task besar supaya tidak menghabiskan token untuk implementasi yang belum disepakati.

### A5. Batasi log/error

```text
Saya paste traceback utama saja. Jika butuh log tambahan, sebutkan keyword atau 20 baris yang perlu saya ambil.
```

Untuk terminal:

```text
Jika perlu menjalankan command log, gunakan head/tail/grep agar output tidak terlalu panjang.
```

### A6. Gunakan memory sebagai indeks, bukan arsip besar

```text
Simpan hanya keputusan final, command penting, convention, dan error pattern yang reusable.
Jangan simpan full diff, full traceback, full file content, atau data sementara.
```

### A7. Pilih mode kerja sesuai kebutuhan

```text
Untuk task kecil: jawab langsung dengan minimal context.
Untuk task sedang: baca memory + file terkait.
Untuk task besar: gunakan /project-onboard atau /odoo-end-to-end.
Untuk review besar: gunakan subagent reviewer agar hasil kembali sebagai ringkasan.
```

---

## B. Setup & Health Check Prompt

### B1. Cek setup di Claude Code

```text
Baca CLAUDE.md, AGENTS.md, .claude/skills, .claude/commands, .claude/agents, .claude/rules, dan .agents/memory.
Jangan edit file.
Jelaskan secara ringkas:
1. skill yang tersedia
2. command yang tersedia
3. agent yang tersedia
4. rules yang aktif
5. file memory yang tersedia
6. rekomendasi workflow harian untuk project ini
```

### B2. Cek setup di Antigravity

```text
Baca AGENTS.md, .agents/agents.md, .agents/rules, .agents/workflows, .agent/skills, .agents/skills, dan .agents/memory.
Jangan edit file.
Jelaskan struktur agent setup yang aktif di workspace ini dan workflow apa saja yang bisa dipakai.
```

### B3. Audit token-efficiency setup

```text
/token-audit

Audit setup agent project ini dari sisi efisiensi token.
Jangan edit file dulu.
Cek:
- apakah CLAUDE.md terlalu panjang
- apakah rules terlalu banyak atau terlalu verbose
- apakah skill description terlalu overlap
- apakah memory terlalu panjang atau berisi informasi sementara
- apakah workflow sudah memaksa scope dan checkpoint
Berikan rekomendasi perbaikan yang aman.
```

---

## C. Project Memory Prompt

### C1. Onboarding project

```text
/project-onboard

Lakukan onboarding project ini secara hemat token. Jangan edit business code.

Prioritas baca:
1. CLAUDE.md / AGENTS.md / .project-type
2. .agents/memory/README.md, PROJECT.md, ARCHITECTURE.md, COMMANDS.md, CONVENTIONS.md
3. README atau dokumentasi root
4. dependency/config utama
5. struktur folder penting
6. jika Odoo: .odoo-version dan manifest module custom

Output:
- ringkasan project
- struktur penting
- command run/test/update
- risiko atau unknowns
- memory file yang perlu diupdate

Update .agents/memory hanya dengan informasi stabil dan tidak sensitif.
```

Claude Code subagent:

```text
Use the project-onboarding-agent to map this repository and update safe project memory. Do not edit business code. Keep output concise and avoid scanning unrelated folders.
```

### C2. Simpan memory project

```text
/memory-capture

Simpan insight berikut ke project memory:

<isi insight>

Aturan:
- jangan simpan secret, token, password, private key, credential, data customer, full traceback, atau full diff
- keputusan teknis masuk DECISIONS.md
- command masuk COMMANDS.md
- convention masuk CONVENTIONS.md
- error pattern masuk DEBUG_LOG.md
- istilah bisnis masuk GLOSSARY.md
- module responsibility masuk MODULES.md
- buat ringkas, stabil, dan mudah dicari
```

### C3. Refresh memory tanpa boros token

```text
/memory-refresh

Refresh project memory dengan mode hemat token.
Baca hanya:
- .agents/memory/*.md
- README.md
- file dependency/config utama
- manifest Odoo jika project Odoo

Jangan scan seluruh source code kecuali ada memory yang perlu diverifikasi.
Deduplicate memory, ringkas entry yang terlalu panjang, dan beri daftar perubahan.
```

### C4. Cari memory sebelum scan repo

```text
/memory-search

Cari di project memory tentang:
<topik>

Jika tidak ditemukan, baru inspeksi file project yang paling relevan.
Jangan scan seluruh repo.
Berikan jawaban dengan sumber file memory atau file project yang dibaca.
```

---

## D. Prompt Umum Lintas Project

### D1. Planning umum

```text
/plan

Saya ingin menambahkan fitur berikut:

<requirement>

Buat plan dulu. Jangan edit file.
Scope:
- baca memory dan file terkait saja
- jangan scan seluruh repo kecuali diperlukan
- tandai assumption dan open questions

Output:
1. Ringkasan requirement
2. Assumption
3. Impacted files
4. Implementation plan
5. Risiko
6. Test steps
7. Konfirmasi yang dibutuhkan
```

### D2. Implementasi umum

```text
/implement

Implementasikan perubahan berikut:

<requirement>

Aturan:
- ikuti project memory dan conventions
- buat perubahan minimal
- jangan refactor besar kecuali diperlukan
- jangan jalankan command destructive
- setelah edit, berikan summary file changed, reason, risks, dan test steps
- update memory hanya jika ada knowledge stabil baru
```

### D3. Review umum

```text
/review

Review git diff saya.
Jangan edit file.
Fokus:
- correctness
- security
- performance
- maintainability
- edge cases
- tests
- documentation impact
- memory impact

Output:
1. Score 0-100
2. Blocking issues
3. Important suggestions
4. Nice-to-have
5. Tests to run
6. Suggested commit message
```

Claude Code subagent:

```text
Use the review-gatekeeper agent to review my current git diff. Do not edit files. Return only findings, risk level, tests, and suggested commit message.
```

### D4. Debug umum

```text
/debug

Saya mendapat error berikut:

<paste error/traceback/log ringkas>

Tolong cari:
1. error category
2. root cause paling mungkin
3. file/line yang perlu dicek
4. minimal fix
5. command validasi
6. apakah perlu update DEBUG_LOG.md

Jangan edit file dulu kecuali saya minta.
```

### D5. Dokumentasi

```text
/documentation

Buat dokumentasi untuk fitur berikut:

<fitur>

Sertakan:
- overview
- business context
- setup/configuration
- usage
- test/UAT scenario
- limitation
- troubleshooting

Jangan masukkan secret atau detail production sensitif.
```

### D6. Commit helper

```text
/commit

Baca git diff dan git status.
Jangan commit dulu.
Output:
1. Summary perubahan
2. File changed
3. Risiko
4. Test status
5. 3 opsi Conventional Commit message
6. Checklist sebelum commit
```

---

# E. Odoo Techno Functional End-to-End Prompt Playbook

Bagian ini adalah alur kerja lengkap dari **awal kebutuhan bisnis sampai implementasi, review, testing, dokumentasi, memory, dan commit**. Gunakan bertahap agar hemat token dan hasil lebih terkendali.

---

## E0. Setup Odoo Project Context

Pakai saat pertama kali masuk project Odoo.

```text
/project-onboard

Project ini Odoo <17.0/18.0/19.0>.
Lakukan onboarding dengan mode hemat token.

Baca:
- .odoo-version
- AGENTS.md / CLAUDE.md
- .agents/memory/PROJECT.md, ARCHITECTURE.md, MODULES.md, COMMANDS.md, CONVENTIONS.md
- README.md jika ada
- struktur custom addons
- __manifest__.py dari addon custom utama

Jangan edit business code.
Update memory hanya untuk informasi stabil dan tidak sensitif.
Output ringkas:
1. Odoo version
2. Addons penting
3. Command update/test
4. Konvensi module
5. Risiko/unknowns
```

---

## E1. Requirement Intake — Kumpulkan kebutuhan bisnis

Gunakan saat user/business memberi kebutuhan mentah.

```text
/odoo-plan

Saya menerima kebutuhan bisnis berikut:

<ceritakan kebutuhan mentah dari user/business>

Tolong analisis sebagai Odoo Techno Functional Consultant.
Jangan edit file dulu.
Jangan scan seluruh repo dulu; gunakan memory dan asumsi Odoo umum jika cukup.

Output:
1. Ringkasan kebutuhan bisnis
2. Aktor/user role yang terlibat
3. Current process yang kemungkinan berjalan
4. Target process yang diinginkan
5. Data/master/module Odoo yang terdampak
6. Pertanyaan klarifikasi prioritas tinggi
7. Assumption sementara
8. Risiko functional
9. Definisi selesai / acceptance criteria awal
```

Contoh:

```text
/odoo-plan

Kebutuhan bisnis:
Tim Purchase ingin PO dengan amount_total di atas 50 juta tidak bisa langsung dikonfirmasi oleh user biasa. Harus approve dulu oleh Purchase Manager. Setelah approve, PO bisa confirm normal.

Analisis sebagai Odoo Techno Functional Consultant. Jangan edit file dulu.
```

---

## E2. Functional Design — Ubah kebutuhan menjadi desain proses

```text
/odoo-plan

Berdasarkan requirement berikut:

<requirement final / hasil klarifikasi>

Buat functional design Odoo.
Jangan edit file.

Output:
1. Business objective
2. User roles dan hak akses
3. Proposed workflow/state
4. Menu/view/button yang dibutuhkan
5. Field yang dibutuhkan dari sisi user
6. Notifikasi/chatter/activity jika relevan
7. Report/document impact jika ada
8. Configuration vs customization
9. Acceptance criteria
10. UAT scenarios high level
```

---

## E3. Technical Discovery — Cari implementasi existing dengan scope kecil

```text
/odoo-trace

Lakukan technical discovery untuk requirement berikut:

<requirement>

Scope awal:
- target addon: <nama_addon jika sudah tahu>
- model utama: <nama.model>
- cek manifest, models, views, security, data terkait saja

Jangan edit file.
Cari:
1. struktur addon terkait
2. model/field/method existing
3. view inheritance existing
4. security group/access/record rule existing
5. method Odoo standar yang perlu diinherit
6. potensi konflik dengan custom lain
7. file yang akan terdampak
8. unknowns yang perlu konfirmasi
```

Contoh:

```text
/odoo-trace

Technical discovery untuk approval limit purchase.order.
Scope awal: custom_modules/custom_purchase_approval dan module purchase.
Model utama: purchase.order.
Jangan edit file.
```

---

## E4. Solution Design — Functional + Technical design final

```text
/odoo-plan

Buat solution design final untuk requirement berikut:

<requirement final>

Gunakan hasil discovery berikut:
<paste ringkasan discovery jika ada>

Jangan edit file.
Output:
1. Functional flow final
2. Technical approach
3. Data model changes
4. Method override / new methods
5. View changes
6. Security changes
7. Manifest dependency
8. Test strategy
9. Migration/upgrade impact
10. Rollback plan
11. Implementation sequence
```

---

## E5. Implementation Plan Checkpoint — Sebelum coding

```text
/odoo-implement

Saya ingin implementasi requirement berikut:

<requirement final>

Sebelum edit file, buat implementation checklist dulu.

Wajib output:
1. Files to inspect
2. Files likely to change
3. Exact implementation steps
4. Security checklist
5. Odoo version-specific syntax rules
6. Data migration concern
7. Test command/manual test
8. Stop point sebelum coding

Jangan edit file sampai saya konfirmasi.
```

Setelah plan disetujui:

```text
Lanjut implementasi sesuai plan yang sudah disetujui.
Buat perubahan minimal.
Jangan refactor area lain.
Setelah selesai, berikan summary files changed, risiko, dan test steps.
```

---

## E6. Implementation Prompt — Contoh lengkap fitur Purchase Approval Limit

```text
/odoo-implement

Implementasikan fitur approval limit purchase.order untuk Odoo 17.

Requirement final:
- Target addon: custom_purchase_approval
- Jika amount_total > 50000000 dan user bukan Purchase Manager, action_confirm tidak langsung confirm
- PO masuk status waiting_approval
- Purchase Manager bisa approve melalui button Approve
- Setelah approve, PO bisa confirm normal
- Tambahkan field approval_user_id dan approval_date
- Tambahkan chatter tracking jika model sudah inherit mail.thread
- User biasa tidak bisa approve
- Jangan gunakan sudo() kecuali benar-benar diperlukan dan jelaskan alasannya

Scope:
- inspect hanya manifest, models, views, security, data terkait addon target dan purchase.order inheritance
- jangan scan seluruh repo
- ikuti syntax Odoo 17
- buat perubahan minimal

Sebelum edit:
1. tampilkan file yang akan diubah
2. tampilkan plan singkat
3. sebutkan risiko

Setelah edit:
1. summary files changed
2. cara update module
3. manual test steps
4. regression area
5. memory update jika ada knowledge stabil
```

---

## E7. Technical Validation — Setelah implementasi

```text
/odoo-review

Review perubahan yang baru dibuat untuk Odoo <17/18/19>.
Jangan edit file dulu.

Fokus:
- ORM correctness
- field definition
- computed field dependencies jika ada
- create/write/unlink/action method override
- super() usage
- state transition
- XML view syntax sesuai versi Odoo
- XPath robustness
- manifest dependencies
- security group/access/record rules
- sudo() usage
- raw SQL
- performance/N+1 query
- upgrade/migration risk

Output:
1. Score 0-100
2. Blocking issues
3. Important suggestions
4. Nice-to-have
5. Required fixes before testing
6. Test steps
```

Jika ada blocking issue:

```text
Perbaiki hanya blocking issues berikut:

<paste blocking issues>

Jangan ubah hal lain. Setelah selesai, jelaskan diff dan test steps.
```

---

## E8. Testing & UAT Scenario

```text
/odoo-test

Buat test plan dan UAT scenario untuk fitur berikut:

<requirement / fitur yang sudah dibuat>

Output:
1. Test data setup
2. User roles yang dibutuhkan
3. Positive scenarios
4. Negative scenarios
5. Access rights scenarios
6. Regression scenarios
7. Edge cases
8. Command update module/test
9. Expected result per scenario
10. Checklist sign-off UAT
```

Contoh output yang diinginkan:

```text
Scenario: User biasa confirm PO > 50 juta
Role: Purchase User
Precondition: PO amount_total = 60 juta
Steps:
1. Login sebagai Purchase User
2. Buka PO
3. Klik Confirm Order
Expected:
- PO tidak langsung purchase
- state menjadi waiting_approval
- button Approve tidak terlihat untuk user biasa
```

---

## E9. Debug Loop saat Testing Gagal

```text
/debug

Saat testing fitur <nama fitur>, saya mendapat error berikut:

<paste traceback 30-80 baris paling relevan>

Konteks:
- Odoo version: <versi>
- Module: <module>
- Action yang dilakukan: <klik/update/install>
- Expected result: <hasil yang diharapkan>

Tolong analisis:
1. Root cause
2. File/method yang harus dicek
3. Minimal fix
4. Kenapa fix aman
5. Command untuk validasi ulang
6. Apakah DEBUG_LOG.md perlu diupdate

Jangan edit file dulu.
```

Setelah root cause jelas:

```text
Implementasikan minimal fix untuk error tersebut.
Jangan refactor fitur lain.
Setelah selesai, berikan diff summary dan test ulang yang perlu dilakukan.
```

---

## E10. Documentation & Handover

```text
/documentation

Buat dokumentasi handover untuk fitur Odoo berikut:

<fitur>

Sertakan:
1. Business background
2. Functional flow
3. User roles
4. Configuration needed
5. Technical implementation summary
6. Files changed
7. UAT scenarios
8. Known limitations
9. Troubleshooting
10. Rollback note

Gunakan bahasa Indonesia yang jelas untuk tim functional dan developer.
Jangan masukkan secret, credential, atau data customer.
```

---

## E11. Memory Capture setelah selesai

```text
/memory-capture

Simpan ringkasan stabil dari fitur berikut ke project memory:

Fitur: <nama fitur>
Module: <module>
Model utama: <model>
Files changed: <ringkasan>
Business rule final: <aturan bisnis>
Command update/test: <command>
Known issue/fix: <jika ada>

Aturan:
- jangan simpan full diff
- jangan simpan full traceback
- jangan simpan data customer
- simpan ke MODULES.md, DECISIONS.md, COMMANDS.md, DEBUG_LOG.md, atau CHANGELOG.md sesuai konteks
```

---

## E12. Final Review + Commit

```text
/odoo-review

Final review sebelum commit untuk fitur berikut:

<fitur>

Cek git diff dan pastikan:
- tidak ada secret
- tidak ada debug print/log berlebihan
- access rights aman
- view XML valid
- manifest dependency benar
- tidak ada perubahan di luar scope
- test steps sudah jelas
- memory update sudah dilakukan jika perlu

Output:
1. Go/No-Go
2. Blocking issues
3. Test status
4. Final risk level
5. Suggested commit message
```

Kemudian:

```text
/commit

Baca git diff dan buat 3 opsi commit message untuk fitur ini.
Gunakan Conventional Commit.
Jangan commit dulu.
```

---

# F. One-Shot End-to-End Prompt

Gunakan jika ingin agent mengelola seluruh proses dengan checkpoint. Ini tetap hemat token karena agent diminta berhenti di setiap fase besar.

```text
/odoo-end-to-end

Saya ingin mengerjakan fitur Odoo berikut secara end-to-end:

<requirement>

Project context:
- Odoo version: <17.0/18.0/19.0>
- Target addon: <nama_addon atau unknown>
- Model utama: <model atau unknown>

Mode kerja:
- hemat token
- jangan scan seluruh repo; mulai dari memory dan file terkait
- jangan edit file sebelum phase implementation disetujui
- gunakan checkpoint antar fase
- jangan simpan secret atau data customer

Fase yang harus dilakukan:
1. Requirement intake
2. Functional analysis
3. Technical discovery
4. Solution design
5. Implementation plan
6. Tunggu konfirmasi saya
7. Implementasi minimal
8. Review
9. Test/UAT scenario
10. Documentation
11. Memory capture
12. Commit message suggestion

Mulai dari fase 1 sampai 5 dulu, lalu berhenti dan tunggu konfirmasi.
```

---

# G. Prompt Berdasarkan Role Odoo Techno Functional

## G1. Sebagai Functional Consultant

```text
Analisis requirement ini sebagai Odoo Functional Consultant:

<requirement>

Output:
- current process
- target process
- impacted module
- impacted users/groups
- configuration vs customization
- user story
- acceptance criteria
- UAT scenario
- open questions

Jangan bahas code dulu kecuali diperlukan.
```

## G2. Sebagai Technical Consultant

```text
Analisis requirement ini sebagai Odoo Technical Consultant:

<requirement>

Output:
- target addon
- model/field/method
- view/security/data/report impact
- inheritance strategy
- Odoo version-specific syntax
- risk teknis
- test strategy

Jangan edit file dulu.
```

## G3. Sebagai Reviewer

```text
Review perubahan ini sebagai Odoo Techno Functional Reviewer.

Fokus functional:
- apakah proses bisnis terpenuhi
- apakah role/hak akses sesuai
- apakah UI/action jelas
- apakah edge case bisnis tertangani

Fokus technical:
- ORM
- XML view
- security
- performance
- manifest
- testing

Output score, blocking issue, dan go/no-go.
```

---

# H. Prompt Micro untuk Hemat Token

Gunakan prompt kecil ini untuk task cepat.

## H1. Tanya file yang perlu dibaca

```text
Untuk requirement ini, file apa saja yang perlu kamu baca terlebih dahulu? Jangan baca seluruh repo. Beri maksimal 10 file prioritas.
```

## H2. Minta assumption

```text
Sebutkan assumption yang kamu pakai. Jangan implementasi dulu.
```

## H3. Minta risk only

```text
Dari plan ini, sebutkan hanya risiko blocking dan cara mitigasinya.
```

## H4. Minta test only

```text
Buat hanya test scenario dan expected result. Jangan bahas implementasi.
```

## H5. Minta final summary

```text
Ringkas pekerjaan ini dalam 10 bullet: files changed, business impact, test status, dan risk.
```

---

# I. Template Output yang Disarankan

Saat meminta output dari agent, gunakan template ini agar ringkas dan mudah direview:

```text
Gunakan format output berikut:

## Summary
...

## Assumptions
...

## Impacted Files
...

## Plan / Changes
...

## Security & Access
...

## Tests / UAT
...

## Risks
...

## Memory Update
...

## Next Step
...
```

---

# J. Red Flags yang Harus Selalu Dicek di Odoo

Gunakan sebagai tambahan prompt review:

```text
Cek red flags berikut:
- sudo() tanpa alasan jelas
- search() di dalam loop
- raw SQL tanpa parameter binding
- computed field tanpa @api.depends yang lengkap
- override create/write/unlink tanpa super() yang benar
- XML XPath terlalu rapuh
- manifest dependency kurang
- ir.model.access.csv belum ada untuk model baru
- record rule terlalu luas atau terlalu sempit
- controller auth/csrf tidak jelas
- hardcoded company/user/ID
- state transition tidak konsisten
- migration impact tidak disebutkan
```
