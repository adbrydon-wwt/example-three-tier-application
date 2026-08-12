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
