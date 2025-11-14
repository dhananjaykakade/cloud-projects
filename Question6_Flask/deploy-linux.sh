#!/bin/bash

echo "========================================"
echo "   Flask Todo App - Linux Deployment    "
echo "========================================"

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'


# -----------------------------------------------------
# 1. Check Python
# -----------------------------------------------------
if ! command -v python3 >/dev/null 2>&1; then
    echo -e "${GREEN}Installing Python 3...${NC}"
    sudo apt-get update -y
    sudo apt-get install -y python3 python3-pip python3-venv
fi

PY_VER=$(python3 -V 2>&1 | awk '{print $2}')
echo "Python detected: $PY_VER"


# -----------------------------------------------------
# 2. Check Project Structure
# -----------------------------------------------------
if [ ! -f "requirements.txt" ]; then
    echo -e "${RED}[ERROR] requirements.txt not found!${NC}"
    echo "Run this script inside the Flask project folder."
    exit 1
fi

if [ ! -f "app.py" ] && [ ! -f "run.py" ]; then
    echo -e "${RED}[ERROR] No app.py or run.py found!${NC}"
    exit 1
fi


# -----------------------------------------------------
# 3. Install PostgreSQL
# -----------------------------------------------------
if ! command -v psql >/dev/null 2>&1; then
    echo -e "${GREEN}Installing PostgreSQL...${NC}"
    sudo apt-get install -y postgresql postgresql-contrib libpq-dev
fi

sudo systemctl enable postgresql >/dev/null 2>&1
sudo systemctl start postgresql >/dev/null 2>&1

if ! systemctl is-active --quiet postgresql; then
    echo -e "${RED}[ERROR] PostgreSQL failed to start.${NC}"
    exit 1
fi


# -----------------------------------------------------
# 4. Create Database Safely
# -----------------------------------------------------
DB_NAME="flasktodo"
DB_USER="todo_user"
DB_PASS="todopass123"

echo -e "${GREEN}Configuring PostgreSQL database...${NC}"

sudo -u postgres psql -tc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'" | grep -q 1 ||
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME"

sudo -u postgres psql -tc "SELECT 1 FROM pg_roles WHERE rolname='$DB_USER'" | grep -q 1 ||
sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS'"

sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER" >/dev/null


# -----------------------------------------------------
# 5. Virtual Environment
# -----------------------------------------------------
if [ ! -d "venv" ]; then
    echo -e "${GREEN}Creating virtual environment...${NC}"
    python3 -m venv venv
fi

# More robust activation
if [ -f "venv/bin/activate" ]; then
    source venv/bin/activate
else
    echo -e "${RED}[ERROR] Failed to activate virtual environment.${NC}"
    exit 1
fi


# -----------------------------------------------------
# 6. Install Dependencies
# -----------------------------------------------------
echo -e "${GREEN}Installing dependencies...${NC}"
pip install --upgrade pip >/dev/null
pip install -r requirements.txt

if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR] Dependency installation failed!${NC}"
    exit 1
fi


# -----------------------------------------------------
# 7. Create .env if missing
# -----------------------------------------------------
if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
    else
        echo -e "${YELLOW}.env.example missing. Creating .env manually...${NC}"
        cat > .env <<EOF
DATABASE_URL=postgresql://$DB_USER:$DB_PASS@localhost:5432/$DB_NAME
FLASK_ENV=development
SECRET_KEY=secret123
EOF
    fi
fi


# -----------------------------------------------------
# 8. Create Database Tables Safely
# -----------------------------------------------------
echo -e "${GREEN}Creating database tables...${NC}"
python3 - <<EOF
try:
    from app import db
    db.create_all()
    print("Database tables created successfully.")
except Exception as e:
    print("ERROR creating tables:", e)
EOF


# -----------------------------------------------------
# 9. Production OR Development Server
# -----------------------------------------------------
if [ "$1" == "production" ]; then
    echo -e "${GREEN}Installing Gunicorn...${NC}"
    pip install gunicorn

    SERVICE_FILE="/etc/systemd/system/flask-todo.service"

    sudo tee $SERVICE_FILE >/dev/null <<EOF
[Unit]
Description=Flask Todo Application
After=network.target postgresql.service

[Service]
User=$USER
WorkingDirectory=$(pwd)
Environment="PATH=$(pwd)/venv/bin"
EnvironmentFile=$(pwd)/.env
ExecStart=$(pwd)/venv/bin/gunicorn -w 3 -b 0.0.0.0:5000 app:app
Restart=always

[Install]
WantedBy=multi-user.target
EOF

    sudo systemctl daemon-reload
    sudo systemctl enable flask-todo
    sudo systemctl restart flask-todo

    echo ""
    echo -e "${GREEN}Production server running at: http://localhost:5000${NC}"
    echo "Check logs: sudo journalctl -u flask-todo -f"
else
    echo ""
    echo "========================================"
    echo "Flask server running at http://localhost:5000"
    echo "Press CTRL + C to stop"
    echo "========================================"
    python3 app.py
fi
