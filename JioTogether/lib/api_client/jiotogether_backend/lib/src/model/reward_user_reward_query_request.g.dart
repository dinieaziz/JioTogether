// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_user_reward_query_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardUserRewardQueryRequest extends RewardUserRewardQueryRequest {
  @override
  final BuiltList<CommonBlock>? filterParams;
  @override
  final int? limit;
  @override
  final String? objectId;
  @override
  final int? page;

  factory _$RewardUserRewardQueryRequest(
          [void Function(RewardUserRewardQueryRequestBuilder)? updates]) =>
      (new RewardUserRewardQueryRequestBuilder()..update(updates))._build();

  _$RewardUserRewardQueryRequest._(
      {this.filterParams, this.limit, this.objectId, this.page})
      : super._();

  @override
  RewardUserRewardQueryRequest rebuild(
          void Function(RewardUserRewardQueryRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardUserRewardQueryRequestBuilder toBuilder() =>
      new RewardUserRewardQueryRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardUserRewardQueryRequest &&
        filterParams == other.filterParams &&
        limit == other.limit &&
        objectId == other.objectId &&
        page == other.page;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, filterParams.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardUserRewardQueryRequest')
          ..add('filterParams', filterParams)
          ..add('limit', limit)
          ..add('objectId', objectId)
          ..add('page', page))
        .toString();
  }
}

class RewardUserRewardQueryRequestBuilder
    implements
        Builder<RewardUserRewardQueryRequest,
            RewardUserRewardQueryRequestBuilder> {
  _$RewardUserRewardQueryRequest? _$v;

  ListBuilder<CommonBlock>? _filterParams;
  ListBuilder<CommonBlock> get filterParams =>
      _$this._filterParams ??= new ListBuilder<CommonBlock>();
  set filterParams(ListBuilder<CommonBlock>? filterParams) =>
      _$this._filterParams = filterParams;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  RewardUserRewardQueryRequestBuilder() {
    RewardUserRewardQueryRequest._defaults(this);
  }

  RewardUserRewardQueryRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _filterParams = $v.filterParams?.toBuilder();
      _limit = $v.limit;
      _objectId = $v.objectId;
      _page = $v.page;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardUserRewardQueryRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardUserRewardQueryRequest;
  }

  @override
  void update(void Function(RewardUserRewardQueryRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardUserRewardQueryRequest build() => _build();

  _$RewardUserRewardQueryRequest _build() {
    _$RewardUserRewardQueryRequest _$result;
    try {
      _$result = _$v ??
          new _$RewardUserRewardQueryRequest._(
            filterParams: _filterParams?.build(),
            limit: limit,
            objectId: objectId,
            page: page,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'filterParams';
        _filterParams?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'RewardUserRewardQueryRequest', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
