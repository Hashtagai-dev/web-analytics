# Endpoints

## Collector (public)

| Method & path | Notes |
|---|---|
| `POST /api/event` | `text/plain` JSON `{ site, name, url, referrer, width, props? }` → `202` (empty). `400` for bad payloads; unknown sites are dropped silently (`202`) so the script never logs errors |
| `GET /t.js` | The script; `Cache-Control: public, max-age=86400`; variants `/t.outbound.js`, `/t.hash.js` |

## Dashboard API (session or shared link token)

All stats routes take the **common query**: `site`, `period` (`day`, `7d`, `30d`, `month`,
`6mo`, `12mo`, `custom`), `date` / `from` / `to`, `filters` (e.g.
`source==google;country==PT;page~/blog/*`), `compare=previous_period`.

| Method & path | Notes |
|---|---|
| `GET /stats/aggregate?metrics=visitors,visits,pageviews,bounce_rate,visit_duration,views_per_visit` | KPI row; with `compare`, each metric has `change` |
| `GET /stats/timeseries?metric=visitors&interval=hour\|day\|week\|month` | Missing buckets filled with 0, in the site time zone |
| `GET /stats/breakdown?property=page\|entry_page\|exit_page\|source\|channel\|utm_campaign\|country\|region\|city\|device\|browser\|os\|event:name\|event:props:<key>&limit=&page=` | Rows with visitors, plus the property-specific metrics |
| `GET /stats/realtime/visitors` | Count in the last 5 min (polled every 10 s, or SSE `/stats/realtime/stream`) |
| `GET /stats/goals` · `GET /stats/funnels/:id` | Conversions; funnel steps with drop-off |
| `GET /stats/export?…` | ZIP of CSVs |

## Management

| Method & path | Notes |
|---|---|
| `GET/POST /sites` · `PATCH/DELETE /sites/:id` | Delete asks for the domain name typed |
| `GET /sites/:id/snippet` · `GET /sites/:id/verify` | Checks that an event arrived in the last 10 min |
| Goals, funnels, members, shared links, API keys | CRUD |

## Error codes the UI must handle

`SITE_NOT_FOUND`, `DOMAIN_TAKEN`, `INVALID_FILTER`, `RANGE_TOO_LARGE`, `NOT_A_MEMBER`,
`SHARED_LINK_PASSWORD_REQUIRED`.
