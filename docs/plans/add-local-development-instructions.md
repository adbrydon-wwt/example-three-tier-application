I now have everything I need. Let me write the plan.

## Problem

`README.md` has no local development instructions for running the three tiers outside Docker Compose. New contributors cannot start the stack tier-by-tier, causing repeated onboarding friction.

## Approach

Insert a `## Local development` section into `README.md`, positioned after the existing `## Running locally with Docker Compose` section and before `## Project structure`. The section lists prerequisites (Node.js 22) and a numbered list of commands — one per tier — taken directly from the verified `scripts` entries in each tier's `package.json` and the existing `DATABASE_URL` value already used in `docker-compose.yml` and the `## Database migrations` section.

## Steps

1. **Edit `README.md`**: insert the following block between the end of the `## Running locally with Docker Compose` section (after the `docker compose up --build` rebuild block) and the `## Project structure` heading:

```markdown
## Local development

Run each tier directly on your machine without Docker, using the PostgreSQL container for the database.

### Prerequisites

- [Node.js 22](https://nodejs.org/) (matches the Docker images)
- A running PostgreSQL instance — the quickest way is to start just the database container:

```bash
docker compose up postgres
```

### Start each tier

Run these steps in order, each in its own terminal:

1. **Apply database migrations** (`src/db/`)

   ```bash
   cd src/db
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run migrate
   ```

2. **Start the API** on port 3001 (`src/api/`)

   ```bash
   cd src/api
   DATABASE_URL=postgres://app:app@localhost:5432/app npm run dev
   ```

3. **Start the web frontend** on port 3000 (`src/web/`)

   ```bash
   cd src/web
   API_URL=http://localhost:3001 npm run dev
   ```

Once all three are running, open [http://localhost:3000](http://localhost:3000).
```

No other files are changed.

## Done when

`README.md` contains a `## Local development` heading with a numbered list of start commands (steps 1–3 above covering migrations, API, and web frontend).

## Out of scope

- Changes to any source code, Dockerfiles, or `docker-compose.yml`
- Adding `.env` or `.env.example` files
- CI/CD or test configuration
- Any other README section
