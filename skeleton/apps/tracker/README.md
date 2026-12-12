# apps/tracker

The browser script. Rules: the Blueprint's `backend/modules/ingest/examples/tracker.ts` and
`architecture/decisions/001-ingestion.md`.

- `src/t.ts` (core) and `src/extensions/` (outbound links, file downloads, hash routing).
- Built with esbuild (`--minify --format=iife`) per variant; a CI check fails when a gzipped
  build exceeds 2 KB.
- No dependencies. No cookies, no storage, except reading the `analytics_ignore` flag.
