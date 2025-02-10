// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_query_activity_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ActivityQueryActivityResponse extends ActivityQueryActivityResponse {
  @override
  final BuiltList<ModelsActivity>? data;
  @override
  final int? limit;
  @override
  final int? page;
  @override
  final int? totalPages;
  @override
  final int? totalRows;

  factory _$ActivityQueryActivityResponse(
          [void Function(ActivityQueryActivityResponseBuilder)? updates]) =>
      (new ActivityQueryActivityResponseBuilder()..update(updates))._build();

  _$ActivityQueryActivityResponse._(
      {this.data, this.limit, this.page, this.totalPages, this.totalRows})
      : super._();

  @override
  ActivityQueryActivityResponse rebuild(
          void Function(ActivityQueryActivityResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ActivityQueryActivityResponseBuilder toBuilder() =>
      new ActivityQueryActivityResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ActivityQueryActivityResponse &&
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
    return (newBuiltValueToStringHelper(r'ActivityQueryActivityResponse')
          ..add('data', data)
          ..add('limit', limit)
          ..add('page', page)
          ..add('totalPages', totalPages)
          ..add('totalRows', totalRows))
        .toString();
  }
}

class ActivityQueryActivityResponseBuilder
    implements
        Builder<ActivityQueryActivityResponse,
            ActivityQueryActivityResponseBuilder> {
  _$ActivityQueryActivityResponse? _$v;

  ListBuilder<ModelsActivity>? _data;
  ListBuilder<ModelsActivity> get data =>
      _$this._data ??= new ListBuilder<ModelsActivity>();
  set data(ListBuilder<ModelsActivity>? data) => _$this._data = data;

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

  ActivityQueryActivityResponseBuilder() {
    ActivityQueryActivityResponse._defaults(this);
  }

  ActivityQueryActivityResponseBuilder get _$this {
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
  void replace(ActivityQueryActivityResponse other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ActivityQueryActivityResponse;
  }

  @override
  void update(void Function(ActivityQueryActivityResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ActivityQueryActivityResponse build() => _build();

  _$ActivityQueryActivityResponse _build() {
    _$ActivityQueryActivityResponse _$result;
    try {
      _$result = _$v ??
          new _$ActivityQueryActivityResponse._(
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
            r'ActivityQueryActivityResponse', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
