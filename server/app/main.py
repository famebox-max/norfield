# Purpose: Starts the server and holds the /health and /farms routes.
from fastapi import FastAPI

from app.config import settings
from app.routers.farms import router as farms_router

app = FastAPI(title=settings.app_name)
app.include_router(farms_router)


@app.get("/health")
def health():
    return {"status": "ok"}
