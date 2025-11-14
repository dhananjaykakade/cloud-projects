#!/bin/bash

# Docker Deployment Script for All Projects
# Linux/macOS version

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_header() {
    echo -e "\n${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}\n"
}

# Check if Docker is installed
check_docker() {
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed. Please install Docker first."
        exit 1
    fi
    
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi
    
    print_status "Docker version: $(docker --version)"
    print_status "Docker Compose version: $(docker-compose --version)"
}

# Deploy single project
deploy_project() {
    local project_dir=$1
    local project_name=$(basename "$project_dir")
    
    if [ ! -d "$project_dir" ]; then
        print_warning "Directory $project_dir not found, skipping..."
        return
    fi
    
    if [ ! -f "$project_dir/docker-compose.yml" ]; then
        print_warning "No docker-compose.yml in $project_name, skipping..."
        return
    fi
    
    print_header "Deploying $project_name"
    
    cd "$project_dir"
    
    # Build and start services
    print_status "Building images..."
    docker-compose build --pull
    
    print_status "Starting services..."
    docker-compose up -d
    
    # Wait for services to be healthy
    print_status "Waiting for services to be healthy..."
    sleep 5
    
    # Check status
    docker-compose ps
    
    cd - > /dev/null
    
    print_status "$project_name deployed successfully!"
}

# Stop single project
stop_project() {
    local project_dir=$1
    local project_name=$(basename "$project_dir")
    
    if [ ! -d "$project_dir" ] || [ ! -f "$project_dir/docker-compose.yml" ]; then
        return
    fi
    
    print_status "Stopping $project_name..."
    cd "$project_dir"
    docker-compose down
    cd - > /dev/null
}

# Clean single project (remove volumes)
clean_project() {
    local project_dir=$1
    local project_name=$(basename "$project_dir")
    
    if [ ! -d "$project_dir" ] || [ ! -f "$project_dir/docker-compose.yml" ]; then
        return
    fi
    
    print_status "Cleaning $project_name (removing volumes)..."
    cd "$project_dir"
    docker-compose down -v
    cd - > /dev/null
}

# Show status of all projects
show_status() {
    print_header "Docker Containers Status"
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"
    
    echo ""
    print_header "Docker Volumes"
    docker volume ls
    
    echo ""
    print_header "Docker Networks"
    docker network ls | grep -E "app_network|NETWORK"
}

# Show logs for a project
show_logs() {
    local project_dir=$1
    
    if [ ! -d "$project_dir" ] || [ ! -f "$project_dir/docker-compose.yml" ]; then
        print_error "Invalid project directory"
        exit 1
    fi
    
    cd "$project_dir"
    docker-compose logs -f
}

# Main menu
show_menu() {
    echo ""
    echo "======================================"
    echo "  Docker Deployment Manager"
    echo "======================================"
    echo "1. Deploy All Projects"
    echo "2. Deploy Specific Project"
    echo "3. Stop All Projects"
    echo "4. Stop Specific Project"
    echo "5. Clean All Projects (remove volumes)"
    echo "6. Clean Specific Project"
    echo "7. Show Status"
    echo "8. Show Logs"
    echo "9. Rebuild All Projects"
    echo "0. Exit"
    echo "======================================"
}

# List available projects
list_projects() {
    echo ""
    echo "Available Projects:"
    local i=1
    for dir in Question*/; do
        if [ -f "$dir/docker-compose.yml" ]; then
            echo "$i. $dir"
            i=$((i+1))
        fi
    done
    echo ""
}

# Get project directory by number
get_project_dir() {
    local num=$1
    local i=1
    for dir in Question*/; do
        if [ -f "$dir/docker-compose.yml" ]; then
            if [ $i -eq $num ]; then
                echo "$dir"
                return
            fi
            i=$((i+1))
        fi
    done
}

# Deploy all projects
deploy_all() {
    print_header "Deploying All Projects"
    
    for project_dir in Question*/; do
        deploy_project "$project_dir"
        echo ""
    done
    
    print_header "All Projects Deployed!"
    show_status
}

# Stop all projects
stop_all() {
    print_header "Stopping All Projects"
    
    for project_dir in Question*/; do
        stop_project "$project_dir"
    done
    
    print_status "All projects stopped!"
}

# Clean all projects
clean_all() {
    print_header "Cleaning All Projects"
    
    read -p "This will remove all data volumes. Are you sure? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Operation cancelled."
        return
    fi
    
    for project_dir in Question*/; do
        clean_project "$project_dir"
    done
    
    print_status "All projects cleaned!"
}

# Rebuild all projects
rebuild_all() {
    print_header "Rebuilding All Projects"
    
    for project_dir in Question*/; do
        if [ -f "$project_dir/docker-compose.yml" ]; then
            print_status "Rebuilding $(basename $project_dir)..."
            cd "$project_dir"
            docker-compose build --no-cache
            cd - > /dev/null
        fi
    done
    
    print_status "All projects rebuilt!"
}

# Main script
main() {
    # Check if Docker is installed
    check_docker
    
    # If arguments provided, execute directly
    if [ $# -gt 0 ]; then
        case $1 in
            deploy-all)
                deploy_all
                ;;
            stop-all)
                stop_all
                ;;
            clean-all)
                clean_all
                ;;
            status)
                show_status
                ;;
            *)
                print_error "Unknown command: $1"
                echo "Usage: $0 [deploy-all|stop-all|clean-all|status]"
                exit 1
                ;;
        esac
        exit 0
    fi
    
    # Interactive mode
    while true; do
        show_menu
        read -p "Enter your choice: " choice
        
        case $choice in
            1)
                deploy_all
                ;;
            2)
                list_projects
                read -p "Enter project number: " proj_num
                proj_dir=$(get_project_dir $proj_num)
                if [ -n "$proj_dir" ]; then
                    deploy_project "$proj_dir"
                else
                    print_error "Invalid project number"
                fi
                ;;
            3)
                stop_all
                ;;
            4)
                list_projects
                read -p "Enter project number: " proj_num
                proj_dir=$(get_project_dir $proj_num)
                if [ -n "$proj_dir" ]; then
                    stop_project "$proj_dir"
                else
                    print_error "Invalid project number"
                fi
                ;;
            5)
                clean_all
                ;;
            6)
                list_projects
                read -p "Enter project number: " proj_num
                proj_dir=$(get_project_dir $proj_num)
                if [ -n "$proj_dir" ]; then
                    clean_project "$proj_dir"
                else
                    print_error "Invalid project number"
                fi
                ;;
            7)
                show_status
                ;;
            8)
                list_projects
                read -p "Enter project number: " proj_num
                proj_dir=$(get_project_dir $proj_num)
                if [ -n "$proj_dir" ]; then
                    show_logs "$proj_dir"
                else
                    print_error "Invalid project number"
                fi
                ;;
            9)
                rebuild_all
                ;;
            0)
                print_status "Exiting..."
                exit 0
                ;;
            *)
                print_error "Invalid choice. Please try again."
                ;;
        esac
        
        read -p "Press Enter to continue..."
    done
}

# Run main function
main "$@"
