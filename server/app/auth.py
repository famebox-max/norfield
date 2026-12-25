# Purpose: Account addresses: register (API-001), login (API-002) and logout.
import re
from datetime import datetime, timedelta, timezone

from fastapi import APIRouter, Body, Depends, Header

from app import store
from app.errors import ApiError, validation_error
from app.security import check_password, hash_password, hash_token, new_token

router = APIRouter(prefix="/api/v1/auth")

EMAIL = re.compile(r"[^@\s]+@[^@\s]+\.[^@\s]+")
PHONE = re.compile(r"\+237[0-9]{9}")
LOGIN_LASTS = timedelta(days=7)
# Used when the email is unknown, so that answer takes as long as a wrong password.
NO_USER_HASH = hash_password(new_token())


def now() -> datetime:
    return datetime.now(timezone.utc)


def wrong_login() -> ApiError:
    return ApiError(401, "unauthenticated", "Incorrect email or password. Please try again.")


def blocked_account() -> ApiError:
    return ApiError(403, "forbidden", "This account cannot be used. Please contact support.")


def current_login(authorization: str | None = Header(None)) -> tuple[dict, str]:
    """For every logged-in address: returns (user, token hash) or refuses.
    The user is read again each time, so a suspended user is blocked at once."""
    refused = ApiError(401, "unauthenticated", "Please log in.")
    scheme, _, token = (authorization or "").partition(" ")
    if scheme.lower() != "bearer" or not token:
        raise refused
    token_hash = hash_token(token)
    login_row = store.find_token(token_hash)
    if not login_row or login_row["revoked_at"] or login_row["expires_at"] <= now():
        raise refused
    user = store.get_user(login_row["user_id"])
    if not user:
        raise refused
    if user["suspended_at"] or user["deleted_at"]:
        raise blocked_account()
    return user, token_hash


def check_registration(data: dict) -> tuple[dict, list]:
    errors = []
    clean = {}

    def fail(field: str, code: str, message: str):
        errors.append({"field": field, "code": code, "message": message})

    def text(field: str) -> str | None:
        value = data.get(field)
        if value is None or (isinstance(value, str) and not value.strip()):
            fail(field, "required", "This field is required.")
        elif not isinstance(value, str):
            fail(field, "invalid_format", "This must be text.")
        else:
            return value if field == "password" else value.strip()
        return None

    role = text("role")
    if role is not None and role not in ("farmer", "buyer"):
        fail("role", "not_allowed", "Role must be farmer or buyer.")
    clean["role"] = role
    clean["first_name"] = text("first_name")
    clean["last_name"] = text("last_name")

    clean["email"] = text("email")
    if clean["email"] and not EMAIL.fullmatch(clean["email"]):
        fail("email", "invalid_format", "Enter a valid email.")

    clean["phone"] = text("phone")
    if clean["phone"] and not PHONE.fullmatch(clean["phone"]):
        fail("phone", "invalid_format", "Phone must start with +237 and have 9 digits.")

    password = text("password")
    if password is not None:
        if len(password) < 8:
            fail("password", "too_short", "Use at least 8 characters.")
        elif not (
            any(c.isdigit() for c in password)
            and any(not c.isalnum() and not c.isspace() for c in password)
        ):
            fail("password", "invalid_format", "Add a number and a special character.")
    clean["password"] = password

    if role == "farmer":
        region = data.get("region_id")
        if region is None:
            fail("region_id", "required", "This field is required.")
        elif type(region) is not int:
            fail("region_id", "invalid_format", "This must be a whole number.")
        elif region not in store.REGION_IDS:
            fail("region_id", "does_not_exist", "This region does not exist.")
        clean["region_id"] = region

        category = text("primary_crop_category")
        if category is not None and category not in store.CROP_CATEGORIES:
            fail("primary_crop_category", "does_not_exist", "This category does not exist.")
        clean["primary_crop_category"] = category

    terms = data.get("terms_accepted")
    if terms is None:
        fail("terms_accepted", "required", "This field is required.")
    elif terms is not True:
        fail("terms_accepted", "not_allowed", "You must accept the terms.")

    return clean, errors


@router.post("/register", status_code=201)
def register(data: dict = Body()):
    user, errors = check_registration(data)
    if errors:
        raise validation_error(errors)

    user["password_hash"] = hash_password(user.pop("password"))
    saved, taken = store.add_user(user)
    if taken:
        raise validation_error(
            [{"field": f, "code": "not_unique", "message": "Already used."} for f in taken]
        )

    shown = ("id", "role", "first_name", "last_name", "email", "verification_status")
    return {"user": {key: saved[key] for key in shown}}


@router.post("/login")
def login(data: dict = Body()):
    email, password = data.get("email"), data.get("password")
    missing = [
        {"field": name, "code": "required", "message": "This field is required."}
        for name, value in (("email", email), ("password", password))
        if not isinstance(value, str) or not value
    ]
    if missing:
        raise validation_error(missing)

    user = store.find_user_by_email(email.strip())
    if not user:
        check_password(password, NO_USER_HASH)
        raise wrong_login()

    wait = store.start_login_attempt(user["id"], now())
    if wait:
        raise ApiError(
            429,
            "rate_limited",
            "Too many wrong passwords. Try again later.",
            extra={"retry_after_seconds": wait},
        )
    if not check_password(password, user["password_hash"]):
        raise wrong_login()
    store.reset_login_attempts(user["id"])

    if user["suspended_at"] or user["deleted_at"]:
        raise blocked_account()

    token = new_token()
    expires_at = (now() + LOGIN_LASTS).replace(microsecond=0)
    store.add_token(hash_token(token), user["id"], expires_at)

    shown = ("id", "role", "first_name", "last_name", "verification_status")
    return {
        "access_token": token,
        "token_type": "Bearer",
        "expires_at": expires_at.strftime("%Y-%m-%dT%H:%M:%SZ"),
        "user": {key: user[key] for key in shown},
    }


@router.post("/logout", status_code=204)
def logout(current: tuple = Depends(current_login)):
    _, token_hash = current
    store.revoke_token(token_hash, now())
