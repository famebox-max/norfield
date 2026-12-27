from pathlib import Path
import pytest
from fastapi.testclient import TestClient

from app.main import app
from app.routers import farms as farms_router


@pytest.fixture(autouse=True)
def isolate_farms_data(tmp_path: Path, monkeypatch: pytest.MonkeyPatch) -> Path:
    temp_data_file = tmp_path / "farms.json"
    monkeypatch.setattr(farms_router, "DATA_FILE", temp_data_file)
    return temp_data_file


@pytest.fixture()
def client() -> TestClient:
    with TestClient(app) as test_client:
        yield test_client


def test_create_list_and_score_farm(client: TestClient) -> None:
    payload = {
        "name": "North Ridge",
        "location": "Field A",
        "soil_moisture": 60.0,
        "pest_risk": 10.0,
        "yield_kg_per_ha": 4500.0,
    }
    created = client.post("/farms", json=payload)
    assert created.status_code == 201
    data = created.json()
    assert data["id"] == 1
    assert 0.0 <= data["quality_score"] <= 100.0

    listed = client.get("/farms")
    assert listed.status_code == 200
    assert len(listed.json()) == 1

    score_resp = client.get(f"/farms/{data['id']}/quality-score")
    assert score_resp.status_code == 200
    assert score_resp.json()["quality_score"] == data["quality_score"]


def test_quality_score_not_found(client: TestClient) -> None:
    resp = client.get("/farms/999/quality-score")
    assert resp.status_code == 404
