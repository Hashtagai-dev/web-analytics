# infra/

General rules are in `guides/deploy.md`.

| Process | Notes |
|---|---|
| `collector` | Several small instances behind the CDN / load balancer; only Redis + the GeoIP file; no database |
| `worker` | Ingest batches, rollups, reports, retention |
| `api` + `web` | Dashboard |
| `redis` | Event stream, sessions, salts, realtime sets (persistence: AOF every second) |

- **Local:** `docker compose` with `postgres:16` and `redis`; a demo site page that loads the
  tracker; a seed script with 30 days of synthetic events (clearly marked synthetic).
- **GeoIP:** the MaxMind GeoLite2 file downloaded weekly with a license key; mounted read-only.
- **Partitions:** a monthly job creates the next 2 months, and drops the ones beyond the
  retention.
- **Metrics:**
  - collector requests per second and p95;
  - stream lag;
  - batch insert time;
  - rollup duration;
  - events dropped (bots, unknown sites).
