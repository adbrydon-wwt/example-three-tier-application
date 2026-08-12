I have everything I need. There is no existing `docs/` directory or `Makefile`. The `docker-compose.yml` has four services (`postgres`, `migrate`, `api`, `web`) and the `README.md` shows the exact raw commands contributors run by hand. The `agents.md` project conventions impose no restrictions on adding these files.

---

## Problem

Contributors must type full `docker compose` commands by hand (e.g. `docker compose up --build`, `docker compose down`, `docker compose logs -f`) because there is no shorthand and no developer-facing guide. Onboarding steps circulate in chat rather than living in the repo.

## Approach

Add two new files in one change:

1. **`Makefile`** at the repo root with `up`, `down`, and `logs` phony targets that wrap the existing `docker compose` commands exactly as shown in `README.md`.
2. **`docs/DEVELOPMENT.md`** (new file this change creates) explaining local development workflow, listing the three `make` targets, and cross-referencing the service topology already described in `README.md`.

No existing files are modified; no code, migrations, or Docker configuration changes.

## Steps

1. **Create `Makefile`** at the repo root with the following content:
   ```makefile
   .PHONY: up down logs

   ## Start all services (builds images first)
   up:
   	docker compose up --build

   ## Stop all services (preserves the postgres_data volume)
   down:
   	docker compose down

   ## Follow log output for all services
   logs:
   	docker compose logs -f
   ```
   - Use a real tab character (not spaces) for recipe indentation, as required by Make.
   - All three targets declared `.PHONY` because they have no output files.

2. **Create `docs/` directory** (implicit by creating the file below; no separate step needed).

3. **Create `docs/DEVELOPMENT.md`** (new file this change creates) with content that:
   - Opens with a one-line purpose statement.
   - Lists **Prerequisites** (Docker Desktop / Docker Engine + Compose plugin), matching the existing `README.md` wording.
   - Has a **Quick start** section showing `make up` and the URL `http://localhost:3000`.
   - Has a **Make targets** reference table:

     | Target | Command wrapped | Effect |
     |--------|----------------|--------|
     | `make up` | `docker compose up --build` | Builds images and starts all four services in dependency order |
     | `make down` | `docker compose down` | Stops containers; preserves the `postgres_data` volume |
     | `make logs` | `docker compose logs -f` | Streams combined log output for all services |

   - Has a **Service startup order** note (postgres → migrate → api → web) so contributors understand why the stack can take a moment on first run.
   - Closes with a **See also** pointer to `README.md` for API endpoints, migrations, and GCP deployment.

## Done when

- `Makefile` exists at the repo root containing `up`, `down`, and `logs` as `.PHONY` targets each wrapping the corresponding `docker compose` command.
- `docs/DEVELOPMENT.md` exists and mentions `make up` (and `make down`, `make logs`).
- No existing files are modified.
- Running `make up` in a shell with Docker available is equivalent to running `docker compose up --build`.

## Out of scope

- Modifying `README.md` (it already documents the raw commands; a cross-reference from it to `docs/DEVELOPMENT.md` would be a nice follow-up but is not required here).
- Adding further Make targets (e.g. `make build`, `make test`, `make clean -v`).
- Any changes to Docker configuration, source code, migrations, or CI workflows.
