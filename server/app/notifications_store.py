# Purpose: Saves notifications in Supabase, or in memory when DATABASE_URL is empty.
import itertools
from datetime import datetime, timezone

from app.config import settings
from app.db import connect

_rows: dict[str, dict] = {}  # by dedupe_key
_ids = itertools.count(1)


def add(user_id: int, type_code: str, title: str, message: str, dedupe_key: str,
        alert_id: int | None = None, forecast_id: int | None = None) -> None:
    """Does nothing if this notification was already sent."""
    values = (user_id, type_code, title, message, alert_id, forecast_id, dedupe_key)
    if not settings.database_url:
        if dedupe_key not in _rows:
            names = ("user_id", "type_code", "title", "message", "alert_id", "forecast_id", "dedupe_key")
            _rows[dedupe_key] = dict(zip(names, values)) | {
                "id": next(_ids), "read_at": None, "created_at": datetime.now(timezone.utc)
            }
        return
    with connect() as conn:
        conn.execute(
            "insert into notifications (user_id, type_code, title, message, alert_id, forecast_id, "
            "dedupe_key) values (%s, %s, %s, %s, %s, %s, %s) on conflict (dedupe_key) do nothing",
            values,
        )


def _select(column: str, value: int) -> list[dict]:
    """column is always a fixed name from this file."""
    if not settings.database_url:
        return [r for r in reversed(_rows.values()) if r[column] == value]
    with connect() as conn:
        return conn.execute(
            f"select * from notifications where {column} = %s order by id desc", (value,)
        ).fetchall()


def for_user(user_id: int) -> list[dict]:
    return _select("user_id", user_id)


def for_forecast(forecast_id: int) -> list[dict]:
    return _select("forecast_id", forecast_id)


def mark_read(user_id: int, notification_id: int | None = None) -> None:
    """One notification, or all of this user's when no id is given."""
    now = datetime.now(timezone.utc)
    if not settings.database_url:
        for row in for_user(user_id):
            if notification_id in (None, row["id"]) and not row["read_at"]:
                row["read_at"] = now
        return
    with connect() as conn:
        conn.execute(
            "update notifications set read_at = %s where user_id = %s and read_at is null "
            "and (%s::bigint is null or id = %s)",
            (now, user_id, notification_id, notification_id),
        )


def clear() -> None:
    """Empty the memory copy (used by tests)."""
    _rows.clear()
