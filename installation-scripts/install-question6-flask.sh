#!/bin/bash

################################################################################
# Question 6 - Flask Application Installation Script
# This script installs all dependencies for Flask application on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 6 - Flask App Installation"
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
sudo -u postgres psql -c "CREATE DATABASE todoapp;" 2>/dev/null || echo "Database already exists"
sudo -u postgres psql -c "CREATE USER flaskuser WITH PASSWORD 'flask123';" 2>/dev/null || echo "User already exists"
sudo -u postgres psql -c "GRANT ALL PRIVILEGES ON DATABASE todoapp TO flaskuser;"
sudo -u postgres psql -c "ALTER DATABASE todoapp OWNER TO flaskuser;"

# Create project directory
echo ""
echo "[5/7] Creating project directory..."
sudo mkdir -p /home/student/python_lab13
sudo chown -R $USER:$USER /home/student/python_lab13
cd /home/student/python_lab13

# Create virtual environment
echo ""
echo "[6/7] Creating Python virtual environment..."
python3 -m venv venv
source venv/bin/activate

# Install Flask and dependencies
echo "Installing Flask and dependencies..."
pip install --upgrade pip
pip install Flask Flask-SQLAlchemy psycopg2-binary python-dotenv gunicorn

# Create environment file
echo ""
echo "[7/7] Creating environment template..."
cat > .env.example << EOF
DB_USER=flaskuser
DB_PASSWORD=flask123
DB_HOST=localhost
DB_PORT=5432
DB_NAME=todoapp
SECRET_KEY=your-secret-key-change-in-production
EOF

# Configure firewall
echo ""
echo "Configuring firewall..."
sudo ufw allow 5000/tcp

# Final status check
echo ""
echo "=========================================="
echo "Installation Complete!"
echo "=========================================="
echo ""
echo "✅ Python: $(python3 --version)"
echo "✅ pip: $(pip3 --version)"
echo "✅ PostgreSQL: Running on port 5432"
echo "✅ Flask: Installed in virtual environment"
echo "✅ Gunicorn: Installed"
echo ""
echo "Database Credentials:"
echo "  - Database: todoapp"
echo "  - User: flaskuser"
echo "  - Password: flask123"
echo ""
echo "Project directory: /home/student/python_lab13"
echo "Virtual environment: /home/student/python_lab13/venv"
echo ""
echo "Next steps:"
echo "1. Copy your Flask project to /home/student/python_lab13"
echo "2. Activate venv: source /home/student/python_lab13/venv/bin/activate"
echo "3. Install requirements: pip install -r requirements.txt"
echo "4. Create .env from .env.example"
echo "5. Run: python app.py"
echo ""
echo "To activate venv: source /home/student/python_lab13/venv/bin/activate"
echo "To run with Gunicorn: gunicorn -w 4 -b 0.0.0.0:5000 app:app"
echo "Access app at: http://localhost:5000"
echo "=========================================="
