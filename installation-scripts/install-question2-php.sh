#!/bin/bash

################################################################################
# Question 2 - PHP Application Installation Script
# This script installs all dependencies for PHP application on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 2 - PHP App Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/8] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Apache
echo ""
echo "[2/8] Installing Apache web server..."
sudo apt-get install -y apache2
sudo systemctl start apache2
sudo systemctl enable apache2

# Install PHP and extensions
echo ""
echo "[3/8] Installing PHP 8.1 and extensions..."
sudo apt-get install -y software-properties-common
sudo add-apt-repository ppa:ondrej/php -y
sudo apt-get update
sudo apt-get install -y php8.1 php8.1-cli php8.1-common php8.1-mysql php8.1-zip \
    php8.1-gd php8.1-mbstring php8.1-curl php8.1-xml php8.1-bcmath php8.1-pgsql \
    libapache2-mod-php8.1
echo "PHP version: $(php --version | head -n 1)"

# Install PostgreSQL
echo ""
echo "[4/8] Installing PostgreSQL..."
sudo apt-get install -y postgresql postgresql-contrib
sudo systemctl start postgresql
sudo systemctl enable postgresql
echo "PostgreSQL status:"
sudo systemctl status postgresql --no-pager

# Create PostgreSQL database and user
echo ""
echo "[5/8] Setting up PostgreSQL database..."
sudo -u postgres psql -c "CREATE DATABASE productdb;" 2>/dev/null || echo "Database already exists"
sudo -u postgres psql -c "CREATE USER phpuser WITH PASSWORD 'phppass123';" 2>/dev/null || echo "User already exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE productdb TO phpuser;"
sudo -u postgres psql -c "ALTER DATABASE productdb OWNER TO phpuser;"

# Create project directory
echo ""
echo "[6/8] Creating project directory..."
sudo mkdir -p /home/student/php_app_lab2
sudo chown -R $USER:$USER /home/student/php_app_lab2

# Configure Apache for project
echo ""
echo "[7/8] Configuring Apache..."
sudo tee /etc/apache2/sites-available/php_app_lab2.conf > /dev/null <<EOF
<VirtualHost *:80>
    ServerName localhost
    DocumentRoot /home/student/php_app_lab2
    
    <Directory /home/student/php_app_lab2>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
    
    ErrorLog \${APACHE_LOG_DIR}/php_app_error.log
    CustomLog \${APACHE_LOG_DIR}/php_app_access.log combined
</VirtualHost>
EOF

# Enable site and Apache modules
sudo a2ensite php_app_lab2.conf
sudo a2dissite 000-default.conf
sudo a2enmod rewrite
sudo systemctl restart apache2

# Setup environment file
echo ""
echo "[8/8] Creating environment template..."
cat > /home/student/php_app_lab2/.env.example << EOF
DB_HOST=localhost
DB_PORT=5432
DB_NAME=productdb
DB_USER=phpuser
DB_PASSWORD=phppass123
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 'Apache Full'

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Apache: Running on port 80"
echo "✅ PHP: $(php --version | head -n 1)"
echo "✅ PostgreSQL: Running on port 5432"
echo ""
echo "Database Credentials:"
echo "  - Database: productdb"
echo "  - User: phpuser"
echo "  - Password: phppass123"
echo ""
echo "Project directory: /home/student/php_app_lab2"
echo "Web root: http://localhost"
echo ""
echo "Next steps:"
echo "1. Copy your PHP files to /home/student/php_app_lab2"
echo "2. Create .env file from .env.example"
echo "3. Access via: http://localhost"
echo ""
echo "To check Apache: sudo systemctl status apache2"
echo "To check PostgreSQL: sudo systemctl status postgresql"
echo "To view Apache logs: sudo tail -f /var/log/apache2/php_app_error.log"
echo "=========================================="
