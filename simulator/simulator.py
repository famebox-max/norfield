"""Makes test sensor readings for one farm, one every 30 minutes.

The field names are an assumption based on the listing screen design.
"""
import argparse
import json
import math
import random
from datetime import datetime, timedelta, timezone

CAMEROON = timezone(timedelta(hours=1))
INTERVAL = timedelta(minutes=30)


def clamp(value, low=0.0, high=100.0):
    return round(max(low, min(high, value)), 1)


def generate_readings(farm_id, days=28, end=None, seed=None):
    """Returns readings from oldest to newest, ending at `end`."""
    rng = random.Random(seed)
    end = end or datetime.now(CAMEROON).replace(second=0, microsecond=0)
    count = days * 48
    soil = 65.0
    readings = []

    for i in range(count):
        time = end - INTERVAL * (count - 1 - i)
        hour = time.hour + time.minute / 60
        # 0 at night, rising to 1 at midday.
        sun = max(0.0, math.sin(math.pi * (hour - 6) / 12))
        # Warmest around 14:00, coolest around 02:00.
        warmth = math.sin(2 * math.pi * (hour - 8) / 24)

        # Soil dries slowly, faster in sunshine. Rain tops it up.
        soil -= 0.08 + 0.25 * sun
        if soil < 45 or rng.random() < 0.008:
            soil += rng.uniform(12, 22)
        soil = max(0.0, min(90.0, soil))

        readings.append({
            "farm_id": farm_id,
            "recorded_at": time.isoformat(),
            "soil_moisture": clamp(soil + rng.uniform(-0.4, 0.4)),
            "temperature": clamp(23 + 5 * warmth + rng.uniform(-0.6, 0.6), -10, 60),
            "humidity": clamp(75 - 14 * warmth + rng.uniform(-2, 2)),
            "sunlight": clamp(sun * rng.uniform(70, 95)),
        })

    return readings


def main():
    parser = argparse.ArgumentParser(description="Make test sensor readings.")
    parser.add_argument("--farm", default="farm-1")
    parser.add_argument("--days", type=int, default=28)
    parser.add_argument("--seed", type=int, help="same seed, same values")
    parser.add_argument("--out", default="readings.json")
    args = parser.parse_args()
    if args.days < 1:
        parser.error("--days must be 1 or more")

    readings = generate_readings(args.farm, args.days, seed=args.seed)
    with open(args.out, "w", encoding="utf-8") as file:
        json.dump(readings, file, indent=2)
    print(f"Saved {len(readings)} readings to {args.out}")


if __name__ == "__main__":
    main()
