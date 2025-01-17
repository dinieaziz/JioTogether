// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_create_user_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserCreateUserRequest extends UserCreateUserRequest {
  @override
  final int contact;
  @override
  final String description;
  @override
  final String dob;
  @override
  final String email;
  @override
  final String firstName;
  @override
  final BuiltList<String> interests;
  @override
  final String lastName;
  @override
  final String password;
  @override
  final int points;
  @override
  final String? qrFile;
  @override
  final String? qrHash;
  @override
  final String referralId;
  @override
  final int role;
  @override
  final String userName;

  factory _$UserCreateUserRequest(
          [void Function(UserCreateUserRequestBuilder)? updates]) =>
      (new UserCreateUserRequestBuilder()..update(updates))._build();

  _$UserCreateUserRequest._(
      {required this.contact,
      required this.description,
      required this.dob,
      required this.email,
      required this.firstName,
      required this.interests,
      required this.lastName,
      required this.password,
      required this.points,
      this.qrFile,
      this.qrHash,
      required this.referralId,
      required this.role,
      required this.userName})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        contact, r'UserCreateUserRequest', 'contact');
    BuiltValueNullFieldError.checkNotNull(
        description, r'UserCreateUserRequest', 'description');
    BuiltValueNullFieldError.checkNotNull(dob, r'UserCreateUserRequest', 'dob');
    BuiltValueNullFieldError.checkNotNull(
        email, r'UserCreateUserRequest', 'email');
    BuiltValueNullFieldError.checkNotNull(
        firstName, r'UserCreateUserRequest', 'firstName');
    BuiltValueNullFieldError.checkNotNull(
        interests, r'UserCreateUserRequest', 'interests');
    BuiltValueNullFieldError.checkNotNull(
        lastName, r'UserCreateUserRequest', 'lastName');
    BuiltValueNullFieldError.checkNotNull(
        password, r'UserCreateUserRequest', 'password');
    BuiltValueNullFieldError.checkNotNull(
        points, r'UserCreateUserRequest', 'points');
    BuiltValueNullFieldError.checkNotNull(
        referralId, r'UserCreateUserRequest', 'referralId');
    BuiltValueNullFieldError.checkNotNull(
        role, r'UserCreateUserRequest', 'role');
    BuiltValueNullFieldError.checkNotNull(
        userName, r'UserCreateUserRequest', 'userName');
  }

  @override
  UserCreateUserRequest rebuild(
          void Function(UserCreateUserRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserCreateUserRequestBuilder toBuilder() =>
      new UserCreateUserRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserCreateUserRequest &&
        contact == other.contact &&
        description == other.description &&
        dob == other.dob &&
        email == other.email &&
        firstName == other.firstName &&
        interests == other.interests &&
        lastName == other.lastName &&
        password == other.password &&
        points == other.points &&
        qrFile == other.qrFile &&
        qrHash == other.qrHash &&
        referralId == other.referralId &&
        role == other.role &&
        userName == other.userName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contact.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, dob.hashCode);
    _$hash = $jc(_$hash, email.hashCode);
    _$hash = $jc(_$hash, firstName.hashCode);
    _$hash = $jc(_$hash, interests.hashCode);
    _$hash = $jc(_$hash, lastName.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, qrFile.hashCode);
    _$hash = $jc(_$hash, qrHash.hashCode);
    _$hash = $jc(_$hash, referralId.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, userName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserCreateUserRequest')
          ..add('contact', contact)
          ..add('description', description)
          ..add('dob', dob)
          ..add('email', email)
          ..add('firstName', firstName)
          ..add('interests', interests)
          ..add('lastName', lastName)
          ..add('password', password)
          ..add('points', points)
          ..add('qrFile', qrFile)
          ..add('qrHash', qrHash)
          ..add('referralId', referralId)
          ..add('role', role)
          ..add('userName', userName))
        .toString();
  }
}

class UserCreateUserRequestBuilder
    implements Builder<UserCreateUserRequest, UserCreateUserRequestBuilder> {
  _$UserCreateUserRequest? _$v;

  int? _contact;
  int? get contact => _$this._contact;
  set contact(int? contact) => _$this._contact = contact;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _dob;
  String? get dob => _$this._dob;
  set dob(String? dob) => _$this._dob = dob;

  String? _email;
  String? get email => _$this._email;
  set email(String? email) => _$this._email = email;

  String? _firstName;
  String? get firstName => _$this._firstName;
  set firstName(String? firstName) => _$this._firstName = firstName;

  ListBuilder<String>? _interests;
  ListBuilder<String> get interests =>
      _$this._interests ??= new ListBuilder<String>();
  set interests(ListBuilder<String>? interests) =>
      _$this._interests = interests;

  String? _lastName;
  String? get lastName => _$this._lastName;
  set lastName(String? lastName) => _$this._lastName = lastName;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  int? _points;
  int? get points => _$this._points;
  set points(int? points) => _$this._points = points;

  String? _qrFile;
  String? get qrFile => _$this._qrFile;
  set qrFile(String? qrFile) => _$this._qrFile = qrFile;

  String? _qrHash;
  String? get qrHash => _$this._qrHash;
  set qrHash(String? qrHash) => _$this._qrHash = qrHash;

  String? _referralId;
  String? get referralId => _$this._referralId;
  set referralId(String? referralId) => _$this._referralId = referralId;

  int? _role;
  int? get role => _$this._role;
  set role(int? role) => _$this._role = role;

  String? _userName;
  String? get userName => _$this._userName;
  set userName(String? userName) => _$this._userName = userName;

  UserCreateUserRequestBuilder() {
    UserCreateUserRequest._defaults(this);
  }

  UserCreateUserRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contact = $v.contact;
      _description = $v.description;
      _dob = $v.dob;
      _email = $v.email;
      _firstName = $v.firstName;
      _interests = $v.interests.toBuilder();
      _lastName = $v.lastName;
      _password = $v.password;
      _points = $v.points;
      _qrFile = $v.qrFile;
      _qrHash = $v.qrHash;
      _referralId = $v.referralId;
      _role = $v.role;
      _userName = $v.userName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserCreateUserRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$UserCreateUserRequest;
  }

  @override
  void update(void Function(UserCreateUserRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserCreateUserRequest build() => _build();

  _$UserCreateUserRequest _build() {
    _$UserCreateUserRequest _$result;
    try {
      _$result = _$v ??
          new _$UserCreateUserRequest._(
            contact: BuiltValueNullFieldError.checkNotNull(
                contact, r'UserCreateUserRequest', 'contact'),
            description: BuiltValueNullFieldError.checkNotNull(
                description, r'UserCreateUserRequest', 'description'),
            dob: BuiltValueNullFieldError.checkNotNull(
                dob, r'UserCreateUserRequest', 'dob'),
            email: BuiltValueNullFieldError.checkNotNull(
                email, r'UserCreateUserRequest', 'email'),
            firstName: BuiltValueNullFieldError.checkNotNull(
                firstName, r'UserCreateUserRequest', 'firstName'),
            interests: interests.build(),
            lastName: BuiltValueNullFieldError.checkNotNull(
                lastName, r'UserCreateUserRequest', 'lastName'),
            password: BuiltValueNullFieldError.checkNotNull(
                password, r'UserCreateUserRequest', 'password'),
            points: BuiltValueNullFieldError.checkNotNull(
                points, r'UserCreateUserRequest', 'points'),
            qrFile: qrFile,
            qrHash: qrHash,
            referralId: BuiltValueNullFieldError.checkNotNull(
                referralId, r'UserCreateUserRequest', 'referralId'),
            role: BuiltValueNullFieldError.checkNotNull(
                role, r'UserCreateUserRequest', 'role'),
            userName: BuiltValueNullFieldError.checkNotNull(
                userName, r'UserCreateUserRequest', 'userName'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'interests';
        interests.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'UserCreateUserRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
