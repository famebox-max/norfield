<!-- Purpose: Explains the sensor simulator folder. -->
# Simulator: Python sensor simulator

Makes made-up sensor readings, one every 30 minutes. Standard library only.

    python simulator.py                      # 28 days, saved to readings.json
    python simulator.py --days 1 --seed 7    # 48 readings, same values each run
    python -m pytest                         # tests (needs pytest)

Fields: `farm_id`, `recorded_at` (ISO 8601, UTC+1), `soil_moisture` (%),
`temperature` (°C), `humidity` (%), `sunlight` (%).

The fields are an assumption until the data contract is confirmed.
It does not send anything to the server yet.
