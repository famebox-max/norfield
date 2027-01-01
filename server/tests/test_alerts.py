# Purpose: Checks the alert addresses. All people here are made up.
import pytest
from fastapi.testclient import TestClient

from app import alerts_store, store
from app.main import app

client = TestClient(app)
URL = "/api/v1/alerts"


def log_in(role: str, phone: str) -> dict:
    email = f"{role}{phone[-2:]}@example.test"
    client.post("/api/v1/auth/register", json={
        "role": role, "first_name": "Test", "last_name": "Person", "email": email,
        "phone": phone, "password": "made-up-1!", "terms_accepted": True,
        "region_id": 1, "primary_crop_category": "Vegetables",
    })
    reply = client.post("/api/v1/auth/login", json={"email": email, "password": "made-up-1!"})
    return {"Authorization": "Bearer " + reply.json()["access_token"]}


@pytest.fixture(autouse=True)
def empty():
    store.clear()
    alerts_store.clear()


def test_create_list_edit_remove():
    me = log_in("buyer", "+237600000011")
    made = client.post(URL, headers=me, json={"crop_id": 1, "region_id": 10, "min_quality_score": 70})
    assert made.status_code == 201
    url = f"{URL}/{made.json()['id']}"
    assert client.patch(url, headers=me, json={"min_quality_score": 80}).json()["min_quality_score"] == 80
    assert client.delete(url, headers=me).status_code == 204
    listed = client.get(URL, headers=me).json()
    assert listed["counts"]["inactive"] == 1
    assert client.patch(url, headers=me, json={"is_active": True}).json()["status"] == "watching"


def test_bad_values_are_refused():
    me = log_in("buyer", "+237600000012")
    reply = client.post(URL, headers=me, json={"crop_id": 1, "crop_category": "Fruits", "min_quality_score": 101})
    assert reply.status_code == 422
    assert {f["field"] for f in reply.json()["error"]["fields"]} == {"crop_id", "min_quality_score"}


def test_only_the_owner_and_only_buyers():
    owner = log_in("buyer", "+237600000013")
    other = log_in("buyer", "+237600000014")
    farmer = log_in("farmer", "+237600000015")
    alert_id = client.post(URL, headers=owner, json={}).json()["id"]
    assert client.delete(f"{URL}/{alert_id}", headers=other).status_code == 404
    assert client.get(URL, headers=farmer).status_code == 403
    assert client.get(URL).status_code == 401


def test_edit_works_with_database_decimals():
    from decimal import Decimal

    me = log_in("buyer", "+237600000016")
    alert_id = client.post(URL, headers=me, json={"min_trust_score": 3.5, "min_quantity_kg": 10}).json()["id"]
    # Supabase returns these two columns as Decimal.
    alerts_store.update(alert_id, {"min_trust_score": Decimal("3.50"), "min_quantity_kg": Decimal("10")})
    reply = client.patch(f"{URL}/{alert_id}", headers=me, json={"min_quality_score": 80})
    assert reply.status_code == 200

def test_defaults_and_editing_with_numbers():
    me = log_in("buyer", "+237600000016")
    made = client.post(URL, headers=me, json={}).json()
    assert made["min_trust_score"] == 0 and made["min_quantity_kg"] == 0
    url = f"{URL}/{made['id']}"
    client.patch(url, headers=me, json={"min_trust_score": 3.5, "min_quantity_kg": 50})
    assert client.patch(url, headers=me, json={"crop_id": 6}).status_code == 200
