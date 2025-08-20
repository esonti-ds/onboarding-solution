// Generated code. Do not modify.
import 'dart:async' as async;
import 'dart:core' as core;

import 'package:grpc/service_api.dart' as grpc;
import 'package:protobuf/protobuf.dart' as pb;

import 'streaming_service.pb.dart' as pb_streaming;

export 'streaming_service.pb.dart';

@pb.GrpcServiceName('streaming.StreamingService')
class StreamingServiceClient extends grpc.Client {
  static final _$startStream = grpc.ClientMethod<pb_streaming.StreamRequest, pb_streaming.StreamResponse>(
      '/streaming.StreamingService/StartStream',
      (pb_streaming.StreamRequest value) => value.writeToBuffer(),
      (core.List<core.int> value) => pb_streaming.StreamResponse.fromBuffer(value));
  static final _$sendAnswer = grpc.ClientMethod<pb_streaming.AnswerRequest, pb_streaming.AnswerResponse>(
      '/streaming.StreamingService/SendAnswer',
      (pb_streaming.AnswerRequest value) => value.writeToBuffer(),
      (core.List<core.int> value) => pb_streaming.AnswerResponse.fromBuffer(value));
  static final _$sendICECandidate = grpc.ClientMethod<pb_streaming.ICECandidateRequest, pb_streaming.ICECandidateResponse>(
      '/streaming.StreamingService/SendICECandidate',
      (pb_streaming.ICECandidateRequest value) => value.writeToBuffer(),
      (core.List<core.int> value) => pb_streaming.ICECandidateResponse.fromBuffer(value));

  StreamingServiceClient(grpc.ClientChannel channel,
      {grpc.CallOptions? options,
      core.Iterable<grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  async.Future<pb_streaming.StreamResponse> startStream(pb_streaming.StreamRequest request, {grpc.CallOptions? options}) {
    return $createUnaryCall(_$startStream, request, options: options);
  }

  async.Future<pb_streaming.AnswerResponse> sendAnswer(pb_streaming.AnswerRequest request, {grpc.CallOptions? options}) {
    return $createUnaryCall(_$sendAnswer, request, options: options);
  }

  async.Future<pb_streaming.ICECandidateResponse> sendICECandidate(pb_streaming.ICECandidateRequest request, {grpc.CallOptions? options}) {
    return $createUnaryCall(_$sendICECandidate, request, options: options);
  }
}

@pb.GrpcServiceName('streaming.StreamingService')
abstract class StreamingServiceBase extends grpc.Service {
  core.String get $name => 'streaming.StreamingService';

  StreamingServiceBase() {
    $addMethod(grpc.ServiceMethod<pb_streaming.StreamRequest, pb_streaming.StreamResponse>(
        'StartStream',
        startStream_Pre,
        false,
        false,
        (core.List<core.int> value) => pb_streaming.StreamRequest.fromBuffer(value),
        (pb_streaming.StreamResponse value) => value.writeToBuffer()));
    $addMethod(grpc.ServiceMethod<pb_streaming.AnswerRequest, pb_streaming.AnswerResponse>(
        'SendAnswer',
        sendAnswer_Pre,
        false,
        false,
        (core.List<core.int> value) => pb_streaming.AnswerRequest.fromBuffer(value),
        (pb_streaming.AnswerResponse value) => value.writeToBuffer()));
    $addMethod(grpc.ServiceMethod<pb_streaming.ICECandidateRequest, pb_streaming.ICECandidateResponse>(
        'SendICECandidate',
        sendICECandidate_Pre,
        false,
        false,
        (core.List<core.int> value) => pb_streaming.ICECandidateRequest.fromBuffer(value),
        (pb_streaming.ICECandidateResponse value) => value.writeToBuffer()));
  }

  async.Future<pb_streaming.StreamResponse> startStream_Pre(grpc.ServiceCall call, async.Future<pb_streaming.StreamRequest> request) async {
    return startStream(call, await request);
  }

  async.Future<pb_streaming.AnswerResponse> sendAnswer_Pre(grpc.ServiceCall call, async.Future<pb_streaming.AnswerRequest> request) async {
    return sendAnswer(call, await request);
  }

  async.Future<pb_streaming.ICECandidateResponse> sendICECandidate_Pre(grpc.ServiceCall call, async.Future<pb_streaming.ICECandidateRequest> request) async {
    return sendICECandidate(call, await request);
  }

  async.Future<pb_streaming.StreamResponse> startStream(grpc.ServiceCall call, pb_streaming.StreamRequest request);
  async.Future<pb_streaming.AnswerResponse> sendAnswer(grpc.ServiceCall call, pb_streaming.AnswerRequest request);
  async.Future<pb_streaming.ICECandidateResponse> sendICECandidate(grpc.ServiceCall call, pb_streaming.ICECandidateRequest request);
}
