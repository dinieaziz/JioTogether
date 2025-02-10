//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/model/common_block.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_user_reward_query_request.g.dart';

/// RewardUserRewardQueryRequest
///
/// Properties:
/// * [filterParams] - Filter blocks
/// * [limit] - Limit the number of records, minimum 1 and maximum 20000
/// * [objectId] - Mongo ObjectID of user reward as string
/// * [page] - Page number, minimum 1
@BuiltValue()
abstract class RewardUserRewardQueryRequest implements Built<RewardUserRewardQueryRequest, RewardUserRewardQueryRequestBuilder> {
  /// Filter blocks
  @BuiltValueField(wireName: r'filterParams')
  BuiltList<CommonBlock>? get filterParams;

  /// Limit the number of records, minimum 1 and maximum 20000
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// Mongo ObjectID of user reward as string
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// Page number, minimum 1
  @BuiltValueField(wireName: r'page')
  int? get page;

  RewardUserRewardQueryRequest._();

  factory RewardUserRewardQueryRequest([void updates(RewardUserRewardQueryRequestBuilder b)]) = _$RewardUserRewardQueryRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardUserRewardQueryRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardUserRewardQueryRequest> get serializer => _$RewardUserRewardQueryRequestSerializer();
}

class _$RewardUserRewardQueryRequestSerializer implements PrimitiveSerializer<RewardUserRewardQueryRequest> {
  @override
  final Iterable<Type> types = const [RewardUserRewardQueryRequest, _$RewardUserRewardQueryRequest];

  @override
  final String wireName = r'RewardUserRewardQueryRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardUserRewardQueryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.filterParams != null) {
      yield r'filterParams';
      yield serializers.serialize(
        object.filterParams,
        specifiedType: const FullType(BuiltList, [FullType(CommonBlock)]),
      );
    }
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.objectId != null) {
      yield r'objectId';
      yield serializers.serialize(
        object.objectId,
        specifiedType: const FullType(String),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardUserRewardQueryRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardUserRewardQueryRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'filterParams':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(CommonBlock)]),
          ) as BuiltList<CommonBlock>;
          result.filterParams.replace(valueDes);
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.limit = valueDes;
          break;
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardUserRewardQueryRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardUserRewardQueryRequestBuilder();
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

