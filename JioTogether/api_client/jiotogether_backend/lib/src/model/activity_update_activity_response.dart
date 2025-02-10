//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_update_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_update_activity_response.g.dart';

/// ActivityUpdateActivityResponse
///
/// Properties:
/// * [data] - Updated object
/// * [message] - Success message
/// * [objectId] - ID of updated object in MongoDB
@BuiltValue()
abstract class ActivityUpdateActivityResponse implements Built<ActivityUpdateActivityResponse, ActivityUpdateActivityResponseBuilder> {
  /// Updated object
  @BuiltValueField(wireName: r'data')
  ModelsUpdateActivity? get data;

  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// ID of updated object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  ActivityUpdateActivityResponse._();

  factory ActivityUpdateActivityResponse([void updates(ActivityUpdateActivityResponseBuilder b)]) = _$ActivityUpdateActivityResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityUpdateActivityResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityUpdateActivityResponse> get serializer => _$ActivityUpdateActivityResponseSerializer();
}

class _$ActivityUpdateActivityResponseSerializer implements PrimitiveSerializer<ActivityUpdateActivityResponse> {
  @override
  final Iterable<Type> types = const [ActivityUpdateActivityResponse, _$ActivityUpdateActivityResponse];

  @override
  final String wireName = r'ActivityUpdateActivityResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityUpdateActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.data != null) {
      yield r'data';
      yield serializers.serialize(
        object.data,
        specifiedType: const FullType(ModelsUpdateActivity),
      );
    }
    if (object.message != null) {
      yield r'message';
      yield serializers.serialize(
        object.message,
        specifiedType: const FullType(String),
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
    ActivityUpdateActivityResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityUpdateActivityResponseBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'data':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelsUpdateActivity),
          ) as ModelsUpdateActivity;
          result.data.replace(valueDes);
          break;
        case r'message':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.message = valueDes;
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
  ActivityUpdateActivityResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityUpdateActivityResponseBuilder();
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

