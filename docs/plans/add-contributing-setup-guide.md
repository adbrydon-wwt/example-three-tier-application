I now have a complete picture of the repo. There are no real tests configured (the API and db both have placeholder `echo "Error: no test specified"` test scripts; the web only has `lint`). The `@playwright/test` reference in the web lock file is a transitive dependency, not a configured test suite. I have everything needed to write the plan.

---

## Problem

The repository has no `CONTRIBUTING.md`. New joiners have no documented path to run the application locally or understand how to verify changes, resulting in repeated questions in chat.

## Approach

Create `CONTRIBUTING.md` at the repo root. It should cover:
- Prerequisites (Docker Desktop, Node.js 22, Git)
- The recommended Docker Compose path (the canonical, single-command local setup)
- Per-tier bare-metal dev-server instructions for contributors working on one layer at a time
- How to run the database migrations manually
- How to run the only currently-configured check (ESLint on the web tier)
- A brief note on the fact that unit test scaffolding does not yet exist, so `npm test` in api/db is a no-op placeholder
- A pointer to `agents.md` for AI-assisted development conventions

All commands must match what actually exists in `docker-compose.yml`, the three `package.json` scripts, and `README.md`. No new scripts, files, or dependencies are introduced.

## Steps

1. **Create `CONTRIBUTING.md` at the repository root** with the following content and structure:

   ```markdown
   # Contributing

   Thank you for contributing! This guide explains how to get the application running locally and how to verify your changes.

   ## Prerequisites

   - [Docker Desktop](https://www.docker.com/products/docker-desktop/) (includes Compose) — required for the full stack
   - [Node.js 22](https://nodejs.org/) — required only if running a tier outside Docker
   - Git

   ## Local setup

   1. **Clone the repository**
      ```bash
      git clone <repo-url>
      cd example-three-tier-application
      ```

   2. **Start the full stack with Docker Compose** (recommended)
      ```bash
      docker compose up --build
      ```
      This starts four services in order:
      - `postgres` — PostgreSQL 17 database
      - `migrate` — applies all pending schema migrations, then exits
      - `api` — Express REST API on port 3001 (internal only)
      - `web` — Next.js frontend, available at http://localhost:3000

   3. **Verify the app is running**
      Open http://localhost:3000 in your browser. You should see the task manager UI.

   4. **Stop the stack**
      ```bash
      docker compose down        # keep the postgres_data volume
      docker compose down -v     # also delete all data
      ```

   5. **Rebuild after code changes**
      ```bash
      docker compose up --build
      ```

   ## Per-tier development (without Docker)

   If you are iterating on a single tier, you can run it directly. You will still need the Postgres and dependent services running (e.g. via `docker compose up postgres migrate`).

   ### Database — `src/db`

   ```bash
   cd src/db
   npm install
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate
   # Roll back the last migration:
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate:down
   ```

   ### API — `src/api`

   ```bash
   cd src/api
   npm install
   PORT=3001 DATABASE_URL=postgres://app:app@localhost:5432/app npm run dev
   ```
   The API starts with `node --watch` and reloads on file changes.

   ### Web — `src/web`

   ```bash
   cd src/web
   npm install
   API_URL=http://localhost:3001 npm run dev
   ```
   The dev server is available at http://localhost:3000 and supports hot reload.

   ## Running the tests

   ### Linting (web tier)

   ```bash
   cd src/web
   npm run lint
   ```

   ### Unit tests

   Unit test scaffolding for the API and database tiers is not yet configured. Running `npm test` in `src/api` or `src/db` will exit with an error by design — contributions adding a test framework are welcome.

   ## Project conventions

   See [`agents.md`](./agents.md) for project-specific conventions (migrations are append-only, environment variables as the config boundary, Node 22 / PostgreSQL 17 version pins, etc.) and guidance on AI-assisted development with this codebase.
   ```

## Done when

`CONTRIBUTING.md` exists at the repository root and contains a `## Local setup` heading with numbered steps covering cloning, starting the Docker Compose stack, verifying the app, stopping it, and rebuilding after changes.

## Out of scope

- Adding real test frameworks (Jest, Vitest, Playwright) to any tier — those are separate contributions
- Changes to any existing file (`README.md`, `docker-compose.yml`, `package.json` scripts, etc.)
- CI workflow changes
- GCP / Terraform deployment documentation (already covered in `README.md`)
