//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_update_user_activity.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'activity_update_user_activity_request.g.dart';

/// ActivityUpdateUserActivityRequest
///
/// Properties:
/// * [objectId] - ID of object in MongoDB
/// * [userActivity] 
@BuiltValue()
abstract class ActivityUpdateUserActivityRequest implements Built<ActivityUpdateUserActivityRequest, ActivityUpdateUserActivityRequestBuilder> {
  /// ID of object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String get objectId;

  @BuiltValueField(wireName: r'userActivity')
  ModelsUpdateUserActivity get userActivity;

  ActivityUpdateUserActivityRequest._();

  factory ActivityUpdateUserActivityRequest([void updates(ActivityUpdateUserActivityRequestBuilder b)]) = _$ActivityUpdateUserActivityRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ActivityUpdateUserActivityRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ActivityUpdateUserActivityRequest> get serializer => _$ActivityUpdateUserActivityRequestSerializer();
}

class _$ActivityUpdateUserActivityRequestSerializer implements PrimitiveSerializer<ActivityUpdateUserActivityRequest> {
  @override
  final Iterable<Type> types = const [ActivityUpdateUserActivityRequest, _$ActivityUpdateUserActivityRequest];

  @override
  final String wireName = r'ActivityUpdateUserActivityRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ActivityUpdateUserActivityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'objectId';
    yield serializers.serialize(
      object.objectId,
      specifiedType: const FullType(String),
    );
    yield r'userActivity';
    yield serializers.serialize(
      object.userActivity,
      specifiedType: const FullType(ModelsUpdateUserActivity),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    ActivityUpdateUserActivityRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ActivityUpdateUserActivityRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'userActivity':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelsUpdateUserActivity),
          ) as ModelsUpdateUserActivity;
          result.userActivity.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ActivityUpdateUserActivityRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ActivityUpdateUserActivityRequestBuilder();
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

