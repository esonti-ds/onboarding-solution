# Quest 1 Solution: Database Foundation

This solution provides the database foundation for the video streaming application.

## 🏗️ Architecture Overview

At this stage, we have a single-service architecture focused on data persistence:

```
┌─────────────────────────────────┐
│         PostgreSQL              │
│         Database                │
│                                 │
│ ┌─────────────────────────────┐ │
│ │        Videos Table         │ │
│ │        - id (Primary Key)   │ │
│ │        - title              │ │
│ │        - file_path          │ │
│ │        - duration           │ │
│ │        - file_size          │ │
│ │        - format             │ │
│ │        - created_at         │ │
│ │        - updated_at         │ │
│ └─────────────────────────────┘ │
└─────────────────────────────────┘
```

## 📁 File Organization

```
solution/
├── README.md              # This file - setup and usage guide
├── docker-compose.yml     # Container orchestration configuration
└── database/
    └── init.sql          # Database schema and sample data
```

### Key Files Explained

- **`docker-compose.yml`**: Defines the PostgreSQL container with:
  - Database credentials and connection settings
  - Volume mounts for data persistence and initialization
  - Health check configuration
  - Port mapping (5432:5432)

- **`database/init.sql`**: Contains:
  - Table schema definitions
  - Sample video metadata for 4 test videos
  - Database indexes for performance
  - Triggers for automatic timestamp updates
  - Views for video statistics

## 🚀 Setup and Running

### Prerequisites
- Docker Desktop installed and running
- Docker Compose available

### Quick Start
```bash
# Navigate to solution directory
cd quest-1-setup/solution/

# Start the database
docker-compose up -d

# Verify database is running
docker-compose ps

# Check database logs
docker-compose logs postgres
```

### Database Connection
```bash
# Connect to database using psql
docker exec -it postgres psql -U postgres -d video_streaming_db

# Or use any PostgreSQL client:
# Host: localhost
# Port: 5432
# Database: video_streaming_db
# Username: postgres
# Password: password123
```

## 🔍 Exploring the Database

### View Sample Data
```sql
-- List all videos
SELECT id, title, duration, file_size FROM videos;

-- Get video statistics
SELECT * FROM video_stats;

-- Check table structure
\d videos
```

### Sample Queries
```sql
-- Find videos longer than 10 minutes
SELECT title, duration FROM videos WHERE duration > 600;

-- Get total storage used
SELECT pg_size_pretty(SUM(file_size)) as total_size FROM videos;

-- Videos by creation date
SELECT title, created_at FROM videos ORDER BY created_at DESC;
```

## 🛠️ Development

### Database Schema Changes
1. Modify `database/init.sql`
2. Recreate the database:
   ```bash
   docker-compose down -v  # Remove volumes
   docker-compose up       # Recreate with new schema
   ```

### Adding Sample Data
```sql
-- Connect to database and add new videos
INSERT INTO videos (title, file_path, duration, file_size) 
VALUES ('New Video', 'videos/new_video.mp4', 1200, 250000000);
```

## 🔧 Configuration

### Environment Variables
Set in `docker-compose.yml`:
- `POSTGRES_DB`: Database name
- `POSTGRES_USER`: Database username  
- `POSTGRES_PASSWORD`: Database password

### Volume Mounts
- `postgres_data`: Persistent database storage
- `./database/init.sql`: Database initialization script
- `../../../sample-videos`: Video files directory

## 🧪 Testing

### Health Check
```bash
# Check if database is healthy
docker-compose ps

# Manual health check
docker exec postgres pg_isready -U postgres
```

### Verify Sample Data
```bash
# Count videos in database
docker exec postgres psql -U postgres -d video_streaming_db -c "SELECT COUNT(*) FROM videos;"
```

## 🚨 Troubleshooting

### Common Issues

**Database won't start:**
```bash
# Check logs
docker-compose logs postgres

# Ensure port 5432 is not in use
lsof -i :5432
```

**Sample data not loaded:**
```bash
# Check if init.sql is mounted correctly
docker exec postgres ls -la /docker-entrypoint-initdb.d/
```

**Permission issues:**
```bash
# Ensure Docker has access to mount directories
ls -la database/
```

## ➡️ Next Steps

This database foundation will be used by:
- **Quest 2**: Protocol buffer definitions that match this schema
- **Quest 3**: Go backend that connects to this database
- **Quest 4**: Frontend that displays this video metadata
- **Quest 5**: Video streaming that serves files referenced in this database

The video metadata stored here drives the entire application's functionality.

## 📊 Components Added

### Database Schema
- **PostgreSQL database** running in Docker
- **Videos table** with metadata fields:
  - `id` (Primary Key)
  - `title` (Video name)
  - `description` (Video description)
  - `file_path` (Path to video file)
  - `duration` (Video length in seconds)
  - `file_size` (File size in bytes)
  - `created_at` (Timestamp)
  - `updated_at` (Timestamp)

### Sample Data
- **4 sample videos** pre-loaded:
  - Big Buck Bunny
  - Sintel
  - Tears of Steel
  - Elephant Dream

## 🏗️ Architecture at this stage

```
┌─────────────────┐
│   PostgreSQL    │
│   Database      │
│                 │
│ ┌─────────────┐ │
│ │Videos Table │ │
│ │- id         │ │
│ │- title      │ │
│ │- file_path  │ │
│ │- metadata   │ │
│ └─────────────┘ │
└─────────────────┘
```

## 🔧 Technologies Introduced

- **PostgreSQL 15**: Robust relational database
- **Docker**: Containerization for consistent environments
- **SQL**: Database schema definition and data manipulation

## 🚀 How to run this stage

```bash
# Start the database
docker-compose up postgres

# Connect to database
docker exec -it postgres psql -U postgres -d video_streaming_db

# View sample data
SELECT id, title, duration FROM videos;
```

## 🎓 Learning Outcomes

By completing this stage, developers learn:
- Database design principles
- Docker container basics
- SQL schema creation
- Data seeding strategies
- Environment setup best practices

## ➡️ Next Stage

Stage 2 will introduce **gRPC protocol definitions** to define how clients will communicate with our future backend services.
