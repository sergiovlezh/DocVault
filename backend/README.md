# DocVault backend

FastAPI backend for DocVault. Dependencies are managed with `uv` and pinned in `uv.lock`.

## Requirements

- Python 3.14+
- [uv](https://docs.astral.sh/uv/)

## Setup

```bash
uv sync --frozen
```

## Configuration

Create a `.env` file in this directory or export the variables directly:

```bash
DATABASE_URL=postgresql+asyncpg://docvault:change_me_in_local_env@localhost:5432/docvault
CORS_ORIGINS=http://localhost:5173
```

## Running Locally

Start PostgreSQL and the backend together from the repository root with Docker Compose (or `just up`):

```bash
docker compose up --build
```

Or run the FastAPI server directly in `backend/` with hot-reload (or `just dev` from the repository root):

```bash
uv run uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

## Checks

```bash
uv run ruff check .
uv run ruff format --check .
uv run pytest
```
