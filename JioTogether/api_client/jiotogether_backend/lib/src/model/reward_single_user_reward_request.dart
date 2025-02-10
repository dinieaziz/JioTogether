//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_single_user_reward_request.g.dart';

/// RewardSingleUserRewardRequest
///
/// Properties:
/// * [userRewardId] - User reward ID
@BuiltValue()
abstract class RewardSingleUserRewardRequest implements Built<RewardSingleUserRewardRequest, RewardSingleUserRewardRequestBuilder> {
  /// User reward ID
  @BuiltValueField(wireName: r'userRewardId')
  String get userRewardId;

  RewardSingleUserRewardRequest._();

  factory RewardSingleUserRewardRequest([void updates(RewardSingleUserRewardRequestBuilder b)]) = _$RewardSingleUserRewardRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardSingleUserRewardRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardSingleUserRewardRequest> get serializer => _$RewardSingleUserRewardRequestSerializer();
}

class _$RewardSingleUserRewardRequestSerializer implements PrimitiveSerializer<RewardSingleUserRewardRequest> {
  @override
  final Iterable<Type> types = const [RewardSingleUserRewardRequest, _$RewardSingleUserRewardRequest];

  @override
  final String wireName = r'RewardSingleUserRewardRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardSingleUserRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'userRewardId';
    yield serializers.serialize(
      object.userRewardId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardSingleUserRewardRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardSingleUserRewardRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'userRewardId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.userRewardId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardSingleUserRewardRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardSingleUserRewardRequestBuilder();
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

