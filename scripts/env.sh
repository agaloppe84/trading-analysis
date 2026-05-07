#!/usr/bin/env bash

set -euo pipefail

export TRADING_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$TRADING_ROOT"

# App
export APP_ENV="development"

# Broker — sécurité par défaut
export BROKER_MODE="paper"
export EXECUTION_MODE="readonly"
export ALLOW_LIVE_ORDERS="false"
export MAX_LIVE_ORDER_EUR="0"

export IBKR_HOST="127.0.0.1"
export IBKR_PORT="7497"
export IBKR_CLIENT_ID="101"

# DB locales au repo uniquement
export SQLITE_PATH="$TRADING_ROOT/data/state/trading_analysis.sqlite"
export DUCKDB_PATH="$TRADING_ROOT/data/analytics/trading_analysis.duckdb"

# Caches locaux au repo
export XDG_CACHE_HOME="$TRADING_ROOT/.cache"
export npm_config_cache="$TRADING_ROOT/.cache/npm"
export PIP_CACHE_DIR="$TRADING_ROOT/.cache/pip"
export UV_CACHE_DIR="$TRADING_ROOT/.cache/uv"
export PNPM_HOME="$TRADING_ROOT/.local/pnpm"
export PNPM_STORE_PATH="$TRADING_ROOT/.cache/pnpm-store"
export TMPDIR="$TRADING_ROOT/.tmp"

# Bloque les pip install globaux accidentels
export PIP_REQUIRE_VIRTUALENV="true"

mkdir -p \
  "$TRADING_ROOT/.cache/npm" \
  "$TRADING_ROOT/.cache/pip" \
  "$TRADING_ROOT/.cache/uv" \
  "$TRADING_ROOT/.cache/pnpm-store" \
  "$TRADING_ROOT/.local/pnpm" \
  "$TRADING_ROOT/.tmp" \
  "$TRADING_ROOT/data/state" \
  "$TRADING_ROOT/data/analytics" \
  "$TRADING_ROOT/logs"