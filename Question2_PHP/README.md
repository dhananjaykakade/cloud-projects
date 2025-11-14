# PHP CRUD Application with PostgreSQL

A full-stack CRUD (Create, Read, Update, Delete) application built with PHP and PostgreSQL.

## 🚀 Features

- ✅ Create, Read, Update, Delete operations
- ✅ PostgreSQL database integration
- ✅ RESTful API architecture
- ✅ Responsive web interface
- ✅ Environment variable configuration
- ✅ Apache/Nginx web server support

## 📋 Prerequisites

### For Windows

- PHP 7.4 or higher - [Download](https://windows.php.net/download/)
- PostgreSQL 12 or higher - [Download](https://www.postgresql.org/download/windows/)
- XAMPP (Recommended) - [Download](https://www.apachefriends.org/)
- OR Apache/IIS web server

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

**Method 1: Using XAMPP (Recommended)**

1. **Install XAMPP**
   - Download from <https://www.apachefriends.org/>
   - Install with default settings

2. **Install PostgreSQL**
   - Download from <https://www.postgresql.org/download/windows/>
   - Remember the password you set during installation

3. **Enable PHP PostgreSQL Extension**
   - Open `C:\xampp\php\php.ini`
   - Find and uncomment (remove `;`):

     ```ini
     extension=pdo_pgsql
     extension=pgsql
     ```

   - Restart Apache from XAMPP Control Panel

4. **Setup Database**

   ```cmd
   psql -U postgres
   CREATE DATABASE phpapp;
   CREATE USER phpuser WITH PASSWORD 'phppass123';
   GRANT ALL PRIVILEGES ON DATABASE phpapp TO phpuser;
   \q
   ```

5. **Deploy Application**

   ```cmd
   cd C:\php_app_lab2
   copy .env.example .env
   xcopy /E /I * C:\xampp\htdocs\phpapp\
   ```

6. **Start XAMPP**
   - Open XAMPP Control Panel
   - Start Apache
   - Open browser: <http://localhost/phpapp>

**Method 2: Using PHP Built-in Server**

```cmd
cd C:\php_app_lab2
copy .env.example .env
php -S localhost:8000
```

Open browser: <http://localhost:8000>

#### Linux (Ubuntu/Debian)

1. **Install Apache and PHP**

   ```bash
   sudo apt-get update
   sudo apt-get install -y apache2 php php-pgsql php-mbstring php-xml libapache2-mod-php
   ```

2. **Install PostgreSQL**

   ```bash
   sudo apt-get install -y postgresql postgresql-contrib
   sudo systemctl start postgresql
   sudo systemctl enable postgresql
   ```

3. **Setup Database**

   ```bash
   sudo -u postgres psql
   CREATE DATABASE phpapp;
   CREATE USER phpuser WITH PASSWORD 'phppass123';
   GRANT ALL PRIVILEGES ON DATABASE phpapp TO phpuser;
   \q
   ```

4. **Deploy Application**

   ```bash
   cd /home/student/php_app_lab2
   cp .env.example .env
   sudo mkdir -p /var/www/html/phpapp
   sudo cp -r * /var/www/html/phpapp/
   sudo chown -R www-data:www-data /var/www/html/phpapp
   sudo chmod -R 755 /var/www/html/phpapp
   ```

5. **Configure Apache**

   ```bash
   sudo nano /etc/apache2/sites-available/phpapp.conf
   ```

   Add this configuration:

   ```apache
   <VirtualHost *:80>
       ServerAdmin webmaster@localhost
       DocumentRoot /var/www/html/phpapp
       ServerName localhost

       <Directory /var/www/html/phpapp>
           Options Indexes FollowSymLinks
           AllowOverride All
           Require all granted
       </Directory>

       ErrorLog ${APACHE_LOG_DIR}/error.log
       CustomLog ${APACHE_LOG_DIR}/access.log combined
   </VirtualHost>
   ```

   Enable site:

   ```bash
   sudo a2enmod rewrite
   sudo a2ensite phpapp.conf
   sudo a2dissite 000-default.conf
   sudo systemctl reload apache2
   ```

6. **Access Application**
   - Open browser: <http://localhost>

## 🔧 Configuration

### Environment Variables (.env)

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=phpapp
DB_USER=phpuser
DB_PASS=phppass123
```

## 📁 Project Structure

```
Question2_PHP/
├── index.php           # Main frontend page
├── config.php          # Database configuration
├── api.php             # RESTful API endpoints
├── style.css           # Styles
├── app.js              # Frontend JavaScript
├── .env.example        # Environment variables template
├── .env                # Your environment variables
├── deploy-windows.bat  # Windows deployment script
├── deploy-linux.sh     # Linux deployment script
└── README.md           # This file
```

## 🌐 API Endpoints

| Method | Endpoint      | Description       |
| ------ | ------------- | ----------------- |
| GET    | /api.php      | Get all products  |
| GET    | /api.php/{id} | Get single product |
| POST   | /api.php      | Create new product |
| PUT    | /api.php/{id} | Update product    |
| DELETE | /api.php/{id} | Delete product    |

## 🎯 Usage

1. **Add New Product**: Fill the form and click "Add Product"
2. **Edit Product**: Click the "Edit" button on any product card
3. **Delete Product**: Click the "Delete" button and confirm
4. **View Products**: All products are displayed in cards

## 🐛 Troubleshooting

### PostgreSQL Connection Error

- **Windows**: Check if PostgreSQL service is running in Services
- **Linux**: Run `sudo systemctl status postgresql`
- Verify credentials in `.env` file
- Check PostgreSQL pg_hba.conf for authentication settings

### PHP PostgreSQL Extension Not Found

**Windows (XAMPP)**:

```ini
# Edit C:\xampp\php\php.ini
extension=pdo_pgsql
extension=pgsql
```

**Linux**:

```bash
sudo apt-get install php-pgsql
sudo systemctl restart apache2
```

### Apache Not Starting

**Windows**:

- Check if port 80 is in use (Skype, IIS, etc.)
- Change port in httpd.conf if needed

**Linux**:

```bash
sudo systemctl status apache2
sudo tail -f /var/log/apache2/error.log
```

### Permission Denied Error (Linux)

```bash
sudo chown -R www-data:www-data /var/www/html/phpapp
sudo chmod -R 755 /var/www/html/phpapp
```

## 📸 Screenshots

Take screenshots of:

1. Installation process
2. Database setup
3. Application running (show browser and URL)
4. CRUD operations (Create, Read, Update, Delete)
5. Apache/XAMPP control panel

## 🚀 Migration Steps (Windows to Linux)

1. **On Windows**: Package your application

   ```cmd
   cd C:\php_app_lab2
   tar -czf phpapp.tar.gz *
   ```

2. **Transfer to Linux**: Use SCP, USB, or shared folder

   ```bash
   scp user@windows-ip:C:\php_app_lab2\phpapp.tar.gz ~/
   ```

3. **On Linux**: Extract and deploy

   ```bash
   mkdir -p /home/student/php_app_lab2
   cd /home/student/php_app_lab2
   tar -xzf ~/phpapp.tar.gz
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   ```

## 📚 Additional Resources

- [PHP Documentation](https://www.php.net/docs.php)
- [PostgreSQL Manual](https://www.postgresql.org/docs/)
- [Apache Documentation](https://httpd.apache.org/docs/)
- [XAMPP Tutorials](https://www.apachefriends.org/docs/)

## 📝 License

This project is created for educational purposes.

## 👤 Author

Student Project - Cloud Application Migration Lab

---

**Note**: Make sure to update database credentials in `.env` file according to your setup.
