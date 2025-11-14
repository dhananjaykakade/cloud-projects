# Node.js CRUD Application with MongoDB

A full-stack CRUD (Create, Read, Update, Delete) application built with Node.js, Express, and MongoDB.

## 🚀 Features

- ✅ Create, Read, Update, Delete operations
- ✅ MongoDB database integration
- ✅ RESTful API
- ✅ Responsive web interface
- ✅ Environment variable configuration
- ✅ Nginx reverse proxy support

## 📋 Prerequisites

### For Windows:
- Node.js (v14 or higher) - [Download](https://nodejs.org/)
- MongoDB Community Server - [Download](https://www.mongodb.com/try/download/community)
- Git (optional)

### For Linux (Ubuntu/Debian):
- Ubuntu 20.04 or later
- Sudo access

## 🛠️ Installation

### Automated Deployment

#### Windows:
1. Open Command Prompt as Administrator
2. Navigate to the project directory
3. Run the deployment script:
```cmd
deploy-windows.bat
```

#### Linux:
1. Open Terminal
2. Navigate to the project directory
3. Make the script executable and run:
```bash
chmod +x deploy-linux.sh
./deploy-linux.sh
```

### Manual Installation

#### Windows:

1. **Install Node.js**
   - Download from https://nodejs.org/
   - Run the installer and follow instructions
   - Verify installation: `node --version`

2. **Install MongoDB**
   - Download MongoDB Community Server
   - Install with default settings
   - Start MongoDB service:
     - Open Services (Win + R, type `services.msc`)
     - Find "MongoDB Server" and start it

3. **Setup Application**
   ```cmd
   cd C:\docker_app_lab1
   copy .env.example .env
   npm install
   npm start
   ```

4. **Access Application**
   - Open browser: http://localhost:3000

#### Linux (Ubuntu/Debian):

1. **Install Node.js**
   ```bash
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs
   ```

2. **Install MongoDB**
   ```bash
   wget -qO - https://www.mongodb.org/static/pgp/server-7.0.asc | sudo apt-key add -
   echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu $(lsb_release -cs)/mongodb-org/7.0 multiverse" | sudo tee /etc/apt/sources.list.d/mongodb-org-7.0.list
   sudo apt-get update
   sudo apt-get install -y mongodb-org
   sudo systemctl start mongod
   sudo systemctl enable mongod
   ```

3. **Setup Application**
   ```bash
   cd /home/student/docker_app_lab1
   cp .env.example .env
   npm install
   npm start
   ```

4. **Install Nginx (Optional)**
   ```bash
   sudo apt-get install -y nginx
   
   # Create Nginx configuration
   sudo nano /etc/nginx/sites-available/nodeapp
   ```
   
   Add this configuration:
   ```nginx
   server {
       listen 80;
       server_name localhost;

       location / {
           proxy_pass http://localhost:3000;
           proxy_http_version 1.1;
           proxy_set_header Upgrade $http_upgrade;
           proxy_set_header Connection 'upgrade';
           proxy_set_header Host $host;
           proxy_cache_bypass $http_upgrade;
       }
   }
   ```
   
   Enable site:
   ```bash
   sudo ln -s /etc/nginx/sites-available/nodeapp /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl reload nginx
   ```

5. **Access Application**
   - Open browser: http://localhost or http://localhost:3000

## 🔧 Configuration

### Environment Variables (.env)

```env
MONGODB_URI=mongodb://localhost:27017/nodeapp
PORT=3000
```

For MongoDB Atlas (cloud):
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/nodeapp
PORT=3000
```

## 📁 Project Structure

```
Question1_NodeJS/
├── public/
│   ├── index.html      # Frontend HTML
│   ├── style.css       # Styles
│   └── app.js          # Frontend JavaScript
├── server.js           # Express server and API
├── package.json        # Dependencies
├── .env.example        # Environment variables template
├── .env                # Your environment variables (create this)
├── deploy-windows.bat  # Windows deployment script
├── deploy-linux.sh     # Linux deployment script
└── README.md           # This file
```

## 🌐 API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET    | /api/items | Get all items |
| GET    | /api/items/:id | Get single item |
| POST   | /api/items | Create new item |
| PUT    | /api/items/:id | Update item |
| DELETE | /api/items/:id | Delete item |

## 🎯 Usage

1. **Add New Item**: Fill the form and click "Add Item"
2. **Edit Item**: Click the "Edit" button on any item card
3. **Delete Item**: Click the "Delete" button and confirm
4. **View Items**: All items are displayed in cards below the form

## 🔄 Process Management

### Using PM2 (Recommended):

```bash
# Start application
pm2 start server.js --name nodeapp

# View status
pm2 status

# View logs
pm2 logs nodeapp

# Restart
pm2 restart nodeapp

# Stop
pm2 stop nodeapp

# Remove from PM2
pm2 delete nodeapp
```

### Using npm:

```bash
# Development (with auto-reload)
npm run dev

# Production
npm start
```

## 🐛 Troubleshooting

### MongoDB Connection Error:
- **Windows**: Check if MongoDB service is running in Services
- **Linux**: Run `sudo systemctl status mongod`
- Verify connection string in `.env` file

### Port Already in Use:
- Change PORT in `.env` file
- Or kill the process using the port:
  - Windows: `netstat -ano | findstr :3000` then `taskkill /PID <PID> /F`
  - Linux: `sudo lsof -ti:3000 | xargs kill -9`

### Dependencies Installation Failed:
```bash
# Clear npm cache
npm cache clean --force

# Delete node_modules and reinstall
rm -rf node_modules package-lock.json
npm install
```

## 📸 Screenshots

Take screenshots of:
1. Installation process
2. Application running (show terminal/command prompt)
3. Web interface with items
4. MongoDB connection success
5. CRUD operations (Create, Read, Update, Delete)

## 🚀 Migration Steps (Windows to Linux)

1. **On Windows**: Package your application
   ```cmd
   cd C:\docker_app_lab1
   # Exclude node_modules
   tar -czf nodeapp.tar.gz --exclude=node_modules *
   ```

2. **Transfer to Linux**: Use SCP, USB, or shared folder
   ```bash
   # On Linux
   scp user@windows-ip:C:\docker_app_lab1\nodeapp.tar.gz ~/
   ```

3. **On Linux**: Extract and deploy
   ```bash
   mkdir -p /home/student/docker_app_lab1
   cd /home/student/docker_app_lab1
   tar -xzf ~/nodeapp.tar.gz
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   ```

## 📚 Additional Resources

- [Node.js Documentation](https://nodejs.org/docs/)
- [Express.js Guide](https://expressjs.com/)
- [MongoDB Manual](https://docs.mongodb.com/)
- [Nginx Documentation](https://nginx.org/en/docs/)

## 📝 License

This project is created for educational purposes.

## 👤 Author

Student Project - Cloud Application Migration Lab

---

**Note**: Make sure to replace `student` with your actual username where applicable.
