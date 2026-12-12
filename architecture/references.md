# References

What was studied to write this Blueprint, and what was taken. No code was copied.

| Source | Taken |
|---|---|
| [plausible/analytics](https://github.com/plausible/analytics) | Cookieless visitor hash with a daily rotating salt, the < 1 KB script, ClickHouse events + sessions tables, goals, funnels, shared links, the filter-on-click dashboard, metric definitions (bounce rate, visit duration) |
| [umami-software/umami](https://github.com/umami-software/umami) | PostgreSQL/MySQL or ClickHouse storage, website events and sessions, event data (props), Next.js dashboard, share URLs |
| [PostHog web analytics](https://posthog.com/docs/web-analytics) | Channel types from referrer + UTM |
| [GA4 default channel group](https://support.google.com/analytics/answer/9756891) | Channel rules (organic/paid search and social, email, referral, direct) |
| [GoatCounter](https://github.com/arp242/goatcounter) | A minimal PostgreSQL design with stats tables per day |
| [Matomo](https://github.com/matomo-org/matomo) | Archiving (pre-computed reports) for large ranges |
