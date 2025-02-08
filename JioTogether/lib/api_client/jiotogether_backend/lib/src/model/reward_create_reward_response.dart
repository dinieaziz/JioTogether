//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_reward.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_create_reward_response.g.dart';

/// RewardCreateRewardResponse
///
/// Properties:
/// * [message] - Success message
/// * [object] - Reward object
/// * [objectId] - Mongo ObjectID of the reward as string
@BuiltValue()
abstract class RewardCreateRewardResponse implements Built<RewardCreateRewardResponse, RewardCreateRewardResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// Reward object
  @BuiltValueField(wireName: r'object')
  ModelsReward? get object;

  /// Mongo ObjectID of the reward as string
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  RewardCreateRewardResponse._();

  factory RewardCreateRewardResponse([void updates(RewardCreateRewardResponseBuilder b)]) = _$RewardCreateRewardResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardCreateRewardResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardCreateRewardResponse> get serializer => _$RewardCreateRewardResponseSerializer();
}

class _$RewardCreateRewardResponseSerializer implements PrimitiveSerializer<RewardCreateRewardResponse> {
  @override
  final Iterable<Type> types = const [RewardCreateRewardResponse, _$RewardCreateRewardResponse];

  @override
  final String wireName = r'RewardCreateRewardResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardCreateRewardResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
    if (object.object != null) {
      yield r'object';
      yield serializers.serialize(
        object.object,
        specifiedType: const FullType(ModelsReward),
      );
    }
    if (object.objectId != null) {
      yield r'objectId';
      yield serializers.serialize(
        object.objectId,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardCreateRewardResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardCreateRewardResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
          break;
        case r'object':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelsReward),
          ) as ModelsReward;
          result.object.replace(valueDes);
          break;
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardCreateRewardResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardCreateRewardResponseBuilder();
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

