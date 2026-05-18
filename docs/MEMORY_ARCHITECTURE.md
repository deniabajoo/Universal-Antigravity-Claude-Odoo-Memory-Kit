# Memory Architecture

## Goals

Project memory harus:

- eksplisit,
- bisa diaudit,
- bisa dibaca agent,
- bisa dipakai team,
- bebas secret,
- tidak terlalu panjang.

## Memory files

| File | Isi |
|---|---|
| `PROJECT.md` | Ringkasan project, stack, tujuan, konteks bisnis |
| `ARCHITECTURE.md` | Arsitektur, dependency, boundary, integration |
| `DECISIONS.md` | Keputusan teknis dan alasan |
| `CONVENTIONS.md` | Coding style dan project convention |
| `MODULES.md` | Mapping module/package/addon penting |
| `COMMANDS.md` | Command run, test, lint, build, update |
| `DEBUG_LOG.md` | Error pattern dan solusinya |
| `TODO.md` | Follow-up teknis |
| `GLOSSARY.md` | Istilah bisnis/teknis |
| `CHANGELOG.md` | Ringkasan perubahan penting oleh agent |

## Capture rule

Simpan memory jika informasi:

- akan berguna di task berikutnya,
- stabil setidaknya beberapa minggu,
- menjelaskan keputusan atau pola project,
- bukan secret atau data sensitif.

Jangan simpan memory jika informasi:

- cuma task sesaat,
- berisi credential,
- hanya preferensi sementara,
- tidak relevan untuk project.
