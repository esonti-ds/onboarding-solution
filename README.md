# Quest 2 Solution: Database + Protocol Definitions

This solution adds gRPC service definitions to the database foundation, establishing the API contracts for the video streaming application.

## 🏗️ Architecture Overview

We now have data persistence plus API contract definitions:

```
┌─────────────────────────────────┐    ┌─────────────────────────────────┐
│         PostgreSQL              │    │      Protocol Buffers           │
│         Database                │    │      Definitions                │
│                                 │    │                                 │
│ ┌─────────────────────────────┐ │    │ ┌─────────────────────────────┐ │
│ │        Videos Table         │ │    │ │     VideoService            │ │
│ │        - Video Metadata     │ │◄──►│ │     - ListVideos()          │ │
│ │        - File References    │ │    │ │     - GetVideo()            │ │
│ └─────────────────────────────┘ │    │ └─────────────────────────────┘ │
└─────────────────────────────────┘    │                                 │
                                       │ ┌─────────────────────────────┐ │
                                       │ │   StreamingService          │ │
                                       │ │   - StartStream()           │ │
                                       │ │   - StopStream()            │ │
                                       │ │   - WebRTC Signaling       │ │
                                       │ └─────────────────────────────┘ │
                                       └─────────────────────────────────┘
```

## 📁 File Organization

```
solution/
├── README.md              # This file - setup and usage guide
├── docker-compose.yml     # Database container configuration
├── database/
│   └── init.sql          # Database schema and sample data
└── protos/               # Protocol Buffer definitions
    ├── video_service.proto     # Video metadata API
    └── streaming_service.proto # Video streaming API
```

### Key Files Explained

- **`protos/video_service.proto`**: Defines the VideoService API
  - `Video` message matching database schema
  - `ListVideos` RPC for getting video catalog
  - `GetVideo` RPC for single video details
  - Pagination support for large catalogs

- **`protos/streaming_service.proto`**: Defines the StreamingService API
  - WebRTC signaling messages (Offer, Answer, ICE candidates)
  - Stream management RPCs
  - Session handling for multiple concurrent streams

## 🔧 Protocol Buffer to Database Mapping

The Protocol Buffer definitions directly map to the database schema:

| Database Column | Proto Field | Type | Description |
|----------------|-------------|------|-------------|
| `id` | `id` | `int64` | Unique video identifier |
| `title` | `title` | `string` | Video display name |
| `file_path` | `file_path` | `string` | Path to video file |
| `duration` | `duration` | `int32` | Video length in seconds |
| `file_size` | `file_size` | `int64` | File size in bytes |
| `format` | `format` | `string` | Video format (mp4, etc.) |
| `created_at` | `created_at` | `Timestamp` | Creation timestamp |
| `updated_at` | `updated_at` | `Timestamp` | Last update timestamp |

## 🚀 Setup and Running

### Prerequisites
- Docker Desktop installed and running
- Protocol Buffer compiler (for code generation)

### Quick Start
```bash
# Navigate to solution directory
cd quest-2-grpc/solution/

# Start the database
docker-compose up -d

# Verify database is running
docker-compose ps
```

## 🛠️ Code Generation

While this solution doesn't include generated code yet, here's how you would generate client/server code:

### For Go (Backend)
```bash
# Generate Go code
protoc --go_out=./backend/generated --go-grpc_out=./backend/generated \
  --proto_path=./protos \
  ./protos/*.proto
```

### For Dart (Flutter Frontend)  
```bash
# Generate Dart code
protoc --dart_out=grpc:./frontend/lib/generated \
  --proto_path=./protos \
  ./protos/*.proto
```

## 🔍 Understanding the APIs

### VideoService
**Purpose**: CRUD operations for video metadata

```protobuf
service VideoService {
  // Get paginated list of all videos
  rpc ListVideos(ListVideosRequest) returns (ListVideosResponse);
  
  // Get details for a specific video
  rpc GetVideo(GetVideoRequest) returns (GetVideoResponse);
}
```

**Usage Patterns**:
- Frontend displays video catalog using `ListVideos`
- Video player gets metadata using `GetVideo`
- Pagination handles large video libraries

### StreamingService  
**Purpose**: WebRTC-based video streaming

```protobuf
service StreamingService {
  // Initialize streaming session
  rpc StartStream(StartStreamRequest) returns (StartStreamResponse);
  
  // Exchange WebRTC signaling data
  rpc SendAnswer(SendAnswerRequest) returns (SendAnswerResponse);
  rpc SendIceCandidate(SendIceCandidateRequest) returns (SendIceCandidateResponse);
  
  // Terminate streaming session
  rpc StopStream(StopStreamRequest) returns (StopStreamResponse);
}
```

**Usage Patterns**:
- Client requests stream for specific video ID
- Server responds with WebRTC offer
- Bidirectional signaling for connection establishment

## 🧪 Testing the Definitions

### Validate Proto Files
```bash
# Check syntax
protoc --proto_path=./protos --descriptor_set_out=/dev/null ./protos/*.proto

# Generate documentation
protoc --doc_out=html,index.html:./docs --proto_path=./protos ./protos/*.proto
```

### Database + Proto Consistency
```bash
# Connect to database
docker exec -it postgres psql -U postgres -d video_streaming_db

# Verify schema matches proto definitions
\d videos
```

## 🔧 Configuration

### Proto Package Configuration
- `video_service.proto`: Package `video`
- `streaming_service.proto`: Package `streaming`
- Go package path: `video-streaming-backend/generated`

### API Versioning Strategy
- Proto files include version in comments
- Breaking changes require new service versions
- Backward compatibility maintained through optional fields

## 🚨 Troubleshooting

### Protocol Buffer Issues

**Syntax errors:**
```bash
# Validate proto syntax
protoc --proto_path=./protos --descriptor_set_out=/dev/null ./protos/*.proto
```

**Import issues:**
```bash
# Ensure google/protobuf imports are available
protoc --version
```

### Database Connection
Same as Quest 1 - refer to database troubleshooting section.

## ➡️ Next Steps

These protocol definitions will be implemented in:
- **Quest 3**: Go backend server implementing these gRPC services
- **Quest 4**: Flutter frontend consuming these APIs
- **Quest 5**: WebRTC streaming using the StreamingService
- **Quest 6**: Production deployment with service discovery

The APIs defined here become the contract between frontend and backend components.
