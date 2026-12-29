# Purpose: Saves accounts and logins in Supabase (same functions as store.py).
import math
from datetime import datetime, timedelta

from psycopg.errors import UniqueViolation

from app.db import connect

MAX_TRIES = 5
LOCK_TIME = timedelta(minutes=15)
PROFILES = {"farmer": "farmer_profiles", "buyer": "buyer_profiles"}


def _user(conn, where: str, value) -> dict | None:
    user = conn.execute(f"select * from users where {where}", (value,)).fetchone()
    if user and user["role"] == "farmer":
        user["trust"] = {"score": 2.50, "is_rated": False}
    return user


def add_user(user: dict) -> tuple[dict | None, list[str]]:
    table = PROFILES[user["role"]]
    with connect() as conn:
        taken = []
        if _user(conn, "lower(email) = lower(%s)", user["email"]):
            taken.append("email")
        if conn.execute(f"select 1 from {table} where phone = %s", (user["phone"],)).fetchone():
            taken.append("phone")
        if taken:
            return None, taken
        try:
            with conn.transaction():
                saved = conn.execute(
                    "insert into users (role, first_name, last_name, email, password_hash) "
                    "values (%(role)s, %(first_name)s, %(last_name)s, %(email)s, %(password_hash)s) "
                    "returning *",
                    user,
                ).fetchone()
                values = {**user, "user_id": saved["id"]}
                if user["role"] == "farmer":
                    conn.execute(
                        "insert into farmer_profiles (user_id, phone, region_id, primary_crop_category) "
                        "values (%(user_id)s, %(phone)s, %(region_id)s, %(primary_crop_category)s)",
                        values,
                    )
                else:
                    conn.execute(
                        "insert into buyer_profiles (user_id, phone) values (%(user_id)s, %(phone)s)",
                        values,
                    )
        except UniqueViolation as error:
            # Someone registered the same details a moment earlier.
            return None, ["email" if "email" in str(error.diag.constraint_name) else "phone"]
        return saved, []


def find_user_by_email(email: str) -> dict | None:
    with connect() as conn:
        return _user(conn, "lower(email) = lower(%s)", email)


def get_user(user_id: int) -> dict | None:
    with connect() as conn:
        return _user(conn, "id = %s", user_id)


def start_login_attempt(user_id: int, now: datetime) -> int:
    with connect() as conn:
        # "for update" makes parallel guesses wait their turn.
        user = conn.execute(
            "select failed_login_count, locked_until from users where id = %s for update",
            (user_id,),
        ).fetchone()
        count = user["failed_login_count"]
        if user["locked_until"]:
            left = (user["locked_until"] - now).total_seconds()
            if left > 0:
                return math.ceil(left)
            count = 0
        count += 1
        locked = now + LOCK_TIME if count >= MAX_TRIES else None
        conn.execute(
            "update users set failed_login_count = %s, locked_until = %s where id = %s",
            (count, locked, user_id),
        )
        return 0


def reset_login_attempts(user_id: int) -> None:
    with connect() as conn:
        conn.execute(
            "update users set failed_login_count = 0, locked_until = null where id = %s", (user_id,)
        )


def add_token(token_hash: str, user_id: int, expires_at: datetime) -> None:
    with connect() as conn:
        conn.execute(
            "insert into login_tokens (token_hash, user_id, expires_at) values (%s, %s, %s)",
            (token_hash, user_id, expires_at),
        )


def find_token(token_hash: str) -> dict | None:
    with connect() as conn:
        return conn.execute("select * from login_tokens where token_hash = %s", (token_hash,)).fetchone()


def revoke_token(token_hash: str, now: datetime) -> None:
    with connect() as conn:
        conn.execute("update login_tokens set revoked_at = %s where token_hash = %s", (now, token_hash))
