//
//  Generated code. Do not modify.
//  source: activity.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'google/protobuf/struct.pb.dart' as $2;
import 'google/protobuf/timestamp.pb.dart' as $3;

class Activity extends $pb.GeneratedMessage {
  factory Activity({
    $core.int? organiserID,
    $core.String? name,
    $core.String? description,
    $core.String? registerCode,
    $core.int? noParticipants,
    $core.int? noVolunteers,
    $2.Struct? dateInfo,
    $2.Struct? location,
    $2.Struct? media,
    $2.Struct? tags,
  }) {
    final $result = create();
    if (organiserID != null) {
      $result.organiserID = organiserID;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (registerCode != null) {
      $result.registerCode = registerCode;
    }
    if (noParticipants != null) {
      $result.noParticipants = noParticipants;
    }
    if (noVolunteers != null) {
      $result.noVolunteers = noVolunteers;
    }
    if (dateInfo != null) {
      $result.dateInfo = dateInfo;
    }
    if (location != null) {
      $result.location = location;
    }
    if (media != null) {
      $result.media = media;
    }
    if (tags != null) {
      $result.tags = tags;
    }
    return $result;
  }
  Activity._() : super();
  factory Activity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Activity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Activity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'OrganiserID', $pb.PbFieldType.O3, protoName: 'OrganiserID')
    ..aOS(2, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(3, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..aOS(4, _omitFieldNames ? '' : 'RegisterCode', protoName: 'RegisterCode')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'NoParticipants', $pb.PbFieldType.O3, protoName: 'NoParticipants')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'NoVolunteers', $pb.PbFieldType.O3, protoName: 'NoVolunteers')
    ..aOM<$2.Struct>(7, _omitFieldNames ? '' : 'DateInfo', protoName: 'DateInfo', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(8, _omitFieldNames ? '' : 'Location', protoName: 'Location', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(9, _omitFieldNames ? '' : 'Media', protoName: 'Media', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(10, _omitFieldNames ? '' : 'Tags', protoName: 'Tags', subBuilder: $2.Struct.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Activity clone() => Activity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Activity copyWith(void Function(Activity) updates) => super.copyWith((message) => updates(message as Activity)) as Activity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Activity create() => Activity._();
  Activity createEmptyInstance() => create();
  static $pb.PbList<Activity> createRepeated() => $pb.PbList<Activity>();
  @$core.pragma('dart2js:noInline')
  static Activity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Activity>(create);
  static Activity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get organiserID => $_getIZ(0);
  @$pb.TagNumber(1)
  set organiserID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasOrganiserID() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrganiserID() => clearField(1);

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
  $core.String get registerCode => $_getSZ(3);
  @$pb.TagNumber(4)
  set registerCode($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasRegisterCode() => $_has(3);
  @$pb.TagNumber(4)
  void clearRegisterCode() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get noParticipants => $_getIZ(4);
  @$pb.TagNumber(5)
  set noParticipants($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasNoParticipants() => $_has(4);
  @$pb.TagNumber(5)
  void clearNoParticipants() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get noVolunteers => $_getIZ(5);
  @$pb.TagNumber(6)
  set noVolunteers($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasNoVolunteers() => $_has(5);
  @$pb.TagNumber(6)
  void clearNoVolunteers() => clearField(6);

  @$pb.TagNumber(7)
  $2.Struct get dateInfo => $_getN(6);
  @$pb.TagNumber(7)
  set dateInfo($2.Struct v) { setField(7, v); }
  @$pb.TagNumber(7)
  $core.bool hasDateInfo() => $_has(6);
  @$pb.TagNumber(7)
  void clearDateInfo() => clearField(7);
  @$pb.TagNumber(7)
  $2.Struct ensureDateInfo() => $_ensure(6);

  @$pb.TagNumber(8)
  $2.Struct get location => $_getN(7);
  @$pb.TagNumber(8)
  set location($2.Struct v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasLocation() => $_has(7);
  @$pb.TagNumber(8)
  void clearLocation() => clearField(8);
  @$pb.TagNumber(8)
  $2.Struct ensureLocation() => $_ensure(7);

  @$pb.TagNumber(9)
  $2.Struct get media => $_getN(8);
  @$pb.TagNumber(9)
  set media($2.Struct v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasMedia() => $_has(8);
  @$pb.TagNumber(9)
  void clearMedia() => clearField(9);
  @$pb.TagNumber(9)
  $2.Struct ensureMedia() => $_ensure(8);

  @$pb.TagNumber(10)
  $2.Struct get tags => $_getN(9);
  @$pb.TagNumber(10)
  set tags($2.Struct v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasTags() => $_has(9);
  @$pb.TagNumber(10)
  void clearTags() => clearField(10);
  @$pb.TagNumber(10)
  $2.Struct ensureTags() => $_ensure(9);
}

class ProtoActivity extends $pb.GeneratedMessage {
  factory ProtoActivity({
    $core.int? activityID,
    $core.int? organiserID,
    $core.String? name,
    $core.String? description,
    $core.String? registerCode,
    $core.int? noParticipants,
    $core.int? noVolunteers,
    $2.Struct? dateInfo,
    $2.Struct? location,
    $2.Struct? media,
    $2.Struct? tags,
  }) {
    final $result = create();
    if (activityID != null) {
      $result.activityID = activityID;
    }
    if (organiserID != null) {
      $result.organiserID = organiserID;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (registerCode != null) {
      $result.registerCode = registerCode;
    }
    if (noParticipants != null) {
      $result.noParticipants = noParticipants;
    }
    if (noVolunteers != null) {
      $result.noVolunteers = noVolunteers;
    }
    if (dateInfo != null) {
      $result.dateInfo = dateInfo;
    }
    if (location != null) {
      $result.location = location;
    }
    if (media != null) {
      $result.media = media;
    }
    if (tags != null) {
      $result.tags = tags;
    }
    return $result;
  }
  ProtoActivity._() : super();
  factory ProtoActivity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ProtoActivity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ProtoActivity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'ActivityID', $pb.PbFieldType.O3, protoName: 'ActivityID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'OrganiserID', $pb.PbFieldType.O3, protoName: 'OrganiserID')
    ..aOS(3, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(4, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..aOS(5, _omitFieldNames ? '' : 'RegisterCode', protoName: 'RegisterCode')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'NoParticipants', $pb.PbFieldType.O3, protoName: 'NoParticipants')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'NoVolunteers', $pb.PbFieldType.O3, protoName: 'NoVolunteers')
    ..aOM<$2.Struct>(8, _omitFieldNames ? '' : 'DateInfo', protoName: 'DateInfo', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(9, _omitFieldNames ? '' : 'Location', protoName: 'Location', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(10, _omitFieldNames ? '' : 'Media', protoName: 'Media', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(11, _omitFieldNames ? '' : 'Tags', protoName: 'Tags', subBuilder: $2.Struct.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ProtoActivity clone() => ProtoActivity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ProtoActivity copyWith(void Function(ProtoActivity) updates) => super.copyWith((message) => updates(message as ProtoActivity)) as ProtoActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoActivity create() => ProtoActivity._();
  ProtoActivity createEmptyInstance() => create();
  static $pb.PbList<ProtoActivity> createRepeated() => $pb.PbList<ProtoActivity>();
  @$core.pragma('dart2js:noInline')
  static ProtoActivity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProtoActivity>(create);
  static ProtoActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activityID => $_getIZ(0);
  @$pb.TagNumber(1)
  set activityID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasActivityID() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get organiserID => $_getIZ(1);
  @$pb.TagNumber(2)
  set organiserID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasOrganiserID() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganiserID() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get registerCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set registerCode($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRegisterCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearRegisterCode() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get noParticipants => $_getIZ(5);
  @$pb.TagNumber(6)
  set noParticipants($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasNoParticipants() => $_has(5);
  @$pb.TagNumber(6)
  void clearNoParticipants() => clearField(6);

  @$pb.TagNumber(7)
  $core.int get noVolunteers => $_getIZ(6);
  @$pb.TagNumber(7)
  set noVolunteers($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasNoVolunteers() => $_has(6);
  @$pb.TagNumber(7)
  void clearNoVolunteers() => clearField(7);

  @$pb.TagNumber(8)
  $2.Struct get dateInfo => $_getN(7);
  @$pb.TagNumber(8)
  set dateInfo($2.Struct v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasDateInfo() => $_has(7);
  @$pb.TagNumber(8)
  void clearDateInfo() => clearField(8);
  @$pb.TagNumber(8)
  $2.Struct ensureDateInfo() => $_ensure(7);

  @$pb.TagNumber(9)
  $2.Struct get location => $_getN(8);
  @$pb.TagNumber(9)
  set location($2.Struct v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasLocation() => $_has(8);
  @$pb.TagNumber(9)
  void clearLocation() => clearField(9);
  @$pb.TagNumber(9)
  $2.Struct ensureLocation() => $_ensure(8);

  @$pb.TagNumber(10)
  $2.Struct get media => $_getN(9);
  @$pb.TagNumber(10)
  set media($2.Struct v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasMedia() => $_has(9);
  @$pb.TagNumber(10)
  void clearMedia() => clearField(10);
  @$pb.TagNumber(10)
  $2.Struct ensureMedia() => $_ensure(9);

  @$pb.TagNumber(11)
  $2.Struct get tags => $_getN(10);
  @$pb.TagNumber(11)
  set tags($2.Struct v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasTags() => $_has(10);
  @$pb.TagNumber(11)
  void clearTags() => clearField(11);
  @$pb.TagNumber(11)
  $2.Struct ensureTags() => $_ensure(10);
}

class Activities extends $pb.GeneratedMessage {
  factory Activities({
    $core.Iterable<ProtoActivity>? activities,
  }) {
    final $result = create();
    if (activities != null) {
      $result.activities.addAll(activities);
    }
    return $result;
  }
  Activities._() : super();
  factory Activities.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Activities.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Activities', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..pc<ProtoActivity>(1, _omitFieldNames ? '' : 'activities', $pb.PbFieldType.PM, subBuilder: ProtoActivity.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Activities clone() => Activities()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Activities copyWith(void Function(Activities) updates) => super.copyWith((message) => updates(message as Activities)) as Activities;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Activities create() => Activities._();
  Activities createEmptyInstance() => create();
  static $pb.PbList<Activities> createRepeated() => $pb.PbList<Activities>();
  @$core.pragma('dart2js:noInline')
  static Activities getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Activities>(create);
  static Activities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoActivity> get activities => $_getList(0);
}

class OneActivity extends $pb.GeneratedMessage {
  factory OneActivity({
    $core.int? activityID,
  }) {
    final $result = create();
    if (activityID != null) {
      $result.activityID = activityID;
    }
    return $result;
  }
  OneActivity._() : super();
  factory OneActivity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OneActivity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OneActivity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'ActivityID', $pb.PbFieldType.O3, protoName: 'ActivityID')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OneActivity clone() => OneActivity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OneActivity copyWith(void Function(OneActivity) updates) => super.copyWith((message) => updates(message as OneActivity)) as OneActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneActivity create() => OneActivity._();
  OneActivity createEmptyInstance() => create();
  static $pb.PbList<OneActivity> createRepeated() => $pb.PbList<OneActivity>();
  @$core.pragma('dart2js:noInline')
  static OneActivity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OneActivity>(create);
  static OneActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activityID => $_getIZ(0);
  @$pb.TagNumber(1)
  set activityID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasActivityID() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityID() => clearField(1);
}

class UpdateOneActivity extends $pb.GeneratedMessage {
  factory UpdateOneActivity({
    $core.int? activityID,
    $core.int? organiserID,
    $core.String? name,
    $core.String? description,
    $core.String? registerCode,
    $core.int? noParticipants,
    $core.int? noVolunteers,
    $2.Struct? dateInfo,
    $2.Struct? location,
    $2.Struct? media,
    $2.Struct? tags,
  }) {
    final $result = create();
    if (activityID != null) {
      $result.activityID = activityID;
    }
    if (organiserID != null) {
      $result.organiserID = organiserID;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (registerCode != null) {
      $result.registerCode = registerCode;
    }
    if (noParticipants != null) {
      $result.noParticipants = noParticipants;
    }
    if (noVolunteers != null) {
      $result.noVolunteers = noVolunteers;
    }
    if (dateInfo != null) {
      $result.dateInfo = dateInfo;
    }
    if (location != null) {
      $result.location = location;
    }
    if (media != null) {
      $result.media = media;
    }
    if (tags != null) {
      $result.tags = tags;
    }
    return $result;
  }
  UpdateOneActivity._() : super();
  factory UpdateOneActivity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateOneActivity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateOneActivity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'ActivityID', $pb.PbFieldType.O3, protoName: 'ActivityID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'OrganiserID', $pb.PbFieldType.O3, protoName: 'OrganiserID')
    ..aOS(3, _omitFieldNames ? '' : 'Name', protoName: 'Name')
    ..aOS(4, _omitFieldNames ? '' : 'Description', protoName: 'Description')
    ..aOS(5, _omitFieldNames ? '' : 'RegisterCode', protoName: 'RegisterCode')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'NoParticipants', $pb.PbFieldType.O3, protoName: 'NoParticipants')
    ..a<$core.int>(7, _omitFieldNames ? '' : 'NoVolunteers', $pb.PbFieldType.O3, protoName: 'NoVolunteers')
    ..aOM<$2.Struct>(8, _omitFieldNames ? '' : 'DateInfo', protoName: 'DateInfo', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(9, _omitFieldNames ? '' : 'Location', protoName: 'Location', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(10, _omitFieldNames ? '' : 'Media', protoName: 'Media', subBuilder: $2.Struct.create)
    ..aOM<$2.Struct>(11, _omitFieldNames ? '' : 'Tags', protoName: 'Tags', subBuilder: $2.Struct.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateOneActivity clone() => UpdateOneActivity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateOneActivity copyWith(void Function(UpdateOneActivity) updates) => super.copyWith((message) => updates(message as UpdateOneActivity)) as UpdateOneActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateOneActivity create() => UpdateOneActivity._();
  UpdateOneActivity createEmptyInstance() => create();
  static $pb.PbList<UpdateOneActivity> createRepeated() => $pb.PbList<UpdateOneActivity>();
  @$core.pragma('dart2js:noInline')
  static UpdateOneActivity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateOneActivity>(create);
  static UpdateOneActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get activityID => $_getIZ(0);
  @$pb.TagNumber(1)
  set activityID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasActivityID() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get organiserID => $_getIZ(1);
  @$pb.TagNumber(2)
  set organiserID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasOrganiserID() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganiserID() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get registerCode => $_getSZ(4);
  @$pb.TagNumber(5)
  set registerCode($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRegisterCode() => $_has(4);
  @$pb.TagNumber(5)
  void clearRegisterCode() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get noParticipants => $_getIZ(5);
  @$pb.TagNumber(6)
  set noParticipants($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasNoParticipants() => $_has(5);
  @$pb.TagNumber(6)
  void clearNoParticipants() => clearField(6);

  @$pb.TagNumber(7)
  $core.int get noVolunteers => $_getIZ(6);
  @$pb.TagNumber(7)
  set noVolunteers($core.int v) { $_setSignedInt32(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasNoVolunteers() => $_has(6);
  @$pb.TagNumber(7)
  void clearNoVolunteers() => clearField(7);

  @$pb.TagNumber(8)
  $2.Struct get dateInfo => $_getN(7);
  @$pb.TagNumber(8)
  set dateInfo($2.Struct v) { setField(8, v); }
  @$pb.TagNumber(8)
  $core.bool hasDateInfo() => $_has(7);
  @$pb.TagNumber(8)
  void clearDateInfo() => clearField(8);
  @$pb.TagNumber(8)
  $2.Struct ensureDateInfo() => $_ensure(7);

  @$pb.TagNumber(9)
  $2.Struct get location => $_getN(8);
  @$pb.TagNumber(9)
  set location($2.Struct v) { setField(9, v); }
  @$pb.TagNumber(9)
  $core.bool hasLocation() => $_has(8);
  @$pb.TagNumber(9)
  void clearLocation() => clearField(9);
  @$pb.TagNumber(9)
  $2.Struct ensureLocation() => $_ensure(8);

  @$pb.TagNumber(10)
  $2.Struct get media => $_getN(9);
  @$pb.TagNumber(10)
  set media($2.Struct v) { setField(10, v); }
  @$pb.TagNumber(10)
  $core.bool hasMedia() => $_has(9);
  @$pb.TagNumber(10)
  void clearMedia() => clearField(10);
  @$pb.TagNumber(10)
  $2.Struct ensureMedia() => $_ensure(9);

  @$pb.TagNumber(11)
  $2.Struct get tags => $_getN(10);
  @$pb.TagNumber(11)
  set tags($2.Struct v) { setField(11, v); }
  @$pb.TagNumber(11)
  $core.bool hasTags() => $_has(10);
  @$pb.TagNumber(11)
  void clearTags() => clearField(11);
  @$pb.TagNumber(11)
  $2.Struct ensureTags() => $_ensure(10);
}

class AttendOneActivity extends $pb.GeneratedMessage {
  factory AttendOneActivity({
    $core.int? userID,
    $core.int? activityID,
    $3.Timestamp? datetime,
    $core.int? status,
    $core.int? rating,
  }) {
    final $result = create();
    if (userID != null) {
      $result.userID = userID;
    }
    if (activityID != null) {
      $result.activityID = activityID;
    }
    if (datetime != null) {
      $result.datetime = datetime;
    }
    if (status != null) {
      $result.status = status;
    }
    if (rating != null) {
      $result.rating = rating;
    }
    return $result;
  }
  AttendOneActivity._() : super();
  factory AttendOneActivity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory AttendOneActivity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'AttendOneActivity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'UserID', $pb.PbFieldType.O3, protoName: 'UserID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'ActivityID', $pb.PbFieldType.O3, protoName: 'ActivityID')
    ..aOM<$3.Timestamp>(3, _omitFieldNames ? '' : 'Datetime', protoName: 'Datetime', subBuilder: $3.Timestamp.create)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'Status', $pb.PbFieldType.O3, protoName: 'Status')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'Rating', $pb.PbFieldType.O3, protoName: 'Rating')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  AttendOneActivity clone() => AttendOneActivity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  AttendOneActivity copyWith(void Function(AttendOneActivity) updates) => super.copyWith((message) => updates(message as AttendOneActivity)) as AttendOneActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AttendOneActivity create() => AttendOneActivity._();
  AttendOneActivity createEmptyInstance() => create();
  static $pb.PbList<AttendOneActivity> createRepeated() => $pb.PbList<AttendOneActivity>();
  @$core.pragma('dart2js:noInline')
  static AttendOneActivity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AttendOneActivity>(create);
  static AttendOneActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get userID => $_getIZ(0);
  @$pb.TagNumber(1)
  set userID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get activityID => $_getIZ(1);
  @$pb.TagNumber(2)
  set activityID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasActivityID() => $_has(1);
  @$pb.TagNumber(2)
  void clearActivityID() => clearField(2);

  @$pb.TagNumber(3)
  $3.Timestamp get datetime => $_getN(2);
  @$pb.TagNumber(3)
  set datetime($3.Timestamp v) { setField(3, v); }
  @$pb.TagNumber(3)
  $core.bool hasDatetime() => $_has(2);
  @$pb.TagNumber(3)
  void clearDatetime() => clearField(3);
  @$pb.TagNumber(3)
  $3.Timestamp ensureDatetime() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get status => $_getIZ(3);
  @$pb.TagNumber(4)
  set status($core.int v) { $_setSignedInt32(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get rating => $_getIZ(4);
  @$pb.TagNumber(5)
  set rating($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasRating() => $_has(4);
  @$pb.TagNumber(5)
  void clearRating() => clearField(5);
}

class UserActivity extends $pb.GeneratedMessage {
  factory UserActivity({
    $core.int? userActivityID,
    $core.int? userID,
    $core.int? activityID,
    $3.Timestamp? datetime,
    $core.int? status,
    $core.int? rating,
  }) {
    final $result = create();
    if (userActivityID != null) {
      $result.userActivityID = userActivityID;
    }
    if (userID != null) {
      $result.userID = userID;
    }
    if (activityID != null) {
      $result.activityID = activityID;
    }
    if (datetime != null) {
      $result.datetime = datetime;
    }
    if (status != null) {
      $result.status = status;
    }
    if (rating != null) {
      $result.rating = rating;
    }
    return $result;
  }
  UserActivity._() : super();
  factory UserActivity.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UserActivity.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UserActivity', package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'), createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'UserActivityID', $pb.PbFieldType.O3, protoName: 'UserActivityID')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'UserID', $pb.PbFieldType.O3, protoName: 'UserID')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'ActivityID', $pb.PbFieldType.O3, protoName: 'ActivityID')
    ..aOM<$3.Timestamp>(4, _omitFieldNames ? '' : 'Datetime', protoName: 'Datetime', subBuilder: $3.Timestamp.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'Status', $pb.PbFieldType.O3, protoName: 'Status')
    ..a<$core.int>(6, _omitFieldNames ? '' : 'Rating', $pb.PbFieldType.O3, protoName: 'Rating')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UserActivity clone() => UserActivity()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UserActivity copyWith(void Function(UserActivity) updates) => super.copyWith((message) => updates(message as UserActivity)) as UserActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserActivity create() => UserActivity._();
  UserActivity createEmptyInstance() => create();
  static $pb.PbList<UserActivity> createRepeated() => $pb.PbList<UserActivity>();
  @$core.pragma('dart2js:noInline')
  static UserActivity getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UserActivity>(create);
  static UserActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get userActivityID => $_getIZ(0);
  @$pb.TagNumber(1)
  set userActivityID($core.int v) { $_setSignedInt32(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserActivityID() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserActivityID() => clearField(1);

  @$pb.TagNumber(2)
  $core.int get userID => $_getIZ(1);
  @$pb.TagNumber(2)
  set userID($core.int v) { $_setSignedInt32(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUserID() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserID() => clearField(2);

  @$pb.TagNumber(3)
  $core.int get activityID => $_getIZ(2);
  @$pb.TagNumber(3)
  set activityID($core.int v) { $_setSignedInt32(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasActivityID() => $_has(2);
  @$pb.TagNumber(3)
  void clearActivityID() => clearField(3);

  @$pb.TagNumber(4)
  $3.Timestamp get datetime => $_getN(3);
  @$pb.TagNumber(4)
  set datetime($3.Timestamp v) { setField(4, v); }
  @$pb.TagNumber(4)
  $core.bool hasDatetime() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatetime() => clearField(4);
  @$pb.TagNumber(4)
  $3.Timestamp ensureDatetime() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get status => $_getIZ(4);
  @$pb.TagNumber(5)
  set status($core.int v) { $_setSignedInt32(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get rating => $_getIZ(5);
  @$pb.TagNumber(6)
  set rating($core.int v) { $_setSignedInt32(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasRating() => $_has(5);
  @$pb.TagNumber(6)
  void clearRating() => clearField(6);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
