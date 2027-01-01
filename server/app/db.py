# Purpose: Opens connections to the Supabase (PostgreSQL) database.
import psycopg
from psycopg.rows import dict_row

from app.config import settings


def connect():
    if not settings.database_url:
        raise RuntimeError("DATABASE_URL is missing. Add it to server/.env")
    conn = psycopg.connect(
        settings.database_url, sslmode="require", row_factory=dict_row, connect_timeout=10
    )
    # Our tables live in the "farmlink" schema (folder).
    conn.execute("set search_path to farmlink")
    conn.commit()
    return conn


if __name__ == "__main__":
    with connect() as conn:
        row = conn.execute("select current_database() as db").fetchone()
        print("Connected:", row["db"])
