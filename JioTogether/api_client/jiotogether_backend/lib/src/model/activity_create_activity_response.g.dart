// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_create_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityCreateActivityResponse extends ActivityCreateActivityResponse {
  @override
  final String? message;
  @override
  final ModelsActivity? object;
  @override
  final String? objectId;

  factory _$ActivityCreateActivityResponse(
          [void Function(ActivityCreateActivityResponseBuilder)? updates]) =>
      (new ActivityCreateActivityResponseBuilder()..update(updates))._build();

  _$ActivityCreateActivityResponse._({this.message, this.object, this.objectId})
      : super._();

  @override
  ActivityCreateActivityResponse rebuild(
          void Function(ActivityCreateActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityCreateActivityResponseBuilder toBuilder() =>
      new ActivityCreateActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityCreateActivityResponse &&
        message == other.message &&
        object == other.object &&
        objectId == other.objectId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, object.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActivityCreateActivityResponse')
          ..add('message', message)
          ..add('object', object)
          ..add('objectId', objectId))
        .toString();
  }
}

class ActivityCreateActivityResponseBuilder
    implements
        Builder<ActivityCreateActivityResponse,
            ActivityCreateActivityResponseBuilder> {
  _$ActivityCreateActivityResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ModelsActivityBuilder? _object;
  ModelsActivityBuilder get object =>
      _$this._object ??= new ModelsActivityBuilder();
  set object(ModelsActivityBuilder? object) => _$this._object = object;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ActivityCreateActivityResponseBuilder() {
    ActivityCreateActivityResponse._defaults(this);
  }

  ActivityCreateActivityResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _object = $v.object?.toBuilder();
      _objectId = $v.objectId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActivityCreateActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityCreateActivityResponse;
  }

  @override
  void update(void Function(ActivityCreateActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityCreateActivityResponse build() => _build();

  _$ActivityCreateActivityResponse _build() {
    _$ActivityCreateActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityCreateActivityResponse._(
            message: message,
            object: _object?.build(),
            objectId: objectId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'object';
        _object?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ActivityCreateActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
