#!/bin/bash

################################################################################
# Question 5 - Docker Application Installation Script
# This script installs Docker and Docker Compose on Ubuntu
################################################################################

set -e  # Exit on any error

echo "=========================================="
echo "Question 5 - Docker App Installation"
echo "Installing Docker and dependencies..."
echo "=========================================="

# Update system
echo ""
echo "[1/6] Updating system packages..."
sudo apt-get update -y
sudo apt-get upgrade -y

# Install prerequisites
echo ""
echo "[2/6] Installing prerequisites..."
sudo apt-get install -y apt-transport-https ca-certificates curl \
    software-properties-common gnupg lsb-release

# Add Docker GPG key and repository
echo ""
echo "[3/6] Adding Docker repository..."
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /usr/share/keyrings/docker-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/docker-archive-keyring.gpg] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install Docker
echo ""
echo "[4/6] Installing Docker Engine..."
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Start and enable Docker
sudo systemctl start docker
sudo systemctl enable docker

# Add current user to docker group
echo ""
echo "[5/6] Adding user to docker group..."
sudo usermod -aG docker $USER
echo "Note: You may need to log out and back in for group changes to take effect"

# Install Docker Compose (standalone)
echo ""
echo "[6/6] Installing Docker Compose standalone..."
DOCKER_COMPOSE_VERSION=$(curl -s https://api.github.com/repos/docker/compose/releases/latest | grep 'tag_name' | cut -d\" -f4)
sudo curl -L "https://github.com/docker/compose/releases/download/${DOCKER_COMPOSE_VERSION}/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose

# Create project directory
echo ""
echo "Creating project directory..."
sudo mkdir -p /home/student/docker_lab6
sudo chown -R $USER:$USER /home/student/docker_lab6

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
echo "✅ Docker: $(docker --version)"
echo "✅ Docker Compose: $(docker-compose --version)"
echo ""
echo "Project directory: /home/student/docker_lab6"
echo ""
echo "IMPORTANT: Log out and log back in for docker group to take effect!"
echo "Or run: newgrp docker"
echo ""
echo "Next steps:"
echo "1. Copy your project files to /home/student/docker_lab6"
echo "2. Ensure you have docker-compose.yml and Dockerfile"
echo "3. Run: docker-compose up -d"
echo "4. Check status: docker-compose ps"
echo "5. View logs: docker-compose logs -f"
echo ""
echo "Useful Docker commands:"
echo "  - Start containers: docker-compose up -d"
echo "  - Stop containers: docker-compose down"
echo "  - View logs: docker-compose logs -f"
echo "  - List containers: docker ps"
echo "  - Rebuild: docker-compose build --no-cache"
echo ""
echo "To enable docker for current session: newgrp docker"
echo "=========================================="
