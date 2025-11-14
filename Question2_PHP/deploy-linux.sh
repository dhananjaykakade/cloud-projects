#!/bin/bash

# ==============================================
#  PHP CRUD Application - Linux Deployment
#  Safe | Idempotent | Exam-Proof
# ==============================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${GREEN}==============================================${NC}"
echo -e "${GREEN}   PHP CRUD Application - Linux Deployment    ${NC}"
echo -e "${GREEN}==============================================${NC}"

# ------------------------
# 1. Update system
# ------------------------
echo -e "${GREEN}[1/8] Updating packages...${NC}"
sudo apt-get update -y || { echo -e "${RED}Package update failed!${NC}"; exit 1; }


# ------------------------
# 2. Install Apache safely
# ------------------------
echo -e "${GREEN}[2/8] Installing Apache...${NC}"

if ! command -v apache2 &>/dev/null; then
    sudo apt-get install -y apache2 || { echo -e "${RED}Apache installation failed!${NC}"; exit 1; }
fi

sudo systemctl enable apache2 >/dev/null 2>&1
sudo systemctl start apache2 >/dev/null 2>&1

# Validate Apache status
if ! systemctl is-active --quiet apache2; then
    echo -e "${RED}Apache failed to start!${NC}"
    exit 1
fi


# ------------------------
# 3. Install PHP safely
# ------------------------
echo -e "${GREEN}[3/8] Installing PHP & extensions...${NC}"
sudo apt-get install -y php php-pgsql php-mbstring php-xml php-curl libapache2-mod-php || {
    echo -e "${RED}PHP installation failed!${NC}"
    exit 1
}


# ------------------------
# 4. Install PostgreSQL
# ------------------------
echo -e "${GREEN}[4/8] Installing PostgreSQL...${NC}"

if ! command -v psql &>/dev/null; then
    sudo apt-get install -y postgresql postgresql-contrib || {
        echo -e "${RED}PostgreSQL install failed!${NC}"
        exit 1
    }
fi

sudo systemctl enable postgresql >/dev/null 2>&1
sudo systemctl start postgresql >/dev/null 2>&1

if ! systemctl is-active --quiet postgresql; then
    echo -e "${RED}PostgreSQL failed to start!${NC}"
    exit 1
fi


# ------------------------
# 5. Setup PostgreSQL DB safely
# ------------------------
echo -e "${GREEN}[5/8] Configuring PostgreSQL...${NC}"

DB_NAME="phpapp"
DB_USER="phpuser"
DB_PASS="phppass123"

# Check DB
sudo -u postgres psql -tc "SELECT 1 FROM pg_database WHERE datname='$DB_NAME'" | grep -q 1
if [ $? -ne 0 ]; then
    sudo -u postgres psql -c "CREATE DATABASE $DB_NAME;"
else
    echo -e "${YELLOW}Database already exists.${NC}"
fi

# Check user
sudo -u postgres psql -tc "SELECT 1 FROM pg_roles WHERE rolname='$DB_USER'" | grep -q 1
if [ $? -ne 0 ]; then
    sudo -u postgres psql -c "CREATE USER $DB_USER WITH PASSWORD '$DB_PASS';"
else
    echo -e "${YELLOW}User already exists.${NC}"
fi

sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE $DB_NAME TO $DB_USER;" >/dev/null


# ------------------------
# 6. Setup application safely
# ------------------------
echo -e "${GREEN}[6/8] Deploying application files...${NC}"

APP_DIR="/home/student/php_app_lab2"
WEB_DIR="/var/www/html/phpapp"

mkdir -p "$APP_DIR"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Prevent copying inside itself
if [ "$SCRIPT_DIR" != "$APP_DIR" ]; then
    rsync -av --exclude="deploy-linux.sh" --exclude="deploy-windows.bat" "$SCRIPT_DIR/" "$APP_DIR/" >/dev/null
fi

cd "$APP_DIR" || { echo -e "${RED}Failed to cd into app dir!${NC}"; exit 1; }

# ENV safety
if [ ! -f .env ]; then
    cat > .env <<EOF
DB_HOST=localhost
DB_PORT=5432
DB_NAME=$DB_NAME
DB_USER=$DB_USER
DB_PASS=$DB_PASS
EOF
fi


# ------------------------
# 7. Copy to Apache safely
# ------------------------
echo -e "${GREEN}[7/8] Moving files to Apache directory...${NC}"

sudo rm -rf "$WEB_DIR"
sudo mkdir -p "$WEB_DIR"
sudo rsync -av "$APP_DIR/" "$WEB_DIR/" >/dev/null

sudo chown -R www-data:www-data "$WEB_DIR"
sudo chmod -R 755 "$WEB_DIR"


# ------------------------
# 8. Apache virtual host setup
# ------------------------
echo -e "${GREEN}[8/8] Configuring Apache site...${NC}"

sudo tee /etc/apache2/sites-available/phpapp.conf >/dev/null <<EOF
<VirtualHost *:80>
    DocumentRoot /var/www/html/phpapp

    <Directory /var/www/html/phpapp>
        AllowOverride All
        Require all granted
    </Directory>

    ErrorLog \${APACHE_LOG_DIR}/phpapp-error.log
    CustomLog \${APACHE_LOG_DIR}/phpapp-access.log combined
</VirtualHost>
EOF

sudo a2enmod rewrite >/dev/null
sudo a2ensite phpapp.conf >/dev/null
sudo a2dissite 000-default.conf >/dev/null

# Check config syntax
if ! sudo apache2ctl configtest; then
    echo -e "${RED}Apache config error! Fix manually.${NC}"
    exit 1
fi

sudo systemctl reload apache2


# ------------------------
# DONE
# ------------------------
echo -e "${GREEN}=============================================${NC}"
echo -e "${GREEN}   Deployment completed successfully!  ✅${NC}"
echo -e "${GREEN}=============================================${NC}"

echo -e "Visit: ${YELLOW}http://localhost${NC}"
echo ""
echo "Database:"
echo "  DB: phpapp"
echo "  USER: phpuser"
echo "  PASS: phppass123"
echo ""
echo "Logs:"
echo "  sudo tail -f /var/log/apache2/phpapp-error.log"
echo ""
