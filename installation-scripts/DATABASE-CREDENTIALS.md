# Installation Scripts - Database Credentials Reference

## 🔐 Default Database Credentials

**IMPORTANT:** These are the default credentials created by the installation scripts. You can change them in the `.env` file after installation.

---

## Question 1 - Node.js Application
- **Database:** MongoDB
- **Connection:** `mongodb://localhost:27017`
- **Database Name:** Configure in `.env`

---

## Question 2 - PHP Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** productdb
- **Username:** phpuser
- **Password:** phppass123

---

## Question 3 - Django Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** taskdb
- **Username:** djangouser
- **Password:** django123

---

## Question 4 - Ruby on Rails Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** blog_development
- **Username:** railsuser
- **Password:** rails123

---

## Question 5 - Docker Application
- **Database:** MongoDB (in Docker container)
- **Connection:** Configure in `docker-compose.yml` and `.env`

---

## Question 6 - Flask Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** todoapp
- **Username:** flaskuser
- **Password:** flask123

---

## Question 7 - Java Spring Boot Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** employeedb
- **Username:** javauser
- **Password:** java123

---

## Question 8 - Ruby Sinatra Application
- **Database:** MongoDB
- **Connection:** `mongodb://localhost:27017`
- **Database Name:** products_db

---

## Question 9 - PHP MongoDB Application
- **Database:** MongoDB
- **Connection:** `mongodb://localhost:27017`
- **Database Name:** forms_db

---

## Question 10 - Django Blog Application
- **Database:** PostgreSQL
- **Host:** localhost
- **Port:** 5432
- **Database Name:** blogdb
- **Username:** bloguser
- **Password:** blog123

---

## 🔧 How to Change Database Credentials

### PostgreSQL:
```bash
# Connect to PostgreSQL
sudo -u postgres psql

# Change password
ALTER USER username WITH PASSWORD 'new_password';

# Create new user
CREATE USER newuser WITH PASSWORD 'password';
GRANT ALL PRIVILEGES ON DATABASE dbname TO newuser;
```

### MongoDB:
```bash
# Connect to MongoDB
mongosh

# Create user
use database_name
db.createUser({
  user: "username",
  pwd: "password",
  roles: [{ role: "readWrite", db: "database_name" }]
})
```

---

## 📝 Environment File Templates

All projects include a `.env.example` file with the correct format. Copy and modify:

```bash
cp .env.example .env
nano .env  # Edit with your credentials
```

---

## 🛡️ Security Notes

1. **Change default passwords** in production environments
2. **Never commit** `.env` files to version control
3. **Use strong passwords** for production
4. **Limit database access** to localhost unless needed
5. **Regular backups** of your databases

---

## 🔍 Verify Database Access

### PostgreSQL:
```bash
# List all databases
sudo -u postgres psql -l

# Connect to specific database
sudo -u postgres psql -d database_name

# Test with credentials
psql -h localhost -U username -d database_name
```

### MongoDB:
```bash
# Connect to MongoDB
mongosh

# List databases
show dbs

# Use specific database
use database_name

# Show collections
show collections
```

---

**Note:** Write down these credentials during exam. They are displayed at the end of each installation script.
