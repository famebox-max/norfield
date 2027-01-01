from datetime import datetime, timedelta

from simulator import CAMEROON, generate_readings

END = datetime(2027, 1, 1, 12, 0, tzinfo=CAMEROON)


def test_48_readings_per_day():
    assert len(generate_readings("f", days=28, end=END, seed=1)) == 28 * 48


def test_readings_are_30_minutes_apart_and_end_on_time():
    times = [datetime.fromisoformat(r["recorded_at"])
             for r in generate_readings("f", days=1, end=END, seed=1)]
    assert times[-1] == END
    assert all(b - a == timedelta(minutes=30) for a, b in zip(times, times[1:]))


def test_values_are_in_range():
    for r in generate_readings("f", days=28, end=END, seed=2):
        for field in ("soil_moisture", "humidity", "sunlight"):
            assert 0 <= r[field] <= 100
        assert 10 <= r["temperature"] <= 40


def test_no_sunlight_at_night():
    for r in generate_readings("f", days=2, end=END, seed=3):
        if datetime.fromisoformat(r["recorded_at"]).hour < 6:
            assert r["sunlight"] == 0


def test_same_seed_gives_same_readings():
    assert generate_readings("f", end=END, seed=4) == generate_readings("f", end=END, seed=4)
