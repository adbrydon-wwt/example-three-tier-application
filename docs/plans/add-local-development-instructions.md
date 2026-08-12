I have all the information needed. There is no `.env.example` file, and environment variables are passed via Docker Compose or set manually. I have the full picture of the repo, the existing README structure, all three tier start commands, and the project conventions. Here is the plan:

---

## Problem

`README.md` has no "Local development" section explaining how to run each tier individually (without Docker Compose). New contributors who want to work on a single tier — running the database via Docker but the API or frontend natively — have no documented path, causing two reported onboarding issues this month.

## Approach

Add a `## Local development` section to `README.md`, positioned after the existing `## Running locally with Docker Compose` section and before `## Project structure`. The section lists prerequisites (Node.js 22, PostgreSQL 17 reachable locally or via Docker) and a numbered list of commands to start each tier in order: the database, the migrations, the API, and the web frontend.

All commands are taken directly from the real `scripts` entries in each tier's `package.json` (`src/api/package.json`: `npm run dev`; `src/web/package.json`: `npm run dev`; `src/db/package.json`: `npm run migrate`) and from the existing Docker/`docker-compose.yml` configuration. `DATABASE_URL` and `API_URL` values match the defaults already documented in the README and used by `docker-compose.yml`.

No new files are created. No code is changed — only `README.md`.

## Steps

1. **Edit `README.md`** — insert the following section between the end of the `## Running locally with Docker Compose` block (the "Rebuild after code changes" sub-section) and `## Project structure`:

```markdown
## Local development

Run each tier directly on your machine (without Docker Compose) for faster iteration.

### Prerequisites

- [Node.js 22](https://nodejs.org/) (matches the version used in the Docker images)
- PostgreSQL 17 running locally, or start only the database container:
  ```bash
  docker compose up postgres
  ```

### Start each tier

1. **Apply database migrations**
   ```bash
   cd src/db
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate
   ```

2. **Start the API** (Express on port 3001)
   ```bash
   cd src/api
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run dev
   ```

3. **Start the web frontend** (Next.js on port 3000)
   ```bash
   cd src/web
   API_URL=http://localhost:3001 npm run dev
   ```

Open [http://localhost:3000](http://localhost:3000) once all three tiers are running.
```

## Done when

`README.md` contains a `## Local development` heading with a numbered list of start commands covering the migrations, API, and web frontend steps, matching the exact `npm run` scripts defined in each tier's `package.json`.

## Out of scope

- Adding a `.env.example` file (separate task referenced in `agents.md`).
- Changes to any source code, Dockerfiles, or `docker-compose.yml`.
- Documentation for the Terraform / GCP deployment path.
- Adding automated tests for the README content.
