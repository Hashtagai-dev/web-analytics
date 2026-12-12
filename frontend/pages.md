# Screens

Every screen lists its components (`guides/components.md`) and its states. The dashboard
details are in `dashboard.md`.

| Route | Components | Loading | Empty | Error |
|---|---|---|---|---|
| `/sites` | `SiteGrid` → `SiteCard` (domain + favicon, visitors sparkline 30 d, current visitors), `AddSiteButton` | Skeleton cards | "Add your first site" | Region error |
| Add site (dialog → page) | `DomainField`, `TimeZoneSelect` (detected), `SnippetBox` (copy), `InstallGuides` (tabs: HTML, Next.js, Angular, WordPress, GTM), `VerifyInstallation` ("Waiting for the first event…" → ✓) | — | — | "No events yet" with troubleshooting tips after 2 min |
| `/:site` | Dashboard (`dashboard.md`) | | | |
| `/:site/funnels/:id` | `FunnelChart` (bars per step with conversion), `FunnelTable` | Skeleton | "Not enough data for this funnel" | Region error |
| `/:site/settings/goals` | `GoalList` → `GoalRow`, `GoalDialog` (event name with suggestions from recent events, or page pattern) | Skeleton rows | "Track what matters: sign-ups, purchases…" | Field errors |
| `/:site/settings/*` | `GeneralSettings` (domain, time zone), `VisibilitySettings` (public, shared links), `MembersTable`, `EmailReports`, `DangerZone` (reset stats, delete) | Skeleton forms | — | Field errors |
| `/share/:token` | Dashboard in read-only mode (no settings), optional `PasswordGate` | | | "This link was removed" |
