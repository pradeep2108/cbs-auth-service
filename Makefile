# =============================================================================
# CBS Auth Service — Developer Makefile
# =============================================================================

.PHONY: up down logs clean help

.DEFAULT_GOAL := help

## up: Start Zitadel + Postgres in detached mode
up:
	@if [ ! -f .env ]; then \
		echo "ERROR: .env not found. Run: cp .env.example .env"; \
		exit 1; \
	fi
	docker compose up -d

## down: Stop all services (data is preserved)
down:
	docker compose down

## logs: Tail logs for all services (Ctrl+C to exit)
logs:
	docker compose logs -f

## clean: Stop all services AND delete all volumes (destroys database)
clean:
	@echo "WARNING: This will delete the Zitadel database. Ctrl+C in 3s to abort..."
	@sleep 3
	docker compose down -v --remove-orphans

## help: Show this help message
help:
	@echo ""
	@echo "CBS Auth Service — Local Dev Commands"
	@echo "======================================"
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/## /  /' | column -t -s ':'
	@echo ""
