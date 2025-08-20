import 'package:flutter_webrtc/flutter_webrtc.dart';

class WebRTCService {
  RTCPeerConnection? _peerConnection;
  MediaStream? _remoteStream;
  RTCVideoRenderer? _remoteRenderer;

  // Callbacks
  Function(MediaStream)? onRemoteStream;
  Function(RTCIceCandidate)? onIceCandidate;
  Function(RTCPeerConnectionState)? onConnectionStateChange;

  Future<void> initialize() async {
    // Create RTCVideoRenderer for remote stream
    _remoteRenderer = RTCVideoRenderer();
    await _remoteRenderer!.initialize();
  }

  Future<void> createPeerConnection() async {
    final configuration = <String, dynamic>{
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ],
    };

    _peerConnection = await createPeerConnection(configuration);

    // Set up event handlers
    _peerConnection!.onIceCandidate = (candidate) {
      onIceCandidate?.call(candidate);
    };

    _peerConnection!.onAddStream = (stream) {
      _remoteStream = stream;
      _remoteRenderer!.srcObject = stream;
      onRemoteStream?.call(stream);
    };

    _peerConnection!.onConnectionState = (state) {
      onConnectionStateChange?.call(state);
    };
  }

  Future<RTCSessionDescription> createAnswer(RTCSessionDescription offer) async {
    if (_peerConnection == null) {
      throw Exception('Peer connection not initialized');
    }

    await _peerConnection!.setRemoteDescription(offer);
    final answer = await _peerConnection!.createAnswer();
    await _peerConnection!.setLocalDescription(answer);
    
    return answer;
  }

  Future<void> addIceCandidate(RTCIceCandidate candidate) async {
    if (_peerConnection == null) {
      throw Exception('Peer connection not initialized');
    }

    await _peerConnection!.addCandidate(candidate);
  }

  RTCVideoRenderer? get remoteRenderer => _remoteRenderer;
  MediaStream? get remoteStream => _remoteStream;

  Future<void> dispose() async {
    await _remoteRenderer?.dispose();
    await _peerConnection?.dispose();
    _remoteStream = null;
  }
}
