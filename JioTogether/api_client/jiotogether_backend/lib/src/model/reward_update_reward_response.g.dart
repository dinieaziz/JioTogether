// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_update_reward_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardUpdateRewardResponse extends RewardUpdateRewardResponse {
  @override
  final String? message;
  @override
  final String? objectId;
  @override
  final RewardUpdateRewardRequest? updatedReward;

  factory _$RewardUpdateRewardResponse(
          [void Function(RewardUpdateRewardResponseBuilder)? updates]) =>
      (new RewardUpdateRewardResponseBuilder()..update(updates))._build();

  _$RewardUpdateRewardResponse._(
      {this.message, this.objectId, this.updatedReward})
      : super._();

  @override
  RewardUpdateRewardResponse rebuild(
          void Function(RewardUpdateRewardResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardUpdateRewardResponseBuilder toBuilder() =>
      new RewardUpdateRewardResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardUpdateRewardResponse &&
        message == other.message &&
        objectId == other.objectId &&
        updatedReward == other.updatedReward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, updatedReward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardUpdateRewardResponse')
          ..add('message', message)
          ..add('objectId', objectId)
          ..add('updatedReward', updatedReward))
        .toString();
  }
}

class RewardUpdateRewardResponseBuilder
    implements
        Builder<RewardUpdateRewardResponse, RewardUpdateRewardResponseBuilder> {
  _$RewardUpdateRewardResponse? _$v;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  RewardUpdateRewardRequestBuilder? _updatedReward;
  RewardUpdateRewardRequestBuilder get updatedReward =>
      _$this._updatedReward ??= new RewardUpdateRewardRequestBuilder();
  set updatedReward(RewardUpdateRewardRequestBuilder? updatedReward) =>
      _$this._updatedReward = updatedReward;

  RewardUpdateRewardResponseBuilder() {
    RewardUpdateRewardResponse._defaults(this);
  }

  RewardUpdateRewardResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _message = $v.message;
      _objectId = $v.objectId;
      _updatedReward = $v.updatedReward?.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardUpdateRewardResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardUpdateRewardResponse;
  }

  @override
  void update(void Function(RewardUpdateRewardResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardUpdateRewardResponse build() => _build();

  _$RewardUpdateRewardResponse _build() {
    _$RewardUpdateRewardResponse _$result;
    try {
      _$result = _$v ??
          new _$RewardUpdateRewardResponse._(
            message: message,
            objectId: objectId,
            updatedReward: _updatedReward?.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'updatedReward';
        _updatedReward?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'RewardUpdateRewardResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
