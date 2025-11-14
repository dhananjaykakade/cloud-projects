# 📚 Complete Cloud Migration Project Suite


-IAM username: 2401081
-Password: jZudHt#6!NjFZ4'9qr2)

## Overview
This repository contains **10 complete CRUD applications** for cloud migration practice, each with:
- ✅ Full CRUD operations (Create, Read, Update, Delete)
- ✅ Database integration (PostgreSQL/MongoDB with environment variables)
- ✅ Frontend user interface
- ✅ **Docker & Docker Compose support** (NEW!)
- ✅ **Automated Ubuntu installation scripts** (NEW!)
- ✅ Deployment scripts for Windows and Linux
- ✅ Comprehensive README with manual setup instructions
- ✅ Web server configuration (Nginx/Apache)

## 🚀 NEW: Quick Ubuntu Installation

For your exam on Ubuntu machines, we've created **automated installation scripts** that set up everything in minutes!

### Quick Start for Ubuntu Exam:
```bash
cd installation-scripts
chmod +x install-all.sh
./install-all.sh
# Select your question number and wait!
```

👉 **See [installation-scripts/EXAM-DAY-GUIDE.md](installation-scripts/EXAM-DAY-GUIDE.md) for complete exam day instructions!**

---

## 📦 Project List

### ✅ Question 1: Node.js Application (COMPLETED)
**Location**: `Question1_NodeJS/`
- **Stack**: Node.js, Express, MongoDB
- **Features**: Product management system with real-time updates
- **Web Server**: Nginx
- **Deployment**: PM2 process manager
- **Files**: 
  - `server.js` - Express API server
  - `public/index.html` - Frontend interface
  - `deploy-windows.bat` & `deploy-linux.sh` - Deployment scripts
  - `README.md` - Complete documentation

### ✅ Question 2: PHP Application (COMPLETED)
**Location**: `Question2_PHP/`
- **Stack**: PHP, PostgreSQL
- **Features**: Product inventory management
- **Web Server**: Apache
- **API**: RESTful PHP endpoints
- **Files**:
  - `index.php` - Main application
  - `api.php` - REST API
  - `config.php` - Database configuration
  - `deploy-windows.bat` & `deploy-linux.sh` - Deployment scripts
  - `README.md` - Complete documentation

### ✅ Question 3: Django Application (COMPLETED)
**Location**: `Question3_Django/`
- **Stack**: Python Django, PostgreSQL
- **Features**: Task management system with priorities
- **Web Server**: Gunicorn + Nginx
- **Admin Panel**: Django admin interface
- **Files**:
  - `manage.py` - Django management
  - `tasks/` - Main Django app
  - `templates/` - HTML templates
  - `deploy-windows.bat` & `deploy-linux.sh` - Deployment scripts

### Question 4: Ruby on Rails Application
**Location**: `Question4_Ruby/`
- **Stack**: Ruby on Rails, PostgreSQL
- **Features**: Blog post management
- **Deployment Path**: 
  - Windows: `C:\ruby_lab5`
  - Linux: `/home/student/ruby_lab5/`

### Question 5: Python Docker Application
**Location**: `Question5_Python_Docker/`
- **Stack**: Python FastAPI, MongoDB, Docker
- **Features**: Containerized microservice
- **Deployment Path**:
  - Windows: `C:\docker_lab6`
  - Linux: `/home/student/docker_lab6/`

### Question 6: Flask Todo Application
**Location**: `Question6_Flask/`
- **Stack**: Python Flask, PostgreSQL
- **Features**: Simple todo list manager
- **Deployment Path**:
  - Windows: `C:\python_lab13`
  - Linux: `/home/student/python_lab13/`

### Question 7: Java Maven Application
**Location**: `Question7_Java/`
- **Stack**: Java Spring Boot, PostgreSQL, Maven
- **Features**: Employee management system
- **Deployment Path**:
  - Windows: `C:\java_lab14`
  - Linux: `/home/student/java_lab14/`

### Question 8: Ruby Sinatra Microservice
**Location**: `Question8_Ruby_Sinatra/`
- **Stack**: Ruby Sinatra, MongoDB
- **Features**: Lightweight API microservice
- **Deployment Path**:
  - Windows: `C:\ruby_lab15`
  - Linux: `/home/student/ruby_lab15/`

### Question 9: PHP Form Application
**Location**: `Question9_PHP_Form/`
- **Stack**: PHP, MongoDB
- **Features**: Form submission and data management
- **Deployment Path**:
  - Windows: `C:\php_lab17`
  - Linux: `/home/student/php_lab17/`

### Question 10: Django Blog Application
**Location**: `Question10_Django_Blog/`
- **Stack**: Python Django, PostgreSQL
- **Features**: Full-featured blog with comments
- **Deployment Path**:
  - Windows: `C:\python_lab18`
  - Linux: `/home/student/python_lab18/`

---

## 🚀 Quick Start Guide

### For Each Project:

#### Windows Deployment:
```cmd
cd Question[X]_[Name]
deploy-windows.bat
```

#### Linux Deployment:
```bash
cd Question[X]_[Name]
chmod +x deploy-linux.sh
./deploy-linux.sh
```

---

## 📋 Common Prerequisites

### Windows:
- Node.js (for Node.js projects)
- Python 3.8+ (for Python projects)
- PHP 7.4+ (for PHP projects)
- Ruby 3.0+ (for Ruby projects)
- Java 11+ & Maven (for Java projects)
- PostgreSQL or MongoDB
- XAMPP (optional, for PHP)

### Linux (Ubuntu/Debian):
All dependencies are automatically installed by deployment scripts.

---

## 🗂️ Project Structure (Common)

```
QuestionX_Name/
├── src/                    # Source code
├── public/                 # Static files (if applicable)
├── templates/              # HTML templates (if applicable)
├── config.php/.env        # Configuration
├── README.md              # Project documentation
├── deploy-windows.bat     # Windows deployment
├── deploy-linux.sh        # Linux deployment
├── .env.example           # Environment template
└── requirements.txt/      # Dependencies
    package.json/
    pom.xml/
    Gemfile
```

---

## 🔧 Database Configuration

All projects use environment variables for database configuration:

### PostgreSQL Example (.env):
```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=appdb
DB_USER=postgres
DB_PASSWORD=your_password
```

### MongoDB Example (.env):
```env
MONGODB_URI=mongodb://localhost:27017/appdb
```

---

## 📸 Documentation Requirements

For each project, capture screenshots of:
1. ✅ Installation/setup process
2. ✅ Application running (browser + terminal)
3. ✅ Database connection success
4. ✅ CREATE operation
5. ✅ READ operation (list view)
6. ✅ UPDATE operation
7. ✅ DELETE operation
8. ✅ Both Windows and Linux environments

---

## 🔄 Migration Process (Windows → Linux)

### Step 1: Package on Windows
```cmd
cd C:\[project_directory]
tar -czf project.tar.gz *
```

### Step 2: Transfer Files
- Use SCP, USB drive, or VirtualBox shared folder
```bash
scp project.tar.gz user@linux-vm:~/
```

### Step 3: Deploy on Linux
```bash
mkdir -p /home/student/[project_directory]
cd /home/student/[project_directory]
tar -xzf ~/project.tar.gz
chmod +x deploy-linux.sh
./deploy-linux.sh
```

---

## 🌐 Default Ports

| Project | Port | Access URL |
|---------|------|------------|
| Node.js | 3000 | http://localhost:3000 |
| PHP | 80 | http://localhost |
| Django | 8000 | http://localhost:8000 |
| Flask | 5000 | http://localhost:5000 |
| Java Spring | 8080 | http://localhost:8080 |
| Ruby Rails | 3000 | http://localhost:3000 |
| Sinatra | 4567 | http://localhost:4567 |

---

## 🛠️ Troubleshooting

### Common Issues:

**Port Already in Use:**
```bash
# Linux
sudo lsof -ti:PORT | xargs kill -9

# Windows
netstat -ano | findstr :PORT
taskkill /PID [PID] /F
```

**Database Connection Failed:**
1. Check if database server is running
2. Verify credentials in `.env` file
3. Ensure database exists
4. Check firewall settings

**Permission Denied (Linux):**
```bash
chmod +x deploy-linux.sh
sudo chown -R $USER:$USER /path/to/project
```

---

## 📚 Learning Objectives

By completing these projects, you will learn:
- ✅ Full-stack application development
- ✅ Database design and integration
- ✅ RESTful API development
- ✅ Environment configuration management
- ✅ Web server configuration (Nginx/Apache)
- ✅ Cross-platform deployment
- ✅ Application migration strategies
- ✅ Version control and documentation

---

## 🎯 Submission Checklist

For each assigned question:
- [ ] Application runs successfully on Windows
- [ ] Application runs successfully on Linux (VirtualBox)
- [ ] All CRUD operations working
- [ ] Screenshots captured for all steps
- [ ] Screenshots uploaded to Google Doc
- [ ] Database properly configured
- [ ] Documentation reviewed
- [ ] Demonstrated to examiner

---

## 📞 Support

If you encounter issues:
1. Check the project-specific README.md
2. Review error logs (check terminal output)
3. Verify all prerequisites are installed
4. Ensure database is running and accessible
5. Check firewall and port settings

---

## 📄 License

These projects are created for educational purposes as part of the Cloud Application Migration course.

---

## 👥 Contributors

Student Projects - Application Deployment & Migration Lab

---

**Last Updated**: November 2025

**Version**: 1.0.0

---

## 🎓 Additional Resources

- [Node.js Documentation](https://nodejs.org/docs/)
- [PHP Manual](https://www.php.net/manual/)
- [Django Documentation](https://docs.djangoproject.com/)
- [Flask Documentation](https://flask.palletsprojects.com/)
- [Spring Boot Guide](https://spring.io/guides)
- [Ruby on Rails Guides](https://guides.rubyonrails.org/)
- [PostgreSQL Manual](https://www.postgresql.org/docs/)
- [MongoDB Manual](https://docs.mongodb.com/)
- [Docker Documentation](https://docs.docker.com/)
- [Nginx Documentation](https://nginx.org/en/docs/)

---

**Note**: Each project folder contains its own detailed README with specific setup instructions. Always refer to the project-specific documentation for detailed guidance.
