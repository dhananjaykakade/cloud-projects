#!/bin/bash

################################################################################
# Question 7 - Java Spring Boot Application Installation Script
# This script installs all dependencies for Java Spring Boot on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 7 - Java Spring Boot Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/7] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Java 17
echo ""
echo "[2/7] Installing Java 17 JDK..."
sudo apt-get install -y openjdk-17-jdk openjdk-17-jre
echo "Java version: $(java -version 2>&1 | head -n 1)"

# Set JAVA_HOME
echo ""
echo "Setting JAVA_HOME..."
JAVA_HOME_PATH=$(dirname $(dirname $(readlink -f $(which java))))
echo "export JAVA_HOME=$JAVA_HOME_PATH" >> ~/.bashrc
echo "export PATH=\$JAVA_HOME/bin:\$PATH" >> ~/.bashrc
export JAVA_HOME=$JAVA_HOME_PATH
export PATH=$JAVA_HOME/bin:$PATH

# Install Maven
echo ""
echo "[3/7] Installing Apache Maven..."
sudo apt-get install -y maven
echo "Maven version: $(mvn --version | head -n 1)"

# Install PostgreSQL
echo ""
echo "[4/7] Installing PostgreSQL..."
sudo apt-get install -y postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create PostgreSQL database
echo ""
echo "[5/7] Setting up PostgreSQL database..."
sudo -u postgres psql -c "CREATE DATABASE employeedb;" 2>/dev/null || echo "Database already exists"
sudo -u postgres psql -c "CREATE USER javauser WITH PASSWORD 'java123';" 2>/dev/null || echo "User already exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE employeedb TO javauser;"
sudo -u postgres psql -c "ALTER DATABASE employeedb OWNER TO javauser;"

# Create project directory
echo ""
echo "[6/7] Creating project directory..."
sudo mkdir -p /home/student/java_lab14
sudo chown -R $USER:$USER /home/student/java_lab14
cd /home/student/java_lab14

# Create environment file
echo ""
echo "[7/7] Creating environment template..."
cat > .env.example << EOF
DB_USER=javauser
DB_PASSWORD=java123
DB_HOST=localhost
DB_PORT=5432
DB_NAME=employeedb
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 8080/tcp

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Java: $(java -version 2>&1 | head -n 1)"
echo "✅ Maven: $(mvn --version | head -n 1)"
echo "✅ PostgreSQL: Running on port 5432"
echo "✅ JAVA_HOME: $JAVA_HOME_PATH"
echo ""
echo "Database Credentials:"
echo "  - Database: employeedb"
echo "  - User: javauser"
echo "  - Password: java123"
echo ""
echo "Project directory: /home/student/java_lab14"
echo ""
echo "Next steps:"
echo "1. Copy your Spring Boot project to /home/student/java_lab14"
echo "2. Create .env from .env.example"
echo "3. Run: mvn clean install"
echo "4. Run: mvn spring-boot:run"
echo "   Or: java -jar target/your-app.jar"
echo ""
echo "Access app at: http://localhost:8080"
echo ""
echo "Useful Maven commands:"
echo "  - Build: mvn clean install"
echo "  - Run: mvn spring-boot:run"
echo "  - Test: mvn test"
echo "  - Package: mvn package"
echo "=========================================="

# Source bashrc to load JAVA_HOME
source ~/.bashrc 2>/dev/null || true
