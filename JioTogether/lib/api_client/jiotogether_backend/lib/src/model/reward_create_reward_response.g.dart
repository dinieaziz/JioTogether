// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_create_reward_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardCreateRewardResponse extends RewardCreateRewardResponse {
  @override
  final String? message;
  @override
  final ModelsReward? object;
  @override
  final String? objectId;

  factory _$RewardCreateRewardResponse(
          [void Function(RewardCreateRewardResponseBuilder)? updates]) =>
      (new RewardCreateRewardResponseBuilder()..update(updates))._build();

  _$RewardCreateRewardResponse._({this.message, this.object, this.objectId})
      : super._();

  @override
  RewardCreateRewardResponse rebuild(
          void Function(RewardCreateRewardResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardCreateRewardResponseBuilder toBuilder() =>
      new RewardCreateRewardResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardCreateRewardResponse &&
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
    return (newBuiltValueToStringHelper(r'RewardCreateRewardResponse')
          ..add('message', message)
          ..add('object', object)
          ..add('objectId', objectId))
        .toString();
  }
}

class RewardCreateRewardResponseBuilder
    implements
        Builder<RewardCreateRewardResponse, RewardCreateRewardResponseBuilder> {
  _$RewardCreateRewardResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ModelsRewardBuilder? _object;
  ModelsRewardBuilder get object =>
      _$this._object ??= new ModelsRewardBuilder();
  set object(ModelsRewardBuilder? object) => _$this._object = object;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  RewardCreateRewardResponseBuilder() {
    RewardCreateRewardResponse._defaults(this);
  }

  RewardCreateRewardResponseBuilder get _$this {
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
  void replace(RewardCreateRewardResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardCreateRewardResponse;
  }

  @override
  void update(void Function(RewardCreateRewardResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardCreateRewardResponse build() => _build();

  _$RewardCreateRewardResponse _build() {
    _$RewardCreateRewardResponse _$result;
    try {
      _$result = _$v ??
          new _$RewardCreateRewardResponse._(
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
            r'RewardCreateRewardResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
