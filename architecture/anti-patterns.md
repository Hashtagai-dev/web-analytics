# Anti-patterns

| Don't | Why it breaks | Do instead |
|---|---|---|
| Cookies or localStorage ids | Consent banners; breaks the privacy promise | A daily-salted hash; accept that "unique" means unique per day |
| Keeping the salt | Hashes become a long-term identifier | Rotate daily, delete the old salt |
| Computing metrics differently in the API, the charts and the CSV | Numbers disagree; trust is lost | One definition (`overview.md`), one query module |
| Counting prerendered or bot pageviews | Inflated numbers | `document.prerendering`, `isbot`, datacenter IP ranges |
| UTC days for a site in Brazil | "Yesterday" is wrong for the owner | The site's time zone in rollups and queries |
| A collector that writes to the DB | Slow sites, lost events | Queue first |
| Third-party script hosts with no fallback | Ad blockers block `*/analytics.js` | Allow a custom domain / first-party proxy path (`/stats/t.js`) |
| A dashboard that refetches every panel on each filter click without caching | Slow | One request per panel with the shared filters; cache by `(site, range, filters)` for 60 s |
| One giant `DashboardPage` | Unreadable | `DashboardPage` composes `TopBar` (`SiteSwitcher`, `DateRangePicker`, `FilterChips`), `KpiRow` → `KpiTile`, `MainChart`, and `BreakdownPanel`s → `BreakdownTable` → `BreakdownRow` |
