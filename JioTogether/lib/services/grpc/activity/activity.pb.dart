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

import '../protobuf/timestamp.pb.dart' as $2;

/// Activity
class Activity extends $pb.GeneratedMessage {
  factory Activity({
    $core.String? organiserid,
    $core.String? name,
    $core.String? description,
    $core.int? noparticipants,
    $core.int? novolunteers,
    $core.String? startdate,
    $core.String? enddate,
    $core.String? starttime,
    $core.String? endtime,
    $core.String? duration,
    $core.String? locationname,
    $core.String? locationline1,
    $core.String? locationline2,
    $core.String? locationpostal,
    $core.Iterable<$core.List<$core.int>>? media,
    $core.Iterable<$core.String>? tags,
  }) {
    final $result = create();
    if (organiserid != null) {
      $result.organiserid = organiserid;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (noparticipants != null) {
      $result.noparticipants = noparticipants;
    }
    if (novolunteers != null) {
      $result.novolunteers = novolunteers;
    }
    if (startdate != null) {
      $result.startdate = startdate;
    }
    if (enddate != null) {
      $result.enddate = enddate;
    }
    if (starttime != null) {
      $result.starttime = starttime;
    }
    if (endtime != null) {
      $result.endtime = endtime;
    }
    if (duration != null) {
      $result.duration = duration;
    }
    if (locationname != null) {
      $result.locationname = locationname;
    }
    if (locationline1 != null) {
      $result.locationline1 = locationline1;
    }
    if (locationline2 != null) {
      $result.locationline2 = locationline2;
    }
    if (locationpostal != null) {
      $result.locationpostal = locationpostal;
    }
    if (media != null) {
      $result.media.addAll(media);
    }
    if (tags != null) {
      $result.tags.addAll(tags);
    }
    return $result;
  }
  Activity._() : super();
  factory Activity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory Activity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Activity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'organiserid')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(
        4, _omitFieldNames ? '' : 'noparticipants', $pb.PbFieldType.O3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'novolunteers', $pb.PbFieldType.O3)
    ..aOS(6, _omitFieldNames ? '' : 'startdate')
    ..aOS(7, _omitFieldNames ? '' : 'enddate')
    ..aOS(8, _omitFieldNames ? '' : 'starttime')
    ..aOS(9, _omitFieldNames ? '' : 'endtime')
    ..aOS(10, _omitFieldNames ? '' : 'duration')
    ..aOS(11, _omitFieldNames ? '' : 'locationname')
    ..aOS(12, _omitFieldNames ? '' : 'locationline1')
    ..aOS(13, _omitFieldNames ? '' : 'locationline2')
    ..aOS(14, _omitFieldNames ? '' : 'locationpostal')
    ..p<$core.List<$core.int>>(
        15, _omitFieldNames ? '' : 'media', $pb.PbFieldType.PY)
    ..pPS(16, _omitFieldNames ? '' : 'tags')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  Activity clone() => Activity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  Activity copyWith(void Function(Activity) updates) =>
      super.copyWith((message) => updates(message as Activity)) as Activity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Activity create() => Activity._();
  Activity createEmptyInstance() => create();
  static $pb.PbList<Activity> createRepeated() => $pb.PbList<Activity>();
  @$core.pragma('dart2js:noInline')
  static Activity getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Activity>(create);
  static Activity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get organiserid => $_getSZ(0);
  @$pb.TagNumber(1)
  set organiserid($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasOrganiserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearOrganiserid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => clearField(3);

  @$pb.TagNumber(4)
  $core.int get noparticipants => $_getIZ(3);
  @$pb.TagNumber(4)
  set noparticipants($core.int v) {
    $_setSignedInt32(3, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasNoparticipants() => $_has(3);
  @$pb.TagNumber(4)
  void clearNoparticipants() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get novolunteers => $_getIZ(4);
  @$pb.TagNumber(5)
  set novolunteers($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasNovolunteers() => $_has(4);
  @$pb.TagNumber(5)
  void clearNovolunteers() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get startdate => $_getSZ(5);
  @$pb.TagNumber(6)
  set startdate($core.String v) {
    $_setString(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasStartdate() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartdate() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get enddate => $_getSZ(6);
  @$pb.TagNumber(7)
  set enddate($core.String v) {
    $_setString(6, v);
  }

  @$pb.TagNumber(7)
  $core.bool hasEnddate() => $_has(6);
  @$pb.TagNumber(7)
  void clearEnddate() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get starttime => $_getSZ(7);
  @$pb.TagNumber(8)
  set starttime($core.String v) {
    $_setString(7, v);
  }

  @$pb.TagNumber(8)
  $core.bool hasStarttime() => $_has(7);
  @$pb.TagNumber(8)
  void clearStarttime() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get endtime => $_getSZ(8);
  @$pb.TagNumber(9)
  set endtime($core.String v) {
    $_setString(8, v);
  }

  @$pb.TagNumber(9)
  $core.bool hasEndtime() => $_has(8);
  @$pb.TagNumber(9)
  void clearEndtime() => clearField(9);

  @$pb.TagNumber(10)
  $core.String get duration => $_getSZ(9);
  @$pb.TagNumber(10)
  set duration($core.String v) {
    $_setString(9, v);
  }

  @$pb.TagNumber(10)
  $core.bool hasDuration() => $_has(9);
  @$pb.TagNumber(10)
  void clearDuration() => clearField(10);

  @$pb.TagNumber(11)
  $core.String get locationname => $_getSZ(10);
  @$pb.TagNumber(11)
  set locationname($core.String v) {
    $_setString(10, v);
  }

  @$pb.TagNumber(11)
  $core.bool hasLocationname() => $_has(10);
  @$pb.TagNumber(11)
  void clearLocationname() => clearField(11);

  @$pb.TagNumber(12)
  $core.String get locationline1 => $_getSZ(11);
  @$pb.TagNumber(12)
  set locationline1($core.String v) {
    $_setString(11, v);
  }

  @$pb.TagNumber(12)
  $core.bool hasLocationline1() => $_has(11);
  @$pb.TagNumber(12)
  void clearLocationline1() => clearField(12);

  @$pb.TagNumber(13)
  $core.String get locationline2 => $_getSZ(12);
  @$pb.TagNumber(13)
  set locationline2($core.String v) {
    $_setString(12, v);
  }

  @$pb.TagNumber(13)
  $core.bool hasLocationline2() => $_has(12);
  @$pb.TagNumber(13)
  void clearLocationline2() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get locationpostal => $_getSZ(13);
  @$pb.TagNumber(14)
  set locationpostal($core.String v) {
    $_setString(13, v);
  }

  @$pb.TagNumber(14)
  $core.bool hasLocationpostal() => $_has(13);
  @$pb.TagNumber(14)
  void clearLocationpostal() => clearField(14);

  @$pb.TagNumber(15)
  $core.List<$core.List<$core.int>> get media => $_getList(14);

  @$pb.TagNumber(16)
  $core.List<$core.String> get tags => $_getList(15);
}

class ProtoActivity extends $pb.GeneratedMessage {
  factory ProtoActivity({
    $core.String? id,
    $core.String? organiserid,
    $core.String? name,
    $core.String? description,
    $core.int? noparticipants,
    $core.int? novolunteers,
    $core.String? startdate,
    $core.String? enddate,
    $core.String? starttime,
    $core.String? endtime,
    $core.String? duration,
    $core.String? locationname,
    $core.String? locationline1,
    $core.String? locationline2,
    $core.String? locationpostal,
    $core.Iterable<$core.String>? media,
    $core.Iterable<$core.String>? tags,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (organiserid != null) {
      $result.organiserid = organiserid;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (noparticipants != null) {
      $result.noparticipants = noparticipants;
    }
    if (novolunteers != null) {
      $result.novolunteers = novolunteers;
    }
    if (startdate != null) {
      $result.startdate = startdate;
    }
    if (enddate != null) {
      $result.enddate = enddate;
    }
    if (starttime != null) {
      $result.starttime = starttime;
    }
    if (endtime != null) {
      $result.endtime = endtime;
    }
    if (duration != null) {
      $result.duration = duration;
    }
    if (locationname != null) {
      $result.locationname = locationname;
    }
    if (locationline1 != null) {
      $result.locationline1 = locationline1;
    }
    if (locationline2 != null) {
      $result.locationline2 = locationline2;
    }
    if (locationpostal != null) {
      $result.locationpostal = locationpostal;
    }
    if (media != null) {
      $result.media.addAll(media);
    }
    if (tags != null) {
      $result.tags.addAll(tags);
    }
    return $result;
  }
  ProtoActivity._() : super();
  factory ProtoActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory ProtoActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProtoActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'organiserid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(
        5, _omitFieldNames ? '' : 'noparticipants', $pb.PbFieldType.O3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'novolunteers', $pb.PbFieldType.O3)
    ..aOS(7, _omitFieldNames ? '' : 'startdate')
    ..aOS(8, _omitFieldNames ? '' : 'enddate')
    ..aOS(9, _omitFieldNames ? '' : 'starttime')
    ..aOS(10, _omitFieldNames ? '' : 'endtime')
    ..aOS(11, _omitFieldNames ? '' : 'duration')
    ..aOS(12, _omitFieldNames ? '' : 'locationname')
    ..aOS(13, _omitFieldNames ? '' : 'locationline1')
    ..aOS(14, _omitFieldNames ? '' : 'locationline2')
    ..aOS(15, _omitFieldNames ? '' : 'locationpostal')
    ..pPS(16, _omitFieldNames ? '' : 'media')
    ..pPS(17, _omitFieldNames ? '' : 'tags')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  ProtoActivity clone() => ProtoActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  ProtoActivity copyWith(void Function(ProtoActivity) updates) =>
      super.copyWith((message) => updates(message as ProtoActivity))
          as ProtoActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoActivity create() => ProtoActivity._();
  ProtoActivity createEmptyInstance() => create();
  static $pb.PbList<ProtoActivity> createRepeated() =>
      $pb.PbList<ProtoActivity>();
  @$core.pragma('dart2js:noInline')
  static ProtoActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProtoActivity>(create);
  static ProtoActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get organiserid => $_getSZ(1);
  @$pb.TagNumber(2)
  set organiserid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasOrganiserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganiserid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String v) {
    $_setString(3, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get noparticipants => $_getIZ(4);
  @$pb.TagNumber(5)
  set noparticipants($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasNoparticipants() => $_has(4);
  @$pb.TagNumber(5)
  void clearNoparticipants() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get novolunteers => $_getIZ(5);
  @$pb.TagNumber(6)
  set novolunteers($core.int v) {
    $_setSignedInt32(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasNovolunteers() => $_has(5);
  @$pb.TagNumber(6)
  void clearNovolunteers() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get startdate => $_getSZ(6);
  @$pb.TagNumber(7)
  set startdate($core.String v) {
    $_setString(6, v);
  }

  @$pb.TagNumber(7)
  $core.bool hasStartdate() => $_has(6);
  @$pb.TagNumber(7)
  void clearStartdate() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get enddate => $_getSZ(7);
  @$pb.TagNumber(8)
  set enddate($core.String v) {
    $_setString(7, v);
  }

  @$pb.TagNumber(8)
  $core.bool hasEnddate() => $_has(7);
  @$pb.TagNumber(8)
  void clearEnddate() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get starttime => $_getSZ(8);
  @$pb.TagNumber(9)
  set starttime($core.String v) {
    $_setString(8, v);
  }

  @$pb.TagNumber(9)
  $core.bool hasStarttime() => $_has(8);
  @$pb.TagNumber(9)
  void clearStarttime() => clearField(9);

  @$pb.TagNumber(10)
  $core.String get endtime => $_getSZ(9);
  @$pb.TagNumber(10)
  set endtime($core.String v) {
    $_setString(9, v);
  }

  @$pb.TagNumber(10)
  $core.bool hasEndtime() => $_has(9);
  @$pb.TagNumber(10)
  void clearEndtime() => clearField(10);

  @$pb.TagNumber(11)
  $core.String get duration => $_getSZ(10);
  @$pb.TagNumber(11)
  set duration($core.String v) {
    $_setString(10, v);
  }

  @$pb.TagNumber(11)
  $core.bool hasDuration() => $_has(10);
  @$pb.TagNumber(11)
  void clearDuration() => clearField(11);

  @$pb.TagNumber(12)
  $core.String get locationname => $_getSZ(11);
  @$pb.TagNumber(12)
  set locationname($core.String v) {
    $_setString(11, v);
  }

  @$pb.TagNumber(12)
  $core.bool hasLocationname() => $_has(11);
  @$pb.TagNumber(12)
  void clearLocationname() => clearField(12);

  @$pb.TagNumber(13)
  $core.String get locationline1 => $_getSZ(12);
  @$pb.TagNumber(13)
  set locationline1($core.String v) {
    $_setString(12, v);
  }

  @$pb.TagNumber(13)
  $core.bool hasLocationline1() => $_has(12);
  @$pb.TagNumber(13)
  void clearLocationline1() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get locationline2 => $_getSZ(13);
  @$pb.TagNumber(14)
  set locationline2($core.String v) {
    $_setString(13, v);
  }

  @$pb.TagNumber(14)
  $core.bool hasLocationline2() => $_has(13);
  @$pb.TagNumber(14)
  void clearLocationline2() => clearField(14);

  @$pb.TagNumber(15)
  $core.String get locationpostal => $_getSZ(14);
  @$pb.TagNumber(15)
  set locationpostal($core.String v) {
    $_setString(14, v);
  }

  @$pb.TagNumber(15)
  $core.bool hasLocationpostal() => $_has(14);
  @$pb.TagNumber(15)
  void clearLocationpostal() => clearField(15);

  @$pb.TagNumber(16)
  $core.List<$core.String> get media => $_getList(15);

  @$pb.TagNumber(17)
  $core.List<$core.String> get tags => $_getList(16);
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
  factory Activities.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory Activities.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Activities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..pc<ProtoActivity>(
        1, _omitFieldNames ? '' : 'activities', $pb.PbFieldType.PM,
        subBuilder: ProtoActivity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  Activities clone() => Activities()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  Activities copyWith(void Function(Activities) updates) =>
      super.copyWith((message) => updates(message as Activities)) as Activities;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Activities create() => Activities._();
  Activities createEmptyInstance() => create();
  static $pb.PbList<Activities> createRepeated() => $pb.PbList<Activities>();
  @$core.pragma('dart2js:noInline')
  static Activities getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Activities>(create);
  static Activities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoActivity> get activities => $_getList(0);
}

class MediaRequest extends $pb.GeneratedMessage {
  factory MediaRequest({
    $core.Iterable<$core.String>? media,
  }) {
    final $result = create();
    if (media != null) {
      $result.media.addAll(media);
    }
    return $result;
  }
  MediaRequest._() : super();
  factory MediaRequest.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory MediaRequest.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MediaRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..pPS(1, _omitFieldNames ? '' : 'media')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  MediaRequest clone() => MediaRequest()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  MediaRequest copyWith(void Function(MediaRequest) updates) =>
      super.copyWith((message) => updates(message as MediaRequest))
          as MediaRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MediaRequest create() => MediaRequest._();
  MediaRequest createEmptyInstance() => create();
  static $pb.PbList<MediaRequest> createRepeated() =>
      $pb.PbList<MediaRequest>();
  @$core.pragma('dart2js:noInline')
  static MediaRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MediaRequest>(create);
  static MediaRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.String> get media => $_getList(0);
}

class MediaResponse extends $pb.GeneratedMessage {
  factory MediaResponse({
    $core.Iterable<$core.List<$core.int>>? media,
  }) {
    final $result = create();
    if (media != null) {
      $result.media.addAll(media);
    }
    return $result;
  }
  MediaResponse._() : super();
  factory MediaResponse.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory MediaResponse.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MediaResponse',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..p<$core.List<$core.int>>(
        1, _omitFieldNames ? '' : 'media', $pb.PbFieldType.PY)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  MediaResponse clone() => MediaResponse()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  MediaResponse copyWith(void Function(MediaResponse) updates) =>
      super.copyWith((message) => updates(message as MediaResponse))
          as MediaResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static MediaResponse create() => MediaResponse._();
  MediaResponse createEmptyInstance() => create();
  static $pb.PbList<MediaResponse> createRepeated() =>
      $pb.PbList<MediaResponse>();
  @$core.pragma('dart2js:noInline')
  static MediaResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MediaResponse>(create);
  static MediaResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.List<$core.int>> get media => $_getList(0);
}

class FindActivitiesRequest extends $pb.GeneratedMessage {
  factory FindActivitiesRequest({
    $core.String? activityid,
    $core.String? organiserid,
  }) {
    final $result = create();
    if (activityid != null) {
      $result.activityid = activityid;
    }
    if (organiserid != null) {
      $result.organiserid = organiserid;
    }
    return $result;
  }
  FindActivitiesRequest._() : super();
  factory FindActivitiesRequest.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory FindActivitiesRequest.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FindActivitiesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'activityid')
    ..aOS(2, _omitFieldNames ? '' : 'organiserid')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  FindActivitiesRequest clone() =>
      FindActivitiesRequest()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  FindActivitiesRequest copyWith(
          void Function(FindActivitiesRequest) updates) =>
      super.copyWith((message) => updates(message as FindActivitiesRequest))
          as FindActivitiesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FindActivitiesRequest create() => FindActivitiesRequest._();
  FindActivitiesRequest createEmptyInstance() => create();
  static $pb.PbList<FindActivitiesRequest> createRepeated() =>
      $pb.PbList<FindActivitiesRequest>();
  @$core.pragma('dart2js:noInline')
  static FindActivitiesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FindActivitiesRequest>(create);
  static FindActivitiesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get activityid => $_getSZ(0);
  @$pb.TagNumber(1)
  set activityid($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasActivityid() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get organiserid => $_getSZ(1);
  @$pb.TagNumber(2)
  set organiserid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasOrganiserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganiserid() => clearField(2);
}

class OneActivity extends $pb.GeneratedMessage {
  factory OneActivity({
    $core.String? id,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  OneActivity._() : super();
  factory OneActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory OneActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OneActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  OneActivity clone() => OneActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  OneActivity copyWith(void Function(OneActivity) updates) =>
      super.copyWith((message) => updates(message as OneActivity))
          as OneActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneActivity create() => OneActivity._();
  OneActivity createEmptyInstance() => create();
  static $pb.PbList<OneActivity> createRepeated() => $pb.PbList<OneActivity>();
  @$core.pragma('dart2js:noInline')
  static OneActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OneActivity>(create);
  static OneActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);
}

class UpdateOneActivity extends $pb.GeneratedMessage {
  factory UpdateOneActivity({
    $core.String? id,
    $core.String? organiserid,
    $core.String? name,
    $core.String? description,
    $core.int? noparticipants,
    $core.int? novolunteers,
    $core.String? startdate,
    $core.String? enddate,
    $core.String? starttime,
    $core.String? endtime,
    $core.String? duration,
    $core.String? locationname,
    $core.String? locationline1,
    $core.String? locationline2,
    $core.String? locationpostal,
    $core.Iterable<$core.String>? media,
    $core.Iterable<$core.String>? tags,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (organiserid != null) {
      $result.organiserid = organiserid;
    }
    if (name != null) {
      $result.name = name;
    }
    if (description != null) {
      $result.description = description;
    }
    if (noparticipants != null) {
      $result.noparticipants = noparticipants;
    }
    if (novolunteers != null) {
      $result.novolunteers = novolunteers;
    }
    if (startdate != null) {
      $result.startdate = startdate;
    }
    if (enddate != null) {
      $result.enddate = enddate;
    }
    if (starttime != null) {
      $result.starttime = starttime;
    }
    if (endtime != null) {
      $result.endtime = endtime;
    }
    if (duration != null) {
      $result.duration = duration;
    }
    if (locationname != null) {
      $result.locationname = locationname;
    }
    if (locationline1 != null) {
      $result.locationline1 = locationline1;
    }
    if (locationline2 != null) {
      $result.locationline2 = locationline2;
    }
    if (locationpostal != null) {
      $result.locationpostal = locationpostal;
    }
    if (media != null) {
      $result.media.addAll(media);
    }
    if (tags != null) {
      $result.tags.addAll(tags);
    }
    return $result;
  }
  UpdateOneActivity._() : super();
  factory UpdateOneActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory UpdateOneActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateOneActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'organiserid')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(
        5, _omitFieldNames ? '' : 'noparticipants', $pb.PbFieldType.O3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'novolunteers', $pb.PbFieldType.O3)
    ..aOS(7, _omitFieldNames ? '' : 'startdate')
    ..aOS(8, _omitFieldNames ? '' : 'enddate')
    ..aOS(9, _omitFieldNames ? '' : 'starttime')
    ..aOS(10, _omitFieldNames ? '' : 'endtime')
    ..aOS(11, _omitFieldNames ? '' : 'duration')
    ..aOS(12, _omitFieldNames ? '' : 'locationname')
    ..aOS(13, _omitFieldNames ? '' : 'locationline1')
    ..aOS(14, _omitFieldNames ? '' : 'locationline2')
    ..aOS(15, _omitFieldNames ? '' : 'locationpostal')
    ..pPS(16, _omitFieldNames ? '' : 'media')
    ..pPS(17, _omitFieldNames ? '' : 'tags')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  UpdateOneActivity clone() => UpdateOneActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  UpdateOneActivity copyWith(void Function(UpdateOneActivity) updates) =>
      super.copyWith((message) => updates(message as UpdateOneActivity))
          as UpdateOneActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateOneActivity create() => UpdateOneActivity._();
  UpdateOneActivity createEmptyInstance() => create();
  static $pb.PbList<UpdateOneActivity> createRepeated() =>
      $pb.PbList<UpdateOneActivity>();
  @$core.pragma('dart2js:noInline')
  static UpdateOneActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateOneActivity>(create);
  static UpdateOneActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get organiserid => $_getSZ(1);
  @$pb.TagNumber(2)
  set organiserid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasOrganiserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearOrganiserid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String v) {
    $_setString(3, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get noparticipants => $_getIZ(4);
  @$pb.TagNumber(5)
  set noparticipants($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasNoparticipants() => $_has(4);
  @$pb.TagNumber(5)
  void clearNoparticipants() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get novolunteers => $_getIZ(5);
  @$pb.TagNumber(6)
  set novolunteers($core.int v) {
    $_setSignedInt32(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasNovolunteers() => $_has(5);
  @$pb.TagNumber(6)
  void clearNovolunteers() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get startdate => $_getSZ(6);
  @$pb.TagNumber(7)
  set startdate($core.String v) {
    $_setString(6, v);
  }

  @$pb.TagNumber(7)
  $core.bool hasStartdate() => $_has(6);
  @$pb.TagNumber(7)
  void clearStartdate() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get enddate => $_getSZ(7);
  @$pb.TagNumber(8)
  set enddate($core.String v) {
    $_setString(7, v);
  }

  @$pb.TagNumber(8)
  $core.bool hasEnddate() => $_has(7);
  @$pb.TagNumber(8)
  void clearEnddate() => clearField(8);

  @$pb.TagNumber(9)
  $core.String get starttime => $_getSZ(8);
  @$pb.TagNumber(9)
  set starttime($core.String v) {
    $_setString(8, v);
  }

  @$pb.TagNumber(9)
  $core.bool hasStarttime() => $_has(8);
  @$pb.TagNumber(9)
  void clearStarttime() => clearField(9);

  @$pb.TagNumber(10)
  $core.String get endtime => $_getSZ(9);
  @$pb.TagNumber(10)
  set endtime($core.String v) {
    $_setString(9, v);
  }

  @$pb.TagNumber(10)
  $core.bool hasEndtime() => $_has(9);
  @$pb.TagNumber(10)
  void clearEndtime() => clearField(10);

  @$pb.TagNumber(11)
  $core.String get duration => $_getSZ(10);
  @$pb.TagNumber(11)
  set duration($core.String v) {
    $_setString(10, v);
  }

  @$pb.TagNumber(11)
  $core.bool hasDuration() => $_has(10);
  @$pb.TagNumber(11)
  void clearDuration() => clearField(11);

  @$pb.TagNumber(12)
  $core.String get locationname => $_getSZ(11);
  @$pb.TagNumber(12)
  set locationname($core.String v) {
    $_setString(11, v);
  }

  @$pb.TagNumber(12)
  $core.bool hasLocationname() => $_has(11);
  @$pb.TagNumber(12)
  void clearLocationname() => clearField(12);

  @$pb.TagNumber(13)
  $core.String get locationline1 => $_getSZ(12);
  @$pb.TagNumber(13)
  set locationline1($core.String v) {
    $_setString(12, v);
  }

  @$pb.TagNumber(13)
  $core.bool hasLocationline1() => $_has(12);
  @$pb.TagNumber(13)
  void clearLocationline1() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get locationline2 => $_getSZ(13);
  @$pb.TagNumber(14)
  set locationline2($core.String v) {
    $_setString(13, v);
  }

  @$pb.TagNumber(14)
  $core.bool hasLocationline2() => $_has(13);
  @$pb.TagNumber(14)
  void clearLocationline2() => clearField(14);

  @$pb.TagNumber(15)
  $core.String get locationpostal => $_getSZ(14);
  @$pb.TagNumber(15)
  set locationpostal($core.String v) {
    $_setString(14, v);
  }

  @$pb.TagNumber(15)
  $core.bool hasLocationpostal() => $_has(14);
  @$pb.TagNumber(15)
  void clearLocationpostal() => clearField(15);

  @$pb.TagNumber(16)
  $core.List<$core.String> get media => $_getList(15);

  @$pb.TagNumber(17)
  $core.List<$core.String> get tags => $_getList(16);
}

/// User activity
class UserActivity extends $pb.GeneratedMessage {
  factory UserActivity({
    $core.String? userid,
    $core.String? activityid,
    $2.Timestamp? datetime,
    $core.int? status,
    $core.int? rating,
  }) {
    final $result = create();
    if (userid != null) {
      $result.userid = userid;
    }
    if (activityid != null) {
      $result.activityid = activityid;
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
  factory UserActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory UserActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'activityid')
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'datetime',
        subBuilder: $2.Timestamp.create)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'status', $pb.PbFieldType.O3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'rating', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  UserActivity clone() => UserActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  UserActivity copyWith(void Function(UserActivity) updates) =>
      super.copyWith((message) => updates(message as UserActivity))
          as UserActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserActivity create() => UserActivity._();
  UserActivity createEmptyInstance() => create();
  static $pb.PbList<UserActivity> createRepeated() =>
      $pb.PbList<UserActivity>();
  @$core.pragma('dart2js:noInline')
  static UserActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserActivity>(create);
  static UserActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get activityid => $_getSZ(1);
  @$pb.TagNumber(2)
  set activityid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasActivityid() => $_has(1);
  @$pb.TagNumber(2)
  void clearActivityid() => clearField(2);

  @$pb.TagNumber(3)
  $2.Timestamp get datetime => $_getN(2);
  @$pb.TagNumber(3)
  set datetime($2.Timestamp v) {
    setField(3, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasDatetime() => $_has(2);
  @$pb.TagNumber(3)
  void clearDatetime() => clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureDatetime() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.int get status => $_getIZ(3);
  @$pb.TagNumber(4)
  set status($core.int v) {
    $_setSignedInt32(3, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasStatus() => $_has(3);
  @$pb.TagNumber(4)
  void clearStatus() => clearField(4);

  @$pb.TagNumber(5)
  $core.int get rating => $_getIZ(4);
  @$pb.TagNumber(5)
  set rating($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasRating() => $_has(4);
  @$pb.TagNumber(5)
  void clearRating() => clearField(5);
}

class ProtoUserActivity extends $pb.GeneratedMessage {
  factory ProtoUserActivity({
    $core.String? id,
    $core.String? userid,
    $core.String? activityid,
    $2.Timestamp? datetime,
    $core.int? status,
    $core.int? rating,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (userid != null) {
      $result.userid = userid;
    }
    if (activityid != null) {
      $result.activityid = activityid;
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
  ProtoUserActivity._() : super();
  factory ProtoUserActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory ProtoUserActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProtoUserActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'activityid')
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'datetime',
        subBuilder: $2.Timestamp.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'status', $pb.PbFieldType.O3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'rating', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  ProtoUserActivity clone() => ProtoUserActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  ProtoUserActivity copyWith(void Function(ProtoUserActivity) updates) =>
      super.copyWith((message) => updates(message as ProtoUserActivity))
          as ProtoUserActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoUserActivity create() => ProtoUserActivity._();
  ProtoUserActivity createEmptyInstance() => create();
  static $pb.PbList<ProtoUserActivity> createRepeated() =>
      $pb.PbList<ProtoUserActivity>();
  @$core.pragma('dart2js:noInline')
  static ProtoUserActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProtoUserActivity>(create);
  static ProtoUserActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get activityid => $_getSZ(2);
  @$pb.TagNumber(3)
  set activityid($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasActivityid() => $_has(2);
  @$pb.TagNumber(3)
  void clearActivityid() => clearField(3);

  @$pb.TagNumber(4)
  $2.Timestamp get datetime => $_getN(3);
  @$pb.TagNumber(4)
  set datetime($2.Timestamp v) {
    setField(4, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasDatetime() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatetime() => clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureDatetime() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get status => $_getIZ(4);
  @$pb.TagNumber(5)
  set status($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get rating => $_getIZ(5);
  @$pb.TagNumber(6)
  set rating($core.int v) {
    $_setSignedInt32(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasRating() => $_has(5);
  @$pb.TagNumber(6)
  void clearRating() => clearField(6);
}

class UserActivities extends $pb.GeneratedMessage {
  factory UserActivities({
    $core.Iterable<ProtoUserActivity>? useractivities,
  }) {
    final $result = create();
    if (useractivities != null) {
      $result.useractivities.addAll(useractivities);
    }
    return $result;
  }
  UserActivities._() : super();
  factory UserActivities.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory UserActivities.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UserActivities',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..pc<ProtoUserActivity>(
        1, _omitFieldNames ? '' : 'useractivities', $pb.PbFieldType.PM,
        subBuilder: ProtoUserActivity.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  UserActivities clone() => UserActivities()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  UserActivities copyWith(void Function(UserActivities) updates) =>
      super.copyWith((message) => updates(message as UserActivities))
          as UserActivities;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UserActivities create() => UserActivities._();
  UserActivities createEmptyInstance() => create();
  static $pb.PbList<UserActivities> createRepeated() =>
      $pb.PbList<UserActivities>();
  @$core.pragma('dart2js:noInline')
  static UserActivities getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UserActivities>(create);
  static UserActivities? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoUserActivity> get useractivities => $_getList(0);
}

class FindUserActivitiesRequest extends $pb.GeneratedMessage {
  factory FindUserActivitiesRequest({
    $core.String? activityid,
    $core.String? userid,
  }) {
    final $result = create();
    if (activityid != null) {
      $result.activityid = activityid;
    }
    if (userid != null) {
      $result.userid = userid;
    }
    return $result;
  }
  FindUserActivitiesRequest._() : super();
  factory FindUserActivitiesRequest.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory FindUserActivitiesRequest.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FindUserActivitiesRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'activityid')
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  FindUserActivitiesRequest clone() =>
      FindUserActivitiesRequest()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  FindUserActivitiesRequest copyWith(
          void Function(FindUserActivitiesRequest) updates) =>
      super.copyWith((message) => updates(message as FindUserActivitiesRequest))
          as FindUserActivitiesRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FindUserActivitiesRequest create() => FindUserActivitiesRequest._();
  FindUserActivitiesRequest createEmptyInstance() => create();
  static $pb.PbList<FindUserActivitiesRequest> createRepeated() =>
      $pb.PbList<FindUserActivitiesRequest>();
  @$core.pragma('dart2js:noInline')
  static FindUserActivitiesRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FindUserActivitiesRequest>(create);
  static FindUserActivitiesRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get activityid => $_getSZ(0);
  @$pb.TagNumber(1)
  set activityid($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasActivityid() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => clearField(2);
}

class OneUserActivity extends $pb.GeneratedMessage {
  factory OneUserActivity({
    $core.String? id,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  OneUserActivity._() : super();
  factory OneUserActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory OneUserActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OneUserActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  OneUserActivity clone() => OneUserActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  OneUserActivity copyWith(void Function(OneUserActivity) updates) =>
      super.copyWith((message) => updates(message as OneUserActivity))
          as OneUserActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneUserActivity create() => OneUserActivity._();
  OneUserActivity createEmptyInstance() => create();
  static $pb.PbList<OneUserActivity> createRepeated() =>
      $pb.PbList<OneUserActivity>();
  @$core.pragma('dart2js:noInline')
  static OneUserActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OneUserActivity>(create);
  static OneUserActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);
}

class UpdateOneUserActivity extends $pb.GeneratedMessage {
  factory UpdateOneUserActivity({
    $core.String? id,
    $core.String? userid,
    $core.String? activityid,
    $2.Timestamp? datetime,
    $core.int? status,
    $core.int? rating,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (userid != null) {
      $result.userid = userid;
    }
    if (activityid != null) {
      $result.activityid = activityid;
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
  UpdateOneUserActivity._() : super();
  factory UpdateOneUserActivity.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory UpdateOneUserActivity.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateOneUserActivity',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..aOS(3, _omitFieldNames ? '' : 'activityid')
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'datetime',
        subBuilder: $2.Timestamp.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'status', $pb.PbFieldType.O3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'rating', $pb.PbFieldType.O3)
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  UpdateOneUserActivity clone() =>
      UpdateOneUserActivity()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  UpdateOneUserActivity copyWith(
          void Function(UpdateOneUserActivity) updates) =>
      super.copyWith((message) => updates(message as UpdateOneUserActivity))
          as UpdateOneUserActivity;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateOneUserActivity create() => UpdateOneUserActivity._();
  UpdateOneUserActivity createEmptyInstance() => create();
  static $pb.PbList<UpdateOneUserActivity> createRepeated() =>
      $pb.PbList<UpdateOneUserActivity>();
  @$core.pragma('dart2js:noInline')
  static UpdateOneUserActivity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateOneUserActivity>(create);
  static UpdateOneUserActivity? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get activityid => $_getSZ(2);
  @$pb.TagNumber(3)
  set activityid($core.String v) {
    $_setString(2, v);
  }

  @$pb.TagNumber(3)
  $core.bool hasActivityid() => $_has(2);
  @$pb.TagNumber(3)
  void clearActivityid() => clearField(3);

  @$pb.TagNumber(4)
  $2.Timestamp get datetime => $_getN(3);
  @$pb.TagNumber(4)
  set datetime($2.Timestamp v) {
    setField(4, v);
  }

  @$pb.TagNumber(4)
  $core.bool hasDatetime() => $_has(3);
  @$pb.TagNumber(4)
  void clearDatetime() => clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureDatetime() => $_ensure(3);

  @$pb.TagNumber(5)
  $core.int get status => $_getIZ(4);
  @$pb.TagNumber(5)
  set status($core.int v) {
    $_setSignedInt32(4, v);
  }

  @$pb.TagNumber(5)
  $core.bool hasStatus() => $_has(4);
  @$pb.TagNumber(5)
  void clearStatus() => clearField(5);

  @$pb.TagNumber(6)
  $core.int get rating => $_getIZ(5);
  @$pb.TagNumber(6)
  set rating($core.int v) {
    $_setSignedInt32(5, v);
  }

  @$pb.TagNumber(6)
  $core.bool hasRating() => $_has(5);
  @$pb.TagNumber(6)
  void clearRating() => clearField(6);
}

class DeleteUserActivityRequest extends $pb.GeneratedMessage {
  factory DeleteUserActivityRequest({
    $core.String? activityid,
    $core.String? userid,
  }) {
    final $result = create();
    if (activityid != null) {
      $result.activityid = activityid;
    }
    if (userid != null) {
      $result.userid = userid;
    }
    return $result;
  }
  DeleteUserActivityRequest._() : super();
  factory DeleteUserActivityRequest.fromBuffer($core.List<$core.int> i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(i, r);
  factory DeleteUserActivityRequest.fromJson($core.String i,
          [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteUserActivityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'activityid')
    ..aOS(2, _omitFieldNames ? '' : 'userid')
    ..hasRequiredFields = false;

  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
      'Will be removed in next major version')
  DeleteUserActivityRequest clone() =>
      DeleteUserActivityRequest()..mergeFromMessage(this);
  @$core.Deprecated('Using this can add significant overhead to your binary. '
      'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
      'Will be removed in next major version')
  DeleteUserActivityRequest copyWith(
          void Function(DeleteUserActivityRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteUserActivityRequest))
          as DeleteUserActivityRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteUserActivityRequest create() => DeleteUserActivityRequest._();
  DeleteUserActivityRequest createEmptyInstance() => create();
  static $pb.PbList<DeleteUserActivityRequest> createRepeated() =>
      $pb.PbList<DeleteUserActivityRequest>();
  @$core.pragma('dart2js:noInline')
  static DeleteUserActivityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteUserActivityRequest>(create);
  static DeleteUserActivityRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get activityid => $_getSZ(0);
  @$pb.TagNumber(1)
  set activityid($core.String v) {
    $_setString(0, v);
  }

  @$pb.TagNumber(1)
  $core.bool hasActivityid() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivityid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get userid => $_getSZ(1);
  @$pb.TagNumber(2)
  set userid($core.String v) {
    $_setString(1, v);
  }

  @$pb.TagNumber(2)
  $core.bool hasUserid() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserid() => clearField(2);
}

const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
