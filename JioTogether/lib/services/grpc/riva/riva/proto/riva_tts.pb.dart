//
//  Generated code. Do not modify.
//  source: riva/proto/riva_tts.proto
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

class RivaSynthesisConfigRequest extends $pb.GeneratedMessage {
  factory RivaSynthesisConfigRequest({
    $core.String? modelName,
  }) {
    final $result = create();
    if (modelName != null) {
      $result.modelName = modelName;
    }
    return $result;
  }
  RivaSynthesisConfigRequest._() : super();
  factory RivaSynthesisConfigRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSynthesisConfigRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSynthesisConfigRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigRequest clone() => RivaSynthesisConfigRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigRequest copyWith(void Function(RivaSynthesisConfigRequest) updates) => super.copyWith((message) => updates(message as RivaSynthesisConfigRequest)) as RivaSynthesisConfigRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigRequest create() => RivaSynthesisConfigRequest._();
  RivaSynthesisConfigRequest createEmptyInstance() => create();
  static $pb.PbList<RivaSynthesisConfigRequest> createRepeated() => $pb.PbList<RivaSynthesisConfigRequest>();
  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSynthesisConfigRequest>(create);
  static RivaSynthesisConfigRequest? _defaultInstance;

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

class RivaSynthesisConfigResponse_Config extends $pb.GeneratedMessage {
  factory RivaSynthesisConfigResponse_Config({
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
  RivaSynthesisConfigResponse_Config._() : super();
  factory RivaSynthesisConfigResponse_Config.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSynthesisConfigResponse_Config.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSynthesisConfigResponse.Config', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'parameters', entryClassName: 'RivaSynthesisConfigResponse.Config.ParametersEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('nvidia.riva.tts'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigResponse_Config clone() => RivaSynthesisConfigResponse_Config()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigResponse_Config copyWith(void Function(RivaSynthesisConfigResponse_Config) updates) => super.copyWith((message) => updates(message as RivaSynthesisConfigResponse_Config)) as RivaSynthesisConfigResponse_Config;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigResponse_Config create() => RivaSynthesisConfigResponse_Config._();
  RivaSynthesisConfigResponse_Config createEmptyInstance() => create();
  static $pb.PbList<RivaSynthesisConfigResponse_Config> createRepeated() => $pb.PbList<RivaSynthesisConfigResponse_Config>();
  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigResponse_Config getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSynthesisConfigResponse_Config>(create);
  static RivaSynthesisConfigResponse_Config? _defaultInstance;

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

class RivaSynthesisConfigResponse extends $pb.GeneratedMessage {
  factory RivaSynthesisConfigResponse({
    $core.Iterable<RivaSynthesisConfigResponse_Config>? modelConfig,
  }) {
    final $result = create();
    if (modelConfig != null) {
      $result.modelConfig.addAll(modelConfig);
    }
    return $result;
  }
  RivaSynthesisConfigResponse._() : super();
  factory RivaSynthesisConfigResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaSynthesisConfigResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaSynthesisConfigResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..pc<RivaSynthesisConfigResponse_Config>(1, _omitFieldNames ? '' : 'modelConfig', $pb.PbFieldType.PM, subBuilder: RivaSynthesisConfigResponse_Config.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigResponse clone() => RivaSynthesisConfigResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaSynthesisConfigResponse copyWith(void Function(RivaSynthesisConfigResponse) updates) => super.copyWith((message) => updates(message as RivaSynthesisConfigResponse)) as RivaSynthesisConfigResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigResponse create() => RivaSynthesisConfigResponse._();
  RivaSynthesisConfigResponse createEmptyInstance() => create();
  static $pb.PbList<RivaSynthesisConfigResponse> createRepeated() => $pb.PbList<RivaSynthesisConfigResponse>();
  @$core.pragma('dart2js:noInline')
  static RivaSynthesisConfigResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaSynthesisConfigResponse>(create);
  static RivaSynthesisConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<RivaSynthesisConfigResponse_Config> get modelConfig => $_getList(0);
}

/// Required for Zero Shot model
class ZeroShotData extends $pb.GeneratedMessage {
  factory ZeroShotData({
    $core.List<$core.int>? audioPrompt,
    $core.int? sampleRateHz,
    $6.AudioEncoding? encoding,
    $core.int? quality,
  }) {
    final $result = create();
    if (audioPrompt != null) {
      $result.audioPrompt = audioPrompt;
    }
    if (sampleRateHz != null) {
      $result.sampleRateHz = sampleRateHz;
    }
    if (encoding != null) {
      $result.encoding = encoding;
    }
    if (quality != null) {
      $result.quality = quality;
    }
    return $result;
  }
  ZeroShotData._() : super();
  factory ZeroShotData.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ZeroShotData.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ZeroShotData', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'audioPrompt', $pb.PbFieldType.OY)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'sampleRateHz', $pb.PbFieldType.O3)
    ..e<$6.AudioEncoding>(3, _omitFieldNames ? '' : 'encoding', $pb.PbFieldType.OE, defaultOrMaker: $6.AudioEncoding.ENCODING_UNSPECIFIED, valueOf: $6.AudioEncoding.valueOf, enumValues: $6.AudioEncoding.values)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'quality', $pb.PbFieldType.O3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ZeroShotData clone() => ZeroShotData()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ZeroShotData copyWith(void Function(ZeroShotData) updates) => super.copyWith((message) => updates(message as ZeroShotData)) as ZeroShotData;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ZeroShotData create() => ZeroShotData._();
  ZeroShotData createEmptyInstance() => create();
  static $pb.PbList<ZeroShotData> createRepeated() => $pb.PbList<ZeroShotData>();
  @$core.pragma('dart2js:noInline')
  static ZeroShotData getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ZeroShotData>(create);
  static ZeroShotData? _defaultInstance;

  /// Audio prompt for Zero Shot model. Duration should be between 3 to 10 seconds.
  @$pb.TagNumber(1)
  $core.List<$core.int> get audioPrompt => $_getN(0);
  @$pb.TagNumber(1)
  set audioPrompt($core.List<$core.int> v) { $_setBytes(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAudioPrompt() => $_has(0);
  @$pb.TagNumber(1)
  void clearAudioPrompt() => clearField(1);

  /// Sample rate for input audio prompt.
  @$pb.TagNumber(2)
  $core.int get sampleRateHz => $_getIZ(1);
  @$pb.TagNumber(2)
  set sampleRateHz($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasSampleRateHz() => $_has(1);
  @$pb.TagNumber(2)
  void clearSampleRateHz() => clearField(2);

  /// Encoding of audio prompt. Supported encodings are LINEAR_PCM and OGGOPUS.
  @$pb.TagNumber(3)
  $6.AudioEncoding get encoding => $_getN(2);
  @$pb.TagNumber(3)
  set encoding($6.AudioEncoding v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasEncoding() => $_has(2);
  @$pb.TagNumber(3)
  void clearEncoding() => clearField(3);

  /// The number of times user wants to pass audio through decoder. This ranges
  /// between 1-40. Defaults to 20.
  @$pb.TagNumber(4)
  $core.int get quality => $_getIZ(3);
  @$pb.TagNumber(4)
  set quality($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasQuality() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuality() => clearField(4);
}

class SynthesizeSpeechRequest extends $pb.GeneratedMessage {
  factory SynthesizeSpeechRequest({
    $core.String? text,
    $core.String? languageCode,
    $6.AudioEncoding? encoding,
    $core.int? sampleRateHz,
    $core.String? voiceName,
    ZeroShotData? zeroShotData,
    $core.String? customDictionary,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (text != null) {
      $result.text = text;
    }
    if (languageCode != null) {
      $result.languageCode = languageCode;
    }
    if (encoding != null) {
      $result.encoding = encoding;
    }
    if (sampleRateHz != null) {
      $result.sampleRateHz = sampleRateHz;
    }
    if (voiceName != null) {
      $result.voiceName = voiceName;
    }
    if (zeroShotData != null) {
      $result.zeroShotData = zeroShotData;
    }
    if (customDictionary != null) {
      $result.customDictionary = customDictionary;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  SynthesizeSpeechRequest._() : super();
  factory SynthesizeSpeechRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SynthesizeSpeechRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SynthesizeSpeechRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'languageCode')
    ..e<$6.AudioEncoding>(3, _omitFieldNames ? '' : 'encoding', $pb.PbFieldType.OE, defaultOrMaker: $6.AudioEncoding.ENCODING_UNSPECIFIED, valueOf: $6.AudioEncoding.valueOf, enumValues: $6.AudioEncoding.values)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'sampleRateHz', $pb.PbFieldType.O3)
    ..aOS(5, _omitFieldNames ? '' : 'voiceName')
    ..aOM<ZeroShotData>(6, _omitFieldNames ? '' : 'zeroShotData', subBuilder: ZeroShotData.create)
    ..aOS(7, _omitFieldNames ? '' : 'customDictionary')
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechRequest clone() => SynthesizeSpeechRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechRequest copyWith(void Function(SynthesizeSpeechRequest) updates) => super.copyWith((message) => updates(message as SynthesizeSpeechRequest)) as SynthesizeSpeechRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechRequest create() => SynthesizeSpeechRequest._();
  SynthesizeSpeechRequest createEmptyInstance() => create();
  static $pb.PbList<SynthesizeSpeechRequest> createRepeated() => $pb.PbList<SynthesizeSpeechRequest>();
  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SynthesizeSpeechRequest>(create);
  static SynthesizeSpeechRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get languageCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set languageCode($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasLanguageCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearLanguageCode() => clearField(2);

  /// audio encoding params
  @$pb.TagNumber(3)
  $6.AudioEncoding get encoding => $_getN(2);
  @$pb.TagNumber(3)
  set encoding($6.AudioEncoding v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasEncoding() => $_has(2);
  @$pb.TagNumber(3)
  void clearEncoding() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get sampleRateHz => $_getIZ(3);
  @$pb.TagNumber(4)
  set sampleRateHz($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasSampleRateHz() => $_has(3);
  @$pb.TagNumber(4)
  void clearSampleRateHz() => clearField(4);

  /// voice params
  @$pb.TagNumber(5)
  $core.String get voiceName => $_getSZ(4);
  @$pb.TagNumber(5)
  set voiceName($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasVoiceName() => $_has(4);
  @$pb.TagNumber(5)
  void clearVoiceName() => clearField(5);

  /// Zero Shot model params
  @$pb.TagNumber(6)
  ZeroShotData get zeroShotData => $_getN(5);
  @$pb.TagNumber(6)
  set zeroShotData(ZeroShotData v) { setField(6, v); }
  @$pb.TagNumber(6)
  $core.bool hasZeroShotData() => $_has(5);
  @$pb.TagNumber(6)
  void clearZeroShotData() => clearField(6);
  @$pb.TagNumber(6)
  ZeroShotData ensureZeroShotData() => $_ensure(5);

  /// A string containing comma-separated key-value pairs of
  /// grapheme and corresponding phoneme separated by double spaces.
  @$pb.TagNumber(7)
  $core.String get customDictionary => $_getSZ(6);
  @$pb.TagNumber(7)
  set customDictionary($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasCustomDictionary() => $_has(6);
  @$pb.TagNumber(7)
  void clearCustomDictionary() => clearField(7);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(7);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(7);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(7);
}

class SynthesizeSpeechResponseMetadata extends $pb.GeneratedMessage {
  factory SynthesizeSpeechResponseMetadata({
    $core.String? text,
    $core.String? processedText,
    $core.Iterable<$core.double>? predictedDurations,
  }) {
    final $result = create();
    if (text != null) {
      $result.text = text;
    }
    if (processedText != null) {
      $result.processedText = processedText;
    }
    if (predictedDurations != null) {
      $result.predictedDurations.addAll(predictedDurations);
    }
    return $result;
  }
  SynthesizeSpeechResponseMetadata._() : super();
  factory SynthesizeSpeechResponseMetadata.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SynthesizeSpeechResponseMetadata.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SynthesizeSpeechResponseMetadata', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'text')
    ..aOS(2, _omitFieldNames ? '' : 'processedText')
    ..p<$core.double>(8, _omitFieldNames ? '' : 'predictedDurations', $pb.PbFieldType.KF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechResponseMetadata clone() => SynthesizeSpeechResponseMetadata()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechResponseMetadata copyWith(void Function(SynthesizeSpeechResponseMetadata) updates) => super.copyWith((message) => updates(message as SynthesizeSpeechResponseMetadata)) as SynthesizeSpeechResponseMetadata;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechResponseMetadata create() => SynthesizeSpeechResponseMetadata._();
  SynthesizeSpeechResponseMetadata createEmptyInstance() => create();
  static $pb.PbList<SynthesizeSpeechResponseMetadata> createRepeated() => $pb.PbList<SynthesizeSpeechResponseMetadata>();
  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechResponseMetadata getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SynthesizeSpeechResponseMetadata>(create);
  static SynthesizeSpeechResponseMetadata? _defaultInstance;

  /// Currently experimental API addition that returns the input text
  /// after preprocessing has been completed as well as the predicted
  /// duration for each token.
  /// Note: this message is subject to future breaking changes, and potential
  /// removal.
  @$pb.TagNumber(1)
  $core.String get text => $_getSZ(0);
  @$pb.TagNumber(1)
  set text($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasText() => $_has(0);
  @$pb.TagNumber(1)
  void clearText() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get processedText => $_getSZ(1);
  @$pb.TagNumber(2)
  set processedText($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasProcessedText() => $_has(1);
  @$pb.TagNumber(2)
  void clearProcessedText() => clearField(2);

  @$pb.TagNumber(8)
  $core.List<$core.double> get predictedDurations => $_getList(2);
}

class SynthesizeSpeechResponse extends $pb.GeneratedMessage {
  factory SynthesizeSpeechResponse({
    $core.List<$core.int>? audio,
    SynthesizeSpeechResponseMetadata? meta,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (audio != null) {
      $result.audio = audio;
    }
    if (meta != null) {
      $result.meta = meta;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  SynthesizeSpeechResponse._() : super();
  factory SynthesizeSpeechResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory SynthesizeSpeechResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'SynthesizeSpeechResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.tts'), createEmptyInstance: create)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'audio', $pb.PbFieldType.OY)
    ..aOM<SynthesizeSpeechResponseMetadata>(2, _omitFieldNames ? '' : 'meta', subBuilder: SynthesizeSpeechResponseMetadata.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechResponse clone() => SynthesizeSpeechResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  SynthesizeSpeechResponse copyWith(void Function(SynthesizeSpeechResponse) updates) => super.copyWith((message) => updates(message as SynthesizeSpeechResponse)) as SynthesizeSpeechResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechResponse create() => SynthesizeSpeechResponse._();
  SynthesizeSpeechResponse createEmptyInstance() => create();
  static $pb.PbList<SynthesizeSpeechResponse> createRepeated() => $pb.PbList<SynthesizeSpeechResponse>();
  @$core.pragma('dart2js:noInline')
  static SynthesizeSpeechResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SynthesizeSpeechResponse>(create);
  static SynthesizeSpeechResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get audio => $_getN(0);
  @$pb.TagNumber(1)
  set audio($core.List<$core.int> v) { $_setBytes(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasAudio() => $_has(0);
  @$pb.TagNumber(1)
  void clearAudio() => clearField(1);

  @$pb.TagNumber(2)
  SynthesizeSpeechResponseMetadata get meta => $_getN(1);
  @$pb.TagNumber(2)
  set meta(SynthesizeSpeechResponseMetadata v) { setField(2, v); }
  @$pb.TagNumber(2)
  $core.bool hasMeta() => $_has(1);
  @$pb.TagNumber(2)
  void clearMeta() => clearField(2);
  @$pb.TagNumber(2)
  SynthesizeSpeechResponseMetadata ensureMeta() => $_ensure(1);

  /// The ID associated with the request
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


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
