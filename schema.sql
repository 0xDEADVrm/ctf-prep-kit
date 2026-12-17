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

-- Rate limiting for the chat assistant (functions/api/chat.js). No message text is stored.
CREATE TABLE IF NOT EXISTS chat_usage (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  ts TEXT NOT NULL,
  ip TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_chat_usage_ip_ts ON chat_usage (ip, ts);
CREATE INDEX IF NOT EXISTS idx_chat_usage_ts ON chat_usage (ts);
