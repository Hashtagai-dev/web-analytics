# Launch checklist

- [ ] Script size < 2 KB gzipped; no cookies or storage set (checked in DevTools).
- [ ] No IP addresses in database, logs or backups (checked).
- [ ] Collector p95 < 30 ms and it keeps accepting events when the database is down (queue).
- [ ] Numbers checked against a hand-computed sample day (visitors, visits, bounce rate, duration).
- [ ] Bot traffic and the owner's own visits are excluded.
- [ ] Dashboard loads a 1-year range in < 1 s for a site with 10M events (or the scale path is in place).
- [ ] Every screen has loading, empty, error and content states. Keyboard and contrast are
      checked.
- [ ] Backups with a tested restore. Error tracking, uptime checks and alerts on failed jobs.
- [ ] `guides/security.md` release checklist is done.
