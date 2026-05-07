from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.routers import broker, health


app = FastAPI(title="Trading Analysis API", version="0.1.0")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://127.0.0.1:5173", "http://localhost:5173"],
    allow_credentials=False,
    allow_methods=["GET"],
    allow_headers=["*"],
)

app.include_router(health.router)
app.include_router(broker.router)
