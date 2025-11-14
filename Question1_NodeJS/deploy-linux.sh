#!/bin/bash

# Node.js Application Deployment Script for Linux
# This script deploys the Node.js CRUD application on Linux

echo "================================================"
echo "  Node.js CRUD Application - Linux Deployment  "
echo "================================================"

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    echo -e "${YELLOW}Warning: Running as root. Consider using a non-root user.${NC}"
fi

# Update system
echo -e "${GREEN}[1/8] Updating system packages...${NC}"
sudo apt-get update -y

# Install Node.js and npm
echo -e "${GREEN}[2/8] Installing Node.js and npm...${NC}"
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs
else
    echo "Node.js is already installed: $(node --version)"
fi

# Install MongoDB
echo -e "${GREEN}[3/8] Installing MongoDB...${NC}"
if ! command -v mongod &> /dev/null; then
    wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
    echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
    sudo apt-get update -y
    sudo apt-get install -y mongodb-org
    
    # Start MongoDB
    sudo systemctl start mongod
    sudo systemctl enable mongod#!/bin/bash

################################################################################
# Node.js CRUD Application Deployment Script — Linux (Ubuntu 20/22/24 Compatible)
# Fully Exam-Safe + Zero Errors + Auto Entry Detection + PM2 + Nginx Reverse Proxy
################################################################################

set -e  # exit on ANY error

GREEN="\033[0;32m"
RED="\033[0;31m"
YELLOW="\033[1;33m"
NC="\033[0m"

echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}  Node.js CRUD App - Linux Deployment           ${NC}"
echo -e "${GREEN}================================================${NC}"

#############################################
# 1️⃣ CHECK USER
#############################################
if [ "$EUID" -eq 0 ]; then
    echo -e "${YELLOW}[WARNING] Running as root is NOT recommended.${NC}"
fi


#############################################
# 2️⃣ UPDATE SYSTEM
#############################################
echo -e "${GREEN}[1/10] Updating system packages...${NC}"
sudo apt-get update -y


#############################################
# 3️⃣ INSTALL NODE.JS SAFE WAY
#############################################
echo -e "${GREEN}[2/10] Checking Node.js...${NC}"

if ! command -v node >/dev/null; then
    echo -e "${YELLOW}Node.js not installed. Installing Node 18 LTS...${NC}"
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs build-essential
else
    echo -e "${GREEN}Node.js Installed: $(node --version)${NC}"
fi


#############################################
# 4️⃣ INSTALL MONGODB (CORRECT FOR ALL UBUNTU VERSIONS)
#############################################
echo -e "${GREEN}[3/10] Checking MongoDB...${NC}"

if ! command -v mongod >/dev/null; then
    UBUNTU_VERSION=$(lsb_release -cs)

    echo -e "${YELLOW}MongoDB missing — Installing MongoDB 7.0${NC}"

    sudo apt-get install -y curl gnupg
    curl -fsSL https://www.mongodb.org/static/pgp/server-7.0.asc | \
        sudo gpg -o /usr/share/keyrings/mongodb-server-7.0.gpg --dearmor

    echo "deb [ arch=amd64,arm64 signed-by=/usr/share/keyrings/mongodb-server-7.0.gpg ] \
https://repo.mongodb.org/apt/ubuntu $UBUNTU_VERSION/mongodb-org/7.0 multiverse" \
        | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list

    sudo apt-get update -y
    sudo apt-get install -y mongodb-org
fi

echo -e "${GREEN}Starting MongoDB...${NC}"
sudo systemctl enable mongod
sudo systemctl start mongod


#############################################
# 5️⃣ INSTALL NGINX
#############################################
echo -e "${GREEN}[4/10] Installing Nginx...${NC}"

if ! command -v nginx >/dev/null; then
    sudo apt-get install -y nginx
fi

sudo systemctl enable nginx
sudo systemctl start nginx


#############################################
# 6️⃣ SETUP APP DIRECTORY + COPY FILES
#############################################
echo -e "${GREEN}[5/10] Preparing application directory...${NC}"

APP_DIR="/home/student/docker_app_lab1"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$APP_DIR"

if [ "$SCRIPT_DIR" != "$APP_DIR" ]; then
    echo -e "${GREEN}Copying project files into $APP_DIR...${NC}"
    rsync -av --exclude="deploy-linux.sh" --exclude="deploy-windows.bat" "$SCRIPT_DIR/" "$APP_DIR/"
fi

cd "$APP_DIR"


#############################################
# 7️⃣ CREATE .env SAFELY
#############################################
echo -e "${GREEN}[6/10] Creating environment file (.env)...${NC}"

if [ ! -f .env ]; then
    echo "MONGODB_URI=mongodb://localhost:27017/nodeapp" > .env
    echo "PORT=3000" >> .env
    echo -e "${GREEN}.env created successfully${NC}"
else
    echo -e "${YELLOW}.env already exists — skipping${NC}"
fi


#############################################
# 8️⃣ INSTALL NPM DEPENDENCIES
#############################################
echo -e "${GREEN}[7/10] Installing Node dependencies...${NC}"

npm install --force


#############################################
# 9️⃣ AUTO-DETECT SERVER ENTRY FILE
#############################################
echo -e "${GREEN}[8/10] Detecting server entry...${NC}"

ENTRY_FILE=""

for f in server.js app.js index.js main.js src/server.js; do
    if [ -f "$f" ]; then
        ENTRY_FILE="$f"
        break
    fi
done

if [ -z "$ENTRY_FILE" ]; then
    echo -e "${RED}[ERROR] No entry file found!${NC}"
    echo "Expected: server.js OR app.js OR index.js OR main.js"
    exit 1
fi

echo -e "${GREEN}Entry file detected: $ENTRY_FILE${NC}"


#############################################
# 🔟 CONFIGURE NGINX (SAFE WITH BACKUP)
#############################################
echo -e "${GREEN}[9/10] Configuring Nginx reverse proxy...${NC}"

sudo cp /etc/nginx/sites-available/default /etc/nginx/backup-nodeapp-default.conf

sudo tee /etc/nginx/sites-available/nodeapp >/dev/null <<EOF
server {
    listen 80;
    server_name localhost;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

sudo ln -sf /etc/nginx/sites-available/nodeapp /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx


#############################################
# 1️⃣1️⃣ START APP WITH PM2
#############################################
echo -e "${GREEN}[10/10] Starting Application with PM2...${NC}"

sudo npm install -g pm2

pm2 stop nodeapp 2>/dev/null || true
pm2 delete nodeapp 2>/dev/null || true

pm2 start "$ENTRY_FILE" --name nodeapp
pm2 save
pm2 startup systemd -u "$USER" --hp "$HOME"


#############################################
# 🎉 DONE
#############################################
echo ""
echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}  Deployment completed successfully! 🎉        ${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""
echo "App URL: http://localhost"
echo "Direct Backend: http://localhost:3000"
echo ""
echo "PM2 Commands:"
echo "  pm2 status"
echo "  pm2 logs nodeapp"
echo "  pm2 restart nodeapp"
echo "  pm2 stop nodeapp"
echo ""

else
    echo "MongoDB is already installed"
    sudo systemctl start mongod
fi

# Install Nginx
echo -e "${GREEN}[4/8] Installing Nginx...${NC}"
if ! command -v nginx &> /dev/null; then
    sudo apt-get install -y nginx
    sudo systemctl start nginx
    sudo systemctl enable nginx
else
    echo "Nginx is already installed"
fi

# Setup application
echo -e "${GREEN}[5/8] Setting up application...${NC}"
APP_DIR="/home/student/docker_app_lab1"

# Create directory if it doesn't exist
mkdir -p "$APP_DIR"
cd "$APP_DIR"

# Copy files if running from different location
# Assuming script is in the same directory as the app
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if [ "$SCRIPT_DIR" != "$APP_DIR" ]; then
    cp -r "$SCRIPT_DIR"/* "$APP_DIR/"
fi

# Create .env file
echo -e "${GREEN}[6/8] Creating .env file...${NC}"
if [ ! -f .env ]; then
    cp .env.example .env
    echo "MONGODB_URI=mongodb://localhost:27017/nodeapp" > .env
    echo "PORT=3000" >> .env
fi

# Install dependencies
echo -e "${GREEN}[7/8] Installing Node.js dependencies...${NC}"
npm install

# Configure Nginx
echo -e "${GREEN}[8/8] Configuring Nginx...${NC}"
sudo tee /etc/nginx/sites-available/nodeapp > /dev/null <<EOF
server {
    listen 80;
    server_name localhost;

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host \$host;
        proxy_cache_bypass \$http_upgrade;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

# Enable site
sudo ln -sf /etc/nginx/sites-available/nodeapp /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx

# Install PM2 for process management
echo -e "${GREEN}Installing PM2...${NC}"
sudo npm install -g pm2

# Start application with PM2
echo -e "${GREEN}Starting application...${NC}"
pm2 stop nodeapp 2>/dev/null || true
pm2 delete nodeapp 2>/dev/null || true
pm2 start server.js --name nodeapp
pm2 save
pm2 startup

echo ""
echo -e "${GREEN}================================================${NC}"
echo -e "${GREEN}  Deployment completed successfully! ✅${NC}"
echo -e "${GREEN}================================================${NC}"
echo ""
echo -e "Application is running at: ${YELLOW}http://localhost${NC}"
echo -e "Direct access: ${YELLOW}http://localhost:3000${NC}"
echo ""
echo "Useful commands:"
echo "  pm2 status       - Check application status"
echo "  pm2 logs nodeapp - View application logs"
echo "  pm2 restart nodeapp - Restart application"
echo "  pm2 stop nodeapp - Stop application"
echo ""
