//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_create_activity_response.g.dart';

/// ActivityCreateActivityResponse
///
/// Properties:
/// * [message] - Success message
/// * [object] - Updated object
/// * [objectId] - ID of created object in MongoDB
@BuiltValue()
abstract class ActivityCreateActivityResponse implements Built<ActivityCreateActivityResponse, ActivityCreateActivityResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// Updated object
  @BuiltValueField(wireName: r'object')
  ModelsActivity? get object;

  /// ID of created object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  ActivityCreateActivityResponse._();

  factory ActivityCreateActivityResponse([void updates(ActivityCreateActivityResponseBuilder b)]) = _$ActivityCreateActivityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityCreateActivityResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityCreateActivityResponse> get serializer => _$ActivityCreateActivityResponseSerializer();
}

class _$ActivityCreateActivityResponseSerializer implements PrimitiveSerializer<ActivityCreateActivityResponse> {
  @override
  final Iterable<Type> types = const [ActivityCreateActivityResponse, _$ActivityCreateActivityResponse];

  @override
  final String wireName = r'ActivityCreateActivityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityCreateActivityResponse object, {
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
        specifiedType: const FullType(ModelsActivity),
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
    ActivityCreateActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityCreateActivityResponseBuilder result,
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
            specifiedType: const FullType(ModelsActivity),
          ) as ModelsActivity;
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
  ActivityCreateActivityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityCreateActivityResponseBuilder();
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

