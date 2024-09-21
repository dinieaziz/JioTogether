//
//  Generated code. Do not modify.
//  source: riva/proto/riva_tts.proto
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

import 'riva_tts.pb.dart' as $3;

export 'riva_tts.pb.dart';

@$pb.GrpcServiceName('nvidia.riva.tts.RivaSpeechSynthesis')
class RivaSpeechSynthesisClient extends $grpc.Client {
  static final _$synthesize = $grpc.ClientMethod<$3.SynthesizeSpeechRequest, $3.SynthesizeSpeechResponse>(
      '/nvidia.riva.tts.RivaSpeechSynthesis/Synthesize',
      ($3.SynthesizeSpeechRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.SynthesizeSpeechResponse.fromBuffer(value));
  static final _$synthesizeOnline = $grpc.ClientMethod<$3.SynthesizeSpeechRequest, $3.SynthesizeSpeechResponse>(
      '/nvidia.riva.tts.RivaSpeechSynthesis/SynthesizeOnline',
      ($3.SynthesizeSpeechRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.SynthesizeSpeechResponse.fromBuffer(value));
  static final _$getRivaSynthesisConfig = $grpc.ClientMethod<$3.RivaSynthesisConfigRequest, $3.RivaSynthesisConfigResponse>(
      '/nvidia.riva.tts.RivaSpeechSynthesis/GetRivaSynthesisConfig',
      ($3.RivaSynthesisConfigRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $3.RivaSynthesisConfigResponse.fromBuffer(value));

  RivaSpeechSynthesisClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$3.SynthesizeSpeechResponse> synthesize($3.SynthesizeSpeechRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$synthesize, request, options: options);
  }

  $grpc.ResponseStream<$3.SynthesizeSpeechResponse> synthesizeOnline($3.SynthesizeSpeechRequest request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$synthesizeOnline, $async.Stream.fromIterable([request]), options: options);
  }

  $grpc.ResponseFuture<$3.RivaSynthesisConfigResponse> getRivaSynthesisConfig($3.RivaSynthesisConfigRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getRivaSynthesisConfig, request, options: options);
  }
}

@$pb.GrpcServiceName('nvidia.riva.tts.RivaSpeechSynthesis')
abstract class RivaSpeechSynthesisServiceBase extends $grpc.Service {
  $core.String get $name => 'nvidia.riva.tts.RivaSpeechSynthesis';

  RivaSpeechSynthesisServiceBase() {
    $addMethod($grpc.ServiceMethod<$3.SynthesizeSpeechRequest, $3.SynthesizeSpeechResponse>(
        'Synthesize',
        synthesize_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.SynthesizeSpeechRequest.fromBuffer(value),
        ($3.SynthesizeSpeechResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$3.SynthesizeSpeechRequest, $3.SynthesizeSpeechResponse>(
        'SynthesizeOnline',
        synthesizeOnline_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $3.SynthesizeSpeechRequest.fromBuffer(value),
        ($3.SynthesizeSpeechResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$3.RivaSynthesisConfigRequest, $3.RivaSynthesisConfigResponse>(
        'GetRivaSynthesisConfig',
        getRivaSynthesisConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $3.RivaSynthesisConfigRequest.fromBuffer(value),
        ($3.RivaSynthesisConfigResponse value) => value.writeToBuffer()));
  }

  $async.Future<$3.SynthesizeSpeechResponse> synthesize_Pre($grpc.ServiceCall call, $async.Future<$3.SynthesizeSpeechRequest> request) async {
    return synthesize(call, await request);
  }

  $async.Stream<$3.SynthesizeSpeechResponse> synthesizeOnline_Pre($grpc.ServiceCall call, $async.Future<$3.SynthesizeSpeechRequest> request) async* {
    yield* synthesizeOnline(call, await request);
  }

  $async.Future<$3.RivaSynthesisConfigResponse> getRivaSynthesisConfig_Pre($grpc.ServiceCall call, $async.Future<$3.RivaSynthesisConfigRequest> request) async {
    return getRivaSynthesisConfig(call, await request);
  }

  $async.Future<$3.SynthesizeSpeechResponse> synthesize($grpc.ServiceCall call, $3.SynthesizeSpeechRequest request);
  $async.Stream<$3.SynthesizeSpeechResponse> synthesizeOnline($grpc.ServiceCall call, $3.SynthesizeSpeechRequest request);
  $async.Future<$3.RivaSynthesisConfigResponse> getRivaSynthesisConfig($grpc.ServiceCall call, $3.RivaSynthesisConfigRequest request);
}
