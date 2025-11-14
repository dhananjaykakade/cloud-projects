# 🐳 Docker Quick Reference

Quick commands for managing Dockerized applications.

## 🚀 Quick Start

```bash
# Deploy any project
cd QuestionX_XXX
docker-compose up -d

# Stop any project
docker-compose down

# View logs
docker-compose logs -f
```

## 📦 All Applications

| # | Application | Port | Database | Command |
|---|-------------|------|----------|---------|
| 1 | Node.js Inventory | 3000 | MongoDB | `cd Question1_NodeJS && docker-compose up -d` |
| 2 | PHP Products | 8080 | PostgreSQL | `cd Question2_PHP && docker-compose up -d` |
| 3 | Django Tasks | 8000 | PostgreSQL | `cd Question3_Django && docker-compose up -d` |
| 4 | Rails Blog | 3001 | PostgreSQL | `cd Question4_Ruby && docker-compose up -d` |
| 5 | FastAPI Products | 8001 | MongoDB | `cd Question5_Python_Docker && docker-compose up -d` |
| 6 | Flask Todo | 5000 | PostgreSQL | `cd Question6_Flask && docker-compose up -d` |
| 7 | Spring Boot Employees | 8081 | PostgreSQL | `cd Question7_Java && docker-compose up -d` |
| 8 | Sinatra API | 4567 | MongoDB | `cd Question8_Ruby_Sinatra && docker-compose up -d` |
| 9 | PHP Form | 8082 | MongoDB | `cd Question9_PHP_Form && docker-compose up -d` |
| 10 | Django Blog | 8001 | PostgreSQL | `cd Question10_Django_Blog && docker-compose up -d` |

## 🔧 Common Commands

### Start/Stop Services

```bash
# Start services in background
docker-compose up -d

# Start with logs visible
docker-compose up

# Stop services
docker-compose down

# Stop and remove volumes (deletes data)
docker-compose down -v

# Restart services
docker-compose restart
```

### View Information

```bash
# View running containers
docker ps

# View all containers (including stopped)
docker ps -a

# View logs
docker-compose logs

# Follow logs (real-time)
docker-compose logs -f

# View logs for specific service
docker-compose logs -f nodejs_app

# View last 50 lines
docker-compose logs --tail=50
```

### Build/Rebuild

```bash
# Build images
docker-compose build

# Build without cache
docker-compose build --no-cache

# Rebuild and restart
docker-compose up -d --build
```

### Execute Commands

```bash
# Open shell in container
docker-compose exec nodejs_app sh
docker-compose exec postgres bash

# Run command in container
docker-compose exec nodejs_app npm install
docker-compose exec postgres psql -U postgres

# Run one-time command
docker-compose run nodejs_app npm test
```

### Database Access

```bash
# PostgreSQL
docker-compose exec postgres psql -U postgres -d database_name

# MongoDB
docker-compose exec mongodb mongosh -u admin -p password123
```

### Check Health

```bash
# View service status
docker-compose ps

# View health checks
docker ps --format "table {{.Names}}\t{{.Status}}"

# Inspect container details
docker inspect container_name
```

## 🧹 Cleanup Commands

```bash
# Remove stopped containers
docker container prune -f

# Remove unused images
docker image prune -a -f

# Remove unused volumes
docker volume prune -f

# Remove unused networks
docker network prune -f

# Remove everything unused
docker system prune -a --volumes -f
```

## 🔍 Troubleshooting

### Port Already in Use

```bash
# Find process using port (Windows)
netstat -ano | findstr :3000

# Find process using port (Linux)
sudo lsof -i :3000

# Change port in docker-compose.yml
ports:
  - "3002:3000"  # External:Internal
```

### Container Won't Start

```bash
# Check logs
docker-compose logs service_name

# Check container status
docker-compose ps

# Remove and recreate
docker-compose down
docker-compose up -d --build
```

### Database Connection Failed

```bash
# Check database is healthy
docker-compose ps

# Restart database
docker-compose restart postgres

# Check database logs
docker-compose logs postgres

# Wait for database to be ready
docker-compose up -d
sleep 10
docker-compose restart app_service
```

### Out of Disk Space

```bash
# Check disk usage
docker system df

# Clean up everything
docker system prune -a --volumes -f

# Remove specific volume
docker volume rm volume_name
```

## 📊 Resource Management

### View Resource Usage

```bash
# Real-time stats
docker stats

# Container disk usage
docker system df

# Detailed container info
docker inspect container_name
```

### Set Resource Limits

Add to docker-compose.yml:

```yaml
services:
  app:
    deploy:
      resources:
        limits:
          cpus: '0.5'
          memory: 512M
        reservations:
          cpus: '0.25'
          memory: 256M
```

## 🌐 Networking

```bash
# List networks
docker network ls

# Inspect network
docker network inspect app_network

# Connect container to network
docker network connect network_name container_name

# Disconnect container from network
docker network disconnect network_name container_name
```

## 💾 Volume Management

```bash
# List volumes
docker volume ls

# Inspect volume
docker volume inspect volume_name

# Remove volume
docker volume rm volume_name

# Backup volume
docker run --rm -v volume_name:/data -v $(pwd):/backup ubuntu tar czf /backup/backup.tar.gz /data

# Restore volume
docker run --rm -v volume_name:/data -v $(pwd):/backup ubuntu tar xzf /backup/backup.tar.gz -C /data --strip 1
```

## 🔐 Security

### Change Default Passwords

Edit docker-compose.yml:

```yaml
environment:
  POSTGRES_PASSWORD: your_secure_password
  MONGO_INITDB_ROOT_PASSWORD: your_secure_password
```

### Use Environment Files

Create `.env`:

```env
DB_PASSWORD=secure_password
DB_USER=app_user
```

Reference in docker-compose.yml:

```yaml
environment:
  DB_PASSWORD: ${DB_PASSWORD}
  DB_USER: ${DB_USER}
```

## 📝 Logging

### Configure Logging

Add to docker-compose.yml:

```yaml
services:
  app:
    logging:
      driver: "json-file"
      options:
        max-size: "10m"
        max-file: "3"
```

### View Logs

```bash
# All logs
docker-compose logs

# Specific service
docker-compose logs nodejs_app

# With timestamps
docker-compose logs -t

# Follow logs
docker-compose logs -f

# Last N lines
docker-compose logs --tail=100
```

## 🚀 Deployment Scripts

### Linux/macOS

```bash
# Make script executable
chmod +x docker-deploy-linux.sh

# Run script
./docker-deploy-linux.sh

# Or with command
./docker-deploy-linux.sh deploy-all
./docker-deploy-linux.sh stop-all
./docker-deploy-linux.sh status
```

### Windows

```cmd
# Run script
docker-deploy-windows.bat

# Interactive menu will appear
```

## 🎯 Access URLs

After deployment:

- Question 1: http://localhost:3000
- Question 2: http://localhost:8080
- Question 3: http://localhost:8000
- Question 4: http://localhost:3001
- Question 5: http://localhost:8001 (docs: /docs)
- Question 6: http://localhost:5000
- Question 7: http://localhost:8081
- Question 8: http://localhost:4567
- Question 9: http://localhost:8082
- Question 10: http://localhost:8001 (admin: /admin)

## 💡 Tips

1. **Always check logs** if something doesn't work
2. **Wait for health checks** after starting services
3. **Use `docker-compose ps`** to verify all services are up
4. **Rebuild with `--no-cache`** if dependencies change
5. **Use volumes** for persistent data
6. **Stop unused containers** to free resources
7. **Use `.dockerignore`** to reduce image size
8. **Tag images** for version control
9. **Use multi-stage builds** for smaller images (Java, Go)
10. **Monitor logs** with `docker-compose logs -f`

## 🆘 Emergency Recovery

```bash
# Stop everything
docker stop $(docker ps -aq)

# Remove all containers
docker rm $(docker ps -aq)

# Remove all volumes (DELETES DATA!)
docker volume rm $(docker volume ls -q)

# Clean system
docker system prune -a --volumes -f

# Start fresh
cd QuestionX_XXX
docker-compose up -d --build
```

---

**See [DOCKER_DEPLOYMENT_GUIDE.md](DOCKER_DEPLOYMENT_GUIDE.md) for detailed documentation.**
