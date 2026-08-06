#!/bin/bash

# Docker management script for Student Attendance Management System

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to check if Docker is running
check_docker() {
    if ! docker info > /dev/null 2>&1; then
        print_error "Docker is not running. Please start Docker Desktop first."
        exit 1
    fi
    print_success "Docker is running"
}

# Function to show help
show_help() {
    echo "Usage: $0 [COMMAND]"
    echo ""
    echo "Commands:"
    echo "  start-prod     Start production services"
    echo "  start-dev      Start development services"
    echo "  stop           Stop all services"
    echo "  restart        Restart all services"
    echo "  logs           Show logs for all services"
    echo "  logs-frontend  Show frontend logs"
    echo "  logs-backend   Show backend logs"
    echo "  shell-frontend Access frontend container shell"
    echo "  shell-backend  Access backend container shell"
    echo "  rebuild        Rebuild and start all services"
    echo "  clean          Stop and remove all containers, networks, and volumes"
    echo "  status         Show status of all services"
    echo "  help           Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 start-prod"
    echo "  $0 start-dev"
    echo "  $0 logs"
}

# Function to start production services
start_prod() {
    print_status "Starting production services..."
    check_docker
    docker-compose up --build -d
    print_success "Production services started successfully!"
    print_status "Frontend: http://localhost:3000"
    print_status "Backend: http://localhost:5001"
}

# Function to start development services
start_dev() {
    print_status "Starting development services..."
    check_docker
    docker-compose -f docker-compose.dev.yml up --build -d
    print_success "Development services started successfully!"
    print_status "Frontend: http://localhost:3000"
    print_status "Backend: http://localhost:5001"
}

# Function to stop services
stop_services() {
    print_status "Stopping all services..."
    docker-compose down
    docker-compose -f docker-compose.dev.yml down
    print_success "All services stopped successfully!"
}

# Function to restart services
restart_services() {
    print_status "Restarting all services..."
    stop_services
    sleep 2
    start_prod
}

# Function to show logs
show_logs() {
    print_status "Showing logs for all services..."
    docker-compose logs -f
}

# Function to show frontend logs
show_frontend_logs() {
    print_status "Showing frontend logs..."
    docker-compose logs -f frontend
}

# Function to show backend logs
show_backend_logs() {
    print_status "Showing backend logs..."
    docker-compose logs -f backend
}

# Function to access frontend container shell
shell_frontend() {
    print_status "Accessing frontend container shell..."
    docker exec -it $(docker-compose ps -q frontend) sh
}

# Function to access backend container shell
shell_backend() {
    print_status "Accessing backend container shell..."
    docker exec -it $(docker-compose ps -q backend) sh
}

# Function to rebuild services
rebuild_services() {
    print_status "Rebuilding and starting all services..."
    check_docker
    docker-compose down
    docker-compose up --build -d
    print_success "Services rebuilt and started successfully!"
}

# Function to clean everything
clean_all() {
    print_warning "This will remove all containers, networks, and volumes. Are you sure? (y/N)"
    read -r response
    if [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
        print_status "Cleaning all Docker resources..."
        docker-compose down -v
        docker-compose -f docker-compose.dev.yml down -v
        docker system prune -f
        print_success "All Docker resources cleaned successfully!"
    else
        print_status "Clean operation cancelled."
    fi
}

# Function to show status
show_status() {
    print_status "Showing status of all services..."
    docker-compose ps
    echo ""
    print_status "Docker system info:"
    docker system df
}

# Main script logic
case "${1:-help}" in
    start-prod)
        start_prod
        ;;
    start-dev)
        start_dev
        ;;
    stop)
        stop_services
        ;;
    restart)
        restart_services
        ;;
    logs)
        show_logs
        ;;
    logs-frontend)
        show_frontend_logs
        ;;
    logs-backend)
        show_backend_logs
        ;;
    shell-frontend)
        shell_frontend
        ;;
    shell-backend)
        shell_backend
        ;;
    rebuild)
        rebuild_services
        ;;
    clean)
        clean_all
        ;;
    status)
        show_status
        ;;
    help|--help|-h)
        show_help
        ;;
    *)
        print_error "Unknown command: $1"
        echo ""
        show_help
        exit 1
        ;;
esac
