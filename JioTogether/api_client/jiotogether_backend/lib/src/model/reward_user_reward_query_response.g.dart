// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_user_reward_query_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardUserRewardQueryResponse extends RewardUserRewardQueryResponse {
  @override
  final BuiltList<ModelsUserReward>? data;
  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? totalPages;
  @override
  final int? totalRows;

  factory _$RewardUserRewardQueryResponse(
          [void Function(RewardUserRewardQueryResponseBuilder)? updates]) =>
      (new RewardUserRewardQueryResponseBuilder()..update(updates))._build();

  _$RewardUserRewardQueryResponse._(
      {this.data, this.limit, this.page, this.totalPages, this.totalRows})
      : super._();

  @override
  RewardUserRewardQueryResponse rebuild(
          void Function(RewardUserRewardQueryResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardUserRewardQueryResponseBuilder toBuilder() =>
      new RewardUserRewardQueryResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardUserRewardQueryResponse &&
        data == other.data &&
        limit == other.limit &&
        page == other.page &&
        totalPages == other.totalPages &&
        totalRows == other.totalRows;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, data.hashCode);
    _$hash = $jc(_$hash, limit.hashCode);
    _$hash = $jc(_$hash, page.hashCode);
    _$hash = $jc(_$hash, totalPages.hashCode);
    _$hash = $jc(_$hash, totalRows.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardUserRewardQueryResponse')
          ..add('data', data)
          ..add('limit', limit)
          ..add('page', page)
          ..add('totalPages', totalPages)
          ..add('totalRows', totalRows))
        .toString();
  }
}

class RewardUserRewardQueryResponseBuilder
    implements
        Builder<RewardUserRewardQueryResponse,
            RewardUserRewardQueryResponseBuilder> {
  _$RewardUserRewardQueryResponse? _$v;

  ListBuilder<ModelsUserReward>? _data;
  ListBuilder<ModelsUserReward> get data =>
      _$this._data ??= new ListBuilder<ModelsUserReward>();
  set data(ListBuilder<ModelsUserReward>? data) => _$this._data = data;

  int? _limit;
  int? get limit => _$this._limit;
  set limit(int? limit) => _$this._limit = limit;

  int? _page;
  int? get page => _$this._page;
  set page(int? page) => _$this._page = page;

  int? _totalPages;
  int? get totalPages => _$this._totalPages;
  set totalPages(int? totalPages) => _$this._totalPages = totalPages;

  int? _totalRows;
  int? get totalRows => _$this._totalRows;
  set totalRows(int? totalRows) => _$this._totalRows = totalRows;

  RewardUserRewardQueryResponseBuilder() {
    RewardUserRewardQueryResponse._defaults(this);
  }

  RewardUserRewardQueryResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _data = $v.data?.toBuilder();
      _limit = $v.limit;
      _page = $v.page;
      _totalPages = $v.totalPages;
      _totalRows = $v.totalRows;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardUserRewardQueryResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardUserRewardQueryResponse;
  }

  @override
  void update(void Function(RewardUserRewardQueryResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardUserRewardQueryResponse build() => _build();

  _$RewardUserRewardQueryResponse _build() {
    _$RewardUserRewardQueryResponse _$result;
    try {
      _$result = _$v ??
          new _$RewardUserRewardQueryResponse._(
            data: _data?.build(),
            limit: limit,
            page: page,
            totalPages: totalPages,
            totalRows: totalRows,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'data';
        _data?.build();
      } catch (e) {
        throw new BuiltValueNestedFieldError(
            r'RewardUserRewardQueryResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
