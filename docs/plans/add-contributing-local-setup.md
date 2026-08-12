## Problem

New contributors have no documented way to run the three-tier app (database, API, web) locally without asking in chat. There is no `CONTRIBUTING.md` at the repo root.

## Approach

Create `CONTRIBUTING.md` at the repo root. Source all content from what was confirmed in `docker-compose.yml`, `README.md`, `src/api/package.json`, `src/web/package.json`, `src/db/package.json`, `src/api/index.js`, `src/api/db.js`, and `src/web/app/actions.ts`. The file will cover:

- **Prerequisites** – Docker Desktop (already in README), Node 22 (from `agents.md` convention), PostgreSQL 17 (managed via Docker, no local install needed)
- **Environment variables** – the three vars confirmed in code: `DATABASE_URL` (api + db), `PORT` (api, web), `API_URL` (web), with their Docker Compose defaults as examples
- **Running each tier** – both the all-in-one Docker Compose path (primary) and bare-metal per-tier commands derived from each tier's `package.json` `dev`/`start` scripts
- **Running the test suite** – `npm test` in `src/api` (currently a placeholder as confirmed by `package.json`), and `npm run lint` in `src/web` (the only non-trivial quality check present)

No existing files need to be modified.

## Steps

1. **Create `CONTRIBUTING.md` at the repo root** with the following sections and exact content:

   - **Prerequisites**
     - Docker Desktop (or Docker Engine + Compose plugin) — for the recommended path
     - Node.js 22 — for running tiers individually outside Docker (matches `agents.md` convention)
     - No local PostgreSQL install required; PostgreSQL 17 is managed by Docker

   - **Environment variables** table listing all three confirmed variables:

     | Variable | Tier | Default (Docker Compose) | Description |
     |---|---|---|---|
     | `DATABASE_URL` | api, db | `postgres://app:app@localhost:5432/app` | PostgreSQL connection string |
     | `PORT` | api | `3001` | Port the Express API listens on |
     | `PORT` | web | `3000` | Port Next.js listens on |
     | `API_URL` | web | `http://localhost:3001` | Base URL the web tier uses to reach the API (confirmed in `src/web/app/actions.ts`) |

   - **Recommended: run all three tiers with Docker Compose** (single command, sourced from README):
     ```bash
     docker compose up --build
     ```
     Note the startup order: postgres → migrate → api → web. Open http://localhost:3000.

   - **Running each tier individually (without Docker)**

     *1 — Database tier* (runs the PostgreSQL container + migrations):
     ```bash
     # Start only the database
     docker compose up postgres
     # Apply migrations (src/db uses node-pg-migrate via npm run migrate)
     cd src/db
     npm install
     DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate
     ```

     *2 — API tier* (Express, `src/api/index.js`, `npm run dev` from `src/api/package.json`):
     ```bash
     cd src/api
     npm install
     PORT=3001 DATABASE_URL=postgres://app:app@localhost:5432/app npm run dev
     ```

     *3 — Web tier* (Next.js, `npm run dev` from `src/web/package.json`):
     ```bash
     cd src/web
     npm install
     PORT=3000 API_URL=http://localhost:3001 npm run dev
     ```

   - **Running the test suite**
     ```bash
     # API tests (src/api)
     cd src/api
     npm test

     # Web linting (src/web — no test runner configured yet)
     cd src/web
     npm run lint
     ```
     Note that `src/api/package.json` has a placeholder test script; actual tests should be added before this command is meaningful.

   - **Project conventions to know** (sourced from `agents.md`):
     - Migrations are append-only — never edit an existing file in `src/db/migrations/`
     - Environment variables are the sole config boundary — no hardcoded connection strings
     - The API is internal — all external traffic goes through the web tier

## Done when

- `CONTRIBUTING.md` exists at the repo root
- It contains a runnable command for each of the three tiers (database via `docker compose up postgres` + `npm run migrate`, API via `npm run dev` in `src/api`, web via `npm run dev` in `src/web`)
- It contains the test/lint command (`npm test` in `src/api`, `npm run lint` in `src/web`)
- All environment variables confirmed in the source (`DATABASE_URL`, `PORT`, `API_URL`) are documented with their defaults

## Out of scope

- Adding or fixing actual tests in `src/api` (the placeholder `npm test` is documented as-is)
- Creating a `.env.example` file (mentioned in `agents.md` as a possible task but not requested here)
- Documenting the GCP/Terraform deployment path (already covered in `README.md`)
- Any changes to `src/web/AGENTS.md`, `src/web/CLAUDE.md`, or the web tier's `README.md` (not requested; those files were noted but not fully read within the tool budget)
