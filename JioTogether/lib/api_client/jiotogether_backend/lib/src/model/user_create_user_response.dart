//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:jiotogether_backend/src/model/models_user.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'user_create_user_response.g.dart';

/// UserCreateUserResponse
///
/// Properties:
/// * [message] - Success message
/// * [objectId] - ID of created object in MongoDB
/// * [user] - Updated object
@BuiltValue()
abstract class UserCreateUserResponse implements Built<UserCreateUserResponse, UserCreateUserResponseBuilder> {
  /// Success message
  @BuiltValueField(wireName: r'message')
  String? get message;

  /// ID of created object in MongoDB
  @BuiltValueField(wireName: r'objectId')
  String? get objectId;

  /// Updated object
  @BuiltValueField(wireName: r'user')
  ModelsUser? get user;

  UserCreateUserResponse._();

  factory UserCreateUserResponse([void updates(UserCreateUserResponseBuilder b)]) = _$UserCreateUserResponse;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(UserCreateUserResponseBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<UserCreateUserResponse> get serializer => _$UserCreateUserResponseSerializer();
}

class _$UserCreateUserResponseSerializer implements PrimitiveSerializer<UserCreateUserResponse> {
  @override
  final Iterable<Type> types = const [UserCreateUserResponse, _$UserCreateUserResponse];

  @override
  final String wireName = r'UserCreateUserResponse';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    UserCreateUserResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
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
    if (object.user != null) {
      yield r'user';
      yield serializers.serialize(
        object.user,
        specifiedType: const FullType(ModelsUser),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    UserCreateUserResponse object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required UserCreateUserResponseBuilder result,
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
        case r'objectId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.objectId = valueDes;
          break;
        case r'user':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(ModelsUser),
          ) as ModelsUser;
          result.user.replace(valueDes);
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  UserCreateUserResponse deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = UserCreateUserResponseBuilder();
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

