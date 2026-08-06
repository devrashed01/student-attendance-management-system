# Makefile for Docker operations

.PHONY: help start-prod start-dev stop restart logs logs-frontend logs-backend shell-frontend shell-backend rebuild clean status

# Default target
help:
	@echo "Available commands:"
	@echo "  start-prod     - Start production services"
	@echo "  start-dev      - Start development services"
	@echo "  stop           - Stop all services"
	@echo "  restart        - Restart all services"
	@echo "  logs           - Show logs for all services"
	@echo "  logs-frontend  - Show frontend logs"
	@echo "  logs-backend   - Show backend logs"
	@echo "  shell-frontend - Access frontend container shell"
	@echo "  shell-backend  - Access backend container shell"
	@echo "  rebuild        - Rebuild and start all services"
	@echo "  clean          - Stop and remove all containers, networks, and volumes"
	@echo "  status         - Show status of all services"

# Start production services
start-prod:
	@echo "Starting production services..."
	docker-compose up --build -d
	@echo "Production services started successfully!"
	@echo "Frontend: http://localhost:3000"
	@echo "Backend: http://localhost:5001"

# Start development services
start-dev:
	@echo "Starting development services..."
	docker-compose -f docker-compose.dev.yml up --build -d
	@echo "Development services started successfully!"
	@echo "Frontend: http://localhost:3000"
	@echo "Backend: http://localhost:5001"

# Stop all services
stop:
	@echo "Stopping all services..."
	docker-compose down
	docker-compose -f docker-compose.dev.yml down
	@echo "All services stopped successfully!"

# Restart services
restart: stop
	@sleep 2
	@make start-prod

# Show logs for all services
logs:
	@echo "Showing logs for all services..."
	docker-compose logs -f

# Show frontend logs
logs-frontend:
	@echo "Showing frontend logs..."
	docker-compose logs -f frontend

# Show backend logs
logs-backend:
	@echo "Showing backend logs..."
	docker-compose logs -f backend

# Access frontend container shell
shell-frontend:
	@echo "Accessing frontend container shell..."
	docker exec -it $$(docker-compose ps -q frontend) sh

# Access backend container shell
shell-backend:
	@echo "Accessing backend container shell..."
	docker exec -it $$(docker-compose ps -q backend) sh

# Rebuild and start services
rebuild: stop
	@echo "Rebuilding and starting all services..."
	docker-compose up --build -d
	@echo "Services rebuilt and started successfully!"

# Clean everything
clean:
	@echo "This will remove all containers, networks, and volumes. Are you sure? (y/N)"
	@read -p "Enter y to confirm: " confirm; \
	if [ "$$confirm" = "y" ]; then \
		echo "Cleaning all Docker resources..."; \
		docker-compose down -v; \
		docker-compose -f docker-compose.dev.yml down -v; \
		docker system prune -f; \
		echo "All Docker resources cleaned successfully!"; \
	else \
		echo "Clean operation cancelled."; \
	fi

# Show status
status:
	@echo "Showing status of all services..."
	docker-compose ps
	@echo ""
	@echo "Docker system info:"
	docker system df
