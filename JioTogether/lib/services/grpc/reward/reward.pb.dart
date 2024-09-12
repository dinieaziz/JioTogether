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

/// Reward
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

/// User reward
class RedeemRequest extends $pb.GeneratedMessage {
  factory RedeemRequest({
    $core.String? userid,
    $core.String? rewardid,
    $core.String? points,
    $core.String? status,
    $core.String? remarks,
  }) {
    final $result = create();
    if (userid != null) {
      $result.userid = userid;
    }
    if (rewardid != null) {
      $result.rewardid = rewardid;
    }
    if (points != null) {
      $result.points = points;
    }
    if (status != null) {
      $result.status = status;
    }
    if (remarks != null) {
      $result.remarks = remarks;
    }
    return $result;
  }
  RedeemRequest._() : super();
  factory RedeemRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RedeemRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RedeemRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'rewardid')
    ..aOS(3, _omitFieldNames ? '' : 'points')
    ..aOS(4, _omitFieldNames ? '' : 'status')
    ..aOS(5, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RedeemRequest clone() => RedeemRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RedeemRequest copyWith(void Function(RedeemRequest) updates) => super.copyWith((message) => updates(message as RedeemRequest)) as RedeemRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RedeemRequest create() => RedeemRequest._();
  RedeemRequest createEmptyInstance() => create();
  static $pb.PbList<RedeemRequest> createRepeated() => $pb.PbList<RedeemRequest>();
  @$core.pragma('dart2js:noInline')
  static RedeemRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RedeemRequest>(create);
  static RedeemRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get rewardid => $_getSZ(1);
  @$pb.TagNumber(2)
  set rewardid($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRewardid() => $_has(1);
  @$pb.TagNumber(2)
  void clearRewardid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get points => $_getSZ(2);
  @$pb.TagNumber(3)
  set points($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasPoints() => $_has(2);
  @$pb.TagNumber(3)
  void clearPoints() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get status => $_getSZ(3);
  @$pb.TagNumber(4)
  set status($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get remarks => $_getSZ(4);
  @$pb.TagNumber(5)
  set remarks($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRemarks() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemarks() => clearField(5);
}

class RedeemRespond extends $pb.GeneratedMessage {
  factory RedeemRespond({
    $core.bool? success,
    $core.String? message,
  }) {
    final $result = create();
    if (success != null) {
      $result.success = success;
    }
    if (message != null) {
      $result.message = message;
    }
    return $result;
  }
  RedeemRespond._() : super();
  factory RedeemRespond.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RedeemRespond.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RedeemRespond', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'success')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RedeemRespond clone() => RedeemRespond()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RedeemRespond copyWith(void Function(RedeemRespond) updates) => super.copyWith((message) => updates(message as RedeemRespond)) as RedeemRespond;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RedeemRespond create() => RedeemRespond._();
  RedeemRespond createEmptyInstance() => create();
  static $pb.PbList<RedeemRespond> createRepeated() => $pb.PbList<RedeemRespond>();
  @$core.pragma('dart2js:noInline')
  static RedeemRespond getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RedeemRespond>(create);
  static RedeemRespond? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get success => $_getBF(0);
  @$pb.TagNumber(1)
  set success($core.bool v) { $_setBool(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasSuccess() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuccess() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => clearField(2);
}

class UserRewardsRequest extends $pb.GeneratedMessage {
  factory UserRewardsRequest({
    $core.String? userid,
  }) {
    final $result = create();
    if (userid != null) {
      $result.userid = userid;
    }
    return $result;
  }
  UserRewardsRequest._() : super();
  factory UserRewardsRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserRewardsRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserRewardsRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserRewardsRequest clone() => UserRewardsRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserRewardsRequest copyWith(void Function(UserRewardsRequest) updates) => super.copyWith((message) => updates(message as UserRewardsRequest)) as UserRewardsRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserRewardsRequest create() => UserRewardsRequest._();
  UserRewardsRequest createEmptyInstance() => create();
  static $pb.PbList<UserRewardsRequest> createRepeated() => $pb.PbList<UserRewardsRequest>();
  @$core.pragma('dart2js:noInline')
  static UserRewardsRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserRewardsRequest>(create);
  static UserRewardsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => clearField(1);
}

class ProtoUserReward extends $pb.GeneratedMessage {
  factory ProtoUserReward({
    $core.String? id,
    $core.String? userid,
    $core.String? rewardid,
    $core.String? datetime,
    $core.String? points,
    $core.String? status,
    $core.String? remarks,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (userid != null) {
      $result.userid = userid;
    }
    if (rewardid != null) {
      $result.rewardid = rewardid;
    }
    if (datetime != null) {
      $result.datetime = datetime;
    }
    if (points != null) {
      $result.points = points;
    }
    if (status != null) {
      $result.status = status;
    }
    if (remarks != null) {
      $result.remarks = remarks;
    }
    return $result;
  }
  ProtoUserReward._() : super();
  factory ProtoUserReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ProtoUserReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ProtoUserReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'rewardid')
    ..aOS(4, _omitFieldNames ? '' : 'datetime')
    ..aOS(5, _omitFieldNames ? '' : 'points')
    ..aOS(6, _omitFieldNames ? '' : 'status')
    ..aOS(7, _omitFieldNames ? '' : 'remarks')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ProtoUserReward clone() => ProtoUserReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ProtoUserReward copyWith(void Function(ProtoUserReward) updates) => super.copyWith((message) => updates(message as ProtoUserReward)) as ProtoUserReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoUserReward create() => ProtoUserReward._();
  ProtoUserReward createEmptyInstance() => create();
  static $pb.PbList<ProtoUserReward> createRepeated() => $pb.PbList<ProtoUserReward>();
  @$core.pragma('dart2js:noInline')
  static ProtoUserReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProtoUserReward>(create);
  static ProtoUserReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get rewardid => $_getSZ(2);
  @$pb.TagNumber(3)
  set rewardid($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRewardid() => $_has(2);
  @$pb.TagNumber(3)
  void clearRewardid() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get datetime => $_getSZ(3);
  @$pb.TagNumber(4)
  set datetime($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDatetime() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatetime() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get points => $_getSZ(4);
  @$pb.TagNumber(5)
  set points($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasPoints() => $_has(4);
  @$pb.TagNumber(5)
  void clearPoints() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get status => $_getSZ(5);
  @$pb.TagNumber(6)
  set status($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasStatus() => $_has(5);
  @$pb.TagNumber(6)
  void clearStatus() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get remarks => $_getSZ(6);
  @$pb.TagNumber(7)
  set remarks($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasRemarks() => $_has(6);
  @$pb.TagNumber(7)
  void clearRemarks() => clearField(7);
}

class UserRewards extends $pb.GeneratedMessage {
  factory UserRewards({
    $core.Iterable<ProtoUserReward>? rewards,
  }) {
    final $result = create();
    if (rewards != null) {
      $result.rewards.addAll(rewards);
    }
    return $result;
  }
  UserRewards._() : super();
  factory UserRewards.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserRewards.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserRewards', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..pc<ProtoUserReward>(1, _omitFieldNames ? '' : 'rewards', $pb.PbFieldType.PM, subBuilder: ProtoUserReward.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserRewards clone() => UserRewards()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserRewards copyWith(void Function(UserRewards) updates) => super.copyWith((message) => updates(message as UserRewards)) as UserRewards;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserRewards create() => UserRewards._();
  UserRewards createEmptyInstance() => create();
  static $pb.PbList<UserRewards> createRepeated() => $pb.PbList<UserRewards>();
  @$core.pragma('dart2js:noInline')
  static UserRewards getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserRewards>(create);
  static UserRewards? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoUserReward> get rewards => $_getList(0);
}

class CollectRewardRequest extends $pb.GeneratedMessage {
  factory CollectRewardRequest({
    $core.String? userid,
    $core.String? rewardid,
  }) {
    final $result = create();
    if (userid != null) {
      $result.userid = userid;
    }
    if (rewardid != null) {
      $result.rewardid = rewardid;
    }
    return $result;
  }
  CollectRewardRequest._() : super();
  factory CollectRewardRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory CollectRewardRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'CollectRewardRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'rewardid')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  CollectRewardRequest clone() => CollectRewardRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  CollectRewardRequest copyWith(void Function(CollectRewardRequest) updates) => super.copyWith((message) => updates(message as CollectRewardRequest)) as CollectRewardRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CollectRewardRequest create() => CollectRewardRequest._();
  CollectRewardRequest createEmptyInstance() => create();
  static $pb.PbList<CollectRewardRequest> createRepeated() => $pb.PbList<CollectRewardRequest>();
  @$core.pragma('dart2js:noInline')
  static CollectRewardRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<CollectRewardRequest>(create);
  static CollectRewardRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get rewardid => $_getSZ(1);
  @$pb.TagNumber(2)
  set rewardid($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRewardid() => $_has(1);
  @$pb.TagNumber(2)
  void clearRewardid() => clearField(2);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
