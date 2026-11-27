"""Simple, consistent logging setup."""
import logging


def configure_logging(level: str = "INFO") -> None:
    logging.basicConfig(
        level=level.upper(),
        format="%(asctime)s | %(levelname)-7s | %(name)s | %(message)s",
    )
    # uvicorn's access log is noisy at DEBUG; keep it at INFO.
    logging.getLogger("uvicorn.access").setLevel(logging.INFO)


logger = logging.getLogger("skillbridge")
