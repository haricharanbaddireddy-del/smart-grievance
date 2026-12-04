from fastapi import APIRouter

router = APIRouter()


@router.get("/")
def home():
    return {
        "message": "Welcome to Smart Grievance AI Engine",
        "status": "running"
    }


@router.get("/health")
def health_check():
    return {
        "status": "healthy",
        "service": "Smart Grievance AI Engine"
    }