//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'models_reward.g.dart';

/// ModelsReward
///
/// Properties:
/// * [availableQuantity] - Available quantity of reward, must be less than or equal to quantity
/// * [createdAt] - Created at time
/// * [description] - Description of reward
/// * [name] - Name of reward
/// * [objectId] 
/// * [points] - Negative points in string to be deducted
/// * [quantity] - Total quantity of reward
/// * [updatedAt] - Updated at time
@BuiltValue()
abstract class ModelsReward implements Built<ModelsReward, ModelsRewardBuilder> {
  /// Available quantity of reward, must be less than or equal to quantity
  @BuiltValueField(wireName: r'availableQuantity')
  int? get availableQuantity;

  /// Created at time
  @BuiltValueField(wireName: r'createdAt')
  String? get createdAt;

  /// Description of reward
  @BuiltValueField(wireName: r'description')
  String get description;

  /// Name of reward
  @BuiltValueField(wireName: r'name')
  String get name;

  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// Negative points in string to be deducted
  @BuiltValueField(wireName: r'points')
  String get points;

  /// Total quantity of reward
  @BuiltValueField(wireName: r'quantity')
  int get quantity;

  /// Updated at time
  @BuiltValueField(wireName: r'updatedAt')
  String? get updatedAt;

  ModelsReward._();

  factory ModelsReward([void updates(ModelsRewardBuilder b)]) = _$ModelsReward;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ModelsRewardBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ModelsReward> get serializer => _$ModelsRewardSerializer();
}

class _$ModelsRewardSerializer implements PrimitiveSerializer<ModelsReward> {
  @override
  final Iterable<Type> types = const [ModelsReward, _$ModelsReward];

  @override
  final String wireName = r'ModelsReward';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ModelsReward object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.availableQuantity != null) {
      yield r'availableQuantity';
      yield serializers.serialize(
        object.availableQuantity,
        specifiedType: const FullType(int),
      );
    }
    if (object.createdAt != null) {
      yield r'createdAt';
      yield serializers.serialize(
        object.createdAt,
        specifiedType: const FullType(String),
      );
    }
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
    if (object.objectId != null) {
      yield r'objectId';
      yield serializers.serialize(
        object.objectId,
        specifiedType: const FullType(String),
      );
    }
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
    ModelsReward object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ModelsRewardBuilder result,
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
        case r'createdAt':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.createdAt = valueDes;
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
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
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
  ModelsReward deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ModelsRewardBuilder();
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

