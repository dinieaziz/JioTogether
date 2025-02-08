// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_update_user_activity.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsUpdateUserActivity extends ModelsUpdateUserActivity {
  @override
  final String? activityId;
  @override
  final String? objectId;
  @override
  final int? rating;
  @override
  final int? status;
  @override
  final String? updatedAt;
  @override
  final String? userId;

  factory _$ModelsUpdateUserActivity(
          [void Function(ModelsUpdateUserActivityBuilder)? updates]) =>
      (new ModelsUpdateUserActivityBuilder()..update(updates))._build();

  _$ModelsUpdateUserActivity._(
      {this.activityId,
      this.objectId,
      this.rating,
      this.status,
      this.updatedAt,
      this.userId})
      : super._();

  @override
  ModelsUpdateUserActivity rebuild(
          void Function(ModelsUpdateUserActivityBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsUpdateUserActivityBuilder toBuilder() =>
      new ModelsUpdateUserActivityBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsUpdateUserActivity &&
        activityId == other.activityId &&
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
    return (newBuiltValueToStringHelper(r'ModelsUpdateUserActivity')
          ..add('activityId', activityId)
          ..add('objectId', objectId)
          ..add('rating', rating)
          ..add('status', status)
          ..add('updatedAt', updatedAt)
          ..add('userId', userId))
        .toString();
  }
}

class ModelsUpdateUserActivityBuilder
    implements
        Builder<ModelsUpdateUserActivity, ModelsUpdateUserActivityBuilder> {
  _$ModelsUpdateUserActivity? _$v;

  String? _activityId;
  String? get activityId => _$this._activityId;
  set activityId(String? activityId) => _$this._activityId = activityId;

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

  ModelsUpdateUserActivityBuilder() {
    ModelsUpdateUserActivity._defaults(this);
  }

  ModelsUpdateUserActivityBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _activityId = $v.activityId;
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
  void replace(ModelsUpdateUserActivity other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsUpdateUserActivity;
  }

  @override
  void update(void Function(ModelsUpdateUserActivityBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsUpdateUserActivity build() => _build();

  _$ModelsUpdateUserActivity _build() {
    final _$result = _$v ??
        new _$ModelsUpdateUserActivity._(
          activityId: activityId,
          objectId: objectId,
          rating: rating,
          status: status,
          updatedAt: updatedAt,
          userId: userId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
