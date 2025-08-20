package service

import (
	"context"
	"fmt"
	"os"
	"path/filepath"
	"sync"

	pb "video-streaming-backend/generated"
	"video-streaming-backend/internal/repository"

	"github.com/google/uuid"
	"github.com/pion/webrtc/v3"
)

type StreamingService struct {
	pb.UnimplementedStreamingServiceServer
	repo      *repository.VideoRepository
	videoPath string
	sessions  map[string]*StreamSession
	mu        sync.RWMutex
}

type StreamSession struct {
	ID          string
	VideoID     int64
	ClientID    string
	PeerConn    *webrtc.PeerConnection
	VideoTrack  *webrtc.TrackLocalStaticRTP
	IsStreaming bool
}

func NewStreamingService(repo *repository.VideoRepository, videoPath string) *StreamingService {
	return &StreamingService{
		repo:      repo,
		videoPath: videoPath,
		sessions:  make(map[string]*StreamSession),
	}
}

func (s *StreamingService) StartStream(ctx context.Context, req *pb.StartStreamRequest) (*pb.StartStreamResponse, error) {
	// Validate video exists
	video, err := s.repo.GetVideoByID(ctx, req.VideoId)
	if err != nil {
		return nil, fmt.Errorf("video not found: %w", err)
	}

	// Check if video file exists
	videoFilePath := filepath.Join(s.videoPath, video.FilePath)
	if _, err := os.Stat(videoFilePath); os.IsNotExist(err) {
		return nil, fmt.Errorf("video file not found: %s", videoFilePath)
	}

	// Create WebRTC peer connection
	config := webrtc.Configuration{
		ICEServers: []webrtc.ICEServer{
			{
				URLs: []string{"stun:stun.l.google.com:19302"},
			},
		},
	}

	peerConn, err := webrtc.NewPeerConnection(config)
	if err != nil {
		return nil, fmt.Errorf("failed to create peer connection: %w", err)
	}

	// Create video track
	videoTrack, err := webrtc.NewTrackLocalStaticRTP(
		webrtc.RTPCodecCapability{MimeType: webrtc.MimeTypeH264},
		"video",
		"video-stream",
	)
	if err != nil {
		return nil, fmt.Errorf("failed to create video track: %w", err)
	}

	// Add track to peer connection
	_, err = peerConn.AddTrack(videoTrack)
	if err != nil {
		return nil, fmt.Errorf("failed to add track: %w", err)
	}

	// Create session
	sessionID := uuid.New().String()
	session := &StreamSession{
		ID:         sessionID,
		VideoID:    req.VideoId,
		ClientID:   req.ClientId,
		PeerConn:   peerConn,
		VideoTrack: videoTrack,
	}

	// Store session
	s.mu.Lock()
	s.sessions[sessionID] = session
	s.mu.Unlock()

	// Create offer
	offer, err := peerConn.CreateOffer(nil)
	if err != nil {
		return nil, fmt.Errorf("failed to create offer: %w", err)
	}

	// Set local description
	if err = peerConn.SetLocalDescription(offer); err != nil {
		return nil, fmt.Errorf("failed to set local description: %w", err)
	}

	return &pb.StartStreamResponse{
		Offer: &pb.WebRTCOffer{
			Sdp:  offer.SDP,
			Type: offer.Type.String(),
		},
		SessionId: sessionID,
	}, nil
}

func (s *StreamingService) SendAnswer(ctx context.Context, req *pb.SendAnswerRequest) (*pb.SendAnswerResponse, error) {
	s.mu.RLock()
	session, exists := s.sessions[req.SessionId]
	s.mu.RUnlock()

	if !exists {
		return &pb.SendAnswerResponse{
			Success: false,
			Message: "session not found",
		}, nil
	}

	// Set remote description
	answer := webrtc.SessionDescription{
		Type: webrtc.SDPTypeAnswer,
		SDP:  req.Answer.Sdp,
	}

	if err := session.PeerConn.SetRemoteDescription(answer); err != nil {
		return &pb.SendAnswerResponse{
			Success: false,
			Message: fmt.Sprintf("failed to set remote description: %v", err),
		}, nil
	}

	// Start streaming video
	go s.startVideoStreaming(session)

	return &pb.SendAnswerResponse{
		Success: true,
		Message: "answer processed successfully",
	}, nil
}

func (s *StreamingService) SendIceCandidate(ctx context.Context, req *pb.SendIceCandidateRequest) (*pb.SendIceCandidateResponse, error) {
	s.mu.RLock()
	session, exists := s.sessions[req.SessionId]
	s.mu.RUnlock()

	if !exists {
		return &pb.SendIceCandidateResponse{Success: false}, nil
	}

	// Convert protobuf types to webrtc types
	var candidate webrtc.ICECandidateInit
	if req.Candidate.Candidate != "" {
		candidate.Candidate = req.Candidate.Candidate
	}
	if req.Candidate.SdpMid != "" {
		candidate.SDPMid = &req.Candidate.SdpMid
	}
	if req.Candidate.SdpMlineIndex >= 0 {
		sdpMLineIndex := uint16(req.Candidate.SdpMlineIndex)
		candidate.SDPMLineIndex = &sdpMLineIndex
	}

	if err := session.PeerConn.AddICECandidate(candidate); err != nil {
		return &pb.SendIceCandidateResponse{Success: false}, nil
	}

	return &pb.SendIceCandidateResponse{Success: true}, nil
}

func (s *StreamingService) StopStream(ctx context.Context, req *pb.StopStreamRequest) (*pb.StopStreamResponse, error) {
	s.mu.Lock()
	session, exists := s.sessions[req.SessionId]
	if exists {
		delete(s.sessions, req.SessionId)
	}
	s.mu.Unlock()

	if exists {
		session.IsStreaming = false
		session.PeerConn.Close()
	}

	return &pb.StopStreamResponse{Success: true}, nil
}

func (s *StreamingService) startVideoStreaming(session *StreamSession) {
	// This is a simplified streaming implementation
	// In a real implementation, you would:
	// 1. Decode the MP4 file
	// 2. Extract video frames
	// 3. Encode frames as RTP packets
	// 4. Send packets via the video track

	session.IsStreaming = true

	// For now, we just mark the session as streaming
	// The actual video streaming implementation would go here
	// You would use libraries like FFmpeg or GStreamer to handle MP4 decoding
}
