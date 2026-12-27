# Purpose: Checks register. All people here are made up.
import pytest
from fastapi.testclient import TestClient

from app import store
from app.main import app

client = TestClient(app)
URL = "/api/v1/auth/register"
FARMER = {
    "role": "farmer",
    "first_name": "Test",
    "last_name": "Farmer",
    "email": "farmer@example.test",
    "phone": "+237600000001",
    "password": "made-up-1!",
    "region_id": 2,
    "primary_crop_category": "Grains",
    "terms_accepted": True,
}


@pytest.fixture(autouse=True)
def empty_store():
    store.clear()


def field_codes(response):
    return {(f["field"], f["code"]) for f in response.json()["error"]["fields"]}


def test_farmer_can_register_and_is_pending():
    response = client.post(URL, json=FARMER)
    assert response.status_code == 201
    user = response.json()["user"]
    assert user["verification_status"] == "pending"
    assert "password" not in user and "password_hash" not in user


def test_buyer_needs_no_farm_fields():
    buyer = {k: v for k, v in FARMER.items() if k not in ("region_id", "primary_crop_category")}
    assert client.post(URL, json={**buyer, "role": "buyer"}).status_code == 201


def test_password_is_stored_scrambled():
    client.post(URL, json=FARMER)
    saved = store.find_user_by_email(FARMER["email"])
    assert "password" not in saved
    assert FARMER["password"] not in saved["password_hash"]


def test_same_email_and_phone_are_refused():
    client.post(URL, json=FARMER)
    response = client.post(URL, json={**FARMER, "email": "FARMER@example.test"})
    assert response.status_code == 422
    assert field_codes(response) == {("email", "not_unique"), ("phone", "not_unique")}


@pytest.mark.parametrize(
    "field, value, code",
    [
        ("role", "admin", "not_allowed"),
        ("first_name", "  ", "required"),
        ("email", "wrong", "invalid_format"),
        ("phone", "600000001", "invalid_format"),
        ("password", "a1!", "too_short"),
        ("password", "noNumberHere", "invalid_format"),
        ("region_id", 99, "does_not_exist"),
        ("primary_crop_category", "Rocks", "does_not_exist"),
        ("terms_accepted", False, "not_allowed"),
    ],
)
def test_bad_values_are_refused(field, value, code):
    response = client.post(URL, json={**FARMER, field: value})
    assert response.status_code == 422
    assert (field, code) in field_codes(response)


def test_broken_body_uses_contract_error():
    response = client.post(URL, content="not json", headers={"Content-Type": "application/json"})
    assert response.status_code == 422
    assert response.json()["error"]["code"] == "validation_error"
