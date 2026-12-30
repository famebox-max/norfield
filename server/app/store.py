# Purpose: TEMPORARY stand-in for the Supabase database.
# Everything is kept in memory and is lost when the server restarts.
# To switch to Supabase, replace this file with one that has the same functions.
import itertools
import math
import threading
from datetime import datetime, timedelta

# Same values as schema.sql.
REGION_IDS = set(range(1, 11))
CROP_CATEGORIES = {"Vegetables", "Grains", "Fruits"}

MAX_TRIES = 5
LOCK_TIME = timedelta(minutes=15)

_lock = threading.Lock()
_users: dict[int, dict] = {}
_ids = itertools.count(1)
_tokens: dict[str, dict] = {}  # stands in for the new login_tokens table


def add_user(user: dict) -> tuple[dict | None, list[str]]:
    """Save a new user. Returns (user, []) or (None, names of fields already taken)."""
    with _lock:
        taken = []
        if any(u["email"].lower() == user["email"].lower() for u in _users.values()):
            taken.append("email")
        # A phone is unique among farmers, or among buyers.
        if any(u["role"] == user["role"] and u["phone"] == user["phone"] for u in _users.values()):
            taken.append("phone")
        if taken:
            return None, taken
        saved = {
            **user,
            "id": next(_ids),
            "verification_status": "pending",
            "suspended_at": None,
            "deleted_at": None,
            "failed_login_count": 0,  # new column, not in schema.sql yet
            "locked_until": None,  # new column, not in schema.sql yet
        }
        if saved["role"] == "farmer":
            saved["trust"] = {"score": 2.50, "is_rated": False}
        _users[saved["id"]] = saved
        return saved, []


def find_user_by_email(email: str) -> dict | None:
    return next((u for u in _users.values() if u["email"].lower() == email.lower()), None)


def get_user(user_id: int) -> dict | None:
    return _users.get(user_id)


def start_login_attempt(user_id: int, now: datetime) -> int:
    """Count one try before the password is checked, so fast parallel guesses
    cannot get past the limit. Returns the seconds still blocked, or 0 to go on."""
    with _lock:
        user = _users[user_id]
        if user["locked_until"]:
            left = (user["locked_until"] - now).total_seconds()
            if left > 0:
                return math.ceil(left)
            reset_login_attempts(user_id)
        user["failed_login_count"] += 1
        if user["failed_login_count"] >= MAX_TRIES:
            user["locked_until"] = now + LOCK_TIME
        return 0


def reset_login_attempts(user_id: int) -> None:
    _users[user_id].update(failed_login_count=0, locked_until=None)


def add_token(token_hash: str, user_id: int, expires_at: datetime) -> None:
    _tokens[token_hash] = {"user_id": user_id, "expires_at": expires_at, "revoked_at": None}


def find_token(token_hash: str) -> dict | None:
    return _tokens.get(token_hash)


def revoke_token(token_hash: str, now: datetime) -> None:
    _tokens[token_hash]["revoked_at"] = now


def clear() -> None:
    """Empty the stand-in (used by tests)."""
    _users.clear()
    _tokens.clear()


# With DATABASE_URL set, accounts are saved in Supabase instead of memory.
from app.config import settings  # noqa: E402

if settings.database_url:
    from app.db_store import (  # noqa: F811
        add_token, add_user, find_token, find_user_by_email, get_user,
        reset_login_attempts, revoke_token, start_login_attempt,
    )
