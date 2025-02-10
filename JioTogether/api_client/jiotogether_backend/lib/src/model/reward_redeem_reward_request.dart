//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_redeem_reward_request.g.dart';

/// RewardRedeemRewardRequest
///
/// Properties:
/// * [points] - Points to redeem, format of string should include either minus or plus sign (e.g. \"-10\" or \"+10\")
/// * [remarks] - Remarks of user reward in json string
/// * [rewardId] - Reward ID if redeeming a reward
/// * [status] - Status of user reward, either \"PENDING\" or \"CLAIMED\"
/// * [userId] - User ID
@BuiltValue()
abstract class RewardRedeemRewardRequest implements Built<RewardRedeemRewardRequest, RewardRedeemRewardRequestBuilder> {
  /// Points to redeem, format of string should include either minus or plus sign (e.g. \"-10\" or \"+10\")
  @BuiltValueField(wireName: r'points')
  String get points;

  /// Remarks of user reward in json string
  @BuiltValueField(wireName: r'remarks')
  String get remarks;

  /// Reward ID if redeeming a reward
  @BuiltValueField(wireName: r'rewardId')
  String? get rewardId;

  /// Status of user reward, either \"PENDING\" or \"CLAIMED\"
  @BuiltValueField(wireName: r'status')
  String get status;

  /// User ID
  @BuiltValueField(wireName: r'userId')
  String get userId;

  RewardRedeemRewardRequest._();

  factory RewardRedeemRewardRequest([void updates(RewardRedeemRewardRequestBuilder b)]) = _$RewardRedeemRewardRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardRedeemRewardRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardRedeemRewardRequest> get serializer => _$RewardRedeemRewardRequestSerializer();
}

class _$RewardRedeemRewardRequestSerializer implements PrimitiveSerializer<RewardRedeemRewardRequest> {
  @override
  final Iterable<Type> types = const [RewardRedeemRewardRequest, _$RewardRedeemRewardRequest];

  @override
  final String wireName = r'RewardRedeemRewardRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardRedeemRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'points';
    yield serializers.serialize(
      object.points,
      specifiedType: const FullType(String),
    );
    yield r'remarks';
    yield serializers.serialize(
      object.remarks,
      specifiedType: const FullType(String),
    );
    if (object.rewardId != null) {
      yield r'rewardId';
      yield serializers.serialize(
        object.rewardId,
        specifiedType: const FullType(String),
      );
    }
    yield r'status';
    yield serializers.serialize(
      object.status,
      specifiedType: const FullType(String),
    );
    yield r'userId';
    yield serializers.serialize(
      object.userId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardRedeemRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardRedeemRewardRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'points':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.points = valueDes;
          break;
        case r'remarks':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.remarks = valueDes;
          break;
        case r'rewardId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.rewardId = valueDes;
          break;
        case r'status':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.status = valueDes;
          break;
        case r'userId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.userId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardRedeemRewardRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardRedeemRewardRequestBuilder();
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

