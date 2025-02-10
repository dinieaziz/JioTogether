//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:jiotogether_backend/src/model/models_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_query_activity_response.g.dart';

/// ActivityQueryActivityResponse
///
/// Properties:
/// * [data] - List of object or objects found
/// * [limit] - Number of rows per page
/// * [page] - Current page number
/// * [totalPages] - Total number of pages
/// * [totalRows] - Total number of rows
@BuiltValue()
abstract class ActivityQueryActivityResponse implements Built<ActivityQueryActivityResponse, ActivityQueryActivityResponseBuilder> {
  /// List of object or objects found
  @BuiltValueField(wireName: r'data')
  BuiltList<ModelsActivity>? get data;

  /// Number of rows per page
  @BuiltValueField(wireName: r'limit')
  int? get limit;

  /// Current page number
  @BuiltValueField(wireName: r'page')
  int? get page;

  /// Total number of pages
  @BuiltValueField(wireName: r'totalPages')
  int? get totalPages;

  /// Total number of rows
  @BuiltValueField(wireName: r'totalRows')
  int? get totalRows;

  ActivityQueryActivityResponse._();

  factory ActivityQueryActivityResponse([void updates(ActivityQueryActivityResponseBuilder b)]) = _$ActivityQueryActivityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityQueryActivityResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityQueryActivityResponse> get serializer => _$ActivityQueryActivityResponseSerializer();
}

class _$ActivityQueryActivityResponseSerializer implements PrimitiveSerializer<ActivityQueryActivityResponse> {
  @override
  final Iterable<Type> types = const [ActivityQueryActivityResponse, _$ActivityQueryActivityResponse];

  @override
  final String wireName = r'ActivityQueryActivityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityQueryActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(BuiltList, [FullType(ModelsActivity)]),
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
    ActivityQueryActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityQueryActivityResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(BuiltList, [FullType(ModelsActivity)]),
          ) as BuiltList<ModelsActivity>;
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
  ActivityQueryActivityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityQueryActivityResponseBuilder();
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

