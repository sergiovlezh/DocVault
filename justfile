set dotenv-load := true

# Show available recipes
default:
    @just --list

# Build and start PostgreSQL and FastAPI in the background
up *args:
    docker compose up --build -d {{ args }}

# Stop and remove containers (pass -v to also remove volumes)
down *args:
    docker compose down {{ args }}

# Tail container logs (optionally pass a service name, e.g. `just logs backend`)
logs *args:
    docker compose logs -f {{ args }}

# Run the FastAPI dev server locally with hot-reload
[working-directory('backend')]
dev:
    uv run uvicorn main:app --host 0.0.0.0 --port 8000 --reload

# Run backend tests
[working-directory('backend')]
test *args:
    uv run pytest {{ args }}

# Run backend lint and format checks
[working-directory('backend')]
lint:
    uv run ruff check .
    uv run ruff format --check .

# Format backend code
[working-directory('backend')]
fmt:
    uv run ruff format .
