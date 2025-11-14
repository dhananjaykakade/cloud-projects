# Question 6 - Flask Todo Application

## Overview
A feature-rich todo list application built with Flask and PostgreSQL, demonstrating categorization, priority levels, and modern web development practices.

## Features
- ✅ Create, Read, Update, Delete todos
- ✅ Todo categories with colors
- ✅ Priority levels (Low, Medium, High)
- ✅ Due dates
- ✅ Complete/Uncomplete todos
- ✅ Responsive design
- ✅ RESTful API
- ✅ PostgreSQL database with relationships

## Technology Stack
- **Framework**: Flask 3.0
- **Language**: Python 3.8+
- **Database**: PostgreSQL
- **ORM**: SQLAlchemy
- **Server**: Development (Flask), Production (Gunicorn)

## Prerequisites

### Windows
- Python 3.8+ ([Download](https://www.python.org/downloads/))
- PostgreSQL 12+ ([Download](https://www.postgresql.org/download/windows/))

### Linux
- Python 3.8+ (installed via script)
- PostgreSQL 12+ (installed via script)

## Installation

### Windows Deployment

1. **Install Python and PostgreSQL**
2. **Run deployment script**
   ```bash
   cd C:\Question6_Flask
   deploy-windows.bat
   ```
3. **Configure .env file** with your database credentials
4. **Access**: http://localhost:5000

### Linux Deployment

1. **Run automated deployment**
   ```bash
   cd /home/student/Question6_Flask
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   ```

2. **Production deployment**
   ```bash
   ./deploy-linux.sh production
   ```

## Manual Setup

```bash
# Create virtual environment
python -m venv venv

# Activate
# Windows:
venv\Scripts\activate
# Linux:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Setup database
python -c "from app import db; db.create_all()"

# Run
python app.py
```

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/` | Main page |
| GET | `/api/todos` | List all todos |
| POST | `/api/todos` | Create todo |
| PUT | `/api/todos/:id` | Update todo |
| DELETE | `/api/todos/:id` | Delete todo |
| GET | `/api/categories` | List categories |
| POST | `/api/categories` | Create category |
| DELETE | `/api/categories/:id` | Delete category |
| GET | `/health` | Health check |

## Database Schema

### Todos Table
```sql
CREATE TABLE todos (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(20) DEFAULT 'medium',
    category_id INTEGER REFERENCES categories(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### Categories Table
```sql
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    color VARCHAR(7) DEFAULT '#667eea',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## Environment Variables

```bash
DB_USER=postgres
DB_PASSWORD=yourpassword
DB_HOST=localhost
DB_PORT=5432
DB_NAME=todoapp
SECRET_KEY=your-secret-key-here
```

## Project Structure

```
Question6_Flask/
├── app.py                  # Main Flask application
├── templates/
│   └── index.html         # Frontend template
├── requirements.txt       # Python dependencies
├── .env.example          # Environment template
├── deploy-windows.bat    # Windows deployment
└── deploy-linux.sh       # Linux deployment
```

## Troubleshooting

### Port 5000 in use
```bash
# Windows:
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# Linux:
lsof -ti:5000 | xargs kill -9
```

### Database connection error
```bash
# Check PostgreSQL
# Windows: Services.msc
# Linux: sudo systemctl status postgresql

# Create database manually
psql -U postgres
CREATE DATABASE todoapp;
```

### Virtual environment issues
```bash
# Recreate venv
# Windows:
rmdir /s venv
python -m venv venv

# Linux:
rm -rf venv
python3 -m venv venv
```

## Screenshots Required

1. ✅ Windows - Application interface
2. ✅ Windows - Add todo form
3. ✅ Windows - Todo list with categories
4. ✅ Windows - Database content
5. ✅ Linux - Application running
6. ✅ Linux - Completed todos
7. ✅ Linux - API responses
8. ✅ Linux - PostgreSQL data

## Migration Notes

### Windows to Linux
- Python paths (python vs python3)
- Virtual environment activation
- PostgreSQL authentication
- Service management

### Data Migration
```bash
# Export
pg_dump -U postgres todoapp > todo_backup.sql

# Import
psql -U postgres todoapp < todo_backup.sql
```

## Production Considerations

- Use Gunicorn for WSGI
- Setup Nginx reverse proxy
- Enable SSL/HTTPS
- Configure logging
- Database connection pooling
- Environment-based configuration
- Regular backups
- Error monitoring

## Author
Cloud Migration Lab - Question 6
Flask + PostgreSQL Todo Application
