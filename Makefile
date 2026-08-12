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
