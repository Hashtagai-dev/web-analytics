# features/dashboard

The stats dashboard. Component tree and behaviour: the Blueprint's `frontend/dashboard.md`.

```
dashboard/
├── dashboard.routes.ts
├── query.store.ts            period, filters, compare ⇄ URL query params (signals)
├── stats.client.ts           one method per stats endpoint
├── pages/dashboard-page/
└── components/
    ├── top-bar/  site-switcher/  current-visitors/  date-range-picker/  compare-toggle/  filter-chips/
    ├── kpi-row/  kpi-tile/  main-chart/
    └── panel-grid/  breakdown-panel/  breakdown-table/  breakdown-row/  details-dialog/  goals-panel/  country-map/
```

**Rules:**
- Panels fetch on their own from the shared query.
- `formatMetric` in `shared/` formats every number. Components never format by hand.
