// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_create_user_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$UserCreateUserResponse extends UserCreateUserResponse {
  @override
  final String? message;
  @override
  final String? objectId;
  @override
  final ModelsUser? user;

  factory _$UserCreateUserResponse(
          [void Function(UserCreateUserResponseBuilder)? updates]) =>
      (new UserCreateUserResponseBuilder()..update(updates))._build();

  _$UserCreateUserResponse._({this.message, this.objectId, this.user})
      : super._();

  @override
  UserCreateUserResponse rebuild(
          void Function(UserCreateUserResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UserCreateUserResponseBuilder toBuilder() =>
      new UserCreateUserResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UserCreateUserResponse &&
        message == other.message &&
        objectId == other.objectId &&
        user == other.user;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, user.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UserCreateUserResponse')
          ..add('message', message)
          ..add('objectId', objectId)
          ..add('user', user))
        .toString();
  }
}

class UserCreateUserResponseBuilder
    implements Builder<UserCreateUserResponse, UserCreateUserResponseBuilder> {
  _$UserCreateUserResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ModelsUserBuilder? _user;
  ModelsUserBuilder get user => _$this._user ??= new ModelsUserBuilder();
  set user(ModelsUserBuilder? user) => _$this._user = user;

  UserCreateUserResponseBuilder() {
    UserCreateUserResponse._defaults(this);
  }

  UserCreateUserResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _objectId = $v.objectId;
      _user = $v.user?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UserCreateUserResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$UserCreateUserResponse;
  }

  @override
  void update(void Function(UserCreateUserResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UserCreateUserResponse build() => _build();

  _$UserCreateUserResponse _build() {
    _$UserCreateUserResponse _$result;
    try {
      _$result = _$v ??
          new _$UserCreateUserResponse._(
            message: message,
            objectId: objectId,
            user: _user?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'user';
        _user?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'UserCreateUserResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
