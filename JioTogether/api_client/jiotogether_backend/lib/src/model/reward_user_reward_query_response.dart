//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/model/models_user_reward.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'reward_user_reward_query_response.g.dart';

/// RewardUserRewardQueryResponse
///
/// Properties:
/// * [data] - List of user rewards
/// * [limit] - Number of items per page
/// * [page] - Current page
/// * [totalPages] - Total number of pages
/// * [totalRows] - Total number of rows
@BuiltValue()
abstract class RewardUserRewardQueryResponse implements Built<RewardUserRewardQueryResponse, RewardUserRewardQueryResponseBuilder> {
  /// List of user rewards
  @BuiltValueField(wireName: r'data')
  BuiltList<ModelsUserReward>? get data;

  /// Number of items per page
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// Current page
  @BuiltValueField(wireName: r'page')
  int? get page;

  /// Total number of pages
  @BuiltValueField(wireName: r'totalPages')
  int? get totalPages;

  /// Total number of rows
  @BuiltValueField(wireName: r'totalRows')
  int? get totalRows;

  RewardUserRewardQueryResponse._();

  factory RewardUserRewardQueryResponse([void updates(RewardUserRewardQueryResponseBuilder b)]) = _$RewardUserRewardQueryResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(RewardUserRewardQueryResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<RewardUserRewardQueryResponse> get serializer => _$RewardUserRewardQueryResponseSerializer();
}

class _$RewardUserRewardQueryResponseSerializer implements PrimitiveSerializer<RewardUserRewardQueryResponse> {
  @override
  final Iterable<Type> types = const [RewardUserRewardQueryResponse, _$RewardUserRewardQueryResponse];

  @override
  final String wireName = r'RewardUserRewardQueryResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    RewardUserRewardQueryResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, [FullType(ModelsUserReward)]),
      );
    }
    if (object.limit != null) {
      yield r'limit';
      yield serializers.serialize(
        object.limit,
        specifiedType: const FullType(int),
      );
    }
    if (object.page != null) {
      yield r'page';
      yield serializers.serialize(
        object.page,
        specifiedType: const FullType(int),
      );
    }
    if (object.totalPages != null) {
      yield r'totalPages';
      yield serializers.serialize(
        object.totalPages,
        specifiedType: const FullType(int),
      );
    }
    if (object.totalRows != null) {
      yield r'totalRows';
      yield serializers.serialize(
        object.totalRows,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    RewardUserRewardQueryResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required RewardUserRewardQueryResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ModelsUserReward)]),
          ) as BuiltList<ModelsUserReward>;
          result.data.replace(valueDes);
          break;
        case r'limit':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.limit = valueDes;
          break;
        case r'page':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.page = valueDes;
          break;
        case r'totalPages':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalPages = valueDes;
          break;
        case r'totalRows':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.totalRows = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  RewardUserRewardQueryResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = RewardUserRewardQueryResponseBuilder();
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

