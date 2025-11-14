#!/bin/bash

################################################################################
# Question 10 - Django Blog Application Installation Script
# This script installs all dependencies for Django Blog on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 10 - Django Blog Installation"
echo "Installing all dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/7] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Python 3 and pip
echo ""
echo "[2/7] Installing Python 3 and pip..."
sudo apt-get install -y python3 python3-pip python3-venv python3-dev
echo "Python version: $(python3 --version)"
echo "pip version: $(pip3 --version)"

# Install PostgreSQL
echo ""
echo "[3/7] Installing PostgreSQL..."
sudo apt-get install -y postgresql postgresql-contrib libpq-dev
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create PostgreSQL database
echo ""
echo "[4/7] Setting up PostgreSQL database..."
sudo -u postgres psql -c "CREATE DATABASE blogdb;" 2>/dev/null || echo "Database already exists"
sudo -u postgres psql -c "CREATE USER bloguser WITH PASSWORD 'blog123';" 2>/dev/null || echo "User already exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE blogdb TO bloguser;"
sudo -u postgres psql -c "ALTER DATABASE blogdb OWNER TO bloguser;"

# Create project directory
echo ""
echo "[5/7] Creating project directory..."
sudo mkdir -p /home/student/python_lab18
sudo chown -R $USER:$USER /home/student/python_lab18
cd /home/student/python_lab18

# Create virtual environment
echo ""
echo "[6/7] Creating Python virtual environment..."
python3 -m venv venv
source venv/bin/activate

# Install Django and dependencies
echo "Installing Django and dependencies..."
pip install --upgrade pip
pip install Django psycopg2-binary python-dotenv Pillow whitenoise gunicorn

# Create environment file
echo ""
echo "[7/7] Creating environment template..."
cat > .env.example << EOF
SECRET_KEY=your-secret-key-change-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
DB_NAME=blogdb
DB_USER=bloguser
DB_PASSWORD=blog123
DB_HOST=localhost
DB_PORT=5432
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 8000/tcp

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Python: $(python3 --version)"
echo "✅ pip: $(pip3 --version)"
echo "✅ PostgreSQL: Running on port 5432"
echo "✅ Django: Installed in virtual environment"
echo "✅ Gunicorn: Installed"
echo "✅ Pillow: Installed (for image handling)"
echo ""
echo "Database Credentials:"
echo "  - Database: blogdb"
echo "  - User: bloguser"
echo "  - Password: blog123"
echo ""
echo "Project directory: /home/student/python_lab18"
echo "Virtual environment: /home/student/python_lab18/venv"
echo ""
echo "Next steps:"
echo "1. Copy your Django blog project to /home/student/python_lab18"
echo "2. Activate venv: source /home/student/python_lab18/venv/bin/activate"
echo "3. Install requirements: pip install -r requirements.txt"
echo "4. Create .env from .env.example"
echo "5. Run migrations: python manage.py migrate"
echo "6. Create superuser: python manage.py createsuperuser"
echo "7. Collect static: python manage.py collectstatic"
echo "8. Run server: python manage.py runserver 0.0.0.0:8000"
echo ""
echo "Admin panel: http://localhost:8000/admin"
echo "Blog: http://localhost:8000"
echo ""
echo "To activate venv: source /home/student/python_lab18/venv/bin/activate"
echo "To run with Gunicorn: gunicorn -w 3 -b 0.0.0.0:8000 blogproject.wsgi:application"
echo "=========================================="
