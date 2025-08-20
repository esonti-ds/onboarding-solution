-- Initialize the video streaming database
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Create videos table
CREATE TABLE videos (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    file_path VARCHAR(255) NOT NULL,
    duration INTEGER, -- Duration in seconds
    file_size BIGINT, -- File size in bytes
    format VARCHAR(50) DEFAULT 'mp4',
    thumbnail_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes for better performance
CREATE INDEX idx_videos_created_at ON videos(created_at);
CREATE INDEX idx_videos_title ON videos(title);

-- Insert sample video data
INSERT INTO videos (title, file_path, duration, file_size) VALUES
    ('Big Buck Bunny', 'videos/big_buck_bunny.mp4', 596, 158008374),
    ('Sintel', 'videos/sintel.mp4', 888, 125239920),
    ('Tears of Steel', 'videos/tears_of_steel.mp4', 734, 140067331),
    ('Elephant Dream', 'videos/elephant_dream.mp4', 654, 112334567);

-- Create a function to update the updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_videos_updated_at 
    BEFORE UPDATE ON videos 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Create a view for video statistics
CREATE VIEW video_stats AS
SELECT 
    COUNT(*) as total_videos,
    SUM(file_size) as total_size_bytes,
    SUM(duration) as total_duration_seconds,
    AVG(duration) as avg_duration_seconds
FROM videos;
