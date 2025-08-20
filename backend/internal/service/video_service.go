package service

import (
	"context"
	"fmt"

	pb "video-streaming-backend/generated"
	"video-streaming-backend/internal/repository"
)

type VideoService struct {
	pb.UnimplementedVideoServiceServer
	repo *repository.VideoRepository
}

func NewVideoService(repo *repository.VideoRepository) *VideoService {
	return &VideoService{repo: repo}
}

func (s *VideoService) ListVideos(ctx context.Context, req *pb.ListVideosRequest) (*pb.ListVideosResponse, error) {
	// Set default pagination values
	page := req.Page
	if page <= 0 {
		page = 1
	}

	pageSize := req.PageSize
	if pageSize <= 0 {
		pageSize = 10
	}
	if pageSize > 100 { // Limit maximum page size
		pageSize = 100
	}

	videos, totalCount, err := s.repo.ListVideos(ctx, int(page), int(pageSize))
	if err != nil {
		return nil, fmt.Errorf("failed to list videos: %w", err)
	}

	return &pb.ListVideosResponse{
		Videos:     videos,
		TotalCount: int32(totalCount),
		Page:       page,
		PageSize:   pageSize,
	}, nil
}

func (s *VideoService) GetVideo(ctx context.Context, req *pb.GetVideoRequest) (*pb.GetVideoResponse, error) {
	if req.Id <= 0 {
		return nil, fmt.Errorf("invalid video ID: %d", req.Id)
	}

	video, err := s.repo.GetVideoByID(ctx, req.Id)
	if err != nil {
		return nil, fmt.Errorf("failed to get video: %w", err)
	}

	return &pb.GetVideoResponse{
		Video: video,
	}, nil
}
