// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reward_update_reward_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RewardUpdateRewardRequest extends RewardUpdateRewardRequest {
  @override
  final int availableQuantity;
  @override
  final String description;
  @override
  final String name;
  @override
  final String points;
  @override
  final int quantity;
  @override
  final String? updatedAt;

  factory _$RewardUpdateRewardRequest(
          [void Function(RewardUpdateRewardRequestBuilder)? updates]) =>
      (new RewardUpdateRewardRequestBuilder()..update(updates))._build();

  _$RewardUpdateRewardRequest._(
      {required this.availableQuantity,
      required this.description,
      required this.name,
      required this.points,
      required this.quantity,
      this.updatedAt})
      : super._() {
    BuiltValueNullFieldError.checkNotNull(
        availableQuantity, r'RewardUpdateRewardRequest', 'availableQuantity');
    BuiltValueNullFieldError.checkNotNull(
        description, r'RewardUpdateRewardRequest', 'description');
    BuiltValueNullFieldError.checkNotNull(
        name, r'RewardUpdateRewardRequest', 'name');
    BuiltValueNullFieldError.checkNotNull(
        points, r'RewardUpdateRewardRequest', 'points');
    BuiltValueNullFieldError.checkNotNull(
        quantity, r'RewardUpdateRewardRequest', 'quantity');
  }

  @override
  RewardUpdateRewardRequest rebuild(
          void Function(RewardUpdateRewardRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RewardUpdateRewardRequestBuilder toBuilder() =>
      new RewardUpdateRewardRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RewardUpdateRewardRequest &&
        availableQuantity == other.availableQuantity &&
        description == other.description &&
        name == other.name &&
        points == other.points &&
        quantity == other.quantity &&
        updatedAt == other.updatedAt;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, availableQuantity.hashCode);
    _$hash = $jc(_$hash, description.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, points.hashCode);
    _$hash = $jc(_$hash, quantity.hashCode);
    _$hash = $jc(_$hash, updatedAt.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RewardUpdateRewardRequest')
          ..add('availableQuantity', availableQuantity)
          ..add('description', description)
          ..add('name', name)
          ..add('points', points)
          ..add('quantity', quantity)
          ..add('updatedAt', updatedAt))
        .toString();
  }
}

class RewardUpdateRewardRequestBuilder
    implements
        Builder<RewardUpdateRewardRequest, RewardUpdateRewardRequestBuilder> {
  _$RewardUpdateRewardRequest? _$v;

  int? _availableQuantity;
  int? get availableQuantity => _$this._availableQuantity;
  set availableQuantity(int? availableQuantity) =>
      _$this._availableQuantity = availableQuantity;

  String? _description;
  String? get description => _$this._description;
  set description(String? description) => _$this._description = description;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _points;
  String? get points => _$this._points;
  set points(String? points) => _$this._points = points;

  int? _quantity;
  int? get quantity => _$this._quantity;
  set quantity(int? quantity) => _$this._quantity = quantity;

  String? _updatedAt;
  String? get updatedAt => _$this._updatedAt;
  set updatedAt(String? updatedAt) => _$this._updatedAt = updatedAt;

  RewardUpdateRewardRequestBuilder() {
    RewardUpdateRewardRequest._defaults(this);
  }

  RewardUpdateRewardRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _availableQuantity = $v.availableQuantity;
      _description = $v.description;
      _name = $v.name;
      _points = $v.points;
      _quantity = $v.quantity;
      _updatedAt = $v.updatedAt;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RewardUpdateRewardRequest other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other as _$RewardUpdateRewardRequest;
  }

  @override
  void update(void Function(RewardUpdateRewardRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RewardUpdateRewardRequest build() => _build();

  _$RewardUpdateRewardRequest _build() {
    final _$result = _$v ??
        new _$RewardUpdateRewardRequest._(
          availableQuantity: BuiltValueNullFieldError.checkNotNull(
              availableQuantity,
              r'RewardUpdateRewardRequest',
              'availableQuantity'),
          description: BuiltValueNullFieldError.checkNotNull(
              description, r'RewardUpdateRewardRequest', 'description'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'RewardUpdateRewardRequest', 'name'),
          points: BuiltValueNullFieldError.checkNotNull(
              points, r'RewardUpdateRewardRequest', 'points'),
          quantity: BuiltValueNullFieldError.checkNotNull(
              quantity, r'RewardUpdateRewardRequest', 'quantity'),
          updatedAt: updatedAt,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
