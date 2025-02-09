// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_update_reward_api_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardUpdateRewardApiRequest extends RewardUpdateRewardApiRequest {
  @override
  final String objectId;
  @override
  final RewardUpdateRewardRequest reward;

  factory _$RewardUpdateRewardApiRequest(
          [void Function(RewardUpdateRewardApiRequestBuilder)? updates]) =>
      (new RewardUpdateRewardApiRequestBuilder()..update(updates))._build();

  _$RewardUpdateRewardApiRequest._(
      {required this.objectId, required this.reward})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        objectId, r'RewardUpdateRewardApiRequest', 'objectId');
    BuiltValueNullFieldError.checkNotNull(
        reward, r'RewardUpdateRewardApiRequest', 'reward');
  }

  @override
  RewardUpdateRewardApiRequest rebuild(
          void Function(RewardUpdateRewardApiRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardUpdateRewardApiRequestBuilder toBuilder() =>
      new RewardUpdateRewardApiRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardUpdateRewardApiRequest &&
        objectId == other.objectId &&
        reward == other.reward;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, reward.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardUpdateRewardApiRequest')
          ..add('objectId', objectId)
          ..add('reward', reward))
        .toString();
  }
}

class RewardUpdateRewardApiRequestBuilder
    implements
        Builder<RewardUpdateRewardApiRequest,
            RewardUpdateRewardApiRequestBuilder> {
  _$RewardUpdateRewardApiRequest? _$v;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  RewardUpdateRewardRequestBuilder? _reward;
  RewardUpdateRewardRequestBuilder get reward =>
      _$this._reward ??= new RewardUpdateRewardRequestBuilder();
  set reward(RewardUpdateRewardRequestBuilder? reward) =>
      _$this._reward = reward;

  RewardUpdateRewardApiRequestBuilder() {
    RewardUpdateRewardApiRequest._defaults(this);
  }

  RewardUpdateRewardApiRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _objectId = $v.objectId;
      _reward = $v.reward.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardUpdateRewardApiRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardUpdateRewardApiRequest;
  }

  @override
  void update(void Function(RewardUpdateRewardApiRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardUpdateRewardApiRequest build() => _build();

  _$RewardUpdateRewardApiRequest _build() {
    _$RewardUpdateRewardApiRequest _$result;
    try {
      _$result = _$v ??
          new _$RewardUpdateRewardApiRequest._(
            objectId: BuiltValueNullFieldError.checkNotNull(
                objectId, r'RewardUpdateRewardApiRequest', 'objectId'),
            reward: reward.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'reward';
        reward.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'RewardUpdateRewardApiRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
