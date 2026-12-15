from fastapi import FastAPI

app = FastAPI(title="DocVault API", version="0.1.0")


@app.get("/health")
async def health() -> dict[str, str]:
    """Return service health status."""
    return {"status": "ok"}
