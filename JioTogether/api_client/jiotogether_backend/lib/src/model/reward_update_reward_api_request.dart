//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/reward_update_reward_request.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_update_reward_api_request.g.dart';

/// RewardUpdateRewardApiRequest
///
/// Properties:
/// * [objectId] - Mongo ObjectID of reward as string
/// * [reward] - Reward object
@BuiltValue()
abstract class RewardUpdateRewardApiRequest implements Built<RewardUpdateRewardApiRequest, RewardUpdateRewardApiRequestBuilder> {
  /// Mongo ObjectID of reward as string
  @BuiltValueField(wireName: r'objectId')
  String get objectId;

  /// Reward object
  @BuiltValueField(wireName: r'reward')
  RewardUpdateRewardRequest get reward;

  RewardUpdateRewardApiRequest._();

  factory RewardUpdateRewardApiRequest([void updates(RewardUpdateRewardApiRequestBuilder b)]) = _$RewardUpdateRewardApiRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardUpdateRewardApiRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardUpdateRewardApiRequest> get serializer => _$RewardUpdateRewardApiRequestSerializer();
}

class _$RewardUpdateRewardApiRequestSerializer implements PrimitiveSerializer<RewardUpdateRewardApiRequest> {
  @override
  final Iterable<Type> types = const [RewardUpdateRewardApiRequest, _$RewardUpdateRewardApiRequest];

  @override
  final String wireName = r'RewardUpdateRewardApiRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardUpdateRewardApiRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'objectId';
    yield serializers.serialize(
      object.objectId,
      specifiedType: const FullType(String),
    );
    yield r'reward';
    yield serializers.serialize(
      object.reward,
      specifiedType: const FullType(RewardUpdateRewardRequest),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardUpdateRewardApiRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardUpdateRewardApiRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'reward':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(RewardUpdateRewardRequest),
          ) as RewardUpdateRewardRequest;
          result.reward.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardUpdateRewardApiRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardUpdateRewardApiRequestBuilder();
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

