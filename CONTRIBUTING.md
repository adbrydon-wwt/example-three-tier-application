# Contributing

Thank you for your interest in contributing! This guide covers everything you need to run the three-tier app locally and verify your changes.

## Prerequisites

| Tool | Version | Notes |
|------|---------|-------|
| [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine + Compose plugin) | any recent | Required for the recommended path |
| Node.js | 22 | Required only when running tiers individually without Docker |
| PostgreSQL | 17 | **No local install needed** — PostgreSQL 17 is managed by Docker |

## Environment variables

All configuration is passed via environment variables. The values below match the Docker Compose defaults and are safe to use for local development.

| Variable | Tier | Default | Description |
|----------|------|---------|-------------|
| `DATABASE_URL` | api, db | `postgres://app:app@localhost:5432/app` | PostgreSQL connection string |
| `PORT` | api | `3001` | Port the Express API listens on |
| `PORT` | web | `3000` | Port Next.js listens on |
| `API_URL` | web | `http://localhost:3001` | Base URL the web tier uses to reach the API |

## Recommended: run all three tiers with Docker Compose

The easiest way to start the full stack locally is:

```bash
docker compose up --build
```

Services start in order: **postgres → migrate → api → web**. Once all four are running, open [http://localhost:3000](http://localhost:3000).

To stop the stack:

```bash
# Stop containers (keeps the postgres_data volume)
docker compose down

# Stop and delete all data
docker compose down -v
```

## Running each tier individually (without Docker)

Use these steps if you want to run one tier in isolation, or if you prefer not to use Docker for development.

### 1 — Database tier

Start the PostgreSQL container on its own, then apply migrations:

```bash
# Start only the database container
docker compose up postgres

# In a separate terminal, apply migrations
cd src/db
npm install
DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate
```

The `migrate` script calls `node-pg-migrate up`. Migrations live in `src/db/migrations/` and are **append-only** — never edit an existing migration file; create a new one instead.

### 2 — API tier

The API is an Express app (`src/api/index.js`). It requires the database to be running and migrated first (see step 1 above).

```bash
cd src/api
npm install
PORT=3001 DATABASE_URL=postgres://app:app@localhost:5432/app npm run dev
```

`npm run dev` uses `node --watch` so the server restarts automatically on file changes.

### 3 — Web tier

The web tier is a Next.js app (`src/web/`). It requires the API to be running first (see step 2 above).

```bash
cd src/web
npm install
PORT=3000 API_URL=http://localhost:3001 npm run dev
```

Open [http://localhost:3000](http://localhost:3000) once Next.js reports it is ready.

## Running the test suite

```bash
# API tests (src/api)
cd src/api
npm test

# Web linting (src/web — no test runner configured yet)
cd src/web
npm run lint
```

> **Note:** `src/api` currently has a placeholder test script. The command will exit with an error until real tests are added. Web linting via `npm run lint` (ESLint) is the primary quality check available today.

## Project conventions

- **Migrations are append-only** — never edit an existing file in `src/db/migrations/`; always create a new migration.
- **Environment variables are the sole config boundary** — connection strings, ports, and URLs are all passed via env vars. No hardcoded values in source code.
- **The API is internal** — it is not exposed outside the Docker network; all external traffic goes through the web tier.
- **Node 22 / PostgreSQL 17** — match these versions in any new Dockerfiles or dependencies.
