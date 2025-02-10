//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_update_reward_request.g.dart';

/// RewardUpdateRewardRequest
///
/// Properties:
/// * [availableQuantity] - Available quantity of reward, must be less than or equal to quantity
/// * [description] - Description of reward
/// * [name] - Name of reward
/// * [points] - Negative points in string to be deducted
/// * [quantity] - Total quantity of reward
/// * [updatedAt] 
@BuiltValue()
abstract class RewardUpdateRewardRequest implements Built<RewardUpdateRewardRequest, RewardUpdateRewardRequestBuilder> {
  /// Available quantity of reward, must be less than or equal to quantity
  @BuiltValueField(wireName: r'availableQuantity')
  int get availableQuantity;

  /// Description of reward
  @BuiltValueField(wireName: r'description')
  String get description;

  /// Name of reward
  @BuiltValueField(wireName: r'name')
  String get name;

  /// Negative points in string to be deducted
  @BuiltValueField(wireName: r'points')
  String get points;

  /// Total quantity of reward
  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  @BuiltValueField(wireName: r'updatedAt')
  String? get updatedAt;

  RewardUpdateRewardRequest._();

  factory RewardUpdateRewardRequest([void updates(RewardUpdateRewardRequestBuilder b)]) = _$RewardUpdateRewardRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardUpdateRewardRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardUpdateRewardRequest> get serializer => _$RewardUpdateRewardRequestSerializer();
}

class _$RewardUpdateRewardRequestSerializer implements PrimitiveSerializer<RewardUpdateRewardRequest> {
  @override
  final Iterable<Type> types = const [RewardUpdateRewardRequest, _$RewardUpdateRewardRequest];

  @override
  final String wireName = r'RewardUpdateRewardRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardUpdateRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'availableQuantity';
    yield serializers.serialize(
      object.availableQuantity,
      specifiedType: const FullType(int),
    );
    yield r'description';
    yield serializers.serialize(
      object.description,
      specifiedType: const FullType(String),
    );
    yield r'name';
    yield serializers.serialize(
      object.name,
      specifiedType: const FullType(String),
    );
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(String),
    );
    yield r'quantity';
    yield serializers.serialize(
      object.quantity,
      specifiedType: const FullType(int),
    );
    if (object.updatedAt != null) {
      yield r'updatedAt';
      yield serializers.serialize(
        object.updatedAt,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardUpdateRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardUpdateRewardRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'availableQuantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.availableQuantity = valueDes;
          break;
        case r'description':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.description = valueDes;
          break;
        case r'name':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.name = valueDes;
          break;
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.points = valueDes;
          break;
        case r'quantity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.quantity = valueDes;
          break;
        case r'updatedAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.updatedAt = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardUpdateRewardRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardUpdateRewardRequestBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

