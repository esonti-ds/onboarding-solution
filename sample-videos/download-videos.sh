#!/bin/bash

# Automated script to download sample video files

set -e

VIDEOS_DIR="$(dirname "$0")/videos"

echo "🎬 Downloading sample video files..."
echo "📁 Target directory: $VIDEOS_DIR"

cd "$VIDEOS_DIR"

# Check if videos already exist
if [ -f "big_buck_bunny.mp4" ] && [ -f "elephant_dream.mp4" ]; then
    echo "✅ Video files already exist!"
    ls -lh *.mp4
    exit 0
fi

echo ""
echo "📥 Downloading Big Buck Bunny (~64MB)..."
if [ ! -f "big_buck_bunny.mp4" ]; then
    curl -L -o big_buck_bunny.mp4 "https://download.blender.org/demo/movies/BBB/bbb_sunflower_1080p_30fps_normal.mp4" || {
        echo "❌ Failed to download Big Buck Bunny, creating test video instead..."
        ffmpeg -f lavfi -i testsrc=duration=30:size=1280x720:rate=30 -pix_fmt yuv420p big_buck_bunny.mp4
    }
else
    echo "✅ big_buck_bunny.mp4 already exists"
fi

echo ""
echo "📥 Downloading Elephant Dream (~52MB)..."
if [ ! -f "elephant_dream.mp4" ]; then
    curl -L -o elephant_dream.mp4 "https://download.blender.org/demo/movies/ED/ed_1024_512kb.mp4" || {
        echo "❌ Failed to download Elephant Dream, creating test video instead..."
        ffmpeg -f lavfi -i testsrc2=duration=25:size=1280x720:rate=30 -pix_fmt yuv420p elephant_dream.mp4
    }
else
    echo "✅ elephant_dream.mp4 already exists"
fi

echo ""
echo "✅ Video setup complete!"
echo "📊 File sizes:"
ls -lh *.mp4

echo ""
echo "🚀 You can now run the application:"
echo "   docker-compose up"
