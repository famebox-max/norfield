# Purpose: Works out a harvest forecast from a farm's sensor readings.
from datetime import date, timedelta

DAYS = 28
READINGS_PER_DAY = 48  # one every 30 minutes


def build(crop: dict, planted_on: date, readings: list[dict], today: date) -> dict | None:
    """crop: a crop_profiles row. readings: recorded_at, soil_moisture, temperature.
    Returns None when there is not enough data."""
    if len({r["recorded_at"].date() for r in readings}) < crop["min_data_days"]:
        return None
    first = today - timedelta(days=DAYS - 1)
    recent = [r for r in readings if first <= r["recorded_at"].date() <= today]

    def share_of_good_days(field: str, low, high) -> float:
        days: dict[date, list[float]] = {}
        for reading in recent:
            days.setdefault(reading["recorded_at"].date(), []).append(reading[field])
        good = sum(float(low) <= sum(v) / len(v) <= float(high) for v in days.values())
        return round(good / DAYS * 100, 2)

    start = planted_on + timedelta(days=crop["growth_cycle_days"])
    return {
        "predicted_window_start": start,
        "predicted_window_end": start + timedelta(days=crop["harvest_window_days"] - 1),
        "data_points_used": len(recent),
        "moisture_trend_score": share_of_good_days(
            "soil_moisture", crop["optimal_moisture_min"], crop["optimal_moisture_max"]),
        "temperature_trend_score": share_of_good_days(
            "temperature", crop["optimal_temp_min_c"], crop["optimal_temp_max_c"]),
        "data_completeness_score": round(min(len(recent) / (DAYS * READINGS_PER_DAY), 1) * 100, 2),
    }
