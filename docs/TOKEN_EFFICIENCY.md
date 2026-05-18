# Token Efficiency Guide

Kit ini sudah dirancang untuk lebih hemat token dengan prinsip **progressive disclosure**.

## Kenapa desain ini hemat token?

1. **Instruksi inti dibuat pendek**
   - `CLAUDE.md`, `AGENTS.md`, dan rules hanya menyimpan aturan yang benar-benar perlu selalu aktif.
   - Detail panjang dipindahkan ke skills, workflows, commands, dan docs.

2. **Skills dipakai on-demand**
   - Skill seperti `odoo-project-architect`, `review-gate`, dan `project-memory-manager` hanya perlu dipakai ketika task relevan.
   - Untuk Claude Code, skill bisa dipanggil langsung dengan slash command atau disebut eksplisit dalam prompt.

3. **Memory dipakai sebagai index**
   - `.agents/memory` berisi ringkasan stabil, bukan dump log atau full diff.
   - Agent diarahkan membaca memory lebih dulu sebelum scan repo.

4. **Workflow punya checkpoint**
   - Task besar dipisah: analysis → design → plan → confirmation → implementation → review → testing.
   - Ini mencegah agent menghabiskan context untuk implementasi yang belum disetujui.

5. **Subagent untuk review/trace besar**
   - Di Claude Code, subagent bisa digunakan untuk membaca banyak file dalam konteks terpisah lalu mengembalikan ringkasan.
   - Ini mengurangi bloat di percakapan utama.

## Aturan praktis

- Jangan minta agent membaca seluruh repo jika hanya butuh satu addon/module.
- Mulai dari memory, lalu file prioritas.
- Minta plan dulu sebelum edit.
- Untuk error, paste traceback relevan saja.
- Untuk log command, gunakan `head`, `tail`, atau `grep`.
- Setelah selesai, simpan ringkasan stabil ke memory.

## Prompt hemat token

```text
Kerjakan dengan mode hemat token.
Baca memory dan file terkait saja.
Jangan scan seluruh repo.
Buat plan dulu dan berhenti sebelum edit file.
Output ringkas dengan assumption, impacted files, risks, dan test steps.
```

## Kapan perlu scan lebih luas?

Scan repo lebih luas boleh dilakukan jika:

- dependency antar addon belum jelas,
- ada konflik inheritance/method override,
- error berasal dari registry/module loading,
- review menyangkut perubahan lintas module,
- user secara eksplisit meminta audit menyeluruh.
