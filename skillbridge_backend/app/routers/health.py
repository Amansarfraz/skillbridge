"""Public health check — used by the app and for deployment probes."""
from datetime import datetime, timezone

from fastapi import APIRouter
from pydantic import BaseModel

from ..core.config import get_settings
from ..core.database import ping
from ..core.firebase import firebase_ready

router = APIRouter(tags=["Health"])


class HealthResponse(BaseModel):
    status: str  # "ok" or "degraded"
    app: str
    version: str
    database: str  # "connected" / "unreachable"
    firebase: str  # "configured" / "not_configured"
    time: datetime


@router.get("/health", response_model=HealthResponse, summary="Service health")
async def health() -> HealthResponse:
    db_ok = await ping()
    fb_ok = firebase_ready()
    return HealthResponse(
        status="ok" if db_ok and fb_ok else "degraded",
        app=get_settings().app_name,
        version="1.0.0",
        database="connected" if db_ok else "unreachable",
        firebase="configured" if fb_ok else "not_configured",
        time=datetime.now(timezone.utc),
    )
