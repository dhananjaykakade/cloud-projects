#!/bin/bash

###############################################################################
# DJANGO APP – FULLY FIXED LINUX DEPLOYMENT SCRIPT (Ubuntu 20/22/24 Compatible)
# Handles: Python, venv, PostgreSQL, requirements, .env, migrations, runserver
###############################################################################

set -e  # Exit on ANY error

GREEN="\033[0;32m"
YELLOW="\033[1;33m"
RED="\033[0;31m"
NC="\033[0m"

echo -e "${GREEN}==============================================${NC}"
echo -e "${GREEN}   Django CRUD Application – Linux Deploy     ${NC}"
echo -e "${GREEN}==============================================${NC}"
echo ""

###############################################
# 1️⃣ SYSTEM UPDATE
###############################################
echo -e "${GREEN}[1/10] Updating system packages...${NC}"
sudo apt-get update -y


###############################################
# 2️⃣ PYTHON & REQUIRED PACKAGES
###############################################
echo -e "${GREEN}[2/10] Checking Python...${NC}"

if ! command -v python3 >/dev/null; then
    sudo apt-get install -y python3 python3-venv python3-pip
fi

PYV=$(python3 -V | awk '{print $2}' | cut -d. -f1)
if [ "$PYV" -lt 3 ]; then
    echo -e "${RED}[ERROR] Python version too old. Need Python 3.8+ ${NC}"
    exit 1
fi

sudo apt-get install -y python3-venv python3-pip build-essential libpq-dev


###############################################
# 3️⃣ INSTALL POSTGRESQL
###############################################
echo -e "${GREEN}[3/10] Checking PostgreSQL...${NC}"

if ! command -v psql >/dev/null; then
    sudo apt-get install -y postgresql postgresql-contrib libpq-dev
fi

sudo systemctl enable postgresql
sudo systemctl start postgresql


###############################################
# 4️⃣ DATABASE SETUP
###############################################
echo -e "${GREEN}[4/10] Creating PostgreSQL DB/user...${NC}"

sudo -u postgres psql -c "CREATE DATABASE djangoapp;" 2>/dev/null || echo "DB exists"
sudo -u postgres psql -c "CREATE USER djangouser WITH PASSWORD 'djangopass123';" 2>/dev/null || echo "User exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE djangoapp TO djangouser;"


###############################################
# 5️⃣ SETUP PROJECT DIRECTORY
###############################################
echo -e "${GREEN}[5/10] Preparing project directory...${NC}"

APP_DIR="/home/student/python_lab3"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$APP_DIR"

# Copy project files if not already inside target directory
if [ "$SCRIPT_DIR" != "$APP_DIR" ]; then
    rsync -av --exclude="deploy-linux.sh" "$SCRIPT_DIR/" "$APP_DIR/"
fi

cd "$APP_DIR"


###############################################
# 6️⃣ VALIDATE DJANGO PROJECT STRUCTURE
###############################################
echo -e "${GREEN}[6/10] Checking for manage.py...${NC}"

if [ ! -f "manage.py" ]; then
    echo -e "${RED}[ERROR] manage.py not found! This is not a Django project.${NC}"
    exit 1
fi


###############################################
# 7️⃣ CREATE VIRTUAL ENVIRONMENT
###############################################
echo -e "${GREEN}[7/10] Creating virtual environment...${NC}"

python3 -m venv venv
source venv/bin/activate

pip install --upgrade pip setuptools wheel


###############################################
# 8️⃣ INSTALL REQUIREMENTS
###############################################
echo -e "${GREEN}[8/10] Installing dependencies...${NC}"

if [ -f "requirements.txt" ]; then
    pip install -r requirements.txt || pip install --break-system-packages -r requirements.txt
else
    echo -e "${YELLOW}[WARNING] requirements.txt not found — skipping${NC}"
fi


###############################################
# 9️⃣ CREATE .ENV SAFELY
###############################################
echo -e "${GREEN}[9/10] Creating .env file...${NC}"

if [ -f ".env.example" ]; then
    cp .env.example .env
fi

if [ ! -f ".env" ]; then
cat > .env <<EOF
DB_NAME=djangoapp
DB_USER=djangouser
DB_PASSWORD=djangopass123
DB_HOST=localhost
DB_PORT=5432
SECRET_KEY=exam_secret_key_123
DEBUG=True
EOF
fi

###############################################
# 🔟 APPLY MIGRATIONS & STATIC FILES
###############################################
echo -e "${GREEN}[10/10] Running migrations...${NC}"

python manage.py makemigrations
python manage.py migrate

echo -e "${GREEN}Collecting static files...${NC}"
python manage.py collectstatic --noinput || echo -e "${YELLOW}No static files to collect${NC}"

echo ""
echo -e "${GREEN}==================== DONE! 🎉 ====================${NC}"
echo ""
echo "To run Django development server:"
echo "  cd $APP_DIR"
echo "  source venv/bin/activate"
echo "  python manage.py runserver 0.0.0.0:8000"
echo ""
echo "Access App:     http://localhost:8000"
echo "Admin Panel:    http://localhost:8000/admin"
echo ""
echo "DB Credentials:"
echo "  DB: djangoapp"
echo "  USER: djangouser"
echo "  PASS: djangopass123"
echo ""
