# Purpose: Saves alerts in Supabase, or in memory when DATABASE_URL is empty.
import itertools
from datetime import datetime, timezone

from app.config import settings
from app.db import connect

# Same list as database/schema_alerts.sql.
CROPS = {1: "Roma Tomatoes", 2: "Irish Potatoes", 3: "Sweet Cassava", 4: "Plantain"}

_alerts: dict[int, dict] = {}
_ids = itertools.count(1)


def add(buyer_id: int, data: dict) -> dict:
    if not settings.database_url:
        alert = {**data, "id": next(_ids), "buyer_id": buyer_id, "created_at": datetime.now(timezone.utc)}
        _alerts[alert["id"]] = alert
        return alert
    names = ", ".join(data)  # keys come from our own list, never from the user
    marks = ", ".join(["%s"] * len(data))
    with connect() as conn:
        return conn.execute(
            f"insert into buyer_alerts (buyer_id, {names}) values (%s, {marks}) returning *",
            (buyer_id, *data.values()),
        ).fetchone()


def all_for(buyer_id: int) -> list[dict]:
    if not settings.database_url:
        return [a for a in reversed(_alerts.values()) if a["buyer_id"] == buyer_id]
    with connect() as conn:
        return conn.execute(
            "select * from buyer_alerts where buyer_id = %s order by id desc", (buyer_id,)
        ).fetchall()


def find(alert_id: int, buyer_id: int) -> dict | None:
    """Returns the alert only if it belongs to this buyer."""
    return next((a for a in all_for(buyer_id) if a["id"] == alert_id), None)


def update(alert_id: int, data: dict) -> None:
    if not settings.database_url:
        _alerts[alert_id].update(data)
        return
    changes = ", ".join(f"{name} = %s" for name in data)
    with connect() as conn:
        conn.execute(f"update buyer_alerts set {changes} where id = %s", (*data.values(), alert_id))


def clear() -> None:
    """Empty the memory copy (used by tests)."""
    _alerts.clear()


def all_active() -> list[dict]:
    """Every buyer's active alerts (for matching)."""
    if not settings.database_url:
        return [a for a in _alerts.values() if a["is_active"]]
    with connect() as conn:
        return conn.execute("select * from buyer_alerts where is_active").fetchall()
