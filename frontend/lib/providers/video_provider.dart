import 'package:flutter/foundation.dart';
import '../generated/video_service.pb.dart';
import '../services/grpc_service.dart';

enum VideoListState { initial, loading, loaded, error }

class VideoProvider with ChangeNotifier {
  final GrpcService _grpcService = GrpcService();
  
  List<Video> _videos = [];
  VideoListState _state = VideoListState.initial;
  String _errorMessage = '';
  Video? _selectedVideo;

  // Getters
  List<Video> get videos => _videos;
  VideoListState get state => _state;
  String get errorMessage => _errorMessage;
  Video? get selectedVideo => _selectedVideo;

  // Load videos from backend
  Future<void> loadVideos() async {
    _setState(VideoListState.loading);
    
    try {
      final request = ListVideosRequest()
        ..page = 1
        ..pageSize = 20;
      
      final response = await _grpcService.videoService.listVideos(request);
      _videos = response.videos;
      _setState(VideoListState.loaded);
    } catch (e) {
      _errorMessage = 'Failed to load videos: $e';
      _setState(VideoListState.error);
    }
  }

  // Get a specific video by ID
  Future<Video?> getVideo(int id) async {
    try {
      final request = GetVideoRequest()..id = Int64(id);
      final response = await _grpcService.videoService.getVideo(request);
      return response.video;
    } catch (e) {
      _errorMessage = 'Failed to get video: $e';
      notifyListeners();
      return null;
    }
  }

  // Select a video for streaming
  void selectVideo(Video video) {
    _selectedVideo = video;
    notifyListeners();
  }

  // Clear selection
  void clearSelection() {
    _selectedVideo = null;
    notifyListeners();
  }

  void _setState(VideoListState newState) {
    _state = newState;
    notifyListeners();
  }

  @override
  void dispose() {
    _grpcService.dispose();
    super.dispose();
  }
}
