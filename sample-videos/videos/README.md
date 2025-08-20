# Video Files Directory

This directory should contain MP4 video files for testing the streaming application.

## Required Video Files

For the application to work properly, you need to place these video files here:

1. **big_buck_bunny.mp4** - Available from: https://download.blender.org/demo/movies/BBB/
2. **elephant_dream.mp4** - Available from: https://download.blender.org/demo/movies/ED/

## Download Instructions

```bash
# Navigate to the videos directory
cd sample-videos/videos/

# Download Big Buck Bunny (~ 64MB)
curl -o big_buck_bunny.mp4 "https://download.blender.org/demo/movies/BBB/bbb_sunflower_1080p_30fps_normal.mp4"

# Download Elephant Dream (~ 52MB)  
curl -o elephant_dream.mp4 "https://download.blender.org/demo/movies/ED/ed_1024_512kb.mp4"
```

## Alternative: Use Your Own Videos

You can also use your own MP4 files:

1. Place MP4 files in this directory
2. Update the database initialization script to match your filenames
3. Ensure files are in H.264 format for web compatibility

## Generate Test Videos

Create test videos using FFmpeg:

```bash
# Create a 10-second test video
ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -pix_fmt yuv420p big_buck_bunny.mp4

# Create another test video with different content
ffmpeg -f lavfi -i testsrc2=duration=15:size=1280x720:rate=30 -pix_fmt yuv420p elephant_dream.mp4
```

## File Requirements

- Format: MP4
- Codec: H.264
- Resolution: 720p or 1080p recommended
- Keep file sizes reasonable for local development (< 100MB each)

## Note

Video files are automatically ignored by Git (see .gitignore) to prevent repository bloat.
Each developer needs to download or create these files locally.
