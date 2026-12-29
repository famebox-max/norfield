# Purpose: Creates the tables in Supabase from database/schema.sql.
from pathlib import Path

from app.db import connect

SCHEMA = Path(__file__).resolve().parents[2] / "database" / "schema.sql"

if __name__ == "__main__":
    with connect() as conn:
        conn.execute(SCHEMA.read_text(encoding="utf-8"))
    print("Tables are ready.")
