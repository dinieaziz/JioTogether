//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/reward_update_reward_request.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_update_reward_response.g.dart';

/// RewardUpdateRewardResponse
///
/// Properties:
/// * [message] - Success message
/// * [objectId] - Mongo ObjectID of reward as string
/// * [updatedReward] - Updated reward object
@BuiltValue()
abstract class RewardUpdateRewardResponse implements Built<RewardUpdateRewardResponse, RewardUpdateRewardResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// Mongo ObjectID of reward as string
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// Updated reward object
  @BuiltValueField(wireName: r'updatedReward')
  RewardUpdateRewardRequest? get updatedReward;

  RewardUpdateRewardResponse._();

  factory RewardUpdateRewardResponse([void updates(RewardUpdateRewardResponseBuilder b)]) = _$RewardUpdateRewardResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardUpdateRewardResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardUpdateRewardResponse> get serializer => _$RewardUpdateRewardResponseSerializer();
}

class _$RewardUpdateRewardResponseSerializer implements PrimitiveSerializer<RewardUpdateRewardResponse> {
  @override
  final Iterable<Type> types = const [RewardUpdateRewardResponse, _$RewardUpdateRewardResponse];

  @override
  final String wireName = r'RewardUpdateRewardResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardUpdateRewardResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
      );
    }
    if (object.objectId != null) {
      yield r'objectId';
      yield serializers.serialize(
        object.objectId,
        specifiedType: const FullType(String),
      );
    }
    if (object.updatedReward != null) {
      yield r'updatedReward';
      yield serializers.serialize(
        object.updatedReward,
        specifiedType: const FullType(RewardUpdateRewardRequest),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardUpdateRewardResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardUpdateRewardResponseBuilder result,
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
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'updatedReward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RewardUpdateRewardRequest),
          ) as RewardUpdateRewardRequest;
          result.updatedReward.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardUpdateRewardResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardUpdateRewardResponseBuilder();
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

