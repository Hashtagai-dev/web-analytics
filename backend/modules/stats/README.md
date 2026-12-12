# stats module

**Owns:** every metric query. See the definitions in `architecture/overview.md`.

- **Query plan per request:**
  - complete days without filters → `daily_stats` / `daily_breakdowns`;
  - today or with several filters → raw `sessions` / `events`.
- **Filters** parse into a typed AST (`property`, `operator` `==` `!=` `~` (wildcard), `value`) → SQL with bound parameters; the property names come from an allow-list.
- **Comparisons** run the same query for the previous period and compute the change.
- **Caching:** Redis 60 s, keyed by `(site, query)`, never for today's realtime.
