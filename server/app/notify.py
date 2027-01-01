# Purpose: Decides who gets a notification (alert matching).
from datetime import date

from app import alerts_store, crops, forecasts_store, notifications_store, store

def matches(alert: dict, forecast: dict) -> bool:
    farmer = store.get_user(forecast["farmer_id"])
    trust = farmer.get("trust", {}).get("score", 2.50) if farmer else 2.50
    return bool(
        alert["is_active"]
        and alert["crop_id"] in (None, forecast["crop_id"])
        and alert["crop_category"] in (None, crops.all_crops()[forecast["crop_id"]]["category"])
        and alert["region_id"] in (None, forecast["region_id"])
        # No quality score or listing is linked to a forecast yet, so both count as 0.
        and alert["min_quality_score"] == 0
        and not alert["min_quantity_kg"]
        and (alert["min_trust_score"] is None or trust >= float(alert["min_trust_score"]))
    )


def _tell_buyer(alert: dict, forecast: dict) -> bool:
    if forecast["predicted_window_end"] < date.today() or not matches(alert, forecast):
        return False
    crop = crops.all_crops()[forecast["crop_id"]]["name"]
    notifications_store.add(
        alert["buyer_id"], "forecast_ready",
        f"{crop} expected from {forecast['predicted_window_start']}. It matches your alert.",
        alert["id"], forecast["id"],
    )
    return True


def forecast_ready(forecast: dict) -> None:
    """Call this after saving a forecast."""
    notifications_store.add(
        forecast["farmer_id"], "forecast_ready",
        f"{forecast['farm_name']}: harvest from {forecast['predicted_window_start']}.",
        None, forecast["id"],
    )
    sent = [_tell_buyer(alert, forecast) for alert in alerts_store.all_active()]
    if any(sent):
        forecasts_store.add_event(forecast, "alerts_dispatched")


def alert_saved(alert: dict) -> None:
    """Call this after a buyer creates or edits an alert."""
    notifications_store.add(
        alert["buyer_id"], "alert_registered", "We will tell you when a forecast matches.", alert["id"]
    )
    for forecast in forecasts_store.all_forecasts():
        _tell_buyer(alert, forecast)
