#!/bin/bash
set -e

###############################################
# Ruby Sinatra API – Linux Deployment (Ubuntu)
###############################################

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

APP_DIR="/home/student/ruby_lab15"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${GREEN}=============================================="
echo "      Ruby Sinatra API - Linux Deployment"
echo -e "==============================================${NC}"

###############################################
# Helper Functions
###############################################
log()   { echo -e "${YELLOW}[i] $1${NC}"; }
ok()    { echo -e "${GREEN}[✓] $1${NC}"; }
err()   { echo -e "${RED}[✗] $1${NC}"; }

###############################################
# 1. Ruby Installation
###############################################
log "Checking Ruby..."
if ! command -v ruby >/dev/null 2>&1; then
    log "Ruby not found — installing..."
    sudo apt update
    sudo apt install -y ruby-full ruby-dev build-essential libffi-dev make gcc
    ok "Ruby installed"
else
    ok "Ruby found: $(ruby --version)"
fi

###############################################
# 2. Bundler
###############################################
log "Checking Bundler..."
if ! command -v bundle >/dev/null 2>&1; then
    log "Installing Bundler..."
    gem install bundler --no-document
fi
ok "Bundler ready"

###############################################
# 3. Install MongoDB (auto-support 20.04/22.04/24.04)
###############################################
log "Checking MongoDB..."

if ! command -v mongod >/dev/null 2>&1; then
    log "MongoDB not installed — Installing..."

    UBUNTU_VERSION=$(lsb_release -rs)

    # Import key
    curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc | sudo gpg --dearmor -o /usr/share/keyrings/mongodb.gpg

    # Add repo based on Ubuntu version
    if [[ "$UBUNTU_VERSION" == "22.04" ]]; then
        echo "deb [ signed-by=/usr/share/keyrings/mongodb.gpg ] https://repo.mongodb.org/apt/ubuntu jammy/mongodb-org/7.0 multiverse" |
        sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
    elif [[ "$UBUNTU_VERSION" == "24.04" ]]; then
        echo "deb [ signed-by=/usr/share/keyrings/mongodb.gpg ] https://repo.mongodb.org/apt/ubuntu noble/mongodb-org/7.0 multiverse" |
        sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
    else
        echo "deb [ signed-by=/usr/share/keyrings/mongodb.gpg ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/7.0 multiverse" |
        sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
    fi

    sudo apt update
    sudo apt install -y mongodb-org

    sudo systemctl enable mongod
    sudo systemctl start mongod
    ok "MongoDB installed"
else
    ok "MongoDB already installed"
fi

if systemctl is-active --quiet mongod; then
    ok "MongoDB is running"
else
    err "MongoDB failed to start!"
fi

###############################################
# 4. Create Application Directory
###############################################
log "Setting up application directory..."
mkdir -p "$APP_DIR"
rsync -a --exclude="deploy.sh" "$SCRIPT_DIR/" "$APP_DIR/"
cd "$APP_DIR"
ok "Files copied"

###############################################
# 5. Create .env
###############################################
if [ ! -f .env ]; then
    log "Creating .env file..."
    cat > .env <<EOF
MONGO_URL=mongodb://localhost:27017
MONGO_DB=products_db
EOF
    ok ".env created"
else
    ok ".env already exists"
fi

###############################################
# 6. Install Gems
###############################################
log "Installing gems..."
bundle config set path 'vendor/bundle'
bundle install
ok "Gems installed"

###############################################
# 7. Auto-detect Sinatra Entry File
###############################################
if [ -f app.rb ]; then
    ENTRY="app.rb"
elif [ -f main.rb ]; then
    ENTRY="main.rb"
else
    err "No Sinatra entry file found (expected app.rb or main.rb)"
    exit 1
fi

###############################################
# 8. Create systemd Service (Always Auto-Creates)
###############################################
SERVICE_FILE="/etc/systemd/system/sinatra-api.service"

log "Creating systemd service..."

sudo tee "$SERVICE_FILE" >/dev/null <<EOF
[Unit]
Description=Sinatra Product API
After=network.target mongod.service

[Service]
User=$USER
WorkingDirectory=$APP_DIR
ExecStart=$(which bundle) exec ruby $ENTRY -p 4567
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable sinatra-api
ok "Service created"

###############################################
# 9. Start Service
###############################################
log "Starting Sinatra service..."
sudo systemctl restart sinatra-api

if systemctl is-active --quiet sinatra-api; then
    ok "Sinatra API is running on: http://localhost:4567"
else
    err "Service failed! Check logs:"
    echo "sudo journalctl -u sinatra-api -f"
fi

###############################################
# DONE
###############################################
echo ""
echo -e "${GREEN}=============================================="
echo "   Sinatra API Deployment Successful!  🎉"
echo -e "==============================================${NC}"

echo ""
echo "Health Check:  http://localhost:4567/health"
echo "Products API:  http://localhost:4567/api/products"
echo ""
echo "Manage Service:"
echo "  sudo systemctl start sinatra-api"
echo "  sudo systemctl stop sinatra-api"
echo "  sudo systemctl restart sinatra-api"
echo ""
echo "Logs:"
echo "  sudo journalctl -u sinatra-api -f"
echo ""
