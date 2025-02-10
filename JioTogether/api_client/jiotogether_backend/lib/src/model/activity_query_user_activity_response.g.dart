// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_query_user_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityQueryUserActivityResponse
    extends ActivityQueryUserActivityResponse {
  @override
  final BuiltList<ModelsUserActivity>? data;
  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? totalPages;
  @override
  final int? totalRows;

  factory _$ActivityQueryUserActivityResponse(
          [void Function(ActivityQueryUserActivityResponseBuilder)? updates]) =>
      (new ActivityQueryUserActivityResponseBuilder()..update(updates))
          ._build();

  _$ActivityQueryUserActivityResponse._(
      {this.data, this.limit, this.page, this.totalPages, this.totalRows})
      : super._();

  @override
  ActivityQueryUserActivityResponse rebuild(
          void Function(ActivityQueryUserActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityQueryUserActivityResponseBuilder toBuilder() =>
      new ActivityQueryUserActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityQueryUserActivityResponse &&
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
    return (newBuiltValueToStringHelper(r'ActivityQueryUserActivityResponse')
          ..add('data', data)
          ..add('limit', limit)
          ..add('page', page)
          ..add('totalPages', totalPages)
          ..add('totalRows', totalRows))
        .toString();
  }
}

class ActivityQueryUserActivityResponseBuilder
    implements
        Builder<ActivityQueryUserActivityResponse,
            ActivityQueryUserActivityResponseBuilder> {
  _$ActivityQueryUserActivityResponse? _$v;

  ListBuilder<ModelsUserActivity>? _data;
  ListBuilder<ModelsUserActivity> get data =>
      _$this._data ??= new ListBuilder<ModelsUserActivity>();
  set data(ListBuilder<ModelsUserActivity>? data) => _$this._data = data;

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

  ActivityQueryUserActivityResponseBuilder() {
    ActivityQueryUserActivityResponse._defaults(this);
  }

  ActivityQueryUserActivityResponseBuilder get _$this {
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
  void replace(ActivityQueryUserActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityQueryUserActivityResponse;
  }

  @override
  void update(
      void Function(ActivityQueryUserActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityQueryUserActivityResponse build() => _build();

  _$ActivityQueryUserActivityResponse _build() {
    _$ActivityQueryUserActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityQueryUserActivityResponse._(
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
            r'ActivityQueryUserActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
