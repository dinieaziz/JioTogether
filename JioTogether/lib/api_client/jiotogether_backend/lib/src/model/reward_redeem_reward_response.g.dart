// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_redeem_reward_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardRedeemRewardResponse extends RewardRedeemRewardResponse {
  @override
  final String? message;
  @override
  final ModelsUserReward? object;
  @override
  final String? objectId;

  factory _$RewardRedeemRewardResponse(
          [void Function(RewardRedeemRewardResponseBuilder)? updates]) =>
      (new RewardRedeemRewardResponseBuilder()..update(updates))._build();

  _$RewardRedeemRewardResponse._({this.message, this.object, this.objectId})
      : super._();

  @override
  RewardRedeemRewardResponse rebuild(
          void Function(RewardRedeemRewardResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardRedeemRewardResponseBuilder toBuilder() =>
      new RewardRedeemRewardResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardRedeemRewardResponse &&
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
    return (newBuiltValueToStringHelper(r'RewardRedeemRewardResponse')
          ..add('message', message)
          ..add('object', object)
          ..add('objectId', objectId))
        .toString();
  }
}

class RewardRedeemRewardResponseBuilder
    implements
        Builder<RewardRedeemRewardResponse, RewardRedeemRewardResponseBuilder> {
  _$RewardRedeemRewardResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  ModelsUserRewardBuilder? _object;
  ModelsUserRewardBuilder get object =>
      _$this._object ??= new ModelsUserRewardBuilder();
  set object(ModelsUserRewardBuilder? object) => _$this._object = object;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  RewardRedeemRewardResponseBuilder() {
    RewardRedeemRewardResponse._defaults(this);
  }

  RewardRedeemRewardResponseBuilder get _$this {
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
  void replace(RewardRedeemRewardResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardRedeemRewardResponse;
  }

  @override
  void update(void Function(RewardRedeemRewardResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardRedeemRewardResponse build() => _build();

  _$RewardRedeemRewardResponse _build() {
    _$RewardRedeemRewardResponse _$result;
    try {
      _$result = _$v ??
          new _$RewardRedeemRewardResponse._(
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
            r'RewardRedeemRewardResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
