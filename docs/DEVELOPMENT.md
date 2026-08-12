# Local development guide

This document explains how to build and run the full stack locally using the `Makefile` targets at the repo root.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine + Compose plugin)

## Quick start

```bash
make up
```

Then open [http://localhost:3000](http://localhost:3000).

On first run, Docker will build all four images before starting the services. Subsequent runs reuse the layer cache and are faster.

## Make targets

| Target | Command wrapped | Effect |
|--------|----------------|--------|
| `make up` | `docker compose up --build` | Builds images and starts all four services in dependency order |
| `make down` | `docker compose down` | Stops containers; preserves the `postgres_data` volume |
| `make logs` | `docker compose logs -f` | Streams combined log output for all services |

To stop the stack and wipe all data (including the database volume), run `docker compose down -v` directly.

## Service startup order

The stack starts services in the following order:

1. **postgres** — PostgreSQL 17 database; the other services wait until it passes its health check
2. **migrate** — runs `node-pg-migrate up` to apply any pending schema migrations, then exits
3. **api** — Express REST API (port 3001, internal only); waits for `migrate` to complete successfully
4. **web** — Next.js frontend (port 3000, exposed to host); waits for `api` to be running

Because `migrate` runs migrations on every `make up`, the first run can take a moment while the database initialises.

## See also

See [`README.md`](../README.md) for API endpoint reference, database migration commands, and GCP deployment instructions.
