package repository

import (
	"context"
	"database/sql"
	"fmt"
	"time"

	pb "video-streaming-backend/generated"

	"google.golang.org/protobuf/types/known/timestamppb"
)

type VideoRepository struct {
	db *sql.DB
}

func NewVideoRepository(db *sql.DB) *VideoRepository {
	return &VideoRepository{db: db}
}

func (r *VideoRepository) ListVideos(ctx context.Context, page, pageSize int) ([]*pb.Video, int, error) {
	// Calculate offset
	offset := (page - 1) * pageSize

	// Get total count
	var totalCount int
	countQuery := "SELECT COUNT(*) FROM videos"
	if err := r.db.QueryRowContext(ctx, countQuery).Scan(&totalCount); err != nil {
		return nil, 0, fmt.Errorf("failed to get total count: %w", err)
	}

	// Get videos with pagination
	query := `
		SELECT id, title, file_path, duration, file_size, format, thumbnail_path, created_at, updated_at
		FROM videos
		ORDER BY created_at DESC
		LIMIT $1 OFFSET $2
	`

	rows, err := r.db.QueryContext(ctx, query, pageSize, offset)
	if err != nil {
		return nil, 0, fmt.Errorf("failed to query videos: %w", err)
	}
	defer rows.Close()

	var videos []*pb.Video
	for rows.Next() {
		video, err := r.scanVideo(rows)
		if err != nil {
			return nil, 0, fmt.Errorf("failed to scan video: %w", err)
		}
		videos = append(videos, video)
	}

	if err := rows.Err(); err != nil {
		return nil, 0, fmt.Errorf("row iteration error: %w", err)
	}

	return videos, totalCount, nil
}

func (r *VideoRepository) GetVideoByID(ctx context.Context, id int64) (*pb.Video, error) {
	query := `
		SELECT id, title, file_path, duration, file_size, format, thumbnail_path, created_at, updated_at
		FROM videos
		WHERE id = $1
	`

	row := r.db.QueryRowContext(ctx, query, id)
	video, err := r.scanVideo(row)
	if err != nil {
		if err == sql.ErrNoRows {
			return nil, fmt.Errorf("video not found: %d", id)
		}
		return nil, fmt.Errorf("failed to get video: %w", err)
	}

	return video, nil
}

type Scanner interface {
	Scan(dest ...interface{}) error
}

func (r *VideoRepository) scanVideo(scanner Scanner) (*pb.Video, error) {
	var video pb.Video
	var thumbnailPath sql.NullString
	var format sql.NullString
	var duration sql.NullInt32
	var fileSize sql.NullInt64
	var createdAt, updatedAt time.Time

	err := scanner.Scan(
		&video.Id,
		&video.Title,
		&video.FilePath,
		&duration,
		&fileSize,
		&format,
		&thumbnailPath,
		&createdAt,
		&updatedAt,
	)
	if err != nil {
		return nil, err
	}

	// Handle nullable fields
	if duration.Valid {
		video.Duration = duration.Int32
	}
	if fileSize.Valid {
		video.FileSize = fileSize.Int64
	}
	if format.Valid {
		video.Format = format.String
	} else {
		video.Format = "mp4"
	}
	if thumbnailPath.Valid {
		video.ThumbnailPath = thumbnailPath.String
	}

	// Convert timestamps
	video.CreatedAt = timestamppb.New(createdAt)
	video.UpdatedAt = timestamppb.New(updatedAt)

	return &video, nil
}
