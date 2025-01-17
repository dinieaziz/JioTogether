// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_single_user_reward_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardSingleUserRewardRequest extends RewardSingleUserRewardRequest {
  @override
  final String userRewardId;

  factory _$RewardSingleUserRewardRequest(
          [void Function(RewardSingleUserRewardRequestBuilder)? updates]) =>
      (new RewardSingleUserRewardRequestBuilder()..update(updates))._build();

  _$RewardSingleUserRewardRequest._({required this.userRewardId}) : super._() {
    BuiltValueNullFieldError.checkNotNull(
        userRewardId, r'RewardSingleUserRewardRequest', 'userRewardId');
  }

  @override
  RewardSingleUserRewardRequest rebuild(
          void Function(RewardSingleUserRewardRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardSingleUserRewardRequestBuilder toBuilder() =>
      new RewardSingleUserRewardRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardSingleUserRewardRequest &&
        userRewardId == other.userRewardId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, userRewardId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardSingleUserRewardRequest')
          ..add('userRewardId', userRewardId))
        .toString();
  }
}

class RewardSingleUserRewardRequestBuilder
    implements
        Builder<RewardSingleUserRewardRequest,
            RewardSingleUserRewardRequestBuilder> {
  _$RewardSingleUserRewardRequest? _$v;

  String? _userRewardId;
  String? get userRewardId => _$this._userRewardId;
  set userRewardId(String? userRewardId) => _$this._userRewardId = userRewardId;

  RewardSingleUserRewardRequestBuilder() {
    RewardSingleUserRewardRequest._defaults(this);
  }

  RewardSingleUserRewardRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _userRewardId = $v.userRewardId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardSingleUserRewardRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardSingleUserRewardRequest;
  }

  @override
  void update(void Function(RewardSingleUserRewardRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardSingleUserRewardRequest build() => _build();

  _$RewardSingleUserRewardRequest _build() {
    final _$result = _$v ??
        new _$RewardSingleUserRewardRequest._(
          userRewardId: BuiltValueNullFieldError.checkNotNull(
              userRewardId, r'RewardSingleUserRewardRequest', 'userRewardId'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
