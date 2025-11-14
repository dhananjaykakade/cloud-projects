#!/bin/bash

################################################################################
# Question 9 - PHP MongoDB Application Installation Script
# This script installs PHP with MongoDB support on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 9 - PHP MongoDB App Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/9] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Apache
echo ""
echo "[2/9] Installing Apache web server..."
sudo apt-get install -y apache2
sudo systemctl start apache2
sudo systemctl enable apache2

# Install PHP and extensions
echo ""
echo "[3/9] Installing PHP 8.1 and extensions..."
sudo apt-get install -y software-properties-common
sudo add-apt-repository ppa:ondrej/php -y
sudo apt-get update
sudo apt-get install -y php8.1 php8.1-cli php8.1-common php8.1-curl \
    php8.1-zip php8.1-gd php8.1-mbstring php8.1-xml php8.1-bcmath \
    php8.1-dev php-pear libapache2-mod-php8.1
echo "PHP version: $(php --version | head -n 1)"

# Install MongoDB
echo ""
echo "[4/9] Installing MongoDB..."
wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
sudo apt-get update
sudo apt-get install -y mongodb-org
sudo systemctl start mongod
sudo systemctl enable mongod

# Install PHP MongoDB extension
echo ""
echo "[5/9] Installing PHP MongoDB extension..."
sudo pecl install mongodb
echo "extension=mongodb.so" | sudo tee /etc/php/8.1/mods-available/mongodb.ini
sudo phpenmod mongodb
sudo systemctl restart apache2

# Install Composer
echo ""
echo "[6/9] Installing Composer..."
curl -sS https://getcomposer.org/installer | php
sudo mv composer.phar /usr/local/bin/composer
sudo chmod +x /usr/local/bin/composer
echo "Composer version: $(composer --version 2>&1 | head -n 1)"

# Create project directory
echo ""
echo "[7/9] Creating project directory..."
sudo mkdir -p /home/student/php_lab17
sudo chown -R $USER:$USER /home/student/php_lab17
sudo mkdir -p /home/student/php_lab17/uploads
sudo chmod 755 /home/student/php_lab17/uploads

# Configure Apache for project
echo ""
echo "[8/9] Configuring Apache..."
sudo tee /etc/apache2/sites-available/php_lab17.conf > /dev/null <<EOF
<VirtualHost *:80>
    ServerName localhost
    DocumentRoot /home/student/php_lab17
    
    <Directory /home/student/php_lab17>
        Options Indexes FollowSymLinks
        AllowOverride All
        Require all granted
    </Directory>
    
    ErrorLog \${APACHE_LOG_DIR}/php_lab17_error.log
    CustomLog \${APACHE_LOG_DIR}/php_lab17_access.log combined
</VirtualHost>
EOF

# Enable site
sudo a2ensite php_lab17.conf
sudo a2dissite 000-default.conf
sudo a2enmod rewrite
sudo systemctl restart apache2

# Setup environment file
echo ""
echo "[9/9] Creating environment template..."
cd /home/student/php_lab17
cat > .env.example << EOF
MONGO_URI=mongodb://localhost:27017
MONGO_DB=forms_db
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
echo "✅ MongoDB: Running on port 27017"
echo "✅ PHP MongoDB Extension: Installed"
echo "✅ Composer: $(composer --version 2>&1 | head -n 1)"
echo ""
echo "Project directory: /home/student/php_lab17"
echo "Uploads directory: /home/student/php_lab17/uploads"
echo "Web root: http://localhost"
echo ""
echo "Next steps:"
echo "1. Copy your PHP files to /home/student/php_lab17"
echo "2. Create .env from .env.example"
echo "3. Run: composer install"
echo "4. Access via: http://localhost"
echo ""
echo "To verify MongoDB extension:"
echo "  php -m | grep mongodb"
echo ""
echo "To check services:"
echo "  - Apache: sudo systemctl status apache2"
echo "  - MongoDB: sudo systemctl status mongod"
echo ""
echo "To view logs:"
echo "  sudo tail -f /var/log/apache2/php_lab17_error.log"
echo "=========================================="
