# Purpose: Saves forecasts in Supabase, or in memory when DATABASE_URL is empty.
import itertools
from datetime import datetime, timezone

from app.config import settings
from app.db import connect

_forecasts: dict[tuple, dict] = {}
_ids = itertools.count(1)


def save(data: dict) -> dict:
    """One forecast per farm and crop: a second save updates the first."""
    if not settings.database_url:
        key = (data["farm_id"], data["crop_id"])
        old = _forecasts.get(key)
        scores = ("moisture_trend_score", "temperature_trend_score", "data_completeness_score")
        now = datetime.now(timezone.utc)
        _forecasts[key] = {
            **data,
            "id": old["id"] if old else next(_ids),
            "confidence_score": round(sum(data[s] for s in scores) / 3, 2),
            "created_at": old["created_at"] if old else now,
        }
        return _forecasts[key]
    names = list(data)  # keys come from our own code, never from the user
    updates = ", ".join(f"{n} = excluded.{n}" for n in names)
    with connect() as conn:
        return conn.execute(
            f"insert into harvest_forecasts ({', '.join(names)}) "
            f"values ({', '.join(['%s'] * len(names))}) "
            f"on conflict (farm_id, crop_id) do update set {updates}, updated_at = now() returning *",
            tuple(data.values()),
        ).fetchone()


def for_farmer(farmer_id: int) -> list[dict]:
    if not settings.database_url:
        return [f for f in _forecasts.values() if f["farmer_id"] == farmer_id]
    with connect() as conn:
        return conn.execute(
            "select * from harvest_forecasts where farmer_id = %s order by predicted_window_start",
            (farmer_id,),
        ).fetchall()


def clear() -> None:
    """Empty the memory copy (used by tests)."""
    _forecasts.clear()


def all_forecasts() -> list[dict]:
    if not settings.database_url:
        return list(_forecasts.values())
    with connect() as conn:
        return conn.execute("select * from harvest_forecasts").fetchall()
