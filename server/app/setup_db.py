# Purpose: Creates the tables in Supabase from database/schema*.sql.
from pathlib import Path

from app.db import connect

FOLDER = Path(__file__).resolve().parents[2] / "database"

if __name__ == "__main__":
    with connect() as conn:
        for file in sorted(FOLDER.glob("schema*.sql")):  # schema.sql runs first
            conn.execute(file.read_text(encoding="utf-8"))
    print("Tables are ready.")
