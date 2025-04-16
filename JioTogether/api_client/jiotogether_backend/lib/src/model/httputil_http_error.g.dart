// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'httputil_http_error.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$HttputilHTTPError extends HttputilHTTPError {
  @override
  final int? code;
  @override
  final String? message;

  factory _$HttputilHTTPError(
          [void Function(HttputilHTTPErrorBuilder)? updates]) =>
      (new HttputilHTTPErrorBuilder()..update(updates))._build();

  _$HttputilHTTPError._({this.code, this.message}) : super._();

  @override
  HttputilHTTPError rebuild(void Function(HttputilHTTPErrorBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  HttputilHTTPErrorBuilder toBuilder() =>
      new HttputilHTTPErrorBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is HttputilHTTPError &&
        code == other.code &&
        message == other.message;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, message.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'HttputilHTTPError')
          ..add('code', code)
          ..add('message', message))
        .toString();
  }
}

class HttputilHTTPErrorBuilder
    implements Builder<HttputilHTTPError, HttputilHTTPErrorBuilder> {
  _$HttputilHTTPError? _$v;

  int? _code;
  int? get code => _$this._code;
  set code(int? code) => _$this._code = code;

  String? _message;
  String? get message => _$this._message;
  set message(String? message) => _$this._message = message;

  HttputilHTTPErrorBuilder() {
    HttputilHTTPError._defaults(this);
  }

  HttputilHTTPErrorBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _message = $v.message;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(HttputilHTTPError other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$HttputilHTTPError;
  }

  @override
  void update(void Function(HttputilHTTPErrorBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  HttputilHTTPError build() => _build();

  _$HttputilHTTPError _build() {
    final _$result = _$v ??
        new _$HttputilHTTPError._(
          code: code,
          message: message,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
