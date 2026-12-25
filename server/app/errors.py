# Purpose: The one error shape from the API contract (section 2.5).
import uuid

from fastapi import FastAPI, Request
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse


class ApiError(Exception):
    def __init__(self, status: int, code: str, message: str, fields: list | None = None, extra: dict | None = None):
        self.status = status
        self.code = code
        self.message = message
        self.fields = fields or []
        self.extra = extra or {}


def error_response(error: ApiError) -> JSONResponse:
    body = {
        "code": error.code,
        "message": error.message,
        "fields": error.fields,
        "request_id": uuid.uuid4().hex[:8],
        **error.extra,
    }
    return JSONResponse(status_code=error.status, content={"error": body})


def validation_error(fields: list) -> ApiError:
    return ApiError(422, "validation_error", "Please check the highlighted fields.", fields)


def add_error_handlers(app: FastAPI) -> None:
    @app.exception_handler(ApiError)
    def handle_api_error(request: Request, error: ApiError):
        return error_response(error)

    @app.exception_handler(RequestValidationError)
    def handle_bad_body(request: Request, error: RequestValidationError):
        # The body was not a readable JSON object.
        return error_response(validation_error([]))
