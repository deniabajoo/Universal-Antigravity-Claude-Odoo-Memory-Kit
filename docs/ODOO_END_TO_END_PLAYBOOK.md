# Odoo Techno Functional End-to-End Playbook

Playbook ini memandu proses dari kebutuhan bisnis sampai testing dan handover.

## Flow utama

1. Requirement intake
2. Functional analysis
3. Technical discovery
4. Solution design
5. Implementation plan
6. Approval checkpoint
7. Implementation
8. Code review
9. Testing / UAT
10. Debug loop jika gagal
11. Documentation
12. Memory capture
13. Commit message

## Command utama

```text
/odoo-end-to-end
```

Gunakan command ini untuk mengatur semua fase dengan checkpoint.

## Prompt utama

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
- mulai dari memory dan file terkait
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

## Output standar fase 1-5

- Requirement summary
- Assumptions
- User roles
- Functional flow
- Technical discovery summary
- Impacted files
- Implementation steps
- Security checklist
- Testing strategy
- Risks
- Open questions

## Output standar fase akhir

- Files changed
- Functional impact
- Technical impact
- Test result / UAT scenarios
- Risks and rollback
- Memory updated
- Suggested commit message
