# apps/worker

The background job process (pg-boss by default). Same modules as the API, separate entrypoint.

**Jobs** (`src/jobs/`):
- `events.ingest (batch insert from stream)`
- `salts.rotate (daily)`
- `rollups.hourly`
- `reports.email (weekly/monthly)`
- `events.retention`

**Rules** (`guides/async-work.md`):
- Jobs are idempotent and receive ids, not whole objects.
- Retries with backoff, then a dead-letter state.
- No personal data in payloads or logs.
