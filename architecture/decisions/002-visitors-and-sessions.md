# 002: Visitors and sessions without cookies

**Status:** accepted

- `visitorId = sha256(dailySalt | siteId | ip | userAgent)` truncated
  (`examples/sessions.ts`).
  - The salt is random, created at 00:00 UTC, kept in Redis for 24 h + a grace period, and
    **never written to disk**.
  - Including `siteId` prevents linking a visitor across sites.
- **Consequences** (shown in the UI help):
  - the same person on two devices = 2 visitors;
  - the same person tomorrow = a new visitor;
  - several people behind one NAT with the same browser = 1 visitor.
- **Sessions:**
  - `session:<visitorId>` in Redis holds `{ id, lastEventAt }` with a 30 min TTL;
  - `assignSession` continues or starts a session;
  - the worker upserts `sessions` (pageviews + 1, `exit_page`, `ended_at`, `is_bounce`).
- **Unique visitors over ranges:** the sum of the daily distinct counts (an overestimate for
  multi-day visitors). Label it "Unique visitors" with a tooltip; this is the accepted industry
  approach for cookieless analytics.
