# Purpose: A farmer's harvest forecasts (API-033 and API-034).
from datetime import date

from fastapi import APIRouter, Depends

from app import alerts_store, forecasts_store, notifications_store
from app.auth import current_login
from app.errors import ApiError

router = APIRouter(prefix="/api/v1/forecasts", tags=["forecasts"])


def farmer(current: tuple = Depends(current_login)) -> dict:
    user = current[0]
    if user["role"] != "farmer":
        raise ApiError(403, "forbidden", "Only farmers can see forecasts.")
    return user


def buyers_alerted(forecast_id: int) -> int:
    rows = notifications_store.for_forecast(forecast_id)
    return len({r["user_id"] for r in rows if r["alert_id"]})


def item(forecast: dict, today: date) -> dict:
    start, end = forecast["predicted_window_start"], forecast["predicted_window_end"]
    return {
        "id": forecast["id"],
        "farm_id": forecast["farm_id"],
        "farm_name": forecast["farm_name"],
        "crop_id": forecast["crop_id"],
        "crop_name": alerts_store.CROPS.get(forecast["crop_id"]),
        "region_id": forecast["region_id"],
        "status": "active" if end >= today else "completed",
        "predicted_window_start": start.isoformat(),
        "predicted_window_end": end.isoformat(),
        "days_to_harvest": max((start - today).days, 0),
        "confidence_score": float(forecast["confidence_score"]),
    }


@router.get("")
def list_forecasts(status: str = "all", user: dict = Depends(farmer)):
    today = date.today()
    items = [item(f, today) for f in forecasts_store.for_farmer(user["id"])]
    active = [i for i in items if i["status"] == "active"]
    wanted = {"all": items, "active": active, "past": [i for i in items if i not in active]}
    return {
        "summary": {
            "active_count": len(active),
            "buyers_alerted_total": sum(buyers_alerted(i["id"]) for i in items),
            "next_harvest_days": min((i["days_to_harvest"] for i in active), default=None),
        },
        "items": wanted.get(status, items),
        "counts": {name: len(rows) for name, rows in wanted.items()},
        "waiting_farms": [],  # needs the farms table
        "next_cursor": None,
    }


@router.get("/{forecast_id}")
def forecast_detail(forecast_id: int, user: dict = Depends(farmer)):
    for forecast in forecasts_store.for_farmer(user["id"]):
        if forecast["id"] == forecast_id:
            factors = ("moisture_trend_score", "temperature_trend_score", "data_completeness_score")
            return {
                "forecast": item(forecast, date.today())
                | {"factors": {name: float(forecast[name]) for name in factors}},
                # A count only: buyers' names are never shown to farmers.
                "buyers_alerted": {"count": buyers_alerted(forecast_id), "items": [], "more_count": 0},
            }
    raise ApiError(404, "not_found", "Forecast not found.")
