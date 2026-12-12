# Design

The tokens and general rules are in `guides/frontend.md`, charts in the shared data-viz
guidance (one hue for magnitude, no dual axes, recessive grid).

- **Calm and dense:**
  - a white or near-black canvas;
  - panels as cards with 1 px borders and 16 px padding;
  - the numbers in tabular figures (`font-variant-numeric: tabular-nums`).
- **Main chart:**
  - a single series in the accent colour with a soft area fill;
  - the previous period in a muted grey dashed line;
  - no legend for one series;
  - a crosshair tooltip.
- **Breakdown rows:**
  - a light accent-tinted bar behind the label proportional to visitors;
  - the label and the numbers stay in text colours, never in the bar colour.
- **Changes:** ▲/▼ with text; green/red only as secondary cues; for "bounce rate" and "visit
  duration" the good direction is explained in the tooltip.
- **Live dot:** a pulsing green dot next to the current visitors (respects
  `prefers-reduced-motion`).
- **Map:** a choropleth in one sequential hue, with a table alternative.
