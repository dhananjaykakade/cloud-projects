#!/bin/bash

################################################################################
# Question 8 - Ruby Sinatra Application Installation Script
# This script installs all dependencies for Ruby Sinatra on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 8 - Ruby Sinatra Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/8] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install dependencies
echo ""
echo "[2/8] Installing build dependencies..."
sudo apt-get install -y git curl libssl-dev libreadline-dev zlib1g-dev \
    autoconf bison build-essential libyaml-dev libreadline-dev \
    libncurses5-dev libffi-dev libgdbm-dev

# Install rbenv
echo ""
echo "[3/8] Installing rbenv..."
if [ ! -d "$HOME/.rbenv" ]; then
    git clone https://github.com/rbenv/rbenv.git ~/.rbenv
    echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
    echo 'eval "$(rbenv init -)"' >> ~/.bashrc
    export PATH="$HOME/.rbenv/bin:$PATH"
    eval "$(rbenv init -)"
fi

# Install ruby-build
echo ""
echo "[4/8] Installing ruby-build..."
if [ ! -d "$HOME/.rbenv/plugins/ruby-build" ]; then
    git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
fi

# Install Ruby 3.1
echo ""
echo "[5/8] Installing Ruby 3.1.2..."
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
rbenv install 3.1.2 -s
rbenv global 3.1.2
echo "Ruby version: $(ruby --version)"

# Install Bundler
echo ""
echo "[6/8] Installing Bundler..."
gem install bundler
rbenv rehash

# Install MongoDB
echo ""
echo "[7/8] Installing MongoDB..."
wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
sudo apt-get update
sudo apt-get install -y mongodb-org
sudo systemctl start mongod
sudo systemctl enable mongod

# Create project directory
echo ""
echo "[8/8] Creating project directory..."
sudo mkdir -p /home/student/ruby_lab15
sudo chown -R $USER:$USER /home/student/ruby_lab15
cd /home/student/ruby_lab15

# Create environment file
cat > .env.example << EOF
MONGO_URL=mongodb://localhost:27017
MONGO_DB=products_db
RACK_ENV=development
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 4567/tcp

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Ruby: $(ruby --version)"
echo "✅ Bundler: $(bundle --version)"
echo "✅ MongoDB: Running on port 27017"
echo ""
echo "Project directory: /home/student/ruby_lab15"
echo ""
echo "IMPORTANT: Run this command to load rbenv in current session:"
echo "  export PATH=\"\$HOME/.rbenv/bin:\$PATH\""
echo "  eval \"\$(rbenv init -)\""
echo ""
echo "Next steps:"
echo "1. Copy your Sinatra project to /home/student/ruby_lab15"
echo "2. Create .env from .env.example"
echo "3. Run: bundle install"
echo "4. Run: ruby app.rb"
echo "   Or: rackup config.ru -p 4567"
echo ""
echo "Access app at: http://localhost:4567"
echo "To check MongoDB: sudo systemctl status mongod"
echo "=========================================="

# Add rbenv to current shell
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
