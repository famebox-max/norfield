# Purpose: Checks the forecast rules and addresses. All data is made up.
from datetime import date, timedelta

from fastapi.testclient import TestClient

from app import crops, forecast_rules, forecasts_store, store
from app.demo_forecast import sample_readings
from app.main import app

client = TestClient(app)
URL = "/api/v1/forecasts"


def test_window_and_scores():
    today = date.today()
    result = forecast_rules.build(crops.all_crops()[1], today - timedelta(days=86), sample_readings(today), today)
    assert result["predicted_window_start"] == today + timedelta(days=14)
    assert result["moisture_trend_score"] == 85.71
    assert result["temperature_trend_score"] == 100
    assert result["data_completeness_score"] == 100


def test_too_little_data():
    today = date.today()
    readings = [r for r in sample_readings(today) if r["recorded_at"].date() != today]
    assert forecast_rules.build(crops.all_crops()[1], today, readings, today) is None


def test_farmer_sees_only_own_forecast():
    store.clear()
    forecasts_store.clear()
    headers = []
    for number in ("21", "22"):
        email = f"farmer{number}@example.test"
        client.post("/api/v1/auth/register", json={
            "role": "farmer", "first_name": "Test", "last_name": "Person", "email": email,
            "phone": f"+2376000000{number}", "password": "made-up-1!", "terms_accepted": True,
            "region_id": 1, "primary_crop_category": "Vegetables",
        })
        token = client.post("/api/v1/auth/login", json={"email": email, "password": "made-up-1!"})
        headers.append({"Authorization": "Bearer " + token.json()["access_token"]})
    owner, other = headers
    user = store.find_user_by_email("farmer21@example.test")
    today = date.today()
    result = forecast_rules.build(crops.all_crops()[1], today - timedelta(days=86), sample_readings(today), today)
    data = {"farm_id": user["id"], "farmer_id": user["id"], "farm_name": "Test farm",
            "region_id": 10, "crop_id": 1, **result}
    first = forecasts_store.save(data)
    assert forecasts_store.save(data)["id"] == first["id"]
    assert client.get(URL, headers=owner).json()["summary"]["next_harvest_days"] == 14
    assert client.get(f"{URL}/{first['id']}", headers=owner).status_code == 200
    assert client.get(f"{URL}/{first['id']}", headers=other).status_code == 404
