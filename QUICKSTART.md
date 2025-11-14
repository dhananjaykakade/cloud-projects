# 🚀 Quick Start Guide - Cloud Migration Projects

## Choose Your Question

Each student completes ONE question. Choose from:

1. **Node.js Application** - Modern JavaScript backend
2. **PHP Application** - Traditional web development
3. **Django Application** - Python web framework
4. **Ruby on Rails** - Full-stack Ruby framework
5. **Python Docker** - Containerized microservice
6. **Flask Todo App** - Lightweight Python web app
7. **Java Maven App** - Enterprise Java application
8. **Ruby Sinatra** - Minimalist Ruby framework
9. **PHP Form App** - Classic PHP forms
10. **Django Blog** - Content management system

---

## ⚡ Super Quick Start

### Windows (3 steps):
```cmd
1. cd Question[X]_[Name]
2. deploy-windows.bat
3. Open browser to http://localhost:[PORT]
```

### Linux (3 steps):
```bash
1. cd Question[X]_[Name]
2. chmod +x deploy-linux.sh && ./deploy-linux.sh
3. Open browser to http://localhost:[PORT]
```

---

## 📦 What You Get

Each project includes:
- ✅ **Complete source code** - Ready to run
- ✅ **Database integration** - PostgreSQL or MongoDB
- ✅ **Web interface** - Beautiful, responsive UI
- ✅ **CRUD operations** - Create, Read, Update, Delete
- ✅ **Automated deployment** - One-click setup scripts
- ✅ **Documentation** - Step-by-step guides
- ✅ **Environment config** - Easy customization

---

## 🎯 Your Tasks

### Step 1: Setup on Windows
1. Open Command Prompt as Administrator
2. Navigate to your project folder
3. Run `deploy-windows.bat`
4. Take screenshots
5. Demo to examiner

### Step 2: Migrate to Linux
1. Copy project to Linux VM
2. Run `deploy-linux.sh`
3. Take screenshots
4. Demo to examiner

### Step 3: Document Everything
1. Upload all screenshots to Google Doc
2. Include both Windows and Linux
3. Show all CRUD operations
4. Submit to examiner

---

## 🖼️ Screenshots Needed

For BOTH Windows and Linux:

1. **Installation** - Terminal showing setup process
2. **Running App** - Browser with application URL
3. **Database** - Connection success message
4. **CREATE** - Adding new item
5. **READ** - Viewing list of items
6. **UPDATE** - Editing an item
7. **DELETE** - Removing an item
8. **Final** - Working application overview

**Total: 16 screenshots minimum (8 per OS)**

---

## 💻 Installation Requirements

### Windows:
- Choose based on your project:
  - **Node.js projects**: Install Node.js from nodejs.org
  - **Python projects**: Install Python from python.org
  - **PHP projects**: Install XAMPP from apachefriends.org
  - **Ruby projects**: Install Ruby from rubyinstaller.org
  - **Java projects**: Install JDK + Maven
- **Database**: PostgreSQL or MongoDB
- **Optional**: Git for version control

### Linux (Ubuntu/Debian):
- Nothing! Scripts install everything automatically
- Just need: `sudo` access

---

## 🔑 Default Credentials

### PostgreSQL:
```
Host: localhost
Port: 5432
Database: [appname]
User: postgres
Password: postgres
```

### MongoDB:
```
URI: mongodb://localhost:27017/[appname]
```

*(Change in `.env` file if needed)*

---

## 🌐 Default URLs

| Project | Windows Path | Linux Path | URL |
|---------|-------------|------------|-----|
| Q1 Node | C:\docker_app_lab1 | /home/student/docker_app_lab1 | :3000 |
| Q2 PHP | C:\php_app_lab2 | /home/student/php_app_lab2 | :80 |
| Q3 Django | C:\python_lab3 | /home/student/python_lab3 | :8000 |
| Q4 Ruby | C:\ruby_lab5 | /home/student/ruby_lab5 | :3000 |
| Q5 Docker | C:\docker_lab6 | /home/student/docker_lab6 | :8000 |
| Q6 Flask | C:\python_lab13 | /home/student/python_lab13 | :5000 |
| Q7 Java | C:\java_lab14 | /home/student/java_lab14 | :8080 |
| Q8 Sinatra | C:\ruby_lab15 | /home/student/ruby_lab15 | :4567 |
| Q9 PHP Form | C:\php_lab17 | /home/student/php_lab17 | :80 |
| Q10 Django Blog | C:\python_lab18 | /home/student/python_lab18 | :8000 |

---

## 🐛 Common Issues & Fixes

### Issue: "Port already in use"
```bash
# Find and kill process using port
netstat -ano | findstr :[PORT]  # Windows
sudo lsof -ti:[PORT] | xargs kill -9  # Linux
```

### Issue: "Database connection failed"
1. Check if database server is running
2. Verify credentials in `.env` file
3. Create database manually if needed

### Issue: "Module not found"
```bash
npm install  # Node.js
pip install -r requirements.txt  # Python
composer install  # PHP
bundle install  # Ruby
mvn install  # Java
```

### Issue: "Permission denied" (Linux)
```bash
chmod +x deploy-linux.sh
sudo chown -R $USER:$USER .
```

---

## 📝 Exam Day Checklist

Before the exam:
- [ ] Project runs on Windows
- [ ] Project runs on Linux VM
- [ ] All CRUD operations work
- [ ] Screenshots are clear and labeled
- [ ] Google Doc is organized
- [ ] Tested migration process
- [ ] Know how to start/stop services
- [ ] Database is populated with sample data

During the exam:
- [ ] Open project on Windows
- [ ] Demonstrate all features
- [ ] Show migration process
- [ ] Open project on Linux
- [ ] Demonstrate all features again
- [ ] Show screenshots to examiner
- [ ] Answer any questions

---

## 🎓 Tips for Success

1. **Practice the migration** several times before exam
2. **Keep screenshots organized** by date and OS
3. **Test all CRUD operations** thoroughly
4. **Read the README** for your specific project
5. **Have backup plan** if something fails
6. **Document any customizations** you make
7. **Keep .env files** with correct credentials
8. **Test in clean VirtualBox VM** before exam

---

## 📞 Quick Reference Commands

### Start Services:

**Node.js:**
```bash
npm start  # or: node server.js
```

**PHP:**
```bash
php -S localhost:8000  # Built-in server
# or start Apache/XAMPP
```

**Python (Django/Flask):**
```bash
python manage.py runserver  # Django
python app.py  # Flask
```

**Ruby:**
```bash
rails server  # Rails
ruby app.rb  # Sinatra
```

**Java:**
```bash
mvn spring-boot:run
```

### Check Status:

```bash
# Database
systemctl status postgresql  # PostgreSQL
systemctl status mongod  # MongoDB

# Web Server
systemctl status apache2  # Apache
systemctl status nginx  # Nginx
```

---

## 🎯 Grading Criteria (Typical)

- **Windows Deployment (25%)** - App runs correctly
- **Linux Deployment (25%)** - App runs correctly
- **Migration Process (20%)** - Smooth transition
- **CRUD Operations (20%)** - All features work
- **Documentation (10%)** - Screenshots quality

**Total: 100%**

---

## 📚 Additional Help

- Check project-specific `README.md` in each folder
- Review `deploy-windows.bat` to understand setup
- Read `deploy-linux.sh` for Linux-specific steps
- Test in development before migration
- Ask examiner if you're unsure

---

## ✅ Final Checklist

Before submitting:
- [ ] Application works on both OS
- [ ] 16+ clear screenshots
- [ ] Google Doc link is accessible
- [ ] All CRUD operations demonstrated
- [ ] Database properly configured
- [ ] No errors in console
- [ ] URLs are accessible
- [ ] Demonstrated to examiner

---

**Good luck with your exam! 🎉**

---

*For detailed information, check the main README.md and individual project README files.*
