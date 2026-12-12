---
name: verify-metrics
description: Verify the web analytics numbers - build a small known dataset, compute the expected visitors, visits, bounce rate, duration, top pages and sources by hand, and compare with the stats API (rollups and raw paths) in the site's time zone.
---

# Verify the metrics

1. **Fixture:** a test site in a non-UTC time zone (e.g. `America/Sao_Paulo`) and ~20 events
   written by hand: 4 visitors, 6 visits, one bounce, one visit crossing 30 minutes of
   silence, one event just before and one just after local midnight, one bot.
2. **Expected values:** compute them in a table in the test file, with comments (that is the
   point of the exercise).
3. **Run:** ingest via the worker (not direct inserts), run `rollup_day` for both days.
4. **Compare:**
   - `aggregate`, `timeseries` (day), `breakdown` (page, source, entry page);
   - for the rollup path (complete day) and the raw path (with two filters);
   - they must match exactly.
5. **Also check:**
   - the bot is excluded;
   - the midnight events land on the correct local days;
   - the 31-minute gap creates a new visit.
6. Keep it as an integration test; run it on every change to the stats module or the rollups.
