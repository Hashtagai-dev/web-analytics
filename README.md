# Blueprint: web-analytics

Website analytics that respects privacy:
- a **tracking script under 2 KB**, no cookies, no consent banner needed for basic stats
  (check with your lawyer for your jurisdiction);
- **visitors, visits, pageviews, bounce rate, visit duration**;
- **top pages**, entry and exit pages;
- **sources**: referrers, channels (search, social, email…), UTM campaigns;
- **countries, devices, browsers, operating systems**;
- **custom events** with properties ("Signup", plan = pro), **goals** and **funnels**;
- **real-time** current visitors;
- **shared or public dashboards**, email reports, CSV export;
- many sites per account.

No IP addresses or personal data are stored.

> **You are the agent.** Read `start/how-to-work.md` once. It says how to read this Blueprint
> without wasting tokens, what you may decide alone and how to verify.

## Start here

| The request is… | Read, in this order |
|---|---|
| **A new analytics product** | `start/questionnaire.md` (ask) → `start/spec-driven.md` → `start/stack.md` → `architecture/` → `skeleton/README.md` → `data/` → `api/` → `backend/` → `frontend/` |
| The tracking script | `backend/modules/ingest/examples/tracker.ts` → `architecture/decisions/001-ingestion.md` |
| Visitors without cookies, sessions | `architecture/decisions/002-visitors-and-sessions.md` → `backend/modules/ingest/examples/sessions.ts` |
| Sources, channels, UTM | `backend/modules/ingest/examples/sources.ts` |
| Storage, metrics, scale | `architecture/decisions/003-storage.md` → `data/schema.sql` |
| Goals and funnels | `backend/modules/goals/` |
| The dashboard | `frontend/pages.md` → `frontend/dashboard.md` |

Always read `architecture/overview.md` and `architecture/anti-patterns.md` first.

## Map

```
web-analytics/
├── start/          how to work · questionnaire · stack choices · spec-driven process
├── architecture/   overview · anti-patterns · security · references · decisions/
├── data/           data model + PostgreSQL schema
├── api/            endpoints · real-time
├── backend/        module structure · one README per module · examples of the hard parts
├── frontend/       screens with their components and states · design
├── infra/          processes, environments, deploy
├── skeleton/       the folder tree of the project you will create, with a README per folder
├── guides/         shared engineering guides (UI states, queues, data fetching, components…)
├── skills/         tasks the agent can run (installed into .claude/skills)
└── workflows/      new project · launch checklist
```

## Non-negotiable rules

1. **No cookies, no localStorage identifiers, no IP addresses stored.** Visitors are a hash with a salt that rotates daily and is then deleted.
2. **The collect endpoint answers immediately (202)** and queues the event. It never waits for the database.
3. **Events are append-only;** dashboards read rollups or a column store, never scan raw events per request at scale.
4. **Bots and the site owner's own visits are excluded** (user agent, known datacenter ranges, an opt-out switch).
5. **Every metric has one written definition** (`architecture/overview.md`), used by the API, the charts and the exports alike.
6. **Dashboards use the site's time zone** for days and hours.
7. **Every screen has loading, empty, error and content states** (`guides/ui-states.md`).
8. **Componentize every screen and write human-readable code** (`guides/components.md`):
   - a page composes;
   - repeated items and named UI concepts are components;
   - full names, small functions, no clever one-liners.
9. **If no stack is requested**, use the defaults in `start/stack.md`.
