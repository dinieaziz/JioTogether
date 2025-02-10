// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_user_reward.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsUserReward extends ModelsUserReward {
  @override
  final String? createdAt;
  @override
  final String? objectId;
  @override
  final String points;
  @override
  final String remarks;
  @override
  final String? rewardId;
  @override
  final String status;
  @override
  final String? updatedAt;
  @override
  final String userId;

  factory _$ModelsUserReward(
          [void Function(ModelsUserRewardBuilder)? updates]) =>
      (new ModelsUserRewardBuilder()..update(updates))._build();

  _$ModelsUserReward._(
      {this.createdAt,
      this.objectId,
      required this.points,
      required this.remarks,
      this.rewardId,
      required this.status,
      this.updatedAt,
      required this.userId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        points, r'ModelsUserReward', 'points');
    BuiltValueNullFieldError.checkNotNull(
        remarks, r'ModelsUserReward', 'remarks');
    BuiltValueNullFieldError.checkNotNull(
        status, r'ModelsUserReward', 'status');
    BuiltValueNullFieldError.checkNotNull(
        userId, r'ModelsUserReward', 'userId');
  }

  @override
  ModelsUserReward rebuild(void Function(ModelsUserRewardBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsUserRewardBuilder toBuilder() =>
      new ModelsUserRewardBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsUserReward &&
        createdAt == other.createdAt &&
        objectId == other.objectId &&
        points == other.points &&
        remarks == other.remarks &&
        rewardId == other.rewardId &&
        status == other.status &&
        updatedAt == other.updatedAt &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, remarks.hashCode);
    _$hash = $jc(_$hash, rewardId.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ModelsUserReward')
          ..add('createdAt', createdAt)
          ..add('objectId', objectId)
          ..add('points', points)
          ..add('remarks', remarks)
          ..add('rewardId', rewardId)
          ..add('status', status)
          ..add('updatedAt', updatedAt)
          ..add('userId', userId))
        .toString();
  }
}

class ModelsUserRewardBuilder
    implements Builder<ModelsUserReward, ModelsUserRewardBuilder> {
  _$ModelsUserReward? _$v;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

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

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  ModelsUserRewardBuilder() {
    ModelsUserReward._defaults(this);
  }

  ModelsUserRewardBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _createdAt = $v.createdAt;
      _objectId = $v.objectId;
      _points = $v.points;
      _remarks = $v.remarks;
      _rewardId = $v.rewardId;
      _status = $v.status;
      _updatedAt = $v.updatedAt;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelsUserReward other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsUserReward;
  }

  @override
  void update(void Function(ModelsUserRewardBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsUserReward build() => _build();

  _$ModelsUserReward _build() {
    final _$result = _$v ??
        new _$ModelsUserReward._(
          createdAt: createdAt,
          objectId: objectId,
          points: BuiltValueNullFieldError.checkNotNull(
              points, r'ModelsUserReward', 'points'),
          remarks: BuiltValueNullFieldError.checkNotNull(
              remarks, r'ModelsUserReward', 'remarks'),
          rewardId: rewardId,
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'ModelsUserReward', 'status'),
          updatedAt: updatedAt,
          userId: BuiltValueNullFieldError.checkNotNull(
              userId, r'ModelsUserReward', 'userId'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
