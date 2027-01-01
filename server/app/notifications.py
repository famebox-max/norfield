# Purpose: A user's notifications (API-039 to API-042).
from fastapi import APIRouter, Depends

from app import notifications_store
from app.auth import current_login
from app.errors import validation_error

router = APIRouter(prefix="/api/v1/notifications", tags=["notifications"])

TABS = {
    "farmer": {
        "farm_alerts": {"forecast_ready", "sensor_offline", "quality_change", "listing_published"},
        "buyer_enquiries": {"buyer_enquiry"},
    },
    "buyer": {"harvest_alerts": {"forecast_ready", "alert_match", "alert_registered"}},
    "admin": {
        "offline_nodes": {"sensor_offline"},
        "verifications": {"verification_pending"},
        "trust_alerts": {"low_trust"},
    },
}
FIELDS = ("id", "type_code", "message", "alert_id", "forecast_id")
TITLES = {"forecast_ready": "Harvest forecast ready", "alert_registered": "Alert registered"}


def grouped(user: dict, rows: list[dict]) -> dict[str, list[dict]]:
    tabs = TABS[user["role"]]
    groups = {"all": rows, "unread": [r for r in rows if not r["read_at"]]}
    for name, types in tabs.items():
        groups[name] = [r for r in rows if r["type_code"] in types]
    if user["role"] != "admin":
        known = set().union(*tabs.values())
        groups["system"] = [r for r in rows if r["type_code"] not in known]
    return groups


@router.get("")
def list_notifications(tab: str = "all", current: tuple = Depends(current_login)):
    user = current[0]
    groups = grouped(user, notifications_store.for_user(user["id"]))
    if tab not in groups:
        raise validation_error([{"field": "tab", "code": "not_allowed", "message": "Unknown tab."}])
    return {
        "items": [
            {name: row[name] for name in FIELDS}
            | {"title": TITLES.get(row["type_code"], "Notification")}
            | {"created_at": row["created_at"].isoformat(), "is_read": bool(row["read_at"])}
            for row in groups[tab]
        ],
        "counts": {name: len(rows) for name, rows in groups.items()},
        "unread_count": len(groups["unread"]),
        "next_cursor": None,
    }


@router.get("/unread-count")
def unread_count(current: tuple = Depends(current_login)):
    rows = notifications_store.for_user(current[0]["id"])
    return {"unread_count": sum(not r["read_at"] for r in rows)}


@router.post("/read-all", status_code=204)
def read_all(current: tuple = Depends(current_login)):
    notifications_store.mark_read(current[0]["id"])


@router.post("/{notification_id}/read", status_code=204)
def read_one(notification_id: int, current: tuple = Depends(current_login)):
    # Only the owner's rows are changed; another user's id does nothing.
    notifications_store.mark_read(current[0]["id"], notification_id)
