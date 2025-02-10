// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_redeem_reward_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardRedeemRewardRequest extends RewardRedeemRewardRequest {
  @override
  final String points;
  @override
  final String remarks;
  @override
  final String? rewardId;
  @override
  final String status;
  @override
  final String userId;

  factory _$RewardRedeemRewardRequest(
          [void Function(RewardRedeemRewardRequestBuilder)? updates]) =>
      (new RewardRedeemRewardRequestBuilder()..update(updates))._build();

  _$RewardRedeemRewardRequest._(
      {required this.points,
      required this.remarks,
      this.rewardId,
      required this.status,
      required this.userId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        points, r'RewardRedeemRewardRequest', 'points');
    BuiltValueNullFieldError.checkNotNull(
        remarks, r'RewardRedeemRewardRequest', 'remarks');
    BuiltValueNullFieldError.checkNotNull(
        status, r'RewardRedeemRewardRequest', 'status');
    BuiltValueNullFieldError.checkNotNull(
        userId, r'RewardRedeemRewardRequest', 'userId');
  }

  @override
  RewardRedeemRewardRequest rebuild(
          void Function(RewardRedeemRewardRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardRedeemRewardRequestBuilder toBuilder() =>
      new RewardRedeemRewardRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardRedeemRewardRequest &&
        points == other.points &&
        remarks == other.remarks &&
        rewardId == other.rewardId &&
        status == other.status &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, remarks.hashCode);
    _$hash = $jc(_$hash, rewardId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardRedeemRewardRequest')
          ..add('points', points)
          ..add('remarks', remarks)
          ..add('rewardId', rewardId)
          ..add('status', status)
          ..add('userId', userId))
        .toString();
  }
}

class RewardRedeemRewardRequestBuilder
    implements
        Builder<RewardRedeemRewardRequest, RewardRedeemRewardRequestBuilder> {
  _$RewardRedeemRewardRequest? _$v;

  String? _points;
  String? get points => _$this._points;
  set points(String? points) => _$this._points = points;

  String? _remarks;
  String? get remarks => _$this._remarks;
  set remarks(String? remarks) => _$this._remarks = remarks;

  String? _rewardId;
  String? get rewardId => _$this._rewardId;
  set rewardId(String? rewardId) => _$this._rewardId = rewardId;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  RewardRedeemRewardRequestBuilder() {
    RewardRedeemRewardRequest._defaults(this);
  }

  RewardRedeemRewardRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _points = $v.points;
      _remarks = $v.remarks;
      _rewardId = $v.rewardId;
      _status = $v.status;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardRedeemRewardRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardRedeemRewardRequest;
  }

  @override
  void update(void Function(RewardRedeemRewardRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardRedeemRewardRequest build() => _build();

  _$RewardRedeemRewardRequest _build() {
    final _$result = _$v ??
        new _$RewardRedeemRewardRequest._(
          points: BuiltValueNullFieldError.checkNotNull(
              points, r'RewardRedeemRewardRequest', 'points'),
          remarks: BuiltValueNullFieldError.checkNotNull(
              remarks, r'RewardRedeemRewardRequest', 'remarks'),
          rewardId: rewardId,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'RewardRedeemRewardRequest', 'status'),
          userId: BuiltValueNullFieldError.checkNotNull(
              userId, r'RewardRedeemRewardRequest', 'userId'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
