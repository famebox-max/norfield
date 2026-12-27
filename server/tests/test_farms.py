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


@pytest.fixture()
def auth_headers(client: TestClient) -> dict[str, str]:
    email = "farms-tester@example.com"
    password = "Password1!"
    client.post(
        "/api/v1/auth/register",
        json={
            "role": "buyer",
            "first_name": "Farm",
            "last_name": "Tester",
            "email": email,
            "phone": "+237600000099",
            "password": password,
            "terms_accepted": True,
        },
    )
    resp = client.post(
        "/api/v1/auth/login",
        json={"email": email, "password": password},
    )
    assert resp.status_code == 200
    token = resp.json()["access_token"]
    return {"Authorization": f"Bearer {token}"}


def test_farms_require_login(client: TestClient) -> None:
    assert client.get("/farms").status_code == 401
    assert (
        client.post(
            "/farms",
            json={
                "name": "North Ridge",
                "location": "Field A",
                "soil_moisture": 60.0,
                "pest_risk": 10.0,
                "yield_kg_per_ha": 4500.0,
            },
        ).status_code
        == 401
    )
    assert client.get("/farms/1/quality-score").status_code == 401


def test_create_list_and_score_farm(
    client: TestClient, auth_headers: dict[str, str]
) -> None:
    payload = {
        "name": "North Ridge",
        "location": "Field A",
        "soil_moisture": 60.0,
        "pest_risk": 10.0,
        "yield_kg_per_ha": 4500.0,
    }
    created = client.post("/farms", json=payload, headers=auth_headers)
    assert created.status_code == 201
    data = created.json()
    assert data["id"] == 1
    assert 0.0 <= data["quality_score"] <= 100.0

    listed = client.get("/farms", headers=auth_headers)
    assert listed.status_code == 200
    assert len(listed.json()) == 1

    score_resp = client.get(
        f"/farms/{data['id']}/quality-score", headers=auth_headers
    )
    assert score_resp.status_code == 200
    assert score_resp.json()["quality_score"] == data["quality_score"]


def test_quality_score_not_found(
    client: TestClient, auth_headers: dict[str, str]
) -> None:
    resp = client.get("/farms/999/quality-score", headers=auth_headers)
    assert resp.status_code == 404