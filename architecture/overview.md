# Overview

```
 site ──<script>──► tracker ──POST /api/event (beacon)──► collector ──► Redis stream ──► worker
                                                     (202, no wait)                     │
         enrich: site check, bot filter, visitor hash (daily salt), geo, UA, source/UTM │
                                                       ┌────────────────────────────────┘
                                                       ▼
                              events (append) + sessions (upsert) ──► rollups ──► stats API ──► dashboard
```

## Metric definitions (the single source)

| Metric | Definition |
|---|---|
| **Unique visitors** | Distinct visitor hashes in the period. Hashes rotate daily, so for ranges longer than a day this counts **visitor-days** summed per day, or distinct per day then summed. Show the note in the UI tooltip |
| **Visits (sessions)** | Groups of one visitor's events with < 30 min between them (`examples/sessions.ts`) |
| **Pageviews** | Events named `pageview` |
| **Views per visit** | Pageviews / visits |
| **Bounce rate** | Visits with exactly one pageview and no interactive custom event / visits |
| **Visit duration** | Average of (last event time − first event time) over visits; bounced visits count as 0 |
| **Entry / exit page** | The first / last pageview's path of a visit |
| **Conversion rate** | Visitors who completed the goal / unique visitors |
| **Current visitors** | Distinct visitors with an event in the last 5 minutes |

## Event flow

1. **Tracker** (`examples/tracker.ts`): `{ site, name, url, referrer, width, props }` by
   `sendBeacon`.
2. **Collector:**
   - rejects unknown sites and bodies > 4 KB;
   - computes `visitorId(dailySalt, site, ip, ua)`;
   - reads the country from the CDN header or GeoIP;
   - drops the IP;
   - `XADD`;
   - answers `202`.
3. **Worker:**
   - bot check;
   - parse the UA → device/browser/OS;
   - `classifySource` (`examples/sources.ts`);
   - `assignSession` (open session in Redis);
   - insert the event;
   - upsert the session (pageviews, exit page, duration, bounce flag).
4. **Rollups** (`rollup_day`) per site per day and dimension.
5. **Stats API** reads rollups for whole days and raw data for today.
