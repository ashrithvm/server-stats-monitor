# Makefile
.PHONY: help build up down ssh ssh-root logs clean test status

# Variables
COMPOSE_FILE = docker-compose.yml
CONTAINER_NAME = server-stats-container
SSH_USER = devops
SSH_PORT = 2222

# Default target
help:
	@echo "Server Stats Monitor - Available Commands"
	@echo "=========================================="
	@echo "make build       - Build the Docker image"
	@echo "make up          - Start the container"
	@echo "make down        - Stop the container"
	@echo "make restart     - Restart the container"
	@echo "make ssh         - SSH into container as devops user"
	@echo "make ssh-root    - SSH into container as root"
	@echo "make exec        - Execute bash in container directly"
	@echo "make test        - Run server-stats.sh script"
	@echo "make logs        - View container logs"
	@echo "make status      - Check container status"
	@echo "make clean       - Stop and remove all resources"
	@echo "make rebuild     - Clean, build, and start fresh"

# Build the Docker image
build:
	@echo "Building Docker image..."
	docker compose -f $(COMPOSE_FILE) build

# Start the container
up:
	@echo "Starting container..."
	docker compose -f $(COMPOSE_FILE) up -d
	@echo "Waiting for SSH to be ready..."
	@sleep 3
	@echo "Container is ready!"
	@echo "SSH access: ssh $(SSH_USER)@localhost -p $(SSH_PORT)"
	@echo "Password: devops123"

# Stop the container
down:
	@echo "Stopping container..."
	docker compose -f $(COMPOSE_FILE) down

# Restart the container
restart: down up

# SSH into container as devops user
ssh:
	@echo "Connecting via SSH as $(SSH_USER)..."
	@echo "Password: devops123"
	ssh $(SSH_USER)@localhost -p $(SSH_PORT)

# SSH into container as root
ssh-root:
	@echo "Connecting via SSH as root..."
	@echo "Password: root123"
	ssh root@localhost -p $(SSH_PORT)

# Execute bash directly in container
exec:
	@echo "Executing bash in container..."
	docker exec -it $(CONTAINER_NAME) /bin/bash

# Run the server-stats script
test:
	@echo "Running server-stats.sh script..."
	docker exec -it $(CONTAINER_NAME) /usr/local/bin/server-stats.sh

# View container logs
logs:
	docker compose -f $(COMPOSE_FILE) logs -f

# Check container status
status:
	@echo "Container Status:"
	@docker ps -a --filter "name=$(CONTAINER_NAME)" --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

# Clean up all resources
clean:
	@echo "Cleaning up all resources..."
	docker compose -f $(COMPOSE_FILE) down -v
	@echo "Removing Docker image..."
	-docker rmi $(CONTAINER_NAME)
	@echo "Removing dangling images..."
	docker image prune -f
	@echo "Cleanup complete!"

# Rebuild everything from scratch
rebuild: clean build up
	@echo "Rebuild complete!"
