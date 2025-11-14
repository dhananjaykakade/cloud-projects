#!/bin/bash

################################################################################
# Master Installation Script - Install All Project Dependencies
# This script allows you to install dependencies for one or all projects
################################################################################

set -e

echo "=========================================="
echo "Cloud Migration Project - Master Installer"
echo "=========================================="
echo ""
echo "This script will help you install dependencies for your projects."
echo ""
echo "Available Projects:"
echo "  1. Question 1  - Node.js Application"
echo "  2. Question 2  - PHP Application"
echo "  3. Question 3  - Django Application"
echo "  4. Question 4  - Ruby on Rails Application"
echo "  5. Question 5  - Docker Application"
echo "  6. Question 6  - Flask Application"
echo "  7. Question 7  - Java Spring Boot Application"
echo "  8. Question 8  - Ruby Sinatra Application"
echo "  9. Question 9  - PHP MongoDB Application"
echo " 10. Question 10 - Django Blog Application"
echo " 11. Install ALL dependencies (takes a while!)"
echo "  0. Exit"
echo ""
read -p "Enter your choice (0-11): " choice

case $choice in
    1)
        echo "Installing Node.js Application dependencies..."
        bash $(dirname "$0")/install-question1-nodejs.sh
        ;;
    2)
        echo "Installing PHP Application dependencies..."
        bash $(dirname "$0")/install-question2-php.sh
        ;;
    3)
        echo "Installing Django Application dependencies..."
        bash $(dirname "$0")/install-question3-django.sh
        ;;
    4)
        echo "Installing Ruby on Rails dependencies..."
        bash $(dirname "$0")/install-question4-ruby.sh
        ;;
    5)
        echo "Installing Docker dependencies..."
        bash $(dirname "$0")/install-question5-docker.sh
        ;;
    6)
        echo "Installing Flask Application dependencies..."
        bash $(dirname "$0")/install-question6-flask.sh
        ;;
    7)
        echo "Installing Java Spring Boot dependencies..."
        bash $(dirname "$0")/install-question7-java.sh
        ;;
    8)
        echo "Installing Ruby Sinatra dependencies..."
        bash $(dirname "$0")/install-question8-sinatra.sh
        ;;
    9)
        echo "Installing PHP MongoDB dependencies..."
        bash $(dirname "$0")/install-question9-php-mongo.sh
        ;;
    10)
        echo "Installing Django Blog dependencies..."
        bash $(dirname "$0")/install-question10-django-blog.sh
        ;;
    11)
        echo ""
        echo "=========================================="
        echo "WARNING: This will install ALL dependencies"
        echo "This may take 30-60 minutes depending on your system"
        echo "=========================================="
        read -p "Are you sure you want to continue? (yes/no): " confirm
        if [ "$confirm" = "yes" ]; then
            echo ""
            echo "Installing ALL project dependencies..."
            for i in {1..10}; do
                echo ""
                echo "=========================================="
                echo "Installing Question $i dependencies..."
                echo "=========================================="
                case $i in
                    1) bash $(dirname "$0")/install-question1-nodejs.sh ;;
                    2) bash $(dirname "$0")/install-question2-php.sh ;;
                    3) bash $(dirname "$0")/install-question3-django.sh ;;
                    4) bash $(dirname "$0")/install-question4-ruby.sh ;;
                    5) bash $(dirname "$0")/install-question5-docker.sh ;;
                    6) bash $(dirname "$0")/install-question6-flask.sh ;;
                    7) bash $(dirname "$0")/install-question7-java.sh ;;
                    8) bash $(dirname "$0")/install-question8-sinatra.sh ;;
                    9) bash $(dirname "$0")/install-question9-php-mongo.sh ;;
                    10) bash $(dirname "$0")/install-question10-django-blog.sh ;;
                esac
            done
            echo ""
            echo "=========================================="
            echo "ALL INSTALLATIONS COMPLETE!"
            echo "=========================================="
        else
            echo "Installation cancelled."
        fi
        ;;
    0)
        echo "Exiting..."
        exit 0
        ;;
    *)
        echo "Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "=========================================="
echo "Installation script completed!"
echo "=========================================="
