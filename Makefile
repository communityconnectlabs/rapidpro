# Local infra (Postgres/PostGIS, Redis, Elasticsearch) — run from repo root.

DOCKER_COMPOSE ?= docker compose
COMPOSE_FILE ?= docker-compose.yml

.PHONY: start stop restart

start:
	$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) up -d

stop:
	$(DOCKER_COMPOSE) -f $(COMPOSE_FILE) stop

restart: stop start
