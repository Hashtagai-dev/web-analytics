# <Product name>

<One sentence: whose websites are measured and who reads the dashboard.>

## Run locally

```bash
pnpm install
docker compose -f infra/docker-compose.yml up -d
pnpm db:migrate && pnpm db:seed
pnpm dev
```

## Map

| Folder | What it is |
|---|---|
| `apps/tracker` | The browser script |
| `apps/collector` | Receives events, queues them |
| `apps/worker` | Enriches events, maintains sessions and rollups |
| `apps/api` | Dashboard and stats API |
| `apps/web` | The dashboard |
| `specs/` | What we build and why |

Each folder has its own README. Read it before changing that folder.

## Rules

- No cookies, no IPs stored; visitor hash with daily salt.
- Collector answers 202 and queues.
- One written definition per metric.
- Days in the site time zone.
- Pages compose components. Every screen has loading, empty, error and content states.
