//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nmt.proto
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

import 'riva_nmt.pb.dart' as $4;

export 'riva_nmt.pb.dart';

@$pb.GrpcServiceName('nvidia.riva.nmt.RivaTranslation')
class RivaTranslationClient extends $grpc.Client {
  static final _$translateText = $grpc.ClientMethod<$4.TranslateTextRequest, $4.TranslateTextResponse>(
      '/nvidia.riva.nmt.RivaTranslation/TranslateText',
      ($4.TranslateTextRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.TranslateTextResponse.fromBuffer(value));
  static final _$listSupportedLanguagePairs = $grpc.ClientMethod<$4.AvailableLanguageRequest, $4.AvailableLanguageResponse>(
      '/nvidia.riva.nmt.RivaTranslation/ListSupportedLanguagePairs',
      ($4.AvailableLanguageRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.AvailableLanguageResponse.fromBuffer(value));
  static final _$streamingTranslateSpeechToText = $grpc.ClientMethod<$4.StreamingTranslateSpeechToTextRequest, $4.StreamingTranslateSpeechToTextResponse>(
      '/nvidia.riva.nmt.RivaTranslation/StreamingTranslateSpeechToText',
      ($4.StreamingTranslateSpeechToTextRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.StreamingTranslateSpeechToTextResponse.fromBuffer(value));
  static final _$streamingTranslateSpeechToSpeech = $grpc.ClientMethod<$4.StreamingTranslateSpeechToSpeechRequest, $4.StreamingTranslateSpeechToSpeechResponse>(
      '/nvidia.riva.nmt.RivaTranslation/StreamingTranslateSpeechToSpeech',
      ($4.StreamingTranslateSpeechToSpeechRequest value) => value.writeToBuffer(),
      ($core.List<$core.int> value) => $4.StreamingTranslateSpeechToSpeechResponse.fromBuffer(value));

  RivaTranslationClient($grpc.ClientChannel channel,
      {$grpc.CallOptions? options,
      $core.Iterable<$grpc.ClientInterceptor>? interceptors})
      : super(channel, options: options,
        interceptors: interceptors);

  $grpc.ResponseFuture<$4.TranslateTextResponse> translateText($4.TranslateTextRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$translateText, request, options: options);
  }

  $grpc.ResponseFuture<$4.AvailableLanguageResponse> listSupportedLanguagePairs($4.AvailableLanguageRequest request, {$grpc.CallOptions? options}) {
    return $createUnaryCall(_$listSupportedLanguagePairs, request, options: options);
  }

  $grpc.ResponseStream<$4.StreamingTranslateSpeechToTextResponse> streamingTranslateSpeechToText($async.Stream<$4.StreamingTranslateSpeechToTextRequest> request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$streamingTranslateSpeechToText, request, options: options);
  }

  $grpc.ResponseStream<$4.StreamingTranslateSpeechToSpeechResponse> streamingTranslateSpeechToSpeech($async.Stream<$4.StreamingTranslateSpeechToSpeechRequest> request, {$grpc.CallOptions? options}) {
    return $createStreamingCall(_$streamingTranslateSpeechToSpeech, request, options: options);
  }
}

@$pb.GrpcServiceName('nvidia.riva.nmt.RivaTranslation')
abstract class RivaTranslationServiceBase extends $grpc.Service {
  $core.String get $name => 'nvidia.riva.nmt.RivaTranslation';

  RivaTranslationServiceBase() {
    $addMethod($grpc.ServiceMethod<$4.TranslateTextRequest, $4.TranslateTextResponse>(
        'TranslateText',
        translateText_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $4.TranslateTextRequest.fromBuffer(value),
        ($4.TranslateTextResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$4.AvailableLanguageRequest, $4.AvailableLanguageResponse>(
        'ListSupportedLanguagePairs',
        listSupportedLanguagePairs_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $4.AvailableLanguageRequest.fromBuffer(value),
        ($4.AvailableLanguageResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$4.StreamingTranslateSpeechToTextRequest, $4.StreamingTranslateSpeechToTextResponse>(
        'StreamingTranslateSpeechToText',
        streamingTranslateSpeechToText,
        true,
        true,
        ($core.List<$core.int> value) => $4.StreamingTranslateSpeechToTextRequest.fromBuffer(value),
        ($4.StreamingTranslateSpeechToTextResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$4.StreamingTranslateSpeechToSpeechRequest, $4.StreamingTranslateSpeechToSpeechResponse>(
        'StreamingTranslateSpeechToSpeech',
        streamingTranslateSpeechToSpeech,
        true,
        true,
        ($core.List<$core.int> value) => $4.StreamingTranslateSpeechToSpeechRequest.fromBuffer(value),
        ($4.StreamingTranslateSpeechToSpeechResponse value) => value.writeToBuffer()));
  }

  $async.Future<$4.TranslateTextResponse> translateText_Pre($grpc.ServiceCall call, $async.Future<$4.TranslateTextRequest> request) async {
    return translateText(call, await request);
  }

  $async.Future<$4.AvailableLanguageResponse> listSupportedLanguagePairs_Pre($grpc.ServiceCall call, $async.Future<$4.AvailableLanguageRequest> request) async {
    return listSupportedLanguagePairs(call, await request);
  }

  $async.Future<$4.TranslateTextResponse> translateText($grpc.ServiceCall call, $4.TranslateTextRequest request);
  $async.Future<$4.AvailableLanguageResponse> listSupportedLanguagePairs($grpc.ServiceCall call, $4.AvailableLanguageRequest request);
  $async.Stream<$4.StreamingTranslateSpeechToTextResponse> streamingTranslateSpeechToText($grpc.ServiceCall call, $async.Stream<$4.StreamingTranslateSpeechToTextRequest> request);
  $async.Stream<$4.StreamingTranslateSpeechToSpeechResponse> streamingTranslateSpeechToSpeech($grpc.ServiceCall call, $async.Stream<$4.StreamingTranslateSpeechToSpeechRequest> request);
}
