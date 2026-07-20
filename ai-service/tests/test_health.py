from fastapi.testclient import TestClient

from app.main import app


def test_health_returns_success_response() -> None:
    client = TestClient(app)

    response = client.get("/health")

    assert response.status_code == 200
    body = response.json()
    assert body["code"] == 0
    assert body["message"] == "ok"
    assert body["data"]["service"] == "ai-service"
    assert body["data"]["status"] == "UP"

