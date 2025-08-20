# Sample Videos

This directory contains the structure for sample MP4 video files used by the streaming application.

## Setup Instructions

**Important**: Video files are not included in this repository due to size constraints.

### Quick Setup

```bash
cd sample-videos/videos/
./download-videos.sh  # Download sample videos automatically
```

### Manual Setup

See `videos/README.md` for detailed download instructions and alternatives.

## Database Integration

The video metadata is stored in the PostgreSQL database. The initialization script (`database/init.sql`) contains entries that expect these specific files:

- `big_buck_bunny.mp4`
- `elephant_dream.mp4`

## For Development

1. **First time setup**: Download or create the required video files
2. **Testing**: Use small test videos generated with FFmpeg
3. **Production**: Replace with your actual video content

## File Structure

```
sample-videos/
├── README.md           # This file
├── videos/
│   ├── README.md       # Download instructions  
│   ├── big_buck_bunny.mp4   # Download required
│   └── elephant_dream.mp4   # Download required
└── download-videos.sh  # Automated download script
```

## Troubleshooting

- **Videos not playing**: Check file format (must be H.264 MP4)
- **Files too large**: Use video compression tools
- **Database errors**: Ensure filenames match database entries
