# Recommended Antigravity Settings

Untuk project production atau project Odoo dengan database lokal/remote, gunakan mode aman:

| Setting | Rekomendasi |
|---|---|
| Terminal auto execution | Request review |
| Destructive command | Always ask |
| Package install | Ask |
| Database migration/update module | Ask |
| Non-workspace file access | Off atau ask |
| Artifact review | Ask for review |

Jangan izinkan agent otomatis menjalankan:

```bash
rm -rf
git reset --hard
git clean -fd
git push --force
DROP DATABASE
odoo-bin -u all pada production
```
