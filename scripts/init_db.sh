#!/usr/bin/env bash

set -euo pipefail

TRADING_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$TRADING_ROOT"

source "$TRADING_ROOT/scripts/env.sh"

PYTHON_BIN="$TRADING_ROOT/services/api/.venv/bin/python"

if [ ! -x "$PYTHON_BIN" ]; then
  echo "Missing local venv at services/api/.venv. Run: python3 -m venv services/api/.venv"
  exit 1
fi

"$PYTHON_BIN" - <<'PY'
import os
import sqlite3
from pathlib import Path

root = Path(os.environ["TRADING_ROOT"]).resolve()
sqlite_path = Path(os.environ["SQLITE_PATH"]).resolve()
duckdb_path = Path(os.environ["DUCKDB_PATH"]).resolve()
migrations_dir = root / "services/api/app/db/migrations"

for path in (sqlite_path, duckdb_path):
    if root != path and root not in path.parents:
        raise SystemExit(f"Refusing to write outside project root: {path}")

sqlite_path.parent.mkdir(parents=True, exist_ok=True)

with sqlite3.connect(sqlite_path) as connection:
    for migration in sorted(migrations_dir.glob("*.sql")):
        sql = migration.read_text(encoding="utf-8")
        connection.executescript(sql)
        connection.execute(
            "INSERT OR IGNORE INTO schema_migrations (version) VALUES (?)",
            (migration.stem,),
        )
    connection.commit()

print(f"SQLite initialized at {sqlite_path}")

try:
  import duckdb
except ModuleNotFoundError:
    print("DuckDB Python package is not installed yet; analytics DB was not initialized.")
else:
    duckdb_path.parent.mkdir(parents=True, exist_ok=True)
    with duckdb.connect(str(duckdb_path)) as connection:
        connection.execute(
            """
            CREATE TABLE IF NOT EXISTS analytics_runs (
              id UUID DEFAULT uuid(),
              run_type VARCHAR NOT NULL,
              created_at TIMESTAMP DEFAULT now()
            )
            """
        )
    print(f"DuckDB initialized at {duckdb_path}")
PY
