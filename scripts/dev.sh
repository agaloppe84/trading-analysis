#!/usr/bin/env bash

set -euo pipefail

TRADING_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cat <<EOF
Trading Analysis dev commands

Project root:
  $TRADING_ROOT

Backend dependencies are declared in services/api/requirements.txt.
They must be installed inside the local venv only:
  source scripts/env.sh
  services/api/.venv/bin/python -m pip install -r services/api/requirements.txt

Run the backend:
  source scripts/env.sh
  services/api/.venv/bin/python -m uvicorn app.main:app --app-dir services/api --reload --host 127.0.0.1 --port 8000

Frontend dependencies are declared in apps/web/package.json.
They must be installed locally in apps/web/node_modules only:
  source scripts/env.sh
  npm --prefix apps/web install

Run the frontend:
  source scripts/env.sh
  npm --prefix apps/web run dev -- --host 127.0.0.1 --port 5173

No live order endpoint exists in this MVP.
EOF
