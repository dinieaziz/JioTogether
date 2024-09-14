//
//  Generated code. Do not modify.
//  source: user.proto
//
// @dart = 2.12

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_final_fields
// ignore_for_file: unnecessary_import, unnecessary_this, unused_import

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class User extends $pb.GeneratedMessage {
  factory User({
    $core.String? username,
    $core.String? firstname,
    $core.String? lastname,
    $core.String? dob,
    $core.String? email,
    $core.String? contact,
    $core.String? password,
    $core.int? role,
    $core.int? points,
    $core.String? referralid,
    $core.Iterable<$core.String>? interests,
    $core.String? qrhash,
    $core.String? qrfile,
    $core.String? description,
  }) {
    final $result = create();
    if (username != null) {
      $result.username = username;
    }
    if (firstname != null) {
      $result.firstname = firstname;
    }
    if (lastname != null) {
      $result.lastname = lastname;
    }
    if (dob != null) {
      $result.dob = dob;
    }
    if (email != null) {
      $result.email = email;
    }
    if (contact != null) {
      $result.contact = contact;
    }
    if (password != null) {
      $result.password = password;
    }
    if (role != null) {
      $result.role = role;
    }
    if (points != null) {
      $result.points = points;
    }
    if (referralid != null) {
      $result.referralid = referralid;
    }
    if (interests != null) {
      $result.interests.addAll(interests);
    }
    if (qrhash != null) {
      $result.qrhash = qrhash;
    }
    if (qrfile != null) {
      $result.qrfile = qrfile;
    }
    if (description != null) {
      $result.description = description;
    }
    return $result;
  }
  User._() : super();
  factory User.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory User.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'User', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'username')
    ..aOS(2, _omitFieldNames ? '' : 'firstname')
    ..aOS(3, _omitFieldNames ? '' : 'lastname')
    ..aOS(4, _omitFieldNames ? '' : 'dob')
    ..aOS(5, _omitFieldNames ? '' : 'email')
    ..aOS(6, _omitFieldNames ? '' : 'contact')
    ..aOS(7, _omitFieldNames ? '' : 'password')
    ..a<$core.int>(8, _omitFieldNames ? '' : 'role', $pb.PbFieldType.O3)
    ..a<$core.int>(9, _omitFieldNames ? '' : 'points', $pb.PbFieldType.O3)
    ..aOS(10, _omitFieldNames ? '' : 'referralid')
    ..pPS(11, _omitFieldNames ? '' : 'interests')
    ..aOS(12, _omitFieldNames ? '' : 'qrhash')
    ..aOS(13, _omitFieldNames ? '' : 'qrfile')
    ..aOS(14, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  User clone() => User()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  User copyWith(void Function(User) updates) => super.copyWith((message) => updates(message as User)) as User;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static User create() => User._();
  User createEmptyInstance() => create();
  static $pb.PbList<User> createRepeated() => $pb.PbList<User>();
  @$core.pragma('dart2js:noInline')
  static User getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<User>(create);
  static User? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get username => $_getSZ(0);
  @$pb.TagNumber(1)
  set username($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUsername() => $_has(0);
  @$pb.TagNumber(1)
  void clearUsername() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get firstname => $_getSZ(1);
  @$pb.TagNumber(2)
  set firstname($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasFirstname() => $_has(1);
  @$pb.TagNumber(2)
  void clearFirstname() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get lastname => $_getSZ(2);
  @$pb.TagNumber(3)
  set lastname($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasLastname() => $_has(2);
  @$pb.TagNumber(3)
  void clearLastname() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get dob => $_getSZ(3);
  @$pb.TagNumber(4)
  set dob($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasDob() => $_has(3);
  @$pb.TagNumber(4)
  void clearDob() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get email => $_getSZ(4);
  @$pb.TagNumber(5)
  set email($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasEmail() => $_has(4);
  @$pb.TagNumber(5)
  void clearEmail() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get contact => $_getSZ(5);
  @$pb.TagNumber(6)
  set contact($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasContact() => $_has(5);
  @$pb.TagNumber(6)
  void clearContact() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get password => $_getSZ(6);
  @$pb.TagNumber(7)
  set password($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasPassword() => $_has(6);
  @$pb.TagNumber(7)
  void clearPassword() => clearField(7);

  @$pb.TagNumber(8)
  $core.int get role => $_getIZ(7);
  @$pb.TagNumber(8)
  set role($core.int v) { $_setSignedInt32(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasRole() => $_has(7);
  @$pb.TagNumber(8)
  void clearRole() => clearField(8);

  @$pb.TagNumber(9)
  $core.int get points => $_getIZ(8);
  @$pb.TagNumber(9)
  set points($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasPoints() => $_has(8);
  @$pb.TagNumber(9)
  void clearPoints() => clearField(9);

  @$pb.TagNumber(10)
  $core.String get referralid => $_getSZ(9);
  @$pb.TagNumber(10)
  set referralid($core.String v) { $_setString(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasReferralid() => $_has(9);
  @$pb.TagNumber(10)
  void clearReferralid() => clearField(10);

  @$pb.TagNumber(11)
  $core.List<$core.String> get interests => $_getList(10);

  @$pb.TagNumber(12)
  $core.String get qrhash => $_getSZ(11);
  @$pb.TagNumber(12)
  set qrhash($core.String v) { $_setString(11, v); }
  @$pb.TagNumber(12)
  $core.bool hasQrhash() => $_has(11);
  @$pb.TagNumber(12)
  void clearQrhash() => clearField(12);

  @$pb.TagNumber(13)
  $core.String get qrfile => $_getSZ(12);
  @$pb.TagNumber(13)
  set qrfile($core.String v) { $_setString(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasQrfile() => $_has(12);
  @$pb.TagNumber(13)
  void clearQrfile() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get description => $_getSZ(13);
  @$pb.TagNumber(14)
  set description($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasDescription() => $_has(13);
  @$pb.TagNumber(14)
  void clearDescription() => clearField(14);
}

class ProtoUser extends $pb.GeneratedMessage {
  factory ProtoUser({
    $core.String? id,
    $core.String? username,
    $core.String? firstname,
    $core.String? lastname,
    $core.String? dob,
    $core.String? email,
    $core.String? contact,
    $core.String? password,
    $core.int? role,
    $core.int? points,
    $core.String? referralid,
    $core.Iterable<$core.String>? interests,
    $core.String? qrhash,
    $core.String? qrfile,
    $core.String? description,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (username != null) {
      $result.username = username;
    }
    if (firstname != null) {
      $result.firstname = firstname;
    }
    if (lastname != null) {
      $result.lastname = lastname;
    }
    if (dob != null) {
      $result.dob = dob;
    }
    if (email != null) {
      $result.email = email;
    }
    if (contact != null) {
      $result.contact = contact;
    }
    if (password != null) {
      $result.password = password;
    }
    if (role != null) {
      $result.role = role;
    }
    if (points != null) {
      $result.points = points;
    }
    if (referralid != null) {
      $result.referralid = referralid;
    }
    if (interests != null) {
      $result.interests.addAll(interests);
    }
    if (qrhash != null) {
      $result.qrhash = qrhash;
    }
    if (qrfile != null) {
      $result.qrfile = qrfile;
    }
    if (description != null) {
      $result.description = description;
    }
    return $result;
  }
  ProtoUser._() : super();
  factory ProtoUser.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory ProtoUser.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'ProtoUser', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'firstname')
    ..aOS(4, _omitFieldNames ? '' : 'lastname')
    ..aOS(5, _omitFieldNames ? '' : 'dob')
    ..aOS(6, _omitFieldNames ? '' : 'email')
    ..aOS(7, _omitFieldNames ? '' : 'contact')
    ..aOS(8, _omitFieldNames ? '' : 'password')
    ..a<$core.int>(9, _omitFieldNames ? '' : 'role', $pb.PbFieldType.O3)
    ..a<$core.int>(10, _omitFieldNames ? '' : 'points', $pb.PbFieldType.O3)
    ..aOS(11, _omitFieldNames ? '' : 'referralid')
    ..pPS(12, _omitFieldNames ? '' : 'interests')
    ..aOS(13, _omitFieldNames ? '' : 'qrhash')
    ..aOS(14, _omitFieldNames ? '' : 'qrfile')
    ..aOS(15, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  ProtoUser clone() => ProtoUser()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  ProtoUser copyWith(void Function(ProtoUser) updates) => super.copyWith((message) => updates(message as ProtoUser)) as ProtoUser;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProtoUser create() => ProtoUser._();
  ProtoUser createEmptyInstance() => create();
  static $pb.PbList<ProtoUser> createRepeated() => $pb.PbList<ProtoUser>();
  @$core.pragma('dart2js:noInline')
  static ProtoUser getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ProtoUser>(create);
  static ProtoUser? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get firstname => $_getSZ(2);
  @$pb.TagNumber(3)
  set firstname($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasFirstname() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstname() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get lastname => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastname($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasLastname() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastname() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get dob => $_getSZ(4);
  @$pb.TagNumber(5)
  set dob($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDob() => $_has(4);
  @$pb.TagNumber(5)
  void clearDob() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get email => $_getSZ(5);
  @$pb.TagNumber(6)
  set email($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasEmail() => $_has(5);
  @$pb.TagNumber(6)
  void clearEmail() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get contact => $_getSZ(6);
  @$pb.TagNumber(7)
  set contact($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasContact() => $_has(6);
  @$pb.TagNumber(7)
  void clearContact() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get password => $_getSZ(7);
  @$pb.TagNumber(8)
  set password($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasPassword() => $_has(7);
  @$pb.TagNumber(8)
  void clearPassword() => clearField(8);

  @$pb.TagNumber(9)
  $core.int get role => $_getIZ(8);
  @$pb.TagNumber(9)
  set role($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasRole() => $_has(8);
  @$pb.TagNumber(9)
  void clearRole() => clearField(9);

  @$pb.TagNumber(10)
  $core.int get points => $_getIZ(9);
  @$pb.TagNumber(10)
  set points($core.int v) { $_setSignedInt32(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasPoints() => $_has(9);
  @$pb.TagNumber(10)
  void clearPoints() => clearField(10);

  @$pb.TagNumber(11)
  $core.String get referralid => $_getSZ(10);
  @$pb.TagNumber(11)
  set referralid($core.String v) { $_setString(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasReferralid() => $_has(10);
  @$pb.TagNumber(11)
  void clearReferralid() => clearField(11);

  @$pb.TagNumber(12)
  $core.List<$core.String> get interests => $_getList(11);

  @$pb.TagNumber(13)
  $core.String get qrhash => $_getSZ(12);
  @$pb.TagNumber(13)
  set qrhash($core.String v) { $_setString(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasQrhash() => $_has(12);
  @$pb.TagNumber(13)
  void clearQrhash() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get qrfile => $_getSZ(13);
  @$pb.TagNumber(14)
  set qrfile($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasQrfile() => $_has(13);
  @$pb.TagNumber(14)
  void clearQrfile() => clearField(14);

  @$pb.TagNumber(15)
  $core.String get description => $_getSZ(14);
  @$pb.TagNumber(15)
  set description($core.String v) { $_setString(14, v); }
  @$pb.TagNumber(15)
  $core.bool hasDescription() => $_has(14);
  @$pb.TagNumber(15)
  void clearDescription() => clearField(15);
}

class Users extends $pb.GeneratedMessage {
  factory Users({
    $core.Iterable<ProtoUser>? users,
  }) {
    final $result = create();
    if (users != null) {
      $result.users.addAll(users);
    }
    return $result;
  }
  Users._() : super();
  factory Users.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory Users.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'Users', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..pc<ProtoUser>(1, _omitFieldNames ? '' : 'users', $pb.PbFieldType.PM, subBuilder: ProtoUser.create)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  Users clone() => Users()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  Users copyWith(void Function(Users) updates) => super.copyWith((message) => updates(message as Users)) as Users;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Users create() => Users._();
  Users createEmptyInstance() => create();
  static $pb.PbList<Users> createRepeated() => $pb.PbList<Users>();
  @$core.pragma('dart2js:noInline')
  static Users getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Users>(create);
  static Users? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<ProtoUser> get users => $_getList(0);
}

class FindUserRequest extends $pb.GeneratedMessage {
  factory FindUserRequest({
    $core.String? userid,
    $core.String? qrhash,
  }) {
    final $result = create();
    if (userid != null) {
      $result.userid = userid;
    }
    if (qrhash != null) {
      $result.qrhash = qrhash;
    }
    return $result;
  }
  FindUserRequest._() : super();
  factory FindUserRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory FindUserRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'FindUserRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'userid')
    ..aOS(2, _omitFieldNames ? '' : 'qrhash')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  FindUserRequest clone() => FindUserRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  FindUserRequest copyWith(void Function(FindUserRequest) updates) => super.copyWith((message) => updates(message as FindUserRequest)) as FindUserRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FindUserRequest create() => FindUserRequest._();
  FindUserRequest createEmptyInstance() => create();
  static $pb.PbList<FindUserRequest> createRepeated() => $pb.PbList<FindUserRequest>();
  @$core.pragma('dart2js:noInline')
  static FindUserRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<FindUserRequest>(create);
  static FindUserRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userid => $_getSZ(0);
  @$pb.TagNumber(1)
  set userid($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUserid() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserid() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get qrhash => $_getSZ(1);
  @$pb.TagNumber(2)
  set qrhash($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasQrhash() => $_has(1);
  @$pb.TagNumber(2)
  void clearQrhash() => clearField(2);
}

class OneUser extends $pb.GeneratedMessage {
  factory OneUser({
    $core.String? id,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    return $result;
  }
  OneUser._() : super();
  factory OneUser.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory OneUser.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'OneUser', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  OneUser clone() => OneUser()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  OneUser copyWith(void Function(OneUser) updates) => super.copyWith((message) => updates(message as OneUser)) as OneUser;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OneUser create() => OneUser._();
  OneUser createEmptyInstance() => create();
  static $pb.PbList<OneUser> createRepeated() => $pb.PbList<OneUser>();
  @$core.pragma('dart2js:noInline')
  static OneUser getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<OneUser>(create);
  static OneUser? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);
}

class UpdateOneUser extends $pb.GeneratedMessage {
  factory UpdateOneUser({
    $core.String? id,
    $core.String? username,
    $core.String? firstname,
    $core.String? lastname,
    $core.String? dob,
    $core.String? email,
    $core.String? contact,
    $core.String? password,
    $core.int? role,
    $core.int? points,
    $core.String? referralid,
    $core.Iterable<$core.String>? interests,
    $core.String? qrhash,
    $core.String? qrfile,
    $core.String? description,
  }) {
    final $result = create();
    if (id != null) {
      $result.id = id;
    }
    if (username != null) {
      $result.username = username;
    }
    if (firstname != null) {
      $result.firstname = firstname;
    }
    if (lastname != null) {
      $result.lastname = lastname;
    }
    if (dob != null) {
      $result.dob = dob;
    }
    if (email != null) {
      $result.email = email;
    }
    if (contact != null) {
      $result.contact = contact;
    }
    if (password != null) {
      $result.password = password;
    }
    if (role != null) {
      $result.role = role;
    }
    if (points != null) {
      $result.points = points;
    }
    if (referralid != null) {
      $result.referralid = referralid;
    }
    if (interests != null) {
      $result.interests.addAll(interests);
    }
    if (qrhash != null) {
      $result.qrhash = qrhash;
    }
    if (qrfile != null) {
      $result.qrfile = qrfile;
    }
    if (description != null) {
      $result.description = description;
    }
    return $result;
  }
  UpdateOneUser._() : super();
  factory UpdateOneUser.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory UpdateOneUser.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'UpdateOneUser', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'Id')
    ..aOS(2, _omitFieldNames ? '' : 'username')
    ..aOS(3, _omitFieldNames ? '' : 'firstname')
    ..aOS(4, _omitFieldNames ? '' : 'lastname')
    ..aOS(5, _omitFieldNames ? '' : 'dob')
    ..aOS(6, _omitFieldNames ? '' : 'email')
    ..aOS(7, _omitFieldNames ? '' : 'contact')
    ..aOS(8, _omitFieldNames ? '' : 'password')
    ..a<$core.int>(9, _omitFieldNames ? '' : 'role', $pb.PbFieldType.O3)
    ..a<$core.int>(10, _omitFieldNames ? '' : 'points', $pb.PbFieldType.O3)
    ..aOS(11, _omitFieldNames ? '' : 'referralid')
    ..pPS(12, _omitFieldNames ? '' : 'interests')
    ..aOS(13, _omitFieldNames ? '' : 'qrhash')
    ..aOS(14, _omitFieldNames ? '' : 'qrfile')
    ..aOS(15, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  UpdateOneUser clone() => UpdateOneUser()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  UpdateOneUser copyWith(void Function(UpdateOneUser) updates) => super.copyWith((message) => updates(message as UpdateOneUser)) as UpdateOneUser;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateOneUser create() => UpdateOneUser._();
  UpdateOneUser createEmptyInstance() => create();
  static $pb.PbList<UpdateOneUser> createRepeated() => $pb.PbList<UpdateOneUser>();
  @$core.pragma('dart2js:noInline')
  static UpdateOneUser getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<UpdateOneUser>(create);
  static UpdateOneUser? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get username => $_getSZ(1);
  @$pb.TagNumber(2)
  set username($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasUsername() => $_has(1);
  @$pb.TagNumber(2)
  void clearUsername() => clearField(2);

  @$pb.TagNumber(3)
  $core.String get firstname => $_getSZ(2);
  @$pb.TagNumber(3)
  set firstname($core.String v) { $_setString(2, v); }
  @$pb.TagNumber(3)
  $core.bool hasFirstname() => $_has(2);
  @$pb.TagNumber(3)
  void clearFirstname() => clearField(3);

  @$pb.TagNumber(4)
  $core.String get lastname => $_getSZ(3);
  @$pb.TagNumber(4)
  set lastname($core.String v) { $_setString(3, v); }
  @$pb.TagNumber(4)
  $core.bool hasLastname() => $_has(3);
  @$pb.TagNumber(4)
  void clearLastname() => clearField(4);

  @$pb.TagNumber(5)
  $core.String get dob => $_getSZ(4);
  @$pb.TagNumber(5)
  set dob($core.String v) { $_setString(4, v); }
  @$pb.TagNumber(5)
  $core.bool hasDob() => $_has(4);
  @$pb.TagNumber(5)
  void clearDob() => clearField(5);

  @$pb.TagNumber(6)
  $core.String get email => $_getSZ(5);
  @$pb.TagNumber(6)
  set email($core.String v) { $_setString(5, v); }
  @$pb.TagNumber(6)
  $core.bool hasEmail() => $_has(5);
  @$pb.TagNumber(6)
  void clearEmail() => clearField(6);

  @$pb.TagNumber(7)
  $core.String get contact => $_getSZ(6);
  @$pb.TagNumber(7)
  set contact($core.String v) { $_setString(6, v); }
  @$pb.TagNumber(7)
  $core.bool hasContact() => $_has(6);
  @$pb.TagNumber(7)
  void clearContact() => clearField(7);

  @$pb.TagNumber(8)
  $core.String get password => $_getSZ(7);
  @$pb.TagNumber(8)
  set password($core.String v) { $_setString(7, v); }
  @$pb.TagNumber(8)
  $core.bool hasPassword() => $_has(7);
  @$pb.TagNumber(8)
  void clearPassword() => clearField(8);

  @$pb.TagNumber(9)
  $core.int get role => $_getIZ(8);
  @$pb.TagNumber(9)
  set role($core.int v) { $_setSignedInt32(8, v); }
  @$pb.TagNumber(9)
  $core.bool hasRole() => $_has(8);
  @$pb.TagNumber(9)
  void clearRole() => clearField(9);

  @$pb.TagNumber(10)
  $core.int get points => $_getIZ(9);
  @$pb.TagNumber(10)
  set points($core.int v) { $_setSignedInt32(9, v); }
  @$pb.TagNumber(10)
  $core.bool hasPoints() => $_has(9);
  @$pb.TagNumber(10)
  void clearPoints() => clearField(10);

  @$pb.TagNumber(11)
  $core.String get referralid => $_getSZ(10);
  @$pb.TagNumber(11)
  set referralid($core.String v) { $_setString(10, v); }
  @$pb.TagNumber(11)
  $core.bool hasReferralid() => $_has(10);
  @$pb.TagNumber(11)
  void clearReferralid() => clearField(11);

  @$pb.TagNumber(12)
  $core.List<$core.String> get interests => $_getList(11);

  @$pb.TagNumber(13)
  $core.String get qrhash => $_getSZ(12);
  @$pb.TagNumber(13)
  set qrhash($core.String v) { $_setString(12, v); }
  @$pb.TagNumber(13)
  $core.bool hasQrhash() => $_has(12);
  @$pb.TagNumber(13)
  void clearQrhash() => clearField(13);

  @$pb.TagNumber(14)
  $core.String get qrfile => $_getSZ(13);
  @$pb.TagNumber(14)
  set qrfile($core.String v) { $_setString(13, v); }
  @$pb.TagNumber(14)
  $core.bool hasQrfile() => $_has(13);
  @$pb.TagNumber(14)
  void clearQrfile() => clearField(14);

  @$pb.TagNumber(15)
  $core.String get description => $_getSZ(14);
  @$pb.TagNumber(15)
  set description($core.String v) { $_setString(14, v); }
  @$pb.TagNumber(15)
  $core.bool hasDescription() => $_has(14);
  @$pb.TagNumber(15)
  void clearDescription() => clearField(15);
}

class LoginRequest extends $pb.GeneratedMessage {
  factory LoginRequest({
    $core.String? username,
    $core.String? password,
  }) {
    final $result = create();
    if (username != null) {
      $result.username = username;
    }
    if (password != null) {
      $result.password = password;
    }
    return $result;
  }
  LoginRequest._() : super();
  factory LoginRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory LoginRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'LoginRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'username')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  LoginRequest clone() => LoginRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  LoginRequest copyWith(void Function(LoginRequest) updates) => super.copyWith((message) => updates(message as LoginRequest)) as LoginRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LoginRequest create() => LoginRequest._();
  LoginRequest createEmptyInstance() => create();
  static $pb.PbList<LoginRequest> createRepeated() => $pb.PbList<LoginRequest>();
  @$core.pragma('dart2js:noInline')
  static LoginRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LoginRequest>(create);
  static LoginRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get username => $_getSZ(0);
  @$pb.TagNumber(1)
  set username($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasUsername() => $_has(0);
  @$pb.TagNumber(1)
  void clearUsername() => clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String v) { $_setString(1, v); }
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => clearField(2);
}

class QRFileRequest extends $pb.GeneratedMessage {
  factory QRFileRequest({
    $core.String? qrfile,
  }) {
    final $result = create();
    if (qrfile != null) {
      $result.qrfile = qrfile;
    }
    return $result;
  }
  QRFileRequest._() : super();
  factory QRFileRequest.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QRFileRequest.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QRFileRequest', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'qrfile')
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QRFileRequest clone() => QRFileRequest()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QRFileRequest copyWith(void Function(QRFileRequest) updates) => super.copyWith((message) => updates(message as QRFileRequest)) as QRFileRequest;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QRFileRequest create() => QRFileRequest._();
  QRFileRequest createEmptyInstance() => create();
  static $pb.PbList<QRFileRequest> createRepeated() => $pb.PbList<QRFileRequest>();
  @$core.pragma('dart2js:noInline')
  static QRFileRequest getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QRFileRequest>(create);
  static QRFileRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get qrfile => $_getSZ(0);
  @$pb.TagNumber(1)
  set qrfile($core.String v) { $_setString(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasQrfile() => $_has(0);
  @$pb.TagNumber(1)
  void clearQrfile() => clearField(1);
}

class QRFileResponse extends $pb.GeneratedMessage {
  factory QRFileResponse({
    $core.List<$core.int>? file,
  }) {
    final $result = create();
    if (file != null) {
      $result.file = file;
    }
    return $result;
  }
  QRFileResponse._() : super();
  factory QRFileResponse.fromBuffer($core.List<$core.int> i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromBuffer(i, r);
  factory QRFileResponse.fromJson($core.String i, [$pb.ExtensionRegistry r = $pb.ExtensionRegistry.EMPTY]) => create()..mergeFromJson(i, r);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(_omitMessageNames ? '' : 'QRFileResponse', package: const $pb.PackageName(_omitMessageNames ? '' : 'user'), createEmptyInstance: create)
    ..a<$core.List<$core.int>>(1, _omitFieldNames ? '' : 'file', $pb.PbFieldType.OY)
    ..hasRequiredFields = false
  ;

  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.deepCopy] instead. '
  'Will be removed in next major version')
  QRFileResponse clone() => QRFileResponse()..mergeFromMessage(this);
  @$core.Deprecated(
  'Using this can add significant overhead to your binary. '
  'Use [GeneratedMessageGenericExtensions.rebuild] instead. '
  'Will be removed in next major version')
  QRFileResponse copyWith(void Function(QRFileResponse) updates) => super.copyWith((message) => updates(message as QRFileResponse)) as QRFileResponse;

  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static QRFileResponse create() => QRFileResponse._();
  QRFileResponse createEmptyInstance() => create();
  static $pb.PbList<QRFileResponse> createRepeated() => $pb.PbList<QRFileResponse>();
  @$core.pragma('dart2js:noInline')
  static QRFileResponse getDefault() => _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<QRFileResponse>(create);
  static QRFileResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.List<$core.int> get file => $_getN(0);
  @$pb.TagNumber(1)
  set file($core.List<$core.int> v) { $_setBytes(0, v); }
  @$pb.TagNumber(1)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(1)
  void clearFile() => clearField(1);
}


const _omitFieldNames = $core.bool.fromEnvironment('protobuf.omit_field_names');
const _omitMessageNames = $core.bool.fromEnvironment('protobuf.omit_message_names');
