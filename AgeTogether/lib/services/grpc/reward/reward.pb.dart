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

import '../protobuf/timestamp.pb.dart' as $2;

class Reward extends $pb.GeneratedMessage {
  factory Reward({
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQty,
    $core.int? points,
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
    if (availableQty != null) {
      $result.availableQty = availableQty;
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
    ..aOS(1, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(2, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'Quantity', $pb.PbFieldType.O3, protoName: 'Quantity')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'AvailableQty', $pb.PbFieldType.O3, protoName: 'AvailableQty')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'Points', $pb.PbFieldType.O3, protoName: 'Points')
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
  $core.int get availableQty => $_getIZ(3);
  @$pb.TagNumber(4)
  set availableQty($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasAvailableQty() => $_has(3);
  @$pb.TagNumber(4)
  void clearAvailableQty() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get points => $_getIZ(4);
  @$pb.TagNumber(5)
  set points($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasPoints() => $_has(4);
  @$pb.TagNumber(5)
  void clearPoints() => clearField(5);
}

class ProtoReward extends $pb.GeneratedMessage {
  factory ProtoReward({
    $core.int? rewardID,
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQty,
    $core.int? points,
  }) {
    final $result = create();
    if (rewardID != null) {
      $result.rewardID = rewardID;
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
    if (availableQty != null) {
      $result.availableQty = availableQty;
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
    ..a<$core.int>(1, _omitFieldNames ? '' : 'RewardID', $pb.PbFieldType.O3, protoName: 'RewardID')
    ..aOS(2, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(3, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'Quantity', $pb.PbFieldType.O3, protoName: 'Quantity')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'AvailableQty', $pb.PbFieldType.O3, protoName: 'AvailableQty')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'Points', $pb.PbFieldType.O3, protoName: 'Points')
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
  $core.int get rewardID => $_getIZ(0);
  @$pb.TagNumber(1)
  set rewardID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRewardID() => $_has(0);
  @$pb.TagNumber(1)
  void clearRewardID() => clearField(1);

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
  $core.int get availableQty => $_getIZ(4);
  @$pb.TagNumber(5)
  set availableQty($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvailableQty() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvailableQty() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get points => $_getIZ(5);
  @$pb.TagNumber(6)
  set points($core.int v) { $_setSignedInt32(5, v); }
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
    $core.int? rewardID,
  }) {
    final $result = create();
    if (rewardID != null) {
      $result.rewardID = rewardID;
    }
    return $result;
  }
  OneReward._() : super();
  factory OneReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OneReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OneReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'RewardID', $pb.PbFieldType.O3, protoName: 'RewardID')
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
  $core.int get rewardID => $_getIZ(0);
  @$pb.TagNumber(1)
  set rewardID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRewardID() => $_has(0);
  @$pb.TagNumber(1)
  void clearRewardID() => clearField(1);
}

class UpdateOneReward extends $pb.GeneratedMessage {
  factory UpdateOneReward({
    $core.int? rewardID,
    $core.String? name,
    $core.String? description,
    $core.int? quantity,
    $core.int? availableQty,
    $core.int? points,
  }) {
    final $result = create();
    if (rewardID != null) {
      $result.rewardID = rewardID;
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
    if (availableQty != null) {
      $result.availableQty = availableQty;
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
    ..a<$core.int>(1, _omitFieldNames ? '' : 'RewardID', $pb.PbFieldType.O3, protoName: 'RewardID')
    ..aOS(2, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(3, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'Quantity', $pb.PbFieldType.O3, protoName: 'Quantity')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'AvailableQty', $pb.PbFieldType.O3, protoName: 'AvailableQty')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'Points', $pb.PbFieldType.O3, protoName: 'Points')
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
  $core.int get rewardID => $_getIZ(0);
  @$pb.TagNumber(1)
  set rewardID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasRewardID() => $_has(0);
  @$pb.TagNumber(1)
  void clearRewardID() => clearField(1);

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
  $core.int get availableQty => $_getIZ(4);
  @$pb.TagNumber(5)
  set availableQty($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasAvailableQty() => $_has(4);
  @$pb.TagNumber(5)
  void clearAvailableQty() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get points => $_getIZ(5);
  @$pb.TagNumber(6)
  set points($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasPoints() => $_has(5);
  @$pb.TagNumber(6)
  void clearPoints() => clearField(6);
}

class RedeemOneReward extends $pb.GeneratedMessage {
  factory RedeemOneReward({
    $core.int? userID,
    $core.int? rewardID,
    $2.Timestamp? datetime,
    $core.int? points,
    $core.String? remarks,
  }) {
    final $result = create();
    if (userID != null) {
      $result.userID = userID;
    }
    if (rewardID != null) {
      $result.rewardID = rewardID;
    }
    if (datetime != null) {
      $result.datetime = datetime;
    }
    if (points != null) {
      $result.points = points;
    }
    if (remarks != null) {
      $result.remarks = remarks;
    }
    return $result;
  }
  RedeemOneReward._() : super();
  factory RedeemOneReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory RedeemOneReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'RedeemOneReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'UserID', $pb.PbFieldType.O3, protoName: 'UserID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'RewardID', $pb.PbFieldType.O3, protoName: 'RewardID')
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'Datetime', protoName: 'Datetime', subBuilder: $2.Timestamp.create)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'Points', $pb.PbFieldType.O3, protoName: 'Points')
    ..aOS(5, _omitFieldNames ? '' : 'Remarks', protoName: 'Remarks')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  RedeemOneReward clone() => RedeemOneReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  RedeemOneReward copyWith(void Function(RedeemOneReward) updates) => super.copyWith((message) => updates(message as RedeemOneReward)) as RedeemOneReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RedeemOneReward create() => RedeemOneReward._();
  RedeemOneReward createEmptyInstance() => create();
  static $pb.PbList<RedeemOneReward> createRepeated() => $pb.PbList<RedeemOneReward>();
  @$core.pragma('dart2js:noInline')
  static RedeemOneReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RedeemOneReward>(create);
  static RedeemOneReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get userID => $_getIZ(0);
  @$pb.TagNumber(1)
  set userID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get rewardID => $_getIZ(1);
  @$pb.TagNumber(2)
  set rewardID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasRewardID() => $_has(1);
  @$pb.TagNumber(2)
  void clearRewardID() => clearField(2);

  @$pb.TagNumber(3)
  $2.Timestamp get datetime => $_getN(2);
  @$pb.TagNumber(3)
  set datetime($2.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasDatetime() => $_has(2);
  @$pb.TagNumber(3)
  void clearDatetime() => clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureDatetime() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get points => $_getIZ(3);
  @$pb.TagNumber(4)
  set points($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasPoints() => $_has(3);
  @$pb.TagNumber(4)
  void clearPoints() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get remarks => $_getSZ(4);
  @$pb.TagNumber(5)
  set remarks($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRemarks() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemarks() => clearField(5);
}

class UserReward extends $pb.GeneratedMessage {
  factory UserReward({
    $core.int? userRewardID,
    $core.int? userID,
    $core.int? rewardID,
    $2.Timestamp? datetime,
    $core.int? points,
    $core.String? remarks,
  }) {
    final $result = create();
    if (userRewardID != null) {
      $result.userRewardID = userRewardID;
    }
    if (userID != null) {
      $result.userID = userID;
    }
    if (rewardID != null) {
      $result.rewardID = rewardID;
    }
    if (datetime != null) {
      $result.datetime = datetime;
    }
    if (points != null) {
      $result.points = points;
    }
    if (remarks != null) {
      $result.remarks = remarks;
    }
    return $result;
  }
  UserReward._() : super();
  factory UserReward.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserReward.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserReward', package: const $pb.PackageName(_omitMessageNames ? '' : 'reward'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'UserRewardID', $pb.PbFieldType.O3, protoName: 'UserRewardID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'UserID', $pb.PbFieldType.O3, protoName: 'UserID')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'RewardID', $pb.PbFieldType.O3, protoName: 'RewardID')
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'Datetime', protoName: 'Datetime', subBuilder: $2.Timestamp.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'Points', $pb.PbFieldType.O3, protoName: 'Points')
    ..aOS(6, _omitFieldNames ? '' : 'Remarks', protoName: 'Remarks')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserReward clone() => UserReward()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserReward copyWith(void Function(UserReward) updates) => super.copyWith((message) => updates(message as UserReward)) as UserReward;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserReward create() => UserReward._();
  UserReward createEmptyInstance() => create();
  static $pb.PbList<UserReward> createRepeated() => $pb.PbList<UserReward>();
  @$core.pragma('dart2js:noInline')
  static UserReward getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserReward>(create);
  static UserReward? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get userRewardID => $_getIZ(0);
  @$pb.TagNumber(1)
  set userRewardID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserRewardID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserRewardID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get userID => $_getIZ(1);
  @$pb.TagNumber(2)
  set userID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserID() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserID() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get rewardID => $_getIZ(2);
  @$pb.TagNumber(3)
  set rewardID($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasRewardID() => $_has(2);
  @$pb.TagNumber(3)
  void clearRewardID() => clearField(3);

  @$pb.TagNumber(4)
  $2.Timestamp get datetime => $_getN(3);
  @$pb.TagNumber(4)
  set datetime($2.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasDatetime() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatetime() => clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureDatetime() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get points => $_getIZ(4);
  @$pb.TagNumber(5)
  set points($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasPoints() => $_has(4);
  @$pb.TagNumber(5)
  void clearPoints() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get remarks => $_getSZ(5);
  @$pb.TagNumber(6)
  set remarks($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasRemarks() => $_has(5);
  @$pb.TagNumber(6)
  void clearRemarks() => clearField(6);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
