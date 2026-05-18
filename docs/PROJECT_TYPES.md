# Project Types

Kit ini mendukung dua mode utama:

## generic

Untuk project umum: Python, JavaScript, API, frontend, data pipeline, dokumentasi, dan sebagainya.

Install:

```bash
bash scripts/install.sh --project-root /path/to/project --project-type generic --project-name "Project Name"
```

## odoo

Untuk project Odoo custom addons.

Install:

```bash
bash scripts/install.sh --project-root /path/to/project --project-type odoo --odoo-version 17.0 --project-name "Project Name"
```

Odoo mode menambahkan:

- `.odoo-version`,
- Odoo rules,
- Odoo workflows,
- Odoo custom skill,
- upstream `odoo-17.0/18.0/19.0` skill jika tersedia.
