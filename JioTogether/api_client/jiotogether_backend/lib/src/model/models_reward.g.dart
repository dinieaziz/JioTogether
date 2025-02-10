// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'models_reward.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ModelsReward extends ModelsReward {
  @override
  final int? availableQuantity;
  @override
  final String? createdAt;
  @override
  final String description;
  @override
  final String name;
  @override
  final String? objectId;
  @override
  final String points;
  @override
  final int quantity;
  @override
  final String? updatedAt;

  factory _$ModelsReward([void Function(ModelsRewardBuilder)? updates]) =>
      (new ModelsRewardBuilder()..update(updates))._build();

  _$ModelsReward._(
      {this.availableQuantity,
      this.createdAt,
      required this.description,
      required this.name,
      this.objectId,
      required this.points,
      required this.quantity,
      this.updatedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        description, r'ModelsReward', 'description');
    BuiltValueNullFieldError.checkNotNull(name, r'ModelsReward', 'name');
    BuiltValueNullFieldError.checkNotNull(points, r'ModelsReward', 'points');
    BuiltValueNullFieldError.checkNotNull(
        quantity, r'ModelsReward', 'quantity');
  }

  @override
  ModelsReward rebuild(void Function(ModelsRewardBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ModelsRewardBuilder toBuilder() => new ModelsRewardBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ModelsReward &&
        availableQuantity == other.availableQuantity &&
        createdAt == other.createdAt &&
        description == other.description &&
        name == other.name &&
        objectId == other.objectId &&
        points == other.points &&
        quantity == other.quantity &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availableQuantity.hashCode);
    _$hash = $jc(_$hash, createdAt.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, objectId.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ModelsReward')
          ..add('availableQuantity', availableQuantity)
          ..add('createdAt', createdAt)
          ..add('description', description)
          ..add('name', name)
          ..add('objectId', objectId)
          ..add('points', points)
          ..add('quantity', quantity)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class ModelsRewardBuilder
    implements Builder<ModelsReward, ModelsRewardBuilder> {
  _$ModelsReward? _$v;

  int? _availableQuantity;
  int? get availableQuantity => _$this._availableQuantity;
  set availableQuantity(int? availableQuantity) =>
      _$this._availableQuantity = availableQuantity;

  String? _createdAt;
  String? get createdAt => _$this._createdAt;
  set createdAt(String? createdAt) => _$this._createdAt = createdAt;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _objectId;
  String? get objectId => _$this._objectId;
  set objectId(String? objectId) => _$this._objectId = objectId;

  String? _points;
  String? get points => _$this._points;
  set points(String? points) => _$this._points = points;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  ModelsRewardBuilder() {
    ModelsReward._defaults(this);
  }

  ModelsRewardBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availableQuantity = $v.availableQuantity;
      _createdAt = $v.createdAt;
      _description = $v.description;
      _name = $v.name;
      _objectId = $v.objectId;
      _points = $v.points;
      _quantity = $v.quantity;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ModelsReward other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$ModelsReward;
  }

  @override
  void update(void Function(ModelsRewardBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ModelsReward build() => _build();

  _$ModelsReward _build() {
    final _$result = _$v ??
        new _$ModelsReward._(
          availableQuantity: availableQuantity,
          createdAt: createdAt,
          description: BuiltValueNullFieldError.checkNotNull(
              description, r'ModelsReward', 'description'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'ModelsReward', 'name'),
          objectId: objectId,
          points: BuiltValueNullFieldError.checkNotNull(
              points, r'ModelsReward', 'points'),
          quantity: BuiltValueNullFieldError.checkNotNull(
              quantity, r'ModelsReward', 'quantity'),
          updatedAt: updatedAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
