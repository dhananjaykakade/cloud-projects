# 🎯 EXAM DAY QUICK REFERENCE - Ubuntu Installation

## ⚡ Super Fast Setup (5 Minutes)

### Step 1: Copy Scripts to Ubuntu
```bash
# Create directory and navigate to it
mkdir -p ~/cloud-projects
cd ~/cloud-projects

# Copy the installation-scripts folder here
# (via USB, download, or shared folder)
```

### Step 2: Run Master Installer
```bash
cd installation-scripts
chmod +x install-all.sh
./install-all.sh
```

### Step 3: Select Your Question
When prompted, enter your assigned question number (1-10).

---

## 📋 Individual Question Quick Commands

### Question 1 - Node.js (Port: 3000)
```bash
cd installation-scripts
chmod +x install-question1-nodejs.sh
./install-question1-nodejs.sh
```

### Question 2 - PHP (Port: 80)
```bash
cd installation-scripts
chmod +x install-question2-php.sh
./install-question2-php.sh
```

### Question 3 - Django (Port: 8000)
```bash
cd installation-scripts
chmod +x install-question3-django.sh
./install-question3-django.sh
```

### Question 4 - Ruby on Rails (Port: 3000)
```bash
cd installation-scripts
chmod +x install-question4-ruby.sh
./install-question4-ruby.sh
```

### Question 5 - Docker (Port: 8000)
```bash
cd installation-scripts
chmod +x install-question5-docker.sh
./install-question5-docker.sh
# LOG OUT AND BACK IN after installation!
```

### Question 6 - Flask (Port: 5000)
```bash
cd installation-scripts
chmod +x install-question6-flask.sh
./install-question6-flask.sh
```

### Question 7 - Java Spring Boot (Port: 8080)
```bash
cd installation-scripts
chmod +x install-question7-java.sh
./install-question7-java.sh
```

### Question 8 - Ruby Sinatra (Port: 4567)
```bash
cd installation-scripts
chmod +x install-question8-sinatra.sh
./install-question8-sinatra.sh
```

### Question 9 - PHP MongoDB (Port: 80)
```bash
cd installation-scripts
chmod +x install-question9-php-mongo.sh
./install-question9-php-mongo.sh
```

### Question 10 - Django Blog (Port: 8000)
```bash
cd installation-scripts
chmod +x install-question10-django-blog.sh
./install-question10-django-blog.sh
```

---

## 🚀 After Installation - Deploy Your App

### For Python Projects (Questions 3, 6, 10)
```bash
cd /home/student/[project_directory]
source venv/bin/activate
cp -r /path/to/your/project/* .
cp .env.example .env
nano .env  # Configure database
pip install -r requirements.txt
python manage.py migrate  # Django only
python manage.py runserver 0.0.0.0:8000  # Django
# OR
python app.py  # Flask
```

### For PHP Projects (Questions 2, 9)
```bash
cd /home/student/[project_directory]
cp -r /path/to/your/project/* .
cp .env.example .env
nano .env  # Configure database
sudo systemctl restart apache2
# Access: http://localhost
```

### For Node.js (Question 1)
```bash
cd /home/student/docker_app_lab1
cp -r /path/to/your/project/* .
cp .env.example .env
nano .env  # Configure MongoDB
npm install
npm start
# OR
pm2 start server.js
```

### For Ruby Projects (Questions 4, 8)
```bash
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
cd /home/student/[project_directory]
cp -r /path/to/your/project/* .
cp .env.example .env
nano .env  # Configure database
bundle install
rails server -b 0.0.0.0  # Rails (Q4)
# OR
ruby app.rb  # Sinatra (Q8)
```

### For Java (Question 7)
```bash
cd /home/student/java_lab14
cp -r /path/to/your/project/* .
cp .env.example .env
nano .env  # Configure database
mvn clean install
mvn spring-boot:run
# Access: http://localhost:8080
```

### For Docker (Question 5)
```bash
cd /home/student/docker_lab6
cp -r /path/to/your/project/* .
docker-compose up -d
docker-compose ps
docker-compose logs -f
```

---

## ✅ Quick Verification Commands

### Check Services Status
```bash
# PostgreSQL
sudo systemctl status postgresql

# MongoDB
sudo systemctl status mongod

# Apache
sudo systemctl status apache2

# Nginx
sudo systemctl status nginx

# Docker
sudo systemctl status docker
```

### Check Installed Versions
```bash
node --version
python3 --version
php --version
ruby --version
java --version
docker --version
```

### Test Database Connections
```bash
# PostgreSQL
sudo -u postgres psql -l

# MongoDB
mongosh
# then: show dbs
```

---

## 🔥 Common Issues - Quick Fixes

### Port Already in Use
```bash
# Find process using port
sudo lsof -i :PORT_NUMBER
# Kill process
sudo kill -9 PID
```

### Service Not Starting
```bash
# Restart service
sudo systemctl restart SERVICE_NAME
# Check logs
sudo journalctl -u SERVICE_NAME -n 50
```

### Permission Denied
```bash
# Fix ownership
sudo chown -R $USER:$USER /home/student/[project_dir]
# Fix permissions
chmod +x script.sh
```

### Python venv Not Working
```bash
cd /home/student/[project_dir]
python3 -m venv venv
source venv/bin/activate
```

### Ruby rbenv Not Found
```bash
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init -)"
```

### Docker Permission Denied
```bash
# Add user to docker group
sudo usermod -aG docker $USER
# Log out and back in, or:
newgrp docker
```

---

## 📸 Screenshot Checklist

Take screenshots of:
- [ ] Installation script running
- [ ] Installation complete message
- [ ] Service status commands
- [ ] Application running in browser
- [ ] Terminal showing server running
- [ ] CREATE operation (adding data)
- [ ] READ operation (viewing data)
- [ ] UPDATE operation (editing data)
- [ ] DELETE operation (removing data)
- [ ] Database connection success

---

## ⏱️ Time Management

| Task | Time | Total |
|------|------|-------|
| Boot Ubuntu & Setup | 2 min | 2 min |
| Run Installation Script | 10 min | 12 min |
| Copy Project Files | 2 min | 14 min |
| Configure .env | 2 min | 16 min |
| Install Dependencies | 3 min | 19 min |
| Run Application | 1 min | 20 min |
| Test CRUD Operations | 5 min | 25 min |
| Take Screenshots | 5 min | 30 min |

**Total: ~30 minutes per project**

---

## 🎯 Exam Day Workflow

1. **Arrive Early** - Boot your system
2. **Check Internet** - Ensure connectivity
3. **Copy Scripts** - Get installation-scripts folder
4. **Run Installer** - For your assigned question
5. **Wait Patiently** - Let it complete
6. **Copy Project** - Move your code to project directory
7. **Configure** - Edit .env file
8. **Install Deps** - Run npm/pip/bundle/mvn install
9. **Run App** - Start the server
10. **Test** - Verify all CRUD operations
11. **Screenshot** - Document everything
12. **Demonstrate** - Show to examiner

---

## 📞 Emergency Commands

### Restart Everything
```bash
sudo systemctl restart postgresql
sudo systemctl restart mongod
sudo systemctl restart apache2
sudo systemctl restart nginx
sudo systemctl restart docker
```

### Check All Ports
```bash
sudo netstat -tulpn | grep LISTEN
```

### View All Logs
```bash
# Apache
sudo tail -f /var/log/apache2/error.log

# Nginx
sudo tail -f /var/log/nginx/error.log

# PostgreSQL
sudo tail -f /var/log/postgresql/postgresql-*.log

# MongoDB
sudo tail -f /var/log/mongodb/mongod.log

# System
sudo journalctl -f
```

---

## 💡 Pro Tips

1. **Read script output** - It shows database credentials
2. **Save credentials** - Write down DB passwords
3. **Test services first** - Before deploying app
4. **Use tab completion** - Faster typing
5. **Keep terminal open** - Don't close during installation
6. **Screenshot errors** - If something fails
7. **Ask examiner** - If stuck for >5 minutes

---

**Good Luck! 🍀**
