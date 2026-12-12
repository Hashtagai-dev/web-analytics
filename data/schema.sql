-- web-analytics: PostgreSQL 16 reference schema (default scale; see decisions/003 for ClickHouse).
CREATE EXTENSION IF NOT EXISTS citext;

CREATE OR REPLACE FUNCTION gen_uuid_v7() RETURNS uuid AS $$
  SELECT encode(set_bit(set_bit(overlay(uuid_send(gen_random_uuid()) PLACING
    substring(int8send(floor(extract(epoch FROM clock_timestamp()) * 1000)::bigint) FROM 3)
    FROM 1 FOR 6), 52, 1), 53, 1), 'hex')::uuid;
$$ LANGUAGE sql VOLATILE;

CREATE TABLE users (
  id     uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  email  citext NOT NULL UNIQUE,
  name   text NOT NULL
);

CREATE TABLE sites (
  id                    uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  domain                citext NOT NULL UNIQUE,                  -- "acme.com"
  time_zone             text NOT NULL DEFAULT 'UTC',
  allowed_hosts         text[] NOT NULL DEFAULT '{}',            -- extra hosts that may send events (staging, subdomains)
  allowed_query_params  text[] NOT NULL DEFAULT '{}',            -- kept besides utm_* (e.g. "ref")
  public                boolean NOT NULL DEFAULT false,
  retention_days        int NOT NULL DEFAULT 730,
  created_at            timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE site_members (
  site_id  uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  user_id  uuid NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  role     text NOT NULL CHECK (role IN ('owner','admin','viewer')),
  PRIMARY KEY (site_id, user_id)
);
CREATE UNIQUE INDEX site_members_one_owner ON site_members (site_id) WHERE role = 'owner';

CREATE TABLE events (
  site_id          uuid NOT NULL,
  ts               timestamptz NOT NULL,
  event_id         uuid NOT NULL,                 -- from the collector: duplicates are ignored
  session_id       uuid NOT NULL,
  visitor_id       text NOT NULL,                 -- daily-salted hash; never an IP
  name             text NOT NULL CHECK (length(name) <= 120),
  pathname         text NOT NULL,
  hostname         text NOT NULL,
  referrer_domain  text,
  referrer_path    text,
  channel          text NOT NULL,
  source           text NOT NULL,
  utm_medium       text,
  utm_source       text,
  utm_campaign     text,
  utm_term         text,
  utm_content      text,
  country          char(2) NOT NULL DEFAULT 'XX',
  region           text,
  city             text,
  device           text NOT NULL CHECK (device IN ('Mobile','Tablet','Desktop','Other')),
  browser          text NOT NULL,
  os               text NOT NULL,
  props            jsonb NOT NULL DEFAULT '{}',
  PRIMARY KEY (site_id, ts, event_id)
) PARTITION BY RANGE (ts);
CREATE TABLE events_2026_12 PARTITION OF events FOR VALUES FROM ('2026-12-01') TO ('2027-01-01');
CREATE TABLE events_2027_01 PARTITION OF events FOR VALUES FROM ('2027-01-01') TO ('2027-02-01');
CREATE INDEX events_site_name_idx ON events (site_id, name, ts);

CREATE TABLE sessions (
  site_id       uuid NOT NULL,
  session_id    uuid NOT NULL,
  visitor_id    text NOT NULL,
  started_at    timestamptz NOT NULL,
  ended_at      timestamptz NOT NULL,
  pageviews     int NOT NULL DEFAULT 0,
  events        int NOT NULL DEFAULT 0,
  interactive   boolean NOT NULL DEFAULT false,   -- a custom event that is not "non-interactive"
  entry_page    text,
  exit_page     text,
  channel       text NOT NULL,
  source        text NOT NULL,
  utm_campaign  text,
  country       char(2) NOT NULL DEFAULT 'XX',
  device        text NOT NULL,
  browser       text NOT NULL,
  os            text NOT NULL,
  PRIMARY KEY (site_id, started_at, session_id),
  CHECK (ended_at >= started_at)
) PARTITION BY RANGE (started_at);
CREATE TABLE sessions_2026_12 PARTITION OF sessions FOR VALUES FROM ('2026-12-01') TO ('2027-01-01');
CREATE TABLE sessions_2027_01 PARTITION OF sessions FOR VALUES FROM ('2027-01-01') TO ('2027-02-01');

CREATE TABLE daily_stats (
  site_id           uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  day               date NOT NULL,                 -- in the site's time zone
  visitors          int NOT NULL,
  visits            int NOT NULL,
  pageviews         int NOT NULL,
  bounces           int NOT NULL,
  total_duration_s  bigint NOT NULL,
  PRIMARY KEY (site_id, day)
);

CREATE TABLE daily_breakdowns (
  site_id           uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  day               date NOT NULL,
  dimension         text NOT NULL CHECK (dimension IN ('page','entry_page','exit_page','source','channel','utm_campaign','country','device','browser','os')),
  value             text NOT NULL,
  visitors          int NOT NULL,
  visits            int NOT NULL,
  pageviews         int NOT NULL,
  bounces           int NOT NULL,
  total_duration_s  bigint NOT NULL,
  PRIMARY KEY (site_id, day, dimension, value)
);

-- Rebuild one site-day (idempotent). Days are in the site's time zone. Metric definitions: architecture/overview.md.
CREATE OR REPLACE FUNCTION rollup_day(p_site uuid, p_day date) RETURNS void AS $$
DECLARE
  tz      text;
  day_from timestamptz;
  day_to   timestamptz;
BEGIN
  SELECT time_zone INTO tz FROM sites WHERE id = p_site;
  day_from := p_day::timestamp AT TIME ZONE tz;
  day_to   := (p_day + 1)::timestamp AT TIME ZONE tz;

  INSERT INTO daily_stats (site_id, day, visitors, visits, pageviews, bounces, total_duration_s)
  SELECT p_site, p_day,
         count(DISTINCT visitor_id),
         count(*),
         coalesce(sum(pageviews), 0),
         count(*) FILTER (WHERE pageviews <= 1 AND NOT interactive),
         coalesce(sum(extract(epoch FROM ended_at - started_at))::bigint, 0)
    FROM sessions WHERE site_id = p_site AND started_at >= day_from AND started_at < day_to
  ON CONFLICT (site_id, day) DO UPDATE SET visitors = EXCLUDED.visitors, visits = EXCLUDED.visits,
    pageviews = EXCLUDED.pageviews, bounces = EXCLUDED.bounces, total_duration_s = EXCLUDED.total_duration_s;

  DELETE FROM daily_breakdowns WHERE site_id = p_site AND day = p_day;

  -- Session-level dimensions.
  INSERT INTO daily_breakdowns (site_id, day, dimension, value, visitors, visits, pageviews, bounces, total_duration_s)
  SELECT p_site, p_day, d.dimension, d.value,
         count(DISTINCT s.visitor_id), count(*), sum(s.pageviews),
         count(*) FILTER (WHERE s.pageviews <= 1 AND NOT s.interactive),
         sum(extract(epoch FROM s.ended_at - s.started_at))::bigint
    FROM sessions s,
         LATERAL (VALUES ('entry_page', s.entry_page), ('exit_page', s.exit_page), ('source', s.source), ('channel', s.channel),
                         ('utm_campaign', s.utm_campaign), ('country', s.country::text), ('device', s.device),
                         ('browser', s.browser), ('os', s.os)) AS d(dimension, value)
   WHERE s.site_id = p_site AND s.started_at >= day_from AND s.started_at < day_to AND d.value IS NOT NULL
   GROUP BY d.dimension, d.value;

  -- Pages: from pageview events.
  INSERT INTO daily_breakdowns (site_id, day, dimension, value, visitors, visits, pageviews, bounces, total_duration_s)
  SELECT p_site, p_day, 'page', pathname, count(DISTINCT visitor_id), count(DISTINCT session_id), count(*), 0, 0
    FROM events WHERE site_id = p_site AND ts >= day_from AND ts < day_to AND name = 'pageview'
   GROUP BY pathname;
END $$ LANGUAGE plpgsql;

CREATE TABLE goals (
  id                uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  site_id           uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  kind              text NOT NULL CHECK (kind IN ('event','page')),
  event_name        text,
  page_pattern      text,                          -- "/blog/*" ("*" = any characters)
  display_name      text NOT NULL,
  revenue_currency  char(3),
  CHECK ((kind = 'event') = (event_name IS NOT NULL)),
  CHECK ((kind = 'page') = (page_pattern IS NOT NULL))
);

CREATE TABLE funnels (
  id        uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  site_id   uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  name      text NOT NULL,
  steps     uuid[] NOT NULL CHECK (cardinality(steps) BETWEEN 2 AND 8)   -- goal ids, in order
);

CREATE TABLE shared_links (
  id             uuid PRIMARY KEY DEFAULT gen_uuid_v7(),
  site_id        uuid NOT NULL REFERENCES sites(id) ON DELETE CASCADE,
  name           text NOT NULL,
  token_hash     text NOT NULL UNIQUE,
  password_hash  text,
  revoked_at     timestamptz,
  created_at     timestamptz NOT NULL DEFAULT now()
);
