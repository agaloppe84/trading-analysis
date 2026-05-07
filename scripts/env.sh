#!/usr/bin/env bash

_trading_env_fail() {
  echo "scripts/env.sh: $1" >&2
  return 1 2>/dev/null || exit 1
}

_trading_env_expected_root="/Users/work/Trading/trading-analysis"
export TRADING_ROOT="/Users/work/Trading/trading-analysis"

_trading_env_assert_under_root() {
  _trading_env_name="$1"
  _trading_env_path="$2"

  if [ -z "$_trading_env_path" ]; then
    _trading_env_fail "$_trading_env_name is empty"
  fi

  if [ "$_trading_env_path" = "/" ]; then
    _trading_env_fail "$_trading_env_name points to /"
  fi

  case "$_trading_env_path" in
    "$TRADING_ROOT"/*) ;;
    *) _trading_env_fail "$_trading_env_name must be under $TRADING_ROOT: $_trading_env_path" ;;
  esac
}

if [ -z "$TRADING_ROOT" ]; then
  _trading_env_fail "TRADING_ROOT is empty"
fi

if [ "$TRADING_ROOT" != "$_trading_env_expected_root" ]; then
  _trading_env_fail "refusing project root outside $_trading_env_expected_root: $TRADING_ROOT"
fi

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
export NPM_CONFIG_CACHE="$TRADING_ROOT/.cache/npm"
export PIP_CACHE_DIR="$TRADING_ROOT/.cache/pip"
export UV_CACHE_DIR="$TRADING_ROOT/.cache/uv"
export PNPM_HOME="$TRADING_ROOT/.local/pnpm"
export PNPM_STORE_PATH="$TRADING_ROOT/.cache/pnpm-store"
export TMPDIR="$TRADING_ROOT/.tmp"

_trading_env_assert_under_root "XDG_CACHE_HOME" "$XDG_CACHE_HOME"
_trading_env_assert_under_root "npm_config_cache" "$npm_config_cache"
_trading_env_assert_under_root "NPM_CONFIG_CACHE" "$NPM_CONFIG_CACHE"
_trading_env_assert_under_root "TMPDIR" "$TMPDIR"

# Bloque les pip install globaux accidentels
export PIP_REQUIRE_VIRTUALENV="true"

for _trading_env_mkdir_path in \
  "$TRADING_ROOT/.cache/npm" \
  "$TRADING_ROOT/.cache/pip" \
  "$TRADING_ROOT/.cache/uv" \
  "$TRADING_ROOT/.cache/pnpm-store" \
  "$TRADING_ROOT/.local/pnpm" \
  "$TRADING_ROOT/.tmp" \
  "$TRADING_ROOT/data/state" \
  "$TRADING_ROOT/data/analytics" \
  "$TRADING_ROOT/logs"
do
  _trading_env_assert_under_root "mkdir target" "$_trading_env_mkdir_path"
done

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

unset _trading_env_mkdir_path
unset _trading_env_name
unset _trading_env_path
unset _trading_env_expected_root
unset -f _trading_env_assert_under_root 2>/dev/null || unset _trading_env_assert_under_root
unset -f _trading_env_fail 2>/dev/null || unset _trading_env_fail
