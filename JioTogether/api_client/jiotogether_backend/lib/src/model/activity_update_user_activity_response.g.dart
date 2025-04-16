// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_update_user_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityUpdateUserActivityResponse
    extends ActivityUpdateUserActivityResponse {
  @override
  final ModelsUpdateUserActivity? data;
  @override
  final String? message;
  @override
  final String? objectId;

  factory _$ActivityUpdateUserActivityResponse(
          [void Function(ActivityUpdateUserActivityResponseBuilder)?
              updates]) =>
      (new ActivityUpdateUserActivityResponseBuilder()..update(updates))
          ._build();

  _$ActivityUpdateUserActivityResponse._(
      {this.data, this.message, this.objectId})
      : super._();

  @override
  ActivityUpdateUserActivityResponse rebuild(
          void Function(ActivityUpdateUserActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityUpdateUserActivityResponseBuilder toBuilder() =>
      new ActivityUpdateUserActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityUpdateUserActivityResponse &&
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
    return (newBuiltValueToStringHelper(r'ActivityUpdateUserActivityResponse')
          ..add('data', data)
          ..add('message', message)
          ..add('objectId', objectId))
        .toString();
  }
}

class ActivityUpdateUserActivityResponseBuilder
    implements
        Builder<ActivityUpdateUserActivityResponse,
            ActivityUpdateUserActivityResponseBuilder> {
  _$ActivityUpdateUserActivityResponse? _$v;

  ModelsUpdateUserActivityBuilder? _data;
  ModelsUpdateUserActivityBuilder get data =>
      _$this._data ??= new ModelsUpdateUserActivityBuilder();
  set data(ModelsUpdateUserActivityBuilder? data) => _$this._data = data;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ActivityUpdateUserActivityResponseBuilder() {
    ActivityUpdateUserActivityResponse._defaults(this);
  }

  ActivityUpdateUserActivityResponseBuilder get _$this {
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
  void replace(ActivityUpdateUserActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityUpdateUserActivityResponse;
  }

  @override
  void update(
      void Function(ActivityUpdateUserActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityUpdateUserActivityResponse build() => _build();

  _$ActivityUpdateUserActivityResponse _build() {
    _$ActivityUpdateUserActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityUpdateUserActivityResponse._(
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
            r'ActivityUpdateUserActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
