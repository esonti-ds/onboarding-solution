import 'package:flutter/foundation.dart';

// Simplified model classes
class Video {
  final int id;
  final String title;
  final String description;
  final String filePath;
  final int duration;
  final String thumbnailUrl;

  Video({
    required this.id,
    required this.title,
    required this.description,
    required this.filePath,
    required this.duration,
    required this.thumbnailUrl,
  });
}

class VideoProvider with ChangeNotifier {
  List<Video> _videos = [];
  bool _isLoading = false;
  String? _error;

  List<Video> get videos => _videos;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadVideos() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Mock data for now
      await Future.delayed(const Duration(seconds: 1));
      _videos = [
        Video(
          id: 1,
          title: 'Big Buck Bunny',
          description: 'A short animated film',
          filePath: '/videos/big_buck_bunny.mp4',
          duration: 596,
          thumbnailUrl: 'https://example.com/thumb1.jpg',
        ),
        Video(
          id: 2,
          title: 'Elephant Dream',
          description: 'Another animated film',
          filePath: '/videos/elephant_dream.mp4',
          duration: 653,
          thumbnailUrl: 'https://example.com/thumb2.jpg',
        ),
      ];
    } catch (e) {
      _error = 'Failed to fetch videos: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<Video?> getVideo(int id) async {
    try {
      return _videos.firstWhere((video) => video.id == id);
    } catch (e) {
      return null;
    }
  }
}
