CREATE TABLE IF NOT EXISTS schema_migrations (
  version TEXT PRIMARY KEY,
  applied_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS app_settings (
  key TEXT PRIMARY KEY,
  value TEXT NOT NULL,
  updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT OR IGNORE INTO app_settings (key, value)
VALUES
  ('BROKER_MODE', 'paper'),
  ('EXECUTION_MODE', 'readonly'),
  ('ALLOW_LIVE_ORDERS', 'false'),
  ('MAX_LIVE_ORDER_EUR', '0');

CREATE TABLE IF NOT EXISTS broker_status_snapshots (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  broker_mode TEXT NOT NULL,
  execution_mode TEXT NOT NULL,
  allow_live_orders INTEGER NOT NULL CHECK (allow_live_orders IN (0, 1)),
  created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
