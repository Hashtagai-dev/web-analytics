# Data model

```
users *─* sites (site_members) · sites 1─* goals · funnels (steps) · shared_links · api_keys
sites 1─* events (partitioned) · sessions (partitioned) · daily_stats · daily_breakdowns
```

| Entity | Key fields | Rules |
|---|---|---|
| **sites** | `domain` unique, `time_zone`, `allowed_hosts`, `allowed_query_params`, `public`, `retention_days` | |
| **events** | `site_id`, `ts`, `event_id`, `session_id`, `visitor_id`, `name`, `pathname`, `hostname`, `referrer_domain`, `referrer_path`, `channel`, `source`, `utm_*`, `country`, `region`, `city`, `device`, `browser`, `os`, `props` jsonb | Partitioned by month; `(site_id, ts)` index |
| **sessions** | `site_id`, `session_id`, `visitor_id`, `started_at`, `ended_at`, `pageviews`, `events`, `entry_page`, `exit_page`, `is_bounce`, `channel`, `source`, `utm_*`, `country`, `device`, `browser`, `os` | One row per visit, upserted |
| **daily_stats** | `site_id`, `day`, `visitors`, `visits`, `pageviews`, `bounces`, `total_duration_s` | |
| **daily_breakdowns** | `site_id`, `day`, `dimension`, `value`, the same counters | |
| **goals** | `site_id`, `kind` event/page, `event_name` or `page_pattern`, `display_name`, `revenue_currency` | |
| **funnels** | `site_id`, `name`, `steps` (ordered goal ids, 2–8) | |
| **shared_links** | `site_id`, `token_hash`, `name`, `password_hash`, `revoked_at` | |
