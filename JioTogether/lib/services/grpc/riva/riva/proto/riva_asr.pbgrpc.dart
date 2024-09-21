//
//  Generated code. Do not modify.
//  source: riva/proto/riva_asr.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'riva_asr.pb.dart' as $1;

export 'riva_asr.pb.dart';

@$pb.GrpcServiceName('nvidia.riva.asr.RivaSpeechRecognition')
class RivaSpeechRecognitionClient extends $grpc.Client {
  static final _$recognize = $grpc.ClientMethod<$1.RecognizeRequest, $1.RecognizeResponse>(
      '/nvidia.riva.asr.RivaSpeechRecognition/Recognize',
      ($1.RecognizeRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.RecognizeResponse.fromBuffer(value));
  static final _$streamingRecognize = $grpc.ClientMethod<$1.StreamingRecognizeRequest, $1.StreamingRecognizeResponse>(
      '/nvidia.riva.asr.RivaSpeechRecognition/StreamingRecognize',
      ($1.StreamingRecognizeRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.StreamingRecognizeResponse.fromBuffer(value));
  static final _$getRivaSpeechRecognitionConfig = $grpc.ClientMethod<$1.RivaSpeechRecognitionConfigRequest, $1.RivaSpeechRecognitionConfigResponse>(
      '/nvidia.riva.asr.RivaSpeechRecognition/GetRivaSpeechRecognitionConfig',
      ($1.RivaSpeechRecognitionConfigRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $1.RivaSpeechRecognitionConfigResponse.fromBuffer(value));

  RivaSpeechRecognitionClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$1.RecognizeResponse> recognize($1.RecognizeRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$recognize, request, options: options);
  }

  $grpc.ResponseStream<$1.StreamingRecognizeResponse> streamingRecognize($async.Stream<$1.StreamingRecognizeRequest> request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$streamingRecognize, request, options: options);
  }

  $grpc.ResponseFuture<$1.RivaSpeechRecognitionConfigResponse> getRivaSpeechRecognitionConfig($1.RivaSpeechRecognitionConfigRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getRivaSpeechRecognitionConfig, request, options: options);
  }
}

@$pb.GrpcServiceName('nvidia.riva.asr.RivaSpeechRecognition')
abstract class RivaSpeechRecognitionServiceBase extends $grpc.Service {
  $core.String get $name => 'nvidia.riva.asr.RivaSpeechRecognition';

  RivaSpeechRecognitionServiceBase() {
    $addMethod($grpc.ServiceMethod<$1.RecognizeRequest, $1.RecognizeResponse>(
        'Recognize',
        recognize_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.RecognizeRequest.fromBuffer(value),
        ($1.RecognizeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.StreamingRecognizeRequest, $1.StreamingRecognizeResponse>(
        'StreamingRecognize',
        streamingRecognize,
        true,
        true,
        ($core.List<$core.int> value) => $1.StreamingRecognizeRequest.fromBuffer(value),
        ($1.StreamingRecognizeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$1.RivaSpeechRecognitionConfigRequest, $1.RivaSpeechRecognitionConfigResponse>(
        'GetRivaSpeechRecognitionConfig',
        getRivaSpeechRecognitionConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $1.RivaSpeechRecognitionConfigRequest.fromBuffer(value),
        ($1.RivaSpeechRecognitionConfigResponse value) => value.writeToBuffer()));
  }

  $async.Future<$1.RecognizeResponse> recognize_Pre($grpc.ServiceCall call, $async.Future<$1.RecognizeRequest> request) async {
    return recognize(call, await request);
  }

  $async.Future<$1.RivaSpeechRecognitionConfigResponse> getRivaSpeechRecognitionConfig_Pre($grpc.ServiceCall call, $async.Future<$1.RivaSpeechRecognitionConfigRequest> request) async {
    return getRivaSpeechRecognitionConfig(call, await request);
  }

  $async.Future<$1.RecognizeResponse> recognize($grpc.ServiceCall call, $1.RecognizeRequest request);
  $async.Stream<$1.StreamingRecognizeResponse> streamingRecognize($grpc.ServiceCall call, $async.Stream<$1.StreamingRecognizeRequest> request);
  $async.Future<$1.RivaSpeechRecognitionConfigResponse> getRivaSpeechRecognitionConfig($grpc.ServiceCall call, $1.RivaSpeechRecognitionConfigRequest request);
}
