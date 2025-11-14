#!/bin/bash

################################################################################
# Question 4 - Ruby on Rails Application Installation Script
# This script installs all dependencies for Ruby on Rails on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 4 - Ruby on Rails Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/9] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install dependencies
echo ""
echo "[2/9] Installing build dependencies..."
sudo apt-get install -y git curl libssl-dev libreadline-dev zlib1g-dev \
    autoconf bison build-essential libyaml-dev libreadline-dev \
    libncurses5-dev libffi-dev libgdbm-dev

# Install rbenv
echo ""
echo "[3/9] Installing rbenv..."
if [ ! -d "$HOME/.rbenv" ]; then
    git clone https://github.com/rbenv/rbenv.git ~/.rbenv
    echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
    echo 'eval "$(rbenv init -)"' >> ~/.bashrc
    export PATH="$HOME/.rbenv/bin:$PATH"
    eval "$(rbenv init -)"
fi

# Install ruby-build
echo ""
echo "[4/9] Installing ruby-build..."
if [ ! -d "$HOME/.rbenv/plugins/ruby-build" ]; then
    git clone https://github.com/rbenv/ruby-build.git ~/.rbenv/plugins/ruby-build
fi

# Install Ruby 3.1
echo ""
echo "[5/9] Installing Ruby 3.1.2 (this may take several minutes)..."
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
rbenv install 3.1.2 -s
rbenv global 3.1.2
echo "Ruby version: $(ruby --version)"

# Install Bundler
echo ""
echo "[6/9] Installing Bundler..."
gem install bundler
rbenv rehash

# Install Rails
echo ""
echo "[7/9] Installing Rails..."
gem install rails -v 7.1.0
rbenv rehash
echo "Rails version: $(rails --version)"

# Install PostgreSQL
echo ""
echo "[8/9] Installing PostgreSQL..."
sudo apt-get install -y postgresql postgresql-contrib libpq-dev
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create PostgreSQL database
echo "Setting up PostgreSQL database..."
sudo -u postgres psql -c "CREATE DATABASE blog_development;" 2>/dev/null || echo "Database already exists"
sudo -u postgres psql -c "CREATE USER railsuser WITH PASSWORD 'rails123';" 2>/dev/null || echo "User already exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE blog_development TO railsuser;"
sudo -u postgres psql -c "ALTER DATABASE blog_development OWNER TO railsuser;"

# Create project directory
echo ""
echo "[9/9] Creating project directory..."
sudo mkdir -p /home/student/ruby_lab5
sudo chown -R $USER:$USER /home/student/ruby_lab5
cd /home/student/ruby_lab5

# Create environment file
cat > .env.example << EOF
DB_USERNAME=railsuser
DB_PASSWORD=rails123
DB_HOST=localhost
DB_PORT=5432
RAILS_ENV=development
SECRET_KEY_BASE=your-secret-key-base
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 3000/tcp

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Ruby: $(ruby --version)"
echo "✅ Bundler: $(bundle --version)"
echo "✅ Rails: $(rails --version)"
echo "✅ PostgreSQL: Running on port 5432"
echo ""
echo "Database Credentials:"
echo "  - Database: blog_development"
echo "  - User: railsuser"
echo "  - Password: rails123"
echo ""
echo "Project directory: /home/student/ruby_lab5"
echo ""
echo "IMPORTANT: Run this command to load rbenv in current session:"
echo "  export PATH=\"\$HOME/.rbenv/bin:\$PATH\""
echo "  eval \"\$(rbenv init -)\""
echo ""
echo "Next steps:"
echo "1. Copy your Rails project to /home/student/ruby_lab5"
echo "2. Run: bundle install"
echo "3. Create .env from .env.example"
echo "4. Run: rails db:create db:migrate"
echo "5. Run: rails server -b 0.0.0.0"
echo ""
echo "Access app at: http://localhost:3000"
echo "=========================================="

# Add rbenv to current shell
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
