// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_user_activity.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsUserActivity extends ModelsUserActivity {
  @override
  final String activityId;
  @override
  final String? createdAt;
  @override
  final String? objectId;
  @override
  final int rating;
  @override
  final int status;
  @override
  final String? updatedAt;
  @override
  final String userId;

  factory _$ModelsUserActivity(
          [void Function(ModelsUserActivityBuilder)? updates]) =>
      (new ModelsUserActivityBuilder()..update(updates))._build();

  _$ModelsUserActivity._(
      {required this.activityId,
      this.createdAt,
      this.objectId,
      required this.rating,
      required this.status,
      this.updatedAt,
      required this.userId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        activityId, r'ModelsUserActivity', 'activityId');
    BuiltValueNullFieldError.checkNotNull(
        rating, r'ModelsUserActivity', 'rating');
    BuiltValueNullFieldError.checkNotNull(
        status, r'ModelsUserActivity', 'status');
    BuiltValueNullFieldError.checkNotNull(
        userId, r'ModelsUserActivity', 'userId');
  }

  @override
  ModelsUserActivity rebuild(
          void Function(ModelsUserActivityBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsUserActivityBuilder toBuilder() =>
      new ModelsUserActivityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsUserActivity &&
        activityId == other.activityId &&
        createdAt == other.createdAt &&
        objectId == other.objectId &&
        rating == other.rating &&
        status == other.status &&
        updatedAt == other.updatedAt &&
        userId == other.userId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, activityId.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, rating.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ModelsUserActivity')
          ..add('activityId', activityId)
          ..add('createdAt', createdAt)
          ..add('objectId', objectId)
          ..add('rating', rating)
          ..add('status', status)
          ..add('updatedAt', updatedAt)
          ..add('userId', userId))
        .toString();
  }
}

class ModelsUserActivityBuilder
    implements Builder<ModelsUserActivity, ModelsUserActivityBuilder> {
  _$ModelsUserActivity? _$v;

  String? _activityId;
  String? get activityId => _$this._activityId;
  set activityId(String? activityId) => _$this._activityId = activityId;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  int? _rating;
  int? get rating => _$this._rating;
  set rating(int? rating) => _$this._rating = rating;

  int? _status;
  int? get status => _$this._status;
  set status(int? status) => _$this._status = status;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  ModelsUserActivityBuilder() {
    ModelsUserActivity._defaults(this);
  }

  ModelsUserActivityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _activityId = $v.activityId;
      _createdAt = $v.createdAt;
      _objectId = $v.objectId;
      _rating = $v.rating;
      _status = $v.status;
      _updatedAt = $v.updatedAt;
      _userId = $v.userId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelsUserActivity other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsUserActivity;
  }

  @override
  void update(void Function(ModelsUserActivityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsUserActivity build() => _build();

  _$ModelsUserActivity _build() {
    final _$result = _$v ??
        new _$ModelsUserActivity._(
          activityId: BuiltValueNullFieldError.checkNotNull(
              activityId, r'ModelsUserActivity', 'activityId'),
          createdAt: createdAt,
          objectId: objectId,
          rating: BuiltValueNullFieldError.checkNotNull(
              rating, r'ModelsUserActivity', 'rating'),
          status: BuiltValueNullFieldError.checkNotNull(
              status, r'ModelsUserActivity', 'status'),
          updatedAt: updatedAt,
          userId: BuiltValueNullFieldError.checkNotNull(
              userId, r'ModelsUserActivity', 'userId'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
