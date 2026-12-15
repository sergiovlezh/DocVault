# DocVault

A simple, self-hosted, multi-tenant document management system inspired by [Papra](https://papra.app/) and [Paperless-ngx](https://docs.paperless-ngx.com/).

> **Status:** Early development (`v1.0` in progress).

## Overview

DocVault provides a flat, tag-driven document bucket with strict per-user isolation (similar to Immich). It is designed to be lightweight, easy to self-host with Docker, and straightforward to extend.

## Tech Stack

- **Backend:** FastAPI, Pydantic, Async SQLAlchemy 2.0 (`asyncpg`), Alembic, managed with `uv`
- **Frontend:** Vite, React, TypeScript, Tailwind CSS, React Router, TanStack Query, Zod, OpenAPI TS client
- **Database:** PostgreSQL
- **Storage:** Local filesystem behind a `StorageBackend` abstraction (S3/R2-ready)
- **Deployment:** Docker & Docker Compose

## Local Development

1. (Optional) Copy the example environment file and customize values as needed:

   ```bash
   cp .env.example .env
   ```

2. Start PostgreSQL (`:5432`) and the FastAPI backend (`:8000`) with hot-reload:

   ```bash
   docker compose up --build
   ```

   Or with [`just`](https://just.systems/) (run `just` to list all shortcuts):

   ```bash
   just up
   just logs
   ```

3. Verify the API is running:
   - Health check: `http://localhost:8000/health`
   - Interactive OpenAPI docs: `http://localhost:8000/docs`

4. Run backend lint and tests (locally with `just lint` / `just test`, or inside the running container):

   ```bash
   docker compose exec backend uv run ruff check .
   docker compose exec backend uv run pytest
   ```

## Documentation

- [Product Requirements Document (v1.0)](docs/PRD.md) — full architecture, data model, scope, and roadmap.

## License

This project is licensed under the [MIT License](LICENSE).