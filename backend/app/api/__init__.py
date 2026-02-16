from fastapi import APIRouter

router = APIRouter()

# Import and include feature routers here
from .endpoints import router as endpoints_router
router.include_router(endpoints_router, tags=["recommendations"])

