# backend/

**Read when:** building the collector, the worker, the stats API or the tracker.

```
apps/tracker/src/      t.ts (+ extensions)  → esbuild → < 2 KB
apps/collector/src/    validate → hash → geo → XADD → 202
apps/api/src/modules/
├── sites/  goals/  funnels/  shared-links/  reports/
├── ingest/            worker: bot filter, UA, sources, sessions, inserts
├── stats/             the ONLY place with metric SQL (aggregate, timeseries, breakdown, goals, funnels)
└── realtime/
```

## Examples (the hard parts; type-checked and tested)

| File | Shows |
|---|---|
| `modules/ingest/examples/tracker.ts` | The browser script: beacon, SPA routes, prerender, exclusions, custom events (~1 KB minified) |
| `modules/ingest/examples/sessions.ts` | Daily-salted visitor ids and 30-minute sessions |
| `modules/ingest/examples/sources.ts` | Channel and source from UTM and referrer (search, social, email, paid, referral, direct) |
| `../data/schema.sql` → `rollup_day` | The metric definitions in SQL, in the site's time zone |
