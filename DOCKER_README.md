# Docker Setup for Student Attendance Management System

This project has been dockerized with both frontend and backend containers using Docker Compose.

## Prerequisites

- Docker Desktop installed and running
- Docker Compose (usually comes with Docker Desktop)

## Quick Start

### Production Build

To run the application in production mode:

```bash
# Build and start all services
docker-compose up --build

# Or run in detached mode
docker-compose up --build -d
```

The application will be available at:

- Frontend: http://localhost:3000
- Backend API: http://localhost:5001

### Development Build

To run the application in development mode with hot reloading:

```bash
# Build and start development services
docker-compose -f docker-compose.dev.yml up --build

# Or run in detached mode
docker-compose -f docker-compose.dev.yml up --build -d
```

## Docker Commands

### Basic Commands

```bash
# Start services
docker-compose up

# Start services in background
docker-compose up -d

# Stop services
docker-compose down

# View logs
docker-compose logs

# View logs for specific service
docker-compose logs frontend
docker-compose logs backend

# Rebuild and start services
docker-compose up --build

# Stop and remove containers, networks, and volumes
docker-compose down -v
```

### Development Commands

```bash
# Start development services
docker-compose -f docker-compose.dev.yml up

# Start development services in background
docker-compose -f docker-compose.dev.yml up -d

# Stop development services
docker-compose -f docker-compose.dev.yml down
```

### Container Management

```bash
# List running containers
docker ps

# Execute commands in running container
docker exec -it <container_name> sh

# Access frontend container
docker exec -it attendance-project-frontend-1 sh

# Access backend container
docker exec -it attendance-project-backend-1 sh
```

## Project Structure

```
attendance-project/
├── Dockerfile                 # Frontend production Dockerfile
├── Dockerfile.dev            # Frontend development Dockerfile
├── docker-compose.yml        # Production Docker Compose
├── docker-compose.dev.yml    # Development Docker Compose
├── nginx.conf               # Nginx configuration for frontend
├── .dockerignore            # Frontend Docker ignore file
├── backend/
│   ├── Dockerfile           # Backend production Dockerfile
│   ├── Dockerfile.dev       # Backend development Dockerfile
│   └── .dockerignore        # Backend Docker ignore file
└── ...
```

## Service Details

### Frontend Service

- **Port**: 3000 (mapped to container port 80)
- **Technology**: React + Vite
- **Web Server**: Nginx (production) / Vite dev server (development)
- **Features**:
  - Production: Static file serving with Nginx
  - Development: Hot reloading with Vite

### Backend Service

- **Port**: 5001
- **Technology**: Node.js + Express + TypeScript
- **Database**: SQLite with Prisma ORM
- **Features**:
  - Production: Optimized for production
  - Development: Hot reloading with nodemon

## Environment Variables

### Frontend

- `VITE_API_URL`: Backend API URL (default: http://localhost:5001/api)

### Backend

- `NODE_ENV`: Environment (production/development)
- `DATABASE_URL`: Database connection string

## Database

The application uses SQLite with Prisma ORM. The database file is persisted using Docker volumes.

### Database Commands

```bash
# Access backend container
docker exec -it attendance-project-backend-1 sh

# Run Prisma migrations
yarn prisma:migrate

# Generate Prisma client
yarn prisma:generate

# Seed database
yarn seed
```

## Troubleshooting

### Common Issues

1. **Port already in use**

   ```bash
   # Check what's using the port
   lsof -i :3000
   lsof -i :5001

   # Stop conflicting services or change ports in docker-compose.yml
   ```

2. **Container won't start**

   ```bash
   # Check logs
   docker-compose logs

   # Rebuild containers
   docker-compose up --build
   ```

3. **Database issues**

   ```bash
   # Reset database volume
   docker-compose down -v
   docker-compose up --build
   ```

4. **Permission issues**
   ```bash
   # Fix file permissions
   sudo chown -R $USER:$USER .
   ```

### Logs and Debugging

```bash
# View all logs
docker-compose logs -f

# View specific service logs
docker-compose logs -f frontend
docker-compose logs -f backend

# Access container shell
docker exec -it <container_name> sh
```

## Production Deployment

For production deployment, consider:

1. **Environment Variables**: Use proper `.env` files or environment management
2. **Database**: Switch from SQLite to PostgreSQL or MySQL
3. **SSL/TLS**: Configure HTTPS with proper certificates
4. **Monitoring**: Add health checks and monitoring
5. **Scaling**: Use Docker Swarm or Kubernetes for scaling

## Customization

### Changing Ports

Edit `docker-compose.yml` or `docker-compose.dev.yml`:

```yaml
services:
  frontend:
    ports:
      - '8080:80' # Change 8080 to your preferred port
  backend:
    ports:
      - '8081:5001' # Change 8081 to your preferred port
```

### Adding Services

To add new services (e.g., Redis, PostgreSQL):

```yaml
services:
  # ... existing services ...

  redis:
    image: redis:alpine
    ports:
      - '6379:6379'
    networks:
      - app-network
```

## Support

If you encounter issues:

1. Check the logs: `docker-compose logs`
2. Verify Docker is running: `docker --version`
3. Check container status: `docker ps`
4. Rebuild containers: `docker-compose up --build`
