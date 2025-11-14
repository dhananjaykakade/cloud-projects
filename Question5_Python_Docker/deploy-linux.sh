#!/bin/bash

echo "========================================"
echo " FastAPI Docker - Linux Deployment"
echo "========================================"

GREEN="\033[0;32m"
RED="\033[0;31m"
YELLOW="\033[1;33m"
NC="\033[0m"


# ----------------------------------------------------
# 1. Check Docker
# ----------------------------------------------------
echo -e "${GREEN}[1/8] Checking Docker...${NC}"

if ! command -v docker >/dev/null 2>&1; then
    echo -e "${YELLOW}Docker not found. Installing...${NC}"
    curl -fsSL https://get.docker.com -o get-docker.sh
    sudo sh get-docker.sh
    rm get-docker.sh
    sudo usermod -aG docker $USER

    echo -e "${GREEN}Docker installed successfully!${NC}"
    echo -e "${YELLOW}LOG OUT and LOG BACK IN before running this script again.${NC}"
    exit 0
fi


# ----------------------------------------------------
# 2. Ensure Docker daemon is running
# ----------------------------------------------------
if ! systemctl is-active --quiet docker; then
    echo -e "${YELLOW}Starting Docker daemon...${NC}"
    sudo systemctl start docker
fi

if ! systemctl is-active --quiet docker; then
    echo -e "${RED}[ERROR] Docker daemon failed to start.${NC}"
    exit 1
fi


# ----------------------------------------------------
# 3. Check for docker compose (v1 or v2)
# ----------------------------------------------------
echo -e "${GREEN}[2/8] Checking Docker Compose...${NC}"

if command -v docker-compose >/dev/null 2>&1; then
    COMPOSE_CMD="docker-compose"
elif docker compose version >/dev/null 2>&1; then
    COMPOSE_CMD="docker compose"
else
    echo -e "${YELLOW}Installing Docker Compose...${NC}"
    sudo curl -L \
    "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" \
    -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    COMPOSE_CMD="docker-compose"
fi

echo -e "Using Compose command: ${YELLOW}${COMPOSE_CMD}${NC}"


# ----------------------------------------------------
# 4. Validate project structure
# ----------------------------------------------------
echo -e "${GREEN}[3/8] Validating project files...${NC}"

if [ ! -f "docker-compose.yml" ]; then
    echo -e "${RED}[ERROR] docker-compose.yml not found!${NC}"
    exit 1
fi

if [ ! -f "Dockerfile" ]; then
    echo -e "${YELLOW}[WARNING] Dockerfile not found. Build may fail.${NC}"
fi


# ----------------------------------------------------
# 5. Environment setup
# ----------------------------------------------------
echo -e "${GREEN}[4/8] Checking .env file...${NC}"

if [ ! -f .env ]; then
    if [ -f .env.example ]; then
        cp .env.example .env
    else
        echo -e "${YELLOW}.env.example missing. Creating default .env...${NC}"
        cat > .env <<EOF
APP_ENV=development
DATABASE_URL=sqlite:///app.db
EOF
    fi
fi

echo -e "Environment file OK!"


# ----------------------------------------------------
# 6. Build images
# ----------------------------------------------------
echo -e "${GREEN}[5/8] Building Docker images...${NC}"
$COMPOSE_CMD build

if [ $? -ne 0 ]; then
    echo -e "${RED}[ERROR] Build failed. Fix Dockerfile errors.${NC}"
    exit 1
fi


# ----------------------------------------------------
# 7. Start Containers
# ----------------------------------------------------
echo -e "${GREEN}[6/8] Starting containers...${NC}"
$COMPOSE_CMD up -d

sleep 5

echo -e "${GREEN}Container Status:${NC}"
$COMPOSE_CMD ps

# Check if any container exited
if $COMPOSE_CMD ps | grep Exit >/dev/null; then
    echo -e "${RED}[ERROR] A container has crashed! Check logs:${NC}"
    $COMPOSE_CMD logs --tail=50
    exit 1
fi


# ----------------------------------------------------
# 8. Test FastAPI health endpoint
# ----------------------------------------------------
echo -e "${GREEN}[7/8] Checking API health endpoint...${NC}"

RESPONSE=$(curl -s http://localhost:8000/health)

if [[ "$RESPONSE" == "" ]]; then
    echo -e "${RED}[ERROR] No response from FastAPI container.${NC}"
    echo "Check logs:"
    echo "$COMPOSE_CMD logs -f"
    exit 1
fi

echo -e "${YELLOW}Response:${NC} $RESPONSE"


# ----------------------------------------------------
# DONE
# ----------------------------------------------------
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN} FastAPI Application is RUNNING SUCCESSFULLY!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "API Docs:      http://localhost:8000/docs"
echo "Health Check:  http://localhost:8000/health"
echo ""
echo "Commands:"
echo "  View logs:        $COMPOSE_CMD logs -f"
echo "  Restart service:  $COMPOSE_CMD restart"
echo "  Stop:             $COMPOSE_CMD down"
echo "  Shell access:     $COMPOSE_CMD exec fastapi bash"
echo "========================================"
