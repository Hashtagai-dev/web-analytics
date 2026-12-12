# Stack: what can be used, and when

## Default: Angular + NestJS + PostgreSQL (rollups) + Redis

| Part | Choice | Notes |
|---|---|---|
| Tracker | **TypeScript → esbuild** (IIFE, minified) | `examples/tracker.ts` (~1 KB minified) |
| Collector | **Fastify** or **Hono**, separate from the API | Validates, adds the visitor hash, `XADD` to Redis, `202` |
| Queue | **Redis Streams** | |
| Storage | **PostgreSQL 16**: `events` + `sessions` partitioned by month, plus daily rollups | Good up to ~10M events per month per instance |
| At scale | **ClickHouse** (what Plausible uses) | `decisions/003` |
| Geo | **MaxMind GeoLite2** (or DB-IP lite), local file, updated weekly | Country, region, city |
| UA parsing | `ua-parser-js` / `bowser` + a bot list (`isbot`) | |
| Dashboard | **Angular 20+**, ECharts (`ngx-echarts`) | |

## Track B: Next.js

Next.js 15+ dashboard (what Umami uses); the collector as a separate route handler on the edge
or a small service. Same storage choices.

## Other languages

| Language | Notes |
|---|---|
| Elixir / Phoenix | Plausible's stack: excellent for high ingest |
| Go | A great collector (fast, tiny memory) |
| Python / Django | Fine for the dashboard; use a separate collector for volume |

## Not recommended

| Option | Why |
|---|---|
| Storing raw IPs or full user agents | Personal data; not needed |
| Cookies / fingerprinting libraries | Needs consent; against the product promise |
| Querying raw events in PostgreSQL for every dashboard view at scale | Slow. Rollups or ClickHouse |
| Writing to the database in the collect request | Latency + data loss when the DB is slow |
