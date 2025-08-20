# Quest 3 Solution: Full-Stack Backend Implementation

This solution implements a complete Go backend server with gRPC APIs and HTTP file serving, connected to the PostgreSQL database.

## 🏗️ Architecture Overview

We now have a complete backend implementation with clean architecture:

```
┌──────────────────────────────────────────────────────────────────┐
│                     Go Backend Server                           │
│                                                                  │
│ ┌─────────────────┐  ┌─────────────────┐  ┌─────────────────────┐ │
│ │   gRPC Server   │  │  HTTP Server    │  │   Health Checks     │ │
│ │   Port: 8080    │  │  Port: 8081     │  │   Service Status    │ │
│ │                 │  │                 │  │                     │ │
│ │ VideoService    │  │ File Serving    │  │ Readiness Probes    │ │
│ │ StreamingService│  │ CORS Headers    │  │ Liveness Probes     │ │
│ └─────────────────┘  └─────────────────┘  └─────────────────────┘ │
│                             │                        │            │
│ ┌────────────────────────────────────────────────────────────────┐ │
│ │                    Service Layer                               │ │
│ │ ┌─────────────────┐              ┌───────────────────────────┐ │ │
│ │ │  VideoService   │              │    StreamingService       │ │ │
│ │ │  - ListVideos   │              │    - StartStream          │ │ │
│ │ │  - GetVideo     │              │    - WebRTC Signaling     │ │ │
│ │ │  - Business     │              │    - Session Management   │ │ │
│ │ │    Logic        │              │                           │ │ │
│ │ └─────────────────┘              └───────────────────────────┘ │ │
│ └────────────────────────────────────────────────────────────────┘ │
│                             │                                      │
│ ┌────────────────────────────────────────────────────────────────┐ │
│ │                  Repository Layer                              │ │
│ │ ┌────────────────────────────────────────────────────────────┐ │ │
│ │ │                VideoRepository                             │ │ │
│ │ │                - GetAllVideos()                            │ │ │
│ │ │                - GetVideoByID()                            │ │ │
│ │ │                - Database Connection Pool                  │ │ │
│ │ │                - Error Handling                            │ │ │
│ │ └────────────────────────────────────────────────────────────┘ │ │
│ └────────────────────────────────────────────────────────────────┘ │
└──────────────────────────────────────────────────────────────────┘
                                    │
               ┌────────────────────────────────────────┐
               │            PostgreSQL Database         │
               │ ┌────────────────────────────────────┐ │
               │ │          Videos Table              │ │
               │ │          Sample Data               │ │
               │ └────────────────────────────────────┘ │
               └────────────────────────────────────────┘
```

## 📁 File Organization

```
solution/
├── README.md              # This file - setup and usage guide
├── docker-compose.yml     # Multi-container orchestration
├── database/
│   └── init.sql          # Database schema and sample data
├── protos/               # Protocol Buffer definitions
│   ├── video_service.proto
│   └── streaming_service.proto
└── backend/              # Go backend implementation
    ├── Dockerfile        # Backend container definition
    ├── go.mod           # Go module dependencies
    ├── go.sum           # Dependency checksums
    ├── cmd/
    │   └── server/
    │       └── main.go  # Application entry point
    ├── internal/        # Private application code
    │   ├── config/
    │   │   └── config.go        # Configuration management
    │   ├── repository/
    │   │   └── video_repository.go  # Data access layer
    │   └── service/
    │       ├── video_service.go     # Video business logic
    │       └── streaming_service.go # Streaming business logic
    └── generated/       # Generated from protobuf
        ├── video_service.pb.go
        ├── video_service_grpc.pb.go
        ├── streaming_service.pb.go
        └── streaming_service_grpc.pb.go
```

### Key Components Explained

#### Backend Architecture Layers

**1. Transport Layer (`cmd/server/main.go`)**
- Dual server setup: gRPC (8080) + HTTP (8081)
- Graceful shutdown handling
- Health check endpoints
- CORS configuration for file serving

**2. Service Layer (`internal/service/`)**
- **VideoService**: Implements gRPC VideoService interface
- **StreamingService**: Implements gRPC StreamingService interface
- Business logic and validation
- Error handling and logging

**3. Repository Layer (`internal/repository/`)**
- **VideoRepository**: Database abstraction layer
- Connection pool management
- SQL query implementation
- Data mapping between database and protobuf models

**4. Configuration (`internal/config/`)**
- Environment variable management
- Database connection settings
- Server configuration

## 🚀 Setup and Running

### Prerequisites
- Docker Desktop installed and running
- Go 1.21+ (for local development)

### Quick Start
```bash
# Navigate to solution directory
cd quest-3-backend/solution/

# Start database and backend
docker-compose up -d

# Verify services are running
docker-compose ps

# Check backend logs
docker-compose logs backend

# Check service health
curl -i http://localhost:8081/health
```

### Service Endpoints

**gRPC Server (Port 8080)**
- VideoService.ListVideos
- VideoService.GetVideo  
- StreamingService.StartStream
- StreamingService.StopStream
- Health checks

**HTTP Server (Port 8081)**
- File serving: `/videos/{filename}`
- Health checks: `/health`
- CORS enabled for web clients

## 🔧 Development

### Local Development Setup
```bash
# Install dependencies
cd backend/
go mod download

# Generate protobuf code
protoc --go_out=./generated --go-grpc_out=./generated \
  --proto_path=../protos \
  ../protos/*.proto

# Run locally
export DB_HOST=localhost
export DB_PORT=5432
export DB_USER=postgres
export DB_PASSWORD=password123
export DB_NAME=video_streaming_db
export VIDEO_PATH=../../../sample-videos
go run cmd/server/main.go
```

### Code Organization Principles

**Clean Architecture**
- Dependencies point inward
- Business logic independent of frameworks
- Testable components

**Repository Pattern**
- Data access abstraction
- Easy to mock for testing
- Database-agnostic business logic

**Dependency Injection**
- Services depend on interfaces
- Easy testing and swapping implementations
- Clear dependency relationships

## 🧪 Testing the APIs

### gRPC Testing with grpcurl

```bash
# List available services
grpcurl -plaintext localhost:8080 list

# List videos
grpcurl -plaintext localhost:8080 video.VideoService/ListVideos

# Get specific video
grpcurl -plaintext -d '{"id": 1}' localhost:8080 video.VideoService/GetVideo

# Test streaming service
grpcurl -plaintext -d '{"video_id": 1, "client_id": "test-client"}' \
  localhost:8080 streaming.StreamingService/StartStream
```

### HTTP File Serving Testing

```bash
# Test file serving
curl -I http://localhost:8081/videos/elephant_dream.mp4

# Check CORS headers
curl -H "Origin: http://localhost:3000" \
  -H "Access-Control-Request-Method: GET" \
  -H "Access-Control-Request-Headers: X-Requested-With" \
  -X OPTIONS \
  http://localhost:8081/videos/elephant_dream.mp4
```

### Database Integration Testing

```bash
# Connect to database
docker exec -it postgres psql -U postgres -d video_streaming_db

# Verify data matches API responses
SELECT id, title, file_path FROM videos;
```

## 🔧 Configuration

### Environment Variables
Configure in `docker-compose.yml` or locally:

```bash
DB_HOST=postgres          # Database host
DB_PORT=5432             # Database port  
DB_USER=postgres         # Database username
DB_PASSWORD=password123  # Database password
DB_NAME=video_streaming_db # Database name
VIDEO_PATH=/app/videos   # Video files directory
GRPC_PORT=8080          # gRPC server port
HTTP_PORT=8081          # HTTP server port
```

### Database Connection Pool
- Max open connections: 25
- Max idle connections: 25
- Connection max lifetime: 5 minutes
- Connection timeout: 30 seconds

## 🚨 Troubleshooting

### Backend Won't Start

**Check logs:**
```bash
docker-compose logs backend
```

**Common issues:**
1. Database not ready: Wait for postgres health check
2. Port conflicts: Ensure 8080/8081 are available
3. Environment variables: Verify database connection settings

**Debug connection:**
```bash
# Test database connectivity
docker exec backend ping postgres

# Check environment variables
docker exec backend env | grep DB_
```

### gRPC Connection Issues

**Test gRPC health:**
```bash
grpcurl -plaintext localhost:8080 grpc.health.v1.Health/Check
```

**Common solutions:**
1. Ensure gRPC server is listening on all interfaces (0.0.0.0:8080)
2. Check firewall settings
3. Verify protobuf generation

### File Serving Issues

**Test file access:**
```bash
# Check if files are mounted
docker exec backend ls -la /app/videos/

# Test file permissions
docker exec backend ls -la /app/videos/elephant_dream.mp4
```

### Database Connection Issues

**Test database connection:**
```bash
# From backend container
docker exec backend nc -z postgres 5432

# Direct database test
docker exec postgres pg_isready -U postgres
```

## 📊 Performance Considerations

### Connection Pooling
- Database connections are pooled and reused
- Pool size tuned for expected concurrent users
- Connection health monitored

### File Serving
- Static file serving optimized with proper headers
- Large file streaming support
- CORS configured for web clients

### Memory Management
- Structured logging to avoid memory leaks
- Proper resource cleanup in defer statements
- Context-based request cancellation

## ➡️ Next Steps

This backend will be consumed by:
- **Quest 4**: Flutter frontend making gRPC calls to these services
- **Quest 5**: Video streaming using the HTTP file server
- **Quest 6**: Production deployment with monitoring and scaling

The clean architecture established here provides a solid foundation for the frontend integration and production deployment.
