# ingest module

**Owns:** the worker that turns raw collector messages into `events` + `sessions`.

Per event:
1. Bot check (`isbot` + a datacenter IP flag set by the collector).
2. Parse the UA.
3. Keep `pathname` + UTM (+ the site's allowed parameters); drop the rest of the query.
4. `classifySource` (`examples/sources.ts`).
5. `assignSession` (`examples/sessions.ts`) with Redis.
6. Insert the event (`ON CONFLICT DO NOTHING`).
7. Upsert the session (`pageviews`, `events`, `ended_at`, `exit_page`, `interactive`).
8. `ZADD rt:<site>`.

Batched: one multi-row insert per table per batch.
