"""SkillBridge API entry point.

Run:  uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
Docs: http://localhost:8000/docs
"""
from contextlib import asynccontextmanager

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from .core.config import get_settings
from .core.database import close_mongo, connect_to_mongo, ensure_indexes, ping
from .core.errors import register_exception_handlers
from .core.firebase import init_firebase
from .core.logging import configure_logging, logger
from .routers import health

settings = get_settings()
configure_logging(settings.log_level)


@asynccontextmanager
async def lifespan(_: FastAPI):
    await connect_to_mongo()
    if await ping():
        await ensure_indexes()
    else:
        logger.warning("MongoDB is not reachable at start-up; check MONGODB_URI. Health will report 'degraded'.")
    init_firebase()
    yield
    await close_mongo()


app = FastAPI(
    title=settings.app_name,
    version="1.0.0",
    description="Backend for SkillBridge — student skill assessment and job readiness.",
    lifespan=lifespan,
    docs_url=None if settings.is_production else "/docs",
    redoc_url=None if settings.is_production else "/redoc",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.cors_origin_list,
    allow_credentials="*" not in settings.cors_origin_list,
    allow_methods=["GET", "POST", "PUT", "DELETE", "OPTIONS"],
    allow_headers=["Authorization", "Content-Type", "Idempotency-Key"],
)

register_exception_handlers(app)

# Routers — later phases add: student, category, assessment, results, cv, interview, dashboard
app.include_router(health.router, prefix=settings.api_prefix)


@app.get("/", include_in_schema=False)
async def root():
    return {"app": settings.app_name, "docs": "/docs", "health": f"{settings.api_prefix}/health"}
