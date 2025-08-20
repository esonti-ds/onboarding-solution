// Generated code. Do not modify.
import 'dart:core';
import 'package:fixnum/fixnum.dart' as fixnum;
import 'package:protobuf/protobuf.dart' as pb;

class Video extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'Video',
    package: const pb.PackageName('video'),
    createEmptyInstance: create,
  )
    ..aInt64(1, 'id')
    ..aOS(2, 'title')
    ..aOS(3, 'description')
    ..aOS(4, 'filePath', protoName: 'file_path')
    ..aInt64(5, 'duration')
    ..aOS(6, 'thumbnailUrl', protoName: 'thumbnail_url')
    ..hasRequiredFields = false;

  Video._() : super();
  factory Video({
    fixnum.Int64? id,
    String? title,
    String? description,
    String? filePath,
    fixnum.Int64? duration,
    String? thumbnailUrl,
  }) {
    final result = create();
    if (id != null) {
      result.id = id;
    }
    if (title != null) {
      result.title = title;
    }
    if (description != null) {
      result.description = description;
    }
    if (filePath != null) {
      result.filePath = filePath;
    }
    if (duration != null) {
      result.duration = duration;
    }
    if (thumbnailUrl != null) {
      result.thumbnailUrl = thumbnailUrl;
    }
    return result;
  }
  factory Video.fromBuffer(List<int> i) => Video()..mergeFromBuffer(i);
  factory Video.fromJson(String i) => Video()..mergeFromJson(i);

  @override
  Video createEmptyInstance() => Video._();
  @override 
  Video clone() => Video()..mergeFromMessage(this);
  @override
  pb.BuilderInfo get info_ => _i;

  static Video? _defaultInstance;

  static Video getDefault() => _defaultInstance ??= Video._();
  static Video create() => Video._();
  static pb.PbList<Video> createRepeated() => pb.PbList<Video>();
  static Video? getDefaultOrNull() => _defaultInstance;

  fixnum.Int64 get id => $_getI64(0);
  set id(fixnum.Int64 v) { $_setInt64(0, v); }
  bool hasId() => $_has(0);
  void clearId() => clearField(1);

  String get title => $_getSZ(1);
  set title(String v) { $_setString(1, v); }
  bool hasTitle() => $_has(1);
  void clearTitle() => clearField(2);

  String get description => $_getSZ(2);
  set description(String v) { $_setString(2, v); }
  bool hasDescription() => $_has(2);
  void clearDescription() => clearField(3);

  String get filePath => $_getSZ(3);
  set filePath(String v) { $_setString(3, v); }
  bool hasFilePath() => $_has(3);
  void clearFilePath() => clearField(4);

  fixnum.Int64 get duration => $_getI64(4);
  set duration(fixnum.Int64 v) { $_setInt64(4, v); }
  bool hasDuration() => $_has(4);
  void clearDuration() => clearField(5);

  String get thumbnailUrl => $_getSZ(5);
  set thumbnailUrl(String v) { $_setString(5, v); }
  bool hasThumbnailUrl() => $_has(5);
  void clearThumbnailUrl() => clearField(6);
}

class ListVideosRequest extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'ListVideosRequest',
    package: const pb.PackageName('video'),
    createEmptyInstance: create,
  )..hasRequiredFields = false;

  ListVideosRequest._() : super();
  factory ListVideosRequest() => create();
  factory ListVideosRequest.fromBuffer(List<int> i) => ListVideosRequest()..mergeFromBuffer(i);
  factory ListVideosRequest.fromJson(String i) => ListVideosRequest()..mergeFromJson(i);

  static ListVideosRequest? _defaultInstance;

  static ListVideosRequest getDefault() => _defaultInstance ??= ListVideosRequest._();
  static ListVideosRequest create() => ListVideosRequest._();
  static pb.PbList<ListVideosRequest> createRepeated() => pb.PbList<ListVideosRequest>();
  static ListVideosRequest getDefaultOrNull() => _defaultInstance;
}

class ListVideosResponse extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'ListVideosResponse',
    package: const pb.PackageName('video'),
    createEmptyInstance: create,
  )
    ..pc<Video>(1, 'videos', pb.PbFieldType.PM, subBuilder: Video.create)
    ..hasRequiredFields = false;

  ListVideosResponse._() : super();
  factory ListVideosResponse({
    Iterable<Video>? videos,
  }) {
    final result = create();
    if (videos != null) {
      result.videos.addAll(videos);
    }
    return result;
  }
  factory ListVideosResponse.fromBuffer(List<int> i) => ListVideosResponse()..mergeFromBuffer(i);
  factory ListVideosResponse.fromJson(String i) => ListVideosResponse()..mergeFromJson(i);

  static ListVideosResponse? _defaultInstance;

  static ListVideosResponse getDefault() => _defaultInstance ??= ListVideosResponse._();
  static ListVideosResponse create() => ListVideosResponse._();
  static pb.PbList<ListVideosResponse> createRepeated() => pb.PbList<ListVideosResponse>();
  static ListVideosResponse getDefaultOrNull() => _defaultInstance;

  List<Video> get videos => $_getList(0);
}

class GetVideoRequest extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'GetVideoRequest',
    package: const pb.PackageName('video'),
    createEmptyInstance: create,
  )
    ..aInt64(1, 'id')
    ..hasRequiredFields = false;

  GetVideoRequest._() : super();
  factory GetVideoRequest({
    fixnum.Int64? id,
  }) {
    final result = create();
    if (id != null) {
      result.id = id;
    }
    return result;
  }
  factory GetVideoRequest.fromBuffer(List<int> i) => GetVideoRequest()..mergeFromBuffer(i);
  factory GetVideoRequest.fromJson(String i) => GetVideoRequest()..mergeFromJson(i);

  static GetVideoRequest? _defaultInstance;

  static GetVideoRequest getDefault() => _defaultInstance ??= GetVideoRequest._();
  static GetVideoRequest create() => GetVideoRequest._();
  static pb.PbList<GetVideoRequest> createRepeated() => pb.PbList<GetVideoRequest>();
  static GetVideoRequest getDefaultOrNull() => _defaultInstance;

  fixnum.Int64 get id => $_getI64(0);
  set id(fixnum.Int64 v) { $_setInt64(0, v); }
  bool hasId() => $_has(0);
  void clearId() => clearField(1);
}

class GetVideoResponse extends pb.GeneratedMessage {
  static final pb.BuilderInfo _i = pb.BuilderInfo(
    'GetVideoResponse',
    package: const pb.PackageName('video'),
    createEmptyInstance: create,
  )
    ..aOM<Video>(1, 'video', subBuilder: Video.create)
    ..hasRequiredFields = false;

  GetVideoResponse._() : super();
  factory GetVideoResponse({
    Video? video,
  }) {
    final result = create();
    if (video != null) {
      result.video = video;
    }
    return result;
  }
  factory GetVideoResponse.fromBuffer(List<int> i) => GetVideoResponse()..mergeFromBuffer(i);
  factory GetVideoResponse.fromJson(String i) => GetVideoResponse()..mergeFromJson(i);

  static GetVideoResponse? _defaultInstance;

  static GetVideoResponse getDefault() => _defaultInstance ??= GetVideoResponse._();
  static GetVideoResponse create() => GetVideoResponse._();
  static pb.PbList<GetVideoResponse> createRepeated() => pb.PbList<GetVideoResponse>();
  static GetVideoResponse getDefaultOrNull() => _defaultInstance;

  Video get video => $_getN(0);
  set video(Video v) { setField(1, v); }
  bool hasVideo() => $_has(0);
  void clearVideo() => clearField(1);
  Video ensureVideo() => $_ensure(0);
}
