# features/

| Folder | Routes | Owns |
|---|---|---|
| `sites/` | `/sites` | Sites list, add site + snippet |
| `dashboard/` | `/:site` | The stats dashboard with filters |
| `goals/` | `/:site/settings/goals` | Goals |
| `funnels/` | `/:site/funnels` | Funnels |
| `shared-links/` | `/share/:token` | Public/shared dashboards |
| `settings/` | `/:site/settings/*` | Site settings, members, reports |

Each feature has:
- `<feature>.routes.ts`;
- `pages/` (routed screens: data + four states);
- `components/` (presentational);
- `<feature>.service.ts`.

A feature never imports another feature.
