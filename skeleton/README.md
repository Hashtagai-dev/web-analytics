# skeleton/

The folder tree of the **project you will create**, with the README of each folder at the same
path (`skeleton/apps/api/README.md` → `apps/api/README.md`). `PROJECT_README.md` becomes the
root `README.md`. Skill: `folder-readmes`.

The default stack is shown. For other stacks, keep the same folders and rules
(`start/stack.md` maps them).

```
<project>/
├── README.md                    ← PROJECT_README.md
├── apps/
│   ├── web/                     Angular 20+ dashboard
│   │   └── src/app/
│   │       ├── core/  layout/  shared/ui/
│   │       └── features/        auth, sites, dashboard, goals, funnels, shared-links, settings
│   ├── api/                     NestJS: dashboard API, stats API, shared links
│   ├── collector/               tiny HTTP service: POST /api/event → queue
│   ├── worker/                  enrichment (geo, UA, source), session upserts, rollups, reports
│   └── tracker/                 the browser script (built with esbuild, < 2 KB)
├── packages/
│   ├── shared/                  metric definitions, filter types
│   └── db/
├── e2e/
├── infra/
└── specs/
```
