# Purpose: Harvest alerts for buyers (API-035 to API-038).
from decimal import Decimal
from fastapi import APIRouter, Body, Depends

from app import alerts_store, crops, notifications_store, notify, store
from app.auth import current_login
from app.errors import ApiError, validation_error

router = APIRouter(prefix="/api/v1/alerts", tags=["alerts"])

EMPTY = {
    "crop_id": None, "crop_category": None, "region_id": None, "min_quality_score": 0,
    "min_trust_score": 0, "min_quantity_kg": 0, "channel": "in_app",
}


def buyer(current: tuple = Depends(current_login)) -> dict:
    user = current[0]
    if user["role"] != "buyer":
        raise ApiError(403, "forbidden", "Only buyers can use alerts.")
    return user


def check(alert: dict) -> None:
    errors = []

    def fail(field: str, code: str, message: str):
        errors.append({"field": field, "code": code, "message": message})

    def in_range(field: str, low: float, high: float | None, whole: bool = False):
        value = alert[field]
        if value is None:
            return
        if type(value) not in ((int,) if whole else (int, float)):
            fail(field, "invalid_format", "This must be a number.")
        elif not (low <= value and (high is None or value <= high)):
            fail(field, "out_of_range", "This value is out of range.")

    crop, category, region = alert["crop_id"], alert["crop_category"], alert["region_id"]
    if crop is not None and category is not None:
        fail("crop_id", "not_allowed", "Choose a crop or a category, not both.")
    if crop is not None and (type(crop) is not int or crop not in crops.all_crops()):
        fail("crop_id", "does_not_exist", "This crop does not exist.")
    if category is not None and (not isinstance(category, str) or category not in store.CROP_CATEGORIES):
        fail("crop_category", "does_not_exist", "This category does not exist.")
    if region is not None and (type(region) is not int or region not in store.REGION_IDS):
        fail("region_id", "does_not_exist", "This region does not exist.")
    in_range("min_quality_score", 0, 100, whole=True)
    in_range("min_trust_score", 0, 5)
    in_range("min_quantity_kg", 0, 999999.99)
    if alert["channel"] not in ("in_app", "email", "sms"):
        fail("channel", "not_allowed", "Unknown channel.")
    if errors:
        raise validation_error(errors)


def item(alert: dict) -> dict:
    """What the app receives."""
    number = lambda value: None if value is None else float(value)
    matched = any(
        n["alert_id"] == alert["id"] and n["forecast_id"]
        for n in notifications_store.for_user(alert["buyer_id"])
    )
    return {
        **{field: alert[field] for field in EMPTY},
        "id": alert["id"],
        "crop_name": crops.all_crops().get(alert["crop_id"], {}).get("name"),
        "min_trust_score": number(alert["min_trust_score"]),
        "min_quantity_kg": number(alert["min_quantity_kg"]),
        "is_active": alert["is_active"],
        "status": ("triggered" if matched else "watching") if alert["is_active"] else "inactive",
        "created_at": alert["created_at"].isoformat(),
        "matched_listing": None,
        "forecast": None,
    }


@router.get("")
def list_alerts(tab: str = "all", user: dict = Depends(buyer)):
    items = [item(a) for a in alerts_store.all_for(user["id"])]
    counts = {name: sum(i["status"] == name for i in items) for name in ("triggered", "watching", "inactive")}
    return {
        "items": [i for i in items if tab == "all" or i["status"] == tab],
        "counts": {"all": len(items), **counts},
        "summary": {
            "active_alerts": sum(i["is_active"] for i in items),
            "triggered": counts["triggered"],
            "total_ever": len(items),
        },
        "next_cursor": None,
    }


@router.post("", status_code=201)
def create_alert(data: dict = Body(), user: dict = Depends(buyer)):
    alert = {field: data.get(field, default) for field, default in EMPTY.items()}
    alert = {k: EMPTY[k] if v is None else v for k, v in alert.items()}
    check(alert)
    saved = alerts_store.add(user["id"], {**alert, "is_active": True})
    notify.alert_saved(saved)
    return item(saved)


def owned(alert_id: int, user: dict) -> dict:
    alert = alerts_store.find(alert_id, user["id"])
    if not alert:
        raise ApiError(404, "not_found", "Alert not found.")
    return alert


@router.patch("/{alert_id}")
def edit_alert(alert_id: int, data: dict = Body(), user: dict = Depends(buyer)):
    old = owned(alert_id, user)
    old = {k: float(v) if isinstance(v, Decimal) else v for k, v in old.items()}
    changes = {k: EMPTY[k] if v is None else v for k, v in data.items() if k in EMPTY}
    merged = {field: old[field] for field in EMPTY} | changes
    check(merged)
    if "is_active" in data:
        if not isinstance(data["is_active"], bool):
            raise validation_error(
                [{"field": "is_active", "code": "invalid_format", "message": "Use true or false."}]
            )
        changes["is_active"] = data["is_active"]
    if changes:
        alerts_store.update(alert_id, changes)
        notify.alert_saved(owned(alert_id, user))
    return item(owned(alert_id, user))


@router.delete("/{alert_id}", status_code=204)
def remove_alert(alert_id: int, user: dict = Depends(buyer)):
    owned(alert_id, user)
    alerts_store.update(alert_id, {"is_active": False})
