// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'common_block.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CommonBlock extends CommonBlock {
  @override
  final String key;
  @override
  final String operation;
  @override
  final JsonObject value;

  factory _$CommonBlock([void Function(CommonBlockBuilder)? updates]) =>
      (new CommonBlockBuilder()..update(updates))._build();

  _$CommonBlock._(
      {required this.key, required this.operation, required this.value})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(key, r'CommonBlock', 'key');
    BuiltValueNullFieldError.checkNotNull(
        operation, r'CommonBlock', 'operation');
    BuiltValueNullFieldError.checkNotNull(value, r'CommonBlock', 'value');
  }

  @override
  CommonBlock rebuild(void Function(CommonBlockBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CommonBlockBuilder toBuilder() => new CommonBlockBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CommonBlock &&
        key == other.key &&
        operation == other.operation &&
        value == other.value;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, key.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, value.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CommonBlock')
          ..add('key', key)
          ..add('operation', operation)
          ..add('value', value))
        .toString();
  }
}

class CommonBlockBuilder implements Builder<CommonBlock, CommonBlockBuilder> {
  _$CommonBlock? _$v;

  String? _key;
  String? get key => _$this._key;
  set key(String? key) => _$this._key = key;

  String? _operation;
  String? get operation => _$this._operation;
  set operation(String? operation) => _$this._operation = operation;

  JsonObject? _value;
  JsonObject? get value => _$this._value;
  set value(JsonObject? value) => _$this._value = value;

  CommonBlockBuilder() {
    CommonBlock._defaults(this);
  }

  CommonBlockBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _key = $v.key;
      _operation = $v.operation;
      _value = $v.value;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CommonBlock other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$CommonBlock;
  }

  @override
  void update(void Function(CommonBlockBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CommonBlock build() => _build();

  _$CommonBlock _build() {
    final _$result = _$v ??
        new _$CommonBlock._(
          key:
              BuiltValueNullFieldError.checkNotNull(key, r'CommonBlock', 'key'),
          operation: BuiltValueNullFieldError.checkNotNull(
              operation, r'CommonBlock', 'operation'),
          value: BuiltValueNullFieldError.checkNotNull(
              value, r'CommonBlock', 'value'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
