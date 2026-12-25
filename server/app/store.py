# Purpose: TEMPORARY stand-in for the Supabase database.
# Everything is kept in memory and is lost when the server restarts.
# To switch to Supabase, replace this file with one that has the same functions.
import itertools
import threading

# Same values as schema.sql.
REGION_IDS = set(range(1, 11))
CROP_CATEGORIES = {"Vegetables", "Grains", "Fruits"}

_lock = threading.Lock()
_users: dict[int, dict] = {}
_ids = itertools.count(1)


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


def clear() -> None:
    """Empty the stand-in (used by tests)."""
    _users.clear()
