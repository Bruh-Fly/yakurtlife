from contextlib import asynccontextmanager
from html import escape
from pathlib import Path

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import HTMLResponse

from app.api import router
from app.core.config import get_settings
from app.db import engine


@asynccontextmanager
async def lifespan(_: FastAPI):
    yield
    await engine.dispose()


settings = get_settings()
app = FastAPI(
    title="CaloAI API",
    version="0.1.0",
    description="Authenticated nutrition tracking API with replaceable food-recognition providers.",
    lifespan=lifespan,
)
if settings.cors_origins:
    app.add_middleware(
        CORSMiddleware,
        allow_origins=settings.cors_origins,
        allow_credentials=True,
        allow_methods=["GET", "POST", "PUT", "PATCH", "DELETE"],
        allow_headers=["Authorization", "Content-Type", "Accept-Language"],
    )
app.include_router(router)


@app.get("/delete-account", response_class=HTMLResponse, include_in_schema=False)
async def account_deletion_page() -> HTMLResponse:
    template_path = Path(__file__).parent / "templates" / "account_deletion.html"
    page = template_path.read_text(encoding="utf-8")
    page = page.replace("__GOOGLE_CLIENT_ID__", escape(settings.google_client_id, quote=True))
    return HTMLResponse(
        page,
        headers={
            "Cache-Control": "no-store",
            "Referrer-Policy": "no-referrer",
            "X-Content-Type-Options": "nosniff",
        },
    )


@app.get("/health", tags=["health"])
async def health() -> dict[str, str]:
    return {"status": "ok"}
