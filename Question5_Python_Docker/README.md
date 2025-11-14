# Question 5 - FastAPI Docker Microservice

## Overview
A containerized RESTful microservice built with FastAPI and MongoDB, demonstrating Docker containerization, async operations, and modern Python API development.

## Features
- ✅ Fully containerized with Docker
- ✅ Async/await MongoDB operations
- ✅ Auto-generated OpenAPI documentation
- ✅ Pydantic data validation
- ✅ CORS enabled
- ✅ Health check endpoint
- ✅ Production-ready with uvicorn
- ✅ Docker Compose orchestration

## Technology Stack
- **Framework**: FastAPI 0.109
- **Language**: Python 3.11
- **Database**: MongoDB 7.0
- **Server**: Uvicorn
- **Container**: Docker + Docker Compose
- **ORM**: Motor (async MongoDB driver)

## Prerequisites

### Windows
- Docker Desktop ([Download](https://www.docker.com/products/docker-desktop))
- WSL2 enabled (for Docker Desktop)

### Linux
- Docker Engine (installed via script)
- Docker Compose (installed via script)

## Installation

### Windows Deployment

1. **Install Docker Desktop**
   ```bash
   # Download from https://www.docker.com/products/docker-desktop
   # Enable WSL2 integration
   # Start Docker Desktop
   ```

2. **Deploy with Docker Compose**
   ```bash
   cd C:\Question5_Python_Docker
   deploy-windows.bat
   ```

3. **Access application**
   - API Docs: http://localhost:8000/docs
   - Interactive API: http://localhost:8000/redoc
   - Health: http://localhost:8000/health

### Linux Deployment

1. **Run automated deployment**
   ```bash
   cd /home/student/Question5_Python_Docker
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   ```

2. **Access application**
   - API Docs: http://localhost:8000/docs
   - Interactive API: http://localhost:8000/redoc

## Manual Docker Commands

```bash
# Build and start
docker-compose up -d

# View logs
docker-compose logs -f

# Stop containers
docker-compose down

# Rebuild
docker-compose build --no-cache

# Shell access
docker-compose exec fastapi bash

# Database shell
docker-compose exec mongodb mongosh -u admin -p password123
```

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/` | Root endpoint |
| GET | `/health` | Health check |
| GET | `/products` | List all products |
| GET | `/products/{id}` | Get single product |
| POST | `/products` | Create product |
| PUT | `/products/{id}` | Update product |
| DELETE | `/products/{id}` | Delete product |
| GET | `/docs` | Swagger UI documentation |
| GET | `/redoc` | ReDoc documentation |

## Request Examples

### Create Product
```bash
curl -X POST http://localhost:8000/products \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Laptop",
    "description": "High-performance laptop",
    "price": 1299.99,
    "quantity": 10,
    "category": "Electronics"
  }'
```

### Get All Products
```bash
curl http://localhost:8000/products
```

### Update Product
```bash
curl -X PUT http://localhost:8000/products/{product_id} \
  -H "Content-Type: application/json" \
  -d '{
    "price": 1199.99,
    "quantity": 15
  }'
```

### Delete Product
```bash
curl -X DELETE http://localhost:8000/products/{product_id}
```

## Project Structure

```
Question5_Python_Docker/
├── main.py                    # FastAPI application
├── requirements.txt           # Python dependencies
├── Dockerfile                 # Container image definition
├── docker-compose.yml         # Multi-container orchestration
├── .env.example              # Environment template
├── deploy-windows.bat        # Windows deployment
└── deploy-linux.sh           # Linux deployment
```

## Data Model

```python
{
  "name": "string (1-200 chars)",
  "description": "string (1-1000 chars)",
  "price": "float (> 0)",
  "quantity": "integer (>= 0)",
  "category": "string (1-100 chars)",
  "created_at": "datetime",
  "updated_at": "datetime"
}
```

## Environment Variables

```bash
# .env file
MONGO_USERNAME=admin
MONGO_PASSWORD=password123
MONGO_DB=products_db
MONGO_URL=mongodb://admin:password123@mongodb:27017/
```

## Docker Configuration

### Dockerfile
- Base image: Python 3.11-slim
- Working directory: /app
- Exposed port: 8000
- Health check: Every 30s
- Command: uvicorn server

### docker-compose.yml
- **MongoDB service**: Persistent volume, port 27017
- **FastAPI service**: Depends on MongoDB, port 8000
- **Network**: Custom bridge network
- **Volumes**: Code mounting for development

## Development

### Run without Docker
```bash
# Install dependencies
pip install -r requirements.txt

# Start MongoDB locally
mongod --port 27017

# Run application
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

### Run tests
```bash
# Install test dependencies
pip install pytest httpx

# Run tests
pytest
```

## Troubleshooting

### Docker not starting
```bash
# Windows: Restart Docker Desktop
# Linux:
sudo systemctl restart docker
```

### Port 8000 in use
```bash
# Find and kill process
# Windows:
netstat -ano | findstr :8000
taskkill /PID <PID> /F

# Linux:
lsof -ti:8000 | xargs kill -9
```

### Container logs
```bash
# View all logs
docker-compose logs

# Follow specific service
docker-compose logs -f fastapi
docker-compose logs -f mongodb

# Last 100 lines
docker-compose logs --tail=100
```

### Database connection issues
```bash
# Check MongoDB status
docker-compose ps

# Test MongoDB connection
docker-compose exec mongodb mongosh -u admin -p password123

# Restart MongoDB
docker-compose restart mongodb
```

### Rebuild containers
```bash
# Remove everything and rebuild
docker-compose down -v
docker-compose build --no-cache
docker-compose up -d
```

## Screenshots Required

1. ✅ Windows - Docker Desktop running
2. ✅ Windows - docker-compose ps output
3. ✅ Windows - Swagger UI (/docs)
4. ✅ Windows - API response in browser/Postman
5. ✅ Linux - Docker containers running
6. ✅ Linux - API documentation
7. ✅ Linux - MongoDB shell with data
8. ✅ Linux - curl commands and responses

## Migration Notes

### Containerization Benefits
- Consistent environment across Windows/Linux
- No Python version conflicts
- Simplified dependency management
- Easy scaling and deployment
- Portable application

### Data Migration
```bash
# Export MongoDB data
docker-compose exec mongodb mongodump -u admin -p password123 -o /backup

# Import MongoDB data
docker-compose exec mongodb mongorestore -u admin -p password123 /backup
```

## Production Considerations

- Use Docker secrets for credentials
- Configure resource limits
- Set up health checks
- Enable logging drivers
- Use volume backups
- Implement rate limiting
- Add authentication/JWT
- Setup HTTPS with reverse proxy
- Use Docker Swarm or Kubernetes
- Monitor container metrics

## Performance

- Async operations with Motor
- Connection pooling
- Database indexing
- Response caching (Redis)
- Load balancing (Nginx)
- Horizontal scaling with Docker Swarm

## Security

- Environment-based secrets
- CORS configuration
- Input validation with Pydantic
- MongoDB authentication
- Docker network isolation
- Regular image updates
- Vulnerability scanning

## Author
Cloud Migration Lab - Question 5
FastAPI + MongoDB Containerized Microservice
