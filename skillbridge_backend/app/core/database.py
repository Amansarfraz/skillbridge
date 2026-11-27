"""MongoDB connection lifecycle (PyMongo native async client).

Motor is deprecated by MongoDB; `pymongo.AsyncMongoClient` is its replacement
with an almost identical API (`await collection.find_one(...)`).
"""
from pymongo import ASCENDING, DESCENDING, AsyncMongoClient
from pymongo.asynchronous.database import AsyncDatabase

from .config import get_settings
from .logging import logger


class Collections:
    STUDENTS = "students"
    CATEGORIES = "categories"
    QUESTIONS = "questions"
    ASSESSMENT_ATTEMPTS = "assessment_attempts"
    TOPIC_PERFORMANCE = "topic_performance"
    CV_PROFILES = "cv_profiles"
    INTERVIEW_QUESTIONS = "interview_questions"
    INTERVIEW_ATTEMPTS = "interview_attempts"


class MongoState:
    client: AsyncMongoClient | None = None
    db: AsyncDatabase | None = None


mongo = MongoState()


async def connect_to_mongo() -> None:
    settings = get_settings()
    mongo.client = AsyncMongoClient(
        settings.mongodb_uri,
        serverSelectionTimeoutMS=settings.mongodb_timeout_ms,
        tz_aware=True,
    )
    mongo.db = mongo.client[settings.mongodb_db]
    logger.info("MongoDB client created for database '%s'", settings.mongodb_db)


async def close_mongo() -> None:
    if mongo.client is not None:
        await mongo.client.close()
        logger.info("MongoDB connection closed")
    mongo.client = None
    mongo.db = None


def get_db() -> AsyncDatabase:
    """FastAPI dependency: `db: AsyncDatabase = Depends(get_db)`."""
    if mongo.db is None:
        raise RuntimeError("Database is not initialised")
    return mongo.db


async def ping() -> bool:
    if mongo.client is None:
        return False
    try:
        await mongo.client.admin.command("ping")
        return True
    except Exception as exc:  # noqa: BLE001 — report as unhealthy, never crash
        logger.warning("MongoDB ping failed: %s", exc.__class__.__name__)
        return False


async def ensure_indexes() -> None:
    """Create all indexes. Safe to run on every start-up (idempotent)."""
    db = get_db()
    await db[Collections.STUDENTS].create_index("firebase_uid", unique=True)
    await db[Collections.STUDENTS].create_index("email")
    await db[Collections.CATEGORIES].create_index("name", unique=True)
    await db[Collections.QUESTIONS].create_index([("category_id", ASCENDING), ("is_active", ASCENDING)])
    await db[Collections.QUESTIONS].create_index([("category_id", ASCENDING), ("question", ASCENDING)], unique=True)
    await db[Collections.ASSESSMENT_ATTEMPTS].create_index([("student_id", ASCENDING), ("submitted_at", DESCENDING)])
    await db[Collections.TOPIC_PERFORMANCE].create_index(
        [("student_id", ASCENDING), ("category_id", ASCENDING), ("topic", ASCENDING)], unique=True
    )
    await db[Collections.CV_PROFILES].create_index("student_id", unique=True)
    await db[Collections.INTERVIEW_QUESTIONS].create_index([("category", ASCENDING), ("question", ASCENDING)], unique=True)
    await db[Collections.INTERVIEW_ATTEMPTS].create_index([("student_id", ASCENDING), ("completed_at", DESCENDING)])
    logger.info("MongoDB indexes ensured")
