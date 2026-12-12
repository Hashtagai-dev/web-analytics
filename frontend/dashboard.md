# Dashboard

```
DashboardPage                 reads site + query state from the URL (period, filters, compare) - shareable links
├── TopBar
│   ├── SiteSwitcher  CurrentVisitors (live dot + count)
│   ├── DateRangePicker       presets + custom; keyboard shortcuts (D, 7, 3, M, Y)
│   ├── CompareToggle
│   └── FilterChips           each active filter as a removable chip; "Clear all"
├── KpiRow → KpiTile ×6       value, change vs previous (▲ green / ▼ red, inverted for bounce rate), click selects the chart metric
├── MainChart                 line/area for the selected metric; previous period as a dashed line; tooltip per bucket
└── PanelGrid (2 columns)
    ├── BreakdownPanel "Sources"   tabs: Channels · Sources · Campaigns
    ├── BreakdownPanel "Pages"     tabs: Top pages · Entry · Exit
    ├── BreakdownPanel "Locations" tabs: Map · Countries · Regions · Cities
    ├── BreakdownPanel "Devices"   tabs: Devices · Browsers · OS
    └── GoalsPanel                 goals with conversions and rate; events with props drill-down
        each panel → BreakdownTable → BreakdownRow (label, horizontal bar behind, visitors, % ) + "Details" (full list dialog with search, sort, CSV)
```

**Behaviour:**
- **Clicking a row adds a filter** (e.g. `source == google`); every panel refetches. The URL
  updates, so back/forward and sharing work.
- **Each panel loads independently** with its own skeleton (5 grey rows); a failing panel shows
  an inline error with Retry, without blocking the others.
- **Numbers:** compact (`12.4k`) with exact values in tooltips; durations as `2m 31s`;
  percentages with one decimal.
- **Empty period:** "No visitors in this period" in the chart area; panels show "No data".
- **Data notes:** an info tooltip on "Unique visitors" explains the daily-hash method.

**Accessibility:**
- every chart has a "View as table" toggle;
- the bars behind rows are decorative (numbers are text);
- change arrows have text ("up 12%").
