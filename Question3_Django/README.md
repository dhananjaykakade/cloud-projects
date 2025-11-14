# Django CRUD Application - Task Manager

A complete task management system built with Django and PostgreSQL, featuring priority levels, task completion tracking, and a beautiful user interface.

## 🚀 Features

- ✅ Create, Read, Update, Delete tasks
- ✅ Priority levels (Low, Medium, High)
- ✅ Task completion toggle
- ✅ PostgreSQL database with Django ORM
- ✅ Admin panel for management
- ✅ Responsive web interface
- ✅ Environment variable configuration
- ✅ Virtual environment support

## 📋 Prerequisites

### For Windows

- Python 3.8 or higher - [Download](https://www.python.org/downloads/)
- PostgreSQL 12 or higher - [Download](https://www.postgresql.org/download/windows/)
- pip (comes with Python)

### For Linux (Ubuntu/Debian)

- Ubuntu 20.04 or later
- Sudo access

## 🛠️ Installation

### Automated Deployment

#### Windows

1. Open Command Prompt as Administrator
2. Navigate to the project directory
3. Run the deployment script:

```cmd
deploy-windows.bat
```

#### Linux

1. Open Terminal
2. Navigate to the project directory  
3. Make the script executable and run:

```bash
chmod +x deploy-linux.sh
./deploy-linux.sh
```

### Manual Installation

#### Windows

1. **Install Python**
   - Download from <https://www.python.org/downloads/>
   - During installation, check "Add Python to PATH"
   - Verify: `python --version`

2. **Install PostgreSQL**
   - Download from <https://www.postgresql.org/download/windows/>
   - Remember the password you set during installation
   - Verify: `psql --version`

3. **Create Database**

   ```cmd
   psql -U postgres
   CREATE DATABASE djangoapp;
   \q
   ```

4. **Setup Application**

   ```cmd
   cd C:\python_lab3
   python -m venv venv
   venv\Scripts\activate
   pip install -r requirements.txt
   ```

5. **Configure Environment**

   ```cmd
   copy .env.example .env
   notepad .env
   ```

   Update with your database credentials

6. **Run Migrations**

   ```cmd
   python manage.py makemigrations
   python manage.py migrate
   python manage.py createsuperuser
   ```

7. **Start Server**

   ```cmd
   python manage.py runserver
   ```

8. **Access Application**
   - Application: <http://localhost:8000>
   - Admin Panel: <http://localhost:8000/admin>

#### Linux (Ubuntu/Debian)

1. **Install Python and Dependencies**

   ```bash
   sudo apt-get update
   sudo apt-get install -y python3 python3-pip python3-venv
   ```

2. **Install PostgreSQL**

   ```bash
   sudo apt-get install -y postgresql postgresql-contrib libpq-dev
   sudo systemctl start postgresql
   sudo systemctl enable postgresql
   ```

3. **Create Database**

   ```bash
   sudo -u postgres psql
   CREATE DATABASE djangoapp;
   CREATE USER djangouser WITH PASSWORD 'djangopass123';
   GRANT ALL PRIVILEGES ON DATABASE djangoapp TO djangouser;
   \q
   ```

4. **Setup Application**

   ```bash
   cd /home/student/python_lab3
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   ```

5. **Configure Environment**

   ```bash
   cp .env.example .env
   nano .env
   ```

   Update database credentials:

   ```env
   DB_USER=djangouser
   DB_PASSWORD=djangopass123
   ```

6. **Run Migrations**

   ```bash
   python manage.py makemigrations
   python manage.py migrate
   python manage.py collectstatic --noinput
   python manage.py createsuperuser
   ```

7. **Start Server**

   ```bash
   # Development
   python manage.py runserver 0.0.0.0:8000

   # Production with Gunicorn
   pip install gunicorn
   gunicorn crudapp.wsgi:application --bind 0.0.0.0:8000
   ```

8. **Access Application**
   - Application: <http://localhost:8000>
   - Admin Panel: <http://localhost:8000/admin>

## 🔧 Configuration

### Environment Variables (.env)

```env
SECRET_KEY=your-secret-key-change-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

DB_NAME=djangoapp
DB_USER=postgres
DB_PASSWORD=postgres
DB_HOST=localhost
DB_PORT=5432
```

**Important**: Change `SECRET_KEY` and set `DEBUG=False` in production!

## 📁 Project Structure

```
Question3_Django/
├── crudapp/              # Project settings
│   ├── __init__.py
│   ├── settings.py       # Configuration
│   ├── urls.py           # Main URL routing
│   └── wsgi.py           # WSGI application
├── tasks/                # Tasks app
│   ├── __init__.py
│   ├── admin.py          # Admin configuration
│   ├── apps.py           # App configuration
│   ├── models.py         # Task model
│   ├── views.py          # View functions
│   ├── urls.py           # App URL routing
│   └── forms.py          # Django forms
├── templates/            # HTML templates
│   ├── base.html         # Base template
│   └── tasks/
│       ├── task_list.html
│       ├── task_form.html
│       └── task_confirm_delete.html
├── manage.py             # Django management script
├── requirements.txt      # Python dependencies
├── .env.example          # Environment template
├── deploy-windows.bat    # Windows deployment
├── deploy-linux.sh       # Linux deployment
└── README.md             # This file
```

## 🎯 Usage

### Web Interface

1. **View Tasks**: Homepage shows all tasks
2. **Add Task**: Click "Add New Task" button
3. **Edit Task**: Click "Edit" on any task card
4. **Delete Task**: Click "Delete" and confirm
5. **Toggle Complete**: Click "Complete" or "Undo" button

### Admin Panel

1. Navigate to <http://localhost:8000/admin>
2. Login with superuser credentials
3. Manage tasks, users, and other models

### Django Management Commands

```bash
# Activate virtual environment first
source venv/bin/activate  # Linux
venv\Scripts\activate     # Windows

# Create migrations
python manage.py makemigrations

# Apply migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Collect static files
python manage.py collectstatic

# Run development server
python manage.py runserver

# Run on specific port
python manage.py runserver 8080

# Run accessible from network
python manage.py runserver 0.0.0.0:8000

# Open Django shell
python manage.py shell

# Check for issues
python manage.py check
```

## 🌐 API Structure

Django uses a traditional MVC (MTV) pattern:

### Models (Database)

- `Task` model with fields: title, description, completed, priority, dates

### Views (Logic)

- `task_list` - Display all tasks
- `task_create` - Create new task
- `task_update` - Update existing task
- `task_delete` - Delete task
- `task_toggle` - Toggle completion status

### Templates (UI)

- `base.html` - Base layout
- `task_list.html` - List view
- `task_form.html` - Create/Edit form
- `task_confirm_delete.html` - Delete confirmation

## 🐛 Troubleshooting

### Database Connection Error

**Error**: `django.db.utils.OperationalError: could not connect to server`

**Solution**:

```bash
# Check if PostgreSQL is running
sudo systemctl status postgresql  # Linux
# Windows: Check Services for PostgreSQL

# Verify credentials in .env file
# Make sure database exists
sudo -u postgres psql -l
```

### Module Not Found Error

**Error**: `ModuleNotFoundError: No module named 'django'`

**Solution**:

```bash
# Activate virtual environment
source venv/bin/activate  # Linux
venv\Scripts\activate     # Windows

# Install dependencies
pip install -r requirements.txt
```

### Migration Errors

**Error**: `You have unapplied migrations`

**Solution**:

```bash
python manage.py makemigrations
python manage.py migrate
```

### Static Files Not Loading

**Solution**:

```bash
python manage.py collectstatic --noinput
```

### Port Already in Use

**Solution**:

```bash
# Find process using port 8000
sudo lsof -ti:8000 | xargs kill -9  # Linux
netstat -ano | findstr :8000        # Windows (note the PID)
taskkill /PID [PID] /F              # Windows
```

### Secret Key Warning

**Solution**: Generate a new secret key:

```python
from django.core.management.utils import get_random_secret_key
print(get_random_secret_key())
```

Update in `.env` file

## 📸 Screenshots

Take screenshots of:

1. Terminal showing successful installation
2. Browser with application running
3. Empty task list
4. Adding a new task
5. Task list with items
6. Editing a task
7. Deleting a task
8. Task completion toggle
9. Different priority levels
10. Admin panel

## 🚀 Migration Steps (Windows to Linux)

1. **On Windows**: Export data

   ```cmd
   python manage.py dumpdata > data.json
   tar -czf djangoapp.tar.gz *
   ```

2. **Transfer Files**

   ```bash
   # Use SCP, USB, or shared folder
   scp djangoapp.tar.gz user@linux-vm:~/
   ```

3. **On Linux**: Setup and import

   ```bash
   mkdir -p /home/student/python_lab3
   cd /home/student/python_lab3
   tar -xzf ~/djangoapp.tar.gz
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   
   # Import data
   source venv/bin/activate
   python manage.py loaddata data.json
   ```

## 📚 Additional Resources

- [Django Documentation](https://docs.djangoproject.com/)
- [Django Tutorial](https://docs.djangoproject.com/en/stable/intro/tutorial01/)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Python Virtual Environments](https://docs.python.org/3/tutorial/venv.html)
- [Gunicorn Documentation](https://docs.gunicorn.org/)

## 🔒 Security Considerations

For production deployment:

1. Set `DEBUG=False` in `.env`
2. Use a strong `SECRET_KEY`
3. Configure `ALLOWED_HOSTS` properly
4. Use HTTPS
5. Set up proper database permissions
6. Enable CSRF protection (enabled by default)
7. Use environment variables for sensitive data
8. Regular security updates

## 📝 License

This project is created for educational purposes.

## 👤 Author

Student Project - Cloud Application Migration Lab

---

**Note**: This is a learning project. For production use, implement proper security measures, testing, and deployment practices.
