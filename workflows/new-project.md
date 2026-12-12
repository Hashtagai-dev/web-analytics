# Workflow: new project from this Blueprint

1. **Questionnaire** (`start/questionnaire.md`). Record the answers in
   `specs/000-foundation/spec.md`.
2. **Foundation:**
   - Pick the stack (`start/stack.md`).
   - Scaffold with the official generators.
   - Copy the skeleton READMEs (skill `folder-readmes`).
   - Set up lint, format, tests, CI and docker compose.
3. **Data:** migrations from `data/schema.sql`, plus a seed with realistic sample data.
4. **Slices, in order.** Each one is a spec, then tasks, then verification (`start/spec-driven.md`):
   1. Sites + tracker + collector + pageviews stored.
   2. Dashboard: visitors, pageviews, top pages, sources, countries, devices.
   3. Sessions: visits, bounce rate, duration, entry/exit pages.
   4. Filters (click any row to filter) + comparisons.
   5. Custom events + goals.
   6. Real-time visitors.
   7. Funnels.
   8. Shared links, email reports, CSV export, API.
5. **Verify each slice:**
   - lint, test, build;
   - open every screen in its four states;
   - test permissions with a second user.
6. Then `launch-checklist.md`.
