#!/bin/bash

################################################################################
# Question 1 - Node.js Application Installation Script
# This script installs all dependencies for the Node.js application on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 1 - Node.js App Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/8] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Node.js and npm
echo ""
echo "[2/8] Installing Node.js 18.x and npm..."
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs
echo "Node.js version: $(node --version)"
echo "npm version: $(npm --version)"

# Install MongoDB
echo ""
echo "[3/8] Installing MongoDB..."
wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
sudo apt-get update
sudo apt-get install -y mongodb-org
sudo systemctl start mongod
sudo systemctl enable mongod
echo "MongoDB status:"
sudo systemctl status mongod --no-pager

# Install PM2 globally
echo ""
echo "[4/8] Installing PM2 process manager..."
sudo npm install -g pm2

# Install Nginx
echo ""
echo "[5/8] Installing Nginx..."
sudo apt-get install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx

# Create project directory
echo ""
echo "[6/8] Creating project directory..."
sudo mkdir -p /home/student/docker_app_lab1
sudo chown -R $USER:$USER /home/student/docker_app_lab1
cd /home/student/docker_app_lab1

# Install project dependencies (if package.json exists)
echo ""
echo "[7/8] Setting up project..."
if [ -f "package.json" ]; then
    echo "Installing Node.js dependencies..."
    npm install
else
    echo "No package.json found. You can copy your project files here."
fi

# Setup environment file
echo ""
echo "[8/8] Creating environment file..."
if [ ! -f ".env" ] && [ -f ".env.example" ]; then
    cp .env.example .env
    echo ".env file created. Please configure your MongoDB URI."
fi

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 3000/tcp
sudo ufw allow 'Nginx Full'

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Node.js: $(node --version)"
echo "✅ npm: $(npm --version)"
echo "✅ MongoDB: Running on port 27017"
echo "✅ PM2: Installed"
echo "✅ Nginx: Running on port 80"
echo ""
echo "Project directory: /home/student/docker_app_lab1"
echo ""
echo "Next steps:"
echo "1. Copy your project files to /home/student/docker_app_lab1"
echo "2. Configure .env file with your settings"
echo "3. Run: npm install (if not already done)"
echo "4. Run: npm start or pm2 start server.js"
echo ""
echo "To check MongoDB: sudo systemctl status mongod"
echo "To check Nginx: sudo systemctl status nginx"
echo "=========================================="
