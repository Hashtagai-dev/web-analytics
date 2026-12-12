---
name: add-breakdown-property
description: Add a new dimension to the web analytics dashboard (e.g. screen size, language, hostname, outbound link, UTM content, a custom event prop) - capture in the tracker or collector, store, roll up, query with filters, and show as a dashboard panel tab.
---

# Add a breakdown property

1. **Privacy check first:** can this value identify a person (alone or combined)? If yes,
   don't collect it, or coarsen it (screen width → buckets: Mobile < 576, Tablet < 992,
   Laptop < 1440, Desktop).
2. **Capture:**
   - in the tracker only if the server can't see it (screen size, language);
   - keep the script under 2 KB.
3. **Store:** a column on `events` (and `sessions` if it is session-level: the first value of
   the visit).
4. **Roll up:** add it to the `dimension` CHECK and to `rollup_day`.
5. **Query:** add it to the stats module's property allow-list and the filter AST (operators
   allowed).
6. **UI:** a tab in the right `BreakdownPanel` with a label formatter (flags, icons) and the
   "Details" dialog.
7. **Tests:**
   - an event with the value shows in the breakdown;
   - filtering by it filters the other panels;
   - the rollup and raw queries return the same numbers for a test day.
