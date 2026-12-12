# Security model

The baseline is in `guides/security.md`. What follows is specific to web analytics.

## Privacy (the product promise)

- **Not stored:**
  - the IP address;
  - the full user agent;
  - cookies or ids from the browser;
  - query strings other than UTM parameters (they may contain emails or tokens): the
    collector keeps `pathname` + UTM only, unless the site allow-lists a parameter.
- **Stored:**
  - the visitor hash (daily);
  - country/region/city;
  - device type, browser and OS (names + major version);
  - referrer domain + path;
  - the page path;
  - custom event names and props.
- **Custom props:** document that sites must not send personal data. The collector drops props
  whose values look like an email or a phone number (a regex) and logs a warning for the site
  owner.
- **Data location:** the region chosen at signup (Q7); backups in the same region.
- **Data policy page** for the site owners' privacy notices.

## Access

| Capability | Owner | Admin | Viewer | Shared link |
|---|---|---|---|---|
| View stats | ✓ | ✓ | ✓ | ✓ (read-only; optional password) |
| Goals, funnels, settings | ✓ | ✓ | — | — |
| Members, delete the site, transfer | ✓ | — | — | — |
| Stats API keys | ✓ | ✓ | — | — |

## Collector abuse

- **Unknown sites:** reject. **The site hostname must match** the page URL's host (or an
  allowed list), so others can't spam your stats.
- **Limits:** a rate limit per IP (in memory, not stored); a body limit of 4 KB; at most 30
  props per event.
- **CORS:** the collector accepts `text/plain` POSTs from any origin (simple requests) and
  returns no data.
