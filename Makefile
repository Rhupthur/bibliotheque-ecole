.PHONY: up down build test lint clean

up:
	docker compose up --build

down:
	docker compose down

down-v:
	docker compose down -v

build:
	docker compose build --no-cache

test:
	cd services/auth && go test ./... -v
	cd services/livres && go test ./... -v
	cd services/utilisateurs && go test ./... -v
	cd services/emprunts && go test ./... -v

lint:
	cd services/auth && golangci-lint run
	cd services/livres && golangci-lint run
	cd services/utilisateurs && golangci-lint run
	cd services/emprunts && golangci-lint run

clean:
	docker system prune -f
	docker volume prune -f
