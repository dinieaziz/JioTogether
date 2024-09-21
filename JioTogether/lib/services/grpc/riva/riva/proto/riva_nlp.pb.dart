//
//  Generated code. Do not modify.
//  source: riva/proto/riva_nlp.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'riva_common.pb.dart' as $5;

class RivaNLPConfigRequest extends $pb.GeneratedMessage {
  factory RivaNLPConfigRequest({
    $core.String? modelName,
  }) {
    final $result = create();
    if (modelName != null) {
      $result.modelName = modelName;
    }
    return $result;
  }
  RivaNLPConfigRequest._() : super();
  factory RivaNLPConfigRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaNLPConfigRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaNLPConfigRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaNLPConfigRequest clone() => RivaNLPConfigRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaNLPConfigRequest copyWith(void Function(RivaNLPConfigRequest) updates) => super.copyWith((message) => updates(message as RivaNLPConfigRequest)) as RivaNLPConfigRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigRequest create() => RivaNLPConfigRequest._();
  RivaNLPConfigRequest createEmptyInstance() => create();
  static $pb.PbList<RivaNLPConfigRequest> createRepeated() => $pb.PbList<RivaNLPConfigRequest>();
  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaNLPConfigRequest>(create);
  static RivaNLPConfigRequest? _defaultInstance;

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

class RivaNLPConfigResponse_Config extends $pb.GeneratedMessage {
  factory RivaNLPConfigResponse_Config({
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
  RivaNLPConfigResponse_Config._() : super();
  factory RivaNLPConfigResponse_Config.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaNLPConfigResponse_Config.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaNLPConfigResponse.Config', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'parameters', entryClassName: 'RivaNLPConfigResponse.Config.ParametersEntry', keyFieldType: $pb.PbFieldType.OS, valueFieldType: $pb.PbFieldType.OS, packageName: const $pb.PackageName('nvidia.riva.nlp'))
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaNLPConfigResponse_Config clone() => RivaNLPConfigResponse_Config()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaNLPConfigResponse_Config copyWith(void Function(RivaNLPConfigResponse_Config) updates) => super.copyWith((message) => updates(message as RivaNLPConfigResponse_Config)) as RivaNLPConfigResponse_Config;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigResponse_Config create() => RivaNLPConfigResponse_Config._();
  RivaNLPConfigResponse_Config createEmptyInstance() => create();
  static $pb.PbList<RivaNLPConfigResponse_Config> createRepeated() => $pb.PbList<RivaNLPConfigResponse_Config>();
  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigResponse_Config getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaNLPConfigResponse_Config>(create);
  static RivaNLPConfigResponse_Config? _defaultInstance;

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

class RivaNLPConfigResponse extends $pb.GeneratedMessage {
  factory RivaNLPConfigResponse({
    $core.Iterable<RivaNLPConfigResponse_Config>? modelConfig,
  }) {
    final $result = create();
    if (modelConfig != null) {
      $result.modelConfig.addAll(modelConfig);
    }
    return $result;
  }
  RivaNLPConfigResponse._() : super();
  factory RivaNLPConfigResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RivaNLPConfigResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RivaNLPConfigResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<RivaNLPConfigResponse_Config>(1, _omitFieldNames ? '' : 'modelConfig', $pb.PbFieldType.PM, subBuilder: RivaNLPConfigResponse_Config.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RivaNLPConfigResponse clone() => RivaNLPConfigResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RivaNLPConfigResponse copyWith(void Function(RivaNLPConfigResponse) updates) => super.copyWith((message) => updates(message as RivaNLPConfigResponse)) as RivaNLPConfigResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigResponse create() => RivaNLPConfigResponse._();
  RivaNLPConfigResponse createEmptyInstance() => create();
  static $pb.PbList<RivaNLPConfigResponse> createRepeated() => $pb.PbList<RivaNLPConfigResponse>();
  @$core.pragma('dart2js:noInline')
  static RivaNLPConfigResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RivaNLPConfigResponse>(create);
  static RivaNLPConfigResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<RivaNLPConfigResponse_Config> get modelConfig => $_getList(0);
}

/// NLPModelParams is a metadata message that is included in every request
/// message used by the Core NLP Service and is used to specify model
/// characteristics/requirements
class NLPModelParams extends $pb.GeneratedMessage {
  factory NLPModelParams({
    $core.String? modelName,
    $core.String? languageCode,
  }) {
    final $result = create();
    if (modelName != null) {
      $result.modelName = modelName;
    }
    if (languageCode != null) {
      $result.languageCode = languageCode;
    }
    return $result;
  }
  NLPModelParams._() : super();
  factory NLPModelParams.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory NLPModelParams.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NLPModelParams', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'modelName')
    ..aOS(3, _omitFieldNames ? '' : 'languageCode')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  NLPModelParams clone() => NLPModelParams()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  NLPModelParams copyWith(void Function(NLPModelParams) updates) => super.copyWith((message) => updates(message as NLPModelParams)) as NLPModelParams;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NLPModelParams create() => NLPModelParams._();
  NLPModelParams createEmptyInstance() => create();
  static $pb.PbList<NLPModelParams> createRepeated() => $pb.PbList<NLPModelParams>();
  @$core.pragma('dart2js:noInline')
  static NLPModelParams getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NLPModelParams>(create);
  static NLPModelParams? _defaultInstance;

  /// Requested model to use. If specified, this takes preference over
  /// language_code.
  @$pb.TagNumber(1)
  $core.String get modelName => $_getSZ(0);
  @$pb.TagNumber(1)
  set modelName($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasModelName() => $_has(0);
  @$pb.TagNumber(1)
  void clearModelName() => clearField(1);

  /// Specify language of the supplied text as a
  /// [BCP-47](https://www.rfc-editor.org/rfc/bcp/bcp47.txt) language tag.
  /// Defaults to "en-US" if not set.
  @$pb.TagNumber(3)
  $core.String get languageCode => $_getSZ(1);
  @$pb.TagNumber(3)
  set languageCode($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(3)
  $core.bool hasLanguageCode() => $_has(1);
  @$pb.TagNumber(3)
  void clearLanguageCode() => clearField(3);
}

/// TextTransformRequest is a request type intended for services like
/// TransformText which take an arbitrary text input
class TextTransformRequest extends $pb.GeneratedMessage {
  factory TextTransformRequest({
    $core.Iterable<$core.String>? text,
    $core.int? topN,
    NLPModelParams? model,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (text != null) {
      $result.text.addAll(text);
    }
    if (topN != null) {
      $result.topN = topN;
    }
    if (model != null) {
      $result.model = model;
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  TextTransformRequest._() : super();
  factory TextTransformRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextTransformRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextTransformRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'text')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'topN', $pb.PbFieldType.OU3)
    ..aOM<NLPModelParams>(3, _omitFieldNames ? '' : 'model', subBuilder: NLPModelParams.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextTransformRequest clone() => TextTransformRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextTransformRequest copyWith(void Function(TextTransformRequest) updates) => super.copyWith((message) => updates(message as TextTransformRequest)) as TextTransformRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextTransformRequest create() => TextTransformRequest._();
  TextTransformRequest createEmptyInstance() => create();
  static $pb.PbList<TextTransformRequest> createRepeated() => $pb.PbList<TextTransformRequest>();
  @$core.pragma('dart2js:noInline')
  static TextTransformRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextTransformRequest>(create);
  static TextTransformRequest? _defaultInstance;

  /// Each repeated text element is handled independently for handling multiple
  /// input strings with a single request
  @$pb.TagNumber(1)
  $core.List<$core.String> get text => $_getList(0);

  @$pb.TagNumber(2)
  $core.int get topN => $_getIZ(1);
  @$pb.TagNumber(2)
  set topN($core.int v) { $_setUnsignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasTopN() => $_has(1);
  @$pb.TagNumber(2)
  void clearTopN() => clearField(2);

  @$pb.TagNumber(3)
  NLPModelParams get model => $_getN(2);
  @$pb.TagNumber(3)
  set model(NLPModelParams v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasModel() => $_has(2);
  @$pb.TagNumber(3)
  void clearModel() => clearField(3);
  @$pb.TagNumber(3)
  NLPModelParams ensureModel() => $_ensure(2);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(3);
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(3);
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(3);
}

/// TextTransformResponse is returned by the TransformText method. Responses
/// are returned in the same order as they were requested.
class TextTransformResponse extends $pb.GeneratedMessage {
  factory TextTransformResponse({
    $core.Iterable<$core.String>? text,
    $5.RequestId? id,
  }) {
    final $result = create();
    if (text != null) {
      $result.text.addAll(text);
    }
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  TextTransformResponse._() : super();
  factory TextTransformResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextTransformResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextTransformResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'text')
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextTransformResponse clone() => TextTransformResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextTransformResponse copyWith(void Function(TextTransformResponse) updates) => super.copyWith((message) => updates(message as TextTransformResponse)) as TextTransformResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextTransformResponse create() => TextTransformResponse._();
  TextTransformResponse createEmptyInstance() => create();
  static $pb.PbList<TextTransformResponse> createRepeated() => $pb.PbList<TextTransformResponse>();
  @$core.pragma('dart2js:noInline')
  static TextTransformResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextTransformResponse>(create);
  static TextTransformResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get text => $_getList(0);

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

/// TextClassRequest is the input message to the ClassifyText service.
class TextClassRequest extends $pb.GeneratedMessage {
  factory TextClassRequest({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<$core.String>? text,
  @$core.Deprecated('This field is deprecated.')
    $core.int? topN,
  @$core.Deprecated('This field is deprecated.')
    NLPModelParams? model,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (text != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.text.addAll(text);
    }
    if (topN != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.topN = topN;
    }
    if (model != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.model = model;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  TextClassRequest._() : super();
  factory TextClassRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextClassRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextClassRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'text')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'topN', $pb.PbFieldType.OU3)
    ..aOM<NLPModelParams>(3, _omitFieldNames ? '' : 'model', subBuilder: NLPModelParams.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextClassRequest clone() => TextClassRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextClassRequest copyWith(void Function(TextClassRequest) updates) => super.copyWith((message) => updates(message as TextClassRequest)) as TextClassRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextClassRequest create() => TextClassRequest._();
  TextClassRequest createEmptyInstance() => create();
  static $pb.PbList<TextClassRequest> createRepeated() => $pb.PbList<TextClassRequest>();
  @$core.pragma('dart2js:noInline')
  static TextClassRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextClassRequest>(create);
  static TextClassRequest? _defaultInstance;

  /// Each repeated text element is handled independently for handling multiple
  /// input strings with a single request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<$core.String> get text => $_getList(0);

  /// Return the top N classification results for each input. 0 or 1 will return
  /// top class, otherwise N. Note: Current disabled.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.int get topN => $_getIZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set topN($core.int v) { $_setUnsignedInt32(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasTopN() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearTopN() => clearField(2);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  NLPModelParams get model => $_getN(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set model(NLPModelParams v) { setField(3, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasModel() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearModel() => clearField(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  NLPModelParams ensureModel() => $_ensure(2);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(3);
}

/// Classification messages return a class name and corresponding score
class Classification extends $pb.GeneratedMessage {
  factory Classification({
  @$core.Deprecated('This field is deprecated.')
    $core.String? className,
  @$core.Deprecated('This field is deprecated.')
    $core.double? score,
  }) {
    final $result = create();
    if (className != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.className = className;
    }
    if (score != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.score = score;
    }
    return $result;
  }
  Classification._() : super();
  factory Classification.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Classification.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Classification', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'className')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'score', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Classification clone() => Classification()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Classification copyWith(void Function(Classification) updates) => super.copyWith((message) => updates(message as Classification)) as Classification;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Classification create() => Classification._();
  Classification createEmptyInstance() => create();
  static $pb.PbList<Classification> createRepeated() => $pb.PbList<Classification>();
  @$core.pragma('dart2js:noInline')
  static Classification getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Classification>(create);
  static Classification? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get className => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set className($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasClassName() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearClassName() => clearField(1);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.double get score => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set score($core.double v) { $_setFloat(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasScore() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearScore() => clearField(2);
}

/// Span of a particular result
class Span extends $pb.GeneratedMessage {
  factory Span({
  @$core.Deprecated('This field is deprecated.')
    $core.int? start,
  @$core.Deprecated('This field is deprecated.')
    $core.int? end,
  }) {
    final $result = create();
    if (start != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.start = start;
    }
    if (end != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.end = end;
    }
    return $result;
  }
  Span._() : super();
  factory Span.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Span.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Span', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'start', $pb.PbFieldType.OU3)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'end', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Span clone() => Span()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Span copyWith(void Function(Span) updates) => super.copyWith((message) => updates(message as Span)) as Span;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Span create() => Span._();
  Span createEmptyInstance() => create();
  static $pb.PbList<Span> createRepeated() => $pb.PbList<Span>();
  @$core.pragma('dart2js:noInline')
  static Span getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Span>(create);
  static Span? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.int get start => $_getIZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set start($core.int v) { $_setUnsignedInt32(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasStart() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearStart() => clearField(1);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.int get end => $_getIZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set end($core.int v) { $_setUnsignedInt32(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasEnd() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearEnd() => clearField(2);
}

/// ClassificationResults contain zero or more Classification messages
/// If the number of Classifications is > 1, top_n > 1 must have been
/// specified.
class ClassificationResult extends $pb.GeneratedMessage {
  factory ClassificationResult({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<Classification>? labels,
  }) {
    final $result = create();
    if (labels != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.labels.addAll(labels);
    }
    return $result;
  }
  ClassificationResult._() : super();
  factory ClassificationResult.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ClassificationResult.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ClassificationResult', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<Classification>(1, _omitFieldNames ? '' : 'labels', $pb.PbFieldType.PM, subBuilder: Classification.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ClassificationResult clone() => ClassificationResult()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ClassificationResult copyWith(void Function(ClassificationResult) updates) => super.copyWith((message) => updates(message as ClassificationResult)) as ClassificationResult;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClassificationResult create() => ClassificationResult._();
  ClassificationResult createEmptyInstance() => create();
  static $pb.PbList<ClassificationResult> createRepeated() => $pb.PbList<ClassificationResult>();
  @$core.pragma('dart2js:noInline')
  static ClassificationResult getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ClassificationResult>(create);
  static ClassificationResult? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<Classification> get labels => $_getList(0);
}

/// TextClassResponse is the return message from the ClassifyText service.
class TextClassResponse extends $pb.GeneratedMessage {
  factory TextClassResponse({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<ClassificationResult>? results,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (results != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.results.addAll(results);
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  TextClassResponse._() : super();
  factory TextClassResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TextClassResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TextClassResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<ClassificationResult>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: ClassificationResult.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TextClassResponse clone() => TextClassResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TextClassResponse copyWith(void Function(TextClassResponse) updates) => super.copyWith((message) => updates(message as TextClassResponse)) as TextClassResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TextClassResponse create() => TextClassResponse._();
  TextClassResponse createEmptyInstance() => create();
  static $pb.PbList<TextClassResponse> createRepeated() => $pb.PbList<TextClassResponse>();
  @$core.pragma('dart2js:noInline')
  static TextClassResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TextClassResponse>(create);
  static TextClassResponse? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<ClassificationResult> get results => $_getList(0);

  /// The ID associated with the request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(1);
}

/// TokenClassRequest is the input message to the ClassifyText service.
class TokenClassRequest extends $pb.GeneratedMessage {
  factory TokenClassRequest({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<$core.String>? text,
  @$core.Deprecated('This field is deprecated.')
    $core.int? topN,
  @$core.Deprecated('This field is deprecated.')
    NLPModelParams? model,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (text != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.text.addAll(text);
    }
    if (topN != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.topN = topN;
    }
    if (model != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.model = model;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  TokenClassRequest._() : super();
  factory TokenClassRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TokenClassRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TokenClassRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'text')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'topN', $pb.PbFieldType.OU3)
    ..aOM<NLPModelParams>(4, _omitFieldNames ? '' : 'model', subBuilder: NLPModelParams.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TokenClassRequest clone() => TokenClassRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TokenClassRequest copyWith(void Function(TokenClassRequest) updates) => super.copyWith((message) => updates(message as TokenClassRequest)) as TokenClassRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TokenClassRequest create() => TokenClassRequest._();
  TokenClassRequest createEmptyInstance() => create();
  static $pb.PbList<TokenClassRequest> createRepeated() => $pb.PbList<TokenClassRequest>();
  @$core.pragma('dart2js:noInline')
  static TokenClassRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenClassRequest>(create);
  static TokenClassRequest? _defaultInstance;

  /// Each repeated text element is handled independently for handling multiple
  /// input strings with a single request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<$core.String> get text => $_getList(0);

  /// Return the top N classification results for each input. 0 or 1 will return
  /// top class, otherwise N.
  /// Note: Current disabled.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.int get topN => $_getIZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set topN($core.int v) { $_setUnsignedInt32(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasTopN() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearTopN() => clearField(3);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  NLPModelParams get model => $_getN(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  set model(NLPModelParams v) { setField(4, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.bool hasModel() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  void clearModel() => clearField(4);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  NLPModelParams ensureModel() => $_ensure(2);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(3);
}

/// TokenClassValue is used to correlate an input token with its classification
/// results
class TokenClassValue extends $pb.GeneratedMessage {
  factory TokenClassValue({
  @$core.Deprecated('This field is deprecated.')
    $core.String? token,
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<Classification>? label,
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<Span>? span,
  }) {
    final $result = create();
    if (token != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.token = token;
    }
    if (label != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.label.addAll(label);
    }
    if (span != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.span.addAll(span);
    }
    return $result;
  }
  TokenClassValue._() : super();
  factory TokenClassValue.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TokenClassValue.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TokenClassValue', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'token')
    ..pc<Classification>(2, _omitFieldNames ? '' : 'label', $pb.PbFieldType.PM, subBuilder: Classification.create)
    ..pc<Span>(3, _omitFieldNames ? '' : 'span', $pb.PbFieldType.PM, subBuilder: Span.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TokenClassValue clone() => TokenClassValue()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TokenClassValue copyWith(void Function(TokenClassValue) updates) => super.copyWith((message) => updates(message as TokenClassValue)) as TokenClassValue;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TokenClassValue create() => TokenClassValue._();
  TokenClassValue createEmptyInstance() => create();
  static $pb.PbList<TokenClassValue> createRepeated() => $pb.PbList<TokenClassValue>();
  @$core.pragma('dart2js:noInline')
  static TokenClassValue getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenClassValue>(create);
  static TokenClassValue? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get token => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set token($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasToken() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearToken() => clearField(1);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.List<Classification> get label => $_getList(1);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.List<Span> get span => $_getList(2);
}

/// TokenClassSequence is used for returning a sequence of TokenClassValue
/// objects in the original order of input tokens
class TokenClassSequence extends $pb.GeneratedMessage {
  factory TokenClassSequence({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<TokenClassValue>? results,
  }) {
    final $result = create();
    if (results != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.results.addAll(results);
    }
    return $result;
  }
  TokenClassSequence._() : super();
  factory TokenClassSequence.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TokenClassSequence.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TokenClassSequence', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<TokenClassValue>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: TokenClassValue.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TokenClassSequence clone() => TokenClassSequence()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TokenClassSequence copyWith(void Function(TokenClassSequence) updates) => super.copyWith((message) => updates(message as TokenClassSequence)) as TokenClassSequence;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TokenClassSequence create() => TokenClassSequence._();
  TokenClassSequence createEmptyInstance() => create();
  static $pb.PbList<TokenClassSequence> createRepeated() => $pb.PbList<TokenClassSequence>();
  @$core.pragma('dart2js:noInline')
  static TokenClassSequence getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenClassSequence>(create);
  static TokenClassSequence? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<TokenClassValue> get results => $_getList(0);
}

/// TokenClassResponse returns a single TokenClassSequence per input request
class TokenClassResponse extends $pb.GeneratedMessage {
  factory TokenClassResponse({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<TokenClassSequence>? results,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (results != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.results.addAll(results);
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  TokenClassResponse._() : super();
  factory TokenClassResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory TokenClassResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'TokenClassResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<TokenClassSequence>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: TokenClassSequence.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  TokenClassResponse clone() => TokenClassResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  TokenClassResponse copyWith(void Function(TokenClassResponse) updates) => super.copyWith((message) => updates(message as TokenClassResponse)) as TokenClassResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TokenClassResponse create() => TokenClassResponse._();
  TokenClassResponse createEmptyInstance() => create();
  static $pb.PbList<TokenClassResponse> createRepeated() => $pb.PbList<TokenClassResponse>();
  @$core.pragma('dart2js:noInline')
  static TokenClassResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<TokenClassResponse>(create);
  static TokenClassResponse? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<TokenClassSequence> get results => $_getList(0);

  /// The ID associated with the request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(1);
}

/// AnalyzeIntentContext is reserved for future use when we may send context back
/// in a a variety of different formats (including raw neural network hidden
/// states)
class AnalyzeIntentContext extends $pb.GeneratedMessage {
  factory AnalyzeIntentContext() => create();
  AnalyzeIntentContext._() : super();
  factory AnalyzeIntentContext.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeIntentContext.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeIntentContext', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeIntentContext clone() => AnalyzeIntentContext()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeIntentContext copyWith(void Function(AnalyzeIntentContext) updates) => super.copyWith((message) => updates(message as AnalyzeIntentContext)) as AnalyzeIntentContext;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentContext create() => AnalyzeIntentContext._();
  AnalyzeIntentContext createEmptyInstance() => create();
  static $pb.PbList<AnalyzeIntentContext> createRepeated() => $pb.PbList<AnalyzeIntentContext>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentContext getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeIntentContext>(create);
  static AnalyzeIntentContext? _defaultInstance;
}

enum AnalyzeIntentOptions_Context {
  previousIntent, 
  vectors, 
  notSet
}

/// AnalyzeIntentOptions is an optional configuration message to be sent as part
/// of an AnalyzeIntentRequest with query metadata
class AnalyzeIntentOptions extends $pb.GeneratedMessage {
  factory AnalyzeIntentOptions({
  @$core.Deprecated('This field is deprecated.')
    $core.String? previousIntent,
  @$core.Deprecated('This field is deprecated.')
    AnalyzeIntentContext? vectors,
  @$core.Deprecated('This field is deprecated.')
    $core.String? domain,
  @$core.Deprecated('This field is deprecated.')
    $core.String? lang,
  }) {
    final $result = create();
    if (previousIntent != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.previousIntent = previousIntent;
    }
    if (vectors != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.vectors = vectors;
    }
    if (domain != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.domain = domain;
    }
    if (lang != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.lang = lang;
    }
    return $result;
  }
  AnalyzeIntentOptions._() : super();
  factory AnalyzeIntentOptions.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeIntentOptions.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static const $core.Map<$core.int, AnalyzeIntentOptions_Context> _AnalyzeIntentOptions_ContextByTag = {
    1 : AnalyzeIntentOptions_Context.previousIntent,
    2 : AnalyzeIntentOptions_Context.vectors,
    0 : AnalyzeIntentOptions_Context.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeIntentOptions', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'previousIntent')
    ..aOM<AnalyzeIntentContext>(2, _omitFieldNames ? '' : 'vectors', subBuilder: AnalyzeIntentContext.create)
    ..aOS(3, _omitFieldNames ? '' : 'domain')
    ..aOS(4, _omitFieldNames ? '' : 'lang')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeIntentOptions clone() => AnalyzeIntentOptions()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeIntentOptions copyWith(void Function(AnalyzeIntentOptions) updates) => super.copyWith((message) => updates(message as AnalyzeIntentOptions)) as AnalyzeIntentOptions;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentOptions create() => AnalyzeIntentOptions._();
  AnalyzeIntentOptions createEmptyInstance() => create();
  static $pb.PbList<AnalyzeIntentOptions> createRepeated() => $pb.PbList<AnalyzeIntentOptions>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentOptions getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeIntentOptions>(create);
  static AnalyzeIntentOptions? _defaultInstance;

  AnalyzeIntentOptions_Context whichContext() => _AnalyzeIntentOptions_ContextByTag[$_whichOneof(0)]!;
  void clearContext() => clearField($_whichOneof(0));

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get previousIntent => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set previousIntent($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasPreviousIntent() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearPreviousIntent() => clearField(1);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeIntentContext get vectors => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set vectors(AnalyzeIntentContext v) { setField(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasVectors() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearVectors() => clearField(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeIntentContext ensureVectors() => $_ensure(1);

  /// Optional domain field. Domain must be supported otherwise an error will be
  /// returned. If left blank, a domain detector will be run first and then the
  /// query routed to the appropriate intent classifier (if it exists)
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.String get domain => $_getSZ(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set domain($core.String v) { $_setString(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasDomain() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearDomain() => clearField(3);

  /// Optional language field. Assumed to be "en-US" if not specified.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.String get lang => $_getSZ(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  set lang($core.String v) { $_setString(3, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.bool hasLang() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  void clearLang() => clearField(4);
}

/// AnalyzeIntentRequest is the input message for the AnalyzeIntent service
class AnalyzeIntentRequest extends $pb.GeneratedMessage {
  factory AnalyzeIntentRequest({
  @$core.Deprecated('This field is deprecated.')
    $core.String? query,
  @$core.Deprecated('This field is deprecated.')
    AnalyzeIntentOptions? options,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (query != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.query = query;
    }
    if (options != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.options = options;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  AnalyzeIntentRequest._() : super();
  factory AnalyzeIntentRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeIntentRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeIntentRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aOM<AnalyzeIntentOptions>(2, _omitFieldNames ? '' : 'options', subBuilder: AnalyzeIntentOptions.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeIntentRequest clone() => AnalyzeIntentRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeIntentRequest copyWith(void Function(AnalyzeIntentRequest) updates) => super.copyWith((message) => updates(message as AnalyzeIntentRequest)) as AnalyzeIntentRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentRequest create() => AnalyzeIntentRequest._();
  AnalyzeIntentRequest createEmptyInstance() => create();
  static $pb.PbList<AnalyzeIntentRequest> createRepeated() => $pb.PbList<AnalyzeIntentRequest>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeIntentRequest>(create);
  static AnalyzeIntentRequest? _defaultInstance;

  /// The string to analyze for intent and slots
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set query($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearQuery() => clearField(1);

  /// Optional configuration for the request, including providing context from
  /// previous turns and hardcoding a domain/language
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeIntentOptions get options => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set options(AnalyzeIntentOptions v) { setField(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasOptions() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearOptions() => clearField(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeIntentOptions ensureOptions() => $_ensure(1);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(2);
}

/// AnalyzeIntentResponse is returned by the AnalyzeIntent service, and includes
/// information related to the query's intent, (optionally) slot data, and its
/// domain.
class AnalyzeIntentResponse extends $pb.GeneratedMessage {
  factory AnalyzeIntentResponse({
  @$core.Deprecated('This field is deprecated.')
    Classification? intent,
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<TokenClassValue>? slots,
  @$core.Deprecated('This field is deprecated.')
    $core.String? domainStr,
  @$core.Deprecated('This field is deprecated.')
    Classification? domain,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (intent != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.intent = intent;
    }
    if (slots != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.slots.addAll(slots);
    }
    if (domainStr != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.domainStr = domainStr;
    }
    if (domain != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.domain = domain;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  AnalyzeIntentResponse._() : super();
  factory AnalyzeIntentResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeIntentResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeIntentResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOM<Classification>(1, _omitFieldNames ? '' : 'intent', subBuilder: Classification.create)
    ..pc<TokenClassValue>(2, _omitFieldNames ? '' : 'slots', $pb.PbFieldType.PM, subBuilder: TokenClassValue.create)
    ..aOS(3, _omitFieldNames ? '' : 'domainStr')
    ..aOM<Classification>(4, _omitFieldNames ? '' : 'domain', subBuilder: Classification.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeIntentResponse clone() => AnalyzeIntentResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeIntentResponse copyWith(void Function(AnalyzeIntentResponse) updates) => super.copyWith((message) => updates(message as AnalyzeIntentResponse)) as AnalyzeIntentResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentResponse create() => AnalyzeIntentResponse._();
  AnalyzeIntentResponse createEmptyInstance() => create();
  static $pb.PbList<AnalyzeIntentResponse> createRepeated() => $pb.PbList<AnalyzeIntentResponse>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeIntentResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeIntentResponse>(create);
  static AnalyzeIntentResponse? _defaultInstance;

  /// Intent classification result, including the label and score
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  Classification get intent => $_getN(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set intent(Classification v) { setField(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasIntent() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearIntent() => clearField(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  Classification ensureIntent() => $_ensure(0);

  /// List of tokens explicitly marked as filling a slot relevant to the intent,
  /// where the tokens may not exactly match the input (based on the recombined
  /// values after tokenization)
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.List<TokenClassValue> get slots => $_getList(1);

  ///  Returns the inferred domain for the query if not hardcoded in the request.
  ///  In the case where the domain was hardcoded in AnalyzeIntentRequest, the
  ///  returned domain is an exact match to the request. In the case where no
  ///  domain matches the query, intent and slots will be unset.
  ///
  ///  DEPRECATED, use Classification domain field.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.String get domainStr => $_getSZ(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set domainStr($core.String v) { $_setString(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasDomainStr() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearDomainStr() => clearField(3);

  /// Returns the inferred domain for the query if not hardcoded in the request.
  /// In the case where the domain was hardcoded in AnalyzeIntentRequest, the
  /// returned domain is an exact match to the request. In the case where no
  /// domain matches the query, intent and slots will be unset.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  Classification get domain => $_getN(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  set domain(Classification v) { setField(4, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.bool hasDomain() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  void clearDomain() => clearField(4);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  Classification ensureDomain() => $_ensure(3);

  /// The ID associated with the request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(4);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(4);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(4);
}

/// AnalyzeEntitiesOptions is an optional configuration message to be sent as
/// part of an AnalyzeEntitiesRequest with query metadata
class AnalyzeEntitiesOptions extends $pb.GeneratedMessage {
  factory AnalyzeEntitiesOptions({
  @$core.Deprecated('This field is deprecated.')
    $core.String? lang,
  }) {
    final $result = create();
    if (lang != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.lang = lang;
    }
    return $result;
  }
  AnalyzeEntitiesOptions._() : super();
  factory AnalyzeEntitiesOptions.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeEntitiesOptions.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeEntitiesOptions', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(4, _omitFieldNames ? '' : 'lang')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeEntitiesOptions clone() => AnalyzeEntitiesOptions()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeEntitiesOptions copyWith(void Function(AnalyzeEntitiesOptions) updates) => super.copyWith((message) => updates(message as AnalyzeEntitiesOptions)) as AnalyzeEntitiesOptions;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeEntitiesOptions create() => AnalyzeEntitiesOptions._();
  AnalyzeEntitiesOptions createEmptyInstance() => create();
  static $pb.PbList<AnalyzeEntitiesOptions> createRepeated() => $pb.PbList<AnalyzeEntitiesOptions>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeEntitiesOptions getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeEntitiesOptions>(create);
  static AnalyzeEntitiesOptions? _defaultInstance;

  /// Optional language field. Assumed to be "en-US" if not specified.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.String get lang => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  set lang($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  $core.bool hasLang() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(4)
  void clearLang() => clearField(4);
}

/// AnalyzeEntitiesRequest is the input message for the AnalyzeEntities service
class AnalyzeEntitiesRequest extends $pb.GeneratedMessage {
  factory AnalyzeEntitiesRequest({
  @$core.Deprecated('This field is deprecated.')
    $core.String? query,
  @$core.Deprecated('This field is deprecated.')
    AnalyzeEntitiesOptions? options,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (query != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.query = query;
    }
    if (options != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.options = options;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  AnalyzeEntitiesRequest._() : super();
  factory AnalyzeEntitiesRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AnalyzeEntitiesRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AnalyzeEntitiesRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..aOM<AnalyzeEntitiesOptions>(2, _omitFieldNames ? '' : 'options', subBuilder: AnalyzeEntitiesOptions.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AnalyzeEntitiesRequest clone() => AnalyzeEntitiesRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AnalyzeEntitiesRequest copyWith(void Function(AnalyzeEntitiesRequest) updates) => super.copyWith((message) => updates(message as AnalyzeEntitiesRequest)) as AnalyzeEntitiesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnalyzeEntitiesRequest create() => AnalyzeEntitiesRequest._();
  AnalyzeEntitiesRequest createEmptyInstance() => create();
  static $pb.PbList<AnalyzeEntitiesRequest> createRepeated() => $pb.PbList<AnalyzeEntitiesRequest>();
  @$core.pragma('dart2js:noInline')
  static AnalyzeEntitiesRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AnalyzeEntitiesRequest>(create);
  static AnalyzeEntitiesRequest? _defaultInstance;

  /// The string to analyze for intent and slots
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set query($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearQuery() => clearField(1);

  /// Optional configuration for the request, including providing context from
  /// previous turns and hardcoding a domain/language
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeEntitiesOptions get options => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set options(AnalyzeEntitiesOptions v) { setField(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasOptions() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearOptions() => clearField(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  AnalyzeEntitiesOptions ensureOptions() => $_ensure(1);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(2);
}

class NaturalQueryRequest extends $pb.GeneratedMessage {
  factory NaturalQueryRequest({
  @$core.Deprecated('This field is deprecated.')
    $core.String? query,
  @$core.Deprecated('This field is deprecated.')
    $core.int? topN,
  @$core.Deprecated('This field is deprecated.')
    $core.String? context,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (query != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.query = query;
    }
    if (topN != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.topN = topN;
    }
    if (context != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.context = context;
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  NaturalQueryRequest._() : super();
  factory NaturalQueryRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory NaturalQueryRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NaturalQueryRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'query')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'topN', $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'context')
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  NaturalQueryRequest clone() => NaturalQueryRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  NaturalQueryRequest copyWith(void Function(NaturalQueryRequest) updates) => super.copyWith((message) => updates(message as NaturalQueryRequest)) as NaturalQueryRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NaturalQueryRequest create() => NaturalQueryRequest._();
  NaturalQueryRequest createEmptyInstance() => create();
  static $pb.PbList<NaturalQueryRequest> createRepeated() => $pb.PbList<NaturalQueryRequest>();
  @$core.pragma('dart2js:noInline')
  static NaturalQueryRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NaturalQueryRequest>(create);
  static NaturalQueryRequest? _defaultInstance;

  /// The natural language query
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get query => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set query($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasQuery() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearQuery() => clearField(1);

  /// Maximum number of answers to return for the query. Defaults to 1 if not
  /// set.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.int get topN => $_getIZ(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set topN($core.int v) { $_setUnsignedInt32(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasTopN() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearTopN() => clearField(2);

  /// Context to search with the above query
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.String get context => $_getSZ(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  set context($core.String v) { $_setString(2, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  $core.bool hasContext() => $_has(2);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(3)
  void clearContext() => clearField(3);

  /// The ID to be associated with the request. If provided, this will be
  /// returned in the corresponding response.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(3);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(3);
}

class NaturalQueryResult extends $pb.GeneratedMessage {
  factory NaturalQueryResult({
  @$core.Deprecated('This field is deprecated.')
    $core.String? answer,
  @$core.Deprecated('This field is deprecated.')
    $core.double? score,
  }) {
    final $result = create();
    if (answer != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.answer = answer;
    }
    if (score != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.score = score;
    }
    return $result;
  }
  NaturalQueryResult._() : super();
  factory NaturalQueryResult.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory NaturalQueryResult.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NaturalQueryResult', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'answer')
    ..a<$core.double>(2, _omitFieldNames ? '' : 'score', $pb.PbFieldType.OF)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  NaturalQueryResult clone() => NaturalQueryResult()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  NaturalQueryResult copyWith(void Function(NaturalQueryResult) updates) => super.copyWith((message) => updates(message as NaturalQueryResult)) as NaturalQueryResult;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NaturalQueryResult create() => NaturalQueryResult._();
  NaturalQueryResult createEmptyInstance() => create();
  static $pb.PbList<NaturalQueryResult> createRepeated() => $pb.PbList<NaturalQueryResult>();
  @$core.pragma('dart2js:noInline')
  static NaturalQueryResult getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NaturalQueryResult>(create);
  static NaturalQueryResult? _defaultInstance;

  /// text which answers the query
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.String get answer => $_getSZ(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  set answer($core.String v) { $_setString(0, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.bool hasAnswer() => $_has(0);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  void clearAnswer() => clearField(1);

  /// Score representing confidence in result
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.double get score => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  set score($core.double v) { $_setFloat(1, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  $core.bool hasScore() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(2)
  void clearScore() => clearField(2);
}

class NaturalQueryResponse extends $pb.GeneratedMessage {
  factory NaturalQueryResponse({
  @$core.Deprecated('This field is deprecated.')
    $core.Iterable<NaturalQueryResult>? results,
  @$core.Deprecated('This field is deprecated.')
    $5.RequestId? id,
  }) {
    final $result = create();
    if (results != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.results.addAll(results);
    }
    if (id != null) {
      // ignore: deprecated_member_use_from_same_package
      $result.id = id;
    }
    return $result;
  }
  NaturalQueryResponse._() : super();
  factory NaturalQueryResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory NaturalQueryResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'NaturalQueryResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'nvidia.riva.nlp'), createEmptyInstance: create)
    ..pc<NaturalQueryResult>(1, _omitFieldNames ? '' : 'results', $pb.PbFieldType.PM, subBuilder: NaturalQueryResult.create)
    ..aOM<$5.RequestId>(100, _omitFieldNames ? '' : 'id', subBuilder: $5.RequestId.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  NaturalQueryResponse clone() => NaturalQueryResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  NaturalQueryResponse copyWith(void Function(NaturalQueryResponse) updates) => super.copyWith((message) => updates(message as NaturalQueryResponse)) as NaturalQueryResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static NaturalQueryResponse create() => NaturalQueryResponse._();
  NaturalQueryResponse createEmptyInstance() => create();
  static $pb.PbList<NaturalQueryResponse> createRepeated() => $pb.PbList<NaturalQueryResponse>();
  @$core.pragma('dart2js:noInline')
  static NaturalQueryResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<NaturalQueryResponse>(create);
  static NaturalQueryResponse? _defaultInstance;

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(1)
  $core.List<NaturalQueryResult> get results => $_getList(0);

  /// The ID associated with the request
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId get id => $_getN(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  set id($5.RequestId v) { setField(100, v); }
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $core.bool hasId() => $_has(1);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  void clearId() => clearField(100);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(100)
  $5.RequestId ensureId() => $_ensure(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
