# Real-time

**Current visitors:**
- `GET /stats/realtime/visitors` → `{ visitors: 12 }`, polled every 10 s while the tab is
  visible;
- or SSE `/stats/realtime/stream` → `event: visitors` every 5 s.

**Source:** a Redis sorted set `rt:<site>` (member = visitor id, score = last event time),
updated by the worker; count = `ZCOUNT` over the last 5 minutes; old members trimmed with
`ZREMRANGEBYSCORE`.

**Real-time view:** the dashboard's "Realtime" period shows the last 30 minutes per minute
(from raw events) and the top pages/sources of the current visitors.
