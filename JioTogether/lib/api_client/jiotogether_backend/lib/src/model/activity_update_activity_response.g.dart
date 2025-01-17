// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_update_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityUpdateActivityResponse extends ActivityUpdateActivityResponse {
  @override
  final ModelsUpdateActivity? data;
  @override
  final String? message;
  @override
  final String? objectId;

  factory _$ActivityUpdateActivityResponse(
          [void Function(ActivityUpdateActivityResponseBuilder)? updates]) =>
      (new ActivityUpdateActivityResponseBuilder()..update(updates))._build();

  _$ActivityUpdateActivityResponse._({this.data, this.message, this.objectId})
      : super._();

  @override
  ActivityUpdateActivityResponse rebuild(
          void Function(ActivityUpdateActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityUpdateActivityResponseBuilder toBuilder() =>
      new ActivityUpdateActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityUpdateActivityResponse &&
        data == other.data &&
        message == other.message &&
        objectId == other.objectId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActivityUpdateActivityResponse')
          ..add('data', data)
          ..add('message', message)
          ..add('objectId', objectId))
        .toString();
  }
}

class ActivityUpdateActivityResponseBuilder
    implements
        Builder<ActivityUpdateActivityResponse,
            ActivityUpdateActivityResponseBuilder> {
  _$ActivityUpdateActivityResponse? _$v;

  ModelsUpdateActivityBuilder? _data;
  ModelsUpdateActivityBuilder get data =>
      _$this._data ??= new ModelsUpdateActivityBuilder();
  set data(ModelsUpdateActivityBuilder? data) => _$this._data = data;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ActivityUpdateActivityResponseBuilder() {
    ActivityUpdateActivityResponse._defaults(this);
  }

  ActivityUpdateActivityResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data?.toBuilder();
      _message = $v.message;
      _objectId = $v.objectId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActivityUpdateActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityUpdateActivityResponse;
  }

  @override
  void update(void Function(ActivityUpdateActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityUpdateActivityResponse build() => _build();

  _$ActivityUpdateActivityResponse _build() {
    _$ActivityUpdateActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityUpdateActivityResponse._(
            data: _data?.build(),
            message: message,
            objectId: objectId,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ActivityUpdateActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
