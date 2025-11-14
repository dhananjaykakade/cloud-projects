#!/bin/bash

echo "========================================"
echo "   Java Spring Boot - Linux Deployment  "
echo "========================================"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'


# ----------------------------------------------------
# 1. Verify project directory
# ----------------------------------------------------
if [ ! -f "pom.xml" ]; then
    echo -e "${RED}[ERROR] pom.xml not found!"
    echo "Run this script INSIDE your Spring Boot project folder."
    exit 1
fi


# ----------------------------------------------------
# 2. Install Java 17+
# ----------------------------------------------------
echo -e "${GREEN}[1/8] Checking Java installation...${NC}"

if ! command -v java >/dev/null 2>&1; then
    echo "Installing Java 17..."
    sudo apt-get update -y
    sudo apt-get install -y openjdk-17-jdk
fi

JAVA_VERSION=$(java -version 2>&1 | head -n 1 | sed 's/.*\"\(.*\)\".*/\1/')
echo "Java detected: $JAVA_VERSION"


# Require Java 17+
if ! echo "$JAVA_VERSION" | grep -E '^17|^18|^19|^20' >/dev/null; then
    echo -e "${RED}Java 17+ required, but found $JAVA_VERSION${NC}"
    exit 1
fi


# ----------------------------------------------------
# 3. Install Maven
# ----------------------------------------------------
echo -e "${GREEN}[2/8] Checking Maven...${NC}"

if ! command -v mvn >/dev/null 2>&1; then
    echo "Installing Maven..."
    sudo apt-get install -y maven
fi

echo "Maven: $(mvn -version | head -n 1)"


# ----------------------------------------------------
# 4. Install PostgreSQL safely
# ----------------------------------------------------
echo -e "${GREEN}[3/8] Checking PostgreSQL...${NC}"

if ! command -v psql >/dev/null 2>&1; then
    echo "Installing PostgreSQL..."
    sudo apt-get install -y postgresql postgresql-contrib
fi

sudo systemctl enable postgresql >/dev/null 2>&1
sudo systemctl start postgresql >/dev/null 2>&1

if ! systemctl is-active --quiet postgresql; then
    echo -e "${RED}[ERROR] PostgreSQL failed to start.${NC}"
    exit 1
fi

echo -e "${GREEN}PostgreSQL active${NC}"


# ----------------------------------------------------
# 5. Create Database + User safely
# ----------------------------------------------------
echo -e "${GREEN}[4/8] Setting up DB (if needed)...${NC}"

DB_NAME="springapp"
DB_USER="springuser"
DB_PASS="springpass123"

sudo -u postgres psql -tc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'" | grep -q 1 ||
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME"

sudo -u postgres psql -tc "SELECT 1 FROM pg_roles WHERE rolname='$DB_USER'" | grep -q 1 ||
sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS'"

sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER" >/dev/null


# ----------------------------------------------------
# 6. Create .env safely
# ----------------------------------------------------
echo -e "${GREEN}[5/8] Checking .env file...${NC}"

if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
        echo -e "${YELLOW}.env created from .env.example${NC}"
    else
        echo "DB_HOST=localhost" > .env
        echo "DB_PORT=5432" >> .env
        echo "DB_NAME=$DB_NAME" >> .env
        echo "DB_USER=$DB_USER" >> .env
        echo "DB_PASS=$DB_PASS" >> .env
        echo -e "${YELLOW}.env created manually${NC}"
    fi
fi


# ----------------------------------------------------
# 7. Build project safely
# ----------------------------------------------------
echo -e "${GREEN}[6/8] Building project...${NC}"

mvn clean install -DskipTests
if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR] Maven build failed. Fix errors and run again.${NC}"
    exit 1
fi

echo -e "${GREEN}Build Successful${NC}"


# ----------------------------------------------------
# 8. Find jar dynamically
# ----------------------------------------------------
JAR_FILE=$(find target -maxdepth 1 -name "*.jar" -print -quit)

if [ -z "$JAR_FILE" ]; then
    echo -e "${RED}[ERROR] No JAR file found in target folder!${NC}"
    exit 1
fi

echo "Using JAR: $JAR_FILE"


# ----------------------------------------------------
# 9. Production deployment (systemd)
# ----------------------------------------------------
if [ "$1" == "production" ]; then
    echo -e "${GREEN}[7/8] Creating systemd service...${NC}"

    SERVICE_FILE="/etc/systemd/system/springapp.service"

    sudo tee $SERVICE_FILE >/dev/null <<EOF
[Unit]
Description=Spring Boot Application
After=network.target postgresql.service

[Service]
User=$USER
WorkingDirectory=$(pwd)
ExecStart=/usr/bin/java -jar $(pwd)/$JAR_FILE
Restart=always
EnvironmentFile=$(pwd)/.env

[Install]
WantedBy=multi-user.target
EOF

    sudo systemctl daemon-reload
    sudo systemctl enable springapp
    sudo systemctl restart springapp

    echo -e "${GREEN}Production server started!${NC}"
    echo "Check status: sudo systemctl status springapp"
    exit 0
fi


# ----------------------------------------------------
# 10. Local development mode
# ----------------------------------------------------
echo -e "${GREEN}[8/8] Starting Spring Boot...${NC}"
echo "URL: http://localhost:8080"
echo "Press CTRL + C to stop"

mvn spring-boot:run
