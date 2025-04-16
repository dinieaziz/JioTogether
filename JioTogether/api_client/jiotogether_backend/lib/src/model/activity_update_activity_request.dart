//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_update_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_update_activity_request.g.dart';

/// ActivityUpdateActivityRequest
///
/// Properties:
/// * [activity] 
/// * [objectId] - ID of object in MongoDB
@BuiltValue()
abstract class ActivityUpdateActivityRequest implements Built<ActivityUpdateActivityRequest, ActivityUpdateActivityRequestBuilder> {
  @BuiltValueField(wireName: r'activity')
  ModelsUpdateActivity get activity;

  /// ID of object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String get objectId;

  ActivityUpdateActivityRequest._();

  factory ActivityUpdateActivityRequest([void updates(ActivityUpdateActivityRequestBuilder b)]) = _$ActivityUpdateActivityRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityUpdateActivityRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityUpdateActivityRequest> get serializer => _$ActivityUpdateActivityRequestSerializer();
}

class _$ActivityUpdateActivityRequestSerializer implements PrimitiveSerializer<ActivityUpdateActivityRequest> {
  @override
  final Iterable<Type> types = const [ActivityUpdateActivityRequest, _$ActivityUpdateActivityRequest];

  @override
  final String wireName = r'ActivityUpdateActivityRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityUpdateActivityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'activity';
    yield serializers.serialize(
      object.activity,
      specifiedType: const FullType(ModelsUpdateActivity),
    );
    yield r'objectId';
    yield serializers.serialize(
      object.objectId,
      specifiedType: const FullType(String),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ActivityUpdateActivityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityUpdateActivityRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'activity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelsUpdateActivity),
          ) as ModelsUpdateActivity;
          result.activity.replace(valueDes);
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
  ActivityUpdateActivityRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityUpdateActivityRequestBuilder();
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

