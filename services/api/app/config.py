import os
from functools import lru_cache

from pydantic import BaseModel


def _as_bool(value: str) -> bool:
    return value.strip().lower() in {"1", "true", "yes", "on"}


class Settings(BaseModel):
    app_env: str = "development"
    broker_mode: str = "paper"
    execution_mode: str = "readonly"
    allow_live_orders: bool = False
    max_live_order_eur: int = 0
    sqlite_path: str = "./data/state/trading_analysis.sqlite"
    duckdb_path: str = "./data/analytics/trading_analysis.duckdb"

    @classmethod
    def from_env(cls) -> "Settings":
        return cls(
            app_env=os.getenv("APP_ENV", "development"),
            broker_mode=os.getenv("BROKER_MODE", "paper"),
            execution_mode=os.getenv("EXECUTION_MODE", "readonly"),
            allow_live_orders=_as_bool(os.getenv("ALLOW_LIVE_ORDERS", "false")),
            max_live_order_eur=int(os.getenv("MAX_LIVE_ORDER_EUR", "0")),
            sqlite_path=os.getenv("SQLITE_PATH", "./data/state/trading_analysis.sqlite"),
            duckdb_path=os.getenv("DUCKDB_PATH", "./data/analytics/trading_analysis.duckdb"),
        )


@lru_cache
def get_settings() -> Settings:
    return Settings.from_env()
