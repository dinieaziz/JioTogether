// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_create_user_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityCreateUserActivityResponse
    extends ActivityCreateUserActivityResponse {
  @override
  final String? message;
  @override
  final ModelsUserActivity? object;
  @override
  final String? objectId;

  factory _$ActivityCreateUserActivityResponse(
          [void Function(ActivityCreateUserActivityResponseBuilder)?
              updates]) =>
      (new ActivityCreateUserActivityResponseBuilder()..update(updates))
          ._build();

  _$ActivityCreateUserActivityResponse._(
      {this.message, this.object, this.objectId})
      : super._();

  @override
  ActivityCreateUserActivityResponse rebuild(
          void Function(ActivityCreateUserActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityCreateUserActivityResponseBuilder toBuilder() =>
      new ActivityCreateUserActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityCreateUserActivityResponse &&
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
    return (newBuiltValueToStringHelper(r'ActivityCreateUserActivityResponse')
          ..add('message', message)
          ..add('object', object)
          ..add('objectId', objectId))
        .toString();
  }
}

class ActivityCreateUserActivityResponseBuilder
    implements
        Builder<ActivityCreateUserActivityResponse,
            ActivityCreateUserActivityResponseBuilder> {
  _$ActivityCreateUserActivityResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ModelsUserActivityBuilder? _object;
  ModelsUserActivityBuilder get object =>
      _$this._object ??= new ModelsUserActivityBuilder();
  set object(ModelsUserActivityBuilder? object) => _$this._object = object;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ActivityCreateUserActivityResponseBuilder() {
    ActivityCreateUserActivityResponse._defaults(this);
  }

  ActivityCreateUserActivityResponseBuilder get _$this {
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
  void replace(ActivityCreateUserActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityCreateUserActivityResponse;
  }

  @override
  void update(
      void Function(ActivityCreateUserActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityCreateUserActivityResponse build() => _build();

  _$ActivityCreateUserActivityResponse _build() {
    _$ActivityCreateUserActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityCreateUserActivityResponse._(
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
            r'ActivityCreateUserActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
