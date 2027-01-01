# Purpose: Saves forecasts in Supabase, or in memory when DATABASE_URL is empty.
import itertools
from datetime import date, datetime, timezone

from app.config import settings
from app.db import connect

_forecasts: dict[int, dict] = {}
_ids = itertools.count(1)


def add_event(forecast: dict, event_type: str) -> None:
    """History of what happened to a forecast (database only)."""
    if settings.database_url:
        with connect() as conn:
            conn.execute(
                "insert into forecast_events (farm_id, forecast_id, event_type) values (%s, %s, %s)",
                (forecast["farm_id"], forecast["id"], event_type),
            )


def _complete_old() -> None:
    today = date.today()
    if not settings.database_url:
        for row in _forecasts.values():
            if row["status"] == "active" and row["predicted_window_end"] < today:
                row["status"] = "completed"
        return
    with connect() as conn:
        conn.execute(
            "update harvest_forecasts set status = 'completed' "
            "where status = 'active' and predicted_window_end < %s", (today,))


def save(data: dict) -> dict:
    """One ACTIVE forecast per farm and crop: saving again updates it."""
    _complete_old()
    if not settings.database_url:
        old = next((f for f in _forecasts.values() if f["status"] == "active"
                    and (f["farm_id"], f["crop_id"]) == (data["farm_id"], data["crop_id"])), None)
        scores = ("moisture_trend_score", "temperature_trend_score", "data_completeness_score")
        number = old["id"] if old else next(_ids)
        _forecasts[number] = {
            **data, "id": number, "status": "active",
            "confidence_score": round(sum(data[s] for s in scores) / 3, 2),
            "created_at": old["created_at"] if old else datetime.now(timezone.utc),
        }
        return _forecasts[number]
    names = list(data)  # keys come from our own code, never from the user
    updates = ", ".join(f"{n} = excluded.{n}" for n in names)
    with connect() as conn:
        saved = conn.execute(
            f"insert into harvest_forecasts ({', '.join(names)}) "
            f"values ({', '.join(['%s'] * len(names))}) "
            f"on conflict (farm_id, crop_id) where status = 'active' "
            f"do update set {updates} returning *, (xmax = 0) as is_new",
            tuple(data.values()),
        ).fetchone()
    add_event(saved, "generated" if saved.pop("is_new") else "confidence_updated")
    return saved


def all_forecasts() -> list[dict]:
    _complete_old()
    if not settings.database_url:
        return list(_forecasts.values())
    with connect() as conn:
        return conn.execute("select * from harvest_forecasts order by predicted_window_start").fetchall()


def for_farmer(farmer_id: int) -> list[dict]:
    return [f for f in all_forecasts() if f["farmer_id"] == farmer_id]


def clear() -> None:
    """Empty the memory copy (used by tests)."""
    _forecasts.clear()
