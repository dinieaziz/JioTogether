//
//  Generated code. Do not modify.
//  source: reward.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class Reward extends $pb.GeneratedMessage {
  factory Reward({
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQuantity,
    $core.String? points,
  }) {
    final $result = create();
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (quantity != null) {
      $result.quantity = quantity;
    }
    if (availableQuantity != null) {
      $result.availableQuantity = availableQuantity;
    }
    if (points != null) {
      $result.points = points;
    }
    return $result;
  }
  Reward._() : super();
  factory Reward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Reward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Reward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'quantity', $pb.PbFieldType.O3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'availableQuantity', $pb.PbFieldType.O3, protoName: 'availableQuantity')
    ..aOS(5, _omitFieldNames ? '' : 'points')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Reward clone() => Reward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Reward copyWith(void Function(Reward) updates) => super.copyWith((message) => updates(message as Reward)) as Reward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Reward create() => Reward._();
  Reward createEmptyInstance() => create();
  static $pb.PbList<Reward> createRepeated() => $pb.PbList<Reward>();
  @$core.pragma('dart2js:noInline')
  static Reward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Reward>(create);
  static Reward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get quantity => $_getIZ(2);
  @$pb.TagNumber(3)
  set quantity($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasQuantity() => $_has(2);
  @$pb.TagNumber(3)
  void clearQuantity() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get availableQuantity => $_getIZ(3);
  @$pb.TagNumber(4)
  set availableQuantity($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasAvailableQuantity() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvailableQuantity() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get points => $_getSZ(4);
  @$pb.TagNumber(5)
  set points($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasPoints() => $_has(4);
  @$pb.TagNumber(5)
  void clearPoints() => clearField(5);
}

class ProtoReward extends $pb.GeneratedMessage {
  factory ProtoReward({
    $core.String? id,
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQuantity,
    $core.String? points,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (quantity != null) {
      $result.quantity = quantity;
    }
    if (availableQuantity != null) {
      $result.availableQuantity = availableQuantity;
    }
    if (points != null) {
      $result.points = points;
    }
    return $result;
  }
  ProtoReward._() : super();
  factory ProtoReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ProtoReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ProtoReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'quantity', $pb.PbFieldType.O3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'availableQuantity', $pb.PbFieldType.O3, protoName: 'availableQuantity')
    ..aOS(6, _omitFieldNames ? '' : 'points')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ProtoReward clone() => ProtoReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ProtoReward copyWith(void Function(ProtoReward) updates) => super.copyWith((message) => updates(message as ProtoReward)) as ProtoReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoReward create() => ProtoReward._();
  ProtoReward createEmptyInstance() => create();
  static $pb.PbList<ProtoReward> createRepeated() => $pb.PbList<ProtoReward>();
  @$core.pragma('dart2js:noInline')
  static ProtoReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProtoReward>(create);
  static ProtoReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get quantity => $_getIZ(3);
  @$pb.TagNumber(4)
  set quantity($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasQuantity() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantity() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get availableQuantity => $_getIZ(4);
  @$pb.TagNumber(5)
  set availableQuantity($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvailableQuantity() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvailableQuantity() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get points => $_getSZ(5);
  @$pb.TagNumber(6)
  set points($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasPoints() => $_has(5);
  @$pb.TagNumber(6)
  void clearPoints() => clearField(6);
}

class Rewards extends $pb.GeneratedMessage {
  factory Rewards({
    $core.Iterable<ProtoReward>? rewards,
  }) {
    final $result = create();
    if (rewards != null) {
      $result.rewards.addAll(rewards);
    }
    return $result;
  }
  Rewards._() : super();
  factory Rewards.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Rewards.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Rewards', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..pc<ProtoReward>(1, _omitFieldNames ? '' : 'rewards', $pb.PbFieldType.PM, subBuilder: ProtoReward.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Rewards clone() => Rewards()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Rewards copyWith(void Function(Rewards) updates) => super.copyWith((message) => updates(message as Rewards)) as Rewards;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Rewards create() => Rewards._();
  Rewards createEmptyInstance() => create();
  static $pb.PbList<Rewards> createRepeated() => $pb.PbList<Rewards>();
  @$core.pragma('dart2js:noInline')
  static Rewards getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Rewards>(create);
  static Rewards? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoReward> get rewards => $_getList(0);
}

class OneReward extends $pb.GeneratedMessage {
  factory OneReward({
    $core.String? id,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  OneReward._() : super();
  factory OneReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OneReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OneReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OneReward clone() => OneReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OneReward copyWith(void Function(OneReward) updates) => super.copyWith((message) => updates(message as OneReward)) as OneReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneReward create() => OneReward._();
  OneReward createEmptyInstance() => create();
  static $pb.PbList<OneReward> createRepeated() => $pb.PbList<OneReward>();
  @$core.pragma('dart2js:noInline')
  static OneReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OneReward>(create);
  static OneReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);
}

class UpdateOneReward extends $pb.GeneratedMessage {
  factory UpdateOneReward({
    $core.String? id,
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQuantity,
    $core.String? points,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (quantity != null) {
      $result.quantity = quantity;
    }
    if (availableQuantity != null) {
      $result.availableQuantity = availableQuantity;
    }
    if (points != null) {
      $result.points = points;
    }
    return $result;
  }
  UpdateOneReward._() : super();
  factory UpdateOneReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateOneReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateOneReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'quantity', $pb.PbFieldType.O3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'availableQuantity', $pb.PbFieldType.O3, protoName: 'availableQuantity')
    ..aOS(6, _omitFieldNames ? '' : 'points')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateOneReward clone() => UpdateOneReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateOneReward copyWith(void Function(UpdateOneReward) updates) => super.copyWith((message) => updates(message as UpdateOneReward)) as UpdateOneReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateOneReward create() => UpdateOneReward._();
  UpdateOneReward createEmptyInstance() => create();
  static $pb.PbList<UpdateOneReward> createRepeated() => $pb.PbList<UpdateOneReward>();
  @$core.pragma('dart2js:noInline')
  static UpdateOneReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateOneReward>(create);
  static UpdateOneReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get quantity => $_getIZ(3);
  @$pb.TagNumber(4)
  set quantity($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasQuantity() => $_has(3);
  @$pb.TagNumber(4)
  void clearQuantity() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get availableQuantity => $_getIZ(4);
  @$pb.TagNumber(5)
  set availableQuantity($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvailableQuantity() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvailableQuantity() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get points => $_getSZ(5);
  @$pb.TagNumber(6)
  set points($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasPoints() => $_has(5);
  @$pb.TagNumber(6)
  void clearPoints() => clearField(6);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
