# 🚀 Installation Scripts for Ubuntu

This folder contains automated installation scripts for all 10 project questions. Each script installs all necessary dependencies and configurations for its respective project.

## 📋 Quick Start

### Option 1: Install for Specific Question
```bash
cd installation-scripts
chmod +x install-question[X]-*.sh
./install-question[X]-*.sh
```

### Option 2: Use Master Installer (Recommended)
```bash
cd installation-scripts
chmod +x install-all.sh
./install-all.sh
```
Then select your question number from the menu.

---

## 📦 Available Scripts

| Script | Project | What It Installs |
|--------|---------|------------------|
| `install-question1-nodejs.sh` | Node.js App | Node.js 18, npm, MongoDB, PM2, Nginx |
| `install-question2-php.sh` | PHP App | Apache, PHP 8.1, PostgreSQL |
| `install-question3-django.sh` | Django App | Python 3, Django, PostgreSQL, Gunicorn |
| `install-question4-ruby.sh` | Ruby on Rails | Ruby 3.1, Rails 7.1, PostgreSQL |
| `install-question5-docker.sh` | Docker App | Docker Engine, Docker Compose |
| `install-question6-flask.sh` | Flask App | Python 3, Flask, PostgreSQL |
| `install-question7-java.sh` | Java Spring Boot | Java 17, Maven, PostgreSQL |
| `install-question8-sinatra.sh` | Ruby Sinatra | Ruby 3.1, Sinatra, MongoDB |
| `install-question9-php-mongo.sh` | PHP MongoDB | Apache, PHP 8.1, MongoDB, Composer |
| `install-question10-django-blog.sh` | Django Blog | Python 3, Django, PostgreSQL, Pillow |
| `install-all.sh` | Master Installer | Interactive menu for all scripts |

---

## 🎯 What Each Script Does

Each installation script performs the following:

1. ✅ Updates system packages
2. ✅ Installs required programming language/runtime
3. ✅ Installs database (PostgreSQL or MongoDB)
4. ✅ Installs web server (Apache, Nginx, etc.)
5. ✅ Creates project directory
6. ✅ Sets up database with credentials
7. ✅ Creates environment template files
8. ✅ Configures firewall rules
9. ✅ Displays next steps and important information

---

## 📝 Detailed Instructions

### Question 1 - Node.js Application
```bash
chmod +x install-question1-nodejs.sh
./install-question1-nodejs.sh
```
**Installs:** Node.js 18, MongoDB, PM2, Nginx  
**Directory:** `/home/student/docker_app_lab1`  
**Port:** 3000

### Question 2 - PHP Application
```bash
chmod +x install-question2-php.sh
./install-question2-php.sh
```
**Installs:** Apache, PHP 8.1, PostgreSQL  
**Directory:** `/home/student/php_app_lab2`  
**Port:** 80  
**Database:** productdb (user: phpuser, pass: phppass123)

### Question 3 - Django Application
```bash
chmod +x install-question3-django.sh
./install-question3-django.sh
```
**Installs:** Python 3, Django, PostgreSQL, Gunicorn  
**Directory:** `/home/student/python_lab3`  
**Port:** 8000  
**Database:** taskdb (user: djangouser, pass: django123)

### Question 4 - Ruby on Rails
```bash
chmod +x install-question4-ruby.sh
./install-question4-ruby.sh
```
**Installs:** Ruby 3.1, Rails 7.1, PostgreSQL  
**Directory:** `/home/student/ruby_lab5`  
**Port:** 3000  
**Database:** blog_development (user: railsuser, pass: rails123)

### Question 5 - Docker Application
```bash
chmod +x install-question5-docker.sh
./install-question5-docker.sh
```
**Installs:** Docker Engine, Docker Compose  
**Directory:** `/home/student/docker_lab6`  
**Port:** 8000  
**Note:** Log out and back in after installation for docker group

### Question 6 - Flask Application
```bash
chmod +x install-question6-flask.sh
./install-question6-flask.sh
```
**Installs:** Python 3, Flask, PostgreSQL  
**Directory:** `/home/student/python_lab13`  
**Port:** 5000  
**Database:** todoapp (user: flaskuser, pass: flask123)

### Question 7 - Java Spring Boot
```bash
chmod +x install-question7-java.sh
./install-question7-java.sh
```
**Installs:** Java 17, Maven, PostgreSQL  
**Directory:** `/home/student/java_lab14`  
**Port:** 8080  
**Database:** employeedb (user: javauser, pass: java123)

### Question 8 - Ruby Sinatra
```bash
chmod +x install-question8-sinatra.sh
./install-question8-sinatra.sh
```
**Installs:** Ruby 3.1, Sinatra, MongoDB  
**Directory:** `/home/student/ruby_lab15`  
**Port:** 4567

### Question 9 - PHP MongoDB
```bash
chmod +x install-question9-php-mongo.sh
./install-question9-php-mongo.sh
```
**Installs:** Apache, PHP 8.1, MongoDB, Composer  
**Directory:** `/home/student/php_lab17`  
**Port:** 80

### Question 10 - Django Blog
```bash
chmod +x install-question10-django-blog.sh
./install-question10-django-blog.sh
```
**Installs:** Python 3, Django, PostgreSQL, Pillow  
**Directory:** `/home/student/python_lab18`  
**Port:** 8000  
**Database:** blogdb (user: bloguser, pass: blog123)

---

## 🔧 After Installation

After running the installation script for your question:

1. **Copy your project files** to the created directory
2. **Configure environment** (.env file)
3. **Install project-specific dependencies**
4. **Run the application**

### Example Workflow:
```bash
# 1. Run installation script
./install-question3-django.sh

# 2. Go to project directory
cd /home/student/python_lab3

# 3. Copy your project files
cp -r /path/to/your/project/* .

# 4. Activate virtual environment (for Python projects)
source venv/bin/activate

# 5. Install requirements
pip install -r requirements.txt

# 6. Configure .env
cp .env.example .env
nano .env  # Edit with your settings

# 7. Run migrations (for Django)
python manage.py migrate

# 8. Run the application
python manage.py runserver 0.0.0.0:8000
```

---

## 🛠️ Troubleshooting

### Script Permission Denied
```bash
chmod +x *.sh
```

### Check if Service is Running
```bash
# PostgreSQL
sudo systemctl status postgresql

# MongoDB
sudo systemctl status mongod

# Apache
sudo systemctl status apache2

# Nginx
sudo systemctl status nginx
```

### View Logs
```bash
# Apache logs
sudo tail -f /var/log/apache2/error.log

# Nginx logs
sudo tail -f /var/log/nginx/error.log

# PostgreSQL logs
sudo tail -f /var/log/postgresql/postgresql-*.log
```

### Restart Services
```bash
sudo systemctl restart postgresql
sudo systemctl restart mongod
sudo systemctl restart apache2
sudo systemctl restart nginx
```

---

## 📌 Important Notes

1. **Run as normal user** (not root) - scripts use sudo when needed
2. **Internet connection required** - scripts download packages
3. **Disk space** - ensure at least 5GB free space
4. **Installation time** - Each script takes 5-15 minutes
5. **Log out after Docker install** - for group permissions
6. **Ruby installations** - May take 10-20 minutes (compiling Ruby)

---

## 🎓 For Exam Day

### Quick Installation Checklist:
- [ ] Boot Ubuntu VM/machine
- [ ] Connect to internet
- [ ] Copy installation-scripts folder
- [ ] Run: `chmod +x install-all.sh`
- [ ] Run: `./install-all.sh`
- [ ] Select your assigned question number
- [ ] Wait for installation to complete
- [ ] Copy your project files
- [ ] Configure .env file
- [ ] Run the application
- [ ] Test all CRUD operations
- [ ] Take screenshots

### Time Estimates:
- Installation: 10-15 minutes
- Project setup: 5 minutes
- Testing: 5 minutes
- **Total: ~25 minutes per project**

---

## 📞 Support

If you encounter issues during installation:

1. Check the error message carefully
2. Ensure internet connectivity
3. Verify system requirements (Ubuntu 20.04+)
4. Check disk space: `df -h`
5. Review script output for specific errors
6. Try running specific commands manually

---

## ✅ Verification

After installation, verify everything works:

```bash
# For Node.js
node --version
npm --version

# For PHP
php --version

# For Python
python3 --version
pip3 --version

# For Ruby
ruby --version
bundle --version

# For Java
java --version
mvn --version

# For Docker
docker --version
docker-compose --version
```

---

**Last Updated:** November 13, 2025  
**Compatible with:** Ubuntu 20.04 LTS, Ubuntu 22.04 LTS  
**Total Scripts:** 11 (10 projects + 1 master installer)
