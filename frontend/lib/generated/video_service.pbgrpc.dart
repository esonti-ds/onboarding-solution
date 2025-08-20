// Generated code. Do not modify.
import 'dart:async' as async;
import 'dart:core' as core;

import 'package:grpc/service_api.dart' as grpc;
import 'package:protobuf/protobuf.dart' as pb;

import 'video_service.pb.dart' as pb_video;

export 'video_service.pb.dart';

@pb.GrpcServiceName('video.VideoService')
class VideoServiceClient extends grpc.Client {
  static final _$listVideos = grpc.ClientMethod<pb_video.ListVideosRequest, pb_video.ListVideosResponse>(
      '/video.VideoService/ListVideos',
      (pb_video.ListVideosRequest value) => value.writeToBuffer(),
      (core.List<core.int> value) => pb_video.ListVideosResponse.fromBuffer(value));
  static final _$getVideo = grpc.ClientMethod<pb_video.GetVideoRequest, pb_video.GetVideoResponse>(
      '/video.VideoService/GetVideo',
      (pb_video.GetVideoRequest value) => value.writeToBuffer(),
      (core.List<core.int> value) => pb_video.GetVideoResponse.fromBuffer(value));

  VideoServiceClient(grpc.ClientChannel channel,
      {grpc.CallOptions? options,
      core.Iterable<grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  async.Future<pb_video.ListVideosResponse> listVideos(pb_video.ListVideosRequest request, {grpc.CallOptions? options}) {
    return $createUnaryCall(_$listVideos, request, options: options);
  }

  async.Future<pb_video.GetVideoResponse> getVideo(pb_video.GetVideoRequest request, {grpc.CallOptions? options}) {
    return $createUnaryCall(_$getVideo, request, options: options);
  }
}

@pb.GrpcServiceName('video.VideoService')
abstract class VideoServiceBase extends grpc.Service {
  core.String get $name => 'video.VideoService';

  VideoServiceBase() {
    $addMethod(grpc.ServiceMethod<pb_video.ListVideosRequest, pb_video.ListVideosResponse>(
        'ListVideos',
        listVideos_Pre,
        false,
        false,
        (core.List<core.int> value) => pb_video.ListVideosRequest.fromBuffer(value),
        (pb_video.ListVideosResponse value) => value.writeToBuffer()));
    $addMethod(grpc.ServiceMethod<pb_video.GetVideoRequest, pb_video.GetVideoResponse>(
        'GetVideo',
        getVideo_Pre,
        false,
        false,
        (core.List<core.int> value) => pb_video.GetVideoRequest.fromBuffer(value),
        (pb_video.GetVideoResponse value) => value.writeToBuffer()));
  }

  async.Future<pb_video.ListVideosResponse> listVideos_Pre(grpc.ServiceCall call, async.Future<pb_video.ListVideosRequest> request) async {
    return listVideos(call, await request);
  }

  async.Future<pb_video.GetVideoResponse> getVideo_Pre(grpc.ServiceCall call, async.Future<pb_video.GetVideoRequest> request) async {
    return getVideo(call, await request);
  }

  async.Future<pb_video.ListVideosResponse> listVideos(grpc.ServiceCall call, pb_video.ListVideosRequest request);
  async.Future<pb_video.GetVideoResponse> getVideo(grpc.ServiceCall call, pb_video.GetVideoRequest request);
}
