# Purpose: Starts the server and holds the /health and /farms routes.
from fastapi import FastAPI

from app.auth import router as auth_router
from app.config import settings

from app.routers.farms import router as farms_router
from app.errors import add_error_handlers

app = FastAPI(title=settings.app_name)
add_error_handlers(app)
app.include_router(auth_router)
app.include_router(farms_router)



@app.get("/health")
def health():
    return {"status": "ok"}

from app.alerts import router as alerts_router  # noqa: E402

app.include_router(alerts_router)

from app.forecasts import router as forecasts_router  # noqa: E402

app.include_router(forecasts_router)

from app.notifications import router as notifications_router  # noqa: E402

app.include_router(notifications_router)
