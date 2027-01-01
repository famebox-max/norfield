# Purpose: Saves notifications in Supabase, or in memory when DATABASE_URL is empty.
import itertools
from datetime import datetime, timezone

from app.config import settings
from app.db import connect

_rows: list[dict] = []
_ids = itertools.count(1)


def add(recipient_id: int, type_code: str, message: str,
        alert_id: int | None = None, forecast_id: int | None = None) -> None:
    """Does nothing if it was already sent, or the user switched this type off."""
    now = datetime.now(timezone.utc)
    same = (recipient_id, type_code, alert_id, forecast_id)
    if not settings.database_url:
        keys = ("recipient_id", "type_code", "alert_id", "forecast_id")
        if not any(tuple(r[k] for k in keys) == same for r in _rows):
            _rows.append(dict(zip(keys, same)) | {
                "id": next(_ids), "message": message, "read_at": None, "created_at": now})
        return
    with connect() as conn:
        conn.execute(
            "insert into notifications "
            "(recipient_id, type_code, message, alert_id, forecast_id, delivery_status, sent_at) "
            "select %(who)s::bigint, %(type)s::text, %(text)s::text, %(alert)s::bigint, "
            "%(forecast)s::bigint, 'sent', %(now)s::timestamptz "
            "where not exists (select 1 from notifications where recipient_id = %(who)s "
            "  and type_code = %(type)s and alert_id is not distinct from %(alert)s::bigint "
            "  and forecast_id is not distinct from %(forecast)s::bigint) "
            "and not exists (select 1 from notification_preferences where user_id = %(who)s "
            "  and type_code = %(type)s and not is_enabled) "
            "on conflict do nothing",
            {"who": recipient_id, "type": type_code, "text": message, "alert": alert_id,
             "forecast": forecast_id, "now": now},
        )


def _select(column: str, value: int) -> list[dict]:
    """column is always a fixed name from this file."""
    if not settings.database_url:
        return [r for r in reversed(_rows) if r[column] == value]
    with connect() as conn:
        return conn.execute(
            f"select * from notifications where {column} = %s order by id desc", (value,)
        ).fetchall()


def for_user(user_id: int) -> list[dict]:
    return _select("recipient_id", user_id)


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
            "update notifications set read_at = %s where recipient_id = %s and read_at is null "
            "and (%s::bigint is null or id = %s)",
            (now, user_id, notification_id, notification_id),
        )


def clear() -> None:
    """Empty the memory copy (used by tests)."""
    _rows.clear()
