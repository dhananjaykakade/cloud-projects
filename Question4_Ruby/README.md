# Question 4 - Ruby on Rails Blog Application

## Overview
A full-featured blog application built with Ruby on Rails and PostgreSQL, demonstrating MVC architecture, ActiveRecord ORM, and RESTful routing.

## Features
- ✅ Create, Read, Update, Delete blog posts
- ✅ Author attribution
- ✅ Publish/Draft status
- ✅ Rich text content
- ✅ Responsive design
- ✅ Form validation
- ✅ Database indexing
- ✅ RESTful API structure

## Technology Stack
- **Framework**: Ruby on Rails 7.1
- **Language**: Ruby 3.0+
- **Database**: PostgreSQL
- **Web Server**: Puma
- **ORM**: ActiveRecord

## Prerequisites

### Windows
- Ruby 3.0+ ([RubyInstaller](https://rubyinstaller.org/))
- PostgreSQL 12+ ([Download](https://www.postgresql.org/download/windows/))
- Bundler (installed via script)

### Linux
- Ruby 3.0+ (installed via script)
- PostgreSQL 12+ (installed via script)
- Build tools (installed via script)

## Installation

### Windows Deployment

1. **Install Ruby with DevKit**
   ```bash
   # Download and install from https://rubyinstaller.org/
   # Choose Ruby+Devkit 3.0+ version
   ```

2. **Install PostgreSQL**
   ```bash
   # Download from https://www.postgresql.org/download/windows/
   # Remember your postgres user password
   ```

3. **Clone and deploy**
   ```bash
   cd C:\Question4_Ruby
   deploy-windows.bat
   ```

4. **Configure database**
   - Edit `.env` file with your PostgreSQL credentials
   - Run `rails db:create db:migrate`

5. **Access application**
   - Open browser: http://localhost:3000

### Linux Deployment

1. **Run automated deployment**
   ```bash
   cd /home/student/Question4_Ruby
   chmod +x deploy-linux.sh
   ./deploy-linux.sh
   ```

2. **Configure database**
   ```bash
   # Edit .env file
   nano .env
   
   # Run migrations
   rails db:create db:migrate
   ```

3. **Production deployment**
   ```bash
   ./deploy-linux.sh production
   ```

4. **Access application**
   - Development: http://localhost:3000
   - Production: http://your-server-ip:3000

## Manual Setup

```bash
# Install dependencies
bundle install

# Setup database
rails db:create
rails db:migrate
rails db:seed

# Start server
rails server
```

## Project Structure

```
Question4_Ruby/
├── app/
│   ├── controllers/
│   │   └── posts_controller.rb    # CRUD operations
│   ├── models/
│   │   └── post.rb                # Post model with validations
│   └── views/
│       ├── layouts/
│       │   └── application.html.erb  # Main layout
│       └── posts/
│           ├── index.html.erb     # List all posts
│           ├── show.html.erb      # Single post view
│           ├── new.html.erb       # Create form
│           ├── edit.html.erb      # Edit form
│           └── _form.html.erb     # Shared form partial
├── config/
│   ├── database.yml               # Database configuration
│   └── routes.rb                  # URL routing
├── db/
│   └── migrate/
│       └── xxx_create_posts.rb    # Post migration
├── Gemfile                        # Dependencies
├── .env.example                   # Environment template
└── deploy-*.bat/sh               # Deployment scripts
```

## Database Schema

### Posts Table
```ruby
create_table "posts" do |t|
  t.string   "title",      null: false
  t.text     "content",    null: false
  t.string   "author",     null: false
  t.boolean  "published",  default: false
  t.datetime "created_at"
  t.datetime "updated_at"
end
```

## API Endpoints

| Method | Path | Action | Description |
|--------|------|--------|-------------|
| GET | `/posts` | index | List all posts |
| GET | `/posts/:id` | show | View single post |
| GET | `/posts/new` | new | New post form |
| POST | `/posts` | create | Create post |
| GET | `/posts/:id/edit` | edit | Edit post form |
| PATCH/PUT | `/posts/:id` | update | Update post |
| DELETE | `/posts/:id` | destroy | Delete post |

## Rails Commands

```bash
# Database operations
rails db:create          # Create database
rails db:migrate         # Run migrations
rails db:seed            # Seed data
rails db:reset           # Drop, create, migrate, seed

# Server
rails server             # Start development server
rails server -e production  # Start production server

# Console
rails console            # Interactive console
rails dbconsole          # Database console

# Generate
rails generate model Post title:string content:text
rails generate controller Posts index show new create
```

## Environment Variables

```bash
# .env file
DB_USERNAME=postgres
DB_PASSWORD=yourpassword
DB_HOST=localhost
DB_PORT=5432
RAILS_ENV=development
SECRET_KEY_BASE=generate_with_rails_secret
```

Generate secret key:
```bash
rails secret
```

## Troubleshooting

### Port 3000 in use
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# Linux
lsof -ti:3000 | xargs kill -9
```

### Database connection error
```bash
# Check PostgreSQL service
# Windows: Services.msc → PostgreSQL
# Linux: sudo systemctl status postgresql

# Test connection
psql -U postgres -h localhost
```

### Bundle install fails
```bash
# Install system dependencies
# Windows: Install Ruby DevKit
# Linux:
sudo apt-get install ruby-dev build-essential libpq-dev
```

### Migration errors
```bash
# Reset database
rails db:drop db:create db:migrate

# Check migration status
rails db:migrate:status
```

## Screenshots Required

1. ✅ Windows - Application running on localhost:3000
2. ✅ Windows - Post list page
3. ✅ Windows - Create new post
4. ✅ Windows - Post details view
5. ✅ Linux - Application running
6. ✅ Linux - Post list with multiple entries
7. ✅ Linux - Edit post form
8. ✅ Linux - Database content (rails dbconsole)

## Migration Notes

### Windows to Linux Differences
- File paths (Windows: `C:\`, Linux: `/home/student/`)
- Line endings (CRLF vs LF)
- PostgreSQL socket vs TCP connection
- Service management (Services.msc vs systemd)
- Ruby installation (RubyInstaller vs apt/rbenv)

### Data Migration
```bash
# Export from Windows
pg_dump -U postgres blog_development > blog_backup.sql

# Import to Linux
psql -U postgres blog_development < blog_backup.sql
```

## Testing

```bash
# Run test suite (if configured)
rails test

# Run specific test
rails test test/models/post_test.rb

# System tests
rails test:system
```

## Production Considerations

- Set `RAILS_ENV=production`
- Precompile assets: `rails assets:precompile`
- Use environment variables for secrets
- Enable SSL in production
- Use reverse proxy (Nginx/Apache)
- Setup database backups
- Configure logging
- Enable caching

## Author
Cloud Migration Lab - Question 4
Ruby on Rails + PostgreSQL Blog System
