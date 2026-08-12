Good — only the `web` service maps a host port (`3000:3000`). The postgres service has no `ports:` entry, so the port clash contributors hit is when they already have a local PostgreSQL instance running on 5432 and either add a host port mapping themselves or try to `docker compose up` and find the migrate/manual connection strings fail because `localhost:5432` resolves to their system Postgres rather than the containerised one. The fix is to either expose postgres on a different host port (e.g. `5433:5432`) or stop the local postgres first.

I now have a complete picture of the README structure and the exact technical details needed for both edits. Here is the plan:

---

## Problem

`README.md` has no table of contents, making navigation difficult in a document with seven `##`-level sections. Three contributors this month also hit a PostgreSQL port clash (a local PostgreSQL instance already occupying `5432` conflicts when they run migrations manually via `localhost:5432` or if they add a host-port mapping for the containerised postgres), and there is no documented fix anywhere in the repo.

## Approach

Make two additive edits to `README.md` only:

1. **Insert a Table of Contents** — a plain Markdown bulleted list of anchor links to every existing `##` section — immediately after the opening title/description paragraph (before the `## Architecture` heading).
2. **Append a Troubleshooting section** — a new `## Troubleshooting` heading at the very end of the file with a sub-section covering the postgres port-5432 clash: cause, symptom, and two remedies (stop the local postgres service before running `docker compose up`, or expose the container on an alternate host port such as `5433:5432` in `docker-compose.yml`).

No existing content is removed or reordered.

## Steps

1. **Edit `README.md` — insert Table of Contents**

   After the opening description paragraph (the line ending `…communicate.`) and before the `## Architecture` heading, insert:

   ```markdown
   ## Table of contents

   - [Architecture](#architecture)
   - [Running locally with Docker Compose](#running-locally-with-docker-compose)
   - [Project structure](#project-structure)
   - [Deploying to GCP](#deploying-to-gcp)
   - [Database migrations](#database-migrations)
   - [Troubleshooting](#troubleshooting)
   ```

2. **Edit `README.md` — append Troubleshooting section**

   After the last line of the existing "Database migrations" section (the sentence `When running via Docker Compose the \`migrate\` service handles this automatically on startup.`), append:

   ````markdown
   ## Troubleshooting

   ### Port 5432 already in use

   **Symptom:** `docker compose up` fails with an error such as:
   ```
   Error starting userland proxy: listen tcp4 0.0.0.0:5432: bind: address already in use
   ```
   or migrations fail immediately because `localhost:5432` resolves to a pre-existing local PostgreSQL instance instead of the containerised one.

   **Cause:** A PostgreSQL instance is already running on the host and occupying port 5432.

   **Fix — option A (recommended):** Stop the local PostgreSQL service before starting the stack:
   ```bash
   # macOS (Homebrew)
   brew services stop postgresql

   # Linux (systemd)
   sudo systemctl stop postgresql
   ```
   Then run `docker compose up --build` as normal.

   **Fix — option B:** Map the containerised postgres to a different host port so both can coexist. Add a `ports` entry to the `postgres` service in `docker-compose.yml`:
   ```yaml
   postgres:
     image: postgres:17-alpine
     ports:
       - "5433:5432"   # exposes container postgres on host port 5433
   ```
   Then use port `5433` in any manual `DATABASE_URL` connection strings:
   ```bash
   DATABASE_URL=postgres://app:app@localhost:5433/app npx node-pg-migrate up
   ```
   The inter-container connections (`postgres://app:app@postgres:5432/app`) are unaffected — they use the internal Docker network and do not go through the host port.
   ````

## Done when

- `README.md` contains a `## Table of contents` block immediately after the opening description and before `## Architecture`, with anchor links to all seven `##` sections (including the new Troubleshooting one).
- `README.md` ends with a `## Troubleshooting` section containing a `### Port 5432 already in use` sub-section that documents the symptom, cause, and both fixes.
- Every line of the original `README.md` is still present and unmodified.

## Out of scope

- Changes to `docker-compose.yml` (the troubleshooting section documents the port mapping as an optional user action, not a default change).
- Any other source files (`src/`, Terraform, Dockerfiles).
- Adding troubleshooting entries for issues other than the port clash.
- Automated tests or CI checks for README content.
