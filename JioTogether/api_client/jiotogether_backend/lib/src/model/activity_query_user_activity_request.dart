//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/model/common_block.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_query_user_activity_request.g.dart';

/// ActivityQueryUserActivityRequest
///
/// Properties:
/// * [filterParams] - Filter blocks
/// * [limit] - Limit the number of records, minimum 1 and maximum 20000
/// * [objectId] - ID of object in MongoDB
/// * [page] - Page number, minimum 1
@BuiltValue()
abstract class ActivityQueryUserActivityRequest implements Built<ActivityQueryUserActivityRequest, ActivityQueryUserActivityRequestBuilder> {
  /// Filter blocks
  @BuiltValueField(wireName: r'filterParams')
  BuiltList<CommonBlock>? get filterParams;

  /// Limit the number of records, minimum 1 and maximum 20000
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// ID of object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// Page number, minimum 1
  @BuiltValueField(wireName: r'page')
  int? get page;

  ActivityQueryUserActivityRequest._();

  factory ActivityQueryUserActivityRequest([void updates(ActivityQueryUserActivityRequestBuilder b)]) = _$ActivityQueryUserActivityRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityQueryUserActivityRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityQueryUserActivityRequest> get serializer => _$ActivityQueryUserActivityRequestSerializer();
}

class _$ActivityQueryUserActivityRequestSerializer implements PrimitiveSerializer<ActivityQueryUserActivityRequest> {
  @override
  final Iterable<Type> types = const [ActivityQueryUserActivityRequest, _$ActivityQueryUserActivityRequest];

  @override
  final String wireName = r'ActivityQueryUserActivityRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityQueryUserActivityRequest object, {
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
    ActivityQueryUserActivityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityQueryUserActivityRequestBuilder result,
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
  ActivityQueryUserActivityRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityQueryUserActivityRequestBuilder();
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

