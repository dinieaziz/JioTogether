// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_update_activity_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityUpdateActivityRequest extends ActivityUpdateActivityRequest {
  @override
  final ModelsUpdateActivity activity;
  @override
  final String objectId;

  factory _$ActivityUpdateActivityRequest(
          [void Function(ActivityUpdateActivityRequestBuilder)? updates]) =>
      (new ActivityUpdateActivityRequestBuilder()..update(updates))._build();

  _$ActivityUpdateActivityRequest._(
      {required this.activity, required this.objectId})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        activity, r'ActivityUpdateActivityRequest', 'activity');
    BuiltValueNullFieldError.checkNotNull(
        objectId, r'ActivityUpdateActivityRequest', 'objectId');
  }

  @override
  ActivityUpdateActivityRequest rebuild(
          void Function(ActivityUpdateActivityRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityUpdateActivityRequestBuilder toBuilder() =>
      new ActivityUpdateActivityRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityUpdateActivityRequest &&
        activity == other.activity &&
        objectId == other.objectId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, activity.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ActivityUpdateActivityRequest')
          ..add('activity', activity)
          ..add('objectId', objectId))
        .toString();
  }
}

class ActivityUpdateActivityRequestBuilder
    implements
        Builder<ActivityUpdateActivityRequest,
            ActivityUpdateActivityRequestBuilder> {
  _$ActivityUpdateActivityRequest? _$v;

  ModelsUpdateActivityBuilder? _activity;
  ModelsUpdateActivityBuilder get activity =>
      _$this._activity ??= new ModelsUpdateActivityBuilder();
  set activity(ModelsUpdateActivityBuilder? activity) =>
      _$this._activity = activity;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  ActivityUpdateActivityRequestBuilder() {
    ActivityUpdateActivityRequest._defaults(this);
  }

  ActivityUpdateActivityRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _activity = $v.activity.toBuilder();
      _objectId = $v.objectId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ActivityUpdateActivityRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityUpdateActivityRequest;
  }

  @override
  void update(void Function(ActivityUpdateActivityRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityUpdateActivityRequest build() => _build();

  _$ActivityUpdateActivityRequest _build() {
    _$ActivityUpdateActivityRequest _$result;
    try {
      _$result = _$v ??
          new _$ActivityUpdateActivityRequest._(
            activity: activity.build(),
            objectId: BuiltValueNullFieldError.checkNotNull(
                objectId, r'ActivityUpdateActivityRequest', 'objectId'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'activity';
        activity.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'ActivityUpdateActivityRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
