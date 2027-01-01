# Purpose: Checks alert matching and notifications. All data is made up.
from datetime import date, timedelta

import pytest
from fastapi.testclient import TestClient

from app import alerts_store, crops, forecast_rules, forecasts_store, notifications_store, notify, store
from app.demo_forecast import sample_readings
from app.main import app

client = TestClient(app)


def log_in(role: str, number: str) -> dict:
    email = f"{role}{number}@example.test"
    client.post("/api/v1/auth/register", json={
        "role": role, "first_name": "Test", "last_name": "Person", "email": email,
        "phone": f"+2376000000{number}", "password": "made-up-1!", "terms_accepted": True,
        "region_id": 10, "primary_crop_category": "Vegetables",
    })
    reply = client.post("/api/v1/auth/login", json={"email": email, "password": "made-up-1!"})
    return {"Authorization": "Bearer " + reply.json()["access_token"]}


@pytest.fixture(autouse=True)
def empty():
    for part in (store, alerts_store, forecasts_store, notifications_store):
        part.clear()


def make_forecast() -> None:
    user = store.find_user_by_email("farmer31@example.test")
    today = date.today()
    result = forecast_rules.build(crops.all_crops()[1], today - timedelta(days=86), sample_readings(today), today)
    saved = forecasts_store.save({"farm_id": user["id"], "farmer_id": user["id"],
                                  "farm_name": "Test farm", "region_id": 10, "crop_id": 1, **result})
    notify.forecast_ready(saved)
    notify.forecast_ready(saved)  # a second time must not send again


def test_matching_forecast_triggers_the_alert():
    farmer, buyer = log_in("farmer", "31"), log_in("buyer", "32")
    client.post("/api/v1/alerts", headers=buyer, json={"crop_id": 1})
    client.post("/api/v1/alerts", headers=buyer, json={"crop_id": 5})
    make_forecast()
    listed = client.get("/api/v1/notifications", headers=buyer).json()
    assert listed["counts"]["all"] == 3  # two registered, one match
    assert client.get("/api/v1/alerts", headers=buyer).json()["counts"]["triggered"] == 1
    forecasts = client.get("/api/v1/forecasts", headers=farmer).json()
    assert forecasts["summary"]["buyers_alerted_total"] == 1


def test_late_alert_matches_and_reading():
    log_in("farmer", "31")
    make_forecast()
    buyer, other = log_in("buyer", "33"), log_in("buyer", "34")
    client.post("/api/v1/alerts", headers=buyer, json={})
    url = "/api/v1/notifications"
    first = client.get(url, headers=buyer).json()["items"][0]["id"]
    client.post(f"{url}/{first}/read", headers=other)
    assert client.get(f"{url}/unread-count", headers=buyer).json()["unread_count"] == 2
    client.post(f"{url}/{first}/read", headers=buyer)
    assert client.get(f"{url}/unread-count", headers=buyer).json()["unread_count"] == 1
    assert client.post(f"{url}/read-all", headers=buyer).status_code == 204
    assert client.get(url, headers=buyer).json()["unread_count"] == 0
    assert client.get(url, params={"tab": "nope"}, headers=buyer).status_code == 422
