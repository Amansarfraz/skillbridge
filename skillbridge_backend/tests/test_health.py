"""Phase 1 backend tests. Run from skillbridge_backend/:  pytest -v

These pass whether or not MongoDB/Firebase are available: the health
endpoint must report the real status instead of crashing.
"""
import os

os.environ.setdefault("MONGODB_TIMEOUT_MS", "500")

from fastapi.testclient import TestClient  # noqa: E402

from app.main import app  # noqa: E402


def test_health_reports_real_status():
    with TestClient(app) as client:
        res = client.get("/api/v1/health")
    assert res.status_code == 200
    body = res.json()
    assert body["status"] in {"ok", "degraded"}
    assert body["database"] in {"connected", "unreachable"}
    assert body["firebase"] in {"configured", "not_configured"}
    if body["database"] == "unreachable" or body["firebase"] == "not_configured":
        assert body["status"] == "degraded"


def test_unknown_route_returns_safe_error_shape():
    with TestClient(app) as client:
        res = client.get("/api/v1/does-not-exist")
    assert res.status_code == 404
    assert res.json() == {"error": {"code": "not_found", "message": "Not Found"}}


def test_unhandled_exception_hides_internals():
    @app.get("/api/v1/_boom", include_in_schema=False)
    async def boom():
        raise ValueError("secret internal detail")

    with TestClient(app, raise_server_exceptions=False) as client:
        res = client.get("/api/v1/_boom")
    assert res.status_code == 500
    assert "secret" not in res.text
    assert res.json()["error"]["code"] == "server_error"


def test_openapi_docs_available():
    with TestClient(app) as client:
        assert client.get("/docs").status_code == 200
        assert "/api/v1/health" in client.get("/openapi.json").json()["paths"]
