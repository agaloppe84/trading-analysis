from app.config import get_settings


def get_broker_status() -> dict[str, str | bool]:
    settings = get_settings()

    return {
        "BROKER_MODE": settings.broker_mode,
        "EXECUTION_MODE": settings.execution_mode,
        "ALLOW_LIVE_ORDERS": settings.allow_live_orders,
    }
