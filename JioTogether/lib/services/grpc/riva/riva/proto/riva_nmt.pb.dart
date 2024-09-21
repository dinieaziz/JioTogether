//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nmt.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'riva_asr.pb.dart' as $1;
import 'riva_audio.pbenum.dart' as $6;
import 'riva_common.pb.dart' as $5;
import 'riva_tts.pb.dart' as $3;

///
///  Configuration for Translate S2S.  reuse existing protos from other services.
class StreamingTranslateSpeechToSpeechConfig extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToSpeechConfig({
    $1.StreamingRecognitionConfig? asrConfig,
    SynthesizeSpeechConfig? ttsConfig,
    TranslationConfig? translationConfig,
  }) {
    final $result = create();
    if (asrConfig != null) {
      $result.asrConfig = asrConfig;
    }
    if (ttsConfig != null) {
      $result.ttsConfig = ttsConfig;
    }
    if (translationConfig != null) {
      $result.translationConfig = translationConfig;
    }
    return $result;
  }
  StreamingTranslateSpeechToSpeechConfig._() : super();
  factory StreamingTranslateSpeechToSpeechConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToSpeechConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToSpeechConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOM<$1.StreamingRecognitionConfig>(1, _omitFieldNames ? '' : 'asrConfig', subBuilder: $1.StreamingRecognitionConfig.create)
    ..aOM<SynthesizeSpeechConfig>(2, _omitFieldNames ? '' : 'ttsConfig', subBuilder: SynthesizeSpeechConfig.create)
    ..aOM<TranslationConfig>(3, _omitFieldNames ? '' : 'translationConfig', subBuilder: TranslationConfig.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechConfig clone() => StreamingTranslateSpeechToSpeechConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechConfig copyWith(void Function(StreamingTranslateSpeechToSpeechConfig) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToSpeechConfig)) as StreamingTranslateSpeechToSpeechConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechConfig create() => StreamingTranslateSpeechToSpeechConfig._();
  StreamingTranslateSpeechToSpeechConfig createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToSpeechConfig> createRepeated() => $pb.PbList<StreamingTranslateSpeechToSpeechConfig>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToSpeechConfig>(create);
  static StreamingTranslateSpeechToSpeechConfig? _defaultInstance;

  /// From riva_asr.proto
  @$pb.TagNumber(1)
  $1.StreamingRecognitionConfig get asrConfig => $_getN(0);
  @$pb.TagNumber(1)
  set asrConfig($1.StreamingRecognitionConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasAsrConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsrConfig() => clearField(1);
  @$pb.TagNumber(1)
  $1.StreamingRecognitionConfig ensureAsrConfig() => $_ensure(0);

  @$pb.TagNumber(2)
  SynthesizeSpeechConfig get ttsConfig => $_getN(1);
  @$pb.TagNumber(2)
  set ttsConfig(SynthesizeSpeechConfig v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasTtsConfig() => $_has(1);
  @$pb.TagNumber(2)
  void clearTtsConfig() => clearField(2);
  @$pb.TagNumber(2)
  SynthesizeSpeechConfig ensureTtsConfig() => $_ensure(1);

  @$pb.TagNumber(3)
  TranslationConfig get translationConfig => $_getN(2);
  @$pb.TagNumber(3)
  set translationConfig(TranslationConfig v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasTranslationConfig() => $_has(2);
  @$pb.TagNumber(3)
  void clearTranslationConfig() => clearField(3);
  @$pb.TagNumber(3)
  TranslationConfig ensureTranslationConfig() => $_ensure(2);
}

enum StreamingTranslateSpeechToSpeechRequest_StreamingRequest {
  config, 
  audioContent, 
  notSet
}

///
///  Streaming translate speech to speech used to configure the entire pipline for
///  speech translation.  This can be be backed by a cascade of ASR, NMT, TTS
///  models or an end to end model
class StreamingTranslateSpeechToSpeechRequest extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToSpeechRequest({
    StreamingTranslateSpeechToSpeechConfig? config,
    $core.List<$core.int>? audioContent,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (config != null) {
      $result.config = config;
    }
    if (audioContent != null) {
      $result.audioContent = audioContent;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  StreamingTranslateSpeechToSpeechRequest._() : super();
  factory StreamingTranslateSpeechToSpeechRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToSpeechRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, StreamingTranslateSpeechToSpeechRequest_StreamingRequest> _StreamingTranslateSpeechToSpeechRequest_StreamingRequestByTag = {
    1 : StreamingTranslateSpeechToSpeechRequest_StreamingRequest.config,
    2 : StreamingTranslateSpeechToSpeechRequest_StreamingRequest.audioContent,
    0 : StreamingTranslateSpeechToSpeechRequest_StreamingRequest.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToSpeechRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<StreamingTranslateSpeechToSpeechConfig>(1, _omitFieldNames ? '' : 'config', subBuilder: StreamingTranslateSpeechToSpeechConfig.create)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'audioContent', $pb.PbFieldType.OY)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechRequest clone() => StreamingTranslateSpeechToSpeechRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechRequest copyWith(void Function(StreamingTranslateSpeechToSpeechRequest) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToSpeechRequest)) as StreamingTranslateSpeechToSpeechRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechRequest create() => StreamingTranslateSpeechToSpeechRequest._();
  StreamingTranslateSpeechToSpeechRequest createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToSpeechRequest> createRepeated() => $pb.PbList<StreamingTranslateSpeechToSpeechRequest>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToSpeechRequest>(create);
  static StreamingTranslateSpeechToSpeechRequest? _defaultInstance;

  StreamingTranslateSpeechToSpeechRequest_StreamingRequest whichStreamingRequest() => _StreamingTranslateSpeechToSpeechRequest_StreamingRequestByTag[$_whichOneof(0)]!;
  void clearStreamingRequest() => clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  StreamingTranslateSpeechToSpeechConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(StreamingTranslateSpeechToSpeechConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => clearField(1);
  @$pb.TagNumber(1)
  StreamingTranslateSpeechToSpeechConfig ensureConfig() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get audioContent => $_getN(1);
  @$pb.TagNumber(2)
  set audioContent($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAudioContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudioContent() => clearField(2);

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

class TranslationConfig extends $pb.GeneratedMessage {
  factory TranslationConfig({
    $core.String? sourceLanguageCode,
    $core.String? targetLanguageCode,
    $core.String? modelName,
  }) {
    final $result = create();
    if (sourceLanguageCode != null) {
      $result.sourceLanguageCode = sourceLanguageCode;
    }
    if (targetLanguageCode != null) {
      $result.targetLanguageCode = targetLanguageCode;
    }
    if (modelName != null) {
      $result.modelName = modelName;
    }
    return $result;
  }
  TranslationConfig._() : super();
  factory TranslationConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TranslationConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TranslationConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'sourceLanguageCode')
    ..aOS(2, _omitFieldNames ? '' : 'targetLanguageCode')
    ..aOS(3, _omitFieldNames ? '' : 'modelName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TranslationConfig clone() => TranslationConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TranslationConfig copyWith(void Function(TranslationConfig) updates) => super.copyWith((message) => updates(message as TranslationConfig)) as TranslationConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TranslationConfig create() => TranslationConfig._();
  TranslationConfig createEmptyInstance() => create();
  static $pb.PbList<TranslationConfig> createRepeated() => $pb.PbList<TranslationConfig>();
  @$core.pragma('dart2js:noInline')
  static TranslationConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TranslationConfig>(create);
  static TranslationConfig? _defaultInstance;

  /// BCP-47 "en-US"
  @$pb.TagNumber(1)
  $core.String get sourceLanguageCode => $_getSZ(0);
  @$pb.TagNumber(1)
  set sourceLanguageCode($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSourceLanguageCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearSourceLanguageCode() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get targetLanguageCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set targetLanguageCode($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTargetLanguageCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetLanguageCode() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get modelName => $_getSZ(2);
  @$pb.TagNumber(3)
  set modelName($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasModelName() => $_has(2);
  @$pb.TagNumber(3)
  void clearModelName() => clearField(3);
}

class SynthesizeSpeechConfig extends $pb.GeneratedMessage {
  factory SynthesizeSpeechConfig({
    $6.AudioEncoding? encoding,
    $core.int? sampleRateHz,
    $core.String? voiceName,
    $core.String? languageCode,
    $core.String? prosodyRate,
    $core.String? prosodyPitch,
    $core.String? prosodyVolume,
  }) {
    final $result = create();
    if (encoding != null) {
      $result.encoding = encoding;
    }
    if (sampleRateHz != null) {
      $result.sampleRateHz = sampleRateHz;
    }
    if (voiceName != null) {
      $result.voiceName = voiceName;
    }
    if (languageCode != null) {
      $result.languageCode = languageCode;
    }
    if (prosodyRate != null) {
      $result.prosodyRate = prosodyRate;
    }
    if (prosodyPitch != null) {
      $result.prosodyPitch = prosodyPitch;
    }
    if (prosodyVolume != null) {
      $result.prosodyVolume = prosodyVolume;
    }
    return $result;
  }
  SynthesizeSpeechConfig._() : super();
  factory SynthesizeSpeechConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SynthesizeSpeechConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SynthesizeSpeechConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..e<$6.AudioEncoding>(1, _omitFieldNames ? '' : 'encoding', $pb.PbFieldType.OE, defaultOrMaker: $6.AudioEncoding.ENCODING_UNSPECIFIED, valueOf: $6.AudioEncoding.valueOf, enumValues: $6.AudioEncoding.values)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'sampleRateHz', $pb.PbFieldType.O3)
    ..aOS(3, _omitFieldNames ? '' : 'voiceName')
    ..aOS(4, _omitFieldNames ? '' : 'languageCode')
    ..aOS(5, _omitFieldNames ? '' : 'prosodyRate')
    ..aOS(6, _omitFieldNames ? '' : 'prosodyPitch')
    ..aOS(7, _omitFieldNames ? '' : 'prosodyVolume')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechConfig clone() => SynthesizeSpeechConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechConfig copyWith(void Function(SynthesizeSpeechConfig) updates) => super.copyWith((message) => updates(message as SynthesizeSpeechConfig)) as SynthesizeSpeechConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechConfig create() => SynthesizeSpeechConfig._();
  SynthesizeSpeechConfig createEmptyInstance() => create();
  static $pb.PbList<SynthesizeSpeechConfig> createRepeated() => $pb.PbList<SynthesizeSpeechConfig>();
  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SynthesizeSpeechConfig>(create);
  static SynthesizeSpeechConfig? _defaultInstance;

  @$pb.TagNumber(1)
  $6.AudioEncoding get encoding => $_getN(0);
  @$pb.TagNumber(1)
  set encoding($6.AudioEncoding v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasEncoding() => $_has(0);
  @$pb.TagNumber(1)
  void clearEncoding() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get sampleRateHz => $_getIZ(1);
  @$pb.TagNumber(2)
  set sampleRateHz($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSampleRateHz() => $_has(1);
  @$pb.TagNumber(2)
  void clearSampleRateHz() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get voiceName => $_getSZ(2);
  @$pb.TagNumber(3)
  set voiceName($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasVoiceName() => $_has(2);
  @$pb.TagNumber(3)
  void clearVoiceName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get languageCode => $_getSZ(3);
  @$pb.TagNumber(4)
  set languageCode($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasLanguageCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearLanguageCode() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get prosodyRate => $_getSZ(4);
  @$pb.TagNumber(5)
  set prosodyRate($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasProsodyRate() => $_has(4);
  @$pb.TagNumber(5)
  void clearProsodyRate() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get prosodyPitch => $_getSZ(5);
  @$pb.TagNumber(6)
  set prosodyPitch($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasProsodyPitch() => $_has(5);
  @$pb.TagNumber(6)
  void clearProsodyPitch() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get prosodyVolume => $_getSZ(6);
  @$pb.TagNumber(7)
  set prosodyVolume($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasProsodyVolume() => $_has(6);
  @$pb.TagNumber(7)
  void clearProsodyVolume() => clearField(7);
}

class StreamingTranslateSpeechToSpeechResponse extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToSpeechResponse({
    $3.SynthesizeSpeechResponse? speech,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (speech != null) {
      $result.speech = speech;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  StreamingTranslateSpeechToSpeechResponse._() : super();
  factory StreamingTranslateSpeechToSpeechResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToSpeechResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToSpeechResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOM<$3.SynthesizeSpeechResponse>(1, _omitFieldNames ? '' : 'speech', subBuilder: $3.SynthesizeSpeechResponse.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechResponse clone() => StreamingTranslateSpeechToSpeechResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToSpeechResponse copyWith(void Function(StreamingTranslateSpeechToSpeechResponse) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToSpeechResponse)) as StreamingTranslateSpeechToSpeechResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechResponse create() => StreamingTranslateSpeechToSpeechResponse._();
  StreamingTranslateSpeechToSpeechResponse createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToSpeechResponse> createRepeated() => $pb.PbList<StreamingTranslateSpeechToSpeechResponse>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToSpeechResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToSpeechResponse>(create);
  static StreamingTranslateSpeechToSpeechResponse? _defaultInstance;

  /// Contains speech responses, the last response sends an empty buffer to mark
  /// the end of stream.
  @$pb.TagNumber(1)
  $3.SynthesizeSpeechResponse get speech => $_getN(0);
  @$pb.TagNumber(1)
  set speech($3.SynthesizeSpeechResponse v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasSpeech() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpeech() => clearField(1);
  @$pb.TagNumber(1)
  $3.SynthesizeSpeechResponse ensureSpeech() => $_ensure(0);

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

enum StreamingTranslateSpeechToTextRequest_StreamingRequest {
  config, 
  audioContent, 
  notSet
}

class StreamingTranslateSpeechToTextRequest extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToTextRequest({
    StreamingTranslateSpeechToTextConfig? config,
    $core.List<$core.int>? audioContent,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (config != null) {
      $result.config = config;
    }
    if (audioContent != null) {
      $result.audioContent = audioContent;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  StreamingTranslateSpeechToTextRequest._() : super();
  factory StreamingTranslateSpeechToTextRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToTextRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, StreamingTranslateSpeechToTextRequest_StreamingRequest> _StreamingTranslateSpeechToTextRequest_StreamingRequestByTag = {
    1 : StreamingTranslateSpeechToTextRequest_StreamingRequest.config,
    2 : StreamingTranslateSpeechToTextRequest_StreamingRequest.audioContent,
    0 : StreamingTranslateSpeechToTextRequest_StreamingRequest.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToTextRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<StreamingTranslateSpeechToTextConfig>(1, _omitFieldNames ? '' : 'config', subBuilder: StreamingTranslateSpeechToTextConfig.create)
    ..a<$core.List<$core.int>>(2, _omitFieldNames ? '' : 'audioContent', $pb.PbFieldType.OY)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextRequest clone() => StreamingTranslateSpeechToTextRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextRequest copyWith(void Function(StreamingTranslateSpeechToTextRequest) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToTextRequest)) as StreamingTranslateSpeechToTextRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextRequest create() => StreamingTranslateSpeechToTextRequest._();
  StreamingTranslateSpeechToTextRequest createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToTextRequest> createRepeated() => $pb.PbList<StreamingTranslateSpeechToTextRequest>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToTextRequest>(create);
  static StreamingTranslateSpeechToTextRequest? _defaultInstance;

  StreamingTranslateSpeechToTextRequest_StreamingRequest whichStreamingRequest() => _StreamingTranslateSpeechToTextRequest_StreamingRequestByTag[$_whichOneof(0)]!;
  void clearStreamingRequest() => clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  StreamingTranslateSpeechToTextConfig get config => $_getN(0);
  @$pb.TagNumber(1)
  set config(StreamingTranslateSpeechToTextConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearConfig() => clearField(1);
  @$pb.TagNumber(1)
  StreamingTranslateSpeechToTextConfig ensureConfig() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.List<$core.int> get audioContent => $_getN(1);
  @$pb.TagNumber(2)
  set audioContent($core.List<$core.int> v) { $_setBytes(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasAudioContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearAudioContent() => clearField(2);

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

class StreamingTranslateSpeechToTextResponse extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToTextResponse({
    $core.Iterable<$1.StreamingRecognitionResult>? results,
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
  StreamingTranslateSpeechToTextResponse._() : super();
  factory StreamingTranslateSpeechToTextResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToTextResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToTextResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..pc<$1.StreamingRecognitionResult>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: $1.StreamingRecognitionResult.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextResponse clone() => StreamingTranslateSpeechToTextResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextResponse copyWith(void Function(StreamingTranslateSpeechToTextResponse) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToTextResponse)) as StreamingTranslateSpeechToTextResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextResponse create() => StreamingTranslateSpeechToTextResponse._();
  StreamingTranslateSpeechToTextResponse createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToTextResponse> createRepeated() => $pb.PbList<StreamingTranslateSpeechToTextResponse>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToTextResponse>(create);
  static StreamingTranslateSpeechToTextResponse? _defaultInstance;

  /// from riva_asr.proto
  @$pb.TagNumber(1)
  $core.List<$1.StreamingRecognitionResult> get results => $_getList(0);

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

class StreamingTranslateSpeechToTextConfig extends $pb.GeneratedMessage {
  factory StreamingTranslateSpeechToTextConfig({
    $1.StreamingRecognitionConfig? asrConfig,
    TranslationConfig? translationConfig,
  }) {
    final $result = create();
    if (asrConfig != null) {
      $result.asrConfig = asrConfig;
    }
    if (translationConfig != null) {
      $result.translationConfig = translationConfig;
    }
    return $result;
  }
  StreamingTranslateSpeechToTextConfig._() : super();
  factory StreamingTranslateSpeechToTextConfig.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory StreamingTranslateSpeechToTextConfig.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'StreamingTranslateSpeechToTextConfig', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOM<$1.StreamingRecognitionConfig>(1, _omitFieldNames ? '' : 'asrConfig', subBuilder: $1.StreamingRecognitionConfig.create)
    ..aOM<TranslationConfig>(2, _omitFieldNames ? '' : 'translationConfig', subBuilder: TranslationConfig.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextConfig clone() => StreamingTranslateSpeechToTextConfig()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  StreamingTranslateSpeechToTextConfig copyWith(void Function(StreamingTranslateSpeechToTextConfig) updates) => super.copyWith((message) => updates(message as StreamingTranslateSpeechToTextConfig)) as StreamingTranslateSpeechToTextConfig;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextConfig create() => StreamingTranslateSpeechToTextConfig._();
  StreamingTranslateSpeechToTextConfig createEmptyInstance() => create();
  static $pb.PbList<StreamingTranslateSpeechToTextConfig> createRepeated() => $pb.PbList<StreamingTranslateSpeechToTextConfig>();
  @$core.pragma('dart2js:noInline')
  static StreamingTranslateSpeechToTextConfig getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<StreamingTranslateSpeechToTextConfig>(create);
  static StreamingTranslateSpeechToTextConfig? _defaultInstance;

  /// existing ASR config
  @$pb.TagNumber(1)
  $1.StreamingRecognitionConfig get asrConfig => $_getN(0);
  @$pb.TagNumber(1)
  set asrConfig($1.StreamingRecognitionConfig v) { setField(1, v); }
  @$pb.TagNumber(1)
  $core.bool hasAsrConfig() => $_has(0);
  @$pb.TagNumber(1)
  void clearAsrConfig() => clearField(1);
  @$pb.TagNumber(1)
  $1.StreamingRecognitionConfig ensureAsrConfig() => $_ensure(0);

  @$pb.TagNumber(2)
  TranslationConfig get translationConfig => $_getN(1);
  @$pb.TagNumber(2)
  set translationConfig(TranslationConfig v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasTranslationConfig() => $_has(1);
  @$pb.TagNumber(2)
  void clearTranslationConfig() => clearField(2);
  @$pb.TagNumber(2)
  TranslationConfig ensureTranslationConfig() => $_ensure(1);
}

///  request for synchronous translation of each text in texts.
///  Available languages can be queried using ListSupportLanguagePairs RPC.
///  source and target languages must be specified, are currently two character
///  ISO codes, this will likely change to BCP-47 inline with other Riva Services
///  for GA.
class TranslateTextRequest extends $pb.GeneratedMessage {
  factory TranslateTextRequest({
    $core.Iterable<$core.String>? texts,
    $core.String? model,
    $core.String? sourceLanguage,
    $core.String? targetLanguage,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (texts != null) {
      $result.texts.addAll(texts);
    }
    if (model != null) {
      $result.model = model;
    }
    if (sourceLanguage != null) {
      $result.sourceLanguage = sourceLanguage;
    }
    if (targetLanguage != null) {
      $result.targetLanguage = targetLanguage;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  TranslateTextRequest._() : super();
  factory TranslateTextRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TranslateTextRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TranslateTextRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'texts')
    ..aOS(2, _omitFieldNames ? '' : 'model')
    ..aOS(3, _omitFieldNames ? '' : 'sourceLanguage')
    ..aOS(4, _omitFieldNames ? '' : 'targetLanguage')
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TranslateTextRequest clone() => TranslateTextRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TranslateTextRequest copyWith(void Function(TranslateTextRequest) updates) => super.copyWith((message) => updates(message as TranslateTextRequest)) as TranslateTextRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TranslateTextRequest create() => TranslateTextRequest._();
  TranslateTextRequest createEmptyInstance() => create();
  static $pb.PbList<TranslateTextRequest> createRepeated() => $pb.PbList<TranslateTextRequest>();
  @$core.pragma('dart2js:noInline')
  static TranslateTextRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TranslateTextRequest>(create);
  static TranslateTextRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get texts => $_getList(0);

  @$pb.TagNumber(2)
  $core.String get model => $_getSZ(1);
  @$pb.TagNumber(2)
  set model($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasModel() => $_has(1);
  @$pb.TagNumber(2)
  void clearModel() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get sourceLanguage => $_getSZ(2);
  @$pb.TagNumber(3)
  set sourceLanguage($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasSourceLanguage() => $_has(2);
  @$pb.TagNumber(3)
  void clearSourceLanguage() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get targetLanguage => $_getSZ(3);
  @$pb.TagNumber(4)
  set targetLanguage($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasTargetLanguage() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetLanguage() => clearField(4);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(4);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(4);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(4);
}

/// contains a single translation, collecting into the translate text response
/// Includes the target language code, since with multi lingual models there are
/// multiple possibilities.
class Translation extends $pb.GeneratedMessage {
  factory Translation({
    $core.String? text,
    $core.String? language,
  }) {
    final $result = create();
    if (text != null) {
      $result.text = text;
    }
    if (language != null) {
      $result.language = language;
    }
    return $result;
  }
  Translation._() : super();
  factory Translation.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Translation.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Translation', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'language')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Translation clone() => Translation()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Translation copyWith(void Function(Translation) updates) => super.copyWith((message) => updates(message as Translation)) as Translation;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Translation create() => Translation._();
  Translation createEmptyInstance() => create();
  static $pb.PbList<Translation> createRepeated() => $pb.PbList<Translation>();
  @$core.pragma('dart2js:noInline')
  static Translation getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Translation>(create);
  static Translation? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get language => $_getSZ(1);
  @$pb.TagNumber(2)
  set language($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLanguage() => $_has(1);
  @$pb.TagNumber(2)
  void clearLanguage() => clearField(2);
}

/// Translations are returned as text:language pairs.  These are 1:1 for the
/// passed in 'texts' from the request.
class TranslateTextResponse extends $pb.GeneratedMessage {
  factory TranslateTextResponse({
    $core.Iterable<Translation>? translations,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (translations != null) {
      $result.translations.addAll(translations);
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  TranslateTextResponse._() : super();
  factory TranslateTextResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TranslateTextResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TranslateTextResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..pc<Translation>(1, _omitFieldNames ? '' : 'translations', $pb.PbFieldType.PM, subBuilder: Translation.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TranslateTextResponse clone() => TranslateTextResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TranslateTextResponse copyWith(void Function(TranslateTextResponse) updates) => super.copyWith((message) => updates(message as TranslateTextResponse)) as TranslateTextResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TranslateTextResponse create() => TranslateTextResponse._();
  TranslateTextResponse createEmptyInstance() => create();
  static $pb.PbList<TranslateTextResponse> createRepeated() => $pb.PbList<TranslateTextResponse>();
  @$core.pragma('dart2js:noInline')
  static TranslateTextResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TranslateTextResponse>(create);
  static TranslateTextResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<Translation> get translations => $_getList(0);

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

/// Returns a map of model names to its source and target language pairs.
/// Can specificy a specific model name to retrieve only its language pairs.
class AvailableLanguageRequest extends $pb.GeneratedMessage {
  factory AvailableLanguageRequest({
    $core.String? model,
  }) {
    final $result = create();
    if (model != null) {
      $result.model = model;
    }
    return $result;
  }
  AvailableLanguageRequest._() : super();
  factory AvailableLanguageRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AvailableLanguageRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AvailableLanguageRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'model')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AvailableLanguageRequest clone() => AvailableLanguageRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AvailableLanguageRequest copyWith(void Function(AvailableLanguageRequest) updates) => super.copyWith((message) => updates(message as AvailableLanguageRequest)) as AvailableLanguageRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AvailableLanguageRequest create() => AvailableLanguageRequest._();
  AvailableLanguageRequest createEmptyInstance() => create();
  static $pb.PbList<AvailableLanguageRequest> createRepeated() => $pb.PbList<AvailableLanguageRequest>();
  @$core.pragma('dart2js:noInline')
  static AvailableLanguageRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AvailableLanguageRequest>(create);
  static AvailableLanguageRequest? _defaultInstance;

  /// If empty returns all available languages.
  @$pb.TagNumber(1)
  $core.String get model => $_getSZ(0);
  @$pb.TagNumber(1)
  set model($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasModel() => $_has(0);
  @$pb.TagNumber(1)
  void clearModel() => clearField(1);
}

class AvailableLanguageResponse_LanguagePair extends $pb.GeneratedMessage {
  factory AvailableLanguageResponse_LanguagePair({
    $core.Iterable<$core.String>? srcLang,
    $core.Iterable<$core.String>? tgtLang,
  }) {
    final $result = create();
    if (srcLang != null) {
      $result.srcLang.addAll(srcLang);
    }
    if (tgtLang != null) {
      $result.tgtLang.addAll(tgtLang);
    }
    return $result;
  }
  AvailableLanguageResponse_LanguagePair._() : super();
  factory AvailableLanguageResponse_LanguagePair.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AvailableLanguageResponse_LanguagePair.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AvailableLanguageResponse.LanguagePair', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'srcLang')
    ..pPS(2, _omitFieldNames ? '' : 'tgtLang')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AvailableLanguageResponse_LanguagePair clone() => AvailableLanguageResponse_LanguagePair()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AvailableLanguageResponse_LanguagePair copyWith(void Function(AvailableLanguageResponse_LanguagePair) updates) => super.copyWith((message) => updates(message as AvailableLanguageResponse_LanguagePair)) as AvailableLanguageResponse_LanguagePair;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AvailableLanguageResponse_LanguagePair create() => AvailableLanguageResponse_LanguagePair._();
  AvailableLanguageResponse_LanguagePair createEmptyInstance() => create();
  static $pb.PbList<AvailableLanguageResponse_LanguagePair> createRepeated() => $pb.PbList<AvailableLanguageResponse_LanguagePair>();
  @$core.pragma('dart2js:noInline')
  static AvailableLanguageResponse_LanguagePair getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AvailableLanguageResponse_LanguagePair>(create);
  static AvailableLanguageResponse_LanguagePair? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get srcLang => $_getList(0);

  @$pb.TagNumber(2)
  $core.List<$core.String> get tgtLang => $_getList(1);
}

/// Language pairs are the sets of src to tgt languages available per model.
/// languages contains all the model_name -> Language pair
class AvailableLanguageResponse extends $pb.GeneratedMessage {
  factory AvailableLanguageResponse({
    $core.Map<$core.String, AvailableLanguageResponse_LanguagePair>? languages,
  }) {
    final $result = create();
    if (languages != null) {
      $result.languages.addAll(languages);
    }
    return $result;
  }
  AvailableLanguageResponse._() : super();
  factory AvailableLanguageResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AvailableLanguageResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AvailableLanguageResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nmt'), createEmptyInstance: create)
    ..m<$core.String, AvailableLanguageResponse_LanguagePair>(1, _omitFieldNames ? '' : 'languages', entryClassName: 'AvailableLanguageResponse.LanguagesEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OM, valueCreator: AvailableLanguageResponse_LanguagePair.create, valueDefaultOrMaker: AvailableLanguageResponse_LanguagePair.getDefault, packageName: const $pb.PackageName('nvidia.riva.nmt'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AvailableLanguageResponse clone() => AvailableLanguageResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AvailableLanguageResponse copyWith(void Function(AvailableLanguageResponse) updates) => super.copyWith((message) => updates(message as AvailableLanguageResponse)) as AvailableLanguageResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AvailableLanguageResponse create() => AvailableLanguageResponse._();
  AvailableLanguageResponse createEmptyInstance() => create();
  static $pb.PbList<AvailableLanguageResponse> createRepeated() => $pb.PbList<AvailableLanguageResponse>();
  @$core.pragma('dart2js:noInline')
  static AvailableLanguageResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AvailableLanguageResponse>(create);
  static AvailableLanguageResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.Map<$core.String, AvailableLanguageResponse_LanguagePair> get languages => $_getMap(0);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
