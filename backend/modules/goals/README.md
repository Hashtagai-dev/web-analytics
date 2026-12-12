# goals module

**Owns:** `goals`, `funnels`.

- **Event goals:** match `events.name`. **Page goals:** match `pathname` against the pattern (`*` → `%`, everything else escaped).
- **Conversion rate** = visitors who completed / visitors (same period and filters).
- **Funnels:** per visit (session), ordered steps; a visit reaches step N when it has step N after step N−1. Computed on raw sessions/events (window functions), max 8 steps. Show the visitors per step and the drop-off %.
