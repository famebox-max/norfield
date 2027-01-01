# Purpose: Crop numbers, read from crop_profiles (a copy is used when there is no database).
from functools import cache

from app.config import settings
from app.db import connect

# Same rows as database/schema_features.sql. All numbers are PLACEHOLDERS.
_NAMES = [("Tomatoes", "Vegetables"), ("Cabbage", "Vegetables"), ("Maize", "Grains"),
          ("Rice", "Grains"), ("Plantains", "Fruits"), ("Pineapple", "Fruits")]
_MEMORY = {
    number: {"name": name, "category": category, "optimal_moisture_min": 40, "optimal_moisture_max": 60,
             "optimal_temp_min_c": 20, "optimal_temp_max_c": 30, "growth_cycle_days": 100,
             "harvest_window_days": 5, "min_data_days": 28}
    for number, (name, category) in enumerate(_NAMES, start=1)
}


@cache
def all_crops() -> dict[int, dict]:
    """Restart the server after changing crop_profiles."""
    if not settings.database_url:
        return _MEMORY
    with connect() as conn:
        return {row["id"]: row for row in conn.execute("select * from crop_profiles order by id")}
