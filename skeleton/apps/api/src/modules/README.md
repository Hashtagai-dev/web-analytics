# modules/

`sites`, `ingest` (worker), `stats`, `goals`, `realtime`, `shared-links`, `reports` (+ `auth`).
Each one is described in the Blueprint's `backend/modules/<name>/README.md`.

**Rules:** only `stats` contains metric SQL; the definitions live in `architecture/overview.md`.
