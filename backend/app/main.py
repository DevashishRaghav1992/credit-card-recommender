from fastapi import FastAPI
from app.api import router as api_router

from fastapi.middleware.cors import CORSMiddleware

app = FastAPI(
    title="Indian Credit Card Recommender API",
    description="API for recommending credit cards based on spend patterns and CIBIL score.",
    version="0.1.0"
)

# Configure CORS
# Configure CORS
origins = [
    "*",
    # "http://localhost:3000",
    # "http://127.0.0.1:3000",
]

app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# Include API routers
app.include_router(api_router, prefix="/api/v1")


@app.get("/")
async def root():
    return {"message": "Welcome to the Indian Credit Card Recommender Platform API"}

@app.get("/health")
async def health_check():
    return {"status": "ok"}
