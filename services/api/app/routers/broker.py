from fastapi import APIRouter
from pydantic import BaseModel

from app.broker.mock import get_broker_status


class BrokerStatusResponse(BaseModel):
    BROKER_MODE: str
    EXECUTION_MODE: str
    ALLOW_LIVE_ORDERS: bool


router = APIRouter(tags=["broker"])


@router.get("/api/broker/status", response_model=BrokerStatusResponse)
def broker_status() -> dict[str, str | bool]:
    return get_broker_status()
