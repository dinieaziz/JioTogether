//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/json_object.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'common_block.g.dart';

/// CommonBlock
///
/// Properties:
/// * [key] - Key to compare (e.g. \"name\", \"createdAt\")
/// * [operation] - Operation to perform, list of operations include \"equal\" and \"contains\" (for strings); \"gte\", \"lte\", \"gt\", \"lt\" (for integers or time strings)
/// * [value] - Value to compare, can be string, int, or time string
@BuiltValue()
abstract class CommonBlock implements Built<CommonBlock, CommonBlockBuilder> {
  /// Key to compare (e.g. \"name\", \"createdAt\")
  @BuiltValueField(wireName: r'key')
  String get key;

  /// Operation to perform, list of operations include \"equal\" and \"contains\" (for strings); \"gte\", \"lte\", \"gt\", \"lt\" (for integers or time strings)
  @BuiltValueField(wireName: r'operation')
  String get operation;

  /// Value to compare, can be string, int, or time string
  @BuiltValueField(wireName: r'value')
  JsonObject get value;

  CommonBlock._();

  factory CommonBlock([void updates(CommonBlockBuilder b)]) = _$CommonBlock;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CommonBlockBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CommonBlock> get serializer => _$CommonBlockSerializer();
}

class _$CommonBlockSerializer implements PrimitiveSerializer<CommonBlock> {
  @override
  final Iterable<Type> types = const [CommonBlock, _$CommonBlock];

  @override
  final String wireName = r'CommonBlock';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CommonBlock object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'key';
    yield serializers.serialize(
      object.key,
      specifiedType: const FullType(String),
    );
    yield r'operation';
    yield serializers.serialize(
      object.operation,
      specifiedType: const FullType(String),
    );
    yield r'value';
    yield serializers.serialize(
      object.value,
      specifiedType: const FullType(JsonObject),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    CommonBlock object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CommonBlockBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'key':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.key = valueDes;
          break;
        case r'operation':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.operation = valueDes;
          break;
        case r'value':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(JsonObject),
          ) as JsonObject;
          result.value = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CommonBlock deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CommonBlockBuilder();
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

