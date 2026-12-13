from fastapi.testclient import TestClient

from main import app

client = TestClient(app)


def test_home_endpoint():
    response = client.get("/")

    assert response.status_code == 200
    assert "is running" in response.json()["message"]


def test_health_endpoint():
    response = client.get("/health")

    assert response.status_code == 200
    assert response.json()["status"] == "healthy"


def test_error_endpoint():
    response = client.get("/test-error")

    assert response.status_code == 500


def test_metrics_endpoint():
    response = client.get("/metrics")

    assert response.status_code == 200
    assert "app_requests_total" in response.text
