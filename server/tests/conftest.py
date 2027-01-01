# Purpose: Keeps tests away from the real database.
# Optional: set TEST_DATABASE_URL to a LOCAL PostgreSQL to run the tests on a real database.
import os

import pytest

TEST_URL = os.environ.get("TEST_DATABASE_URL", "")
if "supabase" in TEST_URL:
    raise RuntimeError("Tests delete data. Never point TEST_DATABASE_URL at Supabase.")
os.environ["DATABASE_URL"] = TEST_URL


@pytest.fixture(autouse=True)
def clean_test_database():
    if TEST_URL:
        from app.db import connect

        with connect() as conn:
            conn.execute("truncate users restart identity cascade")
