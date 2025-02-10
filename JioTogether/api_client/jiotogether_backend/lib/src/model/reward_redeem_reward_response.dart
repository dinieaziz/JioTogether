//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_user_reward.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_redeem_reward_response.g.dart';

/// RewardRedeemRewardResponse
///
/// Properties:
/// * [message] - Success message
/// * [object] - User reward object
/// * [objectId] - Mongo ObjectID of the user reward as string
@BuiltValue()
abstract class RewardRedeemRewardResponse implements Built<RewardRedeemRewardResponse, RewardRedeemRewardResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// User reward object
  @BuiltValueField(wireName: r'object')
  ModelsUserReward? get object;

  /// Mongo ObjectID of the user reward as string
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  RewardRedeemRewardResponse._();

  factory RewardRedeemRewardResponse([void updates(RewardRedeemRewardResponseBuilder b)]) = _$RewardRedeemRewardResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardRedeemRewardResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardRedeemRewardResponse> get serializer => _$RewardRedeemRewardResponseSerializer();
}

class _$RewardRedeemRewardResponseSerializer implements PrimitiveSerializer<RewardRedeemRewardResponse> {
  @override
  final Iterable<Type> types = const [RewardRedeemRewardResponse, _$RewardRedeemRewardResponse];

  @override
  final String wireName = r'RewardRedeemRewardResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardRedeemRewardResponse object, {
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
        specifiedType: const FullType(ModelsUserReward),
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
    RewardRedeemRewardResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardRedeemRewardResponseBuilder result,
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
            specifiedType: const FullType(ModelsUserReward),
          ) as ModelsUserReward;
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
  RewardRedeemRewardResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardRedeemRewardResponseBuilder();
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

