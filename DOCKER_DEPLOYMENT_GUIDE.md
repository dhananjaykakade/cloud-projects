# 🐳 Docker Deployment Guide - Cloud Migration Lab

This guide covers Docker and Docker Compose deployment for all 10 lab applications.

## 📋 Table of Contents

1. [Prerequisites](#prerequisites)
2. [Quick Start Guide](#quick-start-guide)
3. [Individual Project Deployment](#individual-project-deployment)
4. [Port Mappings](#port-mappings)
5. [Environment Variables](#environment-variables)
6. [Troubleshooting](#troubleshooting)
7. [Stopping Services](#stopping-services)

---

## Prerequisites

### Required Software

**Windows:**
```bash
# Install Docker Desktop for Windows
# Download from: https://www.docker.com/products/docker-desktop

# Verify installation
docker --version
docker-compose --version
```

**Linux:**
```bash
# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Add user to docker group
sudo usermod -aG docker $USER
newgrp docker

# Verify installation
docker --version
docker-compose --version
```

---

## Quick Start Guide

### Deploy All Applications

**Windows (PowerShell):**
```powershell
cd "D:\cloud project"

# Start all projects
Get-ChildItem -Directory -Filter "Question*" | ForEach-Object {
    Write-Host "Starting $($_.Name)..." -ForegroundColor Green
    Set-Location $_.FullName
    docker-compose up -d
    Set-Location ..
}

# Check running containers
docker ps
```

**Linux:**
```bash
cd /home/student/cloud_project

# Start all projects
for dir in Question*/; do
    echo "Starting $dir..."
    cd "$dir"
    docker-compose up -d
    cd ..
done

# Check running containers
docker ps
```

### Access Applications

Once deployed, access each application through these URLs:

- **Question 1 (Node.js)**: http://localhost:3000
- **Question 2 (PHP)**: http://localhost:8080
- **Question 3 (Django Tasks)**: http://localhost:8000
- **Question 4 (Ruby on Rails)**: http://localhost:3001
- **Question 5 (FastAPI)**: http://localhost:8001 (API docs: http://localhost:8001/docs)
- **Question 6 (Flask)**: http://localhost:5000
- **Question 7 (Java Spring Boot)**: http://localhost:8081
- **Question 8 (Ruby Sinatra)**: http://localhost:4567
- **Question 9 (PHP Form)**: http://localhost:8082
- **Question 10 (Django Blog)**: http://localhost:8001

---

## Individual Project Deployment

### Question 1 - Node.js + MongoDB

```bash
cd Question1_NodeJS
docker-compose up -d

# View logs
docker-compose logs -f nodejs_app

# Access: http://localhost:3000
```

**Components:**
- MongoDB 7.0 (Port 27017)
- Node.js 18 application (Port 3000)
- Persistent MongoDB data volume

**Credentials:**
- MongoDB: admin / password123

---

### Question 2 - PHP + PostgreSQL

```bash
cd Question2_PHP
docker-compose up -d

# View logs
docker-compose logs -f php_app

# Access: http://localhost:8080
```

**Components:**
- PostgreSQL 15 (Port 5432)
- PHP 8.2 with Apache (Port 8080)
- Persistent PostgreSQL data volume

**Credentials:**
- PostgreSQL: postgres / password123

---

### Question 3 - Django Tasks + PostgreSQL

```bash
cd Question3_Django
docker-compose up -d

# View logs
docker-compose logs -f django_app

# Access: http://localhost:8000
```

**Components:**
- PostgreSQL 15 (Port 5433)
- Django 4.2 with Gunicorn (Port 8000)
- Auto-runs migrations on startup

**Credentials:**
- PostgreSQL: postgres / password123

---

### Question 4 - Ruby on Rails + PostgreSQL

```bash
cd Question4_Ruby
docker-compose up -d

# View logs
docker-compose logs -f rails_app

# Access: http://localhost:3001
```

**Components:**
- PostgreSQL 15 (Port 5434)
- Rails 7.1 application (Port 3001)
- Auto-creates database and runs migrations

**Credentials:**
- PostgreSQL: postgres / password123

---

### Question 5 - FastAPI + MongoDB (Already Dockerized)

```bash
cd Question5_Python_Docker
docker-compose up -d

# View logs
docker-compose logs -f fastapi_app

# Access: http://localhost:8001
# API Docs: http://localhost:8001/docs
```

**Components:**
- MongoDB 7.0 (Port 27017)
- FastAPI with Uvicorn (Port 8001)
- Health checks enabled

**Credentials:**
- MongoDB: admin / password123

---

### Question 6 - Flask + PostgreSQL

```bash
cd Question6_Flask
docker-compose up -d

# View logs
docker-compose logs -f flask_app

# Access: http://localhost:5000
```

**Components:**
- PostgreSQL 15 (Port 5435)
- Flask with Gunicorn (Port 5000)
- Auto-creates database tables

**Credentials:**
- PostgreSQL: postgres / password123

---

### Question 7 - Java Spring Boot + PostgreSQL

```bash
cd Question7_Java
docker-compose up -d

# View logs (takes ~30 seconds for Maven build)
docker-compose logs -f java_app

# Access: http://localhost:8081
```

**Components:**
- PostgreSQL 15 (Port 5436)
- Spring Boot 3.2 with Java 17 (Port 8081)
- Multi-stage build (Maven + JRE)

**Credentials:**
- PostgreSQL: postgres / password123

**Note:** First build takes 2-3 minutes due to Maven dependencies

---

### Question 8 - Ruby Sinatra + MongoDB

```bash
cd Question8_Ruby_Sinatra
docker-compose up -d

# View logs
docker-compose logs -f sinatra_app

# Access: http://localhost:4567
```

**Components:**
- MongoDB 7.0 (Port 27018)
- Sinatra 3.2 API (Port 4567)
- Lightweight Ruby framework

**Credentials:**
- MongoDB: admin / password123

---

### Question 9 - PHP Form + MongoDB

```bash
cd Question9_PHP_Form
docker-compose up -d

# View logs
docker-compose logs -f php_form_app

# Access: http://localhost:8082
```

**Components:**
- MongoDB 7.0 (Port 27019)
- PHP 8.2 with Apache and MongoDB extension (Port 8082)
- File upload support with persistent volume

**Credentials:**
- MongoDB: admin / password123

---

### Question 10 - Django Blog + PostgreSQL

```bash
cd Question10_Django_Blog
docker-compose up -d

# View logs
docker-compose logs -f django_blog_app

# Access: http://localhost:8001
# Admin: http://localhost:8001/admin
```

**Components:**
- PostgreSQL 15 (Port 5437)
- Django 4.2 with Gunicorn (Port 8001)
- Auto-creates superuser: admin / admin123

**Credentials:**
- PostgreSQL: postgres / password123
- Django Admin: admin / admin123

---

## Port Mappings

| Application | App Port | Database Port | Database Type |
|-------------|----------|---------------|---------------|
| Question 1  | 3000     | 27017         | MongoDB       |
| Question 2  | 8080     | 5432          | PostgreSQL    |
| Question 3  | 8000     | 5433          | PostgreSQL    |
| Question 4  | 3001     | 5434          | PostgreSQL    |
| Question 5  | 8001     | 27017         | MongoDB       |
| Question 6  | 5000     | 5435          | PostgreSQL    |
| Question 7  | 8081     | 5436          | PostgreSQL    |
| Question 8  | 4567     | 27018         | MongoDB       |
| Question 9  | 8082     | 27019         | MongoDB       |
| Question 10 | 8001     | 5437          | PostgreSQL    |

**Note:** Question 5 and 10 both use port 8001 - deploy only one at a time or modify port in docker-compose.yml

---

## Environment Variables

All applications use `.env` files for configuration. Docker Compose sets these automatically, but you can customize:

### PostgreSQL Applications (2, 3, 4, 6, 7, 10)

```yaml
environment:
  POSTGRES_DB: your_database
  POSTGRES_USER: your_user
  POSTGRES_PASSWORD: your_password
```

### MongoDB Applications (1, 5, 8, 9)

```yaml
environment:
  MONGO_INITDB_ROOT_USERNAME: your_user
  MONGO_INITDB_ROOT_PASSWORD: your_password
```

---

## Troubleshooting

### Check Container Status

```bash
# List all containers
docker ps -a

# Check specific project
cd Question1_NodeJS
docker-compose ps
```

### View Logs

```bash
# All services
docker-compose logs

# Specific service
docker-compose logs -f nodejs_app

# Last 100 lines
docker-compose logs --tail=100
```

### Restart Services

```bash
# Restart all services
docker-compose restart

# Restart specific service
docker-compose restart nodejs_app
```

### Rebuild Containers

```bash
# Rebuild without cache
docker-compose build --no-cache

# Rebuild and restart
docker-compose up -d --build
```

### Port Already in Use

```bash
# Find process using port
# Windows
netstat -ano | findstr :3000

# Linux
sudo lsof -i :3000

# Kill process (Linux)
sudo kill -9 <PID>

# Or change port in docker-compose.yml
ports:
  - "3002:3000"  # Use 3002 instead
```

### Database Connection Issues

```bash
# Check database health
docker-compose exec postgres pg_isready -U postgres
docker-compose exec mongodb mongosh --eval "db.adminCommand('ping')"

# Restart database
docker-compose restart postgres
docker-compose restart mongodb
```

### Clean Start (Remove all data)

```bash
# Stop and remove containers, networks, volumes
docker-compose down -v

# Rebuild and start fresh
docker-compose up -d --build
```

---

## Stopping Services

### Stop Single Project

```bash
cd Question1_NodeJS
docker-compose down

# Stop and remove volumes (deletes data)
docker-compose down -v
```

### Stop All Projects

**Windows:**
```powershell
Get-ChildItem -Directory -Filter "Question*" | ForEach-Object {
    Write-Host "Stopping $($_.Name)..." -ForegroundColor Yellow
    Set-Location $_.FullName
    docker-compose down
    Set-Location ..
}
```

**Linux:**
```bash
for dir in Question*/; do
    echo "Stopping $dir..."
    cd "$dir"
    docker-compose down
    cd ..
done
```

### Remove All Containers and Volumes

```bash
# Stop all containers
docker stop $(docker ps -aq)

# Remove all containers
docker rm $(docker ps -aq)

# Remove all volumes
docker volume prune -f

# Remove all networks
docker network prune -f
```

---

## Health Checks

All containers include health checks. View health status:

```bash
docker ps --format "table {{.Names}}\t{{.Status}}"
```

**Healthy status example:**
```
NAMES                 STATUS
nodejs_app            Up 2 minutes (healthy)
nodejs_mongo          Up 2 minutes (healthy)
```

---

## Docker Commands Reference

```bash
# Build images
docker-compose build

# Start services (detached)
docker-compose up -d

# Start services (with logs)
docker-compose up

# Stop services
docker-compose down

# View logs
docker-compose logs -f

# Execute command in container
docker-compose exec nodejs_app sh
docker-compose exec postgres psql -U postgres

# List services
docker-compose ps

# Restart service
docker-compose restart nodejs_app

# Scale service (if stateless)
docker-compose up -d --scale nodejs_app=3

# View resource usage
docker stats
```

---

## Production Considerations

### Security

1. **Change default passwords** in docker-compose.yml
2. **Use secrets** instead of environment variables:
   ```yaml
   secrets:
     db_password:
       file: ./db_password.txt
   ```
3. **Run as non-root user** in Dockerfile:
   ```dockerfile
   USER node
   ```

### Performance

1. **Use production servers** (Gunicorn, Puma, Nginx)
2. **Enable connection pooling** for databases
3. **Set resource limits**:
   ```yaml
   deploy:
     resources:
       limits:
         cpus: '0.5'
         memory: 512M
   ```

### Monitoring

1. **Add logging drivers**:
   ```yaml
   logging:
     driver: "json-file"
     options:
       max-size: "10m"
       max-file: "3"
   ```

2. **Use Docker health checks** (already included in all Dockerfiles)

3. **Monitor with Portainer or cAdvisor**

---

## Migration from Windows to Linux

All Docker configurations work identically on Windows and Linux. Simply:

1. **Copy project folders** to Linux system
2. **Install Docker** (see Prerequisites)
3. **Run same commands**:
   ```bash
   docker-compose up -d
   ```

**No code changes needed!** Docker provides true platform independence.

---

## Support

For issues:
1. Check logs: `docker-compose logs -f`
2. Verify health: `docker ps`
3. Restart services: `docker-compose restart`
4. Clean rebuild: `docker-compose down -v && docker-compose up -d --build`

---

## Summary

✅ All 10 applications fully Dockerized
✅ One-command deployment per project
✅ Automatic database setup and migrations
✅ Health checks and auto-restart
✅ Persistent data volumes
✅ Platform-independent (Windows/Linux)
✅ Production-ready configurations

**Start any project with:**
```bash
cd QuestionX_XXX
docker-compose up -d
```

**Access at:** http://localhost:[port]
