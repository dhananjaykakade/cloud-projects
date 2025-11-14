#!/bin/bash

echo "========================================"
echo "Django Blog - Linux Deployment"
echo "========================================"

# Install Python and PostgreSQL
if ! command -v python3 &> /dev/null; then
    sudo apt-get update
    sudo apt-get install -y python3 python3-pip python3-venv
fi

if ! command -v psql &> /dev/null; then
    sudo apt-get install -y postgresql postgresql-contrib libpq-dev
    sudo systemctl start postgresql
    sudo systemctl enable postgresql
fi

# Create virtual environment
if [ ! -d "venv" ]; then
    python3 -m venv venv
fi

source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Setup environment
if [ ! -f .env ]; then
    cp .env.example .env
    echo "Please edit .env with your credentials"
    read -p "Press enter to continue..."
fi

# Run migrations
python3 manage.py makemigrations
python3 manage.py migrate

# Create superuser
echo "Create admin user:"
python3 manage.py createsuperuser

# Collect static files
python3 manage.py collectstatic --noinput

# Production deployment
if [ "$1" == "production" ]; then
    pip install gunicorn
    
    sudo tee /etc/systemd/system/django-blog.service > /dev/null <<EOF
[Unit]
Description=Django Blog Application
After=network.target postgresql.service

[Service]
Type=simple
User=$USER
WorkingDirectory=$(pwd)
Environment="PATH=$(pwd)/venv/bin"
ExecStart=$(pwd)/venv/bin/gunicorn --workers 3 --bind 0.0.0.0:8000 blogproject.wsgi:application
Restart=always

[Install]
WantedBy=multi-user.target
EOF

    sudo systemctl daemon-reload
    sudo systemctl enable django-blog
    sudo systemctl start django-blog
    
    echo "Production server started!"
else
    echo "========================================"
    echo "Starting Django on http://localhost:8000"
    echo "Admin: http://localhost:8000/admin"
    echo "========================================"
    python3 manage.py runserver 0.0.0.0:8000
fi
