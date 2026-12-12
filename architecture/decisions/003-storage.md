# 003: PostgreSQL with rollups first, ClickHouse at scale

**Status:** accepted

**PostgreSQL (default, up to ~10M events per month):**
- `events` and `sessions` partitioned by month;
- `daily_stats(site, day, …)` and `daily_breakdowns(site, day, dimension, value, visitors,
  pageviews, visits, bounces, duration)` rebuilt by `rollup_day` (in `data/schema.sql`) every
  hour for today and yesterday;
- the dashboard reads the rollups for complete days and raw tables for today;
- retention = drop old partitions.

**ClickHouse (beyond that):**
- `events` (`MergeTree` ordered by `(site_id, toDate(timestamp), name, pathname)`) and
  `sessions` (`VersionedCollapsingMergeTree` or `ReplacingMergeTree` by session id), as
  Plausible does;
- queries run on raw data directly (ClickHouse scans billions of rows per second);
- PostgreSQL keeps users, sites, goals and settings;
- **the same stats module interface**, so the dashboard doesn't change.

**Filters on rollups:** a dimension filter (e.g. `source = google`) can't be answered from the
per-dimension rollups combined with another dimension. With one filter, use `daily_breakdowns`
for that dimension's totals; with several filters or a custom range within today, query the raw
tables (PostgreSQL) — fine up to the default scale; ClickHouse removes the limit.
