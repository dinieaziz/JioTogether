//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nlp.proto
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

import 'riva_nlp.pb.dart' as $2;

export 'riva_nlp.pb.dart';

@$pb.GrpcServiceName('nvidia.riva.nlp.RivaLanguageUnderstanding')
class RivaLanguageUnderstandingClient extends $grpc.Client {
  static final _$classifyText = $grpc.ClientMethod<$2.TextClassRequest, $2.TextClassResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/ClassifyText',
      ($2.TextClassRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.TextClassResponse.fromBuffer(value));
  static final _$classifyTokens = $grpc.ClientMethod<$2.TokenClassRequest, $2.TokenClassResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/ClassifyTokens',
      ($2.TokenClassRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.TokenClassResponse.fromBuffer(value));
  static final _$transformText = $grpc.ClientMethod<$2.TextTransformRequest, $2.TextTransformResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/TransformText',
      ($2.TextTransformRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.TextTransformResponse.fromBuffer(value));
  static final _$analyzeEntities = $grpc.ClientMethod<$2.AnalyzeEntitiesRequest, $2.TokenClassResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/AnalyzeEntities',
      ($2.AnalyzeEntitiesRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.TokenClassResponse.fromBuffer(value));
  static final _$analyzeIntent = $grpc.ClientMethod<$2.AnalyzeIntentRequest, $2.AnalyzeIntentResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/AnalyzeIntent',
      ($2.AnalyzeIntentRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.AnalyzeIntentResponse.fromBuffer(value));
  static final _$punctuateText = $grpc.ClientMethod<$2.TextTransformRequest, $2.TextTransformResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/PunctuateText',
      ($2.TextTransformRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.TextTransformResponse.fromBuffer(value));
  static final _$naturalQuery = $grpc.ClientMethod<$2.NaturalQueryRequest, $2.NaturalQueryResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/NaturalQuery',
      ($2.NaturalQueryRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.NaturalQueryResponse.fromBuffer(value));
  static final _$getRivaNLPConfig = $grpc.ClientMethod<$2.RivaNLPConfigRequest, $2.RivaNLPConfigResponse>(
      '/nvidia.riva.nlp.RivaLanguageUnderstanding/GetRivaNLPConfig',
      ($2.RivaNLPConfigRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $2.RivaNLPConfigResponse.fromBuffer(value));

  RivaLanguageUnderstandingClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$2.TextClassResponse> classifyText($2.TextClassRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$classifyText, request, options: options);
  }

  $grpc.ResponseFuture<$2.TokenClassResponse> classifyTokens($2.TokenClassRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$classifyTokens, request, options: options);
  }

  $grpc.ResponseFuture<$2.TextTransformResponse> transformText($2.TextTransformRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$transformText, request, options: options);
  }

  $grpc.ResponseFuture<$2.TokenClassResponse> analyzeEntities($2.AnalyzeEntitiesRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$analyzeEntities, request, options: options);
  }

  $grpc.ResponseFuture<$2.AnalyzeIntentResponse> analyzeIntent($2.AnalyzeIntentRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$analyzeIntent, request, options: options);
  }

  $grpc.ResponseFuture<$2.TextTransformResponse> punctuateText($2.TextTransformRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$punctuateText, request, options: options);
  }

  $grpc.ResponseFuture<$2.NaturalQueryResponse> naturalQuery($2.NaturalQueryRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$naturalQuery, request, options: options);
  }

  $grpc.ResponseFuture<$2.RivaNLPConfigResponse> getRivaNLPConfig($2.RivaNLPConfigRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$getRivaNLPConfig, request, options: options);
  }
}

@$pb.GrpcServiceName('nvidia.riva.nlp.RivaLanguageUnderstanding')
abstract class RivaLanguageUnderstandingServiceBase extends $grpc.Service {
  $core.String get $name => 'nvidia.riva.nlp.RivaLanguageUnderstanding';

  RivaLanguageUnderstandingServiceBase() {
    $addMethod($grpc.ServiceMethod<$2.TextClassRequest, $2.TextClassResponse>(
        'ClassifyText',
        classifyText_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.TextClassRequest.fromBuffer(value),
        ($2.TextClassResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.TokenClassRequest, $2.TokenClassResponse>(
        'ClassifyTokens',
        classifyTokens_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.TokenClassRequest.fromBuffer(value),
        ($2.TokenClassResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.TextTransformRequest, $2.TextTransformResponse>(
        'TransformText',
        transformText_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.TextTransformRequest.fromBuffer(value),
        ($2.TextTransformResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.AnalyzeEntitiesRequest, $2.TokenClassResponse>(
        'AnalyzeEntities',
        analyzeEntities_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.AnalyzeEntitiesRequest.fromBuffer(value),
        ($2.TokenClassResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.AnalyzeIntentRequest, $2.AnalyzeIntentResponse>(
        'AnalyzeIntent',
        analyzeIntent_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.AnalyzeIntentRequest.fromBuffer(value),
        ($2.AnalyzeIntentResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.TextTransformRequest, $2.TextTransformResponse>(
        'PunctuateText',
        punctuateText_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.TextTransformRequest.fromBuffer(value),
        ($2.TextTransformResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.NaturalQueryRequest, $2.NaturalQueryResponse>(
        'NaturalQuery',
        naturalQuery_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.NaturalQueryRequest.fromBuffer(value),
        ($2.NaturalQueryResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$2.RivaNLPConfigRequest, $2.RivaNLPConfigResponse>(
        'GetRivaNLPConfig',
        getRivaNLPConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $2.RivaNLPConfigRequest.fromBuffer(value),
        ($2.RivaNLPConfigResponse value) => value.writeToBuffer()));
  }

  $async.Future<$2.TextClassResponse> classifyText_Pre($grpc.ServiceCall call, $async.Future<$2.TextClassRequest> request) async {
    return classifyText(call, await request);
  }

  $async.Future<$2.TokenClassResponse> classifyTokens_Pre($grpc.ServiceCall call, $async.Future<$2.TokenClassRequest> request) async {
    return classifyTokens(call, await request);
  }

  $async.Future<$2.TextTransformResponse> transformText_Pre($grpc.ServiceCall call, $async.Future<$2.TextTransformRequest> request) async {
    return transformText(call, await request);
  }

  $async.Future<$2.TokenClassResponse> analyzeEntities_Pre($grpc.ServiceCall call, $async.Future<$2.AnalyzeEntitiesRequest> request) async {
    return analyzeEntities(call, await request);
  }

  $async.Future<$2.AnalyzeIntentResponse> analyzeIntent_Pre($grpc.ServiceCall call, $async.Future<$2.AnalyzeIntentRequest> request) async {
    return analyzeIntent(call, await request);
  }

  $async.Future<$2.TextTransformResponse> punctuateText_Pre($grpc.ServiceCall call, $async.Future<$2.TextTransformRequest> request) async {
    return punctuateText(call, await request);
  }

  $async.Future<$2.NaturalQueryResponse> naturalQuery_Pre($grpc.ServiceCall call, $async.Future<$2.NaturalQueryRequest> request) async {
    return naturalQuery(call, await request);
  }

  $async.Future<$2.RivaNLPConfigResponse> getRivaNLPConfig_Pre($grpc.ServiceCall call, $async.Future<$2.RivaNLPConfigRequest> request) async {
    return getRivaNLPConfig(call, await request);
  }

  $async.Future<$2.TextClassResponse> classifyText($grpc.ServiceCall call, $2.TextClassRequest request);
  $async.Future<$2.TokenClassResponse> classifyTokens($grpc.ServiceCall call, $2.TokenClassRequest request);
  $async.Future<$2.TextTransformResponse> transformText($grpc.ServiceCall call, $2.TextTransformRequest request);
  $async.Future<$2.TokenClassResponse> analyzeEntities($grpc.ServiceCall call, $2.AnalyzeEntitiesRequest request);
  $async.Future<$2.AnalyzeIntentResponse> analyzeIntent($grpc.ServiceCall call, $2.AnalyzeIntentRequest request);
  $async.Future<$2.TextTransformResponse> punctuateText($grpc.ServiceCall call, $2.TextTransformRequest request);
  $async.Future<$2.NaturalQueryResponse> naturalQuery($grpc.ServiceCall call, $2.NaturalQueryRequest request);
  $async.Future<$2.RivaNLPConfigResponse> getRivaNLPConfig($grpc.ServiceCall call, $2.RivaNLPConfigRequest request);
}
