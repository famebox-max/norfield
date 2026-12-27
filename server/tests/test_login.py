# Purpose: Checks login and logout. All people here are made up.
from datetime import timedelta

import pytest
from fastapi.testclient import TestClient

from app import auth, store
from app.main import app

client = TestClient(app)
EMAIL = "buyer@example.test"
PASSWORD = "made-up-1!"


@pytest.fixture(autouse=True)
def one_buyer():
    store.clear()
    client.post(
        "/api/v1/auth/register",
        json={
            "role": "buyer",
            "first_name": "Test",
            "last_name": "Buyer",
            "email": EMAIL,
            "phone": "+237600000002",
            "password": PASSWORD,
            "terms_accepted": True,
        },
    )


def login(password=PASSWORD, email=EMAIL):
    return client.post("/api/v1/auth/login", json={"email": email, "password": password})


def logout(token):
    return client.post("/api/v1/auth/logout", headers={"Authorization": f"Bearer {token}"})


def move_clock(monkeypatch, delta):
    later = auth.now() + delta
    monkeypatch.setattr(auth, "now", lambda: later)


def the_user():
    return store.find_user_by_email(EMAIL)


@pytest.mark.parametrize("status", ["pending", "verified", "rejected"])
def test_these_users_can_log_in(status):
    the_user()["verification_status"] = status
    response = login()
    assert response.status_code == 200
    assert response.json()["user"]["verification_status"] == status
    assert response.json()["token_type"] == "Bearer"


def test_unknown_email_and_wrong_password_look_the_same():
    a, b = login("wrong"), login(email="nobody@example.test")
    assert a.status_code == b.status_code == 401
    assert a.json()["error"]["message"] == b.json()["error"]["message"]


def test_missing_password_is_refused():
    assert login("").status_code == 422


def test_five_wrong_passwords_block_for_15_minutes(monkeypatch):
    for _ in range(5):
        assert login("wrong").status_code == 401
    blocked = login()  # even the right password
    assert blocked.status_code == 429
    assert 0 < blocked.json()["error"]["retry_after_seconds"] <= 900
    move_clock(monkeypatch, timedelta(minutes=15, seconds=1))
    assert login().status_code == 200


def test_a_good_login_restarts_the_count():
    for _ in range(4):
        login("wrong")
    assert login().status_code == 200
    for _ in range(4):
        login("wrong")
    assert login().status_code == 200


def test_logout_ends_only_that_login():
    first = login().json()["access_token"]
    second = login().json()["access_token"]
    assert logout(first).status_code == 204
    assert logout(first).status_code == 401
    assert logout(second).status_code == 204


def test_logout_without_a_good_token_is_refused():
    assert client.post("/api/v1/auth/logout").status_code == 401
    assert logout("made-up-token").status_code == 401


def test_login_ends_after_7_days(monkeypatch):
    token = login().json()["access_token"]
    move_clock(monkeypatch, timedelta(days=7, seconds=1))
    assert logout(token).status_code == 401


def test_suspended_user_is_blocked_at_once():
    token = login().json()["access_token"]
    the_user()["suspended_at"] = auth.now()
    assert logout(token).status_code == 403
    assert login().status_code == 403
