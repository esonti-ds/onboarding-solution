// Generated code. Do not modify.
import 'dart:core';
import 'package:fixnum/fixnum.dart' as fixnum;
import 'package:protobuf/protobuf.dart' as pb;

class StreamRequest extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'StreamRequest',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aInt64(1, 'videoId', protoName: 'video_id')
    ..hasRequiredFields = false;

  StreamRequest._() : super();
  factory StreamRequest({
    fixnum.Int64? videoId,
  }) {
    final result = create();
    if (videoId != null) {
      result.videoId = videoId;
    }
    return result;
  }
  factory StreamRequest.fromBuffer(List<int> i) => StreamRequest()..mergeFromBuffer(i);
  factory StreamRequest.fromJson(String i) => StreamRequest()..mergeFromJson(i);

  static StreamRequest? _defaultInstance;

  static StreamRequest getDefault() => _defaultInstance ??= StreamRequest._();
  static StreamRequest create() => StreamRequest._();
  static pb.PbList<StreamRequest> createRepeated() => pb.PbList<StreamRequest>();
  static StreamRequest getDefaultOrNull() => _defaultInstance;

  fixnum.Int64 get videoId => $_getI64(0);
  set videoId(fixnum.Int64 v) { $_setInt64(0, v); }
  bool hasVideoId() => $_has(0);
  void clearVideoId() => clearField(1);
}

class StreamResponse extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'StreamResponse',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'sdpOffer', protoName: 'sdp_offer')
    ..hasRequiredFields = false;

  StreamResponse._() : super();
  factory StreamResponse({
    String? sdpOffer,
  }) {
    final result = create();
    if (sdpOffer != null) {
      result.sdpOffer = sdpOffer;
    }
    return result;
  }
  factory StreamResponse.fromBuffer(List<int> i) => StreamResponse()..mergeFromBuffer(i);
  factory StreamResponse.fromJson(String i) => StreamResponse()..mergeFromJson(i);

  static StreamResponse? _defaultInstance;

  static StreamResponse getDefault() => _defaultInstance ??= StreamResponse._();
  static StreamResponse create() => StreamResponse._();
  static pb.PbList<StreamResponse> createRepeated() => pb.PbList<StreamResponse>();
  static StreamResponse getDefaultOrNull() => _defaultInstance;

  String get sdpOffer => $_getSZ(0);
  set sdpOffer(String v) { $_setString(0, v); }
  bool hasSdpOffer() => $_has(0);
  void clearSdpOffer() => clearField(1);
}

class AnswerRequest extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'AnswerRequest',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'sdpAnswer', protoName: 'sdp_answer')
    ..hasRequiredFields = false;

  AnswerRequest._() : super();
  factory AnswerRequest({
    String? sdpAnswer,
  }) {
    final result = create();
    if (sdpAnswer != null) {
      result.sdpAnswer = sdpAnswer;
    }
    return result;
  }
  factory AnswerRequest.fromBuffer(List<int> i) => AnswerRequest()..mergeFromBuffer(i);
  factory AnswerRequest.fromJson(String i) => AnswerRequest()..mergeFromJson(i);

  static AnswerRequest? _defaultInstance;

  static AnswerRequest getDefault() => _defaultInstance ??= AnswerRequest._();
  static AnswerRequest create() => AnswerRequest._();
  static pb.PbList<AnswerRequest> createRepeated() => pb.PbList<AnswerRequest>();
  static AnswerRequest getDefaultOrNull() => _defaultInstance;

  String get sdpAnswer => $_getSZ(0);
  set sdpAnswer(String v) { $_setString(0, v); }
  bool hasSdpAnswer() => $_has(0);
  void clearSdpAnswer() => clearField(1);
}

class AnswerResponse extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'AnswerResponse',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aOB(1, 'success')
    ..hasRequiredFields = false;

  AnswerResponse._() : super();
  factory AnswerResponse({
    bool? success,
  }) {
    final result = create();
    if (success != null) {
      result.success = success;
    }
    return result;
  }
  factory AnswerResponse.fromBuffer(List<int> i) => AnswerResponse()..mergeFromBuffer(i);
  factory AnswerResponse.fromJson(String i) => AnswerResponse()..mergeFromJson(i);

  static AnswerResponse? _defaultInstance;

  static AnswerResponse getDefault() => _defaultInstance ??= AnswerResponse._();
  static AnswerResponse create() => AnswerResponse._();
  static pb.PbList<AnswerResponse> createRepeated() => pb.PbList<AnswerResponse>();
  static AnswerResponse getDefaultOrNull() => _defaultInstance;

  bool get success => $_getBF(0);
  set success(bool v) { $_setBool(0, v); }
  bool hasSuccess() => $_has(0);
  void clearSuccess() => clearField(1);
}

class ICECandidateRequest extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'ICECandidateRequest',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aOS(1, 'candidate')
    ..aOS(2, 'sdpMid', protoName: 'sdp_mid')
    ..a<int>(3, 'sdpMLineIndex', pb.PbFieldType.O3, protoName: 'sdp_mline_index')
    ..hasRequiredFields = false;

  ICECandidateRequest._() : super();
  factory ICECandidateRequest({
    String? candidate,
    String? sdpMid,
    int? sdpMLineIndex,
  }) {
    final result = create();
    if (candidate != null) {
      result.candidate = candidate;
    }
    if (sdpMid != null) {
      result.sdpMid = sdpMid;
    }
    if (sdpMLineIndex != null) {
      result.sdpMLineIndex = sdpMLineIndex;
    }
    return result;
  }
  factory ICECandidateRequest.fromBuffer(List<int> i) => ICECandidateRequest()..mergeFromBuffer(i);
  factory ICECandidateRequest.fromJson(String i) => ICECandidateRequest()..mergeFromJson(i);

  static ICECandidateRequest? _defaultInstance;

  static ICECandidateRequest getDefault() => _defaultInstance ??= ICECandidateRequest._();
  static ICECandidateRequest create() => ICECandidateRequest._();
  static pb.PbList<ICECandidateRequest> createRepeated() => pb.PbList<ICECandidateRequest>();
  static ICECandidateRequest getDefaultOrNull() => _defaultInstance;

  String get candidate => $_getSZ(0);
  set candidate(String v) { $_setString(0, v); }
  bool hasCandidate() => $_has(0);
  void clearCandidate() => clearField(1);

  String get sdpMid => $_getSZ(1);
  set sdpMid(String v) { $_setString(1, v); }
  bool hasSdpMid() => $_has(1);
  void clearSdpMid() => clearField(2);

  int get sdpMLineIndex => $_getIZ(2);
  set sdpMLineIndex(int v) { $_setSignedInt32(2, v); }
  bool hasSdpMLineIndex() => $_has(2);
  void clearSdpMLineIndex() => clearField(3);
}

class ICECandidateResponse extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'ICECandidateResponse',
    package: const pb.PackageName('streaming'),
    createEmptyInstance: create,
  )
    ..aOB(1, 'success')
    ..hasRequiredFields = false;

  ICECandidateResponse._() : super();
  factory ICECandidateResponse({
    bool? success,
  }) {
    final result = create();
    if (success != null) {
      result.success = success;
    }
    return result;
  }
  factory ICECandidateResponse.fromBuffer(List<int> i) => ICECandidateResponse()..mergeFromBuffer(i);
  factory ICECandidateResponse.fromJson(String i) => ICECandidateResponse()..mergeFromJson(i);

  static ICECandidateResponse? _defaultInstance;

  static ICECandidateResponse getDefault() => _defaultInstance ??= ICECandidateResponse._();
  static ICECandidateResponse create() => ICECandidateResponse._();
  static pb.PbList<ICECandidateResponse> createRepeated() => pb.PbList<ICECandidateResponse>();
  static ICECandidateResponse getDefaultOrNull() => _defaultInstance;

  bool get success => $_getBF(0);
  set success(bool v) { $_setBool(0, v); }
  bool hasSuccess() => $_has(0);
  void clearSuccess() => clearField(1);
}
