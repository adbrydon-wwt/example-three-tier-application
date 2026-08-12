I now have everything I need. The README already documents all commands thoroughly. The `agents.md` and project conventions are clear. Let me write the plan.

## Problem

New contributors have no dedicated onboarding document. The repo has no `CONTRIBUTING.md`, so there is nowhere canonical to find local-setup instructions. Every newcomer must ask in chat how to run the three tiers.

## Approach

Create `CONTRIBUTING.md` at the repo root. It needs a **Local setup** heading with the prerequisites and commands a new contributor needs to get the app running locally. The source of truth for those commands already exists in `README.md` and `docker-compose.yml`; `CONTRIBUTING.md` should surface the essential subset clearly without duplicating everything in the README.

## Steps

1. **Create `CONTRIBUTING.md` at the repo root** with the following content:

   ```markdown
   # Contributing

   Thank you for your interest in contributing!

   ## Local setup

   ### Prerequisites

   - [Docker Desktop](https://www.docker.com/products/docker-desktop/) (or Docker Engine + Compose plugin)
   - Node.js 22 (only needed if working outside Docker)

   ### Start the full stack

   ```bash
   docker compose up --build
   ```

   This builds and starts all four services (PostgreSQL, migrations, Express API on port 3001, Next.js frontend on port 3000) in the correct order. Open [http://localhost:3000](http://localhost:3000) once the stack is up.

   ### Stop the stack

   ```bash
   # Stop but keep data
   docker compose down

   # Stop and delete all data
   docker compose down -v
   ```

   ### Rebuild after code changes

   ```bash
   docker compose up --build
   ```

   For full architecture details, API endpoints, and deployment instructions see [README.md](./README.md).
   ```

   No other files need to change.

## Done when

- `CONTRIBUTING.md` exists at the repository root.
- It contains a `## Local setup` heading.
- It contains at least one runnable command (e.g. `docker compose up --build`).

## Out of scope

- Changing `README.md` (it already contains full documentation; `CONTRIBUTING.md` links to it rather than duplicating it).
- Adding contribution workflow rules (PR process, coding standards, commit conventions) — not requested.
- CI / linting changes.
- Any changes to `src/` application code.
