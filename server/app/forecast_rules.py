# Purpose: Works out a harvest forecast from a farm's sensor readings.
from datetime import date, timedelta

DAYS = 28
READINGS_PER_DAY = 48  # one every 30 minutes

# PLACEHOLDER numbers: days to harvest, window length, good moisture %, good temperature C.
CROP_RULES = {
    1: (100, 7, (55, 75), (18, 28)),   # Roma Tomatoes
    2: (100, 7, (60, 80), (15, 24)),   # Irish Potatoes
    3: (300, 14, (40, 65), (22, 32)),  # Sweet Cassava
    4: (330, 14, (55, 75), (22, 32)),  # Plantain
}


def build(crop_id: int, planted_on: date, readings: list[dict], today: date) -> dict | None:
    """readings: {"recorded_at", "soil_moisture", "temperature"}. None = not enough data."""
    if len({r["recorded_at"].date() for r in readings}) < DAYS:
        return None
    first = today - timedelta(days=DAYS - 1)
    recent = [r for r in readings if first <= r["recorded_at"].date() <= today]
    cycle, window, moisture, temperature = CROP_RULES[crop_id]

    def share_of_good_days(field: str, low: float, high: float) -> float:
        days: dict[date, list[float]] = {}
        for reading in recent:
            days.setdefault(reading["recorded_at"].date(), []).append(reading[field])
        good = sum(low <= sum(v) / len(v) <= high for v in days.values())
        return round(good / DAYS * 100, 2)

    start = planted_on + timedelta(days=cycle)
    return {
        "predicted_window_start": start,
        "predicted_window_end": start + timedelta(days=window - 1),
        "data_points_used": len(recent),
        "moisture_trend_score": share_of_good_days("soil_moisture", *moisture),
        "temperature_trend_score": share_of_good_days("temperature", *temperature),
        "data_completeness_score": round(min(len(recent) / (DAYS * READINGS_PER_DAY), 1) * 100, 2),
    }
