-- D1 schema for the visitor log (functions/_middleware.js)
CREATE TABLE IF NOT EXISTS visits (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts TEXT NOT NULL,
  ip TEXT NOT NULL,
  country TEXT,
  city TEXT,
  asn INTEGER,
  as_org TEXT,
  host TEXT,
  path TEXT,
  referer TEXT,
  ua TEXT
);
CREATE INDEX IF NOT EXISTS idx_visits_ts ON visits (ts);
CREATE INDEX IF NOT EXISTS idx_visits_ip ON visits (ip);
