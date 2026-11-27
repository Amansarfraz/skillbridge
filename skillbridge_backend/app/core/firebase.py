"""Firebase Admin SDK initialisation.

Phase 1 only initialises the SDK if the service-account file exists, so the
API can start before Firebase is configured. Phase 2's auth dependency
refuses every protected request while Firebase is not initialised.
"""
from pathlib import Path

import firebase_admin
from firebase_admin import credentials

from .config import get_settings
from .logging import logger


def init_firebase() -> bool:
    if firebase_admin._apps:  # already initialised (e.g. reload)
        return True
    path = Path(get_settings().firebase_credentials_path)
    if not path.is_file():
        logger.warning(
            "Firebase service-account file not found at '%s'. "
            "Protected endpoints will reject requests until it is added (Phase 2).",
            path,
        )
        return False
    firebase_admin.initialize_app(credentials.Certificate(str(path)))
    logger.info("Firebase Admin SDK initialised")
    return True


def firebase_ready() -> bool:
    return bool(firebase_admin._apps)
