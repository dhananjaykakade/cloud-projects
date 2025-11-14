#!/bin/bash

echo "========================================"
echo " Ruby on Rails Blog - Linux Deployment"
echo "========================================"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# ---------------------------------------------------
# 1. Check project directory
# ---------------------------------------------------
if [ ! -f "Gemfile" ]; then
    echo -e "${RED}[ERROR] Gemfile not found! Run this script INSIDE your Rails project folder.${NC}"
    exit 1
fi

# ---------------------------------------------------
# 2. Install Ruby & build tools
# ---------------------------------------------------
echo -e "${GREEN}[1/10] Checking Ruby...${NC}"

if ! command -v ruby >/dev/null 2>&1; then
    echo "Installing Ruby..."
    sudo apt-get update -y
    sudo apt-get install -y ruby-full ruby-dev build-essential libsqlite3-dev
fi

echo "Ruby: $(ruby --version)"

# ---------------------------------------------------
# 3. Install Node.js & Yarn (Required for Rails assets)
# ---------------------------------------------------
echo -e "${GREEN}[2/10] Installing Node.js & Yarn...${NC}"
sudo apt-get install -y nodejs npm
sudo npm install -g yarn

# ---------------------------------------------------
# 4. Install PostgreSQL safely
# ---------------------------------------------------
echo -e "${GREEN}[3/10] Checking PostgreSQL...${NC}"

if ! command -v psql >/dev/null 2>&1; then
    sudo apt-get install -y postgresql postgresql-contrib libpq-dev
fi

sudo systemctl enable postgresql
sudo systemctl start postgresql

if ! systemctl is-active --quiet postgresql; then
    echo -e "${RED}[ERROR] PostgreSQL failed to start.${NC}"
    exit 1
fi

# ---------------------------------------------------
# 5. Install Bundler safely
# ---------------------------------------------------
echo -e "${GREEN}[4/10] Installing Bundler...${NC}"
gem install bundler -N

# ---------------------------------------------------
# 6. Install Gems
# ---------------------------------------------------
echo -e "${GREEN}[5/10] Installing gems...${NC}"
bundle install --without development test 2>/dev/null || bundle install

# ---------------------------------------------------
# 7. Setup .env file
# ---------------------------------------------------
if [ ! -f .env ]; then
    echo -e "${GREEN}[6/10] Creating .env file...${NC}"

    if [ -f .env.example ]; then
        cp .env.example .env
    else
        cat > .env <<EOF
DB_HOST=localhost
DB_NAME=railsblog
DB_USER=railsuser
DB_PASS=rails123
EOF
    fi
fi

# ---------------------------------------------------
# 8. Safe PostgreSQL DB/User creation
# ---------------------------------------------------
echo -e "${GREEN}[7/10] Configuring PostgreSQL database...${NC}"

DB_NAME="railsblog"
DB_USER="railsuser"
DB_PASS="rails123"

sudo -u postgres psql -tc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'" | grep -q 1 || \
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME"

sudo -u postgres psql -tc "SELECT 1 FROM pg_roles WHERE rolname='$DB_USER'" | grep -q 1 || \
sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS'"

sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER" >/dev/null

# ---------------------------------------------------
# 9. Run migrations + seeds
# ---------------------------------------------------
echo -e "${GREEN}[8/10] Running database migrations...${NC}"
bundle exec rails db:prepare
bundle exec rails db:migrate
bundle exec rails db:seed

# ---------------------------------------------------
# 10. Production or dev mode
# ---------------------------------------------------
if [ "$1" == "production" ]; then
    echo -e "${GREEN}[9/10] Setting up production mode...${NC}"

    RAILS_ENV=production bundle exec rails assets:precompile

    SERVICE_FILE="/etc/systemd/system/rails-blog.service"

    sudo tee $SERVICE_FILE >/dev/null <<EOF
[Unit]
Description=Rails Blog Application
After=network.target postgresql.service

[Service]
Type=simple
User=$USER
WorkingDirectory=$(pwd)
Environment="RAILS_ENV=production"
ExecStart=$(which bundle) exec puma -C config/puma.rb
Restart=always

[Install]
WantedBy=multi-user.target
EOF

    sudo systemctl daemon-reload
    sudo systemctl enable rails-blog
    sudo systemctl restart rails-blog

    echo ""
    echo -e "${GREEN}========================================${NC}"
    echo -e "${GREEN} Production Server Started Successfully!${NC}"
    echo "Check status: sudo systemctl status rails-blog"
else
    echo ""
    echo -e "${GREEN}============================================${NC}"
    echo "Starting Rails server: http://localhost:3000"
    echo "Press CTRL + C to stop"
    echo -e "${GREEN}============================================${NC}"
    bundle exec rails server -b 0.0.0.0
fi
