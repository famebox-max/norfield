# Purpose: Decides who gets a notification (alert matching).
from datetime import date

from app import alerts_store, forecasts_store, notifications_store, store

CATEGORIES = {1: "Vegetables", 2: "Vegetables", 3: "Vegetables", 4: "Fruits"}


def matches(alert: dict, forecast: dict) -> bool:
    farmer = store.get_user(forecast["farmer_id"])
    trust = farmer.get("trust", {}).get("score", 2.50) if farmer else 2.50
    return bool(
        alert["is_active"]
        and alert["crop_id"] in (None, forecast["crop_id"])
        and alert["crop_category"] in (None, CATEGORIES[forecast["crop_id"]])
        and alert["region_id"] in (None, forecast["region_id"])
        # No quality score or listing is linked to a forecast yet, so both count as 0.
        and alert["min_quality_score"] == 0
        and not alert["min_quantity_kg"]
        and (alert["min_trust_score"] is None or trust >= float(alert["min_trust_score"]))
    )


def _tell_buyer(alert: dict, forecast: dict) -> None:
    if forecast["predicted_window_end"] >= date.today() and matches(alert, forecast):
        crop = alerts_store.CROPS[forecast["crop_id"]]
        notifications_store.add(
            alert["buyer_id"], "forecast_ready", "Harvest forecast matched your alert",
            f"{crop} expected from {forecast['predicted_window_start']}.",
            f"forecast:{forecast['id']}:alert:{alert['id']}", alert["id"], forecast["id"],
        )


def forecast_ready(forecast: dict) -> None:
    """Call this after saving a forecast."""
    notifications_store.add(
        forecast["farmer_id"], "forecast_ready", "Your harvest forecast is ready",
        f"{forecast['farm_name']}: from {forecast['predicted_window_start']}.",
        f"forecast:{forecast['id']}:farmer", None, forecast["id"],
    )
    for alert in alerts_store.all_active():
        _tell_buyer(alert, forecast)


def alert_saved(alert: dict) -> None:
    """Call this after a buyer creates or edits an alert."""
    notifications_store.add(
        alert["buyer_id"], "alert_registered", "Alert registered",
        "We will tell you when a forecast matches.", f"registered:{alert['id']}", alert["id"],
    )
    for forecast in forecasts_store.all_forecasts():
        _tell_buyer(alert, forecast)
