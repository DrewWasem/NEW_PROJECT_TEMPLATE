# MyApp

A production-ready SaaS application template built with FastAPI + PostgreSQL + React/TypeScript.

## Quick Start

```bash
# 1. Setup (replace placeholders, install deps, generate secret)
./scripts/setup.sh

# 2. Create and initialize database
createdb myapp
psql -d myapp -f sql/deploy.sql

# 3. Start all services
python3 monitor.py --start-all

# 4. Open http://localhost:5173
```

## Architecture

```
Frontend (React/TS)  →  API (FastAPI)  →  PostgreSQL
     :5173                :8001              :5432
                            ↕
                     Redis (rate limiting)
                          :6379
```

## Stack

| Layer | Technology |
|-------|-----------|
| Frontend | React 18, TanStack Query, Tailwind CSS, Vite |
| API | FastAPI, Pydantic, psycopg2 |
| Database | PostgreSQL 16+ |
| Auth | JWT + API keys, bcrypt |
| Cache | Redis (rate limiting, sessions) |
| Workers | Python BaseWorker ABC |
| DevOps | Docker Compose, Helm, GitHub Actions |

## Key Features

- **Default-deny auth middleware** — all routes require JWT/API key unless whitelisted
- **Connection pooling** — ThreadedConnectionPool with retry and slow query logging
- **Rate limiting** — Redis sliding window with in-memory fallback
- **Worker framework** — Abstract base class with signal handlers, health probes, backoff
- **Service monitor** — Start/watch/restart all services from CLI
- **Full test suite** — Auto-marking by test type (unit/db/e2e/perf)
- **SDK client** — Python httpx client with auto-paging
- **Helm chart** — K8s deployment with HPA, PDB, NetworkPolicy

## Commands

```bash
# Development
cd src && source venv/bin/activate
make test-fast          # Run unit + db tests
make test               # Run all tests
make lint               # Linting
make format             # Auto-format

# Services
python3 monitor.py --start-all    # Start API + frontend
python3 monitor.py --watch        # Monitor continuously

# Docker
docker-compose up -d    # Start with Docker

# CLI
cd src && python -m cli.ctl status
cd src && python -m cli.ctl db connections
```

## Project Structure

```
├── src/api/          # FastAPI application
├── src/config/       # Centralized configuration
├── src/workers/      # Background worker framework
├── src/services/     # Business logic layer
├── src/sdk/          # Python SDK client
├── src/cli/          # Management CLI
├── src/tests/        # Backend tests
├── frontend/         # React/TypeScript frontend
├── sql/              # Database schema + migrations
├── helm/             # Kubernetes Helm chart
├── scripts/          # Setup, backup, hooks
└── docs/             # Documentation
```

## Customization

1. Run `./scripts/setup.sh` to replace `MYAPP`/`myapp`/`MyApp` with your app name
2. Add domain tables to `sql/01_core/01_tables.sql`
3. Add API routes to `src/api/routes/`
4. Add frontend pages to `frontend/src/pages/`
5. Register new routes in `src/api/app.py` `_ROUTE_MODULES`

## License

MIT
