//
//  Generated code. Do not modify.
//  source: riva/proto/riva_asr.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'riva_audio.pbenum.dart' as $6;
import 'riva_common.pb.dart' as $5;

class RivaSpeechRecognitionConfigRequest extends $pb.GeneratedMessage {
  factory RivaSpeechRecognitionConfigRequest({
    $core.String? modelName,
  }) {
    final $result = create();
    if (modelName != null) {
      $result.modelName = modelName;
    }
    return $result;
  }
  RivaSpeechRecognitionConfigRequest._() : super();
  factory RivaSpeechRecognitionConfigRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSpeechRecognitionConfigRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSpeechRecognitionConfigRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigRequest clone() => RivaSpeechRecognitionConfigRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigRequest copyWith(void Function(RivaSpeechRecognitionConfigRequest) updates) => super.copyWith((message) => updates(message as RivaSpeechRecognitionConfigRequest)) as RivaSpeechRecognitionConfigRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigRequest create() => RivaSpeechRecognitionConfigRequest._();
  RivaSpeechRecognitionConfigRequest createEmptyInstance() => create();
  static $pb.PbList<RivaSpeechRecognitionConfigRequest> createRepeated() => $pb.PbList<RivaSpeechRecognitionConfigRequest>();
  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSpeechRecognitionConfigRequest>(create);
  static RivaSpeechRecognitionConfigRequest? _defaultInstance;

  /// If model is specified only return config for model, otherwise return all
  /// configs.
  @$pb.TagNumber(1)
  $core.String get modelName => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelName($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasModelName() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelName() => clearField(1);
}

class RivaSpeechRecognitionConfigResponse_Config extends $pb.GeneratedMessage {
  factory RivaSpeechRecognitionConfigResponse_Config({
    $core.String? modelName,
    $core.Map<$core.String, $core.String>? parameters,
  }) {
    final $result = create();
    if (modelName != null) {
      $result.modelName = modelName;
    }
    if (parameters != null) {
      $result.parameters.addAll(parameters);
    }
    return $result;
  }
  RivaSpeechRecognitionConfigResponse_Config._() : super();
  factory RivaSpeechRecognitionConfigResponse_Config.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSpeechRecognitionConfigResponse_Config.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSpeechRecognitionConfigResponse.Config', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'parameters', entryClassName: 'RivaSpeechRecognitionConfigResponse.Config.ParametersEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('nvidia.riva.asr'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigResponse_Config clone() => RivaSpeechRecognitionConfigResponse_Config()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigResponse_Config copyWith(void Function(RivaSpeechRecognitionConfigResponse_Config) updates) => super.copyWith((message) => updates(message as RivaSpeechRecognitionConfigResponse_Config)) as RivaSpeechRecognitionConfigResponse_Config;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigResponse_Config create() => RivaSpeechRecognitionConfigResponse_Config._();
  RivaSpeechRecognitionConfigResponse_Config createEmptyInstance() => create();
  static $pb.PbList<RivaSpeechRecognitionConfigResponse_Config> createRepeated() => $pb.PbList<RivaSpeechRecognitionConfigResponse_Config>();
  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigResponse_Config getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSpeechRecognitionConfigResponse_Config>(create);
  static RivaSpeechRecognitionConfigResponse_Config? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get modelName => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelName($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasModelName() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelName() => clearField(1);

  @$pb.TagNumber(2)
  $core.Map<$core.String, $core.String> get parameters => $_getMap(1);
}

class RivaSpeechRecognitionConfigResponse extends $pb.GeneratedMessage {
  factory RivaSpeechRecognitionConfigResponse({
    $core.Iterable<RivaSpeechRecognitionConfigResponse_Config>? modelConfig,
  }) {
    final $result = create();
    if (modelConfig != null) {
      $result.modelConfig.addAll(modelConfig);
    }
    return $result;
  }
  RivaSpeechRecognitionConfigResponse._() : super();
  factory RivaSpeechRecognitionConfigResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSpeechRecognitionConfigResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSpeechRecognitionConfigResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pc<RivaSpeechRecognitionConfigResponse_Config>(1, _omitFieldNames ? '' : 'modelConfig', $pb.PbFieldType.PM, subBuilder: RivaSpeechRecognitionConfigResponse_Config.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigResponse clone() => RivaSpeechRecognitionConfigResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSpeechRecognitionConfigResponse copyWith(void Function(RivaSpeechRecognitionConfigResponse) updates) => super.copyWith((message) => updates(message as RivaSpeechRecognitionConfigResponse)) as RivaSpeechRecognitionConfigResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigResponse create() => RivaSpeechRecognitionConfigResponse._();
  RivaSpeechRecognitionConfigResponse createEmptyInstance() => create();
  static $pb.PbList<RivaSpeechRecognitionConfigResponse> createRepeated() => $pb.PbList<RivaSpeechRecognitionConfigResponse>();
  @$core.pragma('dart2js:noInline')
  static RivaSpeechRecognitionConfigResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSpeechRecognitionConfigResponse>(create);
  static RivaSpeechRecognitionConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<RivaSpeechRecognitionConfigResponse_Config> get modelConfig => $_getList(0);
}

///
///  RecognizeRequest is used for batch processing of a single audio recording.
class RecognizeRequest extends $pb.GeneratedMessage {
  factory RecognizeRequest({
    RecognitionConfig? config,
    $core.List<$core.int>? audio,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (config != null) {
      $result.config = config;
    }
    if (audio != null) {
      $result.audio = audio;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  RecognizeRequest._() : super();
  factory RecognizeRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RecognizeRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RecognizeRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOM<RecognitionConfig>(1, _omitFieldNames ? '' : 'config', subBuilder: RecognitionConfig.create)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'audio', $pb.PbFieldType.OY)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RecognizeRequest clone() => RecognizeRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RecognizeRequest copyWith(void Function(RecognizeRequest) updates) => super.copyWith((message) => updates(message as RecognizeRequest)) as RecognizeRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RecognizeRequest create() => RecognizeRequest._();
  RecognizeRequest createEmptyInstance() => create();
  static $pb.PbList<RecognizeRequest> createRepeated() => $pb.PbList<RecognizeRequest>();
  @$core.pragma('dart2js:noInline')
  static RecognizeRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecognizeRequest>(create);
  static RecognizeRequest? _defaultInstance;

  /// Provides information to recognizer that specifies how to process the
  /// request.
  @$pb.TagNumber(1)
  RecognitionConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(RecognitionConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => clearField(1);
  @$pb.TagNumber(1)
  RecognitionConfig ensureConfig() => $_ensure(0);

  /// The raw audio data to be processed. The audio bytes must be encoded as
  /// specified in `RecognitionConfig`.
  @$pb.TagNumber(2)
  $core.List<$core.int> get audio => $_getN(1);
  @$pb.TagNumber(2)
  set audio($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAudio() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudio() => clearField(2);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(2);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(2);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(2);
}

enum StreamingRecognizeRequest_StreamingRequest {
  streamingConfig, 
  audioContent, 
  notSet
}

///
///  A StreamingRecognizeRequest is used to configure and stream audio content to
///  the Riva ASR Service. The first message sent must include only a
///  StreamingRecognitionConfig. Subsequent messages sent in the stream must
///  contain only raw bytes of the audio to be recognized.
class StreamingRecognizeRequest extends $pb.GeneratedMessage {
  factory StreamingRecognizeRequest({
    StreamingRecognitionConfig? streamingConfig,
    $core.List<$core.int>? audioContent,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (streamingConfig != null) {
      $result.streamingConfig = streamingConfig;
    }
    if (audioContent != null) {
      $result.audioContent = audioContent;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  StreamingRecognizeRequest._() : super();
  factory StreamingRecognizeRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingRecognizeRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, StreamingRecognizeRequest_StreamingRequest> _StreamingRecognizeRequest_StreamingRequestByTag = {
    1 : StreamingRecognizeRequest_StreamingRequest.streamingConfig,
    2 : StreamingRecognizeRequest_StreamingRequest.audioContent,
    0 : StreamingRecognizeRequest_StreamingRequest.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingRecognizeRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<StreamingRecognitionConfig>(1, _omitFieldNames ? '' : 'streamingConfig', subBuilder: StreamingRecognitionConfig.create)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'audioContent', $pb.PbFieldType.OY)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingRecognizeRequest clone() => StreamingRecognizeRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingRecognizeRequest copyWith(void Function(StreamingRecognizeRequest) updates) => super.copyWith((message) => updates(message as StreamingRecognizeRequest)) as StreamingRecognizeRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingRecognizeRequest create() => StreamingRecognizeRequest._();
  StreamingRecognizeRequest createEmptyInstance() => create();
  static $pb.PbList<StreamingRecognizeRequest> createRepeated() => $pb.PbList<StreamingRecognizeRequest>();
  @$core.pragma('dart2js:noInline')
  static StreamingRecognizeRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingRecognizeRequest>(create);
  static StreamingRecognizeRequest? _defaultInstance;

  StreamingRecognizeRequest_StreamingRequest whichStreamingRequest() => _StreamingRecognizeRequest_StreamingRequestByTag[$_whichOneof(0)]!;
  void clearStreamingRequest() => clearField($_whichOneof(0));

  /// Provides information to the recognizer that specifies how to process the
  /// request. The first `StreamingRecognizeRequest` message must contain a
  /// `streaming_config`  message.
  @$pb.TagNumber(1)
  StreamingRecognitionConfig get streamingConfig => $_getN(0);
  @$pb.TagNumber(1)
  set streamingConfig(StreamingRecognitionConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasStreamingConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearStreamingConfig() => clearField(1);
  @$pb.TagNumber(1)
  StreamingRecognitionConfig ensureStreamingConfig() => $_ensure(0);

  /// The audio data to be recognized. Sequential chunks of audio data are sent
  /// in sequential `StreamingRecognizeRequest` messages. The first
  /// `StreamingRecognizeRequest` message must not contain `audio` data
  /// and all subsequent `StreamingRecognizeRequest` messages must contain
  /// `audio` data. The audio bytes must be encoded as specified in
  /// `RecognitionConfig`.
  @$pb.TagNumber(2)
  $core.List<$core.int> get audioContent => $_getN(1);
  @$pb.TagNumber(2)
  set audioContent($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAudioContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudioContent() => clearField(2);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding responses.
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(2);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(2);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(2);
}

///
///  EndpointingConfig is used for configuring different fields related to start
///  or end of utterance
class EndpointingConfig extends $pb.GeneratedMessage {
  factory EndpointingConfig({
    $core.int? startHistory,
    $core.double? startThreshold,
    $core.int? stopHistory,
    $core.double? stopThreshold,
    $core.int? stopHistoryEou,
    $core.double? stopThresholdEou,
  }) {
    final $result = create();
    if (startHistory != null) {
      $result.startHistory = startHistory;
    }
    if (startThreshold != null) {
      $result.startThreshold = startThreshold;
    }
    if (stopHistory != null) {
      $result.stopHistory = stopHistory;
    }
    if (stopThreshold != null) {
      $result.stopThreshold = stopThreshold;
    }
    if (stopHistoryEou != null) {
      $result.stopHistoryEou = stopHistoryEou;
    }
    if (stopThresholdEou != null) {
      $result.stopThresholdEou = stopThresholdEou;
    }
    return $result;
  }
  EndpointingConfig._() : super();
  factory EndpointingConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory EndpointingConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'EndpointingConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'startHistory', $pb.PbFieldType.O3)
    ..a<$core.double>(2, _omitFieldNames ? '' : 'startThreshold', $pb.PbFieldType.OF)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'stopHistory', $pb.PbFieldType.O3)
    ..a<$core.double>(4, _omitFieldNames ? '' : 'stopThreshold', $pb.PbFieldType.OF)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'stopHistoryEou', $pb.PbFieldType.O3)
    ..a<$core.double>(6, _omitFieldNames ? '' : 'stopThresholdEou', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  EndpointingConfig clone() => EndpointingConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  EndpointingConfig copyWith(void Function(EndpointingConfig) updates) => super.copyWith((message) => updates(message as EndpointingConfig)) as EndpointingConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EndpointingConfig create() => EndpointingConfig._();
  EndpointingConfig createEmptyInstance() => create();
  static $pb.PbList<EndpointingConfig> createRepeated() => $pb.PbList<EndpointingConfig>();
  @$core.pragma('dart2js:noInline')
  static EndpointingConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<EndpointingConfig>(create);
  static EndpointingConfig? _defaultInstance;

  /// `start_history` is the size of the window, in milliseconds, used to
  /// detect start of utterance.
  /// `start_threshold` is the percentage threshold used to detect start of
  /// utterance. (0.0 to 1.0)
  /// If `start_threshold` of `start_history` ms of the acoustic model output
  /// have non-blank tokens, start of utterance is detected.
  @$pb.TagNumber(1)
  $core.int get startHistory => $_getIZ(0);
  @$pb.TagNumber(1)
  set startHistory($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasStartHistory() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartHistory() => clearField(1);

  @$pb.TagNumber(2)
  $core.double get startThreshold => $_getN(1);
  @$pb.TagNumber(2)
  set startThreshold($core.double v) { $_setFloat(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasStartThreshold() => $_has(1);
  @$pb.TagNumber(2)
  void clearStartThreshold() => clearField(2);

  /// `stop_history` is the size of the window, in milliseconds, used to
  /// detect end of utterance.
  /// `stop_threshold` is the percentage threshold used to detect end of
  /// utterance. (0.0 to 1.0)
  /// If `stop_threshold` of `stop_history` ms of the acoustic model output have
  /// non-blank tokens, end of utterance is detected and decoder will be reset.
  @$pb.TagNumber(3)
  $core.int get stopHistory => $_getIZ(2);
  @$pb.TagNumber(3)
  set stopHistory($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasStopHistory() => $_has(2);
  @$pb.TagNumber(3)
  void clearStopHistory() => clearField(3);

  @$pb.TagNumber(4)
  $core.double get stopThreshold => $_getN(3);
  @$pb.TagNumber(4)
  set stopThreshold($core.double v) { $_setFloat(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasStopThreshold() => $_has(3);
  @$pb.TagNumber(4)
  void clearStopThreshold() => clearField(4);

  /// `stop_history_eou` and `stop_threshold_eou` are used for 2-pass end of utterance.
  /// `stop_history_eou` is the size of the window, in milliseconds, used to
  /// trigger 1st pass of end of utterance and generate a partial transcript
  /// with stability of 1. (stop_history_eou < stop_history)
  /// `stop_threshold_eou` is the percentage threshold used to trigger 1st
  /// pass of end of utterance. (0.0 to 1.0)
  /// If `stop_threshold_eou` of `stop_history_eou` ms of the acoustic model
  /// output have non-blank tokens, 1st pass of end of utterance is triggered.
  @$pb.TagNumber(5)
  $core.int get stopHistoryEou => $_getIZ(4);
  @$pb.TagNumber(5)
  set stopHistoryEou($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasStopHistoryEou() => $_has(4);
  @$pb.TagNumber(5)
  void clearStopHistoryEou() => clearField(5);

  @$pb.TagNumber(6)
  $core.double get stopThresholdEou => $_getN(5);
  @$pb.TagNumber(6)
  set stopThresholdEou($core.double v) { $_setFloat(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasStopThresholdEou() => $_has(5);
  @$pb.TagNumber(6)
  void clearStopThresholdEou() => clearField(6);
}

/// Provides information to the recognizer that specifies how to process the
/// request
class RecognitionConfig extends $pb.GeneratedMessage {
  factory RecognitionConfig({
    $6.AudioEncoding? encoding,
    $core.int? sampleRateHertz,
    $core.String? languageCode,
    $core.int? maxAlternatives,
    $core.bool? profanityFilter,
    $core.Iterable<SpeechContext>? speechContexts,
    $core.int? audioChannelCount,
    $core.bool? enableWordTimeOffsets,
    $core.bool? enableAutomaticPunctuation,
    $core.bool? enableSeparateRecognitionPerChannel,
    $core.String? model,
    $core.bool? verbatimTranscripts,
    SpeakerDiarizationConfig? diarizationConfig,
    $core.Map<$core.String, $core.String>? customConfiguration,
    EndpointingConfig? endpointingConfig,
  }) {
    final $result = create();
    if (encoding != null) {
      $result.encoding = encoding;
    }
    if (sampleRateHertz != null) {
      $result.sampleRateHertz = sampleRateHertz;
    }
    if (languageCode != null) {
      $result.languageCode = languageCode;
    }
    if (maxAlternatives != null) {
      $result.maxAlternatives = maxAlternatives;
    }
    if (profanityFilter != null) {
      $result.profanityFilter = profanityFilter;
    }
    if (speechContexts != null) {
      $result.speechContexts.addAll(speechContexts);
    }
    if (audioChannelCount != null) {
      $result.audioChannelCount = audioChannelCount;
    }
    if (enableWordTimeOffsets != null) {
      $result.enableWordTimeOffsets = enableWordTimeOffsets;
    }
    if (enableAutomaticPunctuation != null) {
      $result.enableAutomaticPunctuation = enableAutomaticPunctuation;
    }
    if (enableSeparateRecognitionPerChannel != null) {
      $result.enableSeparateRecognitionPerChannel = enableSeparateRecognitionPerChannel;
    }
    if (model != null) {
      $result.model = model;
    }
    if (verbatimTranscripts != null) {
      $result.verbatimTranscripts = verbatimTranscripts;
    }
    if (diarizationConfig != null) {
      $result.diarizationConfig = diarizationConfig;
    }
    if (customConfiguration != null) {
      $result.customConfiguration.addAll(customConfiguration);
    }
    if (endpointingConfig != null) {
      $result.endpointingConfig = endpointingConfig;
    }
    return $result;
  }
  RecognitionConfig._() : super();
  factory RecognitionConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RecognitionConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RecognitionConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..e<$6.AudioEncoding>(1, _omitFieldNames ? '' : 'encoding', $pb.PbFieldType.OE, defaultOrMaker: $6.AudioEncoding.ENCODING_UNSPECIFIED, valueOf: $6.AudioEncoding.valueOf, enumValues: $6.AudioEncoding.values)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'sampleRateHertz', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'languageCode')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'maxAlternatives', $pb.PbFieldType.O3)
    ..aOB(5, _omitFieldNames ? '' : 'profanityFilter')
    ..pc<SpeechContext>(6, _omitFieldNames ? '' : 'speechContexts', $pb.PbFieldType.PM, subBuilder: SpeechContext.create)
    ..a<$core.int>(7, _omitFieldNames ? '' : 'audioChannelCount', $pb.PbFieldType.O3)
    ..aOB(8, _omitFieldNames ? '' : 'enableWordTimeOffsets')
    ..aOB(11, _omitFieldNames ? '' : 'enableAutomaticPunctuation')
    ..aOB(12, _omitFieldNames ? '' : 'enableSeparateRecognitionPerChannel')
    ..aOS(13, _omitFieldNames ? '' : 'model')
    ..aOB(14, _omitFieldNames ? '' : 'verbatimTranscripts')
    ..aOM<SpeakerDiarizationConfig>(19, _omitFieldNames ? '' : 'diarizationConfig', subBuilder: SpeakerDiarizationConfig.create)
    ..m<$core.String, $core.String>(24, _omitFieldNames ? '' : 'customConfiguration', entryClassName: 'RecognitionConfig.CustomConfigurationEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('nvidia.riva.asr'))
    ..aOM<EndpointingConfig>(25, _omitFieldNames ? '' : 'endpointingConfig', subBuilder: EndpointingConfig.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RecognitionConfig clone() => RecognitionConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RecognitionConfig copyWith(void Function(RecognitionConfig) updates) => super.copyWith((message) => updates(message as RecognitionConfig)) as RecognitionConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RecognitionConfig create() => RecognitionConfig._();
  RecognitionConfig createEmptyInstance() => create();
  static $pb.PbList<RecognitionConfig> createRepeated() => $pb.PbList<RecognitionConfig>();
  @$core.pragma('dart2js:noInline')
  static RecognitionConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecognitionConfig>(create);
  static RecognitionConfig? _defaultInstance;

  ///  The encoding of the audio data sent in the request.
  ///
  ///  All encodings support only 1 channel (mono) audio.
  @$pb.TagNumber(1)
  $6.AudioEncoding get encoding => $_getN(0);
  @$pb.TagNumber(1)
  set encoding($6.AudioEncoding v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasEncoding() => $_has(0);
  @$pb.TagNumber(1)
  void clearEncoding() => clearField(1);

  ///   The sample rate in hertz (Hz) of the audio data sent in the
  ///  `RecognizeRequest` or `StreamingRecognizeRequest` messages.
  ///   The Riva server will automatically down-sample/up-sample the audio to
  ///   match the ASR acoustic model sample rate. The sample rate value below 8kHz
  ///   will not produce any meaningful output.
  @$pb.TagNumber(2)
  $core.int get sampleRateHertz => $_getIZ(1);
  @$pb.TagNumber(2)
  set sampleRateHertz($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSampleRateHertz() => $_has(1);
  @$pb.TagNumber(2)
  void clearSampleRateHertz() => clearField(2);

  /// Required. The language of the supplied audio as a
  /// [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag.
  /// Example: "en-US".
  @$pb.TagNumber(3)
  $core.String get languageCode => $_getSZ(2);
  @$pb.TagNumber(3)
  set languageCode($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLanguageCode() => $_has(2);
  @$pb.TagNumber(3)
  void clearLanguageCode() => clearField(3);

  /// Maximum number of recognition hypotheses to be returned.
  /// Specifically, the maximum number of `SpeechRecognizeAlternative` messages
  /// within each `SpeechRecognizeResult`.
  /// The server may return fewer than `max_alternatives`.
  /// If omitted, will return a maximum of one.
  @$pb.TagNumber(4)
  $core.int get maxAlternatives => $_getIZ(3);
  @$pb.TagNumber(4)
  set maxAlternatives($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasMaxAlternatives() => $_has(3);
  @$pb.TagNumber(4)
  void clearMaxAlternatives() => clearField(4);

  /// A custom field that enables profanity filtering for the generated
  /// transcripts. If set to 'true', the server filters out profanities,
  /// replacing all but the initial character in each filtered word with
  /// asterisks. For example, "x**". If set to `false` or omitted, profanities
  /// will not be filtered out. The default is `false`.
  @$pb.TagNumber(5)
  $core.bool get profanityFilter => $_getBF(4);
  @$pb.TagNumber(5)
  set profanityFilter($core.bool v) { $_setBool(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasProfanityFilter() => $_has(4);
  @$pb.TagNumber(5)
  void clearProfanityFilter() => clearField(5);

  /// Array of SpeechContext.
  /// A means to provide context to assist the speech recognition. For more
  /// information, see SpeechContext section
  @$pb.TagNumber(6)
  $core.List<SpeechContext> get speechContexts => $_getList(5);

  /// The number of channels in the input audio data.
  /// If `0` or omitted, defaults to one channel (mono).
  /// Note: Only single channel audio input is supported as of now.
  @$pb.TagNumber(7)
  $core.int get audioChannelCount => $_getIZ(6);
  @$pb.TagNumber(7)
  set audioChannelCount($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasAudioChannelCount() => $_has(6);
  @$pb.TagNumber(7)
  void clearAudioChannelCount() => clearField(7);

  /// If `true`, the top result includes a list of words and the start and end
  /// time offsets (timestamps), and confidence scores for those words. If
  /// `false`, no word-level time offset information is returned. The default
  /// is `false`.
  @$pb.TagNumber(8)
  $core.bool get enableWordTimeOffsets => $_getBF(7);
  @$pb.TagNumber(8)
  set enableWordTimeOffsets($core.bool v) { $_setBool(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasEnableWordTimeOffsets() => $_has(7);
  @$pb.TagNumber(8)
  void clearEnableWordTimeOffsets() => clearField(8);

  /// If 'true', adds punctuation to recognition result hypotheses. The
  /// default 'false' value does not add punctuation to result hypotheses.
  @$pb.TagNumber(11)
  $core.bool get enableAutomaticPunctuation => $_getBF(8);
  @$pb.TagNumber(11)
  set enableAutomaticPunctuation($core.bool v) { $_setBool(8, v); }
  @$pb.TagNumber(11)
  $core.bool hasEnableAutomaticPunctuation() => $_has(8);
  @$pb.TagNumber(11)
  void clearEnableAutomaticPunctuation() => clearField(11);

  /// This needs to be set to `true` explicitly and `audio_channel_count` > 1
  /// to get each channel recognized separately. The recognition result will
  /// contain a `channel_tag` field to state which channel that result belongs
  /// to. If this is not true, we will only recognize the first channel. The
  /// request is billed cumulatively for all channels recognized:
  /// `audio_channel_count` multiplied by the length of the audio.
  /// Note: This field is not yet supported.
  @$pb.TagNumber(12)
  $core.bool get enableSeparateRecognitionPerChannel => $_getBF(9);
  @$pb.TagNumber(12)
  set enableSeparateRecognitionPerChannel($core.bool v) { $_setBool(9, v); }
  @$pb.TagNumber(12)
  $core.bool hasEnableSeparateRecognitionPerChannel() => $_has(9);
  @$pb.TagNumber(12)
  void clearEnableSeparateRecognitionPerChannel() => clearField(12);

  /// Which model to select for the given request.
  /// If empty, Riva will select the right model based on the other
  /// RecognitionConfig parameters. The model should correspond to the name
  /// passed to `riva-build` with the `--name` argument
  @$pb.TagNumber(13)
  $core.String get model => $_getSZ(10);
  @$pb.TagNumber(13)
  set model($core.String v) { $_setString(10, v); }
  @$pb.TagNumber(13)
  $core.bool hasModel() => $_has(10);
  @$pb.TagNumber(13)
  void clearModel() => clearField(13);

  /// The verbatim_transcripts flag enables or disable inverse text
  /// normalization. 'true' returns exactly what was said, with no
  /// denormalization. 'false' applies inverse text normalization, also this is
  /// the default
  @$pb.TagNumber(14)
  $core.bool get verbatimTranscripts => $_getBF(11);
  @$pb.TagNumber(14)
  set verbatimTranscripts($core.bool v) { $_setBool(11, v); }
  @$pb.TagNumber(14)
  $core.bool hasVerbatimTranscripts() => $_has(11);
  @$pb.TagNumber(14)
  void clearVerbatimTranscripts() => clearField(14);

  /// Config to enable speaker diarization and set additional
  /// parameters. For non-streaming requests, the diarization results will be
  /// provided only in the top alternative of the FINAL SpeechRecognitionResult.
  @$pb.TagNumber(19)
  SpeakerDiarizationConfig get diarizationConfig => $_getN(12);
  @$pb.TagNumber(19)
  set diarizationConfig(SpeakerDiarizationConfig v) { setField(19, v); }
  @$pb.TagNumber(19)
  $core.bool hasDiarizationConfig() => $_has(12);
  @$pb.TagNumber(19)
  void clearDiarizationConfig() => clearField(19);
  @$pb.TagNumber(19)
  SpeakerDiarizationConfig ensureDiarizationConfig() => $_ensure(12);

  /// Custom fields for passing request-level
  /// configuration options to plugins used in the
  /// model pipeline.
  @$pb.TagNumber(24)
  $core.Map<$core.String, $core.String> get customConfiguration => $_getMap(13);

  /// Config for tuning start or end of utterance parameters.
  /// If empty, Riva will use default values or custom values if specified in riva-build arguments.
  @$pb.TagNumber(25)
  EndpointingConfig get endpointingConfig => $_getN(14);
  @$pb.TagNumber(25)
  set endpointingConfig(EndpointingConfig v) { setField(25, v); }
  @$pb.TagNumber(25)
  $core.bool hasEndpointingConfig() => $_has(14);
  @$pb.TagNumber(25)
  void clearEndpointingConfig() => clearField(25);
  @$pb.TagNumber(25)
  EndpointingConfig ensureEndpointingConfig() => $_ensure(14);
}

/// Provides information to the recognizer that specifies how to process the
/// request
class StreamingRecognitionConfig extends $pb.GeneratedMessage {
  factory StreamingRecognitionConfig({
    RecognitionConfig? config,
    $core.bool? interimResults,
  }) {
    final $result = create();
    if (config != null) {
      $result.config = config;
    }
    if (interimResults != null) {
      $result.interimResults = interimResults;
    }
    return $result;
  }
  StreamingRecognitionConfig._() : super();
  factory StreamingRecognitionConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingRecognitionConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingRecognitionConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOM<RecognitionConfig>(1, _omitFieldNames ? '' : 'config', subBuilder: RecognitionConfig.create)
    ..aOB(2, _omitFieldNames ? '' : 'interimResults')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingRecognitionConfig clone() => StreamingRecognitionConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingRecognitionConfig copyWith(void Function(StreamingRecognitionConfig) updates) => super.copyWith((message) => updates(message as StreamingRecognitionConfig)) as StreamingRecognitionConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingRecognitionConfig create() => StreamingRecognitionConfig._();
  StreamingRecognitionConfig createEmptyInstance() => create();
  static $pb.PbList<StreamingRecognitionConfig> createRepeated() => $pb.PbList<StreamingRecognitionConfig>();
  @$core.pragma('dart2js:noInline')
  static StreamingRecognitionConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingRecognitionConfig>(create);
  static StreamingRecognitionConfig? _defaultInstance;

  /// Provides information to the recognizer that specifies how to process the
  /// request
  @$pb.TagNumber(1)
  RecognitionConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(RecognitionConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => clearField(1);
  @$pb.TagNumber(1)
  RecognitionConfig ensureConfig() => $_ensure(0);

  /// If `true`, interim results (tentative hypotheses) may be
  /// returned as they become available (these interim results are indicated with
  /// the `is_final=false` flag).
  /// If `false` or omitted, only `is_final=true` result(s) are returned.
  @$pb.TagNumber(2)
  $core.bool get interimResults => $_getBF(1);
  @$pb.TagNumber(2)
  set interimResults($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasInterimResults() => $_has(1);
  @$pb.TagNumber(2)
  void clearInterimResults() => clearField(2);
}

/// Config to enable speaker diarization.
class SpeakerDiarizationConfig extends $pb.GeneratedMessage {
  factory SpeakerDiarizationConfig({
    $core.bool? enableSpeakerDiarization,
    $core.int? maxSpeakerCount,
  }) {
    final $result = create();
    if (enableSpeakerDiarization != null) {
      $result.enableSpeakerDiarization = enableSpeakerDiarization;
    }
    if (maxSpeakerCount != null) {
      $result.maxSpeakerCount = maxSpeakerCount;
    }
    return $result;
  }
  SpeakerDiarizationConfig._() : super();
  factory SpeakerDiarizationConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SpeakerDiarizationConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpeakerDiarizationConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'enableSpeakerDiarization')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'maxSpeakerCount', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SpeakerDiarizationConfig clone() => SpeakerDiarizationConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SpeakerDiarizationConfig copyWith(void Function(SpeakerDiarizationConfig) updates) => super.copyWith((message) => updates(message as SpeakerDiarizationConfig)) as SpeakerDiarizationConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpeakerDiarizationConfig create() => SpeakerDiarizationConfig._();
  SpeakerDiarizationConfig createEmptyInstance() => create();
  static $pb.PbList<SpeakerDiarizationConfig> createRepeated() => $pb.PbList<SpeakerDiarizationConfig>();
  @$core.pragma('dart2js:noInline')
  static SpeakerDiarizationConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpeakerDiarizationConfig>(create);
  static SpeakerDiarizationConfig? _defaultInstance;

  /// If 'true', enables speaker detection for each recognized word in
  /// the top alternative of the recognition result using a speaker_tag provided
  /// in the WordInfo.
  @$pb.TagNumber(1)
  $core.bool get enableSpeakerDiarization => $_getBF(0);
  @$pb.TagNumber(1)
  set enableSpeakerDiarization($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasEnableSpeakerDiarization() => $_has(0);
  @$pb.TagNumber(1)
  void clearEnableSpeakerDiarization() => clearField(1);

  /// Maximum number of speakers in the conversation. This gives flexibility by
  /// allowing the system to automatically determine the correct number of
  /// speakers. If not set, the default value is 8.
  @$pb.TagNumber(2)
  $core.int get maxSpeakerCount => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxSpeakerCount($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMaxSpeakerCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxSpeakerCount() => clearField(2);
}

/// Provides "hints" to the speech recognizer to favor specific words and phrases
/// in the results.
class SpeechContext extends $pb.GeneratedMessage {
  factory SpeechContext({
    $core.Iterable<$core.String>? phrases,
    $core.double? boost,
  }) {
    final $result = create();
    if (phrases != null) {
      $result.phrases.addAll(phrases);
    }
    if (boost != null) {
      $result.boost = boost;
    }
    return $result;
  }
  SpeechContext._() : super();
  factory SpeechContext.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SpeechContext.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpeechContext', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'phrases')
    ..a<$core.double>(4, _omitFieldNames ? '' : 'boost', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SpeechContext clone() => SpeechContext()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SpeechContext copyWith(void Function(SpeechContext) updates) => super.copyWith((message) => updates(message as SpeechContext)) as SpeechContext;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpeechContext create() => SpeechContext._();
  SpeechContext createEmptyInstance() => create();
  static $pb.PbList<SpeechContext> createRepeated() => $pb.PbList<SpeechContext>();
  @$core.pragma('dart2js:noInline')
  static SpeechContext getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpeechContext>(create);
  static SpeechContext? _defaultInstance;

  /// A list of strings containing words and phrases "hints" so that
  /// the speech recognition is more likely to recognize them. This can be used
  /// to improve the accuracy for specific words and phrases, for example, if
  /// specific commands are typically spoken by the user. This can also be used
  /// to add additional words to the vocabulary of the recognizer.
  @$pb.TagNumber(1)
  $core.List<$core.String> get phrases => $_getList(0);

  /// Hint Boost. Positive value will increase the probability that a specific
  /// phrase will be recognized over other similar sounding phrases. The higher
  /// the boost, the higher the chance of false positive recognition as well.
  /// Though `boost` can accept a wide range of positive values, most use cases
  /// are best served with values between 0 and 20. We recommend using a binary
  /// search approach to finding the optimal value for your use case.
  @$pb.TagNumber(4)
  $core.double get boost => $_getN(1);
  @$pb.TagNumber(4)
  set boost($core.double v) { $_setFloat(1, v); }
  @$pb.TagNumber(4)
  $core.bool hasBoost() => $_has(1);
  @$pb.TagNumber(4)
  void clearBoost() => clearField(4);
}

/// The only message returned to the client by the `Recognize` method. It
/// contains the result as zero or more sequential `SpeechRecognitionResult`
/// messages.
class RecognizeResponse extends $pb.GeneratedMessage {
  factory RecognizeResponse({
    $core.Iterable<SpeechRecognitionResult>? results,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (results != null) {
      $result.results.addAll(results);
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  RecognizeResponse._() : super();
  factory RecognizeResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RecognizeResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RecognizeResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pc<SpeechRecognitionResult>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: SpeechRecognitionResult.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RecognizeResponse clone() => RecognizeResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RecognizeResponse copyWith(void Function(RecognizeResponse) updates) => super.copyWith((message) => updates(message as RecognizeResponse)) as RecognizeResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RecognizeResponse create() => RecognizeResponse._();
  RecognizeResponse createEmptyInstance() => create();
  static $pb.PbList<RecognizeResponse> createRepeated() => $pb.PbList<RecognizeResponse>();
  @$core.pragma('dart2js:noInline')
  static RecognizeResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RecognizeResponse>(create);
  static RecognizeResponse? _defaultInstance;

  /// Sequential list of transcription results corresponding to
  /// sequential portions of audio. Currently only returns one transcript.
  @$pb.TagNumber(1)
  $core.List<SpeechRecognitionResult> get results => $_getList(0);

  /// The ID associated with the request
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(1);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(1);
}

/// A speech recognition result corresponding to the latest transcript
class SpeechRecognitionResult extends $pb.GeneratedMessage {
  factory SpeechRecognitionResult({
    $core.Iterable<SpeechRecognitionAlternative>? alternatives,
    $core.int? channelTag,
    $core.double? audioProcessed,
  }) {
    final $result = create();
    if (alternatives != null) {
      $result.alternatives.addAll(alternatives);
    }
    if (channelTag != null) {
      $result.channelTag = channelTag;
    }
    if (audioProcessed != null) {
      $result.audioProcessed = audioProcessed;
    }
    return $result;
  }
  SpeechRecognitionResult._() : super();
  factory SpeechRecognitionResult.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SpeechRecognitionResult.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpeechRecognitionResult', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pc<SpeechRecognitionAlternative>(1, _omitFieldNames ? '' : 'alternatives', $pb.PbFieldType.PM, subBuilder: SpeechRecognitionAlternative.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'channelTag', $pb.PbFieldType.O3)
    ..a<$core.double>(3, _omitFieldNames ? '' : 'audioProcessed', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SpeechRecognitionResult clone() => SpeechRecognitionResult()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SpeechRecognitionResult copyWith(void Function(SpeechRecognitionResult) updates) => super.copyWith((message) => updates(message as SpeechRecognitionResult)) as SpeechRecognitionResult;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpeechRecognitionResult create() => SpeechRecognitionResult._();
  SpeechRecognitionResult createEmptyInstance() => create();
  static $pb.PbList<SpeechRecognitionResult> createRepeated() => $pb.PbList<SpeechRecognitionResult>();
  @$core.pragma('dart2js:noInline')
  static SpeechRecognitionResult getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpeechRecognitionResult>(create);
  static SpeechRecognitionResult? _defaultInstance;

  /// May contain one or more recognition hypotheses (up to the
  /// maximum specified in `max_alternatives`).
  /// These alternatives are ordered in terms of accuracy, with the top (first)
  /// alternative being the most probable, as ranked by the recognizer.
  @$pb.TagNumber(1)
  $core.List<SpeechRecognitionAlternative> get alternatives => $_getList(0);

  /// For multi-channel audio, this is the channel number corresponding to the
  /// recognized result for the audio from that channel.
  /// For audio_channel_count = N, its output values can range from '1' to 'N'.
  @$pb.TagNumber(2)
  $core.int get channelTag => $_getIZ(1);
  @$pb.TagNumber(2)
  set channelTag($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasChannelTag() => $_has(1);
  @$pb.TagNumber(2)
  void clearChannelTag() => clearField(2);

  /// Length of audio processed so far in seconds
  @$pb.TagNumber(3)
  $core.double get audioProcessed => $_getN(2);
  @$pb.TagNumber(3)
  set audioProcessed($core.double v) { $_setFloat(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasAudioProcessed() => $_has(2);
  @$pb.TagNumber(3)
  void clearAudioProcessed() => clearField(3);
}

/// Alternative hypotheses (a.k.a. n-best list).
class SpeechRecognitionAlternative extends $pb.GeneratedMessage {
  factory SpeechRecognitionAlternative({
    $core.String? transcript,
    $core.double? confidence,
    $core.Iterable<WordInfo>? words,
  }) {
    final $result = create();
    if (transcript != null) {
      $result.transcript = transcript;
    }
    if (confidence != null) {
      $result.confidence = confidence;
    }
    if (words != null) {
      $result.words.addAll(words);
    }
    return $result;
  }
  SpeechRecognitionAlternative._() : super();
  factory SpeechRecognitionAlternative.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SpeechRecognitionAlternative.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SpeechRecognitionAlternative', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'transcript')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'confidence', $pb.PbFieldType.OF)
    ..pc<WordInfo>(3, _omitFieldNames ? '' : 'words', $pb.PbFieldType.PM, subBuilder: WordInfo.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SpeechRecognitionAlternative clone() => SpeechRecognitionAlternative()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SpeechRecognitionAlternative copyWith(void Function(SpeechRecognitionAlternative) updates) => super.copyWith((message) => updates(message as SpeechRecognitionAlternative)) as SpeechRecognitionAlternative;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpeechRecognitionAlternative create() => SpeechRecognitionAlternative._();
  SpeechRecognitionAlternative createEmptyInstance() => create();
  static $pb.PbList<SpeechRecognitionAlternative> createRepeated() => $pb.PbList<SpeechRecognitionAlternative>();
  @$core.pragma('dart2js:noInline')
  static SpeechRecognitionAlternative getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpeechRecognitionAlternative>(create);
  static SpeechRecognitionAlternative? _defaultInstance;

  /// Transcript text representing the words that the user spoke.
  @$pb.TagNumber(1)
  $core.String get transcript => $_getSZ(0);
  @$pb.TagNumber(1)
  set transcript($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasTranscript() => $_has(0);
  @$pb.TagNumber(1)
  void clearTranscript() => clearField(1);

  /// The confidence estimate. A higher number indicates an estimated greater
  /// likelihood that the recognized word is correct. This field is set only for
  /// a non-streaming result or, for a streaming result where is_final=true.
  /// This field is not guaranteed to be accurate and users should not rely on
  /// it to be always provided. Although confidence can currently be roughly
  /// interpreted as a natural-log probability, the estimate computation varies
  /// with difference configurations, and is subject to change. The default of
  /// 0.0 is a sentinel value indicating confidence was not set.
  @$pb.TagNumber(2)
  $core.double get confidence => $_getN(1);
  @$pb.TagNumber(2)
  set confidence($core.double v) { $_setFloat(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasConfidence() => $_has(1);
  @$pb.TagNumber(2)
  void clearConfidence() => clearField(2);

  /// A list of word-specific information for each recognized word. Only
  /// populated if is_final=true
  @$pb.TagNumber(3)
  $core.List<WordInfo> get words => $_getList(2);
}

/// Word-specific information for recognized words.
class WordInfo extends $pb.GeneratedMessage {
  factory WordInfo({
    $core.int? startTime,
    $core.int? endTime,
    $core.String? word,
    $core.double? confidence,
    $core.int? speakerTag,
  }) {
    final $result = create();
    if (startTime != null) {
      $result.startTime = startTime;
    }
    if (endTime != null) {
      $result.endTime = endTime;
    }
    if (word != null) {
      $result.word = word;
    }
    if (confidence != null) {
      $result.confidence = confidence;
    }
    if (speakerTag != null) {
      $result.speakerTag = speakerTag;
    }
    return $result;
  }
  WordInfo._() : super();
  factory WordInfo.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory WordInfo.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'WordInfo', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'startTime', $pb.PbFieldType.O3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'endTime', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'word')
    ..a<$core.double>(4, _omitFieldNames ? '' : 'confidence', $pb.PbFieldType.OF)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'speakerTag', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  WordInfo clone() => WordInfo()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  WordInfo copyWith(void Function(WordInfo) updates) => super.copyWith((message) => updates(message as WordInfo)) as WordInfo;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WordInfo create() => WordInfo._();
  WordInfo createEmptyInstance() => create();
  static $pb.PbList<WordInfo> createRepeated() => $pb.PbList<WordInfo>();
  @$core.pragma('dart2js:noInline')
  static WordInfo getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WordInfo>(create);
  static WordInfo? _defaultInstance;

  /// Time offset relative to the beginning of the audio in ms
  /// and corresponding to the start of the spoken word.
  /// This field is only set if `enable_word_time_offsets=true` and only
  /// in the top hypothesis.
  @$pb.TagNumber(1)
  $core.int get startTime => $_getIZ(0);
  @$pb.TagNumber(1)
  set startTime($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasStartTime() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartTime() => clearField(1);

  /// Time offset relative to the beginning of the audio in ms
  /// and corresponding to the end of the spoken word.
  /// This field is only set if `enable_word_time_offsets=true` and only
  /// in the top hypothesis.
  @$pb.TagNumber(2)
  $core.int get endTime => $_getIZ(1);
  @$pb.TagNumber(2)
  set endTime($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasEndTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndTime() => clearField(2);

  /// The word corresponding to this set of information.
  @$pb.TagNumber(3)
  $core.String get word => $_getSZ(2);
  @$pb.TagNumber(3)
  set word($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasWord() => $_has(2);
  @$pb.TagNumber(3)
  void clearWord() => clearField(3);

  /// The confidence estimate. A higher number indicates an estimated greater
  /// likelihood that the recognized word is correct. This field is set only for
  /// a non-streaming result or, for a streaming result where is_final=true.
  /// This field is not guaranteed to be accurate and users should not rely on
  /// it to be always provided. Although confidence can currently be roughly
  /// interpreted as a natural-log probability, the estimate computation varies
  /// with difference configurations, and is subject to change. The default of
  /// 0.0 is a sentinel value indicating confidence was not set.
  @$pb.TagNumber(4)
  $core.double get confidence => $_getN(3);
  @$pb.TagNumber(4)
  set confidence($core.double v) { $_setFloat(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasConfidence() => $_has(3);
  @$pb.TagNumber(4)
  void clearConfidence() => clearField(4);

  /// Output only. A distinct integer value is assigned for every speaker within
  /// the audio. This field specifies which one of those speakers was detected to
  /// have spoken this word. Value ranges from '1' to diarization_speaker_count.
  /// speaker_tag is set if enable_speaker_diarization = 'true' and only in the
  /// top alternative.
  @$pb.TagNumber(5)
  $core.int get speakerTag => $_getIZ(4);
  @$pb.TagNumber(5)
  set speakerTag($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasSpeakerTag() => $_has(4);
  @$pb.TagNumber(5)
  void clearSpeakerTag() => clearField(5);
}

class StreamingRecognizeResponse extends $pb.GeneratedMessage {
  factory StreamingRecognizeResponse({
    $core.Iterable<StreamingRecognitionResult>? results,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (results != null) {
      $result.results.addAll(results);
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  StreamingRecognizeResponse._() : super();
  factory StreamingRecognizeResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingRecognizeResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingRecognizeResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pc<StreamingRecognitionResult>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: StreamingRecognitionResult.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingRecognizeResponse clone() => StreamingRecognizeResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingRecognizeResponse copyWith(void Function(StreamingRecognizeResponse) updates) => super.copyWith((message) => updates(message as StreamingRecognizeResponse)) as StreamingRecognizeResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingRecognizeResponse create() => StreamingRecognizeResponse._();
  StreamingRecognizeResponse createEmptyInstance() => create();
  static $pb.PbList<StreamingRecognizeResponse> createRepeated() => $pb.PbList<StreamingRecognizeResponse>();
  @$core.pragma('dart2js:noInline')
  static StreamingRecognizeResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingRecognizeResponse>(create);
  static StreamingRecognizeResponse? _defaultInstance;

  /// This repeated list contains the latest transcript(s) corresponding to
  /// audio currently being processed.
  /// Currently one result is returned, where each result can have multiple
  /// alternatives
  @$pb.TagNumber(1)
  $core.List<StreamingRecognitionResult> get results => $_getList(0);

  /// The ID associated with the request
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(1);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(1);
}

/// A streaming speech recognition result corresponding to a portion of the audio
/// that is currently being processed.
class StreamingRecognitionResult extends $pb.GeneratedMessage {
  factory StreamingRecognitionResult({
    $core.Iterable<SpeechRecognitionAlternative>? alternatives,
    $core.bool? isFinal,
    $core.double? stability,
    $core.int? channelTag,
    $core.double? audioProcessed,
  }) {
    final $result = create();
    if (alternatives != null) {
      $result.alternatives.addAll(alternatives);
    }
    if (isFinal != null) {
      $result.isFinal = isFinal;
    }
    if (stability != null) {
      $result.stability = stability;
    }
    if (channelTag != null) {
      $result.channelTag = channelTag;
    }
    if (audioProcessed != null) {
      $result.audioProcessed = audioProcessed;
    }
    return $result;
  }
  StreamingRecognitionResult._() : super();
  factory StreamingRecognitionResult.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingRecognitionResult.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingRecognitionResult', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.asr'), createEmptyInstance: create)
    ..pc<SpeechRecognitionAlternative>(1, _omitFieldNames ? '' : 'alternatives', $pb.PbFieldType.PM, subBuilder: SpeechRecognitionAlternative.create)
    ..aOB(2, _omitFieldNames ? '' : 'isFinal')
    ..a<$core.double>(3, _omitFieldNames ? '' : 'stability', $pb.PbFieldType.OF)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'channelTag', $pb.PbFieldType.O3)
    ..a<$core.double>(6, _omitFieldNames ? '' : 'audioProcessed', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingRecognitionResult clone() => StreamingRecognitionResult()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingRecognitionResult copyWith(void Function(StreamingRecognitionResult) updates) => super.copyWith((message) => updates(message as StreamingRecognitionResult)) as StreamingRecognitionResult;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingRecognitionResult create() => StreamingRecognitionResult._();
  StreamingRecognitionResult createEmptyInstance() => create();
  static $pb.PbList<StreamingRecognitionResult> createRepeated() => $pb.PbList<StreamingRecognitionResult>();
  @$core.pragma('dart2js:noInline')
  static StreamingRecognitionResult getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingRecognitionResult>(create);
  static StreamingRecognitionResult? _defaultInstance;

  /// May contain one or more recognition hypotheses (up to the
  /// maximum specified in `max_alternatives`).
  /// These alternatives are ordered in terms of accuracy, with the top (first)
  /// alternative being the most probable, as ranked by the recognizer.
  @$pb.TagNumber(1)
  $core.List<SpeechRecognitionAlternative> get alternatives => $_getList(0);

  /// If `false`, this `StreamingRecognitionResult` represents an
  /// interim result that may change. If `true`, this is the final time the
  /// speech service will return this particular `StreamingRecognitionResult`,
  /// the recognizer will not return any further hypotheses for this portion of
  /// the transcript and corresponding audio.
  @$pb.TagNumber(2)
  $core.bool get isFinal => $_getBF(1);
  @$pb.TagNumber(2)
  set isFinal($core.bool v) { $_setBool(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasIsFinal() => $_has(1);
  @$pb.TagNumber(2)
  void clearIsFinal() => clearField(2);

  /// An estimate of the likelihood that the recognizer will not
  /// change its guess about this interim result. Values range from 0.0
  /// (completely unstable) to 1.0 (completely stable).
  /// This field is only provided for interim results (`is_final=false`).
  /// The default of 0.0 is a sentinel value indicating `stability` was not set.
  @$pb.TagNumber(3)
  $core.double get stability => $_getN(2);
  @$pb.TagNumber(3)
  set stability($core.double v) { $_setFloat(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasStability() => $_has(2);
  @$pb.TagNumber(3)
  void clearStability() => clearField(3);

  /// For multi-channel audio, this is the channel number corresponding to the
  /// recognized result for the audio from that channel.
  /// For audio_channel_count = N, its output values can range from '1' to 'N'.
  @$pb.TagNumber(5)
  $core.int get channelTag => $_getIZ(3);
  @$pb.TagNumber(5)
  set channelTag($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(5)
  $core.bool hasChannelTag() => $_has(3);
  @$pb.TagNumber(5)
  void clearChannelTag() => clearField(5);

  /// Length of audio processed so far in seconds
  @$pb.TagNumber(6)
  $core.double get audioProcessed => $_getN(4);
  @$pb.TagNumber(6)
  set audioProcessed($core.double v) { $_setFloat(4, v); }
  @$pb.TagNumber(6)
  $core.bool hasAudioProcessed() => $_has(4);
  @$pb.TagNumber(6)
  void clearAudioProcessed() => clearField(6);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
