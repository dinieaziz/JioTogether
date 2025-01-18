//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_user_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_create_user_activity_response.g.dart';

/// ActivityCreateUserActivityResponse
///
/// Properties:
/// * [message] - Success message
/// * [object] - Updated object
/// * [objectId] - ID of created object in MongoDB
@BuiltValue()
abstract class ActivityCreateUserActivityResponse implements Built<ActivityCreateUserActivityResponse, ActivityCreateUserActivityResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// Updated object
  @BuiltValueField(wireName: r'object')
  ModelsUserActivity? get object;

  /// ID of created object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  ActivityCreateUserActivityResponse._();

  factory ActivityCreateUserActivityResponse([void updates(ActivityCreateUserActivityResponseBuilder b)]) = _$ActivityCreateUserActivityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityCreateUserActivityResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityCreateUserActivityResponse> get serializer => _$ActivityCreateUserActivityResponseSerializer();
}

class _$ActivityCreateUserActivityResponseSerializer implements PrimitiveSerializer<ActivityCreateUserActivityResponse> {
  @override
  final Iterable<Type> types = const [ActivityCreateUserActivityResponse, _$ActivityCreateUserActivityResponse];

  @override
  final String wireName = r'ActivityCreateUserActivityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityCreateUserActivityResponse object, {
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
        specifiedType: const FullType(ModelsUserActivity),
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
    ActivityCreateUserActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityCreateUserActivityResponseBuilder result,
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
            specifiedType: const FullType(ModelsUserActivity),
          ) as ModelsUserActivity;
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
  ActivityCreateUserActivityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityCreateUserActivityResponseBuilder();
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

