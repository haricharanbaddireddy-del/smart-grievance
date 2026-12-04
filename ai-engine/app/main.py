from fastapi import FastAPI
from app.core.config import settings
from app.api.routes import router

app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    debug=settings.DEBUG
)

app.include_router(
    router,
    prefix=settings.API_PREFIX
)


@app.get("/")
def root():
    return {
        "message": "Smart Grievance AI Engine is running"
    }