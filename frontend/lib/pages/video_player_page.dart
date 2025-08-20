import 'package:flutter/material.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../generated/video_service.pb.dart';
import '../generated/streaming_service.pb.dart';
import '../services/grpc_service.dart';
import '../services/webrtc_service.dart';

class VideoPlayerPage extends StatefulWidget {
  final Video video;

  const VideoPlayerPage({Key? key, required this.video}) : super(key: key);

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  final GrpcService _grpcService = GrpcService();
  final WebRTCService _webrtcService = WebRTCService();
  
  bool _isLoading = false;
  bool _isStreaming = false;
  String? _errorMessage;
  String? _sessionId;

  @override
  void initState() {
    super.initState();
    _initializeWebRTC();
  }

  Future<void> _initializeWebRTC() async {
    try {
      await _webrtcService.initialize();
      await _webrtcService.createPeerConnection();
      
      // Set up WebRTC callbacks
      _webrtcService.onRemoteStream = (stream) {
        setState(() {
          _isStreaming = true;
          _isLoading = false;
        });
      };
      
      _webrtcService.onConnectionStateChange = (state) {
        print('Connection state: $state');
        if (state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected ||
            state == RTCPeerConnectionState.RTCPeerConnectionStateFailed) {
          setState(() {
            _isStreaming = false;
            _errorMessage = 'Connection failed';
          });
        }
      };
      
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to initialize WebRTC: $e';
      });
    }
  }

  Future<void> _startStreaming() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Start stream request
      final request = StartStreamRequest()
        ..videoId = widget.video.id
        ..clientId = 'flutter-client-${DateTime.now().millisecondsSinceEpoch}';

      final response = await _grpcService.streamingService.startStream(request);
      _sessionId = response.sessionId;

      // Process WebRTC offer
      final offer = RTCSessionDescription(
        response.offer.sdp,
        response.offer.type,
      );

      // Create answer
      final answer = await _webrtcService.createAnswer(offer);

      // Send answer back to server
      final answerRequest = SendAnswerRequest()
        ..sessionId = _sessionId!
        ..answer = (WebRTCAnswer()
          ..sdp = answer.sdp!
          ..type = answer.type!.name);

      await _grpcService.streamingService.sendAnswer(answerRequest);

    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to start streaming: $e';
      });
    }
  }

  Future<void> _stopStreaming() async {
    if (_sessionId != null) {
      try {
        final request = StopStreamRequest()..sessionId = _sessionId!;
        await _grpcService.streamingService.stopStream(request);
      } catch (e) {
        print('Error stopping stream: $e');
      }
    }

    setState(() {
      _isStreaming = false;
      _sessionId = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.video.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Video player area
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: Colors.black,
              child: _buildVideoPlayer(),
            ),
          ),
          
          // Controls and info
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.video.title,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Duration: ${_formatDuration(widget.video.duration)}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Text(
                    'Size: ${_formatFileSize(widget.video.fileSize)}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  
                  // Error message
                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(color: Colors.red.shade800),
                      ),
                    ),
                  
                  const Spacer(),
                  
                  // Control buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (!_isStreaming)
                        ElevatedButton.icon(
                          onPressed: _isLoading ? null : _startStreaming,
                          icon: _isLoading 
                            ? const SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : const Icon(Icons.play_arrow),
                          label: Text(_isLoading ? 'Starting...' : 'Start Stream'),
                        )
                      else
                        ElevatedButton.icon(
                          onPressed: _stopStreaming,
                          icon: const Icon(Icons.stop),
                          label: const Text('Stop Stream'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (_isStreaming && _webrtcService.remoteRenderer != null) {
      return RTCVideoView(_webrtcService.remoteRenderer!);
    } else if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Colors.white),
      );
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.play_circle_outline,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'Tap "Start Stream" to begin playback',
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1024 * 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  @override
  void dispose() {
    _stopStreaming();
    _webrtcService.dispose();
    _grpcService.dispose();
    super.dispose();
  }
}
