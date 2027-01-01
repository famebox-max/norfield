# Purpose: Adds one SAMPLE forecast for a registered farmer, for testing only.
# Run inside server/:  python -m app.demo_forecast farmer@example.com
import sys
from datetime import date, datetime, time, timedelta, timezone

from app import crops, forecast_rules, forecasts_store, notify, store
from app.config import settings


def sample_readings(today: date) -> list[dict]:
    """Made-up readings: 28 days, one every 30 minutes."""
    midnight = datetime.combine(today, time(), tzinfo=timezone.utc)
    return [
        {"recorded_at": midnight - timedelta(days=day) + timedelta(minutes=30 * slot),
         "soil_moisture": 50.0 if day % 7 else 30.0, "temperature": 24.0}
        for day in range(forecast_rules.DAYS)
        for slot in range(forecast_rules.READINGS_PER_DAY)
    ]


if __name__ == "__main__":
    if not settings.database_url:
        sys.exit("Set DATABASE_URL in server/.env first.")
    user = store.find_user_by_email(sys.argv[1]) if len(sys.argv) > 1 else None
    if not user or user["role"] != "farmer":
        sys.exit("Give the email of a registered FARMER account.")
    today = date.today()
    result = forecast_rules.build(crops.all_crops()[1], today - timedelta(days=86), sample_readings(today), today)
    # farm_id is the farmer's id only until real farms exist.
    saved = forecasts_store.save(
        {"farm_id": user["id"], "farmer_id": user["id"], "farm_name": "Sample farm",
         "region_id": 10, "crop_id": 1, **result}
    )
    notify.forecast_ready(saved)
    print("Sample forecast saved. Confidence:", saved["confidence_score"])
