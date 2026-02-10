# CLAUDE.md

## Project Overview

A SaaS web application built with FastAPI + PostgreSQL + React/TypeScript.

## Commands

```bash
# Start services
python3 monitor.py --start-all

# Run tests
cd src && MYAPP_SECRET_KEY="test-key" python -m pytest tests/ -v

# Selective tests
make test-unit    # Unit tests only
make test-fast    # Unit + DB (skip e2e/perf)
make test         # All tests

# Lint + format
make lint
make format
```

## Architecture

- **API**: FastAPI at port 8001
- **Frontend**: React/Vite at port 5173 (proxies /api to :8001)
- **Database**: PostgreSQL with connection pooling
- **Workers**: BaseWorker ABC with signal handlers and health probes

## Key Patterns

1. **Config**: Single `src/config/config.py`, all env vars prefixed `MYAPP_`
2. **Auth**: Default-deny middleware, JWT + API key, bcrypt passwords
3. **DB**: Always use `pooled_connection()` context manager, never raw connections
4. **Errors**: Generic messages + correlation ID, never leak internals
5. **Testing**: Auto-mark by filename, `make test-fast` for dev

## Commit Convention

All commits must use a prefix: BUG, FIX, ENH, FEAT, PERF, REFACTOR, TEST, DOC, STYLE, CHORE, WIP

## Environment

- `MYAPP_SECRET_KEY` — Required for JWT (set in .env)
- `MYAPP_DB_*` — Database connection
- `MYAPP_RATE_LIMIT_REDIS_URL` — Redis for rate limiting (optional)

See `.env.example` for all variables.
