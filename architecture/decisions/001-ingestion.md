# 001: Tracker → collector → stream → worker

**Status:** accepted

- **Tracker** (`examples/tracker.ts`):
  - no cookies;
  - SPA support via `history.pushState` + `popstate`;
  - `sendBeacon` with a `text/plain` body (no CORS preflight);
  - excludes localhost, webdriver and an opt-out flag;
  - prerendered pages counted only when shown;
  - `window.analytics(name, props)` for custom events.
  - Optional extensions as separate builds: outbound link clicks, file downloads, 404 pages,
    hash-based routing.
- **First-party proxy:** document how sites serve the script and the endpoint from their own
  domain (`/stats/t.js`, `/stats/event`) to avoid ad-block lists.
- **Collector:**
  - a stateless, tiny service;
  - the only one that sees the IP, which it uses for the hash, the geo lookup and the rate
    limit, then discards;
  - `XADD events * data <json>` with `MAXLEN ~ 10M`.
- **Worker:** a consumer group; batches of 1,000 events or 1 s; at-least-once. Duplicate
  inserts are tolerated by design (an event id from the collector + `ON CONFLICT DO NOTHING`).
