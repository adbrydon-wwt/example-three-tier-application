I have everything I need. The current `README.md` on the **main** branch already contains a full "Running locally with Docker Compose" section — the work branch (`flint/add-local-setup-instructions-c2debe`) was created precisely to add this missing content. The checkout I'm reading is the work branch, so I need to plan the edit against the **base** (main) branch state. The brief confirms the README on main is missing that section, and the change is to add it.

Given that I can see the complete, correct content the README should have (it's already reflected in the checkout on the work branch, or the main branch is missing it), the plan is straightforward:

---

## Problem

`README.md` on the `main` branch has no instructions for running the application locally, causing new contributors to repeatedly ask in chat how to start the stack.

## Approach

Add a **"Running locally"** section to `README.md` that gives the `docker compose up --build` command, briefly describes what it starts, shows how to stop/clean up, and lists the API endpoints available during local development. All content is derived from `docker-compose.yml` (four services: `postgres`, `migrate`, `api`, `web`) and the existing project conventions documented in `agents.md`.

## Steps

1. **Edit `README.md`** — insert the following section after the existing `## Architecture` section and before `## Project structure` (or wherever it is missing on main):

   ```markdown
   ## Running locally

   ### Prerequisites

   - [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine + Compose plugin)

   ### Start the stack

   ```bash
   docker compose up --build
   ```

   This starts four services in order:

   1. **postgres** — PostgreSQL 17 database, waits until healthy
   2. **migrate** — runs `node-pg-migrate up` to apply schema migrations, then exits
   3. **api** — Express API on port 3001 (internal only)
   4. **web** — Next.js frontend on port 3000 (exposed to host)

   Once running, open [http://localhost:3000](http://localhost:3000).

   ### Stop and clean up

   ```bash
   # Stop containers (keeps the postgres_data volume)
   docker compose down

   # Stop and delete all data
   docker compose down -v
   ```

   ### Rebuild after code changes

   ```bash
   docker compose up --build
   ```

   ### API endpoints

   The API is not exposed directly, but you can reach it through the web container or by temporarily mapping its port:

   | Method | Path | Description |
   |--------|------|-------------|
   | GET | `/health` | Health check |
   | GET | `/tasks` | List all tasks |
   | POST | `/tasks` | Create a task (`{ "title": "..." }`) |
   | PATCH | `/tasks/:id` | Update a task (`{ "completed": true }` or `{ "title": "..." }`) |
   ```

   No other files need to change.

## Done when

`README.md` contains a `## Running locally` (or `## Running locally with Docker Compose`) section that includes the `docker compose up --build` command, and the section renders correctly in GitHub's Markdown preview.

## Out of scope

- Changes to `docker-compose.yml`, any `Dockerfile`, or application source code.
- Adding a separate `CONTRIBUTING.md` or developer guide.
- Documenting GCP deployment or database migration commands (those sections already exist on main, or are separate concerns).
