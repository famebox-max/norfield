# Purpose: Account addresses. For now: register (API-001).
import re

from fastapi import APIRouter, Body

from app import store
from app.errors import validation_error
from app.security import hash_password

router = APIRouter(prefix="/api/v1/auth")

EMAIL = re.compile(r"[^@\s]+@[^@\s]+\.[^@\s]+")
PHONE = re.compile(r"\+237[0-9]{9}")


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
