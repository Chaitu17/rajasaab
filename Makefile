.PHONY: all build run test clean migrate-up migrate-down docker-up docker-down

# Build the application
build:
	go build -o bin/server ./cmd/server
	go build -o bin/migrate ./cmd/migrate

# Run the server
run: build
	./bin/server

# Run tests
test:
	go test -v ./...

# Clean build artifacts
clean:
	rm -rf bin/

# Database migrations
migrate-up: build
	./bin/migrate up

migrate-down: build
	./bin/migrate down

# Docker commands
docker-up:
	docker-compose up -d

docker-down:
	docker-compose down

# Install dependencies
deps:
	go mod download

# Start development environment
dev: docker-up migrate-up run
