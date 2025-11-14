#!/bin/bash
# Quick Docker Commands - Copy and paste these!

# ========================================
# DEPLOY ALL PROJECTS AT ONCE
# ========================================

# Linux/macOS:
for dir in Question*/; do cd "$dir" && docker-compose up -d && cd ..; done

# Windows PowerShell:
# Get-ChildItem -Directory -Filter "Question*" | ForEach-Object { Set-Location $_.FullName; docker-compose up -d; Set-Location .. }


# ========================================
# DEPLOY INDIVIDUAL PROJECTS
# ========================================

# Question 1 - Node.js + MongoDB
cd Question1_NodeJS && docker-compose up -d && cd ..

# Question 2 - PHP + PostgreSQL
cd Question2_PHP && docker-compose up -d && cd ..

# Question 3 - Django Tasks
cd Question3_Django && docker-compose up -d && cd ..

# Question 4 - Ruby on Rails
cd Question4_Ruby && docker-compose up -d && cd ..

# Question 5 - FastAPI + Docker
cd Question5_Python_Docker && docker-compose up -d && cd ..

# Question 6 - Flask Todo
cd Question6_Flask && docker-compose up -d && cd ..

# Question 7 - Java Spring Boot
cd Question7_Java && docker-compose up -d && cd ..

# Question 8 - Ruby Sinatra
cd Question8_Ruby_Sinatra && docker-compose up -d && cd ..

# Question 9 - PHP Form
cd Question9_PHP_Form && docker-compose up -d && cd ..

# Question 10 - Django Blog
cd Question10_Django_Blog && docker-compose up -d && cd ..


# ========================================
# VIEW STATUS
# ========================================

# View all containers
docker ps

# View specific project status
cd QuestionX_XXX && docker-compose ps && cd ..


# ========================================
# VIEW LOGS
# ========================================

# View logs for specific project
cd QuestionX_XXX && docker-compose logs -f


# ========================================
# STOP ALL PROJECTS
# ========================================

# Linux/macOS:
for dir in Question*/; do cd "$dir" && docker-compose down && cd ..; done

# Windows PowerShell:
# Get-ChildItem -Directory -Filter "Question*" | ForEach-Object { Set-Location $_.FullName; docker-compose down; Set-Location .. }


# ========================================
# STOP INDIVIDUAL PROJECT
# ========================================

cd QuestionX_XXX && docker-compose down && cd ..


# ========================================
# ACCESS APPLICATIONS
# ========================================

# Question 1:  http://localhost:3000
# Question 2:  http://localhost:8080
# Question 3:  http://localhost:8000
# Question 4:  http://localhost:3001
# Question 5:  http://localhost:8001
# Question 6:  http://localhost:5000
# Question 7:  http://localhost:8081
# Question 8:  http://localhost:4567
# Question 9:  http://localhost:8082
# Question 10: http://localhost:8001


# ========================================
# TROUBLESHOOTING
# ========================================

# Rebuild project
cd QuestionX_XXX && docker-compose build --no-cache && docker-compose up -d && cd ..

# Clean restart (deletes data!)
cd QuestionX_XXX && docker-compose down -v && docker-compose up -d && cd ..

# Check health
docker ps --format "table {{.Names}}\t{{.Status}}"


# ========================================
# CLEANUP
# ========================================

# Remove all stopped containers
docker container prune -f

# Remove all unused volumes
docker volume prune -f

# Remove all unused images
docker image prune -a -f

# Clean everything (CAREFUL!)
docker system prune -a --volumes -f
