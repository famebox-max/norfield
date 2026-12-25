from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_create_list_and_score_farm():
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
