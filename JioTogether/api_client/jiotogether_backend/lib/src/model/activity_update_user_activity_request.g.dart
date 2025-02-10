// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_update_user_activity_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityUpdateUserActivityRequest
    extends ActivityUpdateUserActivityRequest {
  @override
  final String objectId;
  @override
  final ModelsUpdateUserActivity userActivity;

  factory _$ActivityUpdateUserActivityRequest(
          [void Function(ActivityUpdateUserActivityRequestBuilder)? updates]) =>
      (new ActivityUpdateUserActivityRequestBuilder()..update(updates))
          ._build();

  _$ActivityUpdateUserActivityRequest._(
      {required this.objectId, required this.userActivity})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        objectId, r'ActivityUpdateUserActivityRequest', 'objectId');
    BuiltValueNullFieldError.checkNotNull(
        userActivity, r'ActivityUpdateUserActivityRequest', 'userActivity');
  }

  @override
  ActivityUpdateUserActivityRequest rebuild(
          void Function(ActivityUpdateUserActivityRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityUpdateUserActivityRequestBuilder toBuilder() =>
      new ActivityUpdateUserActivityRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityUpdateUserActivityRequest &&
        objectId == other.objectId &&
        userActivity == other.userActivity;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, userActivity.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActivityUpdateUserActivityRequest')
          ..add('objectId', objectId)
          ..add('userActivity', userActivity))
        .toString();
  }
}

class ActivityUpdateUserActivityRequestBuilder
    implements
        Builder<ActivityUpdateUserActivityRequest,
            ActivityUpdateUserActivityRequestBuilder> {
  _$ActivityUpdateUserActivityRequest? _$v;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ModelsUpdateUserActivityBuilder? _userActivity;
  ModelsUpdateUserActivityBuilder get userActivity =>
      _$this._userActivity ??= new ModelsUpdateUserActivityBuilder();
  set userActivity(ModelsUpdateUserActivityBuilder? userActivity) =>
      _$this._userActivity = userActivity;

  ActivityUpdateUserActivityRequestBuilder() {
    ActivityUpdateUserActivityRequest._defaults(this);
  }

  ActivityUpdateUserActivityRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _objectId = $v.objectId;
      _userActivity = $v.userActivity.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActivityUpdateUserActivityRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityUpdateUserActivityRequest;
  }

  @override
  void update(
      void Function(ActivityUpdateUserActivityRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityUpdateUserActivityRequest build() => _build();

  _$ActivityUpdateUserActivityRequest _build() {
    _$ActivityUpdateUserActivityRequest _$result;
    try {
      _$result = _$v ??
          new _$ActivityUpdateUserActivityRequest._(
            objectId: BuiltValueNullFieldError.checkNotNull(
                objectId, r'ActivityUpdateUserActivityRequest', 'objectId'),
            userActivity: userActivity.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'userActivity';
        userActivity.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ActivityUpdateUserActivityRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
